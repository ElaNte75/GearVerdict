local _, addon = ...
-- Paladin talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.PALADIN
if not list then return end

builds.talents[5923] = builds.talents[5923] or { "Holy Power", "holy", 5 }
builds.talents[9452] = builds.talents[9452] or { "Vindication", "retribution", 3 }
builds.talents[9453] = builds.talents[9453] or { "Unyielding Faith", "retribution", 2 }
builds.talents[20049] = builds.talents[20049] or { "Vengeance", "retribution", 3 }
builds.talents[20060] = builds.talents[20060] or { "Deflection", "retribution", 5 }
builds.talents[20066] = builds.talents[20066] or { "Repentance", "retribution", 1 }
builds.talents[20096] = builds.talents[20096] or { "Anticipation", "protection", 5 }
builds.talents[20101] = builds.talents[20101] or { "Benediction", "retribution", 5 }
builds.talents[20111] = builds.talents[20111] or { "Two-Handed Weapon Specialization", "retribution", 3 }
builds.talents[20117] = builds.talents[20117] or { "Conviction", "retribution", 3 }
builds.talents[20127] = builds.talents[20127] or { "Redoubt", "protection", 5 }
builds.talents[20143] = builds.talents[20143] or { "Toughness", "protection", 5 }
builds.talents[20150] = builds.talents[20150] or { "Shield Specialization", "protection", 2 }
builds.talents[20177] = builds.talents[20177] or { "Reckoning", "protection", 5 }
builds.talents[20189] = builds.talents[20189] or { "Precision", "protection", 3 }
builds.talents[20205] = builds.talents[20205] or { "Spiritual Focus", "holy", 5 }
builds.talents[20210] = builds.talents[20210] or { "Illumination", "holy", 5 }
builds.talents[20216] = builds.talents[20216] or { "Divine Favor", "holy", 1 }
builds.talents[20224] = builds.talents[20224] or { "Improved Seals", "holy", 5 }
builds.talents[20237] = builds.talents[20237] or { "Healing Light", "holy", 3 }
builds.talents[20257] = builds.talents[20257] or { "Divine Intellect", "protection", 5 }
builds.talents[20262] = builds.talents[20262] or { "Divine Strength", "holy", 5 }
builds.talents[20375] = builds.talents[20375] or { "Seal of Command", "retribution", 1 }
builds.talents[20468] = builds.talents[20468] or { "Improved Righteous Fury", "protection", 3 }
builds.talents[20925] = builds.talents[20925] or { "Holy Shield", "protection", 1 }
builds.talents[25956] = builds.talents[25956] or { "Improved Judgement", "retribution", 2 }
builds.talents[26022] = builds.talents[26022] or { "Pursuit of Justice", "retribution", 2 }
builds.talents[426065] = builds.talents[426065] or { "Infusion of Light", "holy", 2 }
builds.talents[429144] = builds.talents[429144] or { "Purifying Power", "holy", 2 }
builds.talents[1224697] = builds.talents[1224697] or { "Sacred Duty", "protection", 2 }
builds.talents[1237268] = builds.talents[1237268] or { "Holy Conduit", "holy", 2 }
builds.talents[1310735] = builds.talents[1310735] or { "Unsealed Wrath", "retribution", 1 }
builds.talents[1310899] = builds.talents[1310899] or { "Reverence", "holy", 2 }
builds.talents[1310904] = builds.talents[1310904] or { "Divine Precision", "holy", 2 }
builds.talents[1310905] = builds.talents[1310905] or { "Consecrated Ground", "holy", 2 }
builds.talents[1310911] = builds.talents[1310911] or { "Light's Vigil", "holy", 1 }
builds.talents[1310994] = builds.talents[1310994] or { "Swift Judgement", "protection", 1 }
builds.talents[1311015] = builds.talents[1311015] or { "Templar's Bulwark", "protection", 1 }
builds.talents[1311034] = builds.talents[1311034] or { "Iron Creed", "protection", 3 }
builds.talents[1311074] = builds.talents[1311074] or { "Sanctified Judgement", "retribution", 3 }
builds.talents[1311084] = builds.talents[1311084] or { "Champion of the Light", "retribution", 5 }
builds.talents[1311087] = builds.talents[1311087] or { "Sacred Arbiter", "retribution", 1 }
builds.talents[1311606] = builds.talents[1311606] or { "Holy Shock", "holy", 1 }
builds.talents[1328544] = builds.talents[1328544] or { "Shieldsworn", "protection", 1 }
builds.talents[1328548] = builds.talents[1328548] or { "Oath of Light", "holy", 1 }
builds.talents[1328550] = builds.talents[1328550] or { "Boundless Light", "holy", 2 }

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

add({ id = "iv-paladin-65-cx1",
    name = "Holy: Light's Vigil",
    gearSpec = 65,
    trees = { 31, 7, 13 },
    source = "Icy Veins via Class Codex (2026-12-09): Light's Vigil Talent Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [5923] = 5, [20101] = 5, [20117] = 3, [20205] = 5, [20210] = 5, [20216] = 1, [20237] = 3, [20257] = 5, [26022] = 2, [426065] = 2, [429144] = 2, [1224697] = 2, [1310899] = 2, [1310904] = 1, [1310911] = 1, [1311074] = 3, [1311606] = 1, [1328548] = 1, [1328550] = 2 } })

add({ id = "iv-paladin-66-1",
    name = "Protection: Deep Protection",
    gearSpec = 66,
    trees = { 0, 35, 16 },
    source = "Icy Veins via Class Codex (2026-12-09): Deep Protection Talent Build",
    sources = { "Icy Veins" },
    description = "Goes deep into Protection for extra survival; the other points go to Retribution.",
    order = { 20127, 20127, 20127, 20127, 20127, 20189, 20189, 20189, 1224697, 1224697, 20150, 20150, 1311015, 20143, 20143, 
        20468, 20468, 20468, 1310994, 20096, 20096, 20096, 20096, 20096, 20925, 20177, 20177, 20177, 20177, 20177, 
        1311034, 1311034, 1311034, 1328544, 20101, 20101, 20101, 20101, 20101, 20117, 20117, 20117, 25956, 25956, 26022, 
        26022, 1311074, 1311074, 1311087, 1311074, 20143 } })

add({ id = "iv-paladin-66-2",
    name = "Protection: Deep Holy",
    gearSpec = 66,
    trees = { 23, 28, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): Deep Holy Talent Build",
    sources = { "Icy Veins" },
    description = "Protection with its other points in Holy instead of Retribution.",
    order = { 20127, 20127, 20127, 20127, 20127, 20189, 20189, 20189, 1224697, 1224697, 20150, 20150, 1311015, 20143, 20143, 
        20468, 20468, 20468, 1310994, 20096, 20925, 20096, 20096, 20096, 20096, 1311034, 1311034, 1311034, 20262, 20262, 
        20262, 20262, 20262, 20224, 20224, 20224, 20224, 20224, 1237268, 1237268, 1310899, 1310899, 429144, 429144, 1310904, 
        1310904, 1328548, 20216, 1311606, 1310905, 1310905 } })

add({ id = "iv-paladin-70-cx4",
    name = "Retribution: Unsealed Wrath",
    gearSpec = 70,
    trees = { 12, 8, 31 },
    source = "Icy Veins via Class Codex (2026-12-09): Unsealed Wrath Talent Build",
    sources = { "Icy Veins" },
    -- Class Codex gives only the points at level 60: no order, so no Talent Order or suggestions.
    points = { [9453] = 1, [20049] = 3, [20066] = 1, [20101] = 5, [20111] = 3, [20117] = 3, [20189] = 3, [20224] = 5, [20257] = 5, [20262] = 5, [20375] = 1, [25956] = 2, [26022] = 2, [1237268] = 2, [1310735] = 1, [1311074] = 3, [1311084] = 5, [1311087] = 1 } })

add({ id = "iv-paladin-70-1",
    name = "Retribution: Shockadin (Icy Veins)",
    gearSpec = 70,
    trees = { 21, 0, 30 },
    source = "Icy Veins via Class Codex (2026-12-09): Shockadin Talent Build",
    sources = { "Icy Veins" },
    description = "Retribution with its other points deep in Holy for Holy Shock, instead of the Unsealed Wrath build's Protection points.",
    order = { 20101, 20101, 20101, 20101, 20101, 25956, 25956, 20117, 20117, 20117, 1311074, 1311074, 1311074, 20375, 26022, 
        26022, 20111, 20111, 20111, 1311087, 9453, 20049, 20049, 20049, 20066, 1311084, 1311084, 1311084, 1311084, 1311084, 
        20262, 20262, 20262, 20262, 20262, 20224, 20224, 20224, 20224, 20224, 1237268, 1237268, 429144, 1310899, 1310899, 
        20216, 1310904, 1310904, 429144, 1328548, 1311606 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
