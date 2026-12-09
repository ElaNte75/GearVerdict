local _, addon = ...
-- Warrior talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.WARRIOR
if not list then return end

builds.talents[12163] = builds.talents[12163] or { "Two-Handed Weapon Specialization", "arms", 3 }
builds.talents[12282] = builds.talents[12282] or { "Improved Heroic Strike", "arms", 3 }
builds.talents[12285] = builds.talents[12285] or { "Improved Charge", "arms", 2 }
builds.talents[12286] = builds.talents[12286] or { "Improved Rend", "arms", 3 }
builds.talents[12287] = builds.talents[12287] or { "Improved Thunder Clap", "protection", 3 }
builds.talents[12290] = builds.talents[12290] or { "Improved Overpower", "arms", 2 }
builds.talents[12292] = builds.talents[12292] or { "Sweeping Strikes", "arms", 1 }
builds.talents[12294] = builds.talents[12294] or { "Mortal Strike", "arms", 1 }
builds.talents[12295] = builds.talents[12295] or { "Improved Tactical Mastery", "arms", 3 }
builds.talents[12296] = builds.talents[12296] or { "Anger Management", "arms", 1 }
builds.talents[12297] = builds.talents[12297] or { "Anticipation", "protection", 5 }
builds.talents[12298] = builds.talents[12298] or { "Shield Specialization", "protection", 5 }
builds.talents[12301] = builds.talents[12301] or { "Improved Bloodrage", "protection", 2 }
builds.talents[12308] = builds.talents[12308] or { "Improved Sunder Armor", "protection", 3 }
builds.talents[12311] = builds.talents[12311] or { "Improved Shield Bash", "protection", 2 }
builds.talents[12312] = builds.talents[12312] or { "Improved Shield Wall", "protection", 2 }
builds.talents[12317] = builds.talents[12317] or { "Enrage", "fury", 5 }
builds.talents[12319] = builds.talents[12319] or { "Flurry", "fury", 3 }
builds.talents[12320] = builds.talents[12320] or { "Cruelty", "fury", 5 }
builds.talents[12322] = builds.talents[12322] or { "Unbridled Wrath", "fury", 5 }
builds.talents[12323] = builds.talents[12323] or { "Piercing Howl", "fury", 1 }
builds.talents[12328] = builds.talents[12328] or { "Death Wish", "fury", 1 }
builds.talents[12792] = builds.talents[12792] or { "Defiance", "protection", 3 }
builds.talents[12797] = builds.talents[12797] or { "Improved Revenge", "protection", 3 }
builds.talents[12809] = builds.talents[12809] or { "Concussion Blow", "protection", 1 }
builds.talents[12834] = builds.talents[12834] or { "Deep Wounds", "arms", 3 }
builds.talents[12862] = builds.talents[12862] or { "Improved Slam", "arms", 2 }
builds.talents[12975] = builds.talents[12975] or { "Last Stand", "protection", 1 }
builds.talents[16462] = builds.talents[16462] or { "Deflection", "arms", 5 }
builds.talents[16487] = builds.talents[16487] or { "Blood Craze", "fury", 3 }
builds.talents[16493] = builds.talents[16493] or { "Impale", "arms", 2 }
builds.talents[16538] = builds.talents[16538] or { "Bastion", "protection", 5 }
builds.talents[20500] = builds.talents[20500] or { "Improved Berserker Rage", "fury", 2 }
builds.talents[20502] = builds.talents[20502] or { "Improved Execute", "fury", 2 }
builds.talents[23584] = builds.talents[23584] or { "Dual Wield Specialization", "fury", 5 }
builds.talents[23881] = builds.talents[23881] or { "Bloodthirst", "fury", 1 }
builds.talents[23922] = builds.talents[23922] or { "Shield Slam", "protection", 1 }
builds.talents[29787] = builds.talents[29787] or { "Focused Rage", "protection", 3 }
builds.talents[1289682] = builds.talents[1289682] or { "Bloodthrill", "arms", 2 }
builds.talents[1290261] = builds.talents[1290261] or { "Weaponmaster", "arms", 5 }
builds.talents[1310222] = builds.talents[1310222] or { "Spearing Strike", "arms", 1 }
builds.talents[1310315] = builds.talents[1310315] or { "Improved Whirlwind", "fury", 2 }
builds.talents[1310316] = builds.talents[1310316] or { "Master of Defense", "protection", 2 }
builds.talents[1310317] = builds.talents[1310317] or { "Vanguard", "protection", 1 }
builds.talents[1323963] = builds.talents[1323963] or { "Furious Precision", "fury", 3 }
builds.talents[1323964] = builds.talents[1323964] or { "Lingering Rage", "fury", 5 }
builds.talents[1323967] = builds.talents[1323967] or { "Gore Drinker", "fury", 2 }
builds.talents[1329555] = builds.talents[1329555] or { "Reckless Swings", "fury", 1 }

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

add({ id = "iv-warrior-71-1",
    name = "Arms: Mortal Strike Two-Hander",
    gearSpec = 71,
    trees = { 32, 17, 2 },
    source = "Icy Veins via Class Codex (2026-12-09): Mortal Strike Two Handed Build",
    sources = { "Icy Veins" },
    description = "Two-handed Arms build around Mortal Strike. Sweeping Strikes helps when two enemies stand close, and Bloodthrill makes Rend worth keeping up.",
    order = { 12282, 12282, 12282, 12286, 12286, 12286, 12295, 12295, 12295, 12290, 12290, 12296, 12834, 12834, 12834, 
        1310222, 12163, 12163, 12163, 16493, 16493, 1289682, 1289682, 12292, 1290261, 1290261, 1290261, 1290261, 1290261, 12862, 
        12862, 12294, 12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322, 12322, 12322, 12317, 12317, 12317, 
        12317, 12317, 1329555, 20502, 12301, 12301 } })

add({ id = "iv-warrior-72-1",
    name = "Fury: Bloodthirst Dual Wield",
    gearSpec = 72,
    trees = { 18, 33, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): Bloodthirst Dual Wield Build",
    sources = { "Icy Veins" },
    description = "Dual wield Fury with Bloodthirst, Whirlwind and Flurry: strong against one target, and Whirlwind and Cleave help against small groups.",
    order = { 12282, 12282, 12282, 12286, 12286, 12286, 12295, 12295, 12295, 12290, 12296, 12834, 12834, 12834, 12290, 
        16493, 16493, 12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322, 12322, 12322, 1323963, 1323963, 1323963, 
        12317, 12317, 23584, 23584, 23584, 23584, 23584, 1329555, 12328, 20500, 20500, 12317, 1310315, 1310315, 12319, 
        12319, 12319, 23881, 1310222, 12317, 12317 } })

add({ id = "iv-warrior-73-1",
    name = "Protection: Raid",
    gearSpec = 73,
    trees = { 5, 15, 31 },
    source = "Icy Veins via Class Codex (2026-12-09): Raid Build",
    sources = { "Icy Veins" },
    description = "Defensive raid build that puts more points into reducing incoming damage, with Deflection and Anticipation.",
    order = { 12298, 12298, 12298, 12298, 12298, 12297, 12297, 12297, 12297, 12297, 12975, 1310316, 1310316, 12797, 12797, 
        12797, 12792, 12792, 12792, 1310317, 12312, 12312, 12809, 29787, 29787, 16538, 16538, 16538, 16538, 16538, 
        23922, 16462, 16462, 16462, 16462, 16462, 12320, 12320, 12320, 12320, 12320, 1323964, 1323964, 1323964, 1323964, 
        1323964, 12317, 12317, 12317, 12317, 12317 } })

add({ id = "iv-warrior-73-2",
    name = "Protection: Dungeon Farming",
    gearSpec = 73,
    trees = { 2, 17, 32 },
    source = "Icy Veins via Class Codex (2026-12-09): Dungeon Farming Build",
    sources = { "Icy Veins" },
    description = "For dungeons while gearing up: more Rage and cheaper attacks, with Piercing Howl when you need to kite.",
    order = { 12298, 12298, 12298, 12298, 12298, 12797, 12797, 12797, 12287, 12287, 12975, 1310316, 1310316, 12792, 12792, 
        12792, 12287, 1310317, 12311, 12311, 29787, 29787, 29787, 12809, 12312, 16538, 16538, 16538, 16538, 16538, 
        23922, 12320, 12320, 12320, 12320, 12320, 1323964, 1323964, 1323964, 1323964, 1323964, 12323, 12317, 12317, 12317, 
        12317, 1329555, 12317, 12312, 16462, 16462 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
