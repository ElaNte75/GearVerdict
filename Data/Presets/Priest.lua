local _, addon = ...
local presets = addon.Presets

-- Priest presets (data only). basis "simulated" = MythicSim numbers; "guide" = a Wowhead guide order made into numbers (rules in docs/REFRESHING-STAT-WEIGHTS.md) or the guide's own numbers.
-- Where one item stat covers two simulated rows (melee/spell crit, attack/ranged attack power), the higher row is used.

presets:Register("PRIEST", {
    specID = 256,
    basis = "guide",
    source = "Wowhead Forever stat priority (https://www.wowhead.com/forever/guide/classes/priest/discipline/stat-priority-pve-healer)",
    revision = "2026-12-08",
    caps = presets.caps.none,
    -- Order: Healing Power, Intellect, Spirit, Critical Strike, Spell Damage, Stamina.
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_INTELLECT_SHORT = 0.6,
        ITEM_MOD_SPIRIT_SHORT = 0.5,
        ITEM_MOD_CRIT_RATING_SHORT = 0.4,
        ITEM_MOD_SPELL_POWER_SHORT = 0.3,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})

presets:Register("PRIEST", {
    specID = 257,
    basis = "guide",
    source = "Wowhead Forever stat priority (https://www.wowhead.com/forever/guide/classes/priest/holy/stat-priority-pve-healer)",
    revision = "2026-12-08",
    caps = presets.caps.none,
    -- Order: Healing Power, Intellect, Mp5, Spirit, Spell Critical Strike, Stamina.
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_INTELLECT_SHORT = 0.6,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.5,
        ITEM_MOD_SPIRIT_SHORT = 0.4,
        ITEM_MOD_CRIT_RATING_SHORT = 0.3,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})

presets:Register("PRIEST", {
    specID = 258,
    basis = "simulated",
    source = "MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of shadow-priest",
    revision = "2026-12-08",
    caps = presets.caps.spell,
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.18,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.91,
        ITEM_MOD_HASTE_RATING_SHORT = 0.63,
        ITEM_MOD_INTELLECT_SHORT = 0.25,
    },
})
