local _, addon = ...
local loot = { buttons = setmetatable({}, { __mode = "k" }), hookedFrames = setmetatable({}, { __mode = "k" }), tries = {} }
addon.LootArrows = loot

-- Upgrade arrows on the loot window (corpse / chest loot) and on the Need / Greed / Pass roll frames
-- (added 2026-12-04: dungeon loot showed nothing until it reached the bags). Same arrow as in the bags.
-- Loot window: the modern one (LootFrame.ScrollBox, one element per loot slot with its icon in element.Item)
-- or the old one (LootButton1..N with button.slot). Roll frames: GroupLootFrame1..N with frame.rollID and
-- the icon in frame.IconFrame. Items the game has not loaded yet get their arrow as soon as their data arrives.

-- Judges one item and shows or hides the arrow on `button` (on its `anchor`, the icon).
function loot:Mark(button, anchor, link)
    if not button then return end
    if anchor then button.gearVerdictAnchor = anchor end
    self.buttons[button] = true
    if not link or not addon:IsPublic(link) then
        addon.UpgradeIndicators:Set(button, false)
        return
    end
    local result, reason = addon.Comparison:Evaluate(link)
    addon.UpgradeIndicators:Set(button, addon.Comparison:IsUpgrade(result))
    if not result and reason == "Item data unavailable" then self:Later(link) end
end

-- Look again once the item's data has arrived (at most a few times per item while the window is open).
function loot:Later(link)
    local tries = self.tries[link] or 0
    if tries >= 5 then return end
    self.tries[link] = tries + 1
    addon.ItemData:WhenLoaded(link, function() C_Timer.After(0.3, function() self:Refresh() end) end)
end

function loot:HideAll()
    for button in pairs(self.buttons) do addon.UpgradeIndicators:Set(button, false) end
end

local function lootSlotLink(slot)
    if type(slot) ~= "number" or slot < 1 or not GetLootSlotLink then return nil end
    return GetLootSlotLink(slot)
end

function loot:RefreshLootWindow()
    local frame = LootFrame
    if not frame or not frame.IsShown or not frame:IsShown() then return end
    local box = frame.ScrollBox
    if box and (box.ForEachFrame or box.GetFrames) then
        local function visit(element, data)
            if type(element) ~= "table" then return end
            local slot = type(data) == "table" and data.slotIndex or nil
            if not slot and element.GetSlotIndex then
                local ok, value = pcall(element.GetSlotIndex, element)
                slot = ok and value or nil
            end
            local button = element.Item or element
            local shown = element.IsShown and element:IsShown()
            self:Mark(button, button, shown and lootSlotLink(slot) or nil)
        end
        if box.ForEachFrame then
            box:ForEachFrame(visit)
        else
            for _, element in ipairs(box:GetFrames() or {}) do
                local data
                if type(element) == "table" and element.GetElementData then
                    local ok, value = pcall(element.GetElementData, element)
                    data = ok and value or nil
                end
                visit(element, data)
            end
        end
        return
    end
    for index = 1, tonumber(LOOTFRAME_NUMBUTTONS) or 4 do
        local button = _G["LootButton" .. index]
        if button then
            local shown = button.IsShown and button:IsShown()
            self:Mark(button, nil, shown and lootSlotLink(button.slot) or nil)
        end
    end
end

-- Every roll frame the game has (named GroupLootFrame1..N, and any kept by GroupLootContainer).
function loot:RollFrames()
    local list, seen = {}, {}
    local function add(frame)
        if type(frame) == "table" and frame.IsShown and not seen[frame] then
            seen[frame] = true
            list[#list + 1] = frame
        end
    end
    for index = 1, tonumber(NUM_GROUP_LOOT_FRAMES) or 4 do add(_G["GroupLootFrame" .. index]) end
    local container = GroupLootContainer
    if container and type(container.rollFrames) == "table" then
        for _, frame in pairs(container.rollFrames) do add(frame) end
    end
    return list
end

function loot:RefreshRolls()
    for _, frame in ipairs(self:RollFrames()) do
        if not self.hookedFrames[frame] and frame.HookScript then
            self.hookedFrames[frame] = true
            frame:HookScript("OnShow", function() self:Soon() end)
            frame:HookScript("OnHide", function(rollFrame) addon.UpgradeIndicators:Set(rollFrame, false) end)
        end
        local rollID = frame:IsShown() and frame.rollID
        local link = rollID and GetLootRollItemLink and GetLootRollItemLink(rollID) or nil
        self:Mark(frame, frame.IconFrame or frame.Icon, link)
    end
end

-- Called with every GearVerdict refresh and after the loot events below.
function loot:Refresh()
    if not C_Item or not C_Item.GetItemStats then return end
    self:Hook()
    self:HideAll()
    self:RefreshLootWindow()
    self:RefreshRolls()
end

-- A moment after a loot event, so the game has filled its own window first.
function loot:Soon()
    if self.queued then return end
    self.queued = true
    C_Timer.After(0.05, function()
        self.queued = false
        self:Refresh()
    end)
end

function loot:Hook()
    if self.hooked or not LootFrame then return end
    self.hooked = true
    if LootFrame and LootFrame.HookScript then
        LootFrame:HookScript("OnShow", function() self:Soon() end)
        LootFrame:HookScript("OnHide", function() self:HideAll() end)
    end
    local box = LootFrame and LootFrame.ScrollBox
    if box and box.RegisterCallback and BaseScrollBoxEvents and BaseScrollBoxEvents.OnDataRangeChanged then
        pcall(box.RegisterCallback, box, BaseScrollBoxEvents.OnDataRangeChanged, function() self:Soon() end, self)
    end
    if LootFrame_Update and hooksecurefunc then hooksecurefunc("LootFrame_Update", function() self:Soon() end) end
end

local events = CreateFrame("Frame")
for _, event in ipairs({ "LOOT_OPENED", "LOOT_SLOT_CLEARED", "LOOT_SLOT_CHANGED", "LOOT_CLOSED",
    "START_LOOT_ROLL", "CANCEL_LOOT_ROLL" }) do
    pcall(events.RegisterEvent, events, event)
end
events:SetScript("OnEvent", function(_, event)
    if not GearVerdictDB or not GearVerdictDB.options then return end
    if event == "LOOT_CLOSED" then
        loot.tries = {}
        loot:HideAll()
    end
    loot:Soon()
end)
