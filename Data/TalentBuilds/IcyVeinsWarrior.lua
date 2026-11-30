local _, addon = ...
-- Warrior talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.WARRIOR
if not list then return end

list[#list + 1] = { id = "iv-warrior-71-1",
    name = "Arms: Mortal Strike Two-Hander",
    gearSpec = 71,
    trees = { 32, 17, 2 },
    source = "Icy Veins, Arms Warrior talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    weapons = "Two-handed weapon",
    description = "Two-handed Arms build around Mortal Strike. Sweeping Strikes helps when two enemies stand close, and Bloodthrill makes Rend worth keeping up.",
    order = { 12282, 12282, 12282, 12286, 12286, 12286, 12295, 12295, 12295, 12290, 12290, 12296, 12834, 12834, 12834,
        1310222, 12163, 12163, 12163, 16493, 16493, 1289682, 1289682, 12292, 1290261, 1290261, 1290261, 1290261,
        1290261, 12862, 12862, 12294, 12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322, 12322, 12322, 12317,
        12317, 12317, 12317, 12317, 1329555, 20502, 12301, 12301 } }

list[#list + 1] = { id = "iv-warrior-72-1",
    name = "Fury: Bloodthirst Dual Wield",
    gearSpec = 72,
    trees = { 18, 33, 0 },
    source = "Icy Veins, Fury Warrior talent builds (updated 2026/11/16)",
    sources = { "Icy Veins" },
    weapons = "Dual wield",
    description = "Dual wield Fury with Bloodthirst, Whirlwind and Flurry: strong against one target, and Whirlwind and Cleave help against small groups.",
    order = { 12282, 12282, 12282, 12286, 12286, 12286, 12295, 12295, 12295, 12290, 12296, 12834, 12834, 12834, 12290,
        16493, 16493, 12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322, 12322, 12322, 1323963, 1323963, 1323963,
        12317, 12317, 23584, 23584, 23584, 23584, 23584, 1329555, 12328, 20500, 20500, 12317, 1310315, 1310315,
        12319, 12319, 12319, 23881, 1310222, 12317, 12317 } }

list[#list + 1] = { id = "iv-warrior-73-1",
    name = "Protection: Raid",
    gearSpec = 73,
    trees = { 5, 15, 31 },
    source = "Icy Veins, Protection Warrior talent builds (updated 2026/11/16)",
    sources = { "Icy Veins" },
    description = "Defensive raid build that puts more points into reducing incoming damage, with Deflection and Anticipation.",
    order = { 12298, 12298, 12298, 12298, 12298, 12297, 12297, 12297, 12297, 12297, 12975, 1310316, 1310316, 12797, 12797,
        12797, 12792, 12792, 12792, 1310317, 12312, 12312, 12809, 29787, 29787, 16538, 16538, 16538, 16538, 16538,
        23922, 16462, 16462, 16462, 16462, 16462, 12320, 12320, 12320, 12320, 12320, 1323964, 1323964, 1323964,
        1323964, 1323964, 12317, 12317, 12317, 12317, 12317 } }

list[#list + 1] = { id = "iv-warrior-73-2",
    name = "Protection: Dungeon Farming",
    gearSpec = 73,
    trees = { 2, 17, 32 },
    source = "Icy Veins, Protection Warrior talent builds (updated 2026/11/16)",
    sources = { "Icy Veins" },
    description = "For dungeons while gearing up: more Rage and cheaper attacks, with Piercing Howl when you need to kite.",
    order = { 12298, 12298, 12298, 12298, 12298, 12797, 12797, 12797, 12287, 12287, 12975, 1310316, 1310316, 12792, 12792,
        12792, 12287, 1310317, 12311, 12311, 29787, 29787, 29787, 12809, 12312, 16538, 16538, 16538, 16538, 16538,
        23922, 12320, 12320, 12320, 12320, 12320, 1323964, 1323964, 1323964, 1323964, 1323964, 12323, 12317, 12317,
        12317, 12317, 1329555, 12317, 12312, 16462, 16462 } }
