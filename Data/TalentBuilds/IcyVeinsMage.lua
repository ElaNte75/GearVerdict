local _, addon = ...
-- Mage talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.MAGE
if not list then return end

builds.talents[11165] = builds.talents[11165] or { "Improved Frost Nova", "frost", 2 }
builds.talents[29441] = builds.talents[29441] or { "Magic Absorption", "arcane", 2 }

-- Builds both guides give, point for point at level 60.
local shared = {
    ["mage-arcane-1"] = "Icy Veins, Arcane Mage talent builds (updated 2026/11/04): Arcane Fire Talent Build",
    ["mage-fire-1"] = "Icy Veins, Fire Mage talent builds (updated 2026/11/04): Fire Arcane Talent Build",
}
for _, build in ipairs(list) do
    if shared[build.id] then
        build.alsoSource = shared[build.id]
        build.sources = { "Wowhead", "Icy Veins" }
    end
end

list[#list + 1] = { id = "iv-mage-63-1",
    name = "Fire: Frostfire Bolt",
    gearSpec = 63,
    trees = { 0, 29, 22 },
    source = "Icy Veins, Fire Mage talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Recommended for fights with many enemies: a near even mix of Fire and Frost, using Fingers of Frost and Shatter for big bursts of damage.",
    order = { 29438, 29438, 29438, 11189, 11189, 11207, 11207, 11207, 11207, 11207, 11165, 11160, 11160, 11160, 1312002,
        11170, 11170, 11170, 11958, 11071, 400647, 400647, 11069, 11069, 11069, 11069, 11069, 18459, 18459, 18459,
        18459, 18459, 11119, 11119, 11119, 11119, 11119, 11366, 11078, 11078, 400624, 29074, 11095, 11095, 11095,
        11115, 11115, 11115, 11124, 11124, 11124 } }

list[#list + 1] = { id = "iv-mage-64-1",
    name = "Frost: Deep Frost",
    gearSpec = 64,
    trees = { 7, 0, 44 },
    source = "Icy Veins, Frost Mage talent builds (updated 2026/11/10)",
    sources = { "Icy Veins" },
    description = "Almost every point in Frost, the rest in Arcane: the most Frost utility and control, for solo play and risky situations.",
    order = { 29438, 29438, 11070, 11070, 11070, 11070, 11070, 1312002, 11207, 11207, 11207, 11207, 11170, 11170, 11170,
        11207, 11958, 400647, 400647, 12472, 11190, 11190, 11190, 11160, 11160, 11160, 11185, 11426, 29438, 11180,
        11180, 11180, 11180, 11180, 16757, 16757, 11175, 11175, 11185, 11185, 11189, 28574, 28574, 28574, 6057,
        6057, 11210, 11210, 11165, 11165, 11175 } }

list[#list + 1] = { id = "iv-mage-64-2",
    name = "Frost: Cone of Cold Raiding (Arcane Meditation)",
    gearSpec = 64,
    trees = { 18, 0, 33 },
    source = "Icy Veins, Frost Mage talent builds (updated 2026/11/10)",
    sources = { "Icy Veins" },
    description = "Raid build around Improved Cone of Cold, with Arcane Meditation in the Arcane tree for mana.",
    order = { 6057, 6057, 28574, 28574, 28574, 11210, 11210, 11213, 11213, 11213, 11213, 11213, 29441, 29441, 11247,
        18462, 18462, 11070, 11070, 11070, 11070, 11070, 29438, 29438, 29438, 11207, 11207, 11207, 11207, 11207,
        1312002, 16757, 16757, 11170, 11170, 11170, 400647, 400647, 12472, 11190, 11190, 11190, 11180, 11180, 11180,
        11180, 11180, 11958, 11426, 11185, 18462 } }

list[#list + 1] = { id = "iv-mage-64-3",
    name = "Frost: Cone of Cold Raiding (Incineration)",
    gearSpec = 64,
    trees = { 10, 5, 36 },
    source = "Icy Veins, Frost Mage talent builds (updated 2026/11/10)",
    sources = { "Icy Veins" },
    description = "Raid build around Improved Cone of Cold, with Incineration in the Fire tree instead of Arcane Meditation.",
    order = { 6057, 6057, 28574, 28574, 28574, 11210, 11210, 11213, 11213, 11213, 11070, 11070, 11070, 11070, 11070,
        29438, 29438, 29438, 11207, 11207, 11207, 11207, 11207, 1312002, 16757, 16757, 11170, 11170, 11170, 400647,
        400647, 12472, 11190, 11190, 11190, 11180, 11180, 11180, 11180, 11180, 11958, 11426, 11185, 18459, 18459,
        18459, 18459, 18459, 11160, 11160, 11160 } }

list[#list + 1] = { id = "iv-mage-64-4",
    name = "Frost: AoE",
    gearSpec = 64,
    trees = { 18, 0, 33 },
    source = "Icy Veins, Frost Mage talent builds (updated 2026/11/10)",
    sources = { "Icy Veins" },
    description = "Frost build for killing groups of enemies at once (area-of-effect farming).",
    order = { 11189, 11189, 29438, 29438, 29438, 11175, 11175, 11175, 11165, 11165, 11207, 11207, 11207, 11207, 11207,
        1312002, 11185, 11185, 11185, 11160, 11160, 11160, 11170, 11170, 11170, 400647, 400647, 11190, 11190, 11190,
        12472, 11426, 28574, 28574, 28574, 6057, 6057, 11213, 11213, 11213, 11213, 11213, 11210, 11210, 11242,
        11242, 11242, 18462, 18462, 18462, 11958 } }
