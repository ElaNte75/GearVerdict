local _, addon = ...
-- Warlock talent builds from Icy Veins (added 2026-11-26). GENERATED from the Icy Veins WoW Forever build pages:
-- each build's order = its "Open in Calculator" link, one letter per point in the order the guide placed them,
-- decoded with the calculator's talent letters of that link's own version. Kept apart from the generated
-- Wowhead file so a Wowhead refresh does not remove them. A build with exactly the same points at level 60 as a
-- Wowhead build is not added twice: that build gets Icy Veins as a second source (alsoSource) instead.
-- Descriptions are our short wording of the guide page's text.
local builds = addon.TalentBuilds
local list = builds.byClass.WARLOCK
if not list then return end

builds.talents[17778] = builds.talents[17778] or { "Cataclysm", "destruction", 3 }
builds.talents[17788] = builds.talents[17788] or { "Bane", "destruction", 5 }
builds.talents[17793] = builds.talents[17793] or { "Improved Shadow Bolt", "destruction", 5 }
builds.talents[17804] = builds.talents[17804] or { "Soul Siphon", "affliction", 3 }
builds.talents[17810] = builds.talents[17810] or { "Improved Corruption", "affliction", 5 }
builds.talents[17877] = builds.talents[17877] or { "Shadowburn", "destruction", 1 }
builds.talents[17927] = builds.talents[17927] or { "Agonizing Flames", "destruction", 3 }
builds.talents[17959] = builds.talents[17959] or { "Ruin", "destruction", 5 }
builds.talents[18094] = builds.talents[18094] or { "Nightfall", "affliction", 2 }
builds.talents[18119] = builds.talents[18119] or { "Aftermath", "destruction", 5 }
builds.talents[18174] = builds.talents[18174] or { "Suppression", "affliction", 5 }
builds.talents[18182] = builds.talents[18182] or { "Improved Life Tap", "affliction", 2 }
builds.talents[18265] = builds.talents[18265] or { "Siphon Life", "affliction", 1 }
builds.talents[18271] = builds.talents[18271] or { "Shadow Mastery", "affliction", 5 }
builds.talents[18288] = builds.talents[18288] or { "Amplify Curse", "affliction", 1 }
builds.talents[18697] = builds.talents[18697] or { "Demonic Embrace", "demonology", 5 }
builds.talents[18709] = builds.talents[18709] or { "Master Summoner", "demonology", 2 }
builds.talents[18731] = builds.talents[18731] or { "Fel Vitality", "demonology", 3 }
builds.talents[18754] = builds.talents[18754] or { "Improved Sayaad", "demonology", 3 }
builds.talents[18769] = builds.talents[18769] or { "Unholy Power", "demonology", 5 }
builds.talents[18788] = builds.talents[18788] or { "Demonic Sacrifice", "demonology", 1 }
builds.talents[18827] = builds.talents[18827] or { "Improved Bane of Agony", "affliction", 2 }
builds.talents[19028] = builds.talents[19028] or { "Soul Link", "demonology", 1 }
builds.talents[23785] = builds.talents[23785] or { "Master Demonologist", "demonology", 5 }
builds.talents[412732] = builds.talents[412732] or { "Demonic Knowledge", "demonology", 3 }
builds.talents[412751] = builds.talents[412751] or { "Fire and Brimstone", "destruction", 3 }
builds.talents[412758] = builds.talents[412758] or { "Incinerate", "destruction", 1 }
builds.talents[425464] = builds.talents[425464] or { "Demonic Pact", "demonology", 1 }
builds.talents[426316] = builds.talents[426316] or { "Shadow and Flame", "destruction", 5 }
builds.talents[427712] = builds.talents[427712] or { "Pandemic", "affliction", 3 }
builds.talents[440870] = builds.talents[440870] or { "Decimation", "demonology", 2 }
builds.talents[1225214] = builds.talents[1225214] or { "Demonic Energies", "demonology", 2 }
builds.talents[1225228] = builds.talents[1225228] or { "Bane of Havoc", "destruction", 1 }
builds.talents[1235316] = builds.talents[1235316] or { "Demonic Aegis", "demonology", 2 }
builds.talents[1293695] = builds.talents[1293695] or { "Demonic Brand", "demonology", 3 }
builds.talents[1293817] = builds.talents[1293817] or { "Conflagrate", "destruction", 1 }
builds.talents[1310949] = builds.talents[1310949] or { "Malevolence", "affliction", 5 }
builds.talents[1316697] = builds.talents[1316697] or { "Wrack", "affliction", 1 }

list[#list + 1] = { id = "iv-warlock-265-1",
    name = "Affliction: Wrack",
    gearSpec = 265,
    trees = { 35, 11, 5 },
    source = "Icy Veins, Affliction Warlock talent builds (updated 2026/11/16)",
    sources = { "Icy Veins" },
    description = "For dungeons and raids: several damage over time spells plus Wrack, and the Shadow damage bonus from sacrificing an Imp.",
    order = { 18182, 18182, 18174, 18174, 18174, 18174, 18174, 17810, 17810, 17810, 17810, 17810, 18827, 18827, 427712,
        427712, 427712, 1310949, 1310949, 1310949, 1310949, 1310949, 18094, 18094, 18265, 18271, 18271, 18271,
        18271, 18271, 1316697, 18697, 18697, 18697, 18697, 18697, 1235316, 1235316, 18731, 18731, 18731, 18788,
        17793, 17793, 17793, 17793, 17793, 17804, 17804, 17804, 18288 } }

list[#list + 1] = { id = "iv-warlock-266-1",
    name = "Demonology: Demonic Pact Succubus",
    gearSpec = 266,
    trees = { 2, 31, 18 },
    source = "Icy Veins, Demonology Warlock talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Fights next to a Succubus while keeping the Shadow damage bonus of Demonic Sacrifice, through Demonic Pact.",
    order = { 17788, 17788, 17788, 17788, 17788, 17793, 17793, 17793, 17793, 17793, 17959, 17959, 17959, 17959, 17959,
        17927, 17927, 17927, 17810, 17810, 18769, 18769, 18769, 18769, 18769, 1225214, 1225214, 18731, 18731, 18731,
        18788, 18754, 18754, 18754, 18709, 18709, 1293695, 1293695, 1293695, 440870, 19028, 412732, 412732, 412732,
        23785, 23785, 23785, 23785, 23785, 440870, 425464 } }

list[#list + 1] = { id = "iv-warlock-267-1",
    name = "Destruction: Demonic Sacrifice Fire",
    gearSpec = 267,
    trees = { 7, 11, 33 },
    source = "Icy Veins, Destruction Warlock talent builds (updated 2026/11/04)",
    sources = { "Icy Veins" },
    description = "Fire damage build: Demonic Sacrifice (sacrifice a Succubus for 15% Fire damage) plus the main Destruction talents.",
    order = { 18174, 18174, 18174, 18174, 18174, 17810, 17810, 18697, 18697, 18697, 18697, 18697, 1235316, 1235316, 18731,
        18731, 18731, 18788, 17788, 17788, 17788, 17788, 17788, 18119, 18119, 18119, 18119, 18119, 17778, 17778,
        17778, 17959, 17959, 17959, 17959, 17959, 17877, 17927, 17927, 17927, 1293817, 1225228, 412751, 412751,
        412751, 426316, 426316, 426316, 426316, 426316, 412758 } }
