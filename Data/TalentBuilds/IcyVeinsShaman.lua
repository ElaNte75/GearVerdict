local _, addon = ...
-- Shaman talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.SHAMAN
if not list then return end

builds.talents[16035] = builds.talents[16035] or { "Concussion", "elemental-combat", 5 }
builds.talents[16038] = builds.talents[16038] or { "Call of Flame", "elemental-combat", 3 }
builds.talents[16039] = builds.talents[16039] or { "Convection", "elemental-combat", 5 }
builds.talents[16040] = builds.talents[16040] or { "Reverberation", "elemental-combat", 5 }
builds.talents[16086] = builds.talents[16086] or { "Trial by Fire", "elemental-combat", 2 }
builds.talents[16089] = builds.talents[16089] or { "Elemental Fury", "elemental-combat", 5 }
builds.talents[16120] = builds.talents[16120] or { "Call of Thunder", "elemental-combat", 1 }
builds.talents[16164] = builds.talents[16164] or { "Elemental Focus", "elemental-combat", 1 }
builds.talents[16166] = builds.talents[16166] or { "Lightning Mastery", "elemental-combat", 1 }
builds.talents[16173] = builds.talents[16173] or { "Totemic Focus", "restoration", 5 }
builds.talents[16176] = builds.talents[16176] or { "Ancestral Healing", "restoration", 3 }
builds.talents[16178] = builds.talents[16178] or { "Purification", "restoration", 5 }
builds.talents[16179] = builds.talents[16179] or { "Tidal Focus", "restoration", 5 }
builds.talents[16181] = builds.talents[16181] or { "Healing Focus", "restoration", 3 }
builds.talents[16182] = builds.talents[16182] or { "Improved Healing Wave", "restoration", 5 }
builds.talents[16184] = builds.talents[16184] or { "Improved Reincarnation", "restoration", 2 }
builds.talents[16187] = builds.talents[16187] or { "Restorative Totems", "restoration", 5 }
builds.talents[16188] = builds.talents[16188] or { "Nature's Swiftness", "restoration", 1 }
builds.talents[16190] = builds.talents[16190] or { "Mana Tide Totem", "restoration", 1 }
builds.talents[16194] = builds.talents[16194] or { "Tidal Mastery", "restoration", 5 }
builds.talents[16254] = builds.talents[16254] or { "Anticipation", "enhancement", 3 }
builds.talents[16255] = builds.talents[16255] or { "Thundering Strikes", "enhancement", 5 }
builds.talents[16256] = builds.talents[16256] or { "Flurry", "enhancement", 5 }
builds.talents[16262] = builds.talents[16262] or { "Improved Ghost Wolf", "enhancement", 2 }
builds.talents[16266] = builds.talents[16266] or { "Elemental Weapons", "enhancement", 3 }
builds.talents[16268] = builds.talents[16268] or { "Spirit Weapons", "enhancement", 1 }
builds.talents[16578] = builds.talents[16578] or { "Elemental Alacrity", "elemental-combat", 3 }
builds.talents[17364] = builds.talents[17364] or { "Stormstrike", "enhancement", 1 }
builds.talents[17485] = builds.talents[17485] or { "Ancestral Knowledge", "enhancement", 5 }
builds.talents[29062] = builds.talents[29062] or { "Eye of the Storm", "elemental-combat", 3 }
builds.talents[29187] = builds.talents[29187] or { "Natural Grace", "restoration", 3 }
builds.talents[29206] = builds.talents[29206] or { "Healing Way", "restoration", 3 }
builds.talents[30160] = builds.talents[30160] or { "Elemental Devastation", "elemental-combat", 3 }
builds.talents[30812] = builds.talents[30812] or { "Mental Quickness", "enhancement", 2 }
builds.talents[408438] = builds.talents[408438] or { "Lightning Overload", "elemental-combat", 3 }
builds.talents[408498] = builds.talents[408498] or { "Maelstrom Weapon", "enhancement", 5 }
builds.talents[408510] = builds.talents[408510] or { "Water Shield", "restoration", 1 }
builds.talents[408521] = builds.talents[408521] or { "Riptide", "restoration", 1 }
builds.talents[415140] = builds.talents[415140] or { "Mental Dexterity", "enhancement", 3 }
builds.talents[425336] = builds.talents[425336] or { "Rage of the Farseer", "enhancement", 1 }
builds.talents[1222988] = builds.talents[1222988] or { "Earthbound", "elemental-combat", 1 }
builds.talents[1223030] = builds.talents[1223030] or { "Shamanistic Focus", "enhancement", 1 }
builds.talents[1223031] = builds.talents[1223031] or { "Improved Stormstrike", "enhancement", 2 }
builds.talents[1223033] = builds.talents[1223033] or { "Mindfulness", "restoration", 3 }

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

add({ id = "iv-shaman-262-1",
    name = "Elemental: Raid Support",
    gearSpec = 262,
    trees = { 31, 4, 16 },
    source = "Icy Veins via Class Codex (2026-12-09): Elemental PvE Raid Support Talent Build",
    sources = { "Icy Veins" },
    description = "Gives up a little damage to take Mana Tide Totem for the group.",
    order = { 16035, 16035, 16035, 16035, 16035, 16578, 16578, 16578, 16039, 16039, 16039, 16039, 16038, 16038, 16038, 
        16164, 16086, 16086, 29062, 29062, 408438, 408438, 408438, 16120, 16089, 16089, 16089, 16089, 16089, 16166, 
        29062, 16255, 16255, 16255, 16255, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 408510, 16173, 
        16173, 16173, 16173, 16173, 29187, 16190 } })

add({ id = "iv-shaman-262-2",
    name = "Elemental: Raid Maximum Throughput",
    gearSpec = 262,
    trees = { 32, 8, 11 },
    source = "Icy Veins via Class Codex (2026-12-09): Elemental PvE Raid Maximum Throughput Talent Build",
    sources = { "Icy Veins" },
    description = "Skips Mana Tide Totem to take every damage and mana-saving talent.",
    order = { 16035, 16035, 16035, 16035, 16035, 16578, 16578, 16578, 16039, 16039, 16039, 16039, 16038, 16038, 16038, 
        16164, 16086, 16086, 29062, 29062, 408438, 408438, 408438, 16120, 16089, 16089, 16089, 16089, 16089, 16166, 
        29062, 16255, 16255, 16255, 16255, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 16173, 16173, 
        408510, 16255, 16039, 17485, 17485, 17485 } })

add({ id = "iv-shaman-262-3",
    name = "Elemental: PvP / World / Leveling",
    gearSpec = 262,
    trees = { 33, 7, 11 },
    source = "Icy Veins via Class Codex (2026-12-09): PvP / World / Leveling Talent Build",
    sources = { "Icy Veins" },
    description = "For PvP, the open world and leveling: swaps weaker damage talents for utility such as the new Earthbound.",
    order = { 16035, 16035, 16035, 16035, 16035, 16578, 16578, 16578, 16038, 16038, 16164, 16038, 16039, 16039, 16039, 
        1222988, 29062, 29062, 29062, 16086, 408438, 408438, 408438, 16120, 16086, 16089, 16089, 16089, 16089, 16089, 
        16166, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 16184, 16184, 408510, 16255, 16255, 16255, 
        16255, 16255, 16039, 16039, 17485, 17485 } })

add({ id = "iv-shaman-263-cx4",
    name = "Enhancement: Standard Endgame PvE",
    gearSpec = 263,
    trees = { 17, 34, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): Standard Endgame PvE Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [16035] = 5, [16038] = 3, [16040] = 3, [16086] = 2, [16164] = 1, [16255] = 5, [16256] = 5, [16262] = 2, [16266] = 1, [16268] = 1, [17364] = 1, [17485] = 5, [30160] = 3, [30812] = 2, [408498] = 5, [415140] = 3, [425336] = 1, [1223030] = 1, [1223031] = 2 } })

add({ id = "iv-shaman-263-cx5",
    name = "Enhancement: Solo and Dungeon Level 60",
    gearSpec = 263,
    trees = { 9, 34, 8 },
    source = "Icy Veins via Class Codex (2026-12-09): Solo and Dungeon Level 60 Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [16038] = 1, [16039] = 5, [16179] = 5, [16255] = 5, [16256] = 5, [16262] = 2, [16266] = 1, [16268] = 1, [17364] = 1, [17485] = 5, [30160] = 3, [30812] = 2, [408498] = 5, [415140] = 3, [425336] = 1, [1223030] = 1, [1223031] = 2, [1223033] = 3 } })

add({ id = "iv-shaman-264-cx6",
    name = "Restoration: Standard",
    gearSpec = 264,
    trees = { 0, 10, 41 },
    source = "Icy Veins via Class Codex (2026-12-09): Restoration Standard Talent Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [16176] = 3, [16178] = 5, [16179] = 5, [16181] = 3, [16182] = 5, [16187] = 5, [16188] = 1, [16190] = 1, [16194] = 5, [16255] = 5, [17485] = 5, [29206] = 3, [408510] = 1, [408521] = 1, [1223033] = 3 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
