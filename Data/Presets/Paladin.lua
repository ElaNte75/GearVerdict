local _, addon = ...
local presets = addon.Presets

-- Paladin presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("PALADIN", {
    specID = 65,
    basis = "guide",
    source = "Wowhead Forever stat priority (https://www.wowhead.com/forever/guide/classes/paladin/holy/stat-priority-pve-healer)",
    revision = "2026-12-08",
    caps = presets.caps.none,
    -- Order: Healing Power, Intellect, Critical Strike, Spirit = Mp5.
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_INTELLECT_SHORT = 0.6,
        ITEM_MOD_CRIT_RATING_SHORT = 0.5,
        ITEM_MOD_SPIRIT_SHORT = 0.4,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.4,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})

presets:Register("PALADIN", {
    specID = 66,
    basis = "guide",
    source = "Wowhead Forever stat priority, Defensive Priority (https://www.wowhead.com/forever/guide/classes/paladin/protection/stat-priority-pve-tank); MythicSim tank pages score damage and threat only, not survival",
    revision = "2026-12-08",
    caps = presets.caps.hybrid,
    -- Order: Stamina, Defense, Armor (scored by the armor formula), Agility, Block Chance, Spell Power, Parry, Dodge, Strength, Hit, Expertise, Crit, Haste, Intellect.
    weights = {
        ITEM_MOD_STAMINA_SHORT = 1,
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.9,
        ITEM_MOD_AGILITY_SHORT = 0.8,
        ITEM_MOD_BLOCK_RATING_SHORT = 0.7,
        ITEM_MOD_SPELL_POWER_SHORT = 0.6,
        ITEM_MOD_PARRY_RATING_SHORT = 0.5,
        ITEM_MOD_DODGE_RATING_SHORT = 0.4,
        ITEM_MOD_STRENGTH_SHORT = 0.3,
        ITEM_MOD_HIT_RATING_SHORT = 0.2,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.1,
        ITEM_MOD_HASTE_RATING_SHORT = 0.1,
        ITEM_MOD_INTELLECT_SHORT = 0.1,
    },
})

presets:Register("PALADIN", {
    specID = 70,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of retribution-paladin",
    revision = "2026-12-08",
    caps = presets.caps.hybrid,
    -- Hit measured 0: the reference build is already at the hit cap.
    weights = {
        ITEM_MOD_HASTE_RATING_SHORT = 2.74,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 2.32,
        ITEM_MOD_SPELL_POWER_SHORT = 1.93,
        ITEM_MOD_CRIT_RATING_SHORT = 1.61,
        ITEM_MOD_INTELLECT_SHORT = 1.5,
        ITEM_MOD_AGILITY_SHORT = 1.25,
        ITEM_MOD_STRENGTH_SHORT = 1,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.41,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.09,
        ITEM_MOD_HIT_RATING_SHORT = 0,
    },
})
