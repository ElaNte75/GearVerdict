local _, addon = ...
local presets = addon.Presets

-- Paladin level 60 presets (data only), made 2026-12-09 from the level 60 guide's stat order.
--   basis \"simulated\": simulated numbers, rearranged so the stats the guide ranks follow its order;
--   basis \"guide\" (healers, tanks): the guide's order made into numbers with the guide rule.

presets:Register("PALADIN", {
    specID = 65,
    basis = "guide",
    source = "Guide stat order (2026-12-09)",
    revision = "2026-12-09",
    caps = presets.caps.none,
    order = "Healing > Intellect > Crit > Spirit > MP5",
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Healing" } }, { { "Intellect" } }, { { "Crit" } }, { { "Spirit" } }, { { "MP5" } } } },
    },
    weights = {
        ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1,
        ITEM_MOD_INTELLECT_SHORT = 0.6,
        ITEM_MOD_CRIT_RATING_SHORT = 0.5,
        ITEM_MOD_SPELL_POWER_SHORT = 0.5,
        ITEM_MOD_SPIRIT_SHORT = 0.4,
        ITEM_MOD_MANA_REGENERATION_SHORT = 0.3,
        ITEM_MOD_STAMINA_SHORT = 0.05,
    },
})

presets:Register("PALADIN", {
    specID = 66,
    basis = "guide",
    source = "Guide stat order (2026-12-09)",
    revision = "2026-12-09",
    caps = presets.caps.hybrid,
    order = "Stamina > Defense (to 440) > Spell Power > Intellect > Strength",
    -- Tank: Defense counts fully until 440 Defense (no crits from a level 63 boss), see Engine/Scoring.lua.
    defenseCap = 440,
    -- Caps the guide names: Defense to 440.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { ranks = { { { "Stamina" } }, { { "Defense", "440" } }, { { "Spell Power" } }, { { "Intellect" } }, { { "Strength" } } } },
    },
    weights = {
        ITEM_MOD_STAMINA_SHORT = 1,
        ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.9,
        ITEM_MOD_SPELL_POWER_SHORT = 0.8,
        ITEM_MOD_INTELLECT_SHORT = 0.7,
        ITEM_MOD_STRENGTH_SHORT = 0.6,
    },
})

presets:Register("PALADIN", {
    specID = 70,
    basis = "simulated",
    source = "Guide stat order (2026-12-09); numbers: simulation (2026-12-08)",
    revision = "2026-12-09",
    caps = presets.caps.hybrid,
    order = "Weapon Damage > Hit (8%) > Expertise (6.5%) > Strength > Spell Power",
    -- Guide list used: "Unsealed Wrath Build" (the first one on the page).
    -- Caps the guide names: Expertise 6.5%, Hit 8%.
    -- The guide lists as the guide shows them (Specialization page): ranks, a rank = { name, note? } pairs.
    guideLists = {
        { label = "Unsealed Wrath Build", ranks = { { { "Weapon Damage" } }, { { "Hit", "8%" } }, { { "Expertise", "6.5%" } }, { { "Strength" } }, { { "Spell Power" } } } },
        { label = "Holy Shock Build", ranks = { { { "Weapon DPS" } }, { { "Hit", "8%" } }, { { "Spell Power" } }, { { "Crit" } }, { { "Expertise", "6.5%" } } } },
    },
    weights = {
        ITEM_MOD_HASTE_RATING_SHORT = 2.74,
        ITEM_MOD_EXPERTISE_RATING_SHORT = 2.32,
        ITEM_MOD_STRENGTH_SHORT = 1.93,
        ITEM_MOD_CRIT_RATING_SHORT = 1.61,
        ITEM_MOD_INTELLECT_SHORT = 1.5,
        ITEM_MOD_AGILITY_SHORT = 1.25,
        ITEM_MOD_SPELL_POWER_SHORT = 1,
        ITEM_MOD_ATTACK_POWER_SHORT = 0.41,
        ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 0.09,
        ITEM_MOD_HIT_RATING_SHORT = 0,
    },
})
