local _, addon = ...
local presets = addon.Presets

-- Mage presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("MAGE", {
    specID = 62,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of arcane-mage",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.8,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_INTELLECT_SHORT = 0.95,
        ITEM_MOD_CRIT_RATING_SHORT = 0.8,
        ITEM_MOD_HASTE_RATING_SHORT = 0.58,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.39,
        ITEM_MOD_SPIRIT_SHORT = 0.26,
    },
})

presets:Register("MAGE", {
    specID = 63,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of fire-mage",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.6,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.76,
        ITEM_MOD_INTELLECT_SHORT = 0.4,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.11,
        ITEM_MOD_HASTE_RATING_SHORT = 0.07,
        ITEM_MOD_SPIRIT_SHORT = 0.05,
    },
})

presets:Register("MAGE", {
    specID = 64,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of frost-mage",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.56,
        ITEM_MOD_HASTE_RATING_SHORT = 1.11,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.66,
        ITEM_MOD_INTELLECT_SHORT = 0.17,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0,
        ITEM_MOD_SPIRIT_SHORT = 0,
    },
})
