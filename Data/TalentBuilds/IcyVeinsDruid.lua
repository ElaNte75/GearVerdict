local _, addon = ...
-- Druid talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.DRUID
if not list then return end

builds.talents[5570] = builds.talents[5570] or { "Insect Swarm", "balance", 1 }
builds.talents[16814] = builds.talents[16814] or { "Starlight Wrath", "balance", 5 }
builds.talents[16821] = builds.talents[16821] or { "Moon and Stars", "balance", 2 }
builds.talents[16845] = builds.talents[16845] or { "Moonglow", "balance", 3 }
builds.talents[16850] = builds.talents[16850] or { "Improved Starfire", "balance", 5 }
builds.talents[16880] = builds.talents[16880] or { "Nature's Grace", "balance", 1 }
builds.talents[16896] = builds.talents[16896] or { "Moonfury", "balance", 5 }
builds.talents[16909] = builds.talents[16909] or { "Vengeance", "balance", 5 }
builds.talents[17063] = builds.talents[17063] or { "Nature's Focus", "restoration", 5 }
builds.talents[17074] = builds.talents[17074] or { "Improved Regrowth", "restoration", 5 }
builds.talents[17104] = builds.talents[17104] or { "Gift of Nature", "restoration", 5 }
builds.talents[17111] = builds.talents[17111] or { "Improved Rejuvenation", "restoration", 3 }
builds.talents[17116] = builds.talents[17116] or { "Nature's Swiftness", "restoration", 1 }
builds.talents[24858] = builds.talents[24858] or { "Moonkin Form", "balance", 1 }
builds.talents[408120] = builds.talents[408120] or { "Wild Growth", "restoration", 1 }
builds.talents[408248] = builds.talents[408248] or { "Eclipse", "balance", 3 }
builds.talents[1223083] = builds.talents[1223083] or { "Nature's Splendor", "balance", 1 }
builds.talents[1309631] = builds.talents[1309631] or { "Living Spirit", "restoration", 3 }

-- Builds both guides give, point for point at level 60.
local shared = {
    ["druid-feral-tank-4"] = "Icy Veins, Feral Druid talent builds (updated 2026/11/04): Bear Tank Only",
}
for _, build in ipairs(list) do
    if shared[build.id] then
        build.alsoSource = shared[build.id]
        build.sources = { "Wowhead", "Icy Veins" }
    end
end

list[#list + 1] = { id = "iv-druid-feral-hybrid",
    name = "Feral Tank: Hybrid Bear and Cat",
    gearSpec = 104,
    trees = { 8, 33, 10 },
    source = "Icy Veins, Feral Druid talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Almost every point in Feral, for both forms: survival talents plus damage in Bear and Cat, and a few Balance points for stats and damage. A little less damage than a one-role build, but you can tank or deal damage as needed.",
    order = { 16934, 16934, 16934, 16934, 16934, 16947, 16947, 16947, 17002, 17002, 1238122, 16998, 16998, 16942, 16942,
        1328617, 1328613, 16972, 17007, 1223242, 1223242, 16972, 16972, 1223246, 1223246, 1223246, 1223246, 1223246,
        407995, 17003, 17003, 17003, 17003, 17003, 17069, 17069, 17069, 17069, 17069, 1223081, 1223081, 1223081,
        1223081, 1223081, 1223082, 16819, 16819, 1322605, 16929, 16929, 16929 } }

list[#list + 1] = { id = "iv-druid-feral-cat",
    name = "Feral DPS: Cat DPS",
    gearSpec = 103,
    trees = { 8, 33, 10 },
    source = "Icy Veins, Feral Druid talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Pure Cat Form damage: drops Primal Bite and Thick Hide to take every Feral talent that helps Cat Form. It loses much of the Druid's tanking (survival and threat), so use it only for damage.",
    order = { 16934, 16934, 16934, 16934, 16934, 17002, 17002, 1238122, 16998, 16998, 16942, 16942, 16972, 17007, 1223242,
        1223242, 16972, 16972, 1223246, 1223246, 1223246, 1223246, 1223246, 17003, 17003, 17003, 17003, 17003,
        17069, 17069, 17069, 17069, 17069, 1223081, 1223081, 1223081, 1223081, 1223081, 1223082, 16819, 1223082,
        16958, 16958, 17056, 17056, 17056, 16966, 16966, 16966, 1328613, 1322605 } }

list[#list + 1] = { id = "iv-druid-102-1",
    name = "Balance: Eclipse & DoTs",
    gearSpec = 102,
    trees = { 41, 0, 10 },
    source = "Icy Veins, Balance Druid talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "The default Balance build: every essential Balance talent and the small damage boosts, playing with Eclipse and damage over time spells. About 5 points are free to move.",
    order = { 16814, 16814, 16814, 16814, 16814, 1223081, 1223081, 1223081, 1223081, 1223081, 16845, 16845, 16845, 16821,
        16821, 1223082, 1223082, 1223083, 16909, 16909, 16909, 16909, 16909, 5570, 16850, 16850, 16850, 16850,
        16850, 16880, 408248, 408248, 408248, 16896, 16896, 16896, 16896, 16896, 24858, 17063, 17063, 17063, 17063,
        17063, 17069, 17069, 17069, 17069, 17069, 16819, 16819 } }

list[#list + 1] = { id = "iv-druid-105-1",
    name = "Restoration: Default",
    gearSpec = 105,
    trees = { 18, 0, 33 },
    source = "Icy Veins, Restoration Druid talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Most points are the fixed Restoration healing talents; the build's variation is where the last points go outside Restoration (here, Balance).",
    order = { 16814, 16814, 16814, 16814, 16814, 16819, 16819, 17003, 17003, 17003, 17003, 17003, 17069, 17069, 17069,
        17069, 17069, 17106, 17106, 17106, 17104, 17104, 17104, 17104, 17104, 1328621, 17111, 17111, 17111, 18562,
        1309631, 1309631, 1309631, 17116, 17074, 17074, 17074, 17074, 17074, 408120, 1223081, 1223081, 1223081,
        1223081, 1223081, 1223082, 1223082, 1223083, 16845, 16845, 5570 } }
