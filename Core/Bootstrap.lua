local _, addon = ...
addon.name = "GearVerdict"
-- The version from GearVerdict.toc (the number the release gets), so the panel always shows the released version.
local getMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
addon.version = (getMetadata and getMetadata("GearVerdict", "Version")) or "?"
addon.modules = {}

function addon:Print(message)
    print("|cff66ccffGearVerdict:|r " .. message)
end

function addon:IsPublic(value)
    return not issecretvalue or not issecretvalue(value)
end

function addon:Refresh()
    if self.BagArrows then self.BagArrows:Refresh() end
    if self.BagnonAdapter then self.BagnonAdapter:Refresh() end
    if self.QuestArrows then self.QuestArrows:Refresh() end
    if self.DungeonJournalArrows then self.DungeonJournalArrows:Refresh() end
    if self.MerchantArrows then self.MerchantArrows:Refresh() end
    if self.LootArrows then self.LootArrows:Refresh() end
end

-- Optional local test tools (a separate addon that is not part of GearVerdict). Without them these do nothing.
local function none() end
addon.Diagnostics = { Log = none, Initialize = none, Inspect = none }
addon.Perf = { Count = none, Note = none, Initialize = none, Command = none }
if GearVerdictDebugTools then GearVerdictDebugTools.Attach(addon) end
