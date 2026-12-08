local _, addon = ...
local presets = addon.Presets

-- Rogue presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("ROGUE", {
    specID = 259,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of assassination-rogue",
    revision = "2026-12-08",
    caps = presets.caps.melee,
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
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of combat-rogue",
    revision = "2026-12-08",
    caps = presets.caps.melee,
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
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of subtlety-rogue",
    revision = "2026-12-08",
    caps = presets.caps.melee,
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
