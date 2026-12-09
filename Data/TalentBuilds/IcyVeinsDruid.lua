local _, addon = ...
-- Druid talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.DRUID
if not list then return end

builds.talents[5570] = builds.talents[5570] or { "Insect Swarm", "balance", 1 }
builds.talents[16814] = builds.talents[16814] or { "Improved Wrath", "balance", 5 }
builds.talents[16819] = builds.talents[16819] or { "Nature's Reach", "balance", 2 }
builds.talents[16821] = builds.talents[16821] or { "Moon and Stars", "balance", 2 }
builds.talents[16845] = builds.talents[16845] or { "Moonglow", "balance", 3 }
builds.talents[16850] = builds.talents[16850] or { "Improved Starfire", "balance", 2 }
builds.talents[16880] = builds.talents[16880] or { "Nature's Grace", "balance", 1 }
builds.talents[16909] = builds.talents[16909] or { "Vengeance", "balance", 5 }
builds.talents[16929] = builds.talents[16929] or { "Thick Hide", "feral-combat", 3 }
builds.talents[16934] = builds.talents[16934] or { "Ferocity", "feral-combat", 5 }
builds.talents[16942] = builds.talents[16942] or { "Sharpened Claws", "feral-combat", 2 }
builds.talents[16947] = builds.talents[16947] or { "Feral Instinct", "feral-combat", 3 }
builds.talents[16958] = builds.talents[16958] or { "Blood Frenzy", "feral-combat", 2 }
builds.talents[16966] = builds.talents[16966] or { "Shredding Attacks", "feral-combat", 3 }
builds.talents[16972] = builds.talents[16972] or { "Predatory Strikes", "feral-combat", 3 }
builds.talents[16998] = builds.talents[16998] or { "Savage Fury", "feral-combat", 2 }
builds.talents[17002] = builds.talents[17002] or { "Feral Swiftness", "feral-combat", 2 }
builds.talents[17003] = builds.talents[17003] or { "Heart of the Wild", "restoration", 5 }
builds.talents[17007] = builds.talents[17007] or { "Leader of the Pack", "feral-combat", 1 }
builds.talents[17056] = builds.talents[17056] or { "Furor", "feral-combat", 5 }
builds.talents[17063] = builds.talents[17063] or { "Nature's Focus", "restoration", 5 }
builds.talents[17069] = builds.talents[17069] or { "Naturalist", "restoration", 5 }
builds.talents[17074] = builds.talents[17074] or { "Improved Regrowth", "restoration", 5 }
builds.talents[17104] = builds.talents[17104] or { "Gift of Nature", "restoration", 5 }
builds.talents[17106] = builds.talents[17106] or { "Reflection", "restoration", 3 }
builds.talents[17111] = builds.talents[17111] or { "Improved Rejuvenation", "restoration", 3 }
builds.talents[17116] = builds.talents[17116] or { "Nature's Swiftness", "restoration", 1 }
builds.talents[18562] = builds.talents[18562] or { "Swiftmend", "restoration", 1 }
builds.talents[24858] = builds.talents[24858] or { "Moonkin Form", "balance", 1 }
builds.talents[407995] = builds.talents[407995] or { "Primal Bite", "feral-combat", 1 }
builds.talents[408120] = builds.talents[408120] or { "Wild Growth", "restoration", 1 }
builds.talents[408248] = builds.talents[408248] or { "Eclipse", "balance", 3 }
builds.talents[408258] = builds.talents[408258] or { "Dreamstate", "balance", 5 }
builds.talents[1223081] = builds.talents[1223081] or { "Genesis", "balance", 5 }
builds.talents[1223082] = builds.talents[1223082] or { "Nature's Majesty", "balance", 2 }
builds.talents[1223083] = builds.talents[1223083] or { "Nature's Splendor", "balance", 1 }
builds.talents[1223242] = builds.talents[1223242] or { "Natural Instinct", "feral-combat", 2 }
builds.talents[1223246] = builds.talents[1223246] or { "Rend and Tear", "feral-combat", 5 }
builds.talents[1238122] = builds.talents[1238122] or { "Feral Charge", "feral-combat", 1 }
builds.talents[1309631] = builds.talents[1309631] or { "Living Spirit", "restoration", 3 }
builds.talents[1322605] = builds.talents[1322605] or { "Shifting Power", "feral-combat", 1 }
builds.talents[1328613] = builds.talents[1328613] or { "Predatory Discipline", "feral-combat", 1 }
builds.talents[1328617] = builds.talents[1328617] or { "Lacerate", "feral-combat", 1 }
builds.talents[1328621] = builds.talents[1328621] or { "Bloom", "restoration", 1 }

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

add({ id = "iv-druid-102-cx1",
    name = "Balance: Default - Eclipse & DoTs",
    gearSpec = 102,
    trees = { 36, 0, 15 },
    source = "Icy Veins via Class Codex (2026-12-09): Balance Default - Eclipse & DoTs",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [5570] = 1, [16814] = 5, [16819] = 2, [16821] = 2, [16845] = 3, [16880] = 1, [16909] = 5, [17003] = 2, [17063] = 5, [17069] = 5, [17106] = 3, [24858] = 1, [408248] = 3, [408258] = 5, [1223081] = 5, [1223082] = 2, [1223083] = 1 } })

add({ id = "iv-druid-feral-hybrid",
    name = "Feral Tank: Hybrid Bear and Cat",
    gearSpec = 103,
    trees = { 8, 33, 10 },
    source = "Icy Veins via Class Codex (2026-12-09): Hybrid Bear and Cat Talent Build",
    sources = { "Icy Veins" },
    description = "Almost every point in Feral, for both forms: survival talents plus damage in Bear and Cat, and a few Balance points for stats and damage. A little less damage than a one-role build, but you can tank or deal damage as needed.",
    order = { 16934, 16934, 16934, 16934, 16934, 16947, 16947, 16947, 17002, 17002, 1238122, 16998, 16998, 16942, 16942, 
        1328617, 1328613, 16972, 17007, 1223242, 1223242, 16972, 16972, 1223246, 1223246, 1223246, 1223246, 1223246, 407995, 17003, 
        17003, 17003, 17003, 17003, 17069, 17069, 17069, 17069, 17069, 1223081, 1223081, 1223081, 1223081, 1223081, 1223082, 
        16819, 16819, 1322605, 16929, 16929, 16929 } })

add({ id = "iv-druid-104-cx3",
    name = "Feral: Bear Tank Only",
    gearSpec = 104,
    trees = { 9, 32, 10 },
    source = "Icy Veins via Class Codex (2026-12-09): Bear Tank Only Talent Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [16819] = 2, [16929] = 3, [16934] = 5, [16942] = 2, [16947] = 3, [16958] = 1, [16972] = 3, [16998] = 2, [17002] = 2, [17003] = 5, [17007] = 1, [17069] = 5, [407995] = 1, [1223081] = 5, [1223082] = 2, [1223242] = 2, [1223246] = 5, [1238122] = 1, [1328617] = 1 } })

add({ id = "iv-druid-feral-cat",
    name = "Feral DPS: Cat DPS",
    gearSpec = 103,
    trees = { 8, 33, 10 },
    source = "Icy Veins via Class Codex (2026-12-09): Cat DPS Talent Build",
    sources = { "Icy Veins" },
    description = "Pure Cat Form damage: drops Primal Bite and Thick Hide to take every Feral talent that helps Cat Form. It loses much of the Druid's tanking (survival and threat), so use it only for damage.",
    order = { 16934, 16934, 16934, 16934, 16934, 17002, 17002, 1238122, 16998, 16998, 16942, 16942, 16972, 17007, 1223242, 
        1223242, 16972, 16972, 1223246, 1223246, 1223246, 1223246, 1223246, 17003, 17003, 17003, 17003, 17003, 17069, 17069, 
        17069, 17069, 17069, 1223081, 1223081, 1223081, 1223081, 1223081, 1223082, 16819, 1223082, 16958, 16958, 17056, 17056, 
        17056, 16966, 16966, 16966, 1328613, 1322605 } })

add({ id = "iv-druid-105-1",
    name = "Restoration: Default",
    gearSpec = 105,
    trees = { 18, 0, 33 },
    source = "Icy Veins via Class Codex (2026-12-09): Restoration Default Build",
    sources = { "Icy Veins" },
    description = "Most points are the fixed Restoration healing talents; the build's variation is where the last points go outside Restoration (here, Balance).",
    order = { 16814, 16814, 16814, 16814, 16814, 16819, 16819, 17003, 17003, 17003, 17003, 17003, 17069, 17069, 17069, 
        17069, 17069, 17106, 17106, 17106, 17104, 17104, 17104, 17104, 17104, 1328621, 17111, 17111, 17111, 18562, 
        1309631, 1309631, 1309631, 17116, 17074, 17074, 17074, 17074, 17074, 408120, 1223081, 1223081, 1223081, 1223081, 1223081, 
        1223082, 1223082, 1223083, 16845, 16845, 5570 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
