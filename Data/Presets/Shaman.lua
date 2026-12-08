local _, addon = ...
local presets = addon.Presets

-- Shaman presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("SHAMAN", {
    specID = 262,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of elemental-shaman",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.53,
        ITEM_MOD_HASTE_RATING_SHORT = 1.09,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.73,
        ITEM_MOD_INTELLECT_SHORT = 0.2,
    },
})

presets:Register("SHAMAN", {
    specID = 263,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of enhancement-shaman",
    revision = "2026-12-08",
    caps = presets.caps.hybrid,
    -- Hit 2.05 is the spell hit row; melee hit measured 0 (the reference build is at the melee cap).
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 4.31,
        ITEM_MOD_STRENGTH_SHORT = 2.2,
        ITEM_MOD_HIT_RATING_SHORT = 2.05,
        ITEM_MOD_INTELLECT_SHORT = 1.82,
        ITEM_MOD_CRIT_RATING_SHORT = 1.64,
        ITEM_MOD_SPELL_POWER_SHORT = 1.3,
        ITEM_MOD_AGILITY_SHORT = 1.29,
        ITEM_MOD_ATTACK_POWER_SHORT = 1,
        ITEM_MOD_HASTE_RATING_SHORT = 1,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.34,
    },
})

presets:Register("SHAMAN", {
    specID = 264,
    basis = "guide",
    source = "Wowhead Forever stat priority (https://www.wowhead.com/forever/guide/classes/shaman/restoration/stat-priority-pve-healer)",
    revision = "2026-12-08",
    caps = presets.caps.none,
    -- Order: Spell Healing, Crit, Haste, Intellect, Spirit, Mp5 (Spell Damage, Hit, Spell Piercing, Strength only while leveling), Stamina.
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.6,
        ITEM_MOD_HASTE_RATING_SHORT = 0.5,
        ITEM_MOD_INTELLECT_SHORT = 0.4,
        ITEM_MOD_SPIRIT_SHORT = 0.3,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.2,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})
