local _, addon = ...
local presets = addon.Presets

-- Druid presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("DRUID", {
    specID = 102,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of balance-druid",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.16,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.71,
        ITEM_MOD_INTELLECT_SHORT = 0.21,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0,
    },
})

presets:Register("DRUID", {
    specID = 103,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of feral-druid",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    weights = {
        ITEM_MOD_AGILITY_SHORT = 1,
        ITEM_MOD_STRENGTH_SHORT = 0.87,
        ITEM_MOD_CRIT_RATING_SHORT = 0.78,
        ITEM_MOD_HIT_RATING_SHORT = 0.75,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.72,
        ITEM_MOD_HASTE_RATING_SHORT = 0.39,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.36,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.13,
    },
})

presets:Register("DRUID", {
    specID = 104,
    basis = "guide",
    source = "Wowhead Forever stat priority, Defensive Priority then Offensive Priority (https://www.wowhead.com/forever/guide/classes/druid/feral/stat-priority-pve-tank); MythicSim tank pages score damage and threat only, not survival",
    revision = "2026-12-08",
    caps = presets.caps.melee,
    -- Order: Stamina, Defense, Armor (scored by the armor formula), Agility, Avoidance (Dodge); then the guide's offensive list: Expertise, Hit, Crit, Haste, Strength.
    weights = {
        ITEM_MOD_STAMINA_SHORT = 1,
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.9,
        ITEM_MOD_AGILITY_SHORT = 0.8,
        ITEM_MOD_DODGE_RATING_SHORT = 0.7,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.6,
        ITEM_MOD_HIT_RATING_SHORT = 0.5,
        ITEM_MOD_CRIT_RATING_SHORT = 0.4,
        ITEM_MOD_HASTE_RATING_SHORT = 0.3,
        ITEM_MOD_STRENGTH_SHORT = 0.2,
    },
})

presets:Register("DRUID", {
    specID = 105,
    basis = "guide",
    source = "Wowhead Forever stat priority (https://www.wowhead.com/forever/guide/classes/druid/restoration/stat-priority-pve-healer)",
    revision = "2026-12-08",
    caps = presets.caps.none,
    -- Order: Spell Healing, Crit, Spell Haste, Spirit, Intellect, MP5, Stamina.
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.6,
        ITEM_MOD_HASTE_RATING_SHORT = 0.5,
        ITEM_MOD_SPIRIT_SHORT = 0.4,
        ITEM_MOD_INTELLECT_SHORT = 0.3,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.2,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})
