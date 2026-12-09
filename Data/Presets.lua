local _, addon = ...
local presets = {}
addon.Presets = presets

-- One preset per specialization. The numbers live in Data\Presets\<Class>.lua (data only) and are
-- registered here. Every preset says where its numbers come from:
--   basis = "simulated": copied from a published simulation (MythicSim); still provisional.
--   basis = "guide": made from guide priority orders only; the spacing between stats is our guess.
-- Since 2026-12-09 the level 60 orders come from the Class Codex add-on (Icy Veins data, Forever version).
-- Tanks with defenseCap: Defense counts fully until that Defense skill, then as much as Dodge (Engine/Scoring.lua).
presets.bySpec = {}

-- Caps at level 60 against a level 63 boss (MythicSim and Wowhead, client 1.60.1, checked 2026-12-08). 10 rating = 1%.
presets.caps = {
    melee = {
        ITEM_MOD_HIT_RATING_SHORT = { threshold = 80, after = 0 },
        ITEM_MOD_EXPERTISE_RATING_SHORT = { threshold = 65, after = 0 },
    },
    -- Hit counts for weapons and spells; the spell part keeps value until 17% (170 rating). Was 16% until 2026-12-08.
    hybrid = {
        ITEM_MOD_HIT_RATING_SHORT = { threshold = 170, after = 0 },
        ITEM_MOD_EXPERTISE_RATING_SHORT = { threshold = 65, after = 0 },
    },
    spell = {
        ITEM_MOD_HIT_RATING_SHORT = { threshold = 170, after = 0 },
    },
    none = {},
}

presets.basisText = {
    simulated = "Provisional weights: MythicSim numbers (level 60 raid boss) in the stat order of Class Codex (Icy Veins), not a DPS promise.",
    guide = "Provisional weights from the Class Codex (Icy Veins) stat order only, not simulated.",
    leveling = "Leveling weights from the stat order of this spec's leveling guide (below level 60). At level 60 the level 60 weights take over by themselves.",
}

-- Survival for damage specs (agreed with the user 2026-11-21): their simulated weights come from raid
-- fights where Stamina adds no damage, so it was 0. While leveling you get hit, and the Forever leveling
-- guide ranks Stamina third. Tables without a Stamina weight get 0.3 x their main stat's weight
-- (the same 0.3 Pawn's Forever weights use for Arms). This also gives Armor its value (Scoring).
local function addStamina(weights)
    if weights.ITEM_MOD_STAMINA_SHORT then return end
    local main = 0
    for _, key in ipairs({ "ITEM_MOD_STRENGTH_SHORT", "ITEM_MOD_AGILITY_SHORT", "ITEM_MOD_INTELLECT_SHORT",
        "ITEM_MOD_SPELL_POWER_SHORT" }) do
        main = math.max(main, weights[key] or 0)
    end
    if main > 0 then weights.ITEM_MOD_STAMINA_SHORT = math.floor(main * 0.3 * 100 + 0.5) / 100 end
end

function presets:Register(class, preset)
    local name = addon.SpecDetection:SpecName(preset.specID, class) or "?"
    preset.class = class
    preset.label = preset.label or (name .. " " .. class:sub(1, 1) .. class:sub(2):lower())
    preset.caps = preset.caps or self.caps.none
    addStamina(preset.weights)
    -- Damage specs: Hit is worth as much as their best stat until the hit cap (Engine/Scoring.lua HitWeight).
    preset.hitUntilCap = preset.basis == "simulated" and preset.caps.ITEM_MOD_HIT_RATING_SHORT ~= nil
    self.bySpec[preset.specID] = preset
    return preset
end

-- Since 2026-12-09 (decided by the user) gear is judged with the level 60 table at every level: the goal is level 60,
-- so gear is chosen to come as close as possible to the level 60 priorities. Data\PresetsLeveling.lua is no longer
-- loaded (no spec has a levelingTable), so the functions below always give the level 60 table.
-- Before that there were two tables per specialization (agreed with the user 2026-12-08):
--   below level 60: the stat order of the spec's leveling guide (Data\PresetsLeveling.lua), made into numbers;
--   at level 60: the level 60 preset above (MythicSim / Wowhead stat pages), with Hit counted only up to the cap.
-- A spec without a leveling list (Enhancement and Restoration Shaman) uses its level 60 table while leveling.
-- The leveling table reads everything it does not set itself (class, label, specID, ...) from the level 60 preset.
presets.MAX_LEVEL = 60

function presets:RegisterLeveling(specID, leveling)
    local preset = self.bySpec[specID]
    if not preset then return nil end
    leveling.basis = "leveling"
    leveling.leveling = true
    leveling.caps = self.caps.none
    addStamina(leveling.weights)
    preset.levelingTable = setmetatable(leveling, { __index = preset })
    return leveling
end

function presets:IsLeveling()
    local level = UnitLevel and UnitLevel("player")
    return type(level) == "number" and level > 0 and level < self.MAX_LEVEL
end

-- True when the spec is judged with its leveling table right now.
function presets:UsesLevelingTable(id)
    local preset = id and self.bySpec[id]
    return preset ~= nil and preset.levelingTable ~= nil and self:IsLeveling()
end

-- The table that judges gear for this spec right now (switches by itself at level 60).
function presets:Active(id)
    local preset = id and self.bySpec[id]
    if preset and preset.levelingTable and self:IsLeveling() then return preset.levelingTable end
    return preset
end

function presets:BasisText(preset)
    local text = preset and self.basisText[preset.basis] or self.basisText.guide
    if self:IsLeveling() then text = text .. " Level 60 weights are used at every level." end
    return text
end

-- Some servers (seen on Forever 2026-11-21) sometimes report an empty realm name. Then the choice is
-- found by character name alone, but only when exactly one saved character has that name.
local function characterKey(store)
    local name = UnitName("player") or "?"
    local realm = GetRealmName and GetRealmName()
    if realm and realm ~= "" then return name .. "-" .. realm end
    local found
    -- Look in this store, then in the specialization choices (same character keys).
    for _, source in ipairs({ store, "specChoices" }) do
        for key in pairs(GearVerdictDB[source] or {}) do
            if key:sub(1, #name + 1) == name .. "-" and key ~= found then
                if found then return name .. "-?" end
                found = key
            end
        end
    end
    return found or (name .. "-?")
end

function presets:ManualSpecID()
    return GearVerdictDB.specChoices and GearVerdictDB.specChoices[characterKey("specChoices")]
end

function presets:SetManualSpecID(id)
    GearVerdictDB.specChoices = GearVerdictDB.specChoices or {}
    GearVerdictDB.specChoices[characterKey("specChoices")] = id
end

-- A value saved per character in GearVerdictDB[store] (same character keys as the specialization choice).
function presets:CharacterValue(store)
    return GearVerdictDB[store] and GearVerdictDB[store][characterKey(store)]
end

function presets:SetCharacterValue(store, value)
    GearVerdictDB[store] = GearVerdictDB[store] or {}
    GearVerdictDB[store][characterKey(store)] = value
end

-- The talent build the player chose (Engine/Builds.lua), saved per character like the specialization.
function presets:BuildChoice()
    return GearVerdictDB.buildChoices and GearVerdictDB.buildChoices[characterKey("buildChoices")]
end

function presets:SetBuildChoice(id)
    GearVerdictDB.buildChoices = GearVerdictDB.buildChoices or {}
    GearVerdictDB.buildChoices[characterKey("buildChoices")] = id
end

-- Gear is judged with the specialization of the chosen hybrid build (its gearSpec), otherwise with the
-- specialization chosen directly (classic builds set that choice themselves).
function presets:SelectedSpecID()
    local build = addon.Builds and addon.Builds:Chosen()
    if build and not build.classic then return addon.Builds:SpecOf(build) end
    -- Below level 60 a saved variant is followed as its spec's classic build (Builds:Chosen).
    if build and build.spec and self:BuildChoice() ~= build.id then return build.spec end
    return self:ManualSpecID()
end

function presets:IsSupported(id)
    local preset = self.bySpec[id]
    local _, class = UnitClass("player")
    return preset ~= nil and preset.class == class
end

function presets:Get()
    local id = self:SelectedSpecID()
    if not id then return nil, "Choose your specialization in /gv" end
    local preset = self:Active(id)
    if not preset then return nil, "Specialization not supported yet" end
    local _, class = UnitClass("player")
    if preset.class ~= class then return nil, "Choose your specialization in /gv" end
    return preset
end

function presets:Weight(key)
    if not self:Get() then return nil end
    return addon.Weights:Effective(self:SelectedSpecID(), key)
end
