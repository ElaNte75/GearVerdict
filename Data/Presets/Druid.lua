local _, addon = ...
local presets = addon.Presets

-- Druid level 60 presets (data only), made 2026-12-09 from the Class Codex add-on (Forever, Icy Veins data of 2026-12-09).
-- Rules in docs/REFRESHING-STAT-WEIGHTS.md, "Class Codex method":
--   basis "simulated": MythicSim numbers, rearranged so the stats Class Codex ranks follow its order;
--   basis "guide" (healers, tanks): Class Codex order made into numbers with the guide rule.

presets:Register("DRUID", {
    specID = 102,
    basis = "simulated",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/balance-druid-ranged-dps-pve-stat-priority; numbers: MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of balance-druid",
    revision = "2026-12-09",
    caps = presets.caps.spell,
    order = "Hit (to 17%) > Crit > Spell Power > Intellect",
    -- Caps the guide names: Hit to 17%.
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Hit", "17%" } }, { { "Crit" } }, { { "Spell Power" } }, { { "Intellect" } } } },
    },
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 1.16,
        ITEM_MOD_HASTE_RATING_SHORT = 1,
        ITEM_MOD_CRIT_RATING_SHORT = 1,
        ITEM_MOD_SPELL_POWER_SHORT = 0.71,
        ITEM_MOD_INTELLECT_SHORT = 0.21,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0,
    },
})

presets:Register("DRUID", {
    specID = 103,
    basis = "simulated",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority; numbers: MythicSim Forever stat priority (client 1.60.1.70707, measured 2026-12-08, level 63 boss), page of feral-druid",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Weapon DPS > Expertise (6.5% or 14%) > Hit (8%) > Agility > Strength",
    -- Class Codex list used: "DPS And Tank Threat" (the first one on the page).
    -- Caps the guide names: Expertise 6.5% or 14%, Hit 8%.
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { label = "DPS And Tank Threat", ranks = { { { "Weapon DPS" } }, { { "Expertise", "6.5% or 14%" } }, { { "Hit", "8%" } }, { { "Agility" } }, { { "Strength" } } } },
        { label = "Tank Mitigation", ranks = { { { "Armor" } }, { { "Defense", "440" } }, { { "Stamina" } }, { { "Agility" } }, { { "Dodge" } } } },
    },
    weights = {
        ITEM_MOD_EXPERTISE_RATING_SHORT = 1,
        ITEM_MOD_AGILITY_SHORT = 0.87,
        ITEM_MOD_CRIT_RATING_SHORT = 0.78,
        ITEM_MOD_HIT_RATING_SHORT = 0.75,
        ITEM_MOD_STRENGTH_SHORT = 0.72,
        ITEM_MOD_HASTE_RATING_SHORT = 0.39,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.36,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.13,
    },
})

presets:Register("DRUID", {
    specID = 104,
    basis = "guide",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority",
    revision = "2026-12-09",
    caps = presets.caps.melee,
    order = "Armor > Defense (to 440) > Stamina > Agility > Dodge > Weapon DPS > Expertise (6.5% or 14%) > Hit (8%) > Agility > Strength",
    -- Tank: Defense counts fully until 440 Defense (no crits from a level 63 boss), see Engine/Scoring.lua.
    defenseCap = 440,
    -- Caps the guide names: Defense to 440, Expertise 6.5% or 14%, Hit 8%.
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { label = "Tank Mitigation", ranks = { { { "Armor" } }, { { "Defense", "440" } }, { { "Stamina" } }, { { "Agility" } }, { { "Dodge" } } } },
        { label = "DPS And Tank Threat", ranks = { { { "Weapon DPS" } }, { { "Expertise", "6.5% or 14%" } }, { { "Hit", "8%" } }, { { "Agility" } }, { { "Strength" } } } },
    },
    weights = {
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 1,
        ITEM_MOD_STAMINA_SHORT = 0.9,
        ITEM_MOD_AGILITY_SHORT = 0.8,
        ITEM_MOD_DODGE_RATING_SHORT = 0.7,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 0.6,
        ITEM_MOD_HIT_RATING_SHORT = 0.5,
        ITEM_MOD_STRENGTH_SHORT = 0.4,
    },
})

presets:Register("DRUID", {
    specID = 105,
    basis = "guide",
    source = "Class Codex (Icy Veins 2026-12-09) stat order, https://www.icy-veins.com/wow-forever/restoration-druid-healer-pve-stat-priority",
    revision = "2026-12-09",
    caps = presets.caps.none,
    order = "Healing > Intellect > Spirit > MP5 > Crit",
    -- The guide lists as Class Codex shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Healing" } }, { { "Intellect" } }, { { "Spirit" } }, { { "MP5" } }, { { "Crit" } } } },
    },
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_INTELLECT_SHORT = 0.6,
        ITEM_MOD_SPIRIT_SHORT = 0.5,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.4,
        ITEM_MOD_CRIT_RATING_SHORT = 0.3,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})
