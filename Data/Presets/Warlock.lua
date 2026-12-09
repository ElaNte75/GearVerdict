local _, addon = ...
local presets = addon.Presets

-- Warlock level 60 presets (data only), made 2026-12-09 from the level 60 guide's stat order.
--   basis \"simulated\": simulated numbers, rearranged so the stats the guide ranks follow its order;
--   basis \"guide\" (healers, tanks): the guide's order made into numbers with the guide rule.

presets:Register("WARLOCK", {
    specID = 265,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit > Spell Power > Crit > Haste > Intellect",
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit" } }, { { "Spell Power" } }, { { "Crit" } }, { { "Haste" } }, { { "Intellect" } } } },
    },
    weights = {
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.71,
        ITEM_MOD_HASTE_RATING_SHORT = 0.64,
        ITEM_MOD_HIT_RATING_SHORT = 0.58,
        ITEM_MOD_INTELLECT_SHORT = 0.18,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0,
    },
})

presets:Register("WARLOCK", {
    specID = 266,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit > Spell Power > Crit > Haste > Intellect",
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit" } }, { { "Spell Power" } }, { { "Crit" } }, { { "Haste" } }, { { "Intellect" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.43,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.95,
        ITEM_MOD_HASTE_RATING_SHORT = 0.78,
        ITEM_MOD_INTELLECT_SHORT = 0.5,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.35,
    },
})

presets:Register("WARLOCK", {
    specID = 267,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit > Spell Power > Haste > Crit > Intellect",
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit" } }, { { "Spell Power" } }, { { "Haste" } }, { { "Crit" } }, { { "Intellect" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.26,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.87,
        ITEM_MOD_CRIT_RATING_SHORT = 0.82,
        ITEM_MOD_INTELLECT_SHORT = 0.34,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.21,
    },
})
