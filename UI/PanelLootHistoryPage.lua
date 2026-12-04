local _, addon = ...
local page = { rows = {} }
addon.PanelLootHistoryPage = page

-- Loot History page (2026-12-04): every equippable item the player got, newest first, with what GearVerdict said
-- at that moment and whether the player later put it on. Lines where the two disagree are colored: those are the
-- cases to look at when improving the judgement. The data lives in Core/LootHistory.lua.

local ROW_HEIGHT, ICON = 40, 30
local COLORS = {
    unworn = { 1.0, 0.55, 0.1 },     -- said upgrade, not put on
    worn = { 1.0, 0.25, 0.25 },      -- said no, but put on
    unjudged = { 1.0, 0.82, 0.0 },   -- could not judge, put on
}
local LABELS = {
    unworn = "Said upgrade - not equipped",
    worn = "Said no upgrade - but you equipped it",
    unjudged = "Could not judge - you equipped it",
}

local function hex(r, g, b)
    return string.format("|cff%02x%02x%02x", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
end

local function verdictText(entry)
    if entry.verdict == "upgrade" then return "|cff4dff4dUpgrade|r" end
    if entry.verdict == "not upgrade" then return "|cffb0b0b0Not an upgrade|r" end
    if entry.verdict == "below quality setting" then return "|cffb0b0b0Below quality setting|r" end
    return "|cffffd100Not judged|r"
end

local function whereText(entry)
    local where = entry.instance or entry.zone or "?"
    if entry.difficulty then where = where .. " (" .. entry.difficulty .. ")" end
    return where
end

local function valueText(entry)
    local percentMode = GearVerdictDB.options and GearVerdictDB.options.valueMode == "percent"
    if percentMode and entry.percent then return string.format("%+.1f%%", entry.percent) end
    if entry.delta then return string.format("%+.2f pts", entry.delta) end
    return nil
end

-- The second (grey) line: where, against what, how much, and when it was put on.
local function detailText(entry)
    local parts = { whereText(entry) }
    if entry.verdict == "not judged" then
        parts[#parts + 1] = entry.reason or "unknown reason"
    elseif entry.versus then
        local versus = entry.versus == "empty" and "empty slot" or (entry.versusName or entry.versus)
        if entry.fromNothing then versus = versus .. " (worth nothing for you)" end
        parts[#parts + 1] = "vs " .. versus
        local value = valueText(entry)
        if value then parts[#parts + 1] = value end
    end
    if entry.equipped then parts[#parts + 1] = "|cff66ccffequipped " .. entry.equipped:sub(6, 16) .. "|r" end
    return table.concat(parts, "  -  ")
end

function page:Row(index)
    local row = self.rows[index]
    if row then return row end
    local content = self.content
    row = CreateFrame("Button", nil, content)
    row:SetHeight(ROW_HEIGHT)
    row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -(index - 1) * (ROW_HEIGHT + 2))
    row:SetPoint("RIGHT", content, "RIGHT", -4, 0)
    row.bg = row:CreateTexture(nil, "BACKGROUND")
    row.bg:SetAllPoints()
    row.mark = row:CreateTexture(nil, "ARTWORK")
    row.mark:SetPoint("TOPLEFT")
    row.mark:SetPoint("BOTTOMLEFT")
    row.mark:SetWidth(3)
    local hover = row:CreateTexture(nil, "HIGHLIGHT")
    hover:SetAllPoints()
    hover:SetColorTexture(1, 1, 1, 0.06)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(ICON, ICON)
    row.icon:SetPoint("LEFT", 8, 0)
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    row.verdict = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.verdict:SetPoint("TOPRIGHT", -6, -5)
    row.verdict:SetJustifyH("RIGHT")
    row.title = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    row.title:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, 0)
    row.title:SetPoint("RIGHT", row.verdict, "LEFT", -6, 0)
    row.title:SetJustifyH("LEFT")
    row.title:SetWordWrap(false)
    row.detail = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.detail:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -3)
    row.detail:SetPoint("RIGHT", row, "RIGHT", -6, 0)
    row.detail:SetJustifyH("LEFT")
    row.detail:SetWordWrap(false)
    addon.PanelWidgets:PaintText(row.detail, "note")
    row:SetScript("OnEnter", function(self)
        local entry = self.entry
        if not entry then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if entry.item and C_Item.GetItemInfo(entry.item) then GameTooltip:SetHyperlink(entry.item) else GameTooltip:SetText(entry.name or "?") end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Loot History", 0.4, 0.8, 1)
        GameTooltip:AddDoubleLine("Looted", entry.when or "?", 0.8, 0.8, 0.8, 1, 1, 1)
        GameTooltip:AddDoubleLine("Where", whereText(entry) .. (entry.subzone and entry.subzone ~= "" and (" / " .. entry.subzone) or ""),
            0.8, 0.8, 0.8, 1, 1, 1)
        GameTooltip:AddDoubleLine("Said then", verdictText(entry), 0.8, 0.8, 0.8, 1, 1, 1)
        if entry.spec then GameTooltip:AddDoubleLine("For", entry.spec .. " (level " .. tostring(entry.level or "?") .. ")", 0.8, 0.8, 0.8, 1, 1, 1) end
        if entry.reason then GameTooltip:AddLine(entry.reason, 1, 0.82, 0, true) end
        GameTooltip:AddDoubleLine("Equipped", entry.equipped or "no", 0.8, 0.8, 0.8, 1, 1, 1)
        local disagreement = addon.LootHistory:Disagreement(entry)
        if disagreement then
            local color = COLORS[disagreement]
            GameTooltip:AddLine(LABELS[disagreement], color[1], color[2], color[3], true)
        end
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function() GameTooltip:Hide() end)
    self.rows[index] = row
    return row
end

function page:Fill(row, entry)
    row.entry = entry
    local getIcon = C_Item.GetItemIconByID or GetItemIcon
    local icon = entry.itemID and getIcon and getIcon(entry.itemID)
    row.icon:SetTexture(icon or "Interface\\Icons\\INV_Misc_QuestionMark")
    local quality = entry.quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[entry.quality]
    local name = quality and hex(quality.r, quality.g, quality.b) .. (entry.name or "?") .. "|r" or (entry.name or "?")
    row.title:SetText("|cff999999" .. (entry.when or ""):sub(6, 16) .. "|r  " .. name)
    row.verdict:SetText(verdictText(entry))
    row.detail:SetText(detailText(entry))
    local disagreement = addon.LootHistory:Disagreement(entry)
    local color = disagreement and COLORS[disagreement]
    if color then
        row.bg:SetColorTexture(color[1], color[2], color[3], 0.16)
        row.mark:SetColorTexture(color[1], color[2], color[3], 1)
        row.mark:Show()
    else
        row.bg:SetColorTexture(1, 1, 1, 0.03)
        row.mark:Hide()
    end
    row:Show()
end

function page:Create(parent, panel)
    local widgets = addon.PanelWidgets
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetAllPoints()
    self.frame = frame
    local line = widgets:Section(frame, "Loot History")
    self.summary = widgets:Note(frame, "", line, 6)
    self.summary:SetWordWrap(true)
    self.legend = widgets:Note(frame, hex(unpack(COLORS.unworn)) .. "Orange|r: said upgrade, not equipped.   "
        .. hex(unpack(COLORS.worn)) .. "Red|r: said no, but you equipped it.   "
        .. hex(unpack(COLORS.unjudged)) .. "Yellow|r: could not judge, you equipped it.", self.summary, 4)
    self.legend:SetWordWrap(true)
    local scroll = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", self.legend, "BOTTOMLEFT", 0, -10)
    scroll:SetPoint("BOTTOMRIGHT", -22, 0)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize((panel and panel.contentWidth or 358) - 24, 10)
    scroll:SetScrollChild(content)
    scroll:SetScript("OnSizeChanged", function(_, width) content:SetWidth(math.max(width, 10)) end)
    self.scroll, self.content = scroll, content
    self.empty = content:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    self.empty:SetPoint("TOPLEFT", 4, -4)
    self.empty:SetPoint("RIGHT", content, "RIGHT", -8, 0)
    self.empty:SetJustifyH("LEFT")
    self.empty:SetWordWrap(true)
    widgets:PaintText(self.empty, "note")
    self.empty:SetText("Nothing yet. Every weapon or armor piece you loot from now on is listed here, "
        .. "with what GearVerdict said about it at that moment.")
    return frame
end

function page:Update()
    if not self.frame or not GearVerdictDB then return end
    local entries = addon.LootHistory:Entries()
    local count, review = #entries, 0
    for _, entry in ipairs(entries) do
        if addon.LootHistory:Disagreement(entry) then review = review + 1 end
    end
    self.summary:SetText(count .. " items (newest first, the last " .. addon.LootHistory.MAX .. " are kept). "
        .. review .. " to review: GearVerdict and you did not agree. Hover a line for details.")
    self.empty:SetShown(count == 0)
    for index = 1, count do self:Fill(self:Row(index), entries[count - index + 1]) end
    for index = count + 1, #self.rows do
        self.rows[index].entry = nil
        self.rows[index]:Hide()
    end
    self.content:SetHeight(math.max(count * (ROW_HEIGHT + 2), 10))
end
