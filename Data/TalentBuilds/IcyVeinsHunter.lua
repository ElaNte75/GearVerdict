local _, addon = ...
-- Hunter talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.HUNTER
if not list then return end

builds.talents[19295] = builds.talents[19295] or { "Deflection", "survival", 5 }
builds.talents[19376] = builds.talents[19376] or { "Survival Tactics", "survival", 2 }
builds.talents[19498] = builds.talents[19498] or { "Hawk Eye", "marksmanship", 3 }
builds.talents[19559] = builds.talents[19559] or { "Pathfinding", "beast-mastery", 2 }

list[#list + 1] = { id = "iv-hunter-253-1",
    name = "Beast Mastery: PvE",
    gearSpec = 253,
    trees = { 31, 20, 0 },
    source = "Icy Veins, Beast Mastery Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "The most damage for dungeons and raids: deep Beast Mastery for the pet plus Marksmanship damage talents.",
    order = { 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19596, 19616, 19616, 19616, 19616,
        19616, 1293241, 19598, 19598, 19598, 19598, 19598, 19577, 19590, 19590, 19621, 19621, 19621, 19621, 19621,
        19574, 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661,
        1310661, 415405, 415405, 19485, 19485, 19485, 19485, 19485 } }

list[#list + 1] = { id = "iv-hunter-253-2",
    name = "Beast Mastery: PvP / World / Leveling",
    gearSpec = 253,
    trees = { 31, 3, 17 },
    source = "Icy Veins, Beast Mastery Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "For PvP, the open world and leveling: trades some small damage boosts for strong utility talents.",
    order = { 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19559, 19559, 19596, 19616, 19616,
        19616, 19616, 19616, 1293241, 19598, 19598, 19598, 19598, 19598, 19577, 19590, 19590, 19621, 19621, 19621,
        19574, 24293, 24293, 24293, 24293, 24293, 19184, 19184, 19184, 19184, 19184, 19290, 19290, 19290, 19239,
        19376, 19498, 19498, 19498, 19263, 19376 } }

list[#list + 1] = { id = "iv-hunter-254-1",
    name = "Marksmanship: Lone Wolf PvE",
    gearSpec = 254,
    trees = { 5, 41, 5 },
    source = "Icy Veins, Marksmanship Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Marksmanship without a pet (Lone Wolf): goes deep into Marksmanship for the most ranged damage.",
    order = { 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661,
        415405, 415405, 19485, 19485, 19485, 19485, 19485, 1299346, 1223987, 1223987, 19461, 19461, 19461, 19507,
        19507, 19507, 19507, 19507, 1310687, 24293, 24293, 24293, 24293, 24293, 19552, 19552, 19552, 19552, 19552,
        19416, 19416, 19416, 19416, 19498, 19498, 19498, 19416, 415370 } }

list[#list + 1] = { id = "iv-hunter-254-2",
    name = "Marksmanship: Pet PvE",
    gearSpec = 254,
    trees = { 16, 31, 4 },
    source = "Icy Veins, Marksmanship Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Marksmanship damage with a pet: the Marksmanship talents plus Beast Mastery talents for the pet.",
    order = { 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661, 1310661,
        415405, 415405, 19485, 19485, 19485, 19485, 19485, 1299346, 1223987, 1223987, 19461, 19461, 19507, 19507,
        19507, 19507, 19507, 1310687, 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583,
        19616, 19616, 19616, 19616, 1293241, 19596, 24293, 24293, 24293, 24293 } }

list[#list + 1] = { id = "iv-hunter-254-3",
    name = "Marksmanship: PvP / World / Leveling",
    gearSpec = 254,
    trees = { 18, 33, 0 },
    source = "Icy Veins, Marksmanship Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "For PvP, the open world and leveling: trades some small damage boosts for strong utility talents.",
    order = { 19426, 19426, 19426, 19426, 19426, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 415405, 415405,
        19485, 19485, 19485, 19485, 19485, 1299346, 1223987, 1223987, 19461, 19461, 19507, 19507, 19507, 19507,
        19507, 1310687, 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 24443, 24443, 19583, 19616, 19616,
        19616, 19616, 1293241, 19596, 19559, 19559, 19503, 19498, 19498, 19498 } }

list[#list + 1] = { id = "iv-hunter-255-1",
    name = "Survival: Melee Hunter",
    gearSpec = 255,
    trees = { 18, 8, 25 },
    source = "Icy Veins, Survival Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "The full melee Survival Hunter, with Beast Mastery talents for the pet. The guide calls its Survival builds simulated and subject to change.",
    order = { 19426, 19426, 19426, 19426, 19426, 24293, 24293, 24293, 24293, 24293, 19159, 19159, 19255, 19255, 19255,
        19290, 19290, 19290, 19239, 19239, 1310627, 1310627, 1310627, 1310627, 1310627, 1310532, 1310532, 1310496,
        1310496, 1317257, 1223984, 1223984, 1223984, 19552, 19552, 19552, 19552, 19552, 1223755, 1223755, 19583,
        19583, 19583, 19616, 19616, 19616, 19616, 19616, 1293241, 19598, 19598 } }

list[#list + 1] = { id = "iv-hunter-255-2",
    name = "Survival: Melee-Weaving Ranged",
    gearSpec = 255,
    trees = { 0, 21, 30 },
    source = "Icy Veins, Survival Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Mostly ranged Survival that also uses melee attacks between shots. The guide calls its Survival builds simulated and subject to change.",
    order = { 19426, 19426, 19426, 19426, 19426, 24293, 24293, 24293, 24293, 24293, 19159, 19159, 19255, 19255, 19255,
        19290, 19290, 19290, 19239, 19239, 1310627, 1310627, 1310627, 1310627, 1310627, 1310532, 1310532, 440529,
        440529, 1317257, 19168, 19168, 19168, 19168, 19168, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661,
        1310661, 1310661, 415370, 19454, 1299346, 19485, 19485, 19485, 19485, 19485 } }

list[#list + 1] = { id = "iv-hunter-255-3",
    name = "Survival: Ranged-Only",
    gearSpec = 255,
    trees = { 1, 20, 30 },
    source = "Icy Veins, Survival Hunter talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Survival played only at range, with Marksmanship damage talents. The guide calls its Survival builds simulated and subject to change.",
    order = { 19426, 19426, 19426, 19426, 19426, 24293, 24293, 24293, 24293, 24293, 19159, 19159, 19255, 19255, 19255,
        19290, 19290, 19290, 19239, 19239, 19255, 19255, 19376, 19376, 19295, 440529, 440529, 1310532, 1310532,
        19295, 19168, 19168, 19168, 19168, 19168, 1223984, 1223984, 1223984, 1223984, 1223984, 1310661, 1310661,
        1310661, 19416, 415370, 1299346, 19485, 19485, 19485, 19485, 19552 } }
