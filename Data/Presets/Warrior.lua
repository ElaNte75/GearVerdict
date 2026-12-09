local _, addon = ...
local presets = addon.Presets

-- Warrior level 60 presets (data only), made 2026-12-09 from the level 60 guide's stat order.
--   basis \"simulated\": simulated numbers, rearranged so the stats the guide ranks follow its order;
--   basis \"guide\" (healers, tanks): the guide's order made into numbers with the guide rule.

presets:Register("WARRIOR", {
    specID = 71,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Weapon DPS > Hit > Expertise > Crit > Strength",
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Weapon DPS" } }, { { "Hit" } }, { { "Expertise" } }, { { "Crit" } }, { { "Strength" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 1.15,
        ITEM_MOD_CRIT_RATING_SHORT = 1.1,
        ITEM_MOD_STRENGTH_SHORT = 1,
        ITEM_MOD_AGILITY_SHORT = 0.87,
        ITEM_MOD_HASTE_RATING_SHORT = 0.85,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.45,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.22,
        ITEM_MOD_HIT_RATING_SHORT = 0,
    },
})

presets:Register("WARRIOR", {
    specID = 72,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Weapon DPS > Hit > Expertise > Crit > Strength",
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Weapon DPS" } }, { { "Hit" } }, { { "Expertise" } }, { { "Crit" } }, { { "Strength" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 1.21,
        ITEM_MOD_CRIT_RATING_SHORT = 1.05,
        ITEM_MOD_STRENGTH_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.96,
        ITEM_MOD_AGILITY_SHORT = 0.82,
        ITEM_MOD_HIT_RATING_SHORT = 0.76,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.45,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.19,
    },
})

presets:Register("WARRIOR", {
    specID = 73,
    basis = "guide",
    source = "Guide stat order (2026-12-09)",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Stamina > Armor > Agility > Avoidance > Defense > Expertise > Hit > Agility > Strength > Stamina",
    -- Tank: Defense counts fully until 440 Defense (no crits from a level 63 boss), see Engine/Scoring.lua.
    defenseCap = 440,
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { label = "Defensive", ranks = { { { "Stamina" } }, { { "Armor" } }, { { "Agility" } }, { { "Avoidance" } }, { { "Defense" } } } },
        { label = "Offensive", ranks = { { { "Expertise" } }, { { "Hit" } }, { { "Agility" } }, { { "Strength" } }, { { "Stamina" } } } },
    },
    weights = {
        ITEM_MOD_STAMINA_SHORT = 1,
        ITEM_MOD_AGILITY_SHORT = 0.9,
        ITEM_MOD_DODGE_RATING_SHORT = 0.8,
        ITEM_MOD_PARRY_RATING_SHORT = 0.8,
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.7,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.6,
        ITEM_MOD_HIT_RATING_SHORT = 0.5,
        ITEM_MOD_STRENGTH_SHORT = 0.4,
    },
})
