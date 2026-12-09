local _, addon = ...
local engine = {}
addon.Builds = engine

-- Talent builds of the player's class (data in Data/TalentBuilds.lua). A build is either a classic
-- specialization (follows the leveling guide chosen on the Leveling page) or a hybrid with its own talent
-- order. Picking one replaces the old specialization choice on the Specialization page.

local function classFile() return select(2, UnitClass("player")) end

-- The builds of a class, or nil when we have none for it (the old specialization list is used then).
function engine:List(class)
    local data = addon.TalentBuilds and addon.TalentBuilds.byClass
    return data and data[class or classFile()] or nil
end

function engine:Find(id, class)
    for _, build in ipairs(self:List(class) or {}) do
        if build.id == id then return build end
    end
end

-- Variants at every level (decided with the user 2026-12-09, replaces "only at 60" of 2026-12-08): the first choice
-- is "Leveling" (the leveling guide's talent order); a player who wants to may pick a level 60 build at any level and
-- is led towards it (its own point order). A build without a point order gets no suggestions (NoOrder).
function engine:VariantsOpen()
    return true
end

-- Once (2026-12-09): saved variant and leveling guide choices from before are cleared, so every character starts
-- on "Leveling" (the Icy Veins leveling guide, from Class Codex); the Wowhead guide is no longer offered.
function engine:MigrateEverywhere()
    if GearVerdictDB.variantsEverywhere then return end
    GearVerdictDB.variantsEverywhere = true
    GearVerdictDB.buildChoices = nil
    local options = GearVerdictDB.options
    if options then options.levelingGuide, options.wowheadGuideKept = nil, nil end
end

-- Spec pairs that share one leveling guide (same Icy Veins page, talents and stats; agreed with the user 2026-12-08):
-- below 60 they are one choice ("Feral"). Which of the two is used is estimated from the forms the player fights in
-- (Engine/FormTracker.lua); at 60 the player gets the one they played most (LevelNotice).
engine.SHARED_LEVELING = {
    DRUID = { name = "Feral", dps = 103, tank = 104, dpsForm = "Cat Form", tankForm = "Bear Form" },
}

function engine:SharedPair(class) return self.SHARED_LEVELING[class or classFile()] end

local function inPair(pair, specID) return pair ~= nil and (specID == pair.dps or specID == pair.tank) end

-- True below 60 for a spec of a shared pair (shown and chosen as one).
function engine:Merged(specID, class)
    return addon.Presets ~= nil and addon.Presets:IsLeveling() and inPair(self:SharedPair(class), specID)
end

-- The spec of the pair used while leveling: the role the player fights in (dps until it is clear).
function engine:LevelingSpec(pair)
    local role = addon.FormTracker and addon.FormTracker:LevelingRole() or "dps"
    return pair[role] or pair.dps
end

-- A spec's name as the player sees it now ("Feral" for the shared pair below 60).
function engine:SpecName(specID, class)
    if self:Merged(specID, class) then return self:SharedPair(class).name end
    return addon.SpecDetection:SpecName(specID, class)
end

local function classicOf(list, specID)
    for _, entry in ipairs(list) do
        if entry.classic and entry.spec == specID then return entry end
    end
end

-- Level 60 notice (shown by UI/BuildPicker.lua): the text once per character when the new level is 60 and the class
-- has variants; nil otherwise. `picked` = { spec, role, share } when Cat or Bear was just chosen for the player.
function engine:LevelNoticeText(picked)
    local text = "GearVerdict: you reached level 60! If you have not yet, choose the style you want to play (raid, "
        .. "dungeon, open world, hybrid or PvP) under Variant on the Specialization page."
    if picked then
        local pair = self:SharedPair()
        local name = addon.SpecDetection:SpecName(picked.spec) or "?"
        local form = picked.role == "tank" and pair.tankForm or pair.dpsForm
        if picked.share then
            local percent = math.floor((picked.role == "tank" and picked.share or 1 - picked.share) * 100 + 0.5)
            text = text .. " GearVerdict chose " .. name .. " for you: you spent " .. percent
                .. "% of your fights in " .. form .. "."
        else
            text = text .. " GearVerdict chose " .. name .. " for you (too few fights in " .. pair.dpsForm .. " or "
                .. pair.tankForm .. " were counted to tell)."
        end
        return text .. " You can change it there."
    end
    local saved = addon.Presets:BuildChoice()
    local build = saved and self:Find(saved)
    if build and not build.classic then
        return text .. " Your variant: " .. self:VariantName(build) .. "."
    end
    return text .. " Until you choose, you keep the leveling guide's build."
end

function engine:LevelNotice(level)
    if level ~= addon.Presets.MAX_LEVEL or addon.Presets:CharacterValue("variantsNoticeShown") then return nil end
    local hasVariants = false
    for _, build in ipairs(self:List() or {}) do
        if not build.classic then hasVariants = true end
    end
    if not hasVariants then return nil end
    addon.Presets:SetCharacterValue("variantsNoticeShown", true)
    -- A player on the shared leveling guide gets Cat or Bear by the forms they fought in.
    local picked
    local pair, saved = self:SharedPair(), addon.Presets:BuildChoice()
    local build = saved and self:Find(saved) or classicOf(self:List(), addon.Presets:ManualSpecID())
    if build and build.classic and inPair(pair, build.spec) and addon.FormTracker then
        local role, share = addon.FormTracker:FinalRole()
        local classic = classicOf(self:List(), pair[role])
        if classic then
            self:Choose(classic.id)
            picked = { spec = classic.spec, role = role, share = share }
        end
    end
    return self:LevelNoticeText(picked)
end

-- The build the player picked, or the classic build matching an older specialization choice.
local function saved(self, list)
    local id = addon.Presets:BuildChoice()
    local build = id and self:Find(id)
    if build and not build.classic and not self:VariantsOpen() then
        return classicOf(list, self:SpecOf(build)) or build
    end
    if build then return build end
    local spec = addon.Presets:ManualSpecID()
    for _, entry in ipairs(list) do
        if entry.classic and entry.spec == spec then return entry end
    end
end

function engine:Chosen()
    local list = self:List()
    if not list or not addon.Presets then return nil end
    local build = saved(self, list)
    -- Below 60 the shared pair follows the role the player fights in.
    if build and build.classic and self:Merged(build.spec) then
        return classicOf(list, self:LevelingSpec(self:SharedPair())) or build
    end
    return build
end

-- id = nil: no build, no recommendations.
function engine:Choose(id)
    local build = id and self:Find(id)
    addon.Presets:SetBuildChoice(build and build.id or nil)
    -- Classic builds are the plain specialization choice; hybrids keep it as it was (gear uses their gearSpec).
    if build and build.classic then addon.Presets:SetManualSpecID(build.spec)
    elseif not build then addon.Presets:SetManualSpecID(nil) end
end

-- Two-step choice (2026-11-21): first the specialization, then a variant of it. A build belongs to the spec whose
-- weights it uses (classic builds: spec; Wowhead builds: gearSpec = the spec page they come from).
-- Exception (user's finding 2026-11-21): a build with NO points in its page's tree is not that spec (Warrior
-- "Protection: Dual Wield" 20/31/0, Paladin "Protection: Offensive Off" 23/0/28). It belongs to the spec of the tree
-- holding most of its points (Fury, Retribution). Which tree is a spec's: the tree its classic build fills most.
local function mostIndex(trees)
    local best = 1
    for index = 2, 3 do if trees[index] > trees[best] then best = index end end
    return best
end

function engine:TreeOf(specID, class)
    for _, build in ipairs(self:List(class) or {}) do
        if build.classic and build.spec == specID and build.trees then return mostIndex(build.trees) end
    end
end

function engine:SpecOf(build, class)
    if not build then return nil end
    if build.classic then return build.spec or build.gearSpec end
    local page = build.gearSpec
    local tree = build.trees and self:TreeOf(page, class)
    if not tree or build.trees[tree] > 0 then return page end
    local wanted = mostIndex(build.trees)
    for _, entry in ipairs(self:List(class) or {}) do
        if entry.classic and entry.trees and mostIndex(entry.trees) == wanted then return entry.spec end
    end
    return page
end

-- True when the build was moved away from its page's spec (see SpecOf).
function engine:Moved(build)
    return build ~= nil and not build.classic and self:SpecOf(build) ~= build.gearSpec
end

-- The name shown in tooltips and the status line: the spec it is judged as, then the variant.
-- A moved build says where the guide lists it: "Fury: Dual Wield (Protection page)".
function engine:DisplayName(build)
    if not build then return "" end
    if not self:Moved(build) then return build.name end
    local spec = addon.SpecDetection:SpecName(self:SpecOf(build)) or "?"
    local page = build.name:match("^([^:]+):") or "?"
    return spec .. ": " .. self:VariantName(build) .. " (" .. page .. " page)"
end

-- The weapon setup in plain words for the Weapons line (user request 2026-11-21): only WHAT to hold
-- ("One-hand weapon + shield", "Two one-hand weapons", "Two-handed weapon"). Returns setup, detail: detail is the
-- guide's own weapon text when it says more than the setup (speed, a named weapon) and goes into the description.
-- Setup: from the guide's text when it names one, else from the spec's weapon guide (Data/WeaponGuide.lua).
function engine:WeaponSetup(build)
    if not build then return nil end
    local text = build.weapons
    local lower = text and text:lower() or ""
    if lower:find("dual wield") or lower:find("two one%-hand") then
        return "Two one-hand weapons (dual wield)", nil
    end
    if lower:find("two%-hand") then
        local detail = text ~= "Two-handed weapon" and text or nil
        return "Two-handed weapon", detail
    end
    local guide = addon.WeaponGuide and addon.WeaponGuide:Get(self:SpecOf(build)) or {}
    local setups = guide.setups
    local setup
    if setups and setups.shield then
        setup = "One-hand weapon + shield"
    elseif setups and setups.twohand and setups.dual then
        setup = "Two-handed weapon, or two one-hand weapons"
    elseif setups and setups.twohand then
        setup = "Two-handed weapon"
    elseif setups and setups.dual then
        setup = "Two one-hand weapons (dual wield)"
    elseif guide.ranged then
        setup = "Ranged weapon (bow, gun or crossbow) + any melee weapon"
    else
        setup = "Any weapon setup (judged by its stats)"
    end
    return setup, text
end

-- Defense share of a build's talent points, for the Defense <-> Offense meter (every spec except healers).
-- Defense = points in the defensive tree: Protection for Warrior/Paladin, Feral Combat for a Druid bear build.
-- Classes or specs without one are pure damage: share 0 ("Offense 100%"). Counted from the guide's points.
-- Returns share, defensive points, total points, defensive tree name (nil when there is none); nil for healers.
engine.HEALER_SPECS = { [65] = true, [105] = true, [256] = true, [257] = true, [264] = true }
engine.DEFENSE_TREE = { WARRIOR = 3, PALADIN = 2 }
function engine:DefenseShare(build, class)
    class = class or select(2, UnitClass("player"))
    local spec = self:SpecOf(build, class)
    if not spec or self.HEALER_SPECS[spec] or not build.trees then return nil end
    -- The shared leveling guide (Feral below 60) is for both roles: no meter.
    if self:Merged(spec, class) then return nil end
    local total = build.trees[1] + build.trees[2] + build.trees[3]
    if total <= 0 then return nil end
    local tree = self.DEFENSE_TREE[class]
    if class == "DRUID" and spec == 104 then tree = self:TreeOf(104, class) end
    local names = addon.TalentBuilds.treeNames and addon.TalentBuilds.treeNames[class]
    if not tree then return 0, 0, total, nil end
    return build.trees[tree] / total, build.trees[tree], total, names and names[tree]
end

-- The specializations that have builds, in the class's own order: { id, name }. Below 60 a shared pair is one
-- entry ("Feral", id = the spec of the role the player fights in).
function engine:Specs(class)
    local specs, seen, merged = {}, {}, false
    for _, build in ipairs(self:List(class) or {}) do seen[self:SpecOf(build, class) or 0] = true end
    for _, spec in ipairs(addon.SpecDetection:ClassSpecs(class) or {}) do
        if seen[spec.id] and self:Merged(spec.id, class) then
            if not merged then
                local pair = self:SharedPair(class)
                specs[#specs + 1] = { id = class and pair.dps or self:LevelingSpec(pair), name = pair.name }
                merged = true
            end
        elseif seen[spec.id] then
            specs[#specs + 1] = spec
        end
    end
    return specs
end

-- The builds of one specialization (classic first, then the guide's order). Below 60 a shared pair ("Feral") is
-- one entry: its one classic build ("Leveling") and the level 60 builds of both specs.
function engine:ForSpec(specID, class)
    local builds = {}
    local pair = self:Merged(specID, class) and self:SharedPair(class)
    for _, build in ipairs(self:List(class) or {}) do
        local spec = self:SpecOf(build, class)
        if spec == specID or (pair and inPair(pair, spec) and not build.classic) then builds[#builds + 1] = build end
    end
    return builds
end

-- Picking a specialization picks its classic build (or its first build when it has no classic one).
function engine:ChooseSpec(specID)
    local first = specID and self:ForSpec(specID)[1]
    self:Choose(first and first.id or nil)
end

-- The variant's name without the spec in front: "Protection: Fury-Prot" -> "Fury-Prot"; classic -> "Classic".
function engine:VariantName(build)
    if not build then return "" end
    if build.classic then return "Leveling" end
    return (build.name:gsub("^[^:]+:%s*", ""))
end

-- "Arms 3 | Fury 31 | Protection 17" (tree names from the data; numbers only when they are missing).
function engine:TreesText(build, class)
    local t = build.trees
    if not t then return "" end
    local names = addon.TalentBuilds.treeNames and addon.TalentBuilds.treeNames[class or select(2, UnitClass("player"))]
    if not names then return t[1] .. " / " .. t[2] .. " / " .. t[3] end
    return ("%s %d  |  %s %d  |  %s %d"):format(names[1], t[1], names[2], t[2], names[3], t[3])
end

-- Leveling steps of a hybrid build: one per level, { level, tree, talent, rank, max, spellID }.
local expanded = {}
function engine:Steps(build)
    if not build or not build.order then return nil end
    if expanded[build.id] then return expanded[build.id] end
    local talents = addon.TalentBuilds.talents
    local first = addon.TalentAdvisor and addon.TalentAdvisor.FIRST_LEVEL or 10
    local steps, ranks = {}, {}
    for index, spellID in ipairs(build.order) do
        local talent = talents[spellID]
        if talent then
            ranks[spellID] = (ranks[spellID] or 0) + 1
            steps[#steps + 1] = { level = first + index - 1, tree = talent[2], talent = talent[1],
                rank = ranks[spellID], max = talent[3], spellID = spellID }
        end
    end
    expanded[build.id] = steps
    return steps
end

-- True for a guide build that gives no point order (2026-11-26: points per tree only; 2026-12-09: builds that Class
-- Codex gives only as their points at 60, data field points). GearVerdict neither suggests nor places talents for
-- those, and the Talent Order list is off.
function engine:NoOrder(build)
    return build ~= nil and not build.classic and not build.order
end

-- The finished tree of a build without an order (data field points = { [spellID] = rank }): one step per talent at
-- its final rank, without levels; nil when the build has no such data.
function engine:FinalSteps(build)
    if not build or not build.points then return nil end
    local talents, steps = addon.TalentBuilds.talents, {}
    for spellID, rank in pairs(build.points) do
        local talent = talents[spellID]
        steps[#steps + 1] = { tree = talent and talent[2], talent = talent and talent[1], rank = rank,
            max = talent and talent[3], spellID = spellID }
    end
    return steps
end

-- Where the build's points go, one step per level: its own order, or the chosen leveling guide for a classic
-- build; nil when the guide gives no order.
function engine:PointSteps(build)
    if not build or self:NoOrder(build) then return nil end
    if build.order then return self:Steps(build) end
    return addon.TalentAdvisor and addon.TalentAdvisor:Steps(build.spec) or nil
end

-- Where a build comes from (2026-11-26, Icy Veins builds next to Wowhead's).
-- SourceNames: the guides a build comes from, for the variant list's tooltip (classic builds: the leveling guide
-- chosen on the Leveling page). The list rows show no source mark: it cut the names (user, 2026-11-26).
function engine:SourceNames(build)
    if not build then return {} end
    if build.classic then
        local guide = addon.TalentAdvisor and addon.TalentAdvisor:GuideName()
        return guide and { guide } or {}
    end
    if build.sources then return build.sources end
    local first = build.source and build.source:match("^([^,]+)")
    return first and { first } or {}
end

-- "Source: Wowhead (updated 2026/11/04), Icy Veins (updated 2026/11/04)." for the end of the description.
function engine:SourceText(build)
    if not build or build.classic then return nil end
    local parts = {}
    for _, text in ipairs({ build.source, build.alsoSource }) do
        local name = text:match("^([^,]+)")
        local date = text:match("updated ([%d/]+)")
        if name then parts[#parts + 1] = date and (name .. " (updated " .. date .. ")") or name end
    end
    if #parts == 0 then return nil end
    return "Source: " .. table.concat(parts, ", ") .. "."
end

-- The names of a build's key talents (data field key), at most `limit` (default 4), for the description line.
function engine:KeyNames(build, limit)
    local names = {}
    for _, spellID in ipairs(build and build.key or {}) do
        local talent = addon.TalentBuilds.talents[spellID]
        if talent and #names < (limit or 4) then names[#names + 1] = talent[1] end
    end
    return names
end
