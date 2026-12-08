local _, addon = ...
local presets = addon.Presets

-- Leveling tables (data only): used below level 60, at 60 the level 60 presets take over (Data\Presets.lua).
-- Source: each spec's Icy Veins leveling guide, section "Stats" (Fire Mage: "Stats and Gear"), read 2026-12-08:
--   https://www.icy-veins.com/wow-forever/<spec>-<class>-leveling
-- Elemental Shaman has no Icy Veins list; it uses Wowhead's "Best Stats for Leveling":
--   https://www.wowhead.com/forever/guide/classes/shaman/elemental/dps-leveling-tips
-- Enhancement and Restoration Shaman have no leveling stat list anywhere: they keep their level 60 table.
-- The guides give an ORDER only, made into numbers with the guide rule (docs/REFRESHING-STAT-WEIGHTS.md):
-- first stat 1, then 0.1 less per rank, never below 0.1; stats the guide lists together share a value.
-- Not item stats, so left out: Weapon Damage / DPS (judged by the weapon comparison), Item Level, notes.
-- Armor is scored by the armor formula (Engine\Scoring.lua). A list without Stamina gets 0.3 x its main stat.

local SOURCE = "Icy Veins Forever leveling guide, Stats section (https://www.icy-veins.com/wow-forever/%s-leveling)"
local REVISION = "2026-12-08"

local function add(specID, page, order, weights)
    presets:RegisterLeveling(specID, {
        source = string.format(SOURCE, page),
        revision = REVISION,
        order = order,
        weights = weights,
    })
end

-- Warrior
add(71, "arms-warrior", "Weapon Damage > Hit & Expertise > Agility & Crit > Strength & Attack Power", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1,
    ITEM_MOD_AGILITY_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.9,
    ITEM_MOD_STRENGTH_SHORT = 0.8, ITEM_MOD_ATTACK_POWER_SHORT = 0.8,
})
add(72, "fury-warrior", "Weapon Damage > Hit & Expertise > Strength & Attack Power > Agility & Crit", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1,
    ITEM_MOD_STRENGTH_SHORT = 0.9, ITEM_MOD_ATTACK_POWER_SHORT = 0.9,
    ITEM_MOD_AGILITY_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
})
add(73, "protection-warrior", "Weapon Damage > Hit & Expertise > Strength & Attack Power > Agility & Crit > Armor & Stamina > Defense, Dodge, Parry & Block", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1,
    ITEM_MOD_STRENGTH_SHORT = 0.9, ITEM_MOD_ATTACK_POWER_SHORT = 0.9,
    ITEM_MOD_AGILITY_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_STAMINA_SHORT = 0.7,
    ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.6, ITEM_MOD_DODGE_RATING_SHORT = 0.6,
    ITEM_MOD_PARRY_RATING_SHORT = 0.6, ITEM_MOD_BLOCK_RATING_SHORT = 0.6,
})

-- Paladin
-- Holy: the guide's list is Healing > Intellect > MP5 > Crit > Haste > Spirit and it says Spell Power is the top
-- stat when focused on damage (leveling is mostly damage), so Spell Power comes first.
add(65, "holy-paladin", "Spell Power (top when dealing damage) > Healing > Intellect > MP5 > Crit > Haste > Spirit", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_SPELL_HEALING_DONE_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 0.8,
    ITEM_MOD_MANA_REGENERATION_SHORT = 0.7, ITEM_MOD_CRIT_RATING_SHORT = 0.6, ITEM_MOD_HASTE_RATING_SHORT = 0.5,
    ITEM_MOD_SPIRIT_SHORT = 0.4,
})
add(66, "protection-paladin", "Stamina > Spell Power > Strength > Block > Hit > Defense > Armor > Intellect > Agility", {
    ITEM_MOD_STAMINA_SHORT = 1, ITEM_MOD_SPELL_POWER_SHORT = 0.9, ITEM_MOD_STRENGTH_SHORT = 0.8,
    ITEM_MOD_BLOCK_RATING_SHORT = 0.7, ITEM_MOD_HIT_RATING_SHORT = 0.6, ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.5,
    ITEM_MOD_INTELLECT_SHORT = 0.4, ITEM_MOD_AGILITY_SHORT = 0.3,
})
add(70, "retribution-paladin", "Weapon DPS > Hit & Expertise > Spell Power > Intellect > Crit > Strength & Attack Power > Agility", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1, ITEM_MOD_SPELL_POWER_SHORT = 0.9,
    ITEM_MOD_INTELLECT_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.7,
    ITEM_MOD_STRENGTH_SHORT = 0.6, ITEM_MOD_ATTACK_POWER_SHORT = 0.6, ITEM_MOD_AGILITY_SHORT = 0.5,
})

-- Hunter
add(253, "beast-mastery-hunter", "Weapon Damage > Hit > Agility > Crit > Intellect > Spirit > Stamina", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_AGILITY_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.6, ITEM_MOD_STAMINA_SHORT = 0.5,
})
add(254, "marksmanship-hunter", "Weapon Damage > Hit > Agility > Crit > Intellect > Spirit > Stamina", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_AGILITY_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.6, ITEM_MOD_STAMINA_SHORT = 0.5,
})
add(255, "survival-hunter", "Weapon Damage > Agility > Crit > Intellect > Spirit > Stamina", {
    ITEM_MOD_AGILITY_SHORT = 1, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 0.8,
    ITEM_MOD_SPIRIT_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.6,
})

-- Rogue
add(259, "assassination-rogue", "Weapon Damage (two Daggers) > Hit & Expertise > Agility > Crit > Strength > Stamina", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1, ITEM_MOD_AGILITY_SHORT = 0.9,
    ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.6,
})
add(260, "combat-rogue", "Weapon Damage > Hit & Expertise > Agility > Crit > Strength > Stamina", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1, ITEM_MOD_AGILITY_SHORT = 0.9,
    ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.6,
})
add(261, "subtlety-rogue", "Weapon Damage > Hit & Expertise > Agility > Attack Power > Crit > Strength", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1, ITEM_MOD_AGILITY_SHORT = 0.9,
    ITEM_MOD_ATTACK_POWER_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_STRENGTH_SHORT = 0.6,
})

-- Priest
-- Healers: Spell Power heals at half value, so it gets half of Healing when the guide does not rank it (the level 60
-- healer rule in docs/REFRESHING-STAT-WEIGHTS.md).
add(256, "discipline-priest", "Healing > MP5 > Intellect > Spirit > Crit", {
    ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1, ITEM_MOD_MANA_REGENERATION_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 0.8,
    ITEM_MOD_SPIRIT_SHORT = 0.7, ITEM_MOD_CRIT_RATING_SHORT = 0.6, ITEM_MOD_SPELL_POWER_SHORT = 0.5,
})
add(257, "holy-priest", "Healing > MP5 > Spirit > Intellect > Crit", {
    ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1, ITEM_MOD_MANA_REGENERATION_SHORT = 0.9, ITEM_MOD_SPIRIT_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_CRIT_RATING_SHORT = 0.6, ITEM_MOD_SPELL_POWER_SHORT = 0.5,
})
add(258, "shadow-priest", "Spell Power > Crit > Hit > Intellect > Spirit > Stamina > MP5", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_HIT_RATING_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.6, ITEM_MOD_STAMINA_SHORT = 0.5,
    ITEM_MOD_MANA_REGENERATION_SHORT = 0.4,
})

-- Shaman (Enhancement 263 and Restoration 264: no leveling list, they keep their level 60 table)
presets:RegisterLeveling(262, {
    source = "Wowhead Forever Elemental Shaman leveling guide, Best Stats for Leveling (https://www.wowhead.com/forever/guide/classes/shaman/elemental/dps-leveling-tips); Icy Veins has no stat list",
    revision = REVISION,
    order = "Spell Power > Intellect > Spirit > Crit & Spell Penetration > Hit",
    weights = {
        ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_INTELLECT_SHORT = 0.9, ITEM_MOD_SPIRIT_SHORT = 0.8,
        ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_SPELL_PENETRATION_SHORT = 0.7, ITEM_MOD_HIT_RATING_SHORT = 0.6,
    },
})

-- Mage
add(62, "arcane-mage", "Spell Power > Intellect > Spirit > Crit > Stamina", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_INTELLECT_SHORT = 0.9, ITEM_MOD_SPIRIT_SHORT = 0.8,
    ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.6,
})
add(63, "fire-mage", "Spell Power > Crit > Intellect > Spirit > Stamina", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 0.8,
    ITEM_MOD_SPIRIT_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.6,
})
add(64, "frost-mage", "Hit > Spell Damage > Crit > Spirit > Intellect > Stamina", {
    ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_SPELL_POWER_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_SPIRIT_SHORT = 0.7, ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_STAMINA_SHORT = 0.5,
})

-- Warlock
add(265, "affliction-warlock", "Spell Power > Crit > Spirit > Intellect & Stamina > Hit", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_SPIRIT_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.7, ITEM_MOD_HIT_RATING_SHORT = 0.6,
})
add(266, "demonology-warlock", "Spell Power > Crit > Hit > Intellect & Stamina > Spirit", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_HIT_RATING_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.6,
})
add(267, "destruction-warlock", "Spell Power > Hit > Crit > Intellect & Stamina > Spirit", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_HIT_RATING_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.6,
})

-- Druid
-- Balance: the guide lists Intellect first but marks Spell Power "Priority Stat", so Spell Power comes first.
add(102, "balance-druid", "Spell Power (Priority Stat) > Intellect > Crit > Haste > Spirit > MP5", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_INTELLECT_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_HASTE_RATING_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.6, ITEM_MOD_MANA_REGENERATION_SHORT = 0.5,
})
-- Feral: one leveling guide for both forms (Cat 103 and Bear 104).
for _, specID in ipairs({ 103, 104 }) do
    add(specID, "feral-druid", "Weapon DPS > Hit & Expertise > Crit > Agility > Strength & Attack Power > Stamina", {
        ITEM_MOD_HIT_RATING_SHORT = 1, ITEM_MOD_EXPERTISE_RATING_SHORT = 1, ITEM_MOD_CRIT_RATING_SHORT = 0.9,
        ITEM_MOD_AGILITY_SHORT = 0.8, ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_ATTACK_POWER_SHORT = 0.7,
        ITEM_MOD_STAMINA_SHORT = 0.6,
    })
end
-- Restoration: Spell Power is the guide's "Priority Stat while leveling", Healing its "Priority Stat".
add(105, "restoration-druid", "Spell Power (priority while leveling) > Healing > Intellect > Crit > Haste > Spirit > MP5", {
    ITEM_MOD_SPELL_POWER_SHORT = 1, ITEM_MOD_SPELL_HEALING_DONE_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 0.8,
    ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_HASTE_RATING_SHORT = 0.6, ITEM_MOD_SPIRIT_SHORT = 0.5,
    ITEM_MOD_MANA_REGENERATION_SHORT = 0.4,
})
