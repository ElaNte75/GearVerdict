local _, addon = ...
local scoring = {}
addon.Scoring = scoring
local ARMOR = "RESISTANCE0_NAME"

-- Armor value (agreed with the user 2026-11-21), from the game's armor formula, not a guess:
--   damage taken from a hit = 1 - armor / (armor + 400 + 85 * level)
-- With that formula, 1 Armor adds as much survival against physical hits as
--   health / (10 * (armor + 400 + 85 * level)) Stamina (1 Stamina = 10 health).
-- So the weight of 1 Armor = the spec's Stamina weight x that ratio, read live from the character.
-- Damage specs get a Stamina weight too (Data/Presets.lua), so Armor counts for every spec.
function scoring:ArmorWeight()
    local stamina = addon.Presets:Weight("ITEM_MOD_STAMINA_SHORT") or 0
    if stamina <= 0 or not UnitHealthMax or not UnitArmor or not UnitLevel then return 0 end
    local health = UnitHealthMax("player")
    local armor = select(2, UnitArmor("player"))
    local level = UnitLevel("player")
    if type(health) ~= "number" or health <= 0 or type(level) ~= "number" or level <= 0 then return 0 end
    if not addon:IsPublic(health) or not addon:IsPublic(armor) then return 0 end
    armor = type(armor) == "number" and math.max(armor, 0) or 0
    return stamina * health / (10 * (armor + 400 + 85 * level))
end

-- Caps at level 60 (Data/Presets.lua caps; agreed with the user 2026-12-08):
--   Hit always: its weight counts until the character's own hit rating reaches the cap, above it the cap's
--   "after" value (0). The hit rating is read live from the character, so gear, enchants and buffs all count.
--   Other caps (Expertise): only with the experimental "/gv caps" switch, from the worn gear as before.
-- The leveling tables have no caps (Data/PresetsLeveling.lua).
local HIT = "ITEM_MOD_HIT_RATING_SHORT"
local DEFENSE = "ITEM_MOD_DEFENSE_SKILL_RATING_SHORT"
local DODGE = "ITEM_MOD_DODGE_RATING_SHORT"

-- Defense cap for tanks (Class Codex / Icy Veins "Defense to 440", 2026-12-09): a level 63 boss cannot crit a
-- tank with 440 Defense. Defense rating counts its full weight until the character's own Defense skill (read live)
-- reaches the cap; above it Defense only adds avoidance, so it counts as much as Dodge (0.1 when the table has no
-- Dodge). Rating per Defense point is read from the character; 1.5 at level 60 when no Defense rating is worn yet.
function scoring:DefenseCap(preset)
    if not preset.defenseCap or preset.leveling or UnitLevel("player") ~= addon.Presets.MAX_LEVEL then return nil end
    if not UnitDefense or not GetCombatRating or not _G.CR_DEFENSE_SKILL then return nil end
    local base, modifier = UnitDefense("player")
    if type(base) ~= "number" or not addon:IsPublic(base) then return nil end
    modifier = (type(modifier) == "number" and addon:IsPublic(modifier)) and modifier or 0
    local rating = GetCombatRating(_G.CR_DEFENSE_SKILL)
    if type(rating) ~= "number" or not addon:IsPublic(rating) then return nil end
    local perPoint = 1.5
    local bonus = GetCombatRatingBonus and GetCombatRatingBonus(_G.CR_DEFENSE_SKILL)
    if type(bonus) == "number" and addon:IsPublic(bonus) and bonus > 0 and rating > 0 then perPoint = rating / bonus end
    local after = addon.Presets:Weight(DODGE) or 0.1
    return { threshold = rating + (preset.defenseCap - (base + modifier)) * perPoint, after = after, live = rating }
end

function scoring:Cap(preset, key)
    if key == DEFENSE then return self:DefenseCap(preset) end
    local cap = preset.caps and preset.caps[key]
    if not cap or preset.leveling or UnitLevel("player") ~= addon.Presets.MAX_LEVEL then return nil end
    if key == HIT or GearVerdictDB.capsEnabled then return cap end
    return nil
end

-- Which hit the cap is measured on: spell hit for casters and hybrids (their cap is the spell cap),
-- ranged hit for hunters, melee hit for everyone else.
function scoring:HitRatingID(preset)
    if preset.caps == addon.Presets.caps.spell or preset.caps == addon.Presets.caps.hybrid then return _G.CR_HIT_SPELL end
    if preset.class == "HUNTER" then return _G.CR_HIT_RANGED end
    return _G.CR_HIT_MELEE
end

-- The character's hit rating now, or nil when the game does not tell.
function scoring:CurrentHit(preset)
    local id = self:HitRatingID(preset)
    if not GetCombatRating or not id then return nil end
    local value = GetCombatRating(id)
    if type(value) ~= "number" or not addon:IsPublic(value) then return nil end
    return value
end

-- How much of a capped stat already counts toward its cap. total = the stats the comparison read from the
-- worn gear (every slot when "/gv caps" is on).
function scoring:CapBase(preset, key, total)
    if key == DEFENSE then
        local cap = self:DefenseCap(preset)
        if cap then return cap.live end
    end
    if key == HIT then
        local live = self:CurrentHit(preset)
        if live then return live end
        if not GearVerdictDB.capsEnabled and addon.Comparison then return addon.Comparison:EquippedAmount(key) end
    end
    return total[key] or 0
end

-- Hit below the cap (decided by the user 2026-12-08): while the character has not reached the hit cap, Hit is worth
-- as much as the spec's best stat, so it comes first but an item with only Hit never beats a really better item.
-- At the cap it counts 0 (the cap's "after"). Damage specs only (their level 60 table is simulated); a Hit value the
-- player set by hand on Custom Weights is kept as it is.
function scoring:HitWeight(preset, weight)
    if not preset.hitUntilCap or addon.Weights:IsCustom(preset.specID, HIT) then return weight end
    local top = 0
    for key in pairs(preset.weights) do
        if key ~= HIT then top = math.max(top, addon.Presets:Weight(key) or 0) end
    end
    return math.max(weight, top)
end

-- Below level 60 (level 60 table at every level, decided 2026-12-09) the hit cap is not checked: a leveling
-- character is below the level 60 cap, so Hit counts as it does below the cap (the spec's best stat).
function scoring:HitWeightBelow60(preset, weight)
    if not addon.Presets:IsLeveling() then return weight end
    return self:HitWeight(preset, weight)
end

-- The "pouch" (agreed with the user 2026-12-08): the spec's level 60 weights, with Hit counted at its share above,
-- make a fixed total. At or above the hit cap (the character's own hit rating, read live) Hit counts 0 and its share
-- is spread over the other stats in proportion to their weights, so the total stays the same:
--   other weights x total / (total - Hit share).
-- Only for damage specs with a hit cap (hitUntilCap), at level 60, and not when the player set Hit by hand.
-- Returns the factor for the other stats (1 = unchanged) and whether the character is at the cap.
function scoring:Pouch(preset)
    if not preset.hitUntilCap or addon.Weights:IsCustom(preset.specID, HIT) then return 1, false end
    local cap = self:Cap(preset, HIT)
    if not cap or self:CapBase(preset, HIT, {}) < cap.threshold then return 1, false end
    local share = self:HitWeight(preset, addon.Presets:Weight(HIT) or 0)
    local rest = 0
    for key in pairs(preset.weights) do
        if key ~= HIT then rest = rest + (addon.Presets:Weight(key) or 0) end
    end
    if rest <= 0 then return 1, true end
    return (rest + share) / rest, true
end

-- A stat's weight as it counts right now (stat bars): the pouch applied; nil when the spec has no such stat weight.
function scoring:WeightNow(preset, key)
    local weight = addon.Presets:Weight(key)
    if weight == nil then return nil end
    if key == HIT then return self:HitWeightNow(preset) or weight end
    if key == DEFENSE then
        local cap = self:DefenseCap(preset)
        if cap and cap.live >= cap.threshold then return cap.after end
        return weight
    end
    return weight * (self:Pouch(preset))
end

-- Hit weight shown now (stat bars): the boosted value below the cap, 0 at the cap; nil when no cap applies.
function scoring:HitWeightNow(preset)
    local cap = self:Cap(preset, HIT)
    if not cap then return nil end
    if self:CapBase(preset, HIT, {}) >= cap.threshold then return cap.after end
    return self:HitWeight(preset, addon.Presets:Weight(HIT) or 0)
end

local function capped(amount, cap, weight)
    return math.min(amount, cap.threshold) * weight + math.max(0, amount - cap.threshold) * cap.after
end

-- What a set of stats is worth on its own (an item's own value, used for the percent and the armor/weapon judges).
-- With the pouch at the hit cap, the item's Hit counts 0 and the other stats count scaled up.
function scoring:Value(stats, preset)
    local score = 0
    local scale, atCap = self:Pouch(preset)
    for key in pairs(preset.weights) do
        local amount = stats[key] or 0
        local weight = addon.Presets:Weight(key) or 0
        if key ~= HIT then weight = weight * scale end
        local cap = self:Cap(preset, key)
        if cap then
            if key == HIT then weight = atCap and cap.after or self:HitWeight(preset, weight) end
            score = score + capped(amount, cap, weight)
        else
            if key == HIT then weight = self:HitWeightBelow60(preset, weight) end
            score = score + amount * weight
        end
    end
    local armor = stats[ARMOR]
    if armor and armor ~= 0 and not preset.weights[ARMOR] then score = score + armor * self:ArmorWeight() end
    return score
end

-- How much the score changes when candidate replaces previous, with total = the worn gear's stats.
-- With the pouch at the hit cap the other stats count scaled up; Hit that would drop below the cap still counts.
function scoring:Delta(total, previous, candidate, preset)
    local score = 0
    local scale = self:Pouch(preset)
    for key in pairs(preset.weights) do
        local old, new = previous.stats[key] or 0, candidate.stats[key] or 0
        local weight = addon.Presets:Weight(key) or 0
        if key ~= HIT then weight = weight * scale end
        local cap = self:Cap(preset, key)
        if cap then
            if key == HIT then weight = self:HitWeight(preset, weight) end
            local base = self:CapBase(preset, key, total)
            score = score + capped(base - old + new, cap, weight) - capped(base, cap, weight)
        else
            if key == HIT then weight = self:HitWeightBelow60(preset, weight) end
            score = score + (new - old) * weight
        end
    end
    local armor = (candidate.stats[ARMOR] or 0) - (previous.stats[ARMOR] or 0)
    if armor ~= 0 and not preset.weights[ARMOR] then score = score + armor * self:ArmorWeight() end
    return score
end
