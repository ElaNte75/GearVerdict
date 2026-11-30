local _, addon = ...
-- Priest talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.PRIEST
if not list then return end

builds.talents[14909] = builds.talents[14909] or { "Searing Light", "holy", 2 }
builds.talents[20711] = builds.talents[20711] or { "Spirit of Redemption", "holy", 1 }
builds.talents[27789] = builds.talents[27789] or { "Holy Reach", "holy", 2 }
builds.talents[401859] = builds.talents[401859] or { "Prayer of Mending", "holy", 1 }

list[#list + 1] = { id = "iv-priest-256-1",
    name = "Discipline: The Mitigation Machine",
    gearSpec = 256,
    trees = { 31, 20, 0 },
    source = "Icy Veins, Discipline Priest talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Prevents or reduces damage before it lands: great for single-target healing and absorbs, weaker at group healing.",
    order = { 1225132, 1225132, 1225132, 1225132, 1225132, 18551, 18551, 18551, 18551, 18551, 14751, 14520, 14520, 14520,
        14521, 14521, 14521, 14748, 14748, 14748, 402000, 425280, 425280, 425280, 425280, 425280, 402174, 431622,
        431622, 431622, 10060, 14889, 14889, 14889, 14889, 14889, 18530, 18530, 18530, 18530, 18530, 14913, 14913,
        14913, 15237, 14892, 14892, 14892, 14909, 14909, 27789 } }

list[#list + 1] = { id = "iv-priest-257-1",
    name = "Holy: Full Throttle Group Healer",
    gearSpec = 257,
    trees = { 17, 34, 0 },
    source = "Icy Veins, Holy Priest talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "The core Holy build: raw healing for one or many targets.",
    order = { 14908, 14908, 14908, 14889, 14889, 14889, 14889, 14889, 18530, 18530, 18530, 18530, 18530, 15237, 14892,
        14892, 14892, 14909, 14909, 14912, 14912, 14912, 1317006, 1317006, 20711, 14901, 14901, 14901, 14901, 14901,
        401859, 14898, 14898, 14898, 1225132, 1225132, 1225132, 1225132, 1225132, 18551, 18551, 18551, 18551, 18551,
        14521, 14521, 14521, 14751, 14523, 14523, 14523 } }

list[#list + 1] = { id = "iv-priest-258-1",
    name = "Shadow: Cookie Cutter",
    gearSpec = 258,
    trees = { 15, 3, 33 },
    source = "Icy Veins, Shadow Priest talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Reaches Shadowform in the Shadow tree and Meditation in Discipline: a simple build you can just play.",
    order = { 15260, 15260, 15260, 15260, 15260, 15275, 15275, 15273, 15273, 15273, 15273, 17322, 15407, 1225139, 1225139,
        15286, 1326159, 1326159, 1326159, 1326159, 1326159, 15257, 15257, 15257, 1309950, 1309950, 15487, 15259,
        15259, 15259, 15259, 15259, 15473, 14913, 14913, 14913, 1225132, 1225132, 1225132, 1225132, 1225132, 14523,
        14523, 14523, 18551, 18551, 14521, 14521, 14521, 18551, 18551 } }
