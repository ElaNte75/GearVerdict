local _, addon = ...
-- Shaman talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.SHAMAN
if not list then return end

-- Builds both guides give, point for point at level 60.
local shared = {
    ["shaman-enhancement-1"] = "Icy Veins, Enhancement Shaman talent builds (updated 2026/11/22): Standard Endgame PvE Build",
    ["shaman-restoration-2"] = "Icy Veins, Restoration Shaman talent builds (updated 2026/11/04): Restoration Standard Talent Build",
}
for _, build in ipairs(list) do
    if shared[build.id] then
        build.alsoSource = shared[build.id]
        build.sources = { "Wowhead", "Icy Veins" }
    end
end

list[#list + 1] = { id = "iv-shaman-262-1",
    name = "Elemental: Raid Support",
    gearSpec = 262,
    trees = { 31, 4, 16 },
    source = "Icy Veins, Elemental Shaman talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Gives up a little damage to take Mana Tide Totem for the group.",
    order = { 16035, 16035, 16035, 16035, 16035, 16578, 16578, 16578, 16039, 16039, 16039, 16039, 16038, 16038, 16038,
        16164, 16086, 16086, 29062, 29062, 408438, 408438, 408438, 16120, 16089, 16089, 16089, 16089, 16089, 16166,
        29062, 16255, 16255, 16255, 16255, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 408510,
        16173, 16173, 16173, 16173, 16173, 29187, 16190 } }

list[#list + 1] = { id = "iv-shaman-262-2",
    name = "Elemental: Raid Maximum Throughput",
    gearSpec = 262,
    trees = { 32, 8, 11 },
    source = "Icy Veins, Elemental Shaman talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Skips Mana Tide Totem to take every damage and mana-saving talent.",
    order = { 16035, 16035, 16035, 16035, 16035, 16578, 16578, 16578, 16039, 16039, 16039, 16039, 16038, 16038, 16038,
        16164, 16086, 16086, 29062, 29062, 408438, 408438, 408438, 16120, 16089, 16089, 16089, 16089, 16089, 16166,
        29062, 16255, 16255, 16255, 16255, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 16173,
        16173, 408510, 16255, 16039, 17485, 17485, 17485 } }

list[#list + 1] = { id = "iv-shaman-262-3",
    name = "Elemental: PvP / World / Leveling",
    gearSpec = 262,
    trees = { 33, 7, 11 },
    source = "Icy Veins, Elemental Shaman talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "For PvP, the open world and leveling: swaps weaker damage talents for utility such as the new Earthbound.",
    order = { 16035, 16035, 16035, 16035, 16035, 16578, 16578, 16578, 16038, 16038, 16164, 16038, 16039, 16039, 16039,
        1222988, 29062, 29062, 29062, 16086, 408438, 408438, 408438, 16120, 16086, 16089, 16089, 16089, 16089,
        16089, 16166, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 16184, 16184, 408510, 16255,
        16255, 16255, 16255, 16255, 16039, 16039, 17485, 17485 } }

list[#list + 1] = { id = "iv-shaman-263-1",
    name = "Enhancement: Solo and Dungeon",
    gearSpec = 263,
    trees = { 12, 31, 8 },
    source = "Icy Veins, Enhancement Shaman talent builds (updated 2026/11/22)",
    sources = { "Icy Veins" },
    description = "Enhancement for solo play and dungeons at level 60, built around Stormstrike and its melee attacks, with some Restoration talents.",
    order = { 16255, 16255, 16255, 16255, 16255, 17485, 17485, 415140, 415140, 415140, 1223030, 16266, 16266, 16266,
        17485, 16262, 16262, 17364, 16256, 16256, 16256, 16256, 16256, 1223031, 1223031, 30812, 30812, 16268, 408498,
        408498, 425336, 16179, 16179, 16179, 16179, 16179, 1223033, 1223033, 1223033, 16039, 16039, 16039, 16039,
        16039, 16038, 16038, 16038, 30160, 30160, 30160, 16164 } }
