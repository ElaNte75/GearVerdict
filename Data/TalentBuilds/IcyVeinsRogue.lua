local _, addon = ...
-- Rogue talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.ROGUE
if not list then return end

builds.talents[13705] = builds.talents[13705] or { "Precision", "combat", 3 }
builds.talents[13712] = builds.talents[13712] or { "Lightning Reflexes", "combat", 5 }
builds.talents[13715] = builds.talents[13715] or { "Dual Wield Specialization", "combat", 2 }
builds.talents[13732] = builds.talents[13732] or { "Efficient Strikes", "combat", 2 }
builds.talents[13742] = builds.talents[13742] or { "Endurance", "combat", 2 }
builds.talents[13743] = builds.talents[13743] or { "Improved Sprint", "combat", 2 }
builds.talents[13750] = builds.talents[13750] or { "Adrenaline Rush", "combat", 1 }
builds.talents[13877] = builds.talents[13877] or { "Blade Flurry", "combat", 1 }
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
builds.talents[14168] = builds.talents[14168] or { "Improved Expose Armor", "assassination", 2 }
builds.talents[14171] = builds.talents[14171] or { "Serrated Blades", "subtlety", 3 }
builds.talents[14177] = builds.talents[14177] or { "Cold Blood", "assassination", 1 }
builds.talents[14179] = builds.talents[14179] or { "Relentless Strikes", "assassination", 5 }
builds.talents[14183] = builds.talents[14183] or { "Premeditation", "subtlety", 1 }
builds.talents[14185] = builds.talents[14185] or { "Preparation", "subtlety", 1 }
builds.talents[14186] = builds.talents[14186] or { "Seal Fate", "assassination", 3 }
builds.talents[14278] = builds.talents[14278] or { "Ghostly Strike", "subtlety", 1 }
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

list[#list + 1] = { id = "iv-rogue-259-1",
    name = "Assassination: Mutilate",
    gearSpec = 259,
    trees = { 33, 18, 0 },
    source = "Icy Veins, Assassination Rogue talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Dagger build around Mutilate: as much Poison damage as possible, with Combo Points for finishers like Slice and Dice and Eviscerate.",
    order = { 14138, 14138, 14138, 14138, 14138, 14156, 14156, 14156, 14165, 14165, 1329256, 14168, 14168, 14128, 14128,
        14177, 16513, 16513, 16513, 16513, 16513, 14179, 14179, 14179, 14179, 14179, 1329328, 14186, 14186, 14186,
        399956, 14162, 14162, 14162, 13712, 13712, 13705, 13705, 13705, 1224716, 1224716, 1224716, 1329265, 1329265,
        14113, 14165, 13742, 13742, 1310711, 30919, 30919 } }

list[#list + 1] = { id = "iv-rogue-260-1",
    name = "Combat: Sinister Strike",
    gearSpec = 260,
    trees = { 16, 35, 0 },
    source = "Icy Veins, Combat Rogue talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Combat with Sinister Strike as the Combo Point builder: raw damage with a little survival.",
    order = { 13732, 13732, 14162, 14162, 14162, 13705, 13705, 13705, 13743, 13743, 1329265, 1329265, 13742, 13742, 13712,
        1310711, 30919, 30919, 18427, 18427, 18427, 13715, 13715, 13877, 13960, 13960, 13960, 13960, 13960, 1329284,
        1329284, 1329284, 1329284, 1329284, 13750, 14138, 14138, 14138, 14138, 14138, 14156, 14156, 14156, 14168,
        14168, 14165, 14165, 14165, 1329256, 14128, 14177 } }

list[#list + 1] = { id = "iv-rogue-260-2",
    name = "Combat: Backstab",
    gearSpec = 260,
    trees = { 16, 35, 0 },
    source = "Icy Veins, Combat Rogue talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "The same Combat setup with Backstab as the Combo Point builder instead of Sinister Strike.",
    order = { 13732, 13732, 14162, 14162, 14162, 1224716, 1224716, 1224716, 13705, 13705, 13705, 13742, 13742, 1329265,
        1329265, 18427, 18427, 30919, 30919, 18427, 1310711, 13715, 13715, 13877, 13960, 13960, 13960, 13960, 13960,
        1329284, 1329284, 1329284, 1329284, 1329284, 13750, 14138, 14138, 14138, 14138, 14138, 14156, 14156, 14156,
        14168, 14168, 14165, 14165, 14165, 1329256, 14128, 14177 } }

list[#list + 1] = { id = "iv-rogue-261-1",
    name = "Subtlety: Bleed",
    gearSpec = 261,
    trees = { 15, 5, 31 },
    source = "Icy Veins, Subtlety Rogue talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Built on bleeds: Rupture as the core ability, Garrote for extra damage and Hemorrhage as a cheap Combo Point builder.",
    order = { 14057, 14057, 14057, 14057, 14057, 14079, 14079, 14079, 13983, 13983, 14171, 14171, 14171, 14183, 14082,
        14278, 13983, 13975, 13975, 16511, 13732, 13732, 14185, 13976, 13976, 13976, 1329286, 1329286, 1329286,
        1329286, 1329286, 1316709, 14162, 14162, 14162, 14144, 14144, 14138, 14138, 14138, 14156, 14156, 14156,
        14138, 14138, 1329256, 14128, 14165, 14165, 14082, 14128 } }
