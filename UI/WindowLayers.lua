local _, addon = ...
local layers = {}
addon.WindowLayers = layers

-- How GearVerdict's window (the Control Panel, with its Talents page and Talent Order list) lives next to the game's
-- talent window
-- (user request 2026-11-30):
-- 1. Opening the game's talent window must not close them. The game closes "special" windows when it opens some
--    of its panels; a window of ours hidden in the same moment the talent window opens is shown again.
-- 2. Normal window focus: the window clicked comes to the front. Ours share the talent window's layer (strata)
--    and are top-level (a click raises them); a click on the game's talent window, or its opening, sends ours
--    behind it. Our windows move as one group: clicking or opening any of them brings all of them forward.
--    Nothing of the game's window is changed: only our own windows are raised, lowered or shown.

layers.strata = "MEDIUM"
local ALLOWED = { LOW = true, MEDIUM = true, HIGH = true, DIALOG = true }
local BLIZZARD = { "PlayerSpellsFrame", "ClassTalentFrame", "TalentFrame" }
local SAME_MOMENT = 0.1

local tracked = {}   -- in creation order: { frame, reopen, hiddenAt }
local hooked = {}

-- Our window joins: shared layer, raised on click and when shown. reopen() shows it again (default frame:Show).
function layers:Track(frame, reopen)
    local entry = { frame = frame, reopen = reopen or function() frame:Show() end }
    tracked[#tracked + 1] = entry
    frame:SetFrameStrata(self.strata)
    frame:SetToplevel(true)
    frame:HookScript("OnHide", function() entry.hiddenAt = GetTime() end)
    frame:HookScript("OnShow", function() entry.hiddenAt = nil; layers:BringFront(frame) end)
end

-- All our open windows come to the front together, in their own order (Control Panel, Talents, Talent Order), with
-- `frame` (the one clicked or opened) on top (user request 2026-11-30: the Talents window stayed behind the game's).
function layers:BringFront(frame)
    for _, entry in ipairs(tracked) do
        if entry.frame:IsShown() and entry.frame ~= frame then entry.frame:Raise() end
    end
    if frame and frame:IsShown() then frame:Raise() end
end

-- What the click landed on: the frame under the mouse (GetMouseFoci / GetMouseFocus), walked up to one of our
-- windows or the game's talent window. Without those functions: the front-most of ours under the mouse.
local function topOf(focus, blizzard)
    local guard = 0
    while focus and guard < 50 do
        for _, entry in ipairs(tracked) do
            if focus == entry.frame then return entry.frame end
        end
        if blizzard and focus == blizzard then return blizzard end
        focus = focus.GetParent and focus:GetParent() or nil
        guard = guard + 1
    end
end

local function clicked(blizzard)
    local focus
    if GetMouseFoci then
        local foci = GetMouseFoci()
        focus = type(foci) == "table" and foci[1] or nil
    elseif GetMouseFocus then
        focus = GetMouseFocus()
    end
    if focus then return topOf(focus, blizzard) end
    local best
    for _, entry in ipairs(tracked) do
        local frame = entry.frame
        if frame:IsShown() and frame:IsMouseOver() and (not best or frame:GetFrameLevel() >= best:GetFrameLevel()) then
            best = frame
        end
    end
    if best then return best end
    if blizzard and blizzard:IsMouseOver() then return blizzard end
end

-- Ours behind the game's window: lowered from the top one down, so their own order stays.
function layers:SendBack()
    for index = #tracked, 1, -1 do
        local frame = tracked[index].frame
        if frame:IsShown() then frame:Lower() end
    end
end

local function openTalentWindow()
    for _, name in ipairs(BLIZZARD) do
        local frame = _G[name]
        if frame and frame.IsShown and frame:IsShown() then return frame end
    end
end

local function onTalentShow(blizzard)
    local shownAt = GetTime()
    -- Share its layer so clicks can bring either one to the front.
    local strata = blizzard:GetFrameStrata()
    if ALLOWED[strata] and strata ~= layers.strata then
        layers.strata = strata
        for _, entry in ipairs(tracked) do entry.frame:SetFrameStrata(strata) end
    end
    -- Next frame: the game may close our windows just before or just after it shows its own.
    C_Timer.After(0, function()
        for _, entry in ipairs(tracked) do
            if entry.hiddenAt and math.abs(entry.hiddenAt - shownAt) <= SAME_MOMENT and not entry.frame:IsShown() then
                pcall(entry.reopen)
            end
        end
        layers:SendBack()
    end)
end

local function hookBlizzard()
    for _, name in ipairs(BLIZZARD) do
        local frame = _G[name]
        if frame and frame.HookScript and not hooked[frame] then
            hooked[frame] = true
            frame:HookScript("OnShow", onTalentShow)
        end
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("ADDON_LOADED")
pcall(events.RegisterEvent, events, "GLOBAL_MOUSE_DOWN")
events:SetScript("OnEvent", function(_, event)
    if event == "GLOBAL_MOUSE_DOWN" then
        local blizzard = openTalentWindow()
        local target = clicked(blizzard)
        if not target then return end
        if target == blizzard then layers:SendBack() else layers:BringFront(target) end
    else
        hookBlizzard()
    end
end)
