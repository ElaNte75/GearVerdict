local _, addon = ...
-- Rogue talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.ROGUE
if not list then return end

builds.talents[13705] = builds.talents[13705] or { "Precision", "combat", 3 }
builds.talents[13712] = builds.talents[13712] or { "Lightning Reflexes", "combat", 5 }
builds.talents[13713] = builds.talents[13713] or { "Deflection", "combat", 3 }
builds.talents[13715] = builds.talents[13715] or { "Dual Wield Specialization", "combat", 2 }
builds.talents[13732] = builds.talents[13732] or { "Efficient Strikes", "combat", 2 }
builds.talents[13742] = builds.talents[13742] or { "Endurance", "combat", 2 }
builds.talents[13743] = builds.talents[13743] or { "Improved Sprint", "combat", 2 }
builds.talents[13750] = builds.talents[13750] or { "Adrenaline Rush", "combat", 1 }
builds.talents[13877] = builds.talents[13877] or { "Blade Flurry", "combat", 1 }
builds.talents[13958] = builds.talents[13958] or { "Master of Deception", "subtlety", 3 }
builds.talents[13960] = builds.talents[13960] or { "Hack and Slash", "combat", 5 }
builds.talents[13975] = builds.talents[13975] or { "Camouflage", "subtlety", 3 }
builds.talents[13976] = builds.talents[13976] or { "Initiative", "subtlety", 3 }
builds.talents[13983] = builds.talents[13983] or { "Setup", "subtlety", 3 }
builds.talents[14057] = builds.talents[14057] or { "Opportunity", "subtlety", 5 }
builds.talents[14079] = builds.talents[14079] or { "Improved Ambush", "subtlety", 3 }
builds.talents[14082] = builds.talents[14082] or { "Dirty Deeds", "subtlety", 2 }
builds.talents[14113] = builds.talents[14113] or { "Improved Poisons", "assassination", 5 }
builds.talents[14128] = builds.talents[14128] or { "Lethality", "assassination", 2 }
builds.talents[14138] = builds.talents[14138] or { "Malice", "assassination", 5 }
builds.talents[14144] = builds.talents[14144] or { "Remorseless Attacks", "assassination", 2 }
builds.talents[14156] = builds.talents[14156] or { "Ruthlessness", "assassination", 3 }
builds.talents[14162] = builds.talents[14162] or { "Coup de Grace", "combat", 3 }
builds.talents[14165] = builds.talents[14165] or { "Improved Slice and Dice", "assassination", 3 }
builds.talents[14171] = builds.talents[14171] or { "Serrated Blades", "subtlety", 3 }
builds.talents[14177] = builds.talents[14177] or { "Cold Blood", "assassination", 1 }
builds.talents[14179] = builds.talents[14179] or { "Relentless Strikes", "assassination", 5 }
builds.talents[14183] = builds.talents[14183] or { "Premeditation", "subtlety", 1 }
builds.talents[14185] = builds.talents[14185] or { "Preparation", "subtlety", 1 }
builds.talents[14186] = builds.talents[14186] or { "Seal Fate", "assassination", 3 }
builds.talents[14251] = builds.talents[14251] or { "Riposte", "combat", 1 }
builds.talents[14278] = builds.talents[14278] or { "Ghostly Strike", "subtlety", 1 }
builds.talents[14983] = builds.talents[14983] or { "Vigor", "assassination", 2 }
builds.talents[16511] = builds.talents[16511] or { "Hemorrhage", "subtlety", 1 }
builds.talents[16513] = builds.talents[16513] or { "Vile Poisons", "assassination", 5 }
builds.talents[18427] = builds.talents[18427] or { "Aggression", "combat", 3 }
builds.talents[30919] = builds.talents[30919] or { "Weapon Expertise", "combat", 2 }
builds.talents[399956] = builds.talents[399956] or { "Mutilate", "assassination", 1 }
builds.talents[1224716] = builds.talents[1224716] or { "Puncturing Wounds", "combat", 3 }
builds.talents[1310711] = builds.talents[1310711] or { "Flawless Execution", "combat", 1 }
builds.talents[1316709] = builds.talents[1316709] or { "Death Mark", "subtlety", 1 }
builds.talents[1329256] = builds.talents[1329256] or { "Blood Splatter", "assassination", 1 }
builds.talents[1329265] = builds.talents[1329265] or { "Composure", "combat", 2 }
builds.talents[1329284] = builds.talents[1329284] or { "Flash of Steel", "combat", 5 }
builds.talents[1329286] = builds.talents[1329286] or { "Boot Knife", "subtlety", 5 }
builds.talents[1329328] = builds.talents[1329328] or { "Venom", "assassination", 1 }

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

add({ id = "iv-rogue-259-cx1",
    name = "Assassination: Mutilate Assassination",
    gearSpec = 259,
    trees = { 31, 19, 1 },
    source = "Icy Veins via Class Codex (2026-12-09): Mutilate Assassination",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [13705] = 3, [13732] = 2, [13742] = 2, [14057] = 1, [14113] = 2, [14128] = 2, [14138] = 5, [14156] = 3, [14162] = 3, [14165] = 3, [14177] = 1, [14179] = 5, [14186] = 3, [14983] = 1, [16513] = 3, [18427] = 3, [399956] = 1, [1224716] = 3, [1310711] = 1, [1329256] = 1, [1329265] = 2, [1329328] = 1 } })

add({ id = "iv-rogue-260-cx2",
    name = "Combat: Sinister Strike Combat",
    gearSpec = 260,
    trees = { 16, 35, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): Sinister Strike Combat",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [13705] = 3, [13713] = 1, [13715] = 2, [13732] = 2, [13742] = 2, [13743] = 2, [13750] = 1, [13877] = 1, [13960] = 5, [14128] = 2, [14138] = 5, [14156] = 3, [14162] = 3, [14165] = 3, [14177] = 1, [14983] = 2, [18427] = 3, [30919] = 2, [1310711] = 1, [1329265] = 2, [1329284] = 5 } })

add({ id = "iv-rogue-260-cx3",
    name = "Combat: Backtstab Combat",
    gearSpec = 260,
    trees = { 13, 33, 5 },
    source = "Icy Veins via Class Codex (2026-12-09): Backtstab Combat",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [13705] = 3, [13715] = 2, [13732] = 2, [13742] = 2, [13750] = 1, [13877] = 1, [13960] = 3, [14057] = 5, [14128] = 2, [14138] = 5, [14156] = 3, [14162] = 3, [14165] = 3, [18427] = 3, [30919] = 2, [1224716] = 3, [1310711] = 1, [1329265] = 2, [1329284] = 5 } })

add({ id = "iv-rogue-260-cx4",
    name = "Combat: Venom Combat",
    gearSpec = 260,
    trees = { 21, 30, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): Venom Combat",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [13705] = 3, [13713] = 1, [13715] = 2, [13732] = 2, [13742] = 2, [13743] = 2, [13877] = 1, [13960] = 1, [14128] = 2, [14138] = 5, [14156] = 3, [14162] = 3, [14165] = 3, [14177] = 1, [14983] = 2, [16513] = 4, [18427] = 3, [30919] = 2, [1310711] = 1, [1329265] = 2, [1329284] = 5, [1329328] = 1 } })

add({ id = "iv-rogue-261-1",
    name = "Subtlety: Bleed",
    gearSpec = 261,
    trees = { 15, 5, 31 },
    source = "Icy Veins via Class Codex (2026-12-09): Subtlety Bleed Build",
    sources = { "Icy Veins" },
    description = "Built on bleeds: Rupture as the core ability, Garrote for extra damage and Hemorrhage as a cheap Combo Point builder.",
    order = { 14057, 14057, 14057, 14057, 14057, 14079, 14079, 14079, 13983, 13983, 14171, 14171, 14171, 14183, 14082, 
        14278, 13983, 13975, 13975, 16511, 13732, 13732, 14185, 13976, 13976, 13976, 1329286, 1329286, 1329286, 1329286, 
        1329286, 1316709, 14162, 14162, 14162, 14144, 14144, 14138, 14138, 14138, 14156, 14156, 14156, 14138, 14138, 
        1329256, 14128, 14165, 14165, 14082, 14128 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
