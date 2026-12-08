local _, addon = ...
local presets = addon.Presets

-- Warlock presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("WARLOCK", {
    specID = 265,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of affliction-warlock",
    revision = "2026-12-08",
    caps = presets.caps.spell,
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
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of demonology-warlock",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.43,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.95,
        ITEM_MOD_CRIT_RATING_SHORT = 0.78,
        ITEM_MOD_INTELLECT_SHORT = 0.5,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.35,
    },
})

presets:Register("WARLOCK", {
    specID = 267,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of destruction-warlock",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.26,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.87,
        ITEM_MOD_CRIT_RATING_SHORT = 0.82,
        ITEM_MOD_INTELLECT_SHORT = 0.34,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.21,
    },
})
