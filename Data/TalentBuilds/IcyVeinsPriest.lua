local _, addon = ...
-- Priest talent builds from Icy Veins, read from the Class Codex add-on (Forever version, Icy Veins data of 2026-12-09).
-- GENERATED on 2026-12-09 (docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method"): order = the guide's point order,
-- one spell id per level 10-60. A build whose points at level 60 are the same as an older Icy Veins build keeps that
-- build's id, name and description. A build with exactly the same points at level 60 as a Wowhead build is not
-- added twice: that build gets Icy Veins as a second source (alsoSource) instead.
local builds = addon.TalentBuilds
local list = builds.byClass.PRIEST
if not list then return end

builds.talents[10060] = builds.talents[10060] or { "Power Infusion", "discipline", 1 }
builds.talents[14520] = builds.talents[14520] or { "Mental Agility", "discipline", 3 }
builds.talents[14521] = builds.talents[14521] or { "Meditation", "discipline", 3 }
builds.talents[14523] = builds.talents[14523] or { "Silent Resolve", "discipline", 3 }
builds.talents[14524] = builds.talents[14524] or { "Wand Specialization", "discipline", 2 }
builds.talents[14748] = builds.talents[14748] or { "Improved Power Word: Shield", "discipline", 3 }
builds.talents[14751] = builds.talents[14751] or { "Inner Focus", "discipline", 1 }
builds.talents[14889] = builds.talents[14889] or { "Holy Specialization", "holy", 5 }
builds.talents[14892] = builds.talents[14892] or { "Inspiration", "holy", 3 }
builds.talents[14898] = builds.talents[14898] or { "Spiritual Healing", "holy", 3 }
builds.talents[14901] = builds.talents[14901] or { "Spiritual Guidance", "holy", 5 }
builds.talents[14908] = builds.talents[14908] or { "Improved Renew", "holy", 3 }
builds.talents[14909] = builds.talents[14909] or { "Searing Light", "holy", 2 }
builds.talents[14912] = builds.talents[14912] or { "Improved Healing", "holy", 3 }
builds.talents[14913] = builds.talents[14913] or { "Twilight Focus", "holy", 3 }
builds.talents[15237] = builds.talents[15237] or { "Holy Nova", "holy", 1 }
builds.talents[15257] = builds.talents[15257] or { "Shadow Weaving", "shadow-magic", 3 }
builds.talents[15259] = builds.talents[15259] or { "Darkness", "shadow-magic", 5 }
builds.talents[15260] = builds.talents[15260] or { "Shadow Focus", "shadow-magic", 5 }
builds.talents[15270] = builds.talents[15270] or { "Spirit Tap", "shadow-magic", 5 }
builds.talents[15273] = builds.talents[15273] or { "Improved Mind Blast", "shadow-magic", 5 }
builds.talents[15275] = builds.talents[15275] or { "Improved Shadow Word: Pain", "shadow-magic", 2 }
builds.talents[15286] = builds.talents[15286] or { "Vampiric Embrace", "shadow-magic", 1 }
builds.talents[15407] = builds.talents[15407] or { "Mind Flay", "shadow-magic", 1 }
builds.talents[15473] = builds.talents[15473] or { "Shadowform", "shadow-magic", 1 }
builds.talents[15487] = builds.talents[15487] or { "Silence", "shadow-magic", 1 }
builds.talents[17322] = builds.talents[17322] or { "Shadow Reach", "shadow-magic", 2 }
builds.talents[18530] = builds.talents[18530] or { "Divine Fury", "holy", 5 }
builds.talents[18551] = builds.talents[18551] or { "Mental Strength", "discipline", 5 }
builds.talents[20711] = builds.talents[20711] or { "Spirit of Redemption", "holy", 1 }
builds.talents[27789] = builds.talents[27789] or { "Holy Reach", "holy", 2 }
builds.talents[401859] = builds.talents[401859] or { "Prayer of Mending", "holy", 1 }
builds.talents[402000] = builds.talents[402000] or { "Soul Warding", "discipline", 1 }
builds.talents[402174] = builds.talents[402174] or { "Penance", "discipline", 1 }
builds.talents[425280] = builds.talents[425280] or { "Renewed Hope", "discipline", 5 }
builds.talents[431622] = builds.talents[431622] or { "Divine Aegis", "discipline", 3 }
builds.talents[1225132] = builds.talents[1225132] or { "Twin Disciplines", "discipline", 5 }
builds.talents[1225139] = builds.talents[1225139] or { "Improved Mind Flay", "shadow-magic", 2 }
builds.talents[1309950] = builds.talents[1309950] or { "Devouring Contagion", "shadow-magic", 2 }
builds.talents[1309969] = builds.talents[1309969] or { "Power in Light", "discipline", 5 }
builds.talents[1317006] = builds.talents[1317006] or { "Litany of Light", "holy", 2 }
builds.talents[1326159] = builds.talents[1326159] or { "Dark Inspiration", "shadow-magic", 5 }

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

add({ id = "iv-priest-256-1",
    name = "Discipline: The Mitigation Machine",
    gearSpec = 256,
    trees = { 31, 20, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): The Mitigation Machine",
    sources = { "Icy Veins" },
    description = "Prevents or reduces damage before it lands: great for single-target healing and absorbs, weaker at group healing.",
    order = { 1225132, 1225132, 1225132, 1225132, 1225132, 18551, 18551, 18551, 18551, 18551, 14751, 14520, 14520, 14520, 14521, 
        14521, 14521, 14748, 14748, 14748, 402000, 425280, 425280, 425280, 425280, 425280, 402174, 431622, 431622, 431622, 
        10060, 14889, 14889, 14889, 14889, 14889, 18530, 18530, 18530, 18530, 18530, 14913, 14913, 14913, 15237, 
        14892, 14892, 14892, 14909, 14909, 27789 } })

add({ id = "iv-priest-257-1",
    name = "Holy: Full Throttle Group Healer",
    gearSpec = 257,
    trees = { 17, 34, 0 },
    source = "Icy Veins via Class Codex (2026-12-09): Full Throttle Group Healer",
    sources = { "Icy Veins" },
    description = "The core Holy build: raw healing for one or many targets.",
    order = { 14908, 14908, 14908, 14889, 14889, 14889, 14889, 14889, 18530, 18530, 18530, 18530, 18530, 15237, 14892, 
        14892, 14892, 14909, 14909, 14912, 14912, 14912, 1317006, 1317006, 20711, 14901, 14901, 14901, 14901, 14901, 
        401859, 14898, 14898, 14898, 1225132, 1225132, 1225132, 1225132, 1225132, 18551, 18551, 18551, 18551, 18551, 14521, 
        14521, 14521, 14751, 14523, 14523, 14523 } })

add({ id = "iv-priest-258-1",
    name = "Shadow: Cookie Cutter",
    gearSpec = 258,
    trees = { 15, 3, 33 },
    source = "Icy Veins via Class Codex (2026-12-09): Cookie Cutter Talent Build",
    sources = { "Icy Veins" },
    description = "Reaches Shadowform in the Shadow tree and Meditation in Discipline: a simple build you can just play.",
    order = { 15260, 15260, 15260, 15260, 15260, 15275, 15275, 15273, 15273, 15273, 15273, 17322, 15407, 1225139, 1225139, 
        15286, 1326159, 1326159, 1326159, 1326159, 1326159, 15257, 15257, 15257, 1309950, 1309950, 15487, 15259, 15259, 15259, 
        15259, 15259, 15473, 14913, 14913, 14913, 1225132, 1225132, 1225132, 1225132, 1225132, 14523, 14523, 14523, 18551, 
        18551, 14521, 14521, 14521, 18551, 18551 } })

for index = #list, 1, -1 do
    if wowhead(list[index]) then table.remove(list, index) end
end
