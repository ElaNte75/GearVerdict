local addon = {}
local where = { MinimapIcon = "UI", Builds = "Engine", FormTracker = "Engine", TalentPlacer = "Engine", TalentBuilds = "Data", WarriorBuilds = "Data/TalentBuilds", PaladinBuilds = "Data/TalentBuilds", HunterBuilds = "Data/TalentBuilds", RogueBuilds = "Data/TalentBuilds", PriestBuilds = "Data/TalentBuilds", ShamanBuilds = "Data/TalentBuilds", MageBuilds = "Data/TalentBuilds", WarlockBuilds = "Data/TalentBuilds", DruidBuilds = "Data/TalentBuilds", BuildPicker = "UI", BagArrows = "Display", BagnonAdapter = "Display", Bootstrap = "Core", Comparison = "Engine", ControlPanel = "UI", Core = "Core", Eligibility = "Engine", ArmorPreference = "Engine", WeaponData = "Engine", WeaponComparison = "Engine", WeaponGuide = "Data", ItemData = "Engine", PanelInterfacePage = "UI", PanelFactsPage = "UI", PanelOptionsPage = "UI", PanelSpecPage = "UI", PanelStatPriority = "UI", PanelWeightsPage = "UI", PanelWidgets = "UI", Presets = "Data", QuestArrows = "Display", QuestSellCoin = "Display", DungeonJournalArrows = "Display", MerchantArrows = "Display", UpgradeToast = "Display", RingPlacement = "Display", Scoring = "Engine", SpecDetection = "Data", StatNormalization = "Engine", Tooltips = "Display", UpgradeIndicators = "Display", WeightString = "Data", WeightTransferDialog = "UI", Weights = "Data", TalentOrders = "Data", TalentOrdersWowhead = "Data", PanelLevelingPage = "UI", TalentAdvisor = "Engine", TalentHint = "Display", Warrior = "Data/Presets", Paladin = "Data/Presets", Hunter = "Data/Presets", Rogue = "Data/Presets", Priest = "Data/Presets", Shaman = "Data/Presets", Mage = "Data/Presets", Warlock = "Data/Presets", Druid = "Data/Presets", PresetsLeveling = "Data" }
local function path(name) return where[name] .. "/" .. name .. ".lua" end
local files = { "Bootstrap", "SpecDetection", "Presets", "Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Shaman", "Mage", "Warlock", "Druid", "PresetsLeveling", "WeaponGuide", "Weights", "WeightString", "TalentOrders", "TalentOrdersWowhead", "TalentBuilds", "WarriorBuilds", "PaladinBuilds", "HunterBuilds", "RogueBuilds", "PriestBuilds", "ShamanBuilds", "MageBuilds", "WarlockBuilds", "DruidBuilds", "Builds", "FormTracker", "TalentAdvisor", "TalentPlacer", "TalentHint", "StatNormalization", "ItemData", "Scoring", "Eligibility", "ArmorPreference", "WeaponData", "Comparison", "WeaponComparison", "RingPlacement", "Tooltips", "UpgradeIndicators", "BagArrows", "BagnonAdapter", "QuestSellCoin", "QuestArrows", "DungeonJournalArrows", "MerchantArrows", "UpgradeToast", "PanelWidgets", "ControlPanel", "PanelStatPriority", "BuildPicker", "PanelSpecPage", "PanelOptionsPage", "PanelLevelingPage", "PanelWeightsPage", "PanelInterfacePage", "PanelFactsPage", "WeightTransferDialog", "MinimapIcon", "Core" }
for _, name in ipairs(files) do assert(loadfile(path(name))) end
for _, name in ipairs({ "Bootstrap", "SpecDetection", "Presets", "Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Shaman", "Mage", "Warlock", "Druid", "PresetsLeveling", "WeaponGuide", "Weights", "WeightString", "TalentOrders", "TalentOrdersWowhead", "TalentBuilds", "WarriorBuilds", "PaladinBuilds", "HunterBuilds", "RogueBuilds", "PriestBuilds", "ShamanBuilds", "MageBuilds", "WarlockBuilds", "DruidBuilds", "Builds", "FormTracker", "TalentAdvisor", "TalentPlacer", "TalentHint", "StatNormalization", "ItemData", "Scoring", "Eligibility", "ArmorPreference", "WeaponData", "Comparison", "WeaponComparison", "RingPlacement", "Tooltips", "UpgradeIndicators", "BagArrows", "BagnonAdapter", "QuestSellCoin", "QuestArrows", "DungeonJournalArrows", "MerchantArrows", "UpgradeToast", "PanelStatPriority" }) do
    assert(loadfile(path(name)))("GearVerdict", addon)
end
local tests = 0
-- Older checks below were written against the first Enhancement prototype numbers; keep them on a fixed
-- test copy so later data changes do not break engine tests. The real preset is checked at the end.
local realEnhancement = addon.Presets.bySpec[263]
addon.Presets.bySpec[263] = {
    specID = 263, class = "SHAMAN", label = "Enhancement Shaman", basis = "guide",
    weights = {
        ITEM_MOD_HIT_RATING_SHORT = 2, ITEM_MOD_EXPERTISE_RATING_SHORT = 1.8, ITEM_MOD_INTELLECT_SHORT = 1,
        ITEM_MOD_SPELL_POWER_SHORT = 0.85, ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_SPELL_PENETRATION_SHORT = 0.5,
        ITEM_MOD_HASTE_RATING_SHORT = 0.4, ITEM_MOD_CRIT_RATING_SHORT = 0.35, ITEM_MOD_AGILITY_SHORT = 0.3,
        ITEM_MOD_SPIRIT_SHORT = 0.1, ITEM_MOD_STAMINA_SHORT = 0.05, ITEM_MOD_ATTACK_POWER_SHORT = 0.3,
    },
    caps = {
        ITEM_MOD_HIT_RATING_SHORT = { threshold = 80, after = 0.5 },
        ITEM_MOD_EXPERTISE_RATING_SHORT = { threshold = 65, after = 0 },
    },
}
local function check(value, message)
    assert(value, message)
    tests = tests + 1
end
function UnitClass() return "Shaman", "SHAMAN" end
function UnitLevel() return 60 end
function UnitName() return "Tester" end
function GetRealmName() return "Realm" end
function time() return 100 end
local clock = 0
function GetTime() return clock end
function GetBuildInfo() return "1.60.1", "70938", "", 16001 end
function strsplit(separator, value)
    local result = {}
    for field in (value .. separator):gmatch("(.-)" .. separator) do result[#result + 1] = field end
    return table.unpack(result)
end
GearVerdictDB = { weights = { ITEM_MOD_STRENGTH_SHORT = 0.9 }, cache = {}, capsEnabled = false }
addon.Weights:Migrate()
check(GearVerdictDB.weights == nil and addon.Weights:Custom(263, "ITEM_MOD_STRENGTH_SHORT") == 0.9,
    "Old single weight set moves to Enhancement")
addon.Weights:ResetAll(263)
addon.Presets:SetManualSpecID(263)
check(addon.Diagnostics.Log and addon.Perf.Note and addon.DebugCommand == nil,
    "Without the separate test tools the addon runs with silent placeholders")
local base = addon.ItemData:BaseLink("|Hitem:123:99:1:2:3:4:-7:0:60:0:0:0:1:456|h[Test]|h")
check(base == "item:123:0:0:0:0:0:-7:0:60:0:0:0:1:456", "Strip only enchant and gems; retain variant")
local preset = addon.Presets:Get()
local hit = "ITEM_MOD_HIT_RATING_SHORT"
local intellect = "ITEM_MOD_INTELLECT_SHORT"
check(addon.Scoring:Value({ [intellect] = 10 }, preset) == 10, "Intellect score")
GearVerdictDB.capsEnabled = true
check(addon.Scoring:Value({ [hit] = 90 }, preset) == 165, "Hit above cap keeps reduced value")
local delta = addon.Scoring:Delta({ [hit] = 75, [intellect] = 20 },
    { stats = { [intellect] = 10 } }, { stats = { [hit] = 15 } }, preset)
check(math.abs(delta - 5) < 0.0001, "Cap crossing and lost intellect must both count")
addon.Weights:Set(263, intellect, 0)
check(addon.Scoring:Value({ [intellect] = 10 }, preset) == 0, "Zero custom weight")
addon.Weights:ResetAll(263)
local requested = 0
C_Item = {
    GetItemInfo = function() return nil end,
    RequestLoadItemDataByID = function() requested = requested + 1 end,
}
check(addon.ItemData:Get("item:777") == nil, "Unknown item has no score")
addon.ItemData:Get("item:777")
check(requested == 1, "Pending load deduplicated")
C_Item.GetItemInfo = function() return "Test", "item:123", 2, 10, 1, "Armor", "Cloth", 1, "INVTYPE_HEAD", 0, 0, 4, 1 end
C_Item.IsEquippableItem = function() return true end
C_Item.GetItemUniquenessByID = function() return false end
C_TooltipInfo = { GetHyperlink = function()
    return { lines = { { leftText = "Test", leftColor = { r = 1, g = 1, b = 1 } } } }
end }
C_Item.GetItemStats = function() return { [intellect] = 5 } end
local item = addon.ItemData:Get("item:123:99:1:2:3:4")
check(item and item.quality == 2, "Item data keeps the item quality")
check(item.stats[intellect] == 5, "Base stats read")
check(GearVerdictDB.cache[item.key].stats[intellect] == 5, "Base stats cached")
function GetInventoryItemLink(_, slot) if slot == 1 then return "item:123" end end
local equipped = addon.ItemData:Get("item:123")
local originalGet = addon.ItemData.Get
addon.ItemData.Get = function(_, link)
    if link == "item:123" then return equipped end
    return { key = link, stats = { [intellect] = 10 }, equipLoc = "INVTYPE_HEAD", classID = 4, subclassID = 1, required = 1 }
end
local result = addon.Comparison:Evaluate("item:456")
check(result and result.delta == 5, "Compare against equipped item")
check(addon.Comparison:Evaluate("item:123") == nil, "Equipped item is not an upgrade")
local normalClass = UnitClass
function UnitClass() return "Mage", "MAGE" end
check(addon.Presets:Get() == nil, "Another class never uses the Shaman spec choice")
UnitClass = normalClass
GearVerdictDB.capsEnabled = false
function GetInventoryItemLink(_, slot)
    if slot == 11 then return "ring-strong" end
    if slot == 12 then return "ring-weak" end
end
addon.ItemData.Get = function(_, link)
    local values = { ["ring-strong"] = 20, ["ring-weak"] = 5, ["ring-new"] = 10 }
    return { key = link, stats = { [intellect] = values[link] }, equipLoc = "INVTYPE_FINGER", classID = 4, subclassID = 0, required = 1 }
end
local ring = addon.Comparison:Evaluate("ring-new")
check(ring and ring.slot == 12 and ring.delta == 5, "Ring compares both slots and chooses weaker replacement")
check(#ring.comparisons == 2 and ring.comparisons[1].delta == -10 and ring.comparisons[2].delta == 5,
    "Both ring replacement results are retained, including non-upgrade")
check(ring.comparisons[2].percent == 100 and ring.comparisons[1].percent == -50,
    "Percentages use each replaced ring score, not character score")
check(addon.Comparison:Evaluate("ring-strong") == nil, "Equipped ring does not recommend itself")
local ringGet = addon.ItemData.Get
addon.ItemData.Get = function(self, link)
    local value = ringGet(self, link)
    if link == "ring-new" then value.stats[intellect] = 40 end
    return value
end
local bothRings = addon.Comparison:Evaluate("ring-new")
check(bothRings.comparisons[1].upgrade and bothRings.comparisons[2].upgrade,
    "Upgrade over both rings retains two independent upgrade lines")
GearVerdictDB.capsEnabled = true
local cappedRing = addon.Comparison:Evaluate("ring-new")
check(cappedRing.comparisons[1].percent == nil and cappedRing.comparisons[2].percent == nil,
    "Cap-aware comparisons do not show misleading per-item score percentages")
GearVerdictDB.capsEnabled = false
addon.ItemData.Get = originalGet
addon.ItemData:Loaded(777, false)
C_Item.GetItemInfo = function() return nil end
addon.ItemData:Get("item:777")
check(requested == 1, "Failed loads retain retry cooldown")
addon.Presets:SetManualSpecID(71)
check(addon.Presets:Get() == nil, "A spec of another class is rejected")
local originalEvaluate = addon.Comparison.Evaluate
local evaluations, lines = 0, {}
addon.Comparison.Evaluate = function()
    evaluations = evaluations + 1
    return nil, "Confirm Enhancement in /gv settings"
end
local tooltip = {
    GetItem = function() return "Test", "item:999" end,
    AddLine = function(_, text) lines[#lines + 1] = text end,
    AddDoubleLine = function(_, left, right) lines[#lines + 1] = left .. " | " .. right end,
}
local function hover(classID, equipLoc)
    addon.Tooltips.seen[tooltip] = nil
    C_Item.GetItemInfo = function()
        return "Test", "item:999", 1, 1, 1, "", "", 1, equipLoc, 0, 0, classID, 0
    end
    addon.Tooltips:Process(tooltip)
end
hover(0, "")
check(#lines == 0 and evaluations == 0, "Consumables must not show annotations or evaluate")
hover(12, "")
check(#lines == 0 and evaluations == 0, "Quest items must not show annotations or evaluate")
hover(4, "")
check(#lines == 0 and evaluations == 0, "Non-equippable armor-class items must stay hidden")
C_Item.GetItemInfo = function() return nil end
addon.Tooltips:Process(tooltip)
check(#lines == 0 and evaluations == 0, "Unknown equipment type must stay hidden")
hover(4, "INVTYPE_HEAD")
check(#lines == 0 and evaluations == 1, "Unavailable specialization stays silent")
addon.Tooltips:Process(tooltip)
check(#lines == 0 and evaluations == 1, "Repeated tooltip callbacks do not duplicate evaluation")
hover(2, "INVTYPE_2HWEAPON")
check(evaluations == 2, "Weapons retain unsupported-item guidance")
addon.Comparison.Evaluate = function()
    return { delta = 0, slot = 1, candidate = { stats = { RESISTANCE0_NAME = 33 } } }
end
addon.Tooltips.seen[tooltip] = nil
addon.Tooltips:Process(tooltip)
addon.Comparison.Evaluate = originalEvaluate
check(#lines == 0, "Zero-score equipment stays silent")
addon.Presets:SetManualSpecID(263)
local power, damage = "ITEM_MOD_SPELL_POWER_SHORT", "ITEM_MOD_SPELL_DAMAGE_DONE_SHORT"
local normalized = addon.StatNormalization:Apply({ [damage] = 6, ITEM_MOD_SPELL_HEALING_DONE_SHORT = 18 })
check(normalized[power] == 6 and normalized[damage] == nil, "Legacy spell damage maps to spell power")
check(normalized.ITEM_MOD_SPELL_HEALING_DONE_SHORT == 18, "Healing stays separate")
check(addon.StatNormalization:Apply({ [damage] = 6, [power] = 6 })[power] == 6, "Equivalent aliases do not double count")
check(addon.StatNormalization:Apply({ [damage] = 6, [power] = 8 }) == nil, "Ambiguous spell stats receive no recommendation")
check(addon.Scoring:Value(normalized, preset) == 6 * 0.85, "Mapped spell damage uses existing weight only")
local skullScore = addon.Scoring:Value({ [intellect] = 3, ITEM_MOD_STAMINA_SHORT = 3 }, preset)
local sealScore = addon.Scoring:Value({ ITEM_MOD_STAMINA_SHORT = 8, ITEM_MOD_ATTACK_POWER_SHORT = 6 }, preset)
local fistScore = addon.Scoring:Value({ ITEM_MOD_STRENGTH_SHORT = 4, ITEM_MOD_AGILITY_SHORT = 4 }, preset)
check(math.abs(skullScore - sealScore - 0.95) < 0.0001, "Screenshot Skull Ring is +0.95 over Seal of Sylvanas")
check(math.abs(skullScore - fistScore + 0.85) < 0.0001, "Screenshot Skull Ring is -0.85 versus Band of the Fist")
C_Item.GetItemStats = function() return { [damage] = 6 } end
check(addon.ItemData:Get("item:901").stats[power] == 6, "Item reads apply normalization")
local eligible = { classID = 4, subclassID = 1, equipLoc = "INVTYPE_HEAD", required = 1 }
check(addon.Eligibility:Check("item:901", eligible), "Usable armor passes requirements")
eligible.required = 61
check(not addon.Eligibility:Check("item:901", eligible), "Higher level rejected")
eligible.required = 1
eligible.subclassID = 4
check(not addon.Eligibility:Check("item:901", eligible), "Plate rejected for Shaman")
eligible.subclassID = 3
local normalLevel = UnitLevel
function UnitLevel() return 25 end
check(not addon.Eligibility:Check("item:901", eligible), "Mail rejected below 40")
UnitLevel = normalLevel
eligible.subclassID = 1
C_Item.IsEquippableItem = function() return false end
check(not addon.Eligibility:Check("item:901", eligible), "Client equipping restrictions respected")
C_Item.IsEquippableItem = function() return true end
local normalTooltip = C_TooltipInfo.GetHyperlink
C_TooltipInfo.GetHyperlink = function()
    return { lines = { { rightText = "Requires another class", rightColor = { r = 1, g = 0.1, b = 0.1 } } } }
end
check(not addon.Eligibility:Check("item:901", eligible), "Red class/race/skill requirements rejected")
C_TooltipInfo.GetHyperlink = function() return nil end
check(not addon.Eligibility:Check("item:901", eligible), "Unloaded requirement data rejected")
C_TooltipInfo.GetHyperlink = normalTooltip
-- Dungeon Journal goals: items a few levels above the player.
function UnitLevel() return 25 end
eligible.required = 28
check(not addon.Eligibility:Check("item:901", eligible), "Goals are off unless levelsAhead is given")
local goalOk, goalLevel = addon.Eligibility:Check("item:901", eligible, 5)
check(goalOk and goalLevel == 28, "Item 3 levels above is a goal within 5 levels ahead")
check(not addon.Eligibility:Check("item:901", eligible, 2), "Item beyond levelsAhead is rejected")
check(not addon.Eligibility:Check("item:901", eligible, 0), "levelsAhead 0 keeps only wearable items")
eligible.required = 20
local nowOk, nowGoal = addon.Eligibility:Check("item:901", eligible, 5)
check(nowOk and nowGoal == nil, "Wearable item is no goal")
function UnitLevel() return 37 end
eligible.required, eligible.subclassID = 40, 3
check(addon.Eligibility:Check("item:901", eligible, 5), "Mail goal at 40 is judged with the armor of level 40")
check(not addon.Eligibility:Check("item:901", eligible), "Same mail item is not shown without goals")
C_TooltipInfo.GetHyperlink = function()
    return { lines = { { leftText = "Requires Level 40", leftColor = { r = 1, g = 0.1, b = 0.1 } } } }
end
check(addon.Eligibility:Check("item:901", eligible, 5), "Red level line does not block a goal")
eligible.required = 37
check(not addon.Eligibility:Check("item:901", eligible, 5), "Red level line still blocks a wearable-now check")
eligible.required = 40
C_TooltipInfo.GetHyperlink = function()
    return { lines = { { rightText = "Requires another class", rightColor = { r = 1, g = 0.1, b = 0.1 } } } }
end
check(not addon.Eligibility:Check("item:901", eligible, 5), "Other red requirements still block a goal")
C_TooltipInfo.GetHyperlink = normalTooltip
UnitLevel = normalLevel
eligible.required, eligible.subclassID = 1, 1
C_Item.GetItemUniquenessByID = function(link)
    if link == "ring-new" or link == "ring-strong" then return true, "Test category", 1, 77 end
    return false
end
check(not addon.Eligibility:CanReplace("ring-new", 12), "Cannot keep another item in same unique-equipped category")
check(addon.Eligibility:CanReplace("ring-new", 11), "May replace existing unique-equipped category")
C_Item.GetItemUniquenessByID = function() return nil end
check(not addon.Eligibility:CanReplace("ring-new", 11), "Unknown uniqueness rejected")
C_Item.GetItemUniquenessByID = function() return true end
local inventoryForUnique = GetInventoryItemLink
function GetInventoryItemLink(_, slot) if slot == 11 then return "item:901" end end
check(not addon.Eligibility:CanReplace("item:901", 12), "Uncategorized unique item cannot be duplicated")
check(addon.Eligibility:CanReplace("item:901", 11), "Uncategorized unique item can replace itself")
check(addon.Eligibility:CanReplace("item:902", 12), "Different uncategorized unique items do not conflict")
GetInventoryItemLink = inventoryForUnique
C_Item.GetItemUniquenessByID = nil
check(not addon.Eligibility:CanReplace("item:901", 11), "Missing uniqueness API fails safely")
C_Item.GetItemUniquenessByID = function() return false end
addon.Presets:SetManualSpecID(263)
local currentLink = "item:901"
C_Item.GetItemInfo = function(link)
    return "Test", link, 2, 10, 1, "Armor", "Cloth", 1, "INVTYPE_HEAD", 0, 0, 4, 1
end
C_Item.GetItemStats = function(link)
    return { [intellect] = link:match("902") and 5 or 10 }
end
function GetInventoryItemLink(_, slot) if slot == 1 then return "item:902" end end
C_Container = { GetContainerItemLink = function() return currentLink end }
local texture = {
    SetSize = function() end, ClearAllPoints = function() end,
    SetPoint = function(self, point, _, _, x, y) self.point, self.x, self.y = point, x, y end,
    SetFrameLevel = function() end, EnableMouse = function() end,
    Show = function(self) self.visible = true end, Hide = function(self) self.visible = false end,
    IsShown = function(self) return self.visible end,
    CreateTexture = function() return {
        SetColorTexture = function() end, SetSize = function() end,
        SetPoint = function() end, SetRotation = function() end,
    } end,
}
function CreateFrame() return texture end
local button = {
    IsShown = function() return true end, GetBagID = function() return 0 end,
    GetID = function() return 1 end, GetFrameLevel = function() return 1 end,
}
tooltip.GetItem = function() return "Test", currentLink end
local function compareDisplays(expected, message)
    lines = {}
    addon.Tooltips.seen[tooltip] = nil
    addon.Tooltips:Process(tooltip)
    addon.BagArrows:UpdateButton(button, {})
    check((#lines > 0) == expected and (texture.visible == true) == expected, message)
end
compareDisplays(true, "Tooltip and bag both mark positive usable upgrade")
check(#lines == 4 and lines[2] == "GearVerdict" and lines[3] == "Enhancement Shaman", "Tooltip separates addon title and spec from item text")
check(lines[4]:find("^|cffffd100vs|r Test | %+") and lines[4]:find(" pts$"), "Tooltip row shows versus replaced item and points only")
C_Item.IsEquippableItem = function() return false end
compareDisplays(false, "Both hide unusable item and clear old arrow")
C_Item.IsEquippableItem = function() return true end
currentLink = "item:902"
compareDisplays(false, "Both hide equipped item")
currentLink = "item:903"
C_Item.GetItemStats = function() return { [intellect] = 5 } end
compareDisplays(false, "Both hide equal-score item")
C_Item.GetItemStats = function(link) return { [intellect] = link:match("902") and 5 or 2 } end
compareDisplays(false, "Both hide lower-score item")
C_Item.GetItemStats = function() return { [intellect] = 10 } end
C_TooltipInfo.GetHyperlink = function()
    return { lines = { { leftText = "Requires reputation", leftColor = { r = 1, g = 0, b = 0 } } } }
end
compareDisplays(false, "Both hide unmet requirements")
C_TooltipInfo.GetHyperlink = normalTooltip
C_Item.GetItemStats = function(link) return { [damage] = link:match("902") and 3 or 6 } end
compareDisplays(true, "Both compare legacy spell damage for candidate and equipped item")
C_Item.GetItemStats = function(link)
    if link:match("902") then return { [power] = 3 } end
    return { [damage] = 6, [power] = 8 }
end
compareDisplays(false, "Both reject ambiguous spell damage rather than guessing")
C_Item.GetItemStats = function() return { [intellect] = 10 } end
addon.Presets:SetManualSpecID(71)
compareDisplays(false, "Both hide wrong specialization")
addon.Presets:SetManualSpecID(263)
C_Item.GetItemInfo = function(link)
    return "Weapon", link, 2, 10, 1, "Weapon", "Staff", 1, "INVTYPE_2HWEAPON", 0, 0, 2, 10
end
compareDisplays(true, "Both show a usable staff for an empty weapon hand")
C_Item.GetItemInfo = function(link)
    return "Trinket", link, 2, 10, 1, "Armor", "Misc", 1, "INVTYPE_TRINKET", 0, 0, 4, 0
end
compareDisplays(false, "Both hide unsupported trinket")
C_Item.GetItemInfo = function(link)
    return "Hooded Cowl", link, 2, 10, 1, "Armor", "Cloth", 1, "INVTYPE_HEAD", 0, 0, 4, 1
end
C_Item.GetItemStats = function() return { RESISTANCE0_NAME = 33 } end
function GetInventoryItemLink() return nil end
compareDisplays(true, "Armor-only hood upgrades empty head slot in tooltip and bag")
check(lines[4] == "Upgrade", "Empty slot shows only Upgrade, not zero points or invented percent")
local empty = addon.Comparison:Evaluate(currentLink)
check(empty.empty and empty.delta == 0 and empty.comparisons[1].percent == nil, "Empty-slot upgrade does not invent a score")
C_Item.IsEquippableItem = function() return false end
compareDisplays(false, "Empty slot never bypasses usability checks")
C_Item.IsEquippableItem = function() return true end
addon.Comparison.Evaluate = function() return ring end
lines = {}
addon.Tooltips.seen[tooltip] = nil
addon.Tooltips:Process(tooltip)
check(#lines == 4 and lines[4]:find("vs|r ", 1, true) and lines[4]:find("+5.00 pts", 1, true),
    "Only the improved ring is listed; the stronger ring is omitted")
addon.Comparison.Evaluate = function() return bothRings end
lines = {}
addon.Tooltips.seen[tooltip] = nil
addon.Tooltips:Process(tooltip)
check(#lines == 5 and lines[4]:find("vs|r ", 1, true) and lines[5]:find("vs|r ", 1, true), "Upgrade over both rings shows two versus rows")
local addLine, specColor = tooltip.AddLine, nil
RAID_CLASS_COLORS = { SHAMAN = { r = 0, g = 0.44, b = 0.87 } }
tooltip.AddLine = function(self, text, r, g, b)
    if text == "Enhancement Shaman" then specColor = { r, g, b } end
    addLine(self, text)
end
lines = {}
addon.Tooltips.seen[tooltip] = nil
addon.Tooltips:Process(tooltip)
check(specColor and specColor[1] == 0 and specColor[2] == 0.44 and specColor[3] == 0.87, "Spec line uses class color")
tooltip.AddLine, RAID_CLASS_COLORS = addLine, nil
addon.Comparison.Evaluate = originalEvaluate
local timers, shows, callback, hooks = 0, 0, nil, {}
C_Timer = { After = function() timers = timers + 1 end }
tooltip.Show = function() shows = shows + 1 end
tooltip.HookScript = function(_, name, handler) hooks[name] = handler end
tooltip.NumLines = function() return #lines end
TooltipDataProcessor = { AddTooltipPostCall = function(_, handler) callback = handler end }
Enum = { TooltipDataType = { Item = 0 } }
addon.Tooltips:Initialize()
lines = { "Item", "Other addon" }
addon.Tooltips.seen[tooltip] = nil
callback(tooltip)
check(#lines == 6 and lines[4] == "GearVerdict", "Shared item-tooltip hook appends our section during native layout")
callback(tooltip)
check(#lines == 6 and timers == 0 and shows == 0, "Tooltip never schedules delayed writes, forces Show or duplicates rows")
hooks.OnTooltipCleared(tooltip)
lines = { "Quest reward" }
callback(tooltip)
check(#lines == 5, "Same item is annotated again after tooltip is cleared")
local customHooks = {}
local customTooltip = {
    GetItem = tooltip.GetItem, AddLine = tooltip.AddLine, AddDoubleLine = tooltip.AddDoubleLine,
    HookScript = function(_, name, handler) customHooks[name] = handler end,
}
lines = { "Custom shop or chat tooltip" }
callback(customTooltip)
check(#lines == 5 and customHooks.OnTooltipCleared and customHooks.OnHide,
    "Previously unknown tooltip frames receive source-independent annotation and lifecycle hooks")
customHooks.OnHide(customTooltip)
check(addon.Tooltips.seen[customTooltip] == nil, "Hidden custom tooltip cannot retain stale item state")
currentLink = "item:904"
ContainerFrameCombinedBags = {
    IsShown = function() return true end,
    EnumerateValidItems = function() return ipairs({ button }) end,
}
addon.BagArrows:Refresh()
check(addon.BagArrows.lastButtonCount == 1 and texture.visible, "Modern bag enumeration attaches independent indicator")
ContainerFrameCombinedBags = nil
local legacyButton = {
    IsShown = button.IsShown, GetFrameLevel = button.GetFrameLevel,
    GetID = button.GetID, GetName = function() return "ContainerFrame1Item1" end,
}
ContainerFrame1 = {
    IsShown = function() return true end, GetID = function() return 0 end,
    GetChildren = function() return legacyButton end,
}
addon.BagArrows:Refresh()
check(addon.BagArrows.lastButtonCount == 1 and addon.UpgradeIndicators.frames[legacyButton],
    "Legacy bag buttons without GetBagID are discovered")
ContainerFrame1 = nil
button.type = "reward"
QuestInfoFrame = { questLog = false, rewardsFrame = { RewardButtons = { button } } }
function GetQuestItemLink(kind, index) if kind == "reward" and index == 1 then return currentLink end end
addon.QuestArrows:Refresh()
check(texture.visible, "Quest rewards receive our independent arrow")
C_Item.IsEquippableItem = function() return false end
addon.QuestArrows:Refresh()
check(not texture.visible, "Quest reward arrow clears when unusable")
C_Item.IsEquippableItem = function() return true end
QuestInfoFrame = nil

-- Quest reward choice: nothing is an upgrade -> the most expensive reward gets a coin (Display/QuestSellCoin.lua)
do
    local SC = addon.QuestSellCoin
    local a, b, c = {}, {}, {}
    local best, winners = SC:Pick({ { button = a, price = 150 }, { button = b, price = 90 }, { button = c, price = 150 } })
    check(best == 150 and winners[a] and winners[c] and not winners[b], "Highest vendor price wins; equal prices both win")
    best, winners = SC:Pick({ { button = a, price = 150, upgrade = true }, { button = b, price = 90 } })
    check(best == nil and not winners[a] and not winners[b], "Any upgrade among the choices: no coin")
    best = SC:Pick({ { button = a, price = 150 } })
    check(best == nil, "A single choice gets no coin")
    best = SC:Pick({ { button = a, price = 150 }, { button = b, price = nil } })
    check(best == nil, "Missing price data (still loading): no coin yet")
    best = SC:Pick({ { button = a, price = 150, loading = true }, { button = b, price = 90 } })
    check(best == nil, "Item data still loading: no coin yet")
    best = SC:Pick({ { button = a, price = 0 }, { button = b, price = 0 } })
    check(best == nil, "Nothing sells: no coin")
    check(SC:Format(151) ~= nil, "Price text")
end

-- Whole quest panel: three unusable choices -> coin only on the most expensive one, tooltip line says so.
do
    local savedCreate, savedInfo, savedGetItem = CreateFrame, C_Item.GetItemInfo, GetQuestItemLink
    local function newFrame()
        local f = { visible = false }
        for key, value in pairs(texture) do f[key] = value end
        f.CreateTexture = function()
            return { SetAllPoints = function() end, SetTexture = function() end, SetColorTexture = function() end,
                SetSize = function() end, SetPoint = function() end }
        end
        return f
    end
    CreateFrame = newFrame
    local prices = { ["item:1001"] = 40, ["item:1002"] = 250, ["item:1003"] = 90 }
    C_Item.GetItemInfo = function(link)
        return "Junk", link, 1, 1, 1, "Miscellaneous", "Junk", 1, "", 0, prices[link], 15, 0
    end
    local function choice(index)
        local b = newFrame()
        b.type, b.Icon = "choice", {}
        b.IsShown = function() return true end
        b.GetID = function() return index end
        b.GetFrameLevel = function() return 1 end
        return b
    end
    local one, two, three = choice(1), choice(2), choice(3)
    QuestInfoFrame = { questLog = false, rewardsFrame = { RewardButtons = { one, two, three } } }
    function GetQuestItemLink(_, index) return "item:" .. (1000 + index) end
    GetQuestItemInfo = nil
    addon.QuestArrows:Refresh()
    local coin = addon.QuestSellCoin.frames
    check(not (coin[one] and coin[one].visible) and coin[two].visible and not (coin[three] and coin[three].visible),
        "Quest panel: coin only on the most expensive unusable choice")
    check(two.gearVerdictSell == 250 and one.gearVerdictSell == nil, "Winner remembers its price for the tooltip")
    local lines2 = {}
    local tip = { GetItem = function() return "Junk", "item:1002" end, GetOwner = function() return two end,
        AddLine = function(_, text) lines2[#lines2 + 1] = text end, HookScript = function() end }
    addon.Tooltips:Process(tip)
    check(lines2[2] and lines2[2]:find("best to sell"), "Tooltip of the winner says best to sell")
    prices["item:1001"] = nil
    addon.QuestArrows:Refresh()
    check(not coin[two].visible, "A choice with unknown price: no coin yet")
    QuestInfoFrame, GetQuestItemInfo = nil, nil
    CreateFrame, C_Item.GetItemInfo, GetQuestItemLink = savedCreate, savedInfo, savedGetItem
end
local bagnonButton = {
    IsShown = button.IsShown, GetFrameLevel = button.GetFrameLevel, GetID = button.GetID,
    GetBag = function() return 0 end, IsCached = function() return false end,
}
local bagnonFrame = {
    IsShown = function() return true end, IsCached = function() return false end,
    ItemGroup = { buttons = { bagnonButton } },
}
Bagnon = { Frames = { Get = function(_, id) if id == "inventory" then return bagnonFrame end end } }
addon:Refresh()
check(addon.BagnonAdapter.lastButtonCount == 1 and texture.visible,
    "Full refresh updates Bagnon GetBag buttons without any mouse-over")
bagnonFrame.IsCached = function() return true end
addon:Refresh()
check(addon.BagnonAdapter.lastButtonCount == 0 and not texture.visible,
    "Cached Bagnon characters never receive current-player arrows")
bagnonFrame.IsCached = function() return false end
bagnonFrame.ItemGroup.Layout = function() end
Bagnon.Frames.Show = function() end
function hooksecurefunc(object, method, handler)
    local original = object[method]
    object[method] = function(...)
        original(...)
        handler(...)
    end
end
addon:Refresh()
C_Item.IsEquippableItem = function() return false end
bagnonFrame.ItemGroup:Layout()
check(not texture.visible, "Bagnon layout/filter changes automatically clear obsolete arrows")
C_Item.IsEquippableItem = function() return true end
Bagnon.Frames:Show()
check(texture.visible, "Opening Bagnon automatically updates arrows before any tooltip")
bagnonButton.IsCached = function() return true end
addon:Refresh()
check(not texture.visible, "Cached Bagnon button is excluded even inside a live frame")
Bagnon = nil
addon:Refresh()
check(addon.BagnonAdapter.lastButtonCount == 0, "Addon works normally when Bagnon is absent")
local journalRow = { item = { 904 }, icon = {}, IsVisible = function() return true end,
    GetFrameLevel = function() return 1 end }
ForeverDungeonJournal_NS = { UpdateFavouriteIndicator = function() end }
addon:Refresh()
ForeverDungeonJournal_NS.UpdateFavouriteIndicator(journalRow, 904)
check(texture.visible and journalRow.gearVerdictAnchor == journalRow.icon,
    "Dungeon Journal loot row gets the upgrade arrow on its icon")
GearVerdictDB.options = GearVerdictDB.options or {}
GearVerdictDB.options.dungeonJournalArrows = false
addon:Refresh()
check(not texture.visible, "Dungeon Journal arrows can be turned off")
GearVerdictDB.options.dungeonJournalArrows = nil
C_Item.IsEquippableItem = function() return false end
addon:Refresh()
check(not texture.visible, "Dungeon Journal row of an unusable item shows no arrow")
C_Item.IsEquippableItem = function() return true end
journalRow.item = { "recipe" }
addon:Refresh()
check(not texture.visible, "Dungeon Journal row without an item ID shows no arrow")
local normalItemInfo = C_Item.GetItemInfo
C_Item.GetItemInfo = function(link)
    return "Test", link, 2, 10, 64, "Armor", "Cloth", 1, "INVTYPE_HEAD", 0, 0, 4, 1
end
journalRow.item = { 904 }
GearVerdictDB.options.dungeonJournalLevelsAhead = 5
addon:Refresh()
check(texture.visible and addon.UpgradeIndicators.frames[journalRow].appliedKey:find("^TOPRIGHT1"),
    "Goal item in the journal gets the gold arrow")
GearVerdictDB.options.dungeonJournalLevelsAhead = 0
addon:Refresh()
check(not texture.visible, "Goals slider at 0 shows only wearable items")
GearVerdictDB.options.dungeonJournalLevelsAhead = nil
C_Item.GetItemInfo = normalItemInfo
journalRow.item = { 904 }
journalRow.IsVisible = function() return false end
addon:Refresh()
check(not texture.visible, "Hidden Dungeon Journal rows show no arrow")
ForeverDungeonJournal_NS = nil
addon:Refresh()
check(true, "Addon works normally when the Dungeon Journal is absent")
addon.Presets:SetManualSpecID(999)
local _, unsupported = addon.Presets:Get()
check(unsupported == "Specialization not supported yet", "Unsupported spec gives no recommendations")
addon.Presets:SetManualSpecID(nil)
local _, unchosen = addon.Presets:Get()
check(unchosen == "Choose your specialization in /gv", "No chosen spec asks for a choice")
addon.Presets:SetManualSpecID(263)
check(addon.Presets:Get() == addon.Presets.bySpec[263], "Chosen Enhancement gives recommendations")
GearVerdictDB.specChoices["Other-Realm"] = 262
check(addon.Presets:ManualSpecID() == 263, "Spec choice is stored per character")
-- Empty realm name from the server: found by character name when only one saved character matches.
GetRealmName = function() return "" end
check(addon.Presets:ManualSpecID() == 263, "Empty realm: choice found by character name")
GearVerdictDB.specChoices["Tester-Second Realm"] = 264
check(addon.Presets:ManualSpecID() == nil, "Empty realm: two saved characters with this name -> no guess")
GearVerdictDB.specChoices["Tester-Second Realm"] = nil
addon.Presets:SetManualSpecID(262)
check(GearVerdictDB.specChoices["Tester-Realm"] == 262, "Empty realm: a new choice updates the saved character")
addon.Presets:SetManualSpecID(263)
GetRealmName = function() return "Realm" end
check(addon.Presets:ManualSpecID() == 263, "Realm back: same saved choice")
check(#addon.SpecDetection:ClassSpecs() == 3 and addon.SpecDetection:SpecName(264) == "Restoration",
    "Shaman offers its three talent trees")
local arrow = addon.UpgradeIndicators.frames[button]
arrow.fills[1].SetColorTexture = function(self, r, g, b) self.color = { r, g, b } end
GearVerdictDB.options = { arrowPosition = "TOPLEFT", arrowColor = { r = 1, g = 0.8, b = 0 } }
addon.UpgradeIndicators:Set(button, true)
check(arrow.point == "TOPLEFT" and arrow.x == -3 and arrow.y == 3, "Arrow moves to chosen top-left corner")
check(arrow.fills[1].color[1] == 1 and arrow.fills[1].color[2] == 0.8, "Arrow uses chosen color")
GearVerdictDB.options = {}
addon.UpgradeIndicators:Set(button, true)
check(arrow.point == "TOPRIGHT" and arrow.x == 3 and arrow.fills[1].color[2] == 0.72, "Defaults restore top-right dark green arrow")
addon.Comparison.Evaluate = function() return ring end
GearVerdictDB.options.valueMode = "percent"
lines = {}
addon.Tooltips.seen[tooltip] = nil
addon.Tooltips:Process(tooltip)
check(lines[4] and lines[4]:find("+100.0%", 1, true), "Percent option shows percent in tooltip")
GearVerdictDB.options = {}
-- Item quality option: below the setting = no recommendation, gray note in the tooltip; default = all items.
local cmp = addon.Comparison
local function graded(quality) return { delta = 1, slot = 9, upgrade = true, candidate = { quality = quality, stats = {} } } end
check(cmp:MinQuality() == 0 and not cmp:MarkQuality(graded(0)).belowQuality, "Quality default: gray items still judged")
GearVerdictDB.options = { minQuality = 1 }
local grayResult = cmp:MarkQuality(graded(0))
check(grayResult.belowQuality and not cmp:IsUpgrade(grayResult) and cmp:BeatsEquipped(grayResult),
    "White and better: gray item is better but not recommended")
check(not cmp:MarkQuality(graded(1)).belowQuality and cmp:IsUpgrade(graded(1)), "White and better: white item recommended")
GearVerdictDB.options = { minQuality = 2 }
check(cmp:MarkQuality(graded(1)).belowQuality and not cmp:MarkQuality(graded(2)).belowQuality,
    "Green and better: white ignored, green judged")
addon.Comparison.Evaluate = function() return cmp:MarkQuality(graded(0)) end
lines = {}
addon.Tooltips.seen[tooltip] = nil
addon.Tooltips:Process(tooltip)
local noted = false
for _, text in pairs(lines) do if tostring(text):find("ignored, item quality", 1, true) then noted = true end end
check(noted and #lines <= 4, "Ignored item tooltip shows only the gray quality note")
GearVerdictDB.options = {}
addon.Comparison.Evaluate = originalEvaluate
local equipped, equips, delayed = { [11] = "item:501", [12] = "item:502" }, {}, {}
GetInventoryItemLink = function(_, slot) return equipped[slot] end
C_Timer = { After = function(_, callback) delayed[#delayed + 1] = callback end }
function InCombatLockdown() return false end
function EquipItemByName(link, slot) equips[#equips + 1] = link .. ">" .. slot end
local function runDelayed()
    while #delayed > 0 do table.remove(delayed, 1)() end
end
local rings = addon.RingPlacement
rings:Remember("item:777", 12)
equipped[11] = "item:777"
rings:EquipmentChanged(11)
runDelayed()
check(equips[1] == "item:501>11" and equips[2] == "item:777>12",
    "Ring equipped into wrong slot is moved to the compared slot, keeping the better ring")
equips = {}
rings:Remember("item:777", 11)
rings:EquipmentChanged(11)
runDelayed()
check(#equips == 0 and rings.pending == nil, "Ring already in compared slot is left alone")
equipped[11] = "item:501"
rings:Remember("item:777", 12)
clock = 100
equipped[11] = "item:777"
rings:EquipmentChanged(11)
check(#delayed == 0, "Old hover does not move rings")
clock = 0
rings:Remember("item:777", 12)
function InCombatLockdown() return true end
rings:EquipmentChanged(11)
check(#delayed == 0, "No ring moves during combat")
function InCombatLockdown() return false end
equipped[12] = nil
rings:Remember("item:777", 11)
check(rings.pending == nil, "Empty other ring slot needs no correction")

-- Per-spec weights
local W = addon.Weights
local realElemental = addon.Presets.bySpec[262]
addon.Presets.bySpec[262] = { weights = { [intellect] = 2 }, label = "Elemental Test" }
check(W:Set(263, intellect, 1.5) and W:Effective(263, intellect) == 1.5, "Custom weight stored for Enhancement")
check(W:Effective(262, intellect) == 2, "Other specialization keeps its own weights")
check(W:Set(263, intellect, 1) and not W:IsCustom(263, intellect) and not W:HasCustom(263), "Value equal to default is not stored")
check(not W:Set(263, intellect, -1) and not W:Set(263, intellect, 2000) and not W:Set(263, intellect, nil), "Invalid values rejected")
check(not W:Set(263, "ITEM_MOD_UNKNOWN", 1), "Stats outside the preset rejected")
W:Set(263, intellect, 1.23456)
check(W:Custom(263, intellect) == 1.235 and W:Format(1.235) == "1.235" and W:Format(2) == "2.00", "Rounding and display")
W:Reset(263, intellect)
check(not W:HasCustom(263), "Single reset removes the custom value")
local keys = W:Keys(263)
check(keys[1] == hit and keys[#keys] == "ITEM_MOD_STAMINA_SHORT", "Stats listed most important first")
addon.Presets.bySpec[262] = realElemental
-- Pawn strings
local WS = addon.WeightString
local parsed = WS:Parse('( Pawn: v1: "Test Enh": Class=Shaman, Spec=Enhancement, Intellect=1.2, HitRating=2.5, SpellDamage=0.7, SpellPower=0.9, Dps=3.1, Agility=abc )', 263)
check(parsed and parsed.count == 3 and parsed.values[intellect] == 1.2 and parsed.values[hit] == 2.5, "Pawn string read")
check(parsed.values.ITEM_MOD_SPELL_POWER_SHORT == 0.9, "SpellPower preferred over SpellDamage")
check(#parsed.ignored == 1 and parsed.ignored[1] == "Dps" and #parsed.invalid == 1, "Unused and unreadable stats reported")
check(not parsed.classMismatch, "Same class gives no warning")
local alias = WS:Parse('( Pawn: v1: "A": SpellDamage=0.7 )', 263)
check(alias.values.ITEM_MOD_SPELL_POWER_SHORT == 0.7, "SpellDamage alone counts as spell power")
check(WS:Parse('( Pawn: v1: "W": Class=Warrior, Strength=1 )', 263).classMismatch, "Other class warned")
local none, why = WS:Parse("hello", 263)
check(none == nil and why:find("not a Pawn"), "Non-Pawn text refused")
check(WS:Parse('( Pawn: v2: "X": Strength=1 )', 263) == nil, "Unknown version refused")
check(WS:Parse('( Pawn: v1: "X": Dps=1 )', 263) == nil, "String without usable stats refused")
check(WS:Parse('( Pawn: v1: "X": Strength=1 )', 999) == nil, "Unsupported spec gets nothing")
WS:Apply(263, parsed)
check(W:Effective(263, intellect) == 1.2 and W:Effective(263, "ITEM_MOD_STAMINA_SHORT") == 0, "Apply sets values; missing stats become 0")
local exported = WS:Export(263)
check(exported:find('^%( Pawn: v1: "GearVerdict Enhancement": Class=Shaman, Spec=Enhancement,') and exported:find("Intellect=1.2")
    and not exported:find("Stamina="), "Export writes Pawn string without zero stats")
local again = WS:Parse(exported, 263)
local same = true
for _, key in ipairs(W:Keys(263)) do
    if math.abs((again.values[key] or 0) - W:Effective(263, key)) > 0.0005 then same = false end
end
check(same, "Exported string imports back to the same weights")
W:ResetAll(263)
check(not W:HasCustom(263) and W:Effective(263, intellect) == 1, "Reset all restores defaults")

-- Real presets for every class
addon.Presets.bySpec[263] = realEnhancement
local P, D, E = addon.Presets, addon.SpecDetection, addon.Eligibility
local specCount, allValid = 0, true
for class, specs in pairs(D.classSpecs) do
    for _, spec in ipairs(specs) do
        specCount = specCount + 1
        local preset = P.bySpec[spec.id]
        local ok = preset and preset.class == class and preset.specID == spec.id and P.basisText[preset.basis]
            and type(preset.source) == "string" and preset.source ~= "" and type(preset.label) == "string"
            and type(preset.caps) == "table" and next(preset.weights) ~= nil
        if ok then
            for key, value in pairs(preset.weights) do
                if not W.names[key] or not WS.exportNames[key] or type(value) ~= "number" or value < 0 then ok = false end
            end
        end
        if not ok then allValid = false; print("Bad preset: " .. class .. " " .. spec.name) end
    end
end
check(specCount == 28 and allValid, "All 28 specs of the nine classes have a complete, labeled preset")
check(P.bySpec[103].label == "Feral Cat Druid" and P.bySpec[253].label == "Beast Mastery Hunter"
    and D:SpecName(104, "DRUID") == "Feral Bear", "Preset labels use spec and class names")
check(P.bySpec[263].basis == "simulated" and P.bySpec[263].weights.ITEM_MOD_EXPERTISE_RATING_SHORT == 4.31
    and W:Keys(263)[1] == "ITEM_MOD_EXPERTISE_RATING_SHORT", "Enhancement uses the MythicSim numbers")
check(P.bySpec[257].basis == "guide" and P:BasisText(P.bySpec[257]) ~= P:BasisText(P.bySpec[263]),
    "Guide-only presets are labeled differently from simulated ones")
check(P.bySpec[64].caps.ITEM_MOD_HIT_RATING_SHORT.threshold == 170 and P.bySpec[71].caps.ITEM_MOD_HIT_RATING_SHORT.threshold == 80,
    "Spell hit cap 170 for casters, melee hit cap 80 for melee")
function UnitClass() return "Priest", "PRIEST" end
check(not P:IsSupported(263) and P:IsSupported(257) and #D:ClassSpecs() == 3, "Spec list and support follow the player class")
P:SetManualSpecID(257)
check(P:Get() == P.bySpec[257], "Holy Priest gets its own preset")
check(addon.Scoring:Value({ ITEM_MOD_SPELL_HEALING_DONE_SHORT = 18, [power] = 6 }, P:Get()) == 21,
    "Healing items score healing plus half weight spell power")
local heal = WS:Parse('( Pawn: v1: "H": Class=Priest, Healing=1.1, Mp5=0.4, Ap=0.3 )', 257)
check(heal and heal.values.ITEM_MOD_SPELL_HEALING_DONE_SHORT == 1.1 and heal.values.ITEM_MOD_MANA_REGENERATION_SHORT == 0.4
    and heal.ignored[1] == "Ap", "Pawn strings read Healing and Mp5; stats unused by the spec are ignored")
check(WS:Export(257):find("Healing=1", 1, true) and WS:Export(257):find("Mp5=0.5", 1, true), "Export writes new stat names")
local armor = { classID = 4, subclassID = 2, equipLoc = "INVTYPE_CHEST", required = 1 }
check(not E:Check("item:901", armor), "Leather rejected for a cloth class")
armor.subclassID = 1
check(E:Check("item:901", armor), "Cloth accepted for a cloth class")
function UnitClass() return "Warrior", "WARRIOR" end
function UnitLevel() return 39 end
armor.subclassID = 3
check(E:Check("item:901", armor), "Warrior wears mail before 40")
armor.subclassID = 4
check(not E:Check("item:901", armor), "Warrior plate waits for level 40")
function UnitLevel() return 40 end
check(E:Check("item:901", armor), "Warrior plate from level 40")
function UnitClass() return "Druid", "DRUID" end
armor.subclassID = 3
check(not E:Check("item:901", armor), "Druid never wears mail")
function UnitClass() return "Hunter", "HUNTER" end
check(E:Check("item:901", armor), "Hunter mail from level 40")
armor.subclassID = 6
check(not E:Check("item:901", armor), "Shields stay unsupported")
-- Stat priority bars on the Specialization page
function UnitClass() return "Shaman", "SHAMAN" end
P:SetManualSpecID(263)
local SP = addon.PanelStatPriority
local bars = SP:Entries(263)
check(#bars == 11 and bars[1].name == "Expertise" and bars[1].share == 1 and bars[#bars].name == "Armor Pen."
    and math.abs(bars[2].share - 2.2 / 4.31) < 0.0001, "Priority bars: strongest first, length relative to the first")
W:Set(263, "ITEM_MOD_AGILITY_SHORT", 5)
W:Set(263, "ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT", 0)
bars = SP:Entries(263)
check(bars[1].name == "Agility" and bars[1].custom and #bars == 10, "Priority bars follow custom weights and hide zero stats")
W:ResetAll(263)
check(SP:CapsText(P.bySpec[263]):find("17%% %(170 rating, the spell cap") and SP:CapsText(P.bySpec[71]) == "At level 60: Hit counts until 8% (80 rating) and is worth as much as your best stat until then; at the cap it counts 0 and its share goes to your other stats; Expertise cap 6.5% (65 rating) only with caps turned on."
    and SP:CapsText(P.bySpec[257]) == nil and SP:CapsText(P.bySpec[71].levelingTable) == nil, "Caps line fits the spec")
-- Two tables: leveling guide order below 60, level 60 table at 60 (agreed 2026-12-08)
do
    local savedLevel, savedClass, savedRating = UnitLevel, UnitClass, GetCombatRating
    local levelingCount = 0
    for _, preset in pairs(P.bySpec) do
        local leveling = preset.levelingTable
        if leveling then
            levelingCount = levelingCount + 1
            local ok = leveling.leveling and leveling.basis == "leveling" and P.basisText.leveling
                and leveling.caps == P.caps.none and leveling.class == preset.class and leveling.label == preset.label
                and type(leveling.source) == "string" and type(leveling.order) == "string"
                and rawget(leveling, "weights") ~= preset.weights
            local top = 0
            for key, value in pairs(leveling.weights) do
                if not W.names[key] or not WS.exportNames[key] or type(value) ~= "number" or value < 0.1 or value > 1 then ok = false end
                top = math.max(top, value)
            end
            if not ok or top ~= 1 or not leveling.weights.ITEM_MOD_STAMINA_SHORT then
                print("Bad leveling table: " .. preset.label); levelingCount = -100
            end
        end
    end
    check(levelingCount == 26 and P.bySpec[263].levelingTable == nil and P.bySpec[264].levelingTable == nil,
        "26 specs have a leveling table; Enhancement and Restoration Shaman keep their level 60 table")
    check(P.bySpec[103].levelingTable.order == P.bySpec[104].levelingTable.order, "Feral Cat and Bear share the Feral leveling guide")
    local fury = P.bySpec[72].levelingTable.weights
    check(fury.ITEM_MOD_HIT_RATING_SHORT == 1 and fury.ITEM_MOD_EXPERTISE_RATING_SHORT == 1 and fury.ITEM_MOD_STRENGTH_SHORT == 0.9
        and fury.ITEM_MOD_CRIT_RATING_SHORT == 0.8 and fury.ITEM_MOD_STAMINA_SHORT == 0.27 and fury.ITEM_MOD_HASTE_RATING_SHORT == nil,
        "Fury leveling: guide order made into numbers, equal stats share, Stamina from the main stat")
    UnitClass = function() return "Warrior", "WARRIOR" end
    P:SetManualSpecID(72)
    UnitLevel = function() return 59 end
    check(P:IsLeveling() and P:Get() == P.bySpec[72].levelingTable and W:Effective(72, "ITEM_MOD_HIT_RATING_SHORT") == 1
        and W:Keys(72)[1] == "ITEM_MOD_EXPERTISE_RATING_SHORT" and #W:Keys(72) == 7, "Below 60 the leveling table judges gear")
    check(P:BasisText(P:Get()) == P.basisText.leveling and SP:Entries(72)[1].name == "Expertise",
        "Leveling table is labeled and shown on the Specialization page")
    UnitLevel = function() return 60 end
    check(not P:IsLeveling() and P:Get() == P.bySpec[72] and W:Effective(72, "ITEM_MOD_HIT_RATING_SHORT") == 0.76,
        "At 60 the level 60 table takes over by itself")
    -- Custom weights belong to the table that is active when they are set
    W:Set(72, "ITEM_MOD_AGILITY_SHORT", 2)
    UnitLevel = function() return 30 end
    check(W:Effective(72, "ITEM_MOD_AGILITY_SHORT") == 0.8 and not W:HasCustom(72), "A level 60 custom weight does not change the leveling table")
    W:Set(72, "ITEM_MOD_CRIT_RATING_SHORT", 3)
    check(W:Effective(72, "ITEM_MOD_CRIT_RATING_SHORT") == 3 and GearVerdictDB.levelingWeightsBySpec[72].ITEM_MOD_CRIT_RATING_SHORT == 3,
        "Leveling custom weights are kept apart")
    W:ResetAll(72)
    check(not W:HasCustom(72), "Reset all clears only the leveling table")
    UnitLevel = function() return 60 end
    check(W:Effective(72, "ITEM_MOD_AGILITY_SHORT") == 2 and W:Effective(72, "ITEM_MOD_CRIT_RATING_SHORT") == 1.05,
        "The level 60 custom weight is still there at 60")
    W:ResetAll(72)
    -- Old custom weights (set before the leveling tables) are copied once so they keep working while leveling
    local savedStore, savedLevelingStore, savedFlag = GearVerdictDB.weightsBySpec, GearVerdictDB.levelingWeightsBySpec, GearVerdictDB.levelingWeightsCopied
    GearVerdictDB.weightsBySpec = { [72] = { ITEM_MOD_STRENGTH_SHORT = 1.5, ITEM_MOD_HASTE_RATING_SHORT = 2 } }
    GearVerdictDB.levelingWeightsBySpec, GearVerdictDB.levelingWeightsCopied = nil, nil
    W:CopyToLeveling()
    UnitLevel = function() return 20 end
    check(W:Effective(72, "ITEM_MOD_STRENGTH_SHORT") == 1.5 and W:Custom(72, "ITEM_MOD_HASTE_RATING_SHORT") == nil,
        "Old custom weights copy to the leveling table (only stats it uses)")
    GearVerdictDB.levelingWeightsBySpec[72] = nil
    W:CopyToLeveling()
    check(W:Custom(72, "ITEM_MOD_STRENGTH_SHORT") == nil, "The copy happens only once")
    GearVerdictDB.weightsBySpec, GearVerdictDB.levelingWeightsBySpec, GearVerdictDB.levelingWeightsCopied = savedStore, savedLevelingStore, savedFlag
    -- Enhancement keeps its level 60 table while leveling, and says so
    UnitClass = function() return "Shaman", "SHAMAN" end
    P:SetManualSpecID(263)
    check(P:Get() == P.bySpec[263] and P:BasisText(P:Get()):find("No leveling guide lists stats"),
        "Enhancement uses its level 60 table while leveling")
    -- Live Hit at 60: counts until the character's hit rating reaches the cap, then 0
    UnitClass = function() return "Warrior", "WARRIOR" end
    P:SetManualSpecID(72)
    local S, fury60, ring = addon.Scoring, P.bySpec[72], { stats = { ITEM_MOD_HIT_RATING_SHORT = 10 } }
    local empty = { stats = {} }
    UnitLevel = function() return 60 end
    local asked
    GetCombatRating = function(id) asked = id; return 50 end
    CR_HIT_MELEE, CR_HIT_RANGED, CR_HIT_SPELL = 6, 7, 8
    check(math.abs(S:Delta({}, empty, ring, fury60) - 12.1) < 0.0001 and asked == 6, "Below the cap Hit is worth as much as the best stat (Expertise 1.21; melee hit rating read)")
    GetCombatRating = function() return 75 end
    check(math.abs(S:Delta({}, empty, ring, fury60) - 6.05) < 0.0001, "Hit counts only up to the cap")
    GetCombatRating = function() return 80 end
    check(S:Delta({}, empty, ring, fury60) == 0, "At the cap more Hit counts 0")
    GetCombatRating = function() return 85 end
    check(math.abs(S:Delta({}, ring, empty, fury60) + 6.05) < 0.0001, "Taking Hit off near the cap loses only what drops below it")
    check(SP:Entries(72)[1].name ~= "Hit" and not (function() for _, e in ipairs(SP:Entries(72)) do if e.name == "Hit" then return true end end end)(),
        "At the cap Hit leaves the stat bars")
    GetCombatRating = function() return 40 end
    local hitBar
    for _, e in ipairs(SP:Entries(72)) do if e.name == "Hit" then hitBar = e end end
    check(hitBar and hitBar.share == 1, "Below the cap Hit shows as strong as the best stat")
    P:SetManualSpecID(71)
    check(math.abs(S:Delta({}, empty, ring, P.bySpec[71]) - 11.5) < 0.0001,
        "Every damage spec: Arms Hit (simulated 0) is worth its best stat (Crit 1.15) below the cap")
    P:SetManualSpecID(72)
    -- The pouch (agreed 2026-12-08): a fixed total; at the hit cap Hit's share goes to the other stats
    local STR, EXP = "ITEM_MOD_STRENGTH_SHORT", "ITEM_MOD_EXPERTISE_RATING_SHORT"
    local function pouchTotal(preset)
        local sum = 0
        for key in pairs(preset.weights) do sum = sum + S:WeightNow(preset, key) end
        return sum
    end
    local below = pouchTotal(fury60)
    check(math.abs(S:WeightNow(fury60, hit) - 1.21) < 0.0001 and S:WeightNow(fury60, STR) == P:Weight(STR)
        and select(1, S:Pouch(fury60)) == 1, "Pouch below the cap: Hit = best stat, the others unchanged")
    local strong = { stats = { [STR] = 10, [EXP] = 5 } }
    local strongBelow = S:Delta({}, empty, strong, fury60)
    GetCombatRating = function() return 85 end
    local scale, atCap = S:Pouch(fury60)
    check(atCap and scale > 1 and S:WeightNow(fury60, hit) == 0
        and math.abs(S:WeightNow(fury60, STR) - P:Weight(STR) * scale) < 0.0001, "Pouch at the cap: Hit 0, the others scaled up")
    check(math.abs(pouchTotal(fury60) - below) < 0.0001, "The pouch total stays the same below and at the cap")
    check(math.abs(scale - below / (below - 1.21)) < 0.0001, "Hit's share is spread in proportion to the other weights")
    check(math.abs(S:Delta({}, empty, strong, fury60) - strongBelow * scale) < 0.0001
        and math.abs(S:Value(strong.stats, fury60) - strongBelow * scale) < 0.0001, "At the cap items count the scaled weights")
    check(S:Value({ [hit] = 10 }, fury60) == 0, "At the cap an item's own Hit counts 0")
    local barsAtCap = SP:Entries(72)
    check(barsAtCap[1].value > P:Weight(barsAtCap[1].key) and math.abs(barsAtCap[1].value - P:Weight(barsAtCap[1].key) * scale) < 0.0001,
        "Stat bars at the cap show the scaled-up weights")
    W:Set(72, hit, 0.5)
    check(S:Pouch(fury60) == 1 and S:WeightNow(fury60, STR) == P:Weight(STR), "A Hit weight set by hand: no pouch")
    W:ResetAll(72)
    UnitClass = function() return "Warrior", "WARRIOR" end
    P:SetManualSpecID(73)
    check(S:Pouch(P.bySpec[73]) == 1 and S:WeightNow(P.bySpec[73], "ITEM_MOD_STAMINA_SHORT") == P:Weight("ITEM_MOD_STAMINA_SHORT"),
        "Tanks keep their weights at the cap")
    P:SetManualSpecID(72)
    check(S:Pouch(P.bySpec[257]) == 1 and S:Pouch(P.bySpec[65]) == 1, "Healers have no pouch")
    UnitLevel = function() return 59 end
    check(S:Pouch(P:Get()) == 1 and S:WeightNow(P:Get(), STR) == W:Effective(72, STR), "Leveling tables have no pouch")
    UnitLevel = function() return 60 end
    GetCombatRating = function() return 40 end
    local junk, good = { stats = { ITEM_MOD_HIT_RATING_SHORT = 10 } }, { stats = { ITEM_MOD_EXPERTISE_RATING_SHORT = 8, ITEM_MOD_STRENGTH_SHORT = 8 } }
    check(S:Delta({}, empty, good, fury60) > S:Delta({}, empty, junk, fury60), "An item with only Hit does not beat a clearly better item")
    W:Set(72, "ITEM_MOD_HIT_RATING_SHORT", 0.5)
    check(math.abs(S:Delta({}, empty, ring, fury60) - 5) < 0.0001, "A Hit weight set by hand is kept")
    W:ResetAll(72)
    check(not P.bySpec[73].hitUntilCap and not P.bySpec[257].hitUntilCap and P.bySpec[64].hitUntilCap,
        "Tanks and healers keep their own Hit; damage specs get Hit until the cap")
    GetCombatRating = function() return 85 end
    check(SP:CapsText(fury60):find("you have 85", 1, true), "Caps line shows the character's hit rating")
    GetCombatRating = function() return 40 end
    UnitLevel = function() return 59 end
    check(math.abs(S:Delta({}, empty, ring, P:Get()) - 10) < 0.0001, "No cap while leveling: the leveling table counts every point")
    UnitLevel = function() return 60 end
    GetCombatRating = function(id) asked = id; return 0 end
    S:Delta({}, empty, ring, P.bySpec[64])
    check(asked == 8, "Casters are measured on spell hit")
    S:Delta({}, empty, ring, P.bySpec[254])
    check(asked == 7, "Hunters are measured on ranged hit")
    GetCombatRating = nil
    UnitLevel, UnitClass, GetCombatRating = savedLevel, savedClass, savedRating
    CR_HIT_MELEE, CR_HIT_RANGED, CR_HIT_SPELL = nil, nil, nil
    UnitClass = function() return "Shaman", "SHAMAN" end
    P:SetManualSpecID(263)
    UnitClass = savedClass
end
-- Talent hint on level-up (data, steering, display)
local TA, TH = addon.TalentAdvisor, addon.TalentHint
local guides = addon.TalentGuides
for _, guide in ipairs({ "wowhead", "icyveins" }) do
    local specCount = 0
    for _, list in pairs(addon.SpecDetection.classSpecs) do
        for _, spec in ipairs(list) do
            specCount = specCount + 1
            local steps = TA:Steps(spec.id, guide)
            check(steps and #steps == 51, guide .. " guide has 51 points for spec " .. spec.id)
            local ranks, lastLevel, ids = {}, 9, {}
            for _, step in ipairs(steps) do
                check(step.level == lastLevel + 1, "Guide levels continuous for spec " .. spec.id)
                lastLevel = step.level
                check(step.rank == (ranks[step.talent] or 0) + 1 and step.rank <= step.max,
                    "Guide ranks go up by one and never exceed the maximum: " .. guide .. " " .. spec.id .. " " .. step.talent)
                check(type(step.spellID) == "number" and step.spellID > 0 and (ids[step.talent] == nil or ids[step.talent] == step.spellID),
                    "Every guide talent has one spell id: " .. guide .. " " .. spec.id .. " " .. step.talent)
                ranks[step.talent], ids[step.talent] = step.rank, step.spellID
            end
            check(lastLevel == 60, "Guide ends at level 60 for spec " .. spec.id)
        end
    end
    check(specCount == 28, "All 28 specs have a " .. guide .. " guide")
end
check(guides.icyveins[103] == guides.icyveins[104] and guides.wowhead[103] ~= guides.wowhead[104],
    "Icy Veins: Feral Cat and Bear share one guide; Wowhead has one each")
local fury = TA:Steps(72, "icyveins")
check(fury[19].talent == "Dual Wield Specialization" and fury[19].level == 28 and fury[19].rank == 4 and fury[19].spellID == 23584
    and fury[19].max == 5 and TA:TreeName("beast-mastery") == "Beast Mastery", "Fury level 28 step transcribed correctly")
local enh = TA:Steps(263, "wowhead")
check(enh[20].talent == "Flurry" and enh[20].level == 29 and enh[20].rank == 5 and enh[20].spellID == 16256,
    "Wowhead Enhancement: level 29 = Flurry 5/5")

-- Settings: default guide, master switch, migration of the old Options checkbox
GearVerdictDB.options = GearVerdictDB.options or {}
check(TA:GuideKey() == "icyveins" and TA:GuideName() == "Icy Veins", "Default guide is Icy Veins")
GearVerdictDB.options.levelingGuide = "nonsense"
check(TA:GuideKey() == "icyveins", "Unknown guide falls back to Icy Veins")
GearVerdictDB.options.talentHint = true
TA:Migrate()
check(GearVerdictDB.options.levelingEnabled == true and GearVerdictDB.options.talentHint == nil, "Old talent option moves to the master switch")
GearVerdictDB.options.talentHint, GearVerdictDB.options.levelingEnabled = false, nil
TA:Migrate()
check(GearVerdictDB.options.levelingEnabled == nil and GearVerdictDB.options.talentHint == nil, "Old option off: master switch stays off")

-- Mock of Forever's modern talent tree (C_ClassTalents / C_Traits). mockTree rows: { spell, name, rank }.
local mockTree, mockUnspent, spellNames = nil, nil, {}
C_ClassTalents = {
    GetActiveConfigID = function() return mockTree and 4355200 or nil end,
    HasUnspentTalentPoints = function() return (mockUnspent or 0) > 0 end,
}
C_Traits = {
    GetConfigInfo = function() return { treeIDs = { 1082 } } end,
    GetTreeNodes = function() local nodes = {} for index = 1, #mockTree do nodes[index] = index end return nodes end,
    GetNodeInfo = function(_, node)
        local row = mockTree[node]
        return { currentRank = row[3], maxRanks = 5, activeEntry = row.noActive and nil or { entryID = node * 10 },
            entryIDs = { node * 10 } }
    end,
    GetEntryInfo = function(_, entryID) return { definitionID = entryID + 1 } end,
    GetDefinitionInfo = function(definitionID) return { spellID = mockTree[(definitionID - 1) / 10][1] } end,
    GetTreeCurrencyInfo = function()
        if mockUnspent == nil then return {} end
        return { { quantity = mockUnspent, spent = 0, maxQuantity = 0 } }
    end,
}
C_Spell = { GetSpellName = function(spellID) return spellNames[spellID] end }
local furySpells = {}
for _, step in ipairs(fury) do furySpells[step.talent] = step.spellID end
local function talents(ranks, skip)
    local tree = {}
    local all = { "Cruelty", "Unbridled Wrath", "Furious Precision", "Enrage", "Dual Wield Specialization", "Death Wish",
        "Flurry", "Deflection" }
    for _, name in ipairs(all) do
        if name ~= skip then
            tree[#tree + 1] = { furySpells[name] or 12000 + #tree, name, ranks[name] or 0 }
            spellNames[tree[#tree][1]] = name
        end
    end
    tree[#tree + 1] = { 999001, "Unrelated Talent", ranks.Unrelated or 0 }
    spellNames[999001] = "Unrelated Talent"
    return tree
end
local function levelAs(level) UnitLevel = function() return level end end
function UnitClass() return "Warrior", "WARRIOR" end
P:SetManualSpecID(72)
GearVerdictDB.options.levelingEnabled = true
GearVerdictDB.options.levelingGuide = "icyveins"

-- On the guide path: levels 10-27 done (18 points), level 28 point unspent
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, ["Furious Precision"] = 3, Enrage = 2, ["Dual Wield Specialization"] = 3 })
mockUnspent = 1
local read = TA:Read()
check(read and read.talents == 9 and read.spent == 18 and read.unspent == 1 and read.bySpell[23584] == 3
    and read.ranks["dual wield specialization"] == 3, "Talent tree is read through C_Traits")
local r = TA:Suggest(28)
check(r.status == "ok" and r.mode == "talents" and r.step.talent == "Dual Wield Specialization" and r.step.rank == 4
    and not r.off and r.text == "Level 28: Dual Wield Specialization (4/5)", "On the path: next guide step")
-- Missed points: the player skipped Furious Precision; guide steps are filled first
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, Enrage = 2, ["Dual Wield Specialization"] = 5 })
r = TA:Suggest(28)
check(r.step.talent == "Furious Precision" and r.step.rank == 1 and r.step.level == 20, "Missed guide points are filled first")
-- A guide talent that is not in the tree is skipped
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, Enrage = 2, ["Dual Wield Specialization"] = 3 }, "Furious Precision")
r = TA:Suggest(28)
check(r.status == "ok" and r.step.talent == "Dual Wield Specialization" and r.step.rank == 4, "Guide talents missing from the tree are skipped")
-- Name as backup when the spell id differs
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, ["Furious Precision"] = 3, Enrage = 2, ["Dual Wield Specialization"] = 3 })
mockTree[5][1] = 777777
spellNames[777777] = "Dual Wield Specialization"
r = TA:Suggest(28)
check(r.mode == "talents" and r.step.talent == "Dual Wield Specialization" and r.step.rank == 4 and not r.off,
    "A talent with another spell id is still found by name")
-- activeEntry missing: the first entry is used
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, ["Furious Precision"] = 3, Enrage = 2, ["Dual Wield Specialization"] = 3 })
mockTree[1].noActive = true
check(TA:Read().bySpell[furySpells.Cruelty] == 5, "A node without an active entry is read from its first entry")
-- Off-path point (Unrelated Talent) is reported, hint keeps following the guide
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, ["Furious Precision"] = 3, Enrage = 2, Unrelated = 1, ["Dual Wield Specialization"] = 2 })
r = TA:Suggest(28)
check(r.off and r.step.talent == "Dual Wield Specialization" and r.step.rank == 3, "Off-path talents noticed, guide still followed")
check(TH:PreviewText(r) == r.text, "Preview shows the suggestion")
-- No unspent points: silent at level-up, preview still works and says so
mockUnspent = 0
r = TA:Suggest(28)
check(r.status == "nopoints" and r.text == nil, "No unspent points: no hint")
r = TA:Suggest(28, { preview = true })
check(r.status == "ok" and r.read.unspent == 0, "Preview works without points")
-- Unspent points from HasUnspentTalentPoints when the currency gives nothing
mockUnspent = nil
check(TA:Read().unspent == 0, "No currency info and no unspent points: 0")
-- Fallback: no talent config -> by level
mockUnspent = 1
mockTree = nil
r = TA:Suggest(28)
check(r.mode == "level" and r.step.talent == "Dual Wield Specialization" and r.step.level == 28, "Unreadable tree falls back to the level")
check(TH:PreviewText(r) == "Level 28: Dual Wield Specialization (4/5)", "Fallback text has the same form")
-- Fallback: API missing completely
local savedTraits = C_Traits
C_Traits = nil
mockTree = talents({})
r = TA:Suggest(30)
check(r.mode == "level" and r.step.talent == "Death Wish", "Missing talent functions fall back to the level")
C_Traits = savedTraits
-- Fallback: nothing in the tree matches the guide
mockTree = { { 999001, "Unrelated Talent", 1 }, { 999002, "Other", 0 } }
spellNames[999002] = "Other"
r = TA:Suggest(28)
check(r.mode == "level" and r.status == "ok", "A tree without any guide talent falls back to the level")
-- Limits and switches
mockTree = talents({})
check(TA:Suggest(61).status == "range" and TA:Suggest(9).status == "range", "Nothing above 60 or below 10")
check(TA:Suggest(60).status == "ok" and TA:Suggest(60).mode == "talents", "Level 60 is covered")
P:SetManualSpecID(nil)
check(TA:Suggest(28).status == "nospec", "No chosen spec: no hint")
P:SetManualSpecID(72)
GearVerdictDB.options.levelingEnabled = nil
check(TA:Suggest(28).status == "off" and TA:Suggest(28, { preview = true }).status == "ok", "Helper off: silent, preview still works")
GearVerdictDB.options.levelingEnabled = true
function UnitClass() return "Mage", "MAGE" end
check(TA:Suggest(28).status == "nospec", "A spec of another class gives no hint")
-- Wowhead guide: the user's Enhancement case (19 points like Wowhead's first 19, level 29 -> Flurry 5/5)
function UnitClass() return "Shaman", "SHAMAN" end
P:SetManualSpecID(263)
GearVerdictDB.options.levelingGuide = "wowhead"
mockTree = {}
local enhRanks = { ["Thundering Strikes"] = 5, ["Mental Dexterity"] = 3, ["Ancestral Knowledge"] = 3, ["Shamanistic Focus"] = 1,
    ["Elemental Weapons"] = 3, Flurry = 4 }
local seenEnh = {}
for _, step in ipairs(enh) do
    if not seenEnh[step.talent] then
        seenEnh[step.talent] = true
        mockTree[#mockTree + 1] = { step.spellID, step.talent, enhRanks[step.talent] or 0 }
        spellNames[step.spellID] = step.talent
    end
end
r = TA:Suggest(29)
check(r.status == "ok" and r.mode == "talents" and r.text == "Level 29: Flurry (5/5)" and not r.off,
    "Wowhead Enhancement: 19 points read, next is Flurry 5/5")
check(TA:Suggest(28).status == "done", "Level 28 with everything taken: no level-up hint")
r = TA:Suggest(28, { preview = true })
check(r.status == "ok" and r.ahead and TH:PreviewText(r) == "Level 29: Flurry (5/5)",
    "Preview at 28 with everything taken shows the next point (level 29)")
GearVerdictDB.options.levelingGuide = "icyveins"
function UnitClass() return "Warrior", "WARRIOR" end
P:SetManualSpecID(72)

-- Level-up flow: point arrives late
local shown, printed, delayedCalls, titles = {}, {}, {}, {}
TH.ShowBanner = function(_, text, title) shown[#shown + 1] = text; titles[#shown] = title or TH.TITLE end
addon.Print = function(_, text) printed[#printed + 1] = text end
C_Timer = { After = function(_, callback) delayedCalls[#delayedCalls + 1] = callback end }
mockTree = talents({ Cruelty = 5, ["Unbridled Wrath"] = 5, ["Furious Precision"] = 3, Enrage = 2, ["Dual Wield Specialization"] = 3 })
mockUnspent = 0
clock = 100
TH:OnLevelUp(28)
delayedCalls[1]()
check(#shown == 0 and TH.pending, "Level-up without the point yet: waits")
mockUnspent = 1
clock = 102
TH.frame = nil
TH:TryPending()
check(#shown == 1 and shown[1]:find("Dual Wield Specialization") and #printed == 0 and not TH.pending,
    "Point arrives late: one banner, nothing in chat")
check(titles[1] == "GearVerdict", "Level-up banner title is GearVerdict")
check(TH:ShowSeconds() == 20, "Message stays 20 seconds by default")
GearVerdictDB.options.levelingBannerSeconds = 45
check(TH:ShowSeconds() == 45, "Message time follows the slider")
GearVerdictDB.options.levelingBannerSeconds = 500
check(TH:ShowSeconds() == 60, "Message time never above 1 minute")
GearVerdictDB.options.levelingBannerSeconds = 2
check(TH:ShowSeconds() == 10, "Message time never below 10 seconds")
GearVerdictDB.options.levelingBannerSeconds = nil
TH:Preview(28)
check(titles[2] == "GearVerdict Preview" and shown[2] == "Level 28: Dual Wield Specialization (4/5)" and #printed == 0,
    "Preview banner title says Preview, nothing in chat")
GearVerdictDB.options.levelingEnabled = nil
TH:OnLevelUp(29)
check(not TH.pending, "Helper off: level-up does nothing")
GearVerdictDB.options.levelingGuide = nil
C_ClassTalents, C_Traits, C_Spell = nil, nil, nil
function UnitClass() return "Shaman", "SHAMAN" end

-- Two-step choice: specialization, then variant (Engine/Builds.lua)
do
    local B = addon.Builds
    local savedLevel = UnitLevel
    UnitLevel = function() return 60 end
    function UnitClass() return "Warrior", "WARRIOR" end
    local specs = B:Specs()
    check(#specs == 3 and specs[1].id == 71 and specs[3].id == 73, "Warrior: three specializations to choose from")
    local prot = B:ForSpec(73)
    check(prot[1].classic and #prot >= 5, "Protection list starts with Classic, then its guide builds")
    local hasFuryProt, onlyProt = false, true
    for _, build in ipairs(prot) do
        if build.id == "fury-prot" then hasFuryProt = true end
        if B:SpecOf(build) ~= 73 then onlyProt = false end
    end
    check(hasFuryProt and onlyProt, "Fury-Prot sits under Protection, and only Protection builds are listed")
    check(B:VariantName(B:Find("fury-prot")) == "Fury-Prot" and B:VariantName(prot[1]) == "Classic (leveling guide)",
        "Variant names drop the spec in front")
    local dual = B:Find("dual-wield")
    check(B:SpecOf(dual) == 72 and B:Moved(dual), "Dual Wield (0 Protection points) moves to Fury")
    check(B:DisplayName(dual) == "Fury: Dual Wield (Protection page)", "Moved build says where the guide lists it")
    local inFury = false
    for _, build in ipairs(B:ForSpec(72)) do if build.id == "dual-wield" then inFury = true end end
    check(inFury, "Dual Wield is listed under Fury")
    local furyProt = B:Find("fury-prot")
    local share, points, total = B:DefenseShare(furyProt)
    check(points == 17 and total == 51 and math.abs(share - 17 / 51) < 1e-9, "Fury-Prot: 17 of 51 points in defense")
    check(B:DefenseShare(dual) == 0 and math.abs(B:DefenseShare(B:Find("classic-72")) - 2 / 51) < 1e-9,
        "Every Warrior build has a meter (Dual Wield: Offense 100%)")
    check(B:DisplayName(furyProt) == "Protection: Fury-Prot" and not B:Moved(furyProt), "Fury-Prot stays Protection")
    check(B:WeaponSetup(furyProt) == "One-hand weapon + shield", "Fury-Prot: one-hand + shield (Protection weapon guide)")
    check(B:WeaponSetup(dual) == "Two one-hand weapons (dual wield)", "Dual Wield: two one-hand weapons")
    local setup, detail = B:WeaponSetup(B:Find("classic-71"))
    check(setup == "Two-handed weapon" and detail == nil, "Arms: two-handed weapon")
    local cleave
    for _, build in ipairs(B:List()) do if build.name == "Protection: PvE Dungeon (Cleave)" then cleave = build end end
    setup, detail = B:WeaponSetup(cleave)
    check(setup == "One-hand weapon + shield" and detail:find("Thrash Blade"), "Guide's weapon detail moves to the description")
    B:ChooseSpec(72)
    check(B:Chosen().id == "classic-72" and addon.Presets:SelectedSpecID() == 72, "Choosing Fury picks its Classic build")
    B:Choose("fury-prot")
    check(B:Chosen().id == "fury-prot" and addon.Presets:SelectedSpecID() == 73, "Fury-Prot judges gear as Protection")
    B:ChooseSpec(nil)
    check(B:Chosen() == nil and addon.Presets:SelectedSpecID() == nil, "None clears the choice")
    addon.Presets:SetManualSpecID(71)
    check(B:Chosen().id == "classic-71", "An old saved specialization still shows as its Classic build")
    addon.Presets:SetManualSpecID(nil)
    function UnitClass() return "Paladin", "PALADIN" end
    local off
    for _, build in ipairs(B:List()) do if build.name == "Protection: Offensive Off" then off = build end end
    check(off and B:SpecOf(off) == 70, "Paladin Offensive Off (0 Protection points) moves to Retribution")
    check(B:DefenseShare(B:Find("classic-65")) == nil, "Healers have no Defense/Offense meter")
    function UnitClass() return "Mage", "MAGE" end
    check(B:DefenseShare(B:Find("classic-63")) == 0, "Mage: pure damage (Offense 100%)")
    function UnitClass() return "Druid", "DRUID" end
    check(math.abs(B:DefenseShare(B:Find("classic-104")) - 32 / 51) < 1e-9 and B:DefenseShare(B:Find("classic-103")) == 0,
        "Druid: bear counts Feral Combat as defense, cat is pure damage")
    -- Below 60 only the leveling guide; the variants open at 60 (agreed 2026-12-08, every class)
    function UnitClass() return "Warrior", "WARRIOR" end
    UnitLevel = function() return 40 end
    local protLeveling = B:ForSpec(73)
    check(#protLeveling == 1 and protLeveling[1].classic and not B:VariantsOpen(), "Below 60 a spec lists only its leveling guide")
    check(B:VariantName(protLeveling[1]) == "Leveling guide", "Below 60 the variant reads as the leveling guide")
    B:Choose("fury-prot")
    check(B:Chosen().id == "classic-73" and addon.Presets:BuildChoice() == "fury-prot" and addon.Presets:SelectedSpecID() == 73,
        "A variant chosen before is kept but the leveling guide is followed below 60")
    B:Choose("dual-wield")
    check(B:Chosen().id == "classic-72", "A moved variant falls back to its own spec's leveling guide")
    -- Leveling guides below 60: Wowhead only for players who had picked it before (user, 2026-12-08)
    local TA = addon.TalentAdvisor
    local savedGuide, savedKept = GearVerdictDB.options.levelingGuide, GearVerdictDB.options.wowheadGuideKept
    GearVerdictDB.options.levelingGuide, GearVerdictDB.options.wowheadGuideKept = nil, nil
    check(#TA:Guides() == 1 and TA:Guides()[1] == "icyveins" and not TA:GuideAvailable("wowhead"),
        "Never picked Wowhead: only the Icy Veins guide is offered")
    TA:SetGuide("wowhead")
    check(TA:GuideKey() == "icyveins", "Wowhead cannot be picked by someone who never had it")
    GearVerdictDB.options.levelingGuide = "wowhead"
    check(#TA:Guides() == 2 and TA:Guides()[1] == "icyveins" and TA:Guides()[2] == "wowhead", "Had Wowhead: both guides offered")
    TA:SetGuide("icyveins")
    check(TA:GuideKey() == "icyveins" and #TA:Guides() == 2, "Switching to Icy Veins keeps Wowhead in the list")
    TA:SetGuide("wowhead")
    check(TA:GuideKey() == "wowhead" and B:VariantName(B:Chosen()) == "Previous choice", "And back to Wowhead (Previous choice)")
    -- Source line of the classic build (user request 2026-12-08)
    check(TA:SourceText(103) == "Source: talents from Wowhead's Feral Cat Druid talent page, first build's talent order (read 2026-11-17); stats below 60 from the Icy Veins leveling guide.",
        "Source line: Wowhead talents, Icy Veins stats")
    check(TA:SourceText(102):find("Wowhead's Balance Druid leveling guide", 1, true), "Source line: Balance talents from Wowhead's leveling guide")
    TA:SetGuide("icyveins")
    check(TA:SourceText(103) == "Source: talents from the Icy Veins Feral Druid leveling guide (read 2026-11-17); stats below 60 from the same guide.",
        "Source line: Icy Veins talents and stats")
    check(TA:SourceText(72):find("read 2026-12-08", 1, true) and TA:SourceText(262):find("stats below 60 from Wowhead's Elemental Shaman leveling guide", 1, true)
        and TA:SourceText(263):find("its level 60 weights", 1, true), "Source line: re-read dates, Elemental stats, no leveling stats")
    UnitLevel = function() return 60 end
    check(not TA:SourceText(103):find("stats", 1, true), "At 60 the source line names the talents only")
    UnitLevel = function() return 40 end
    GearVerdictDB.options.levelingGuide, GearVerdictDB.options.wowheadGuideKept = "wowhead", nil
    GearVerdictDB.options.talentHint = nil
    TA:Migrate()
    check(GearVerdictDB.options.wowheadGuideKept == true, "A saved Wowhead choice is remembered on load")
    GearVerdictDB.options.levelingGuide, GearVerdictDB.options.wowheadGuideKept = savedGuide, savedKept
    UnitLevel = function() return 60 end
    B:Choose("dual-wield")
    check(B:Chosen().id == "dual-wield" and #B:ForSpec(73) > 1 and B:VariantName(B:ForSpec(73)[1]) == "Classic (leveling guide)",
        "At 60 the saved variant is back and the variants are listed")
    B:ChooseSpec(72)
    check(B:Chosen().id == "classic-72", "At 60 with no variant chosen the leveling guide's build stays")
    for _, class in ipairs({ "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }) do
        local classicEverywhere = true
        UnitLevel = function() return 30 end
        for _, spec in ipairs(B:Specs(class)) do
            local list = B:ForSpec(spec.id, class)
            if #list ~= 1 or not list[1].classic then classicEverywhere = false end
        end
        check(classicEverywhere, class .. ": below 60 every spec offers only its leveling guide")
    end
    -- Feral below 60: one choice; Cat or Bear by the forms the player fights in (agreed 2026-12-08)
    local FT = addon.FormTracker
    function UnitClass() return "Druid", "DRUID" end
    UnitLevel = function() return 40 end
    addon.Presets:SetCharacterValue("formTime", nil)
    addon.Presets:SetCharacterValue("levelingRole", nil)
    local druidSpecs = B:Specs()
    check(#druidSpecs == 3 and druidSpecs[2].name == "Feral" and druidSpecs[2].id == 103 and B:SpecName(104) == "Feral",
        "Below 60 Feral Cat and Bear are one choice: Feral")
    check(B:DefenseShare(B:Find("classic-104")) == nil, "Feral below 60 has no Defense/Offense meter")
    B:ChooseSpec(103)
    FT:Add("tank", 500)
    check(FT:LevelingRole() == "dps" and B:Chosen().id == "classic-103", "Too little counted: Feral follows Cat")
    FT:Add("tank", 300)
    check(FT:LevelingRole() == "tank" and B:Chosen().id == "classic-104" and addon.Presets:SelectedSpecID() == 104,
        "Mostly Bear Form: Feral follows Bear")
    FT:Add("dps", 300)
    check(FT:LevelingRole() == "tank", "No flipping without a clear lead")
    FT:Add("dps", 1000)
    check(FT:LevelingRole() == "dps" and B:Chosen().id == "classic-103", "A clear lead in Cat Form: back to Cat")
    local savedForm, savedInfo, savedFormID = GetShapeshiftForm, GetShapeshiftFormInfo, GetShapeshiftFormID
    local formSpell = 768
    GetShapeshiftForm = function() return 2 end
    GetShapeshiftFormInfo = function() return nil, true, true, formSpell end
    local catRole = FT:CurrentRole()
    formSpell = 9634
    local direRole = FT:CurrentRole()
    GetShapeshiftForm, GetShapeshiftFormInfo = function() return 0 end, nil
    GetShapeshiftFormID = function() return 5 end
    check(catRole == "dps" and direRole == "tank" and FT:CurrentRole() == "tank", "Forms are read (Cat, Dire Bear, form id)")
    GetShapeshiftForm, GetShapeshiftFormInfo, GetShapeshiftFormID = savedForm, savedInfo, savedFormID
    UnitLevel = function() return 15 end
    local before20 = FT:Counting()
    UnitLevel = function() return 25 end
    check(not before20 and FT:Counting(), "Form time counts from level 20 (Cat Form)")
    -- At 60: Cat or Bear is picked by the forms fought in
    addon.Presets:SetCharacterValue("variantsNoticeShown", nil)
    addon.Presets:SetCharacterValue("formTime", { dps = 100, tank = 900 })
    B:ChooseSpec(103)
    local picked = B:LevelNotice(60)
    check(addon.Presets:BuildChoice() == "classic-104" and picked:find("Feral Bear", 1, true) and picked:find("90%", 1, true),
        "At 60 the player who fought in Bear Form gets Feral Bear")
    addon.Presets:SetCharacterValue("variantsNoticeShown", nil)
    addon.Presets:SetCharacterValue("formTime", nil)
    picked = B:LevelNotice(60)
    check(addon.Presets:BuildChoice() == "classic-103" and picked:find("too few fights", 1, true), "Without data: Feral Cat")
    addon.Presets:SetCharacterValue("variantsNoticeShown", nil)
    UnitLevel = function() return 60 end
    local druidVariant
    for _, build in ipairs(B:List()) do if not build.classic and B:SpecOf(build) == 104 then druidVariant = druidVariant or build end end
    B:Choose(druidVariant.id)
    UnitLevel = function() return 40 end
    picked = B:LevelNotice(60)
    check(addon.Presets:BuildChoice() == druidVariant.id and not picked:find("GearVerdict chose", 1, true), "A variant chosen before is not replaced at 60")
    UnitLevel = function() return 60 end
    check(#B:Specs() == 4 and B:SpecName(104) ~= "Feral", "At 60 Cat and Bear are separate again")
    addon.Presets:SetCharacterValue("variantsNoticeShown", nil)
    addon.Presets:SetCharacterValue("formTime", nil)
    addon.Presets:SetCharacterValue("levelingRole", nil)
    B:ChooseSpec(nil)
    function UnitClass() return "Warrior", "WARRIOR" end
    check(not FT:Counting(), "Form time is not counted for classes without a shared guide")
    -- Level 60 notice, once per character
    addon.Presets:SetCharacterValue("variantsNoticeShown", nil)
    B:Choose("fury-prot")
    check(B:LevelNotice(59) == nil, "No level 60 notice before 60")
    local notice = B:LevelNotice(60)
    check(notice and notice:find("Fury-Prot", 1, true), "At 60 a notice says the variants are open (and names the variant chosen before)")
    check(B:LevelNotice(60) == nil, "The level 60 notice shows only once")
    B:ChooseSpec(72)
    check(B:LevelNoticeText():find("keep the leveling guide's build", 1, true), "Notice without a variant: the guide's build stays")
    addon.Presets:SetCharacterValue("variantsNoticeShown", nil)
    B:ChooseSpec(nil)
    UnitLevel = savedLevel
    function UnitClass() return "Shaman", "SHAMAN" end
    addon.Presets:SetManualSpecID(263)
end
-- Armor tie rule (Engine/ArmorPreference.lua): the score decides; equal stats -> more Armor wins.
do
    local AP = addon.ArmorPreference
    local function piece(kind, armor, loc)
        return { classID = 4, subclassID = kind, equipLoc = loc or "INVTYPE_CHEST", stats = { RESISTANCE0_NAME = armor } }
    end
    local ok, reason = AP:Judge(piece(3, 67), piece(2, 33), 0)
    check(ok and reason.kind == "armor" and reason.amount == 34, "Equal stats: more Armor wins (mail vest over leather tunic)")
    check(not AP:Judge(piece(3, 67), piece(2, 33), -0.5), "No heavier-type rule: weaker score loses")
    check(AP:Judge(piece(2, 33), piece(3, 67), 0.5), "Lighter piece with a better score wins")
    check(not AP:Judge(piece(2, 33), piece(3, 67), 0), "Equal stats: less Armor loses")
    ok, reason = AP:Judge(piece(4, 90), piece(3, 67), 2)
    check(ok and reason == nil, "Better score is a plain upgrade without a reason line")
    ok, reason = AP:Judge(piece(1, 10, "INVTYPE_CLOAK"), piece(1, 3, "INVTYPE_CLOAK"), 0)
    check(ok and reason.kind == "armor" and reason.amount == 7, "Cloak tie: more Armor wins (Cadet vs Ragged Cloak)")
    check(AP:Judge(piece(3, 67), nil, 0), "Empty slot stays an upgrade")
    check(AP:ReasonText({ kind = "armor", amount = 34 }) == "More armor: +34" and AP:ReasonText(nil) == nil, "Reason texts")
    check(addon.Comparison:IsUpgrade({ delta = -0.5, upgrade = true }), "IsUpgrade follows the armor decision")
    check(not addon.Comparison:IsUpgrade({ delta = 0.5, upgrade = false }), "IsUpgrade respects a lost armor decision")
    check(addon.Presets.bySpec[72].weights.ITEM_MOD_STAMINA_SHORT == 0.3, "Fury gets Stamina 0.3 (0.3 x Strength 1)")
    check(math.abs(addon.Presets.bySpec[259].weights.ITEM_MOD_STAMINA_SHORT - 0.615) <= 0.006, "Rogue gets Stamina 0.3 x Agility 2.05")
    check(addon.Presets.bySpec[73].weights.ITEM_MOD_STAMINA_SHORT == 1, "Protection keeps its own Stamina 1")
    check(addon.Presets.bySpec[105].weights.ITEM_MOD_STAMINA_SHORT == 0.05, "Healers keep their own Stamina")
end
-- Armor value from the game's armor formula (Engine/Scoring.lua ArmorWeight) + vendor arrows
do
    local savedGet, savedLink, savedCaps = addon.ItemData.Get, GetInventoryItemLink, GearVerdictDB.capsEnabled
    local savedHealth, savedArmor = UnitHealthMax, UnitArmor
    function UnitClass() return "Warrior", "WARRIOR" end
    function UnitLevel() return 15 end
    function UnitHealthMax() return 400 end
    function UnitArmor() return 350, 350 end
    GearVerdictDB.capsEnabled = false
    C_Item.IsEquippableItem = function() return true end
    C_Item.GetItemUniquenessByID = function() return false end
    C_TooltipInfo = { GetHyperlink = function() return { lines = { { leftText = "x", leftColor = { r = 1, g = 1, b = 1 } } } } end }
    local function boots(key, name, kind, armor, stats)
        local item = { key = key, name = name, classID = 4, subclassID = kind, equipLoc = "INVTYPE_FEET", required = 1,
            stats = { RESISTANCE0_NAME = armor } }
        for stat, value in pairs(stats) do item.stats[stat] = value end
        return item
    end
    local items = {
        stable = boots("stable", "Stable Boots", 2, 51, { ITEM_MOD_STAMINA_SHORT = 4 }),
        finscale = boots("finscale", "Finscale Soles", 3, 79, { ITEM_MOD_STRENGTH_SHORT = 1 }),
        plate = boots("plate", "Plate Boots", 4, 200, {}),
        light = boots("light", "Light Boots", 2, 51, { ITEM_MOD_STAMINA_SHORT = 1 }),
        mail = boots("mail", "Mail Boots", 3, 79, {}),
    }
    local worn = "finscale"
    addon.ItemData.Get = function(_, link) return items[link] end
    function GetInventoryItemLink(_, slot) if slot == 8 then return worn end end

    addon.Presets:SetManualSpecID(73)
    -- Level 15: the leveling tables judge (Data/PresetsLeveling.lua); Protection leveling Stamina 0.7, Strength 0.9
    local expected = 400 / (10 * (350 + 400 + 85 * 15))
    check(math.abs(addon.Scoring:ArmorWeight() - 0.7 * expected) < 1e-9, "Protection: Armor weight follows the armor formula")
    local verdict = addon.Comparison:Evaluate("stable")
    check(addon.Comparison:IsUpgrade(verdict) and verdict.comparisons[1].armorReason == nil,
        "Protection lvl 15: Stable Boots (+4 Stamina) still beat Finscale Soles (+1 Strength, +28 Armor)")
    check(math.abs(verdict.delta - (4 * 0.7 - 0.9 - 28 * 0.7 * expected)) < 1e-6, "Protection: the lost Armor is taken off the score")
    items.nomad = boots("nomad", "Nomad Tunic", 2, 70, { ITEM_MOD_STRENGTH_SHORT = 3, ITEM_MOD_AGILITY_SHORT = 3 })
    items.copper = boots("copper", "Rough Copper Vest", 3, 108, { ITEM_MOD_STAMINA_SHORT = 1 })
    worn = "nomad"
    -- Changed 2026-12-08: while leveling Protection follows the Icy Veins leveling order (Strength & Attack Power,
    -- Agility & Crit before Armor & Stamina), so the Strength/Agility tunic stays.
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("copper")),
        "Protection leveling: Nomad Tunic (+3 Str +3 Agi, 70 armor) stays over Rough Copper Vest (+1 Sta, 108 armor)")
    worn = "plate"
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("light")),
        "Protection: +1 Stamina does not beat 149 more Armor")
    worn = "mail"
    check(addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("stable")),
        "Protection: lighter boots with real Stamina still win")
    function UnitHealthMax() return 9000 end
    function UnitArmor() return 10000, 10000 end
    function UnitLevel() return 60 end
    check(addon.Scoring:ArmorWeight() > 2.5 * expected, "Armor is worth about 3 times more at level 60")
    function UnitLevel() return 15 end
    function UnitHealthMax() return 400 end
    function UnitArmor() return 350, 350 end

    addon.Presets:SetManualSpecID(72)
    check(math.abs(addon.Scoring:ArmorWeight() - 0.27 * expected) < 1e-9, "Fury: Armor weight = 0.3 x 0.9 (leveling Strength) x the formula")
    worn = "stable"
    verdict = addon.Comparison:Evaluate("finscale")
    check(math.abs(verdict.delta - (0.9 - 4 * 0.27 + 28 * 0.27 * expected)) < 1e-6, "Fury: +1 Str and +28 Armor vs +4 Stamina")
    check(not addon.Comparison:IsUpgrade(verdict), "Fury lvl 15: Stable Boots (+4 Sta) beat Finscale Soles (+1 Str)")
    worn = "finscale"
    check(addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("stable")), "Fury: Stable Boots shown over Finscale Soles (Pawn +4%)")
    worn = "stable"
    verdict = addon.Comparison:Evaluate("mail")
    check(not addon.Comparison:IsUpgrade(verdict), "Fury: plain mail no longer beats leather with +4 Stamina")

    -- Vendor arrows
    local shown, savedSet = {}, addon.UpgradeIndicators.Set
    addon.UpgradeIndicators.Set = function(_, button, visible) shown[button] = visible end
    local function button() return { IsVisible = function() return true end } end
    MerchantItem1ItemButton, MerchantItem2ItemButton, MerchantItem3ItemButton = button(), button(), button()
    MERCHANT_ITEMS_PER_PAGE = 2
    MerchantFrame = { page = 2, selectedTab = 1, IsShown = function() return true end }
    function GetMerchantNumItems() return 3 end
    local stock = { "x", "y", "stable" }
    function GetMerchantItemLink(index) return stock[index] end
    worn = "finscale"
    addon.MerchantArrows:Refresh()
    check(shown[MerchantItem1ItemButton] == true, "Vendor page 2: item 3 gets an arrow")
    check(shown[MerchantItem2ItemButton] == false, "Vendor: empty slot past the last item has no arrow")
    MerchantFrame.selectedTab = 2
    addon.MerchantArrows:Refresh()
    check(shown[MerchantItem1ItemButton] == false, "Vendor buyback tab: no arrows")
    addon.UpgradeIndicators.Set = savedSet
    MerchantFrame, MerchantItem1ItemButton, MerchantItem2ItemButton, MerchantItem3ItemButton = nil, nil, nil, nil
    GetMerchantNumItems, GetMerchantItemLink, MERCHANT_ITEMS_PER_PAGE = nil, nil, nil

    addon.ItemData.Get, GetInventoryItemLink, GearVerdictDB.capsEnabled = savedGet, savedLink, savedCaps
    UnitHealthMax, UnitArmor = savedHealth, savedArmor
    function UnitClass() return "Shaman", "SHAMAN" end
    function UnitLevel() return 60 end
    addon.Presets:SetManualSpecID(263)
end
-- Weapon support (Data/WeaponGuide.lua, Engine/WeaponData.lua, Engine/WeaponComparison.lua)
do
    local WD, DPS = addon.WeaponData, "ITEM_MOD_DAMAGE_PER_SECOND_SHORT"
    local saved = { get = addon.ItemData.Get, link = GetInventoryItemLink, caps = GearVerdictDB.capsEnabled,
        tip = C_TooltipInfo, level = UnitLevel }
    local items, equippedLinks, bags, red = {}, {}, {}, {}
    local function weapon(key, name, loc, sub, dps, speed, stats)
        local item = { key = key, name = name, equipLoc = loc, classID = 2, subclassID = sub, required = 1,
            stats = stats or {} }
        item.stats[DPS] = dps
        items[key] = { item = item, speed = speed }
        return key
    end
    local function shield(key, name, armor)
        items[key] = { item = { key = key, name = name, equipLoc = "INVTYPE_SHIELD", classID = 4, subclassID = 6,
            required = 1, stats = { RESISTANCE0_NAME = armor } } }
        return key
    end
    addon.ItemData.Get = function(_, link)
        local entry = items[link]
        if not entry then return nil, "Item data unavailable" end
        local copy = {}
        for k, v in pairs(entry.item) do copy[k] = v end
        return copy
    end
    function GetInventoryItemLink(_, slot) return equippedLinks[slot] end
    C_TooltipInfo = { GetHyperlink = function(link)
        local entry = items[link]
        local lines = { { leftText = link, leftColor = { r = 1, g = 1, b = 1 } } }
        if entry and entry.speed then
            lines[2] = { leftText = "1 - 3 Damage", rightText = string.format("Speed %.2f", entry.speed),
                leftColor = { r = 1, g = 1, b = 1 }, rightColor = { r = 1, g = 1, b = 1 } }
        end
        if red[link] then lines[3] = { leftText = "Two-Hand", rightText = "Axe", leftColor = { r = 1, g = 1, b = 1 },
            rightColor = { r = 1, g = 0.1, b = 0.1 } } end
        return { lines = lines }
    end }
    C_Container = {
        GetContainerNumSlots = function(bag) return bag == 0 and #bags or 0 end,
        GetContainerItemLink = function(bag, slot) return bag == 0 and bags[slot] or nil end,
    }
    local dual = true
    function CanDualWield() return dual end
    C_Item.IsEquippableItem = function() return true end
    C_Item.GetItemUniquenessByID = function() return false end
    GearVerdictDB.capsEnabled = false
    local function as(class, spec, level)
        UnitClass = function() return class, class end
        UnitLevel = function() return level or 10 end
        addon.Presets:SetManualSpecID(spec)
    end
    local function fresh() WD.speeds = {}; addon.WeaponComparison.bag = nil; clock = clock + 10 end
    local function near(a, b) return math.abs(a - b) < 0.001 end

    -- Speed is read from the tooltip
    weapon("worn", "Worn Shortsword", "INVTYPE_WEAPONMAINHAND", 7, 1.1, 1.9)
    check(WD:Speed("worn") == 1.9, "Weapon speed read from the tooltip")
    check(WD:Speed("nothing-here") == nil, "Unreadable speed is nil")

    -- The user's Fury case: Worn Shortsword + Worn Wooden Shield equipped
    as("WARRIOR", 72); fresh(); dual = false
    shield("woodshield", "Worn Wooden Shield", 10)
    weapon("forsaken", "Forsaken Shortsword", "INVTYPE_WEAPONMAINHAND", 7, 2.1, 2.1)
    weapon("bastard", "Forsaken Bastard Sword", "INVTYPE_2HWEAPON", 8, 2.7, 3.3)
    equippedLinks = { [16] = "worn", [17] = "woodshield" }
    local r = addon.Comparison:Evaluate("forsaken")
    check(addon.Comparison:IsUpgrade(r) and r.slot == 16 and near(r.delta, 2.1 * 6.3 * 0.95 - 1.1 * 6.3 * 0.93),
        "Fury: Forsaken Shortsword beats Worn Shortsword (DPS x 6.3, 1% less per 0.1 s under 2.6)")
    r = addon.Comparison:Evaluate("bastard")
    check(addon.Comparison:IsUpgrade(r) and near(r.delta, 2.7 * 6.3 - 1.1 * 6.3 * 0.93), "Fury: two-hander beats sword + shield")
    check(r.comparisons[1].previousName == "Worn Shortsword + Worn Wooden Shield", "Two-hander is compared with both hands")
    check(addon.Comparison:Evaluate("worn") == nil, "Equipped weapon is not an upgrade")
    -- User screenshots 2026-11-21 (Protection): a held off-hand item is not a shield; a one-hander replaces only the sword
    as("WARRIOR", 73); fresh()
    items.stave = { item = { key = "stave", name = "Journeyman's Stave", equipLoc = "INVTYPE_HOLDABLE", classID = 4, subclassID = 0,
        required = 1, stats = { ITEM_MOD_STAMINA_SHORT = 1 } } }
    items.vshield = { item = { key = "vshield", name = "Veteran Shield", equipLoc = "INVTYPE_SHIELD", classID = 4, subclassID = 6,
        required = 1, stats = { RESISTANCE0_NAME = 328, ITEM_MOD_STRENGTH_SHORT = 2 } } }
    weapon("hsword2", "Heirloom Sword", "INVTYPE_WEAPONMAINHAND", 7, 7.6, 2.1, { ITEM_MOD_STAMINA_SHORT = 1 })
    weapon("knife", "Edward's Knife", "INVTYPE_WEAPON", 15, 12.2, 1.6, { ITEM_MOD_AGILITY_SHORT = 2, ITEM_MOD_STAMINA_SHORT = 2 })
    equippedLinks = { [16] = "hsword2", [17] = "vshield" }
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("stave")), "Protection: a held off-hand item never replaces the shield")
    check(WD:Setup(nil, items.stave.item) == "held" and WD:Setup(nil, items.vshield.item) == "shield", "Held item and shield are different setups")
    r = addon.Comparison:Evaluate("knife")
    check(addon.Comparison:IsUpgrade(r) and r.comparisons[1].previousName == "Heirloom Sword", "One-hander: only the replaced sword is named, the shield stays")
    check(WD:Fits(addon.WeaponGuide:Get(63), nil, items.stave.item) and not WD:HeldNotWanted(addon.WeaponGuide:Get(63), items.stave.item),
        "Casters (no setup in the guide) still take held off-hand items")
    as("WARRIOR", 72); dual = false
    -- Heirloom case (2026-11-21): both under 2.6, nearly equal value -> the slower one (nearer 2.6) wins
    weapon("hsword", "Heirloom Sword", "INVTYPE_WEAPONMAINHAND", 7, 32 / 2 / 2.1, 2.1)
    weapon("hdagger", "Heirloom Dagger", "INVTYPE_WEAPON", 15, 26 / 2 / 1.7, 1.7)
    equippedLinks = { [16] = "hdagger", [17] = "woodshield" }; fresh()
    r = addon.Comparison:Evaluate("hsword")
    check(addon.Comparison:IsUpgrade(r) and r.delta > 1.5, "Fury: Heirloom Sword (2.10) scores above Heirloom Dagger (1.70)")
    weapon("copper", "Copper Shortsword", "INVTYPE_WEAPON", 7, 5.4, 2.5, { ITEM_MOD_STRENGTH_SHORT = 1 })
    items.hsword.item.stats.ITEM_MOD_STAMINA_SHORT, items.hdagger.item.stats.ITEM_MOD_STAMINA_SHORT = 1, 1
    equippedLinks = { [16] = "copper", [17] = "woodshield" }; fresh()
    local swordPoints, daggerPoints = addon.Comparison:Evaluate("hsword").delta, addon.Comparison:Evaluate("hdagger").delta
    check(near(swordPoints, 32 / 2 / 2.1 * 6.3 * 0.95 - 5.4 * 6.3 * 0.99 - 0.9 + 0.27) and swordPoints > daggerPoints,
        "Screenshot case: against Copper Shortsword the sword shows more points than the dagger")
    equippedLinks = { [16] = "hsword", [17] = "woodshield" }; fresh()
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("hdagger")),
        "Fury: Heirloom Dagger is not shown over Heirloom Sword")
    equippedLinks = { [16] = "worn", [17] = "woodshield" }; fresh()
    check(addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("hdagger")), "A clearly better faster weapon still wins")

    -- Usability
    red.bastard = true
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("bastard")), "Unlearned weapon skill (red line) is rejected")
    red.bastard = nil
    weapon("pole", "Fishing Pole", "INVTYPE_2HWEAPON", 20, 1, 3)
    check(addon.Comparison:Evaluate("pole") == nil, "Fishing poles are skipped")
    check(addon.Eligibility:Check("woodshield", items.woodshield.item), "Shields pass the armor checks")

    -- Arms: a one-hander must clearly beat the two-hander it would leave
    as("WARRIOR", 71); fresh(); dual = false
    weapon("big", "Big Axe", "INVTYPE_2HWEAPON", 1, 3, 3.6)
    weapon("small", "Small Sword", "INVTYPE_WEAPON", 7, 3.2, 2.0)
    equippedLinks = { [16] = "big" }
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("small")), "Arms: one-hander slightly better than the two-hander is not shown")
    items.small.item.stats[DPS] = 4
    check(addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("small")), "Arms: one-hander more than 10% better wins")
    -- Speed: equal value, slower two-hander wins; faster one does not
    weapon("slow", "Slow Axe", "INVTYPE_2HWEAPON", 1, 3, 3.5)
    weapon("fast", "Fast Axe", "INVTYPE_2HWEAPON", 1, 3, 2.5)
    equippedLinks = { [16] = "fast" }; fresh()
    r = addon.Comparison:Evaluate("slow")
    check(addon.Comparison:IsUpgrade(r) and near(r.delta, 3 * 6.3 * 0.08), "Arms: slower two-hander wins, speed is in the points")
    check(WD:ReasonText({ kind = "speed", speed = 3.5 }) == "Preferred speed: 3.50", "Speed reason text")
    check(WD:SpeedFactor({ classID = 2, speed = 1.0 }, 3.3) == 0.77 and WD:SpeedFactor({ classID = 2 }, 3.3) == 1,
        "Speed factor: 1% per 0.1 s, unreadable speed changes nothing")
    equippedLinks = { [16] = "slow" }; fresh()
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("fast")), "Arms: faster two-hander does not win a tie")

    -- Prot Warrior holding a two-hander: one-hander + shield from the bags
    as("WARRIOR", 73); fresh(); dual = false
    weapon("mace", "Guard Mace", "INVTYPE_WEAPON", 4, 3, 1.8, { ITEM_MOD_STAMINA_SHORT = 4 })
    shield("tower", "Tower Shield", 50)
    items.tower.item.stats.ITEM_MOD_STAMINA_SHORT = 5
    bags = { "tower" }
    equippedLinks = { [16] = "big" }
    r = addon.Comparison:Evaluate("mace")
    check(addon.Comparison:IsUpgrade(r) and r.comparisons[1].partner == "Tower Shield", "Prot: one-hander + shield from bags beats the two-hander")
    bags = {}; fresh()
    r = addon.Comparison:Evaluate("mace")
    check(r and r.comparisons[1].partner == nil, "Without a partner the one-hander is judged alone")

    -- Assassination: daggers only (a better sword needs more than 10%)
    as("ROGUE", 259); fresh(); dual = true
    weapon("dagger", "Dagger", "INVTYPE_WEAPON", 15, 2, 1.8)
    weapon("sword", "Sword", "INVTYPE_WEAPON", 7, 2.1, 2.6)
    weapon("dagger2", "Better Dagger", "INVTYPE_WEAPON", 15, 2.5, 1.5)
    equippedLinks = { [16] = "dagger", [17] = "dagger" }
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("sword")), "Assassination: sword is not shown over daggers")
    r = addon.Comparison:Evaluate("dagger2")
    check(addon.Comparison:IsUpgrade(r) and #r.comparisons == 2, "Assassination: better dagger compared in both hands")
    dual = false; fresh()
    check(#addon.Comparison:Evaluate("dagger2").comparisons == 1, "Without dual wield only the main hand is compared")

    -- Enhancement: no shields over a two-hander, two-hander wanted
    as("SHAMAN", 263); fresh(); dual = false
    equippedLinks = { [16] = "big" }
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("tower")), "Enhancement: shield is not shown over the two-hander")

    -- Casters: stats only; ranged slot for wands
    as("MAGE", 63); fresh()
    weapon("staff1", "Plain Staff", "INVTYPE_2HWEAPON", 10, 20, 3, { ITEM_MOD_INTELLECT_SHORT = 2 })
    weapon("staff2", "Wise Staff", "INVTYPE_2HWEAPON", 10, 5, 3, { ITEM_MOD_INTELLECT_SHORT = 6 })
    equippedLinks = { [16] = "staff1" }
    check(addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("staff2")), "Caster: lower DPS staff with more Intellect wins")
    weapon("wand", "Wand", "INVTYPE_RANGEDRIGHT", 19, 10, 1.5, { ITEM_MOD_INTELLECT_SHORT = 1 })
    equippedLinks = {}
    r = addon.Comparison:Evaluate("wand")
    check(addon.Comparison:IsUpgrade(r) and r.slot == 18, "Wand goes to the ranged slot")

    -- Marksmanship: ranged DPS counts, melee weapon by stats only
    as("HUNTER", 254); fresh()
    weapon("bow1", "Old Bow", "INVTYPE_RANGED", 2, 5, 3.0)
    weapon("bow2", "New Bow", "INVTYPE_RANGED", 2, 6, 3.0)
    equippedLinks = { [18] = "bow1" }
    r = addon.Comparison:Evaluate("bow2")
    check(addon.Comparison:IsUpgrade(r) and near(r.delta, 4.2), "MM: +1 ranged DPS is worth 4.2")
    equippedLinks = { [16] = "fast" }
    check(not addon.Comparison:IsUpgrade(addon.Comparison:Evaluate("slow")), "MM: melee weapon DPS alone does not count")

    addon.ItemData.Get, GetInventoryItemLink, GearVerdictDB.capsEnabled = saved.get, saved.link, saved.caps
    C_TooltipInfo, UnitLevel, C_Container, CanDualWield = saved.tip, saved.level, nil, nil
    function UnitClass() return "Shaman", "SHAMAN" end
    addon.Presets:SetManualSpecID(263)
end

-- Talent builds (Data/TalentBuilds.lua, Engine/Builds.lua)
do
    local B, saved = addon.Builds, { class = UnitClass, level = UnitLevel }
    function UnitClass() return "Warrior", "WARRIOR" end
    local list = B:List()
    check(#list == 16 and list[1].classic and list[2].classic and list[3].classic and B:Find("standard") and B:Find("fury-prot"), "Warrior has 3 classic + 13 Wowhead builds, old ids kept")
    for _, build in ipairs(list) do
        if build.order then
            check(#build.order == 51, build.name .. ": one talent per level 10-60")
            local sum, counts = build.trees[1] + build.trees[2] + build.trees[3], {}
            check(sum == 51, build.name .. ": tree points add up to 51")
            for _, spell in ipairs(build.order) do
                counts[spell] = (counts[spell] or 0) + 1
                local talent = addon.TalentBuilds.talents[spell]
                check(talent and counts[spell] <= talent[3], build.name .. ": known talent, never above max rank")
            end
            check(addon.Presets.bySpec[build.gearSpec] ~= nil, build.name .. ": gear spec has weights")
            check(build.source and build.source:find("Wowhead"), build.name .. ": names Wowhead as its source")
        end
    end
    B:Choose(nil)
    check(B:Chosen() == nil and addon.Presets:SelectedSpecID() == nil, "No build chosen: no spec")
    B:Choose("classic-72")
    check(B:Chosen().classic and addon.Presets:ManualSpecID() == 72 and addon.Presets:SelectedSpecID() == 72, "Classic build = plain spec choice")
    addon.Presets:SetBuildChoice(nil)
    check(B:Chosen().id == "classic-72", "Old spec choice shows as the matching classic build")
    B:Choose("fury-prot")
    check(addon.Presets:SelectedSpecID() == 73 and addon.Presets:ManualSpecID() == 72, "Hybrid uses its gear spec, keeps the old spec choice")
    check(B:TreesText(B:Find("fury-prot")) == "Arms 3  |  Fury 31  |  Protection 17", "Trees text with the tree names")
    check(B:Find("dungeon-cleave").weapons and not B:Find("standard").weapons, "Weapons only where the guide names them")
    -- Every class: builds are well formed
    for class, classList in pairs(addon.TalentBuilds.byClass) do
        local ids, names, classic = {}, {}, 0
        for _, build in ipairs(classList) do
            check(not ids[build.id] and not names[build.name], class .. ": unique id and name (" .. build.name .. ")")
            ids[build.id], names[build.name] = true, true
            check(addon.Presets.bySpec[build.gearSpec] and addon.Presets.bySpec[build.gearSpec].class == class, build.name .. ": gear spec belongs to the class")
            check(build.trees[1] + build.trees[2] + build.trees[3] >= 50, build.name .. ": tree points")
            check(build.offense == nil, build.name .. ": no invented meter value")
            if build.classic then
                classic = classic + 1
                check(not build.description and not build.key and not build.weapons and not build.order, build.name .. ": classic build adds nothing of its own")
            else
                check(build.source and build.source:find("Wowhead") and build.description and build.description ~= "", build.name .. ": Wowhead source and the guide's description")
            end
            if build.order then
                check(#build.order == 51, build.name .. ": 51 talent points")
                local counts = {}
                for _, spell in ipairs(build.order) do
                    counts[spell] = (counts[spell] or 0) + 1
                    local talent = addon.TalentBuilds.talents[spell]
                    check(talent and counts[spell] <= talent[3], build.name .. ": known talent within max rank")
                end
            end
            if build.key then
                check(#build.key <= 5, build.name .. ": at most 5 key talents")
                local inOrder = {}
                for _, spell in ipairs(build.order or {}) do inOrder[spell] = true end
                for _, spell in ipairs(build.key) do
                    check(addon.TalentBuilds.talents[spell] and (not build.order or inOrder[spell]), build.name .. ": key talent is taken by the build")
                end
            end
        end
        check(classic == #addon.SpecDetection:ClassSpecs(class), class .. ": one classic build per specialization")
    end
    local names = B:KeyNames(B:Find("fury-prot"), 4)
    check(#names == 4 and names[1] == addon.TalentBuilds.talents[B:Find("fury-prot").key[1]][1], "Key talent names for the description, in the guide's order")
    check(#B:KeyNames(B:Find("fury-prot"), 2) == 2 and #B:KeyNames(nil) == 0, "Key names respect the limit")
    -- Level-up hint follows the build's own order (tree unreadable here -> by level)
    local steps = B:Steps(B:Find("fury-prot"))
    check(#steps == 51 and steps[6].level == 15 and steps[6].talent == "Cruelty" and steps[6].rank == 3, "Steps: level 15 = Cruelty 3/5")
    GearVerdictDB.options.levelingEnabled = true
    UnitLevel = function() return 15 end
    local r = addon.TalentAdvisor:Suggest(15)
    check(r.build == nil, "Below 60 the hint follows the leveling guide even with a variant saved")
    B:Choose("classic-71")
    r = addon.TalentAdvisor:Suggest(15)
    check(r.build == nil, "Classic build keeps following the guide")
    GearVerdictDB.options.levelingEnabled = nil
    -- Character key also finds the build choice when the realm name is empty
    B:Choose("impale")
    UnitLevel = function() return 60 end
    GetRealmName = function() return "" end
    check(B:Chosen() and B:Chosen().id == "impale", "Empty realm: build choice found by character name")
    GetRealmName = function() return "Realm" end
    B:Choose(nil)
    UnitClass, UnitLevel = saved.class, saved.level
    addon.Presets:SetManualSpecID(263)
end

-- Talent placement (Engine/TalentPlacer.lua): stages points only, never applies
do
    local PL, B = addon.TalentPlacer, addon.Builds
    local saved = { class = UnitClass, level = UnitLevel, traits = C_Traits, talents = C_ClassTalents, spell = C_Spell,
        toggle = ToggleTalentFrame, shown = PlayerSpellsFrame }
    function UnitClass() return "Warrior", "WARRIOR" end
    UnitLevel = function() return 60 end -- a variant's own order is placed from 60 (below it the leveling guide)
    local names = { [12282] = "Improved Heroic Strike", [12320] = "Cruelty", [12322] = "Unbridled Wrath" }
    local tree, unspent, bought, committed = { { 12282, 0 }, { 12320, 0 }, { 12322, 0 } }, 6, {}, false
    C_ClassTalents = { GetActiveConfigID = function() return 77 end, HasUnspentTalentPoints = function() return unspent > 0 end,
        CommitConfig = function() committed = true end }
    local failOn
    C_Traits = {
        GetConfigInfo = function() return { treeIDs = { 5 } } end,
        GetTreeNodes = function() return { 1, 2, 3 } end,
        GetNodeInfo = function(_, node) return { currentRank = tree[node][2], activeEntry = { entryID = node * 10 }, entryIDs = { node * 10 } } end,
        GetEntryInfo = function(_, entry) return { definitionID = entry + 1 } end,
        GetDefinitionInfo = function(definition) return { spellID = tree[(definition - 1) / 10][1] } end,
        GetTreeCurrencyInfo = function() return { { quantity = unspent } } end,
        CommitConfig = function() committed = true end,
        PurchaseRank = function(config, node)
            if tree[node][1] == failOn then return false end
            tree[node][2], unspent, bought[#bought + 1] = tree[node][2] + 1, unspent - 1, names[tree[node][1]]
            return true
        end,
    }
    C_Spell = { GetSpellName = function(id) return names[id] end }
    B:Choose("fury-prot")
    local read = addon.TalentAdvisor:Read()
    check(read.configID == 77 and read.nodes[12320].nodeID == 2 and read.byName["cruelty"].nodeID == 2, "Read remembers node ids")
    local plan = PL:Plan(B:Steps(B:Find("fury-prot")), 15, read, 6)
    check(#plan == 6 and plan[1].talent == "Improved Heroic Strike" and plan[4].talent == "Cruelty" and plan[6].rank == 3,
        "Plan: 6 points in the build's order (3 Heroic Strike, 3 Cruelty)")
    check(#PL:Plan(B:Steps(B:Find("fury-prot")), 15, read, 2) == 2, "Plan respects the point limit")
    check(read.bySpell[12282] == 0, "Plan does not change the read talents")
    local result = PL:Place()
    check(result.status == "ok" and result.placed == 6 and unspent == 0, "Place stages all 6 points")
    check(table.concat(bought, ",") == "Improved Heroic Strike,Improved Heroic Strike,Improved Heroic Strike,Cruelty,Cruelty,Cruelty",
        "Points placed in the build's order")
    check(not committed, "Never commits or applies the points")
    check(PL:Place().status == "nopoints", "Nothing to place without unspent points")
    unspent, tree[1][2], tree[2][2] = 5, 0, 0
    failOn = 12320
    result = PL:Place()
    check(result.status == "failed" and result.placed == 3 and result.step.talent == "Cruelty", "A refused purchase stops and names the talent")
    check(not committed, "Still no commit after a failure")
    failOn = nil
    B:Choose("classic-71")
    unspent, tree[1][2], tree[2][2] = 2, 0, 0
    GearVerdictDB.options.levelingGuide = "icyveins"
    check(PL:Steps() ~= nil, "Classic build places by the guide steps")
    B:Choose(nil)
    check(PL:Place().status == "nobuild", "No build: nothing placed")
    -- window opening
    local opened = false
    ToggleTalentFrame = function() opened = true; PlayerSpellsFrame = { IsShown = function() return true end } end
    PlayerSpellsFrame = nil
    check(PL:OpenWindow() and opened, "Talent window is opened with the client's toggle")
    -- auto mode needs the option and the leveling helper
    GearVerdictDB.options.autoPlaceTalents, GearVerdictDB.options.levelingEnabled = true, nil
    check(not PL:AutoEnabled(), "Auto is silent while the leveling helper is off")
    GearVerdictDB.options.levelingEnabled = true
    check(PL:AutoEnabled(), "Auto works with option and helper on")
    GearVerdictDB.options.autoPlaceTalents, GearVerdictDB.options.levelingEnabled = nil, nil
    UnitClass, UnitLevel, C_Traits, C_ClassTalents, C_Spell = saved.class, saved.level, saved.traits, saved.talents, saved.spell
    ToggleTalentFrame, PlayerSpellsFrame = saved.toggle, saved.shown
    addon.Presets:SetManualSpecID(263)
end
-- Upgrade notice: only NEW upgrades in the bags, once per item, off switch respected.
do
    local T, cmp = addon.UpgradeToast, addon.Comparison
    local saved = { push = T.Push, links = T.BagLinks, eval = cmp.Evaluate, options = GearVerdictDB.options }
    local pushed, bag = {}, { ["item:1"] = 1 }
    T.Push = function(_, link) pushed[#pushed + 1] = link end
    T.BagLinks = function() local copy = {} for k, v in pairs(bag) do copy[k] = v end return copy end
    cmp.Evaluate = function(_, link) return { delta = 1, slot = 9, upgrade = link ~= "item:3", candidate = { stats = {} } } end
    GearVerdictDB.options = {}
    T.known, T.told = nil, {}
    T:Scan()
    check(#pushed == 0, "Notice: first scan only remembers the bags")
    bag["item:2"], bag["item:3"] = 1, 1
    T:Scan()
    check(#pushed == 1 and pushed[1] == "item:2", "Notice: a new upgrade gets a notice, a new non-upgrade does not")
    bag["item:2"] = nil; T:Scan(); bag["item:2"] = 1; T:Scan()
    check(#pushed == 1, "Notice: shown once per item")
    GearVerdictDB.options = { upgradeToast = false }
    bag["item:4"] = 1; T:Scan()
    check(#pushed == 1 and not T:Enabled(), "Notice: switched off in Options")
    GearVerdictDB.options = {}
    check(T:Seconds() == 10, "Notice: shows 10 seconds by default")
    GearVerdictDB.options = { toastSeconds = 90 }
    check(T:Seconds() == 60, "Notice: at most 60 seconds")
    GearVerdictDB.options = { toastSeconds = 3 }
    check(T:Seconds() == 10, "Notice: at least 10 seconds")
    -- Level-up: the link's level field changes; the same item is not "new", but a level-up re-checks the bags.
    local at8 = "|cff1eff00|Hitem:2575::::::::8:::::|h[Shirt]|h|r"
    local at9 = "|cff1eff00|Hitem:2575::::::::9:::::|h[Shirt]|h|r"
    check(T:Key(at8) == T:Key(at9) and T:Key("item:1") == "item:1", "Notice: same item, same key at any level")
    pushed, bag = {}, { [at8] = 1 }
    local usable = false
    cmp.Evaluate = function(_, link) return { delta = 1, slot = 9, upgrade = usable, candidate = { stats = {} } } end
    T.known, T.told = nil, {}
    T:Scan()
    bag = { [at9] = 1 }; T:Scan()
    check(#pushed == 0, "Notice: a level-changed link alone is not a new item")
    usable = true
    T:Scan(true)
    check(#pushed == 1 and pushed[1] == at9, "Notice: after a level-up a carried item that became an upgrade gets a notice")
    T:Scan(true)
    check(#pushed == 1, "Notice: level-up notice still once per item")
    T.Push, T.BagLinks, cmp.Evaluate, GearVerdictDB.options = saved.push, saved.links, saved.eval, saved.options
    T.known, T.told = nil, {}
    -- Safety catch: a notice closes as soon as its item leaves the bags (e.g. equipped).
    local savedFrames, savedQueue, savedClose = T.frames, T.queue, T.Close
    local closed = {}
    local function fake(link, sample)
        return { link = link, sample = sample, IsShown = function() return true end }
    end
    T.frames = { fake("item:5"), fake("item:6"), fake("item:7", true) }
    T.queue = { { link = "item:8" }, { link = "item:6" } }
    T.Close = function(_, frame) closed[#closed + 1] = frame.link end
    T:Dismiss({ ["item:6"] = 1 })
    check(#closed == 1 and closed[1] == "item:5", "Notice: closes when its item is equipped, others stay")
    check(#T.queue == 1 and T.queue[1].link == "item:6", "Notice: a waiting notice for an equipped item is dropped")
    T.frames, T.queue, T.Close = savedFrames, savedQueue, savedClose
end
print("PASS: " .. tests .. " assertions; all addon files parse")
