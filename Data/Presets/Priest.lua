local _, addon = ...
local presets = addon.Presets

-- Priest level 60 presets (data only), made 2026-12-09 from the Class Codex add-on (Forever, Icy Veins data of 2026-12-09).
-- Rules in docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method":
--   basis "simulated": MythicSim numbers, rearranged so the stats Class Codex ranks follow its order;
--   basis "guide" (healers, tanks): Class Codex order made into numbers with the guide rule.

presets:Register("PRIEST", {
    specID = 256,
    basis = "guide",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/discipline-priest-healer-pve-stat-priority",
    revision = "2026-12-09",
    caps = presets.caps.none,
    order = "Healing > MP5 > Intellect & Spirit > Crit",
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Healing" } }, { { "MP5" } }, { { "Intellect" }, { "Spirit" } }, { { "Crit" } } } },
    },
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.6,
        ITEM_MOD_INTELLECT_SHORT = 0.5,
        ITEM_MOD_SPIRIT_SHORT = 0.5,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_CRIT_RATING_SHORT = 0.4,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})

presets:Register("PRIEST", {
    specID = 257,
    basis = "guide",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/holy-priest-healer-pve-stat-priority",
    revision = "2026-12-09",
    caps = presets.caps.none,
    order = "Healing > MP5 > Spirit & Intellect > Crit",
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Healing" } }, { { "MP5" } }, { { "Spirit" }, { "Intellect" } }, { { "Crit" } } } },
    },
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.6,
        ITEM_MOD_SPIRIT_SHORT = 0.5,
        ITEM_MOD_INTELLECT_SHORT = 0.5,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_CRIT_RATING_SHORT = 0.4,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})

presets:Register("PRIEST", {
    specID = 258,
    basis = "simulated",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/shadow-priest-ranged-dps-pve-stat-priority; numbers: MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of shadow-priest",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit (to 17%) > Spell Power > Crit > Spell Penetration > Spirit",
    -- Caps the guide names: Hit to 17%.
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit", "17%" } }, { { "Spell Power" } }, { { "Crit" } }, { { "Spell Penetration" } }, { { "Spirit" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.18,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.91,
        ITEM_MOD_SPELL_PENETRATION_SHORT = 0.81,
        ITEM_MOD_SPIRIT_SHORT = 0.71,
        ITEM_MOD_HASTE_RATING_SHORT = 0.63,
        ITEM_MOD_INTELLECT_SHORT = 0.25,
    },
})
