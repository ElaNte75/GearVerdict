local _, addon = ...
-- Paladin talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.PALADIN
if not list then return end

-- Builds both guides give, point for point at level 60.
local shared = {
    ["paladin-retribution-1"] = "Icy Veins, Retribution Paladin talent builds (updated 2026/11/04): Unsealed Wrath Talent Build",
}
for _, build in ipairs(list) do
    if shared[build.id] then
        build.alsoSource = shared[build.id]
        build.sources = { "Wowhead", "Icy Veins" }
    end
end

list[#list + 1] = { id = "iv-paladin-70-1",
    name = "Retribution: Shockadin (Icy Veins)",
    gearSpec = 70,
    trees = { 21, 0, 30 },
    source = "Icy Veins, Retribution Paladin talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Retribution with its other points deep in Holy for Holy Shock, instead of the Unsealed Wrath build's Protection points.",
    order = { 20101, 20101, 20101, 20101, 20101, 25956, 25956, 20117, 20117, 20117, 1311074, 1311074, 1311074, 20375,
        26022, 26022, 20111, 20111, 20111, 1311087, 9453, 20049, 20049, 20049, 20066, 1311084, 1311084, 1311084,
        1311084, 1311084, 20262, 20262, 20262, 20262, 20262, 20224, 20224, 20224, 20224, 20224, 1237268, 1237268,
        429144, 1310899, 1310899, 20216, 1310904, 1310904, 429144, 1328548, 1311606 } }

list[#list + 1] = { id = "iv-paladin-66-1",
    name = "Protection: Deep Protection",
    gearSpec = 66,
    trees = { 0, 35, 16 },
    source = "Icy Veins, Protection Paladin talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Goes deep into Protection for extra survival; the other points go to Retribution.",
    order = { 20127, 20127, 20127, 20127, 20127, 20189, 20189, 20189, 1224697, 1224697, 20150, 20150, 1311015, 20143,
        20143, 20468, 20468, 20468, 1310994, 20096, 20096, 20096, 20096, 20096, 20925, 20177, 20177, 20177, 20177,
        20177, 1311034, 1311034, 1311034, 1328544, 20101, 20101, 20101, 20101, 20101, 20117, 20117, 20117, 25956,
        25956, 26022, 26022, 1311074, 1311074, 1311087, 1311074, 20143 } }

list[#list + 1] = { id = "iv-paladin-66-2",
    name = "Protection: Deep Holy",
    gearSpec = 66,
    trees = { 23, 28, 0 },
    source = "Icy Veins, Protection Paladin talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Protection with its other points in Holy instead of Retribution.",
    order = { 20127, 20127, 20127, 20127, 20127, 20189, 20189, 20189, 1224697, 1224697, 20150, 20150, 1311015, 20143,
        20143, 20468, 20468, 20468, 1310994, 20096, 20925, 20096, 20096, 20096, 20096, 1311034, 1311034, 1311034,
        20262, 20262, 20262, 20262, 20262, 20224, 20224, 20224, 20224, 20224, 1237268, 1237268, 1310899, 1310899,
        429144, 429144, 1310904, 1310904, 1328548, 20216, 1311606, 1310905, 1310905 } }

list[#list + 1] = { id = "iv-paladin-65-1",
    name = "Holy: Light's Vigil",
    gearSpec = 65,
    trees = { 31, 8, 12 },
    source = "Icy Veins, Holy Paladin talent builds (updated 2026/11/16)",
    sources = { "Icy Veins" },
    description = "Holy healing down to Light's Vigil, picking up utility where possible. The guide warns that its advice may change while Forever changes.",
    order = { 20101, 20101, 20101, 20101, 20101, 25956, 25956, 20257, 20257, 20257, 20257, 20257, 1224697, 1224697, 20174,
        20117, 20117, 20117, 26022, 26022, 20205, 20205, 20205, 20205, 20205, 1310899, 1310899, 20237, 20237, 20237,
        20210, 20210, 20210, 20210, 20210, 20216, 429144, 429144, 1310904, 426065, 426065, 1328548, 1311606, 1328550,
        1328550, 5923, 5923, 5923, 5923, 5923, 1310911 } }
