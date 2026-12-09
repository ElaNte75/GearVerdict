local _, addon = ...
-- Mage talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.MAGE
if not list then return end

builds.talents[6057] = builds.talents[6057] or { "Wand Specialization", "arcane", 2 }
builds.talents[11069] = builds.talents[11069] or { "Accelerant", "fire", 5 }
builds.talents[11070] = builds.talents[11070] or { "Improved Frostbolt", "frost", 5 }
builds.talents[11071] = builds.talents[11071] or { "Frostbite", "frost", 3 }
builds.talents[11078] = builds.talents[11078] or { "Improved Fire Blast", "fire", 2 }
builds.talents[11095] = builds.talents[11095] or { "Improved Scorch", "fire", 3 }
builds.talents[11113] = builds.talents[11113] or { "Blast Wave", "fire", 1 }
builds.talents[11115] = builds.talents[11115] or { "Critical Mass", "fire", 3 }
builds.talents[11119] = builds.talents[11119] or { "Ignite", "fire", 5 }
builds.talents[11124] = builds.talents[11124] or { "Fire Power", "fire", 3 }
builds.talents[11129] = builds.talents[11129] or { "Combustion", "fire", 1 }
builds.talents[11160] = builds.talents[11160] or { "Frost Channeling", "frost", 3 }
builds.talents[11165] = builds.talents[11165] or { "Improved Frost Nova", "frost", 2 }
builds.talents[11170] = builds.talents[11170] or { "Shatter", "frost", 3 }
builds.talents[11175] = builds.talents[11175] or { "Permafrost", "frost", 3 }
builds.talents[11180] = builds.talents[11180] or { "Winter's Chill", "frost", 5 }
builds.talents[11185] = builds.talents[11185] or { "Improved Blizzard", "frost", 3 }
builds.talents[11189] = builds.talents[11189] or { "Frost Warding", "frost", 2 }
builds.talents[11190] = builds.talents[11190] or { "Improved Cone of Cold", "frost", 3 }
builds.talents[11207] = builds.talents[11207] or { "Ice Shards", "frost", 5 }
builds.talents[11210] = builds.talents[11210] or { "Arcane Subtlety", "arcane", 2 }
builds.talents[11213] = builds.talents[11213] or { "Arcane Concentration", "arcane", 5 }
builds.talents[11232] = builds.talents[11232] or { "Arcane Mind", "arcane", 5 }
builds.talents[11237] = builds.talents[11237] or { "Improved Channeling", "arcane", 5 }
builds.talents[11242] = builds.talents[11242] or { "Arcane Impact", "arcane", 3 }
builds.talents[11247] = builds.talents[11247] or { "Arcane Geometry", "arcane", 2 }
builds.talents[11366] = builds.talents[11366] or { "Pyroblast", "fire", 1 }
builds.talents[11426] = builds.talents[11426] or { "Ice Barrier", "frost", 1 }
builds.talents[11958] = builds.talents[11958] or { "Ice Block", "frost", 1 }
builds.talents[12042] = builds.talents[12042] or { "Arcane Power", "arcane", 1 }
builds.talents[12043] = builds.talents[12043] or { "Presence of Mind", "arcane", 1 }
builds.talents[12472] = builds.talents[12472] or { "Cold Snap", "frost", 1 }
builds.talents[15058] = builds.talents[15058] or { "Arcane Instability", "arcane", 3 }
builds.talents[16757] = builds.talents[16757] or { "Arctic Reach", "frost", 2 }
builds.talents[18459] = builds.talents[18459] or { "Incineration", "fire", 5 }
builds.talents[18462] = builds.talents[18462] or { "Arcane Meditation", "arcane", 3 }
builds.talents[28574] = builds.talents[28574] or { "Arcane Resilience", "arcane", 3 }
builds.talents[29074] = builds.talents[29074] or { "Master of Elements", "fire", 3 }
builds.talents[29438] = builds.talents[29438] or { "Precision", "frost", 3 }
builds.talents[29441] = builds.talents[29441] or { "Magic Absorption", "arcane", 2 }
builds.talents[400574] = builds.talents[400574] or { "Arcane Blast", "arcane", 1 }
builds.talents[400588] = builds.talents[400588] or { "Missile Barrage", "arcane", 2 }
builds.talents[400624] = builds.talents[400624] or { "Heating Up", "fire", 1 }
builds.talents[400647] = builds.talents[400647] or { "Fingers of Frost", "frost", 2 }
builds.talents[1312002] = builds.talents[1312002] or { "Ice Lance", "frost", 1 }
builds.talents[1326079] = builds.talents[1326079] or { "Arcane Wrath", "arcane", 1 }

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

add({ id = "iv-mage-62-cx1",
    name = "Arcane: Arcane Fire",
    gearSpec = 62,
    trees = { 32, 16, 3 },
    source = "Icy Veins via Class Codex (2026-12-09): Arcane Fire Talent Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [11069] = 2, [11078] = 2, [11119] = 5, [11210] = 2, [11213] = 5, [11232] = 5, [11237] = 5, [11242] = 3, [11366] = 1, [12042] = 1, [12043] = 1, [15058] = 3, [18459] = 5, [18462] = 3, [29438] = 3, [400574] = 1, [400588] = 2, [400624] = 1, [1326079] = 1 } })

add({ id = "iv-mage-63-1",
    name = "Fire: Frostfire Bolt",
    gearSpec = 63,
    trees = { 0, 29, 22 },
    source = "Icy Veins via Class Codex (2026-12-09): Frostfire Bolt Talent Build",
    sources = { "Icy Veins" },
    description = "Recommended for fights with many enemies: a near even mix of Fire and Frost, using Fingers of Frost and Shatter for big bursts of damage.",
    order = { 29438, 29438, 29438, 11189, 11189, 11207, 11207, 11207, 11207, 11207, 11165, 11160, 11160, 11160, 1312002, 
        11170, 11170, 11170, 11958, 11071, 400647, 400647, 11069, 11069, 11069, 11069, 11069, 18459, 18459, 18459, 
        18459, 18459, 11119, 11119, 11119, 11119, 11119, 11366, 11078, 11078, 400624, 29074, 11095, 11095, 11095, 
        11115, 11115, 11115, 11124, 11124, 11124 } })

add({ id = "iv-mage-63-cx3",
    name = "Fire: Fire Arcane",
    gearSpec = 63,
    trees = { 16, 32, 3 },
    source = "Icy Veins via Class Codex (2026-12-09): Fire Arcane Talent Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [11069] = 5, [11078] = 2, [11095] = 3, [11115] = 3, [11119] = 5, [11124] = 3, [11129] = 1, [11210] = 2, [11213] = 5, [11237] = 5, [11366] = 1, [18459] = 5, [18462] = 1, [29074] = 3, [29438] = 3, [400574] = 1, [400588] = 2, [400624] = 1 } })

add({ id = "iv-mage-64-1",
    name = "Frost: Deep Frost",
    gearSpec = 64,
    trees = { 7, 0, 44 },
    source = "Icy Veins via Class Codex (2026-12-09): Deep Frost Build",
    sources = { "Icy Veins" },
    description = "Almost every point in Frost, the rest in Arcane: the most Frost utility and control, for solo play and risky situations.",
    order = { 29438, 29438, 11070, 11070, 11070, 11070, 11070, 1312002, 11207, 11207, 11207, 11207, 11170, 11170, 11170, 
        11207, 11958, 400647, 400647, 12472, 11190, 11190, 11190, 11160, 11160, 11160, 11185, 11426, 29438, 11180, 
        11180, 11180, 11180, 11180, 16757, 16757, 11175, 11175, 11185, 11185, 11189, 28574, 28574, 28574, 6057, 
        6057, 11210, 11210, 11165, 11165, 11175 } })

add({ id = "iv-mage-64-2",
    name = "Frost: Cone of Cold Raiding (Arcane Meditation)",
    gearSpec = 64,
    trees = { 18, 0, 33 },
    source = "Icy Veins via Class Codex (2026-12-09): Cone of Cold Raiding Build - Arcane Meditation",
    sources = { "Icy Veins" },
    description = "Raid build around Improved Cone of Cold, with Arcane Meditation in the Arcane tree for mana.",
    order = { 6057, 6057, 28574, 28574, 28574, 11210, 11210, 11213, 11213, 11213, 11213, 11213, 29441, 29441, 11247, 
        18462, 18462, 11070, 11070, 11070, 11070, 11070, 29438, 29438, 29438, 11207, 11207, 11207, 11207, 11207, 
        1312002, 16757, 16757, 11170, 11170, 11170, 400647, 400647, 12472, 11190, 11190, 11190, 11180, 11180, 11180, 
        11180, 11180, 11958, 11426, 11185, 18462 } })

add({ id = "iv-mage-64-3",
    name = "Frost: Cone of Cold Raiding (Incineration)",
    gearSpec = 64,
    trees = { 10, 5, 36 },
    source = "Icy Veins via Class Codex (2026-12-09): Cone of Cold Raiding Build - Incineration",
    sources = { "Icy Veins" },
    description = "Raid build around Improved Cone of Cold, with Incineration in the Fire tree instead of Arcane Meditation.",
    order = { 6057, 6057, 28574, 28574, 28574, 11210, 11210, 11213, 11213, 11213, 11070, 11070, 11070, 11070, 11070, 
        29438, 29438, 29438, 11207, 11207, 11207, 11207, 11207, 1312002, 16757, 16757, 11170, 11170, 11170, 400647, 
        400647, 12472, 11190, 11190, 11190, 11180, 11180, 11180, 11180, 11180, 11958, 11426, 11185, 18459, 18459, 
        18459, 18459, 18459, 11160, 11160, 11160 } })

add({ id = "iv-mage-64-4",
    name = "Frost: AoE",
    gearSpec = 64,
    trees = { 18, 0, 33 },
    source = "Icy Veins via Class Codex (2026-12-09): Frost Mage AoE Build",
    sources = { "Icy Veins" },
    description = "Frost build for killing groups of enemies at once (area-of-effect farming).",
    order = { 11189, 11189, 29438, 29438, 29438, 11175, 11175, 11175, 11165, 11165, 11207, 11207, 11207, 11207, 11207, 
        1312002, 11185, 11185, 11185, 11160, 11160, 11160, 11170, 11170, 11170, 400647, 400647, 11190, 11190, 11190, 
        12472, 11426, 28574, 28574, 28574, 6057, 6057, 11213, 11213, 11213, 11213, 11213, 11210, 11210, 11242, 
        11242, 11242, 18462, 18462, 18462, 11958 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
