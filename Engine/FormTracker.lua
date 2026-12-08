local _, addon = ...
local tracker = {}
addon.FormTracker = tracker

-- Which role a player really plays in a pair of specs that share one leveling guide (Feral Cat / Feral Bear,
-- Engine/Builds.lua SHARED_LEVELING; agreed with the user 2026-12-08): the seconds spent in combat in each form,
-- counted per character from the level the second form arrives (Cat Form at 20) until 60.
-- Below 60 it decides which talent order "Previous choice" (Wowhead: separate Cat and Bear orders) follows; at 60 it
-- picks Cat or Bear for the player (Builds:LevelNotice).

tracker.FORM_SPELLS = { [768] = "dps", [5487] = "tank", [9634] = "tank" } -- Cat Form, Bear Form, Dire Bear Form
tracker.FORM_IDS = { [1] = "dps", [5] = "tank", [8] = "tank" }           -- GetShapeshiftFormID fallback
tracker.FROM_LEVEL = 20
tracker.MIN_SECONDS = 600   -- 10 minutes of combat in the two forms before the count decides anything
tracker.CLEAR_SHARE = 0.6   -- below 60 the role changes only on a clear lead (no flipping back and forth)

-- "dps", "tank", or nil when the player is in neither form.
function tracker:CurrentRole()
    if GetShapeshiftForm and GetShapeshiftFormInfo then
        local index = GetShapeshiftForm()
        if type(index) == "number" and index > 0 then
            local _, _, _, spellID = GetShapeshiftFormInfo(index)
            if spellID and self.FORM_SPELLS[spellID] then return self.FORM_SPELLS[spellID] end
        end
    end
    local id = GetShapeshiftFormID and GetShapeshiftFormID()
    return id and self.FORM_IDS[id] or nil
end

function tracker:Times()
    local saved = addon.Presets:CharacterValue("formTime")
    return { dps = saved and saved.dps or 0, tank = saved and saved.tank or 0 }
end

function tracker:Add(role, seconds)
    if not role or not seconds or seconds <= 0 then return end
    local times = self:Times()
    times[role] = times[role] + seconds
    addon.Presets:SetCharacterValue("formTime", times)
end

-- Share of the counted combat time spent as tank, and the total seconds; share is nil below MIN_SECONDS.
function tracker:TankShare()
    local times = self:Times()
    local total = times.dps + times.tank
    if total < self.MIN_SECONDS then return nil, total end
    return times.tank / total, total
end

-- Role while leveling: "dps" until there is enough data, then it changes only on a clear lead.
function tracker:LevelingRole()
    local saved = addon.Presets:CharacterValue("levelingRole") or "dps"
    local share = self:TankShare()
    local role = saved
    if share and share >= self.CLEAR_SHARE then role = "tank"
    elseif share and 1 - share >= self.CLEAR_SHARE then role = "dps" end
    if role ~= saved then addon.Presets:SetCharacterValue("levelingRole", role) end
    return role
end

-- Role at 60: the form with more combat time; "dps" without enough data. Returns role, tank share (or nil).
function tracker:FinalRole()
    local share = self:TankShare()
    return (share and share > 0.5) and "tank" or "dps", share
end

-- Counting: only in combat, only for a class with a shared pair, from FROM_LEVEL to 59. The time is kept in memory
-- during a fight and saved when it ends (or on logout).
function tracker:Counting()
    if not GearVerdictDB or not addon.Builds or not addon.Builds:SharedPair() then return false end
    local level = UnitLevel and UnitLevel("player")
    return type(level) == "number" and level >= self.FROM_LEVEL and level < addon.Presets.MAX_LEVEL
end

local pending = { dps = 0, tank = 0 }
function tracker:Flush()
    for role, seconds in pairs(pending) do
        if seconds > 0 then self:Add(role, seconds) end
        pending[role] = 0
    end
end

local frame = CreateFrame and CreateFrame("Frame")
if frame and frame.RegisterEvent then
    local function onUpdate(_, elapsed)
        local role = tracker:CurrentRole()
        if role then pending[role] = pending[role] + elapsed end
    end
    frame:RegisterEvent("PLAYER_REGEN_DISABLED")
    frame:RegisterEvent("PLAYER_REGEN_ENABLED")
    frame:RegisterEvent("PLAYER_LOGOUT")
    frame:SetScript("OnEvent", function(_, event)
        if event == "PLAYER_REGEN_DISABLED" then
            if tracker:Counting() then frame:SetScript("OnUpdate", onUpdate) end
        else
            frame:SetScript("OnUpdate", nil)
            if GearVerdictDB then tracker:Flush() end
        end
    end)
end
