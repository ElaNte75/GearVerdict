local _, addon = ...
local history = { MAX = 300, recent = {} }
addon.LootHistory = history

-- Loot History (2026-12-04): every equippable piece the player gets (loot, roll won, quest reward, crafted)
-- is written down with what GearVerdict said about it at that moment, and later whether the player put it on.
-- Kept in GearVerdictDB.lootHistory.entries (oldest first, the last MAX entries), plain fields so the saved file
-- can be read and analysed later. Shown on the Control Panel page "Loot History" (UI/PanelLootHistoryPage.lua).
--
-- One entry:
--   when, time        date text and time() of the loot          item, itemID, name   the item link, id and name
--   quality, itemLevel, required, equipLoc                        how       "loot", "received", "crafted", "bonus roll"
--   zone, subzone, instance, instanceType, difficulty            level, spec  player level and the build judged for
--   verdict   "upgrade", "not upgrade", "below quality setting" or "not judged"
--   reason    why it could not be judged (verdict "not judged"), e.g. "Trinket effects are not evaluated"
--   slot, slotName, versus, versusName, delta, percent   the best slot: compared against `versus` (link or "empty")
--   comparisons   every slot compared: { slot, versus, versusName, delta, percent, upgrade, empty, fromNothing }
--   fromNothing   true when the worn item was worth nothing for the role (shown like an empty slot)
--   stats     the item's stats as GearVerdict read them
--   equipped, equippedTime, equippedSlot   set when the player later put this item on

local SLOT_NAMES = { [1] = "Head", [2] = "Neck", [3] = "Shoulder", [4] = "Shirt", [5] = "Chest", [6] = "Waist",
    [7] = "Legs", [8] = "Feet", [9] = "Wrist", [10] = "Hands", [11] = "Ring 1", [12] = "Ring 2", [13] = "Trinket 1",
    [14] = "Trinket 2", [15] = "Back", [16] = "Main Hand", [17] = "Off Hand", [18] = "Ranged", [19] = "Tabard" }
history.SLOT_NAMES = SLOT_NAMES

-- Not worth a line: shirts, tabards, bags, ammo, quivers and the like.
local SKIP = { INVTYPE_BODY = true, INVTYPE_TABARD = true, INVTYPE_BAG = true, INVTYPE_AMMO = true,
    INVTYPE_QUIVER = true, INVTYPE_NON_EQUIP = true, INVTYPE_NON_EQUIP_IGNORE = true }

function history:Entries()
    GearVerdictDB.lootHistory = GearVerdictDB.lootHistory or {}
    local store = GearVerdictDB.lootHistory
    store.version = 1
    store.entries = store.entries or {}
    return store.entries
end

-- The player's own loot lines, built from the game's own texts so other languages work too.
local function toPattern(text)
    text = text:gsub("%%%d?%$?s", "\001"):gsub("%%%d?%$?d", "\002")
    text = text:gsub("([%^%$%(%)%.%[%]%*%+%-%?%%])", "%%%1")
    text = text:gsub("\001", "(.+)"):gsub("\002", "%%d+")
    return "^" .. text
end

function history:Patterns()
    if self.patterns then return self.patterns end
    local list = {}
    local function add(name, how)
        local text = _G[name]
        if type(text) == "string" and text ~= "" then list[#list + 1] = { pattern = toPattern(text), how = how } end
    end
    -- The "x2" versions first: they are longer and would otherwise be read as the single ones.
    add("LOOT_ITEM_SELF_MULTIPLE", "loot")
    add("LOOT_ITEM_SELF", "loot")
    add("LOOT_ITEM_PUSHED_SELF_MULTIPLE", "received")
    add("LOOT_ITEM_PUSHED_SELF", "received")
    add("LOOT_ITEM_CREATED_SELF_MULTIPLE", "crafted")
    add("LOOT_ITEM_CREATED_SELF", "crafted")
    add("LOOT_ITEM_BONUS_ROLL_SELF_MULTIPLE", "bonus roll")
    add("LOOT_ITEM_BONUS_ROLL_SELF", "bonus roll")
    self.patterns = list
    return list
end

local function itemString(link)
    return type(link) == "string" and link:match("(item:[%-%d:]+)") or nil
end

-- Same item = same item ID and same random suffix ("of the Bear"); level and enchant fields do not matter.
function history:Key(link)
    local text = itemString(link)
    if not text then return nil end
    local fields = { strsplit(":", text) }
    local suffix = fields[8]
    if suffix == nil or suffix == "" then suffix = "0" end
    return (fields[2] or "") .. ":" .. suffix
end

function history:Where()
    local where = { zone = GetRealZoneText and GetRealZoneText() or nil,
        subzone = GetSubZoneText and GetSubZoneText() or nil }
    if GetInstanceInfo then
        local name, instanceType, _, difficultyName = GetInstanceInfo()
        if instanceType and instanceType ~= "none" then
            where.instance, where.instanceType = name, instanceType
            if difficultyName and difficultyName ~= "" then where.difficulty = difficultyName end
        end
    end
    return where
end

function history:SpecLabel()
    local preset = addon.Presets:Get()
    local build = addon.Builds and addon.Builds:Chosen()
    return build and not build.classic and addon.Builds:DisplayName(build) or (preset and preset.label) or nil
end

local function round(value, places)
    if type(value) ~= "number" then return nil end
    local scale = 10 ^ (places or 2)
    return math.floor(value * scale + 0.5) / scale
end

-- What GearVerdict says about the item right now, as plain fields for an entry.
function history:Verdict(entry, link)
    local result, reason = addon.Comparison:Evaluate(link)
    if not result then
        entry.verdict, entry.reason = "not judged", tostring(reason or "unknown")
        return
    end
    if result.belowQuality and addon.Comparison:BeatsEquipped(result) then
        entry.verdict = "below quality setting"
    else
        entry.verdict = addon.Comparison:IsUpgrade(result) and "upgrade" or "not upgrade"
    end
    entry.slot, entry.slotName = result.slot, SLOT_NAMES[result.slot]
    entry.delta = round(result.delta)
    if result.goal then entry.goal = result.goal end
    entry.comparisons = {}
    for _, compared in ipairs(result.comparisons or {}) do
        local row = { slot = compared.slot, versus = compared.previousLink or "empty",
            versusName = compared.previousName, delta = round(compared.delta),
            percent = round(compared.percent, 1), upgrade = compared.upgrade and true or false,
            empty = compared.empty and true or nil, fromNothing = compared.fromNothing and true or nil }
        entry.comparisons[#entry.comparisons + 1] = row
        if compared.slot == result.slot then
            entry.versus, entry.versusName, entry.percent = row.versus, row.versusName, row.percent
            entry.fromNothing = row.fromNothing
        end
    end
    -- Weapons are judged elsewhere and carry no per-slot list: name what is worn in that slot.
    if not entry.versus then entry.versus = GetInventoryItemLink("player", result.slot) or "empty" end
    if result.candidate and result.candidate.stats then
        entry.stats = {}
        for stat, value in pairs(result.candidate.stats) do entry.stats[stat] = value end
    end
end

-- Writes one line for a looted item. tries: how often we already waited for item data.
function history:Record(link, how, where, tries)
    if not GearVerdictDB or not link or not addon:IsPublic(link) then return end
    where = where or self:Where()
    local name, fullLink, quality, itemLevel, required, _, _, _, equipLoc, _, _, classID = C_Item.GetItemInfo(link)
    if not name then
        if (tries or 0) < 1 then
            addon.ItemData:WhenLoaded(link, function() self:Record(link, how, where, (tries or 0) + 1) end)
        end
        return
    end
    if (classID ~= 2 and classID ~= 4) or not equipLoc or equipLoc == "" or SKIP[equipLoc] then return end
    local entry = { when = date("%Y-%m-%d %H:%M:%S"), time = time(), item = fullLink or link,
        itemID = tonumber((itemString(link) or ""):match("item:(%-?%d+)")), name = name, quality = quality,
        itemLevel = itemLevel, required = required, equipLoc = equipLoc, how = how or "loot",
        level = UnitLevel("player"), spec = self:SpecLabel() }
    for key, value in pairs(where) do entry[key] = value end
    self:Verdict(entry, link)
    -- A worn item still loading: look again a few times before writing "not judged".
    if entry.verdict == "not judged" and entry.reason == "Item data unavailable" and (tries or 0) < 6 then
        C_Timer.After(1, function() self:Record(link, how, where, (tries or 0) + 1) end)
        return
    end
    local entries = self:Entries()
    entries[#entries + 1] = entry
    while #entries > self.MAX do table.remove(entries, 1) end
    self:Changed()
end

function history:Changed()
    local page = addon.PanelLootHistoryPage
    if page and page.frame and page.frame:IsVisible() then page:Update() end
end

-- The player put something on: the newest not-yet-worn entry of that same item is marked as equipped.
function history:Equipped(slot)
    if type(slot) ~= "number" then return end
    local link = GetInventoryItemLink("player", slot)
    local key = link and self:Key(link)
    if not key or not GearVerdictDB or not GearVerdictDB.lootHistory then return end
    local entries = self:Entries()
    for index = #entries, 1, -1 do
        local entry = entries[index]
        if not entry.equipped and self:Key(entry.item) == key then
            entry.equipped, entry.equippedTime, entry.equippedSlot = date("%Y-%m-%d %H:%M:%S"), time(), slot
            self:Changed()
            return
        end
    end
end

function history:OnLootMessage(message)
    if not addon:IsPublic(message) then
        -- The game hides the text here (can happen inside instances): fall back to what appears in the bags.
        self.hiddenAt = GetTime()
        self:FromBags()
        return
    end
    if type(message) ~= "string" then return end
    for _, rule in ipairs(self:Patterns()) do
        local found = message:match(rule.pattern)
        if found then
            local link = found:match("(|c[^|]*|Hitem:.-|h.-|h|r)") or found:match("(|Hitem:.-|h.-|h)") or itemString(found)
            if link then self:Record(link, rule.how) end
            return
        end
    end
end

-- Fallback only after a hidden loot text: items that just arrived in the bags (within 5 seconds) are recorded.
function history:SnapshotBags()
    local counts, current = {}, {}
    if not C_Container or not C_Container.GetContainerNumSlots then return counts, current end
    for bag = 0, 4 do
        for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
            local link = C_Container.GetContainerItemLink(bag, slot)
            local key = link and addon:IsPublic(link) and self:Key(link)
            if key then
                counts[key] = (counts[key] or 0) + 1
                current[key] = link
            end
        end
    end
    return counts, current
end

function history:OnBagsChanged()
    local counts, current = self:SnapshotBags()
    local before = self.bags
    self.bags = counts
    if not before then return end
    local now = GetTime()
    for key, count in pairs(counts) do
        if count > (before[key] or 0) then self.recent[#self.recent + 1] = { link = current[key], at = now } end
    end
    for index = #self.recent, 1, -1 do
        if now - self.recent[index].at > 5 then table.remove(self.recent, index) end
    end
    if self.hiddenAt and now - self.hiddenAt <= 5 then self:FromBags() end
end

function history:FromBags()
    local now = GetTime()
    for _, item in ipairs(self.recent) do
        if not item.recorded and math.abs(now - item.at) <= 5 then
            item.recorded = true
            self:Record(item.link, "loot")
        end
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("CHAT_MSG_LOOT")
events:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
events:RegisterEvent("BAG_UPDATE_DELAYED")
events:SetScript("OnEvent", function(_, event, arg)
    if not GearVerdictDB or not GearVerdictDB.options then return end
    local ok, err = pcall(function()
        if event == "CHAT_MSG_LOOT" then
            history:OnLootMessage(arg)
        elseif event == "PLAYER_EQUIPMENT_CHANGED" then
            history:Equipped(arg)
        elseif event == "BAG_UPDATE_DELAYED" then
            history:OnBagsChanged()
        elseif event == "PLAYER_LOGIN" then
            history:Entries()
            C_Timer.After(3, function() pcall(history.OnBagsChanged, history) end)
        end
    end)
    if not ok then addon.Diagnostics:Log("loot-history-error", tostring(err)) end
end)

-- Cases worth a second look (the page colors them): GearVerdict and the player disagreed.
--   "unworn"   said upgrade, not put on
--   "worn"     said not an upgrade (or below the quality setting), but put on
--   "unjudged" could not judge it, and it was put on
function history:Disagreement(entry)
    if entry.verdict == "upgrade" then return not entry.equipped and "unworn" or nil end
    if not entry.equipped then return nil end
    if entry.verdict == "not judged" then return "unjudged" end
    return "worn"
end
