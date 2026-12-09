local _, addon = ...
local presets = addon.Presets

-- Shaman level 60 presets (data only), made 2026-12-09 from the Class Codex add-on (Forever, Icy Veins data of 2026-12-09).
-- Rules in docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method":
--   basis "simulated": MythicSim numbers, rearranged so the stats Class Codex ranks follow its order;
--   basis "guide" (healers, tanks): Class Codex order made into numbers with the guide rule.

presets:Register("SHAMAN", {
    specID = 262,
    basis = "simulated",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/elemental-shaman-ranged-dps-pve-stat-priority; numbers: MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of elemental-shaman",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Spell Power > Hit (to 17%) > Crit > Intellect > MP5",
    -- Caps the guide names: Hit to 17%.
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Spell Power" } }, { { "Hit", "17%" } }, { { "Crit" } }, { { "Intellect" } }, { { "MP5" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.53,
        ITEM_MOD_HASTE_RATING_SHORT = 1.09,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.73,
        ITEM_MOD_INTELLECT_SHORT = 0.2,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.1,
    },
})

presets:Register("SHAMAN", {
    specID = 263,
    basis = "simulated",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/enhancement-shaman-melee-dps-pve-stat-priority; numbers: MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of enhancement-shaman",
    revision = "2026-12-09",
    caps = presets.caps.hybrid,
    order = "Hit > Expertise > Crit > Intellect > Strength",
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit" } }, { { "Expertise" } }, { { "Crit" } }, { { "Intellect" } }, { { "Strength" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 4.31,
        ITEM_MOD_CRIT_RATING_SHORT = 2.2,
        ITEM_MOD_HIT_RATING_SHORT = 2.05,
        ITEM_MOD_INTELLECT_SHORT = 1.82,
        ITEM_MOD_STRENGTH_SHORT = 1.64,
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
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/restoration-shaman-healer-pve-stat-priority",
    revision = "2026-12-09",
    caps = presets.caps.none,
    order = "Healing > Crit > Intellect > Spirit > MP5",
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Healing" } }, { { "Crit" } }, { { "Intellect" } }, { { "Spirit" } }, { { "MP5" } } } },
    },
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 0.6,
        ITEM_MOD_INTELLECT_SHORT = 0.5,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_SPIRIT_SHORT = 0.4,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.3,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})
