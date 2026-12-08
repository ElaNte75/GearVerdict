local _, addon = ...
local presets = addon.Presets

-- Warrior presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("WARRIOR", {
    specID = 71,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of arms-warrior",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    -- Hit measured 0: the reference build is already at the hit cap.
    weights = {
        ITEM_MOD_CRIT_RATING_SHORT = 1.15,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 1.1,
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
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of warrior (Fury)",
    revision = "2026-12-08",
    caps = presets.caps.melee,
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
    source = "Wowhead Forever stat priority, Defensive Priority (https://www.wowhead.com/forever/guide/classes/warrior/protection/stat-priority-pve-tank); MythicSim tank pages score damage and threat only, not survival",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    -- Order: Stamina, Defense, Armor (scored by the armor formula), Agility, Parry, Dodge, Block Value, Expertise, Block Chance, Attack Power/Strength, Hit, Crit, Haste.
    weights = {
        ITEM_MOD_STAMINA_SHORT = 1,
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.9,
        ITEM_MOD_AGILITY_SHORT = 0.8,
        ITEM_MOD_PARRY_RATING_SHORT = 0.7,
        ITEM_MOD_DODGE_RATING_SHORT = 0.6,
        ITEM_MOD_BLOCK_VALUE_SHORT = 0.5,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.4,
        ITEM_MOD_BLOCK_RATING_SHORT = 0.3,
        ITEM_MOD_STRENGTH_SHORT = 0.2,
        ITEM_MOD_HIT_RATING_SHORT = 0.1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.1,
    },
})
