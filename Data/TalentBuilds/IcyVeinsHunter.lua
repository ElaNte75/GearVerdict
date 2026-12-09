local _, addon = ...
-- Hunter talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.HUNTER
if not list then return end

builds.talents[19159] = builds.talents[19159] or { "Savage Strikes", "survival", 2 }
builds.talents[19168] = builds.talents[19168] or { "Lightning Reflexes", "survival", 5 }
builds.talents[19184] = builds.talents[19184] or { "Entrapment", "survival", 5 }
builds.talents[19239] = builds.talents[19239] or { "Clever Traps", "survival", 2 }
builds.talents[19255] = builds.talents[19255] or { "Survivalist", "survival", 5 }
builds.talents[19263] = builds.talents[19263] or { "Deterrence", "survival", 1 }
builds.talents[19290] = builds.talents[19290] or { "Surefooted", "survival", 3 }
builds.talents[19295] = builds.talents[19295] or { "Deflection", "survival", 5 }
builds.talents[19376] = builds.talents[19376] or { "Survival Tactics", "survival", 2 }
builds.talents[19416] = builds.talents[19416] or { "Efficiency", "marksmanship", 5 }
builds.talents[19426] = builds.talents[19426] or { "Lethal Attacks", "marksmanship", 5 }
builds.talents[19454] = builds.talents[19454] or { "Improved Arcane Shot", "marksmanship", 5 }
builds.talents[19461] = builds.talents[19461] or { "Barrage", "marksmanship", 3 }
builds.talents[19485] = builds.talents[19485] or { "Mortal Shots", "marksmanship", 5 }
builds.talents[19498] = builds.talents[19498] or { "Hawk Eye", "marksmanship", 3 }
builds.talents[19503] = builds.talents[19503] or { "Scatter Shot", "marksmanship", 1 }
builds.talents[19507] = builds.talents[19507] or { "Ranged Weapon Specialization", "marksmanship", 5 }
builds.talents[19552] = builds.talents[19552] or { "Deadly Aspects", "beast-mastery", 5 }
builds.talents[19559] = builds.talents[19559] or { "Pathfinding", "beast-mastery", 2 }
builds.talents[19574] = builds.talents[19574] or { "Bestial Wrath", "beast-mastery", 1 }
builds.talents[19577] = builds.talents[19577] or { "Intimidation", "beast-mastery", 1 }
builds.talents[19583] = builds.talents[19583] or { "Endurance Training", "beast-mastery", 5 }
builds.talents[19590] = builds.talents[19590] or { "Bestial Discipline", "beast-mastery", 2 }
builds.talents[19596] = builds.talents[19596] or { "Bestial Swiftness", "beast-mastery", 1 }
builds.talents[19598] = builds.talents[19598] or { "Ferocity", "beast-mastery", 5 }
builds.talents[19616] = builds.talents[19616] or { "Unleashed Fury", "beast-mastery", 5 }
builds.talents[19621] = builds.talents[19621] or { "Frenzy", "beast-mastery", 5 }
builds.talents[24293] = builds.talents[24293] or { "Improved Tracking", "survival", 5 }
builds.talents[24443] = builds.talents[24443] or { "Improved Revive Pet", "beast-mastery", 2 }
builds.talents[415370] = builds.talents[415370] or { "Lone Wolf", "marksmanship", 1 }
builds.talents[415405] = builds.talents[415405] or { "Rapid Killing", "marksmanship", 2 }
builds.talents[440529] = builds.talents[440529] or { "Resourcefulness", "survival", 2 }
builds.talents[1223755] = builds.talents[1223755] or { "Focused Fire", "beast-mastery", 2 }
builds.talents[1223984] = builds.talents[1223984] or { "Careful Aim", "marksmanship", 5 }
builds.talents[1223987] = builds.talents[1223987] or { "Rapid Recuperation", "marksmanship", 2 }
builds.talents[1293241] = builds.talents[1293241] or { "Summon Hawk", "beast-mastery", 1 }
builds.talents[1299346] = builds.talents[1299346] or { "Trueshot Aura", "marksmanship", 1 }
builds.talents[1310496] = builds.talents[1310496] or { "Survivalist's Discipline", "survival", 2 }
builds.talents[1310532] = builds.talents[1310532] or { "Expose Prey", "survival", 2 }
builds.talents[1310533] = builds.talents[1310533] or { "Lacerating Strikes", "survival", 1 }
builds.talents[1310627] = builds.talents[1310627] or { "Predator's Edge", "survival", 5 }
builds.talents[1310661] = builds.talents[1310661] or { "Improved Stings", "marksmanship", 3 }
builds.talents[1310687] = builds.talents[1310687] or { "Sniper Shot", "marksmanship", 1 }
builds.talents[1317257] = builds.talents[1317257] or { "Strider Kick", "survival", 1 }

local function points(build)
    if build.points then return build.points end
    local count = {}
    for _, id in ipairs(build.order or {}) do count[id] = (count[id] or 0) + 1 end
    return count
end
local function same(a, b)
    for id, n in pairs(a) do if b[id] ~= n then return false end end
    for id, n in pairs(b) do if a[id] ~= n then return false end end
    return true
end
-- Only the Class Codex builds are offered (decided with the user 2026-12-09); the Wowhead builds of
-- <Class>Builds.lua are removed below. A Wowhead build with exactly the same points gives this build its
-- point order (when Class Codex has none), weapons and key talents.
local function wowhead(build) return not build.classic and not (build.sources and build.sources[1] == "Icy Veins") end
local function add(build)
    local mine = points(build)
    for _, other in ipairs(list) do
        if wowhead(other) and other.order and same(points(other), mine) then
            if not build.order then build.order, build.points = other.order, nil end
            build.weapons, build.key = build.weapons or other.weapons, build.key or other.key
            break
        end
    end
    list[#list + 1] = build
end

add({ id = "iv-hunter-253-1",
    name = "Beast Mastery: PvE",
    gearSpec = 253,
    trees = { 31, 20, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): PvE Talent Build",
    sources = { "Icy Veins" },
    description = "The most damage for dungeons and raids: deep Beast Mastery for the pet plus Marksmanship damage talents.",
    order = { 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19596, 19616, 19616, 19616, 19616, 
        19616, 1293241, 19598, 19598, 19598, 19598, 19598, 19577, 19590, 19590, 19621, 19621, 19621, 19621, 19621, 
        19574, 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661, 415405, 
        415405, 19485, 19485, 19485, 19485, 19485 } })

add({ id = "iv-hunter-253-2",
    name = "Beast Mastery: PvP / World / Leveling",
    gearSpec = 253,
    trees = { 31, 3, 17 },
    source = "Icy Veins via Class Codex (2026-12-09): Beast Mastery Hunter PvP / World / Leveling Talent Build",
    sources = { "Icy Veins" },
    description = "For PvP, the open world and leveling: trades some small damage boosts for strong utility talents.",
    order = { 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19559, 19559, 19596, 19616, 19616, 
        19616, 19616, 19616, 1293241, 19598, 19598, 19598, 19598, 19598, 19577, 19590, 19590, 19621, 19621, 19621, 
        19574, 24293, 24293, 24293, 24293, 24293, 19184, 19184, 19184, 19184, 19184, 19290, 19290, 19290, 19239, 
        19376, 19498, 19498, 19498, 19263, 19376 } })

add({ id = "iv-hunter-254-1",
    name = "Marksmanship: Lone Wolf PvE",
    gearSpec = 254,
    trees = { 5, 41, 5 },
    source = "Icy Veins via Class Codex (2026-12-09): Lone Wolf PvE Talent Build",
    sources = { "Icy Veins" },
    description = "Marksmanship without a pet (Lone Wolf): goes deep into Marksmanship for the most ranged damage.",
    order = { 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661, 415405, 415405, 
        19485, 19485, 19485, 19485, 19485, 1299346, 1223987, 1223987, 19461, 19461, 19461, 19507, 19507, 19507, 19507, 
        19507, 1310687, 24293, 24293, 24293, 24293, 24293, 19552, 19552, 19552, 19552, 19552, 19416, 19416, 19416, 
        19416, 19498, 19498, 19498, 19416, 415370 } })

add({ id = "iv-hunter-254-2",
    name = "Marksmanship: Pet PvE",
    gearSpec = 254,
    trees = { 16, 31, 4 },
    source = "Icy Veins via Class Codex (2026-12-09): Pet PvE Talent Build",
    sources = { "Icy Veins" },
    description = "Marksmanship damage with a pet: the Marksmanship talents plus Beast Mastery talents for the pet.",
    order = { 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661, 415405, 415405, 
        19485, 19485, 19485, 19485, 19485, 1299346, 1223987, 1223987, 19461, 19461, 19507, 19507, 19507, 19507, 19507, 
        1310687, 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19616, 19616, 19616, 19616, 
        1293241, 19596, 24293, 24293, 24293, 24293 } })

add({ id = "iv-hunter-254-3",
    name = "Marksmanship: PvP / World / Leveling",
    gearSpec = 254,
    trees = { 18, 33, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): PvP / World / Leveling Talent Build",
    sources = { "Icy Veins" },
    description = "For PvP, the open world and leveling: trades some small damage boosts for strong utility talents.",
    order = { 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 415405, 415405, 19485, 19485, 
        19485, 19485, 19485, 1299346, 1223987, 1223987, 19461, 19461, 19507, 19507, 19507, 19507, 19507, 1310687, 19552, 
        19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19616, 19616, 19616, 19616, 1293241, 19596, 
        19559, 19559, 19503, 19498, 19498, 19498 } })

add({ id = "iv-hunter-255-cx6",
    name = "Survival: Melee Weaving Hunter",
    gearSpec = 255,
    trees = { 0, 20, 31 },
    source = "Icy Veins via Class Codex (2026-12-09): Melee Weaving Hunter Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [19159] = 2, [19168] = 5, [19239] = 2, [19255] = 3, [19290] = 3, [19416] = 1, [19426] = 5, [19485] = 4, [24293] = 5, [415370] = 1, [440529] = 2, [1223984] = 5, [1299346] = 1, [1310532] = 2, [1310533] = 1, [1310627] = 5, [1310661] = 3, [1317257] = 1 } })

add({ id = "iv-hunter-255-1",
    name = "Survival: Melee Hunter",
    gearSpec = 255,
    trees = { 18, 8, 25 },
    source = "Icy Veins via Class Codex (2026-12-09): Melee Hunter Build",
    sources = { "Icy Veins" },
    description = "The full melee Survival Hunter, with Beast Mastery talents for the pet. The guide calls its Survival builds simulated and subject to change.",
    order = { 19426, 19426, 19426, 19426, 19426, 24293, 24293, 24293, 24293, 24293, 19159, 19159, 19255, 19255, 19255, 
        19290, 19290, 19290, 19239, 19239, 1310627, 1310627, 1310627, 1310627, 1310627, 1310532, 1310532, 1310496, 1310496, 1317257, 
        1223984, 1223984, 1223984, 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 19583, 19583, 19583, 19616, 19616, 
        19616, 19616, 19616, 1293241, 19598, 19598 } })

add({ id = "iv-hunter-255-2",
    name = "Survival: Melee-Weaving Ranged",
    gearSpec = 255,
    trees = { 0, 21, 30 },
    source = "Icy Veins via Class Codex (2026-12-09): Melee-Weaving Ranged Talent Build",
    sources = { "Icy Veins" },
    description = "Mostly ranged Survival that also uses melee attacks between shots. The guide calls its Survival builds simulated and subject to change.",
    order = { 19426, 19426, 19426, 19426, 19426, 24293, 24293, 24293, 24293, 24293, 19159, 19159, 19255, 19255, 19255, 
        19290, 19290, 19290, 19239, 19239, 1310627, 1310627, 1310627, 1310627, 1310627, 1310532, 1310532, 440529, 440529, 1317257, 
        19168, 19168, 19168, 19168, 19168, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661, 415370, 19454, 
        1299346, 19485, 19485, 19485, 19485, 19485 } })

add({ id = "iv-hunter-255-3",
    name = "Survival: Ranged-Only",
    gearSpec = 255,
    trees = { 1, 20, 30 },
    source = "Icy Veins via Class Codex (2026-12-09): Ranged-Only Talent Build",
    sources = { "Icy Veins" },
    description = "Survival played only at range, with Marksmanship damage talents. The guide calls its Survival builds simulated and subject to change.",
    order = { 19426, 19426, 19426, 19426, 19426, 24293, 24293, 24293, 24293, 24293, 19159, 19159, 19255, 19255, 19255, 
        19290, 19290, 19290, 19239, 19239, 19255, 19255, 19376, 19376, 19295, 440529, 440529, 1310532, 1310532, 19295, 
        19168, 19168, 19168, 19168, 19168, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661, 19416, 415370, 
        1299346, 19485, 19485, 19485, 19485, 19552 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
