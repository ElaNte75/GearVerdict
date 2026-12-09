local _, addon = ...
local priority = {}
addon.PanelStatPriority = priority

-- "Level 60 stat priority" section of the Specialization page (redesigned 2026-12-09 with the user): the level 60 stat
-- priority of the active specialization as the guide gives it (Icy Veins, read from the Class Codex add-on;
-- Data\Presets\<Class>.lua guideLists), one framed box per guide list, a numbered row per rank. Each row has a bar:
--   stats with a cap (Hit, Expertise, Defense): a live bar of the character's own value with a white mark at each
--   cap the guide names (Expertise: 6.5% and 14%), green once the last mark is reached;
--   other stats: a full bar with the character's current value.
-- A value the game does not give is left out (the bar stays, without a number). Shown at every level because gear is
-- judged with the level 60 priorities at every level. The weights live on the Custom Weights page.
-- Priority:Entries (the weights as they count now) is kept for other pages and tests.


-- Short names so a name and its bar fit in half the page.
priority.shortNames = {
    ITEM_MOD_HIT_RATING_SHORT = "Hit", ITEM_MOD_EXPERTISE_RATING_SHORT = "Expertise",
    ITEM_MOD_CRIT_RATING_SHORT = "Crit", ITEM_MOD_HASTE_RATING_SHORT = "Haste",
    ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "Ranged AP", ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = "Armor Pen.",
    ITEM_MOD_SPELL_PENETRATION_SHORT = "Spell Pen.", ITEM_MOD_MANA_REGENERATION_SHORT = "Mana per 5",
    ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = "Defense", ITEM_MOD_DODGE_RATING_SHORT = "Dodge",
    ITEM_MOD_PARRY_RATING_SHORT = "Parry", ITEM_MOD_BLOCK_RATING_SHORT = "Block",
}

-- The stats the addon really uses (custom values included), zero weights left out, strongest first.
function priority:Entries(specID)
    local weights = addon.Weights
    local entries, top = {}, 0
    -- Weights as they count right now (Engine/Scoring.lua WeightNow, the "pouch"): Hit first below the hit cap;
    -- at the cap Hit is gone and the other stats are scaled up by its share.
    local preset = specID == addon.Presets:SelectedSpecID() and addon.Presets:Get()
    local scoring = preset and addon.Scoring
    for _, key in ipairs(weights:Keys(specID)) do
        local value = (scoring and scoring:WeightNow(preset, key)) or weights:Effective(specID, key) or 0
        if value > 0 then
            entries[#entries + 1] = { key = key, name = priority.shortNames[key] or weights:Name(key), value = value, custom = weights:IsCustom(specID, key) }
            if value > top then top = value end
        end
    end
    -- Armor counts too (Engine/Scoring.lua ArmorWeight, from the game's armor formula; changes with level/health/armor).
    -- Its value is per point of Armor, so its bar is short: items carry many points of it.
    local armor = addon.Scoring and addon.Scoring:ArmorWeight() or 0
    if armor > 0 and specID == addon.Presets:SelectedSpecID() then
        entries[#entries + 1] = { key = "RESISTANCE0_NAME", name = "Armor (per pt)", value = armor }
        if armor > top then top = armor end
    end
    table.sort(entries, function(a, b)
        if a.value ~= b.value then return a.value > b.value end
        return a.name < b.name
    end)
    for _, entry in ipairs(entries) do entry.share = entry.value / top end
    return entries
end

-- Caps line. Hit counts until the character's own hit
-- rating reaches the cap (Engine/Scoring.lua); Expertise only with the experimental caps switch.
function priority:CapsText(preset)
    if not preset then return nil end
    local caps = preset.caps or {}
    local hit, expertise = caps.ITEM_MOD_HIT_RATING_SHORT, caps.ITEM_MOD_EXPERTISE_RATING_SHORT
    local parts = {}
    if hit then
        local text = preset.caps == addon.Presets.caps.hybrid
            and "Hit counts until 17% (170 rating, the spell cap; weapons need 8%, 80)"
            or string.format("Hit counts until %g%% (%d rating)", hit.threshold / 10, hit.threshold)
        if preset.hitUntilCap then
            text = text .. " and is worth as much as your best stat until then; at the cap it counts 0 and its share"
                .. " goes to your other stats"
        end
        local current = addon.Scoring and addon.Scoring:CurrentHit(preset)
        parts[#parts + 1] = text .. (current and string.format(", you have %d", current) or "")
    end
    if expertise then
        parts[#parts + 1] = string.format("Expertise cap %g%% (%d rating) only with caps turned on",
            expertise.threshold / 10, expertise.threshold)
    end
    if #parts == 0 then return nil end
    return "At level 60: " .. table.concat(parts, "; ") .. "."
end

priority.basisShort = {
    simulated = "Numbers: MythicSim, in this order.",
    guide = "Numbers: made from this order.",
}

local BACKDROP = BackdropTemplateMixin and "BackdropTemplate" or nil
local FLAT = { bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 }
-- Bars run to the right edge of their box; the character's value is written inside the bar at its left start. Each
-- cap is a thin short line inside the bar; hovering it shows that cap's own tooltip.
-- The value is written in two parts so the digits line up: the whole number right-aligned (units under units),
-- then the rest (decimals, %) left-aligned right after it.
-- The name column is as wide as the longest name on the page (NAME_W at most), the same in every box.
local ROW, HEAD, PAD, GAP, NAME_W, WHOLE_W, REST_W, BAR_H = 19, 18, 6, 12, 108, 28, 14, 15
-- Cap mark: line inset from the bar edges, hover spot width, flag size (normal and lit up).
local MARK_INSET, MARK_HOVER_W, FLAG_W, FLAG_H, FLAG_W_LIT, FLAG_H_LIT = 2, 12, 5, 4, 7, 5
local GREEN = { 0.25, 0.85, 0.25 }

local function public(value) return type(value) == "number" and addon:IsPublic(value) end
local function call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b, c, d, e = pcall(fn, ...)
    if ok then return a, b, c, d, e end
end

-- The numbers a cap note names: "6.5% or 14%" -> { 6.5, 14 }; "440" -> { 440 }.
local function noteMarks(note)
    local marks = {}
    for number in tostring(note or ""):gmatch("%d+%.?%d*") do marks[#marks + 1] = tonumber(number) end
    table.sort(marks)
    return marks
end

local function hitPercent(preset)
    local scoring = addon.Scoring
    local id = scoring and scoring:HitRatingID(preset)
    local bonus = id and call(GetCombatRatingBonus, id)
    local rating = scoring and scoring:CurrentHit(preset)
    if public(bonus) and (bonus > 0 or not public(rating) or rating == 0) then return bonus end
    -- No percent from the game: 10 rating = 1% at level 60.
    if public(rating) then return rating / 10 end
end

local function crit(preset)
    if preset.caps == addon.Presets.caps.spell then
        local best
        for school = 2, 7 do
            local value = call(GetSpellCritChance, school)
            if public(value) and (not best or value > best) then best = value end
        end
        return best
    end
    if preset.class == "HUNTER" then return call(GetRangedCritChance) end
    return call(GetCritChance)
end

local function weaponDPS(preset)
    if preset.class == "HUNTER" then
        local speed, low, high = call(UnitRangedDamage, "player")
        if public(speed) and speed > 0 and public(low) and public(high) then return (low + high) / 2 / speed end
    end
    local low, high = call(UnitDamage, "player")
    local speed = call(UnitAttackSpeed, "player")
    if public(low) and public(high) and public(speed) and speed > 0 then return (low + high) / 2 / speed end
end

local STAT_INDEX = { Strength = 1, Agility = 2, Stamina = 3, Intellect = 4, Spirit = 5 }

-- The character's value of a guide stat now: value, text (nil when the game does not give it).
function priority:Live(name, preset)
    local value, text
    if STAT_INDEX[name] then
        local _, effective = call(UnitStat, "player", STAT_INDEX[name])
        value = effective
    elseif name == "Hit" then
        value = hitPercent(preset)
        if public(value) then text = ("%.1f%%"):format(value) end
    elseif name == "Expertise" then
        local rating = _G.CR_EXPERTISE and call(GetCombatRating, _G.CR_EXPERTISE)
        if public(rating) then value = rating / 10; text = ("%.1f%%"):format(value) end
    elseif name == "Defense" then
        local base, modifier = call(UnitDefense, "player")
        if public(base) then
            value = base + (public(modifier) and modifier or 0)
        else
            -- The game does not give Defense directly: the character's base Defense (5 per level, 300 at level 60)
            -- plus the Defense the game counts from Defense rating, when it gives that.
            local level = call(UnitLevel, "player")
            if public(level) and level > 0 then
                local bonus = _G.CR_DEFENSE_SKILL and call(GetCombatRatingBonus, _G.CR_DEFENSE_SKILL)
                value = level * 5 + math.floor(public(bonus) and bonus or 0)
            end
        end
    elseif name == "Crit" then
        value = crit(preset)
        if public(value) then text = ("%.1f%%"):format(value) end
    elseif name == "Haste" then
        local id = preset.caps == addon.Presets.caps.spell and _G.CR_HASTE_SPELL or _G.CR_HASTE_MELEE
        value = id and call(GetCombatRatingBonus, id)
        if public(value) then text = ("%.1f%%"):format(value) end
    elseif name == "Weapon DPS" or name == "Weapon Damage" then
        value = weaponDPS(preset)
        if public(value) then text = ("%.1f"):format(value) end
    elseif name == "Weapon Skill" then
        local base, modifier = call(UnitAttackBothHands, "player")
        if public(base) then value = base + (public(modifier) and modifier or 0) end
    elseif name == "Attack Power" then
        local fn = preset.class == "HUNTER" and UnitRangedAttackPower or UnitAttackPower
        local base, plus, minus = call(fn, "player")
        if public(base) then value = base + (public(plus) and plus or 0) + (public(minus) and minus or 0) end
    elseif name == "Spell Power" then
        for school = 2, 7 do
            local bonus = call(GetSpellBonusDamage, school)
            if public(bonus) and (not value or bonus > value) then value = bonus end
        end
    elseif name == "Healing" then
        value = call(GetSpellBonusHealing)
    elseif name == "MP5" then
        local base = call(GetManaRegen)
        if public(base) then value = base * 5 end
    elseif name == "Armor" then
        local _, effective = call(UnitArmor, "player")
        value = effective
    elseif name == "Dodge" then
        value = call(GetDodgeChance)
        if public(value) then text = ("%.1f%%"):format(value) end
    elseif name == "Avoidance" then
        local dodge, parry = call(GetDodgeChance), call(GetParryChance)
        if public(dodge) then value = dodge + (public(parry) and parry or 0); text = ("%.1f%%"):format(value) end
    elseif name == "Spell Penetration" then
        value = call(GetSpellPenetration)
    end
    if not public(value) then return nil, nil end
    return value, text or tostring(math.floor(value + 0.5))
end

-- The caps of a guide stat: marks (in the stat's own unit) and their explanation, or nil.
function priority:Caps(stat, preset)
    local name, note = stat[1], stat[2]
    local marks = noteMarks(note)
    if name == "Hit" then
        if #marks == 0 then
            local cap = preset.caps and preset.caps.ITEM_MOD_HIT_RATING_SHORT
            if cap then marks = { cap.threshold / 10 } end
        end
        return marks, "Hit cap against a level 63 boss: 8% means no misses with weapons (special attacks), 17% "
            .. "no misses with spells. Above the cap Hit does nothing."
    elseif name == "Expertise" then
        if #marks == 0 then marks = { 6.5 } end
        return marks, "Expertise caps: 6.5% removes the boss's dodge when you hit from behind (damage dealers); 14% "
            .. "also removes its parry, for tanks who hit from the front."
    elseif name == "Defense" then
        if #marks == 0 then marks = { 440 } end
        return marks, "Defense cap: at 440 Defense a level 63 boss can no longer land critical hits on you."
    end
    if #marks > 0 then return marks, "The guide names a cap for this stat: " .. tostring(note) .. "." end
    return nil, "No cap: more is always better."
end

local function capLabel(mark, name)
    return (name == "Defense") and tostring(mark) or (("%g%%"):format(mark))
end

-- What one cap mark means, for its own tooltip.
local CAP_MEANING = {
    Expertise = {
        [6.5] = "The boss can no longer dodge your attacks when you hit it from behind. This is the cap for damage dealers.",
        [14] = "The boss can no longer parry your attacks either. This is the cap for tanks, who hit it from the front.",
    },
    Hit = {
        [8] = "Your weapon attacks and special attacks no longer miss a level 63 boss. Above it Hit does nothing for them.",
        [17] = "Your spells no longer miss a level 63 boss. Above it Hit does nothing.",
    },
    Defense = {
        [440] = "A level 63 boss can no longer land critical hits on you.",
    },
}

local function capMeaning(name, mark)
    local known = CAP_MEANING[name] and CAP_MEANING[name][mark]
    return known or ("The guide names this cap for " .. name .. ".")
end

local function pixelWidth(texture, width)
    if PixelUtil and PixelUtil.SetWidth then pcall(PixelUtil.SetWidth, texture, width, width) else texture:SetWidth(width) end
end

-- Normal look and lit-up look (mouse over) of a cap mark.
local function paintMark(mark, lit)
    pixelWidth(mark.line, lit and 2 or 1)
    mark.line:SetColorTexture(1, 1, 1, lit and 1 or 0.8)
    mark.flag:SetSize(lit and FLAG_W_LIT or FLAG_W, lit and FLAG_H_LIT or FLAG_H)
    mark.flag:SetColorTexture(1, 1, 1, lit and 1 or 0.9)
end

local function showMarkTip(hover)
    paintMark(hover, true)
    if SetCursor then pcall(SetCursor, "INSPECT_CURSOR") end
    GameTooltip:SetOwner(hover, "ANCHOR_RIGHT")
    GameTooltip:SetText(hover.title or "", 1, 1, 1)
    if hover.tip then GameTooltip:AddLine(hover.tip, nil, nil, nil, true) end
    if hover.status then GameTooltip:AddLine(hover.status, hover.r or 1, hover.g or 0.82, hover.b or 0, true) end
    GameTooltip:Show()
end

local function hideMarkTip(hover)
    paintMark(hover, false)
    if ResetCursor then pcall(ResetCursor) end
    GameTooltip:Hide()
end

-- A cap mark: a small flag inside the bar, a thin pole with a little flag at its top (the sign it can be hovered),
-- on an invisible spot a little wider than the line that shows this cap's own tooltip and lights the mark up.
local function newMark(parent)
    local mark = CreateFrame("Frame", nil, parent)
    mark:SetWidth(MARK_HOVER_W)
    mark:EnableMouse(true)
    mark:SetScript("OnEnter", showMarkTip)
    mark:SetScript("OnLeave", hideMarkTip)
    mark.line = mark:CreateTexture(nil, "OVERLAY")
    mark.line:SetPoint("TOP", mark, "TOP", 0, -MARK_INSET)
    mark.line:SetPoint("BOTTOM", mark, "BOTTOM", 0, MARK_INSET)
    mark.flag = mark:CreateTexture(nil, "OVERLAY")
    mark.flag:SetPoint("TOPLEFT", mark.line, "TOPRIGHT", 0, 0)
    paintMark(mark, false)
    return mark
end

local function box(self, index)
    local frame = self.frames[index]
    if frame then return frame end
    local widgets = addon.PanelWidgets
    frame = CreateFrame("Frame", nil, self.box, BACKDROP)
    if frame.SetBackdrop then frame:SetBackdrop(FLAT) end
    frame.label = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.label:SetPoint("TOPLEFT", frame, "TOPLEFT", PAD, -5)
    frame.label:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -PAD, -5)
    frame.label:SetJustifyH("LEFT")
    widgets:PaintText(frame.label, "section")
    frame.rows = {}
    self.frames[index] = frame
    return frame
end

local function showRowTip(row)
    if not row.tip then return end
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:SetText(row.title or "", 1, 1, 1)
    GameTooltip:AddLine(row.tip, nil, nil, nil, true)
    GameTooltip:Show()
end

local function rowOf(frame, index)
    local row = frame.rows[index]
    if row then return row end
    row = CreateFrame("Frame", nil, frame)
    row:SetHeight(ROW)
    row:EnableMouse(true)
    row:SetScript("OnEnter", showRowTip)
    row:SetScript("OnLeave", function() GameTooltip:Hide() end)
    row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.name:SetPoint("LEFT", row, "LEFT", 0, 0)
    row.name:SetWidth(NAME_W)
    row.name:SetJustifyH("LEFT")
    row.name:SetWordWrap(false)
    -- The character's value, outside the bar: right before the bar's start.
    row.value = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.value:SetPoint("LEFT", row.name, "RIGHT", 2, 0)
    row.value:SetWidth(WHOLE_W)
    row.value:SetJustifyH("RIGHT")
    row.value:SetWordWrap(false)
    row.rest = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.rest:SetPoint("LEFT", row.value, "RIGHT", 0, 0)
    row.rest:SetWidth(REST_W)
    row.rest:SetJustifyH("LEFT")
    row.rest:SetWordWrap(false)
    row.track = CreateFrame("Frame", nil, row)
    row.track:SetPoint("LEFT", row.rest, "RIGHT", 0, 0)
    row.track:SetPoint("RIGHT", row, "RIGHT", 0, 0)
    row.track:SetHeight(BAR_H)
    row.track.back = row.track:CreateTexture(nil, "BACKGROUND")
    row.track.back:SetAllPoints()
    addon.PanelWidgets:Fill(row.track.back, "sectionLine")
    row.track.fill = row.track:CreateTexture(nil, "ARTWORK")
    row.track.fill:SetPoint("TOPLEFT")
    row.track.fill:SetPoint("BOTTOMLEFT")
    row.track.marks = {}
    -- The cap marks sit on a layer above the fill.
    row.track.texts = CreateFrame("Frame", nil, row.track)
    row.track.texts:SetAllPoints()
    row.track.texts:SetFrameLevel(row.track:GetFrameLevel() + 2)
    row.track:SetScript("OnSizeChanged", function(track) priority:Layout(track) end)
    frame.rows[index] = row
    return row
end

-- Places the fill and the cap marks of a bar for its current width.
function priority:Layout(track)
    local width = track:GetWidth() or 0
    track.fill:SetWidth(math.max(1, width * math.min(1, track.share or 0)))
    for index, mark in ipairs(track.marks) do
        local at = track.markShares and track.markShares[index]
        if at then
            -- Whole units, so the thin line does not fall between two screen pixels and look thick.
            local x = math.floor(width * at + 0.5)
            mark:ClearAllPoints()
            mark:SetPoint("TOP", track, "TOPLEFT", x, 0)
            mark:SetPoint("BOTTOM", track, "BOTTOMLEFT", x, 0)
            mark:Show()
        else
            mark:Hide()
        end
    end
end

-- ===== Level 60 estimate from the guide's best gear (2026-12-09, agreed with the user) =====
-- For a stat without a cap, the bar fills by how much of a level 60 character in the guide's best gear you have.
-- The estimate: your value now, minus what your worn gear gives of it, plus what the guide's best gear gives
-- (Class Codex foreverGear, the "Pre-Raid" list; finger and trinket rows count two items). Enchants, buffs and
-- talents that scale stats are not counted, so it is "about". Weapon DPS compares the weapons themselves.
-- The number is shown only in the row's tooltip.
local BIS_STAT = {
    Strength = "ITEM_MOD_STRENGTH_SHORT", Agility = "ITEM_MOD_AGILITY_SHORT", Stamina = "ITEM_MOD_STAMINA_SHORT",
    Intellect = "ITEM_MOD_INTELLECT_SHORT", Spirit = "ITEM_MOD_SPIRIT_SHORT", Armor = "RESISTANCE0_NAME",
    ["Spell Power"] = "ITEM_MOD_SPELL_POWER_SHORT", Healing = "ITEM_MOD_SPELL_HEALING_DONE_SHORT",
    MP5 = "ITEM_MOD_MANA_REGENERATION_SHORT", ["Spell Penetration"] = "ITEM_MOD_SPELL_PENETRATION_SHORT",
}
local WEAPON_STAT = { ["Weapon DPS"] = true, ["Weapon Damage"] = true }
local DPS_KEY = "ITEM_MOD_DAMAGE_PER_SECOND_SHORT"
local WORN_SLOTS = { 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18 }
local TWO_ITEMS = { finger = true, trinket = true }

local function tankText(text)
    text = tostring(text or "")
    return text:find("Tank") or text:find("Mitigation") or text:find("Defens") or text:find("Surviv") ~= nil
end

-- Class Codex's key for a specialization ("feral", "beast-mastery").
local function codexSpecKey(preset)
    if preset.class == "DRUID" and (preset.specID == 103 or preset.specID == 104) then return "feral" end
    local name = addon.SpecDetection:SpecName(preset.specID)
    return name and (name:lower():gsub(" ", "-"))
end

-- The guide's best-gear list for this spec and box: the "Pre-Raid" list whose style fits the box (a tank box
-- takes a tank style).
local function bisList(preset, boxLabel)
    local source = ClassCodexSource and ClassCodexSource.icyveins and ClassCodexSource.icyveins.data
    local spec = source and source[preset.class] and source[preset.class][codexSpecKey(preset) or ""]
    local gear = spec and spec.foreverGear
    gear = gear and gear.all
    gear = gear and (gear.leveling or select(2, next(gear)))
    if type(gear) ~= "table" then return nil end
    local lists = gear.lists
    if type(lists) ~= "table" or #lists == 0 then
        return gear.rows and { rows = gear.rows } or nil
    end
    local candidates = {}
    for _, list in ipairs(lists) do
        if tostring(list.name or ""):find("Pre%-Raid") then candidates[#candidates + 1] = list end
    end
    if #candidates == 0 then candidates = lists end
    -- A tank box ("Tank Mitigation"; not "DPS And Tank Threat") takes the most defensive tank style.
    local label = tostring(boxLabel or "")
    local tankBox = preset.specID == 104 or label:find("Mitigation") or label:find("Defens") or label:find("Surviv")
        or (label:find("Tank") and not label:find("DPS"))
    local function first(test)
        for _, list in ipairs(candidates) do
            local style = tostring(list.style or "")
            if test(style) then return list end
        end
    end
    if tankBox then
        return first(function(style) return style:find("Defens") or style:find("Surviv") end)
            or first(tankText) or candidates[1]
    end
    return first(function(style) return not tankText(style) end) or candidates[1]
end

-- An item's stats; an item without readable stats (a shirt, an item with only an effect) counts as none.
-- Only an item the game is still loading holds the estimate back, and only for a few seconds: after that it
-- counts as none too, so one item the game never gives does not hide the estimate for good.
local NO_STATS = {}
local WAIT_SECONDS = 5
priority.waitingSince = {}
local function itemStats(link)
    if not addon.ItemData then return NO_STATS end
    local ok, item, reason = pcall(addon.ItemData.Get, addon.ItemData, link)
    if ok and item then return item.stats or NO_STATS end
    if ok and reason == "Item data unavailable" then
        local now = (GetTime and GetTime()) or 0
        local since = priority.waitingSince[link]
        if not since then priority.waitingSince[link] = now; return nil end
        if now - since < WAIT_SECONDS then return nil end
    end
    return NO_STATS
end

-- What the guide's best gear and the worn gear give, for one box; nil when Class Codex has no list.
function priority:BisContext(preset, boxLabel)
    local list = bisList(preset, boxLabel)
    if not list or type(list.rows) ~= "table" then return nil end
    local ctx = { bis = {}, worn = {}, complete = true, listName = list.name, style = list.style }
    local weaponSlot = preset.class == "HUNTER" and "ranged" or "mainHand"
    for _, row in ipairs(list.rows) do
        local want, taken = TWO_ITEMS[row.slotKey] and 2 or 1, 0
        for _, entry in ipairs(row.entries or {}) do
            local id = entry.itemIds and entry.itemIds[1]
            if id and taken < want then
                taken = taken + 1
                local stats = itemStats("item:" .. id)
                if stats then
                    for key, amount in pairs(stats) do ctx.bis[key] = (ctx.bis[key] or 0) + amount end
                    if row.slotKey == weaponSlot and taken == 1 then ctx.bisWeapon = stats[DPS_KEY] end
                else
                    ctx.complete = false
                end
            end
        end
    end
    for _, slot in ipairs(WORN_SLOTS) do
        local link = call(GetInventoryItemLink, "player", slot)
        if link then
            local stats = itemStats(link)
            if stats then
                for key, amount in pairs(stats) do ctx.worn[key] = (ctx.worn[key] or 0) + amount end
                if slot == (preset.class == "HUNTER" and 18 or 16) then ctx.wornWeapon = stats[DPS_KEY] end
            else
                ctx.complete = false
            end
        end
    end
    if not ctx.complete then
        self.missingItems = true
        -- Draw again once the wait is over, even if the game never says the item arrived.
        if C_Timer and not self.retrySoon then
            self.retrySoon = true
            C_Timer.After(WAIT_SECONDS + 0.5, function()
                self.retrySoon = nil
                if self.box and self.box:IsVisible() then self:Update() end
            end)
        end
    end
    return ctx
end

-- The estimate for one stat: target, mine (both in the stat's unit), or nil.
function priority:Estimate(name, value, ctx)
    if not ctx or not ctx.complete then return nil end
    if WEAPON_STAT[name] then
        if ctx.bisWeapon and ctx.bisWeapon > 0 then return ctx.bisWeapon, ctx.wornWeapon or 0, true end
        return nil
    end
    local key = BIS_STAT[name]
    if not key or not value then return nil end
    local target = value - (ctx.worn[key] or 0) + (ctx.bis[key] or 0)
    if target <= 0 then return nil end
    return target, value
end

local function number(value)
    if value >= 100 or value == math.floor(value) then return tostring(math.floor(value + 0.5)) end
    return ("%.1f"):format(value)
end

function priority:EstimateText(name, preset, target, mine, weapon, ctx)
    local who = (ctx and ctx.style) or addon.SpecDetection:SpecName(preset.specID) or ""
    who = who .. " " .. (UnitClass("player") or "")
    local percent = math.floor(mine / target * 100 + 0.5)
    if weapon then
        return ("Estimate: the guide's best weapon for a level 60 %s does about %s DPS. Yours does %s, that is %d%% of it.")
            :format(who, number(target), number(mine), percent)
    end
    return ("Estimate: a level 60 %s in the guide's best gear has about %s %s. You have %s, that is %d%% of it.")
        :format(who, number(target), name, number(mine), percent)
end

local function rankName(rank)
    local names = {}
    for _, stat in ipairs(rank) do names[#names + 1] = stat[1] end
    return table.concat(names, " & ")
end

-- Fills one row for a rank (the first stat of a shared rank gives the bar).
function priority:FillRow(row, number, rank, preset, ctx)
    local stat = rank[1]
    local value, text = self:Live(stat[1], preset)
    local marks, tip = self:Caps(stat, preset)
    local r, g, b = addon.PanelWidgets:ClassColor()
    row.name:SetText(number .. ".  " .. rankName(rank))
    row.title, row.tip = rankName(rank), tip
    local track = row.track
    local shares = nil
    if marks and #marks > 0 then
        local top = marks[#marks] * 1.1
        shares = {}
        for index, mark in ipairs(marks) do shares[index] = mark / top end
        track.share = value and value / top or 0
        local done = value and value >= marks[#marks]
        if done then track.fill:SetColorTexture(GREEN[1], GREEN[2], GREEN[3], 1)
        else track.fill:SetColorTexture(r, g, b, 1) end
    else
        -- No cap: the bar fills by the share of the level 60 estimate you have (full when there is none).
        local target, mine, weapon = self:Estimate(stat[1], value, ctx)
        if target then
            track.share = math.min(1, mine / target)
            row.tip = tip .. "\n\n" .. self:EstimateText(stat[1], preset, target, mine, weapon, ctx)
        else
            track.share = 1
        end
        track.fill:SetColorTexture(r, g, b, 0.85)
    end
    -- On the page a whole number (and %), lined up units under units; the exact value is in the tooltip's title.
    if value then
        row.value:SetText(tostring(math.floor(value + 0.5)))
        row.rest:SetText(text and text:find("%%") and "%" or "")
        if text and text:find("%.") then row.title = rankName(rank) .. ": " .. text end
    else
        row.value:SetText("")
        row.rest:SetText("")
    end
    for index = 1, math.max(#(shares or {}), #track.marks) do
        if shares and shares[index] and not track.marks[index] then
            track.marks[index] = newMark(track.texts)
        end
        if shares and shares[index] then
            local hover, cap = track.marks[index], marks[index]
            hover.title = stat[1] .. " cap: " .. capLabel(cap, stat[1])
            hover.tip = capMeaning(stat[1], cap)
            if value and value >= cap then
                hover.status = "Reached: you have " .. text .. "."
                hover.r, hover.g, hover.b = GREEN[1], GREEN[2], GREEN[3]
            elseif value then
                hover.status = "Not reached yet: you have " .. text .. "."
                hover.r, hover.g, hover.b = 1, 0.82, 0
            else
                hover.status = nil
            end
        end
    end
    track.markShares = shares
    self:Layout(track)
end

priority.helpText = "The level 60 stat priority of the active specialization, as the guide gives it (Icy Veins, read "
    .. "from the Class Codex add-on): most important first. GearVerdict judges gear with it at every level, because "
    .. "the goal is level 60. Hit, Expertise and Defense have caps: their bar shows how much you have now and a white "
    .. "mark for each cap, and turns green once you reach it. The other stats have no cap: their bar shows how much "
    .. "you have of what a level 60 character in the guide's best gear has (an estimate, in the row's tooltip). Hover a row for details, or a white mark for that cap. Your choice is saved for this character only."

function priority:Create(page, anchor)
    self.box = CreateFrame("Frame", nil, page)
    self.box:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -5)
    self.box:SetPoint("RIGHT", page, "RIGHT", -8, 0)
    self.box:SetHeight(ROW)
    self.note = addon.PanelWidgets:Note(page, "", self.box, 6)
    self.frames = {}
    if not self.events then
        self.events = CreateFrame("Frame")
        for _, event in ipairs({ "UNIT_STATS", "UNIT_AURA", "PLAYER_EQUIPMENT_CHANGED", "COMBAT_RATING_UPDATE",
            "PLAYER_LEVEL_UP", "UNIT_ATTACK_POWER", "UNIT_RANGED_ATTACK_POWER", "UNIT_RESISTANCES" }) do
            pcall(self.events.RegisterEvent, self.events, event)
        end
        -- Item data arriving later (the guide's best gear, worn items): draw again once, shortly after.
        pcall(self.events.RegisterEvent, self.events, "ITEM_DATA_LOAD_RESULT")
        pcall(self.events.RegisterEvent, self.events, "GET_ITEM_INFO_RECEIVED")
        self.events:SetScript("OnEvent", function(_, event, unit)
            if event == "ITEM_DATA_LOAD_RESULT" or event == "GET_ITEM_INFO_RECEIVED" then
                if not self.missingItems or self.redrawSoon or not C_Timer then return end
                self.redrawSoon = true
                C_Timer.After(0.5, function()
                    self.redrawSoon = nil
                    if self.box and self.box:IsVisible() then self:Update() end
                end)
                return
            end
            if unit and unit ~= "player" then return end
            if self.box and self.box:IsVisible() then self:Update() end
        end)
    end
end

function priority:Update()
    if not self.box then return end
    local preset = addon.Presets:Get()
    local shown = preset ~= nil
    for _, region in ipairs({ self.box, self.note }) do
        if shown then region:Show() else region:Hide() end
    end
    if not shown then return end
    local widgets = addon.PanelWidgets
    local base = addon.Presets.bySpec[preset.specID] or preset
    local lists = base.guideLists or {}
    local columns = math.min(#lists, 2)
    local tallest, nameWidth = 0, 0
    self.missingItems = nil
    for column = 1, columns do
        local list = lists[column]
        local frame = box(self, column)
        frame:ClearAllPoints()
        if columns == 1 then
            frame:SetPoint("TOPLEFT", self.box, "TOPLEFT", 0, 0)
            frame:SetPoint("RIGHT", self.box, "RIGHT", 0, 0)
        elseif column == 1 then
            frame:SetPoint("TOPLEFT", self.box, "TOPLEFT", 0, 0)
            frame:SetPoint("RIGHT", self.box, "CENTER", -GAP / 2, 0)
        else
            frame:SetPoint("TOPLEFT", self.box, "TOP", GAP / 2, 0)
            frame:SetPoint("RIGHT", self.box, "RIGHT", 0, 0)
        end
        if frame.SetBackdropColor then
            frame:SetBackdropColor(widgets:Color("fieldBg"))
            frame:SetBackdropBorderColor(widgets:Color("sectionLine"))
        end
        local ranks = list.ranks or {}
        local ctx = self:BisContext(preset, list.label)
        frame.label:SetText(list.label or widgets:SpecText(preset.specID) or "Stats")
        for index, rank in ipairs(ranks) do
            local row = rowOf(frame, index)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", frame, "TOPLEFT", PAD, -(HEAD + 4 + (index - 1) * ROW))
            row:SetPoint("RIGHT", frame, "RIGHT", -PAD, 0)
            self:FillRow(row, index, rank, preset, ctx)
            row:Show()
        end
        for index = 1, #ranks do
            nameWidth = math.max(nameWidth, frame.rows[index].name:GetStringWidth() or 0)
        end
        for index = #ranks + 1, #frame.rows do frame.rows[index]:Hide() end
        frame:SetHeight(HEAD + 4 + #ranks * ROW + PAD)
        frame:Show()
        tallest = math.max(tallest, frame:GetHeight())
    end
    for index = columns + 1, #self.frames do self.frames[index]:Hide() end
    -- One name column for all boxes (the longest name of any), so numbers and bars start at the same place in each.
    nameWidth = math.min(NAME_W, math.ceil(nameWidth) + 6)
    if nameWidth > 6 then
        for column = 1, columns do
            for _, row in ipairs(self.frames[column].rows) do row.name:SetWidth(nameWidth) end
        end
    end
    self.box:SetHeight(math.max(tallest, ROW))
    local caps = self:CapsText(preset)
    local text = "Icy Veins, from Class Codex. Gear is judged with this level 60 priority at every level. "
        .. "Hover a white mark on a bar to see what that cap means. "
        .. (self.basisShort[preset.basis] or "")
    self.note:SetText(text .. (caps and (" " .. caps) or ""))
end
