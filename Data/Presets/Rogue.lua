local _, addon = ...
local presets = addon.Presets

-- Rogue level 60 presets (data only), made 2026-12-09 from the level 60 guide's stat order.
--   basis \"simulated\": simulated numbers, rearranged so the stats the guide ranks follow its order;
--   basis \"guide\" (healers, tanks): the guide's order made into numbers with the guide rule.

presets:Register("ROGUE", {
    specID = 259,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Expertise (to 6.5%) > Hit (to 8%) > Agility > Weapon Damage > Crit",
    -- Caps the guide names: Expertise to 6.5%, Hit to 8%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Expertise", "6.5%" } }, { { "Hit", "8%" } }, { { "Agility" } }, { { "Weapon Damage" } }, { { "Crit" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 2.85,
        ITEM_MOD_AGILITY_SHORT = 1.98,
        ITEM_MOD_CRIT_RATING_SHORT = 1.65,
        ITEM_MOD_HIT_RATING_SHORT = 1.53,
        ITEM_MOD_HASTE_RATING_SHORT = 1.4,
        ITEM_MOD_STRENGTH_SHORT = 1.1,
        ITEM_MOD_ATTACK_POWER_SHORT = 1,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.4,
    },
})

presets:Register("ROGUE", {
    specID = 260,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Expertise (to 6.5%) > Hit (to 8%) > Agility > Weapon Damage > Crit",
    -- Caps the guide names: Expertise to 6.5%, Hit to 8%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Expertise", "6.5%" } }, { { "Hit", "8%" } }, { { "Agility" } }, { { "Weapon Damage" } }, { { "Crit" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 2.45,
        ITEM_MOD_AGILITY_SHORT = 1.83,
        ITEM_MOD_HASTE_RATING_SHORT = 1.63,
        ITEM_MOD_HIT_RATING_SHORT = 1.62,
        ITEM_MOD_CRIT_RATING_SHORT = 1.36,
        ITEM_MOD_STRENGTH_SHORT = 1.1,
        ITEM_MOD_ATTACK_POWER_SHORT = 1,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.36,
    },
})

presets:Register("ROGUE", {
    specID = 261,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Weapon Damage > Expertise (to 6.5%) & Hit (to 8%) > Weapon Skill > Agility",
    -- Caps the guide names: Expertise to 6.5%, Hit to 8%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Weapon Damage" } }, { { "Expertise", "6.5%" }, { "Hit", "8%" } }, { { "Weapon Skill" } }, { { "Agility" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 2.09,
        ITEM_MOD_AGILITY_SHORT = 1.83,
        ITEM_MOD_HASTE_RATING_SHORT = 1.57,
        ITEM_MOD_CRIT_RATING_SHORT = 1.36,
        ITEM_MOD_HIT_RATING_SHORT = 1.29,
        ITEM_MOD_STRENGTH_SHORT = 1.1,
        ITEM_MOD_ATTACK_POWER_SHORT = 1,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.26,
    },
})
