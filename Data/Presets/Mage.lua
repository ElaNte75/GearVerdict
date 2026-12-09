local _, addon = ...
local presets = addon.Presets

-- Mage level 60 presets (data only), made 2026-12-09 from the level 60 guide's stat order.
--   basis \"simulated\": simulated numbers, rearranged so the stats the guide ranks follow its order;
--   basis \"guide\" (healers, tanks): the guide's order made into numbers with the guide rule.

presets:Register("MAGE", {
    specID = 62,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit (to 17%) & Spell Power > Crit > Intellect > Spirit > MP5",
    -- Caps the guide names: Hit to 17%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit", "17%" }, { "Spell Power" } }, { { "Crit" } }, { { "Intellect" } }, { { "Spirit" } }, { { "MP5" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.8,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.95,
        ITEM_MOD_INTELLECT_SHORT = 0.8,
        ITEM_MOD_HASTE_RATING_SHORT = 0.58,
        ITEM_MOD_SPIRIT_SHORT = 0.39,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.26,
    },
})

presets:Register("MAGE", {
    specID = 63,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit (to 17%) & Spell Power > Crit > Intellect > Spirit > MP5",
    -- Caps the guide names: Hit to 17%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit", "17%" }, { "Spell Power" } }, { { "Crit" } }, { { "Intellect" } }, { { "Spirit" } }, { { "MP5" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.6,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.76,
        ITEM_MOD_INTELLECT_SHORT = 0.4,
        ITEM_MOD_SPIRIT_SHORT = 0.11,
        ITEM_MOD_HASTE_RATING_SHORT = 0.07,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.05,
    },
})

presets:Register("MAGE", {
    specID = 64,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit (to 17%) & Spell Power > Crit > Intellect > MP5 > Spirit",
    -- Caps the guide names: Hit to 17%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit", "17%" }, { "Spell Power" } }, { { "Crit" } }, { { "Intellect" } }, { { "MP5" } }, { { "Spirit" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.56,
        ITEM_MOD_HASTE_RATING_SHORT = 1.11,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.66,
        ITEM_MOD_INTELLECT_SHORT = 0.17,
        ITEM_MOD_SPIRIT_SHORT = 0,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0,
    },
})
