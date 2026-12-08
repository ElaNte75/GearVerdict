local _, addon = ...
local presets = addon.Presets

-- Hunter presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("HUNTER", {
    specID = 253,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of hunter (Beast Mastery)",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    weights = {
        ITEM_MOD_AGILITY_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.9,
        ITEM_MOD_CRIT_RATING_SHORT = 0.88,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.77,
        ITEM_MOD_INTELLECT_SHORT = 0.72,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.44,
        ITEM_MOD_RANGED_ATTACK_POWER_SHORT = 0.29,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.29,
        ITEM_MOD_HIT_RATING_SHORT = 0.16,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.13,
        ITEM_MOD_STRENGTH_SHORT = 0.1,
    },
})

presets:Register("HUNTER", {
    specID = 254,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of marksmanship-hunter",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    weights = {
        ITEM_MOD_AGILITY_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.83,
        ITEM_MOD_INTELLECT_SHORT = 0.45,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.43,
        ITEM_MOD_RANGED_ATTACK_POWER_SHORT = 0.28,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.28,
        ITEM_MOD_HIT_RATING_SHORT = 0.26,
        ITEM_MOD_HASTE_RATING_SHORT = 0.24,
        ITEM_MOD_STRENGTH_SHORT = 0.14,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.13,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0,
    },
})

presets:Register("HUNTER", {
    specID = 255,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of survival-hunter",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    weights = {
        ITEM_MOD_AGILITY_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.82,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.63,
        ITEM_MOD_INTELLECT_SHORT = 0.54,
        ITEM_MOD_HASTE_RATING_SHORT = 0.22,
        ITEM_MOD_RANGED_ATTACK_POWER_SHORT = 0.2,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.2,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.19,
        ITEM_MOD_STRENGTH_SHORT = 0.19,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.14,
        ITEM_MOD_HIT_RATING_SHORT = 0.13,
    },
})
