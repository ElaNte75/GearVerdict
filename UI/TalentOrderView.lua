local _, addon = ...
local view = {}
addon.TalentOrderView = view

-- The Talent Order list (user request 2026-11-30): opened by the "Talent Order" button of the Talents page
-- (UI/TalentView.lua), for players who place their talents themselves. One numbered row per point of the chosen
-- build, in its order (Builds:PointSteps, the same order Auto Talents follows): number, talent, tree, rank.
-- Points the player already has: grey with a tick. The next point to place: highlighted. Points above the player's
-- level: dimmed. Works for every class and build that has a point order. It is part of the Control Panel (a child of
-- it): glued to its right edge, same height, same size and layer; dragging it moves the Control Panel; it closes
-- when the Talents page is left or the panel closes.

local WIDTH = 420
local GLUE = 6   -- gap between the Control Panel and this list
local MARGIN, HEADER, FOOTER = 16, 66, 48
local ROW = 22
local READY = "Interface\\RaidFrame\\ReadyCheck-Ready"

local function rankOf(read, step)
    if not read then return 0 end
    if step.spellID and read.bySpell[step.spellID] ~= nil then return read.bySpell[step.spellID] end
    return step.talent and read.ranks[step.talent:lower()] or 0
end

function view:Create(panelFrame)
    local widgets = addon.PanelWidgets
    local frame = CreateFrame("Frame", "GearVerdictTalentOrderWindow", panelFrame)
    frame:EnableMouse(true)
    -- Not movable on its own (user request 2026-11-30); dragging it moves the Control Panel, and this list with it.
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function() addon.ControlPanel:StartMoving() end)
    frame:SetScript("OnDragStop", function() addon.ControlPanel:StopMoving() end)
    frame:SetWidth(WIDTH)
    frame:SetPoint("TOPLEFT", panelFrame, "TOPRIGHT", GLUE, 0)
    frame:SetPoint("BOTTOMLEFT", panelFrame, "BOTTOMRIGHT", GLUE, 0)
    -- While it is open the panel keeps it on screen too (the panel's screen clamp reaches over the list).
    frame:SetScript("OnShow", function() panelFrame:SetClampRectInsets(0, -(WIDTH + GLUE), 0, 0) end)
    frame:SetScript("OnHide", function() panelFrame:SetClampRectInsets(0, 0, 0, 0) end)
    widgets:Background(frame, "frameBg")
    widgets:Border(frame)
    self.frame = frame

    self.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    self.title:SetPoint("TOPLEFT", MARGIN, -16)
    self.title:SetPoint("RIGHT", frame, "RIGHT", -MARGIN, 0)
    self.title:SetJustifyH("LEFT")
    self.title:SetWordWrap(false)
    self.note = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    self.note:SetPoint("TOPLEFT", self.title, "BOTTOMLEFT", 0, -8)
    self.note:SetPoint("RIGHT", frame, "RIGHT", -MARGIN, 0)
    self.note:SetJustifyH("LEFT")
    self.note:SetJustifyV("TOP")
    self.note:SetHeight(26)
    widgets:PaintText(self.note, "note")

    local footer = CreateFrame("Frame", nil, frame)
    footer:SetPoint("BOTTOMLEFT")
    footer:SetPoint("BOTTOMRIGHT")
    footer:SetHeight(FOOTER)
    widgets:Background(footer, "footerBg")
    local footerLine = footer:CreateTexture(nil, "BORDER")
    footerLine:SetHeight(1)
    footerLine:SetPoint("TOPLEFT")
    footerLine:SetPoint("TOPRIGHT")
    widgets:Fill(footerLine, "divider")
    local close = widgets:Button(footer, "Close", 90, function() self:Close() end)
    close:SetPoint("RIGHT", -16, 0)

    local scroll = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", MARGIN - 6, -HEADER)
    scroll:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -30, FOOTER + 8)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(WIDTH - 2 * MARGIN - 20, 10)
    scroll:SetScrollChild(content)
    self.scroll, self.content, self.rows = scroll, content, {}

    frame:Hide()
    return frame
end

local function row(self, index)
    local line = self.rows[index]
    if line then return line end
    line = CreateFrame("Frame", nil, self.content)
    line:SetHeight(ROW)
    line:SetPoint("TOPLEFT", 0, -(index - 1) * ROW)
    line:SetPoint("RIGHT", self.content, "RIGHT", 0, 0)
    line.bg = line:CreateTexture(nil, "BACKGROUND")
    line.bg:SetAllPoints()
    line.number = line:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    line.number:SetPoint("LEFT", 2, 0)
    line.number:SetWidth(28)
    line.number:SetJustifyH("RIGHT")
    line.icon = line:CreateTexture(nil, "ARTWORK")
    line.icon:SetSize(16, 16)
    line.icon:SetPoint("LEFT", 36, 0)
    line.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    line.talent = line:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    line.talent:SetPoint("LEFT", line.icon, "RIGHT", 6, 0)
    line.talent:SetWidth(160)
    line.talent:SetJustifyH("LEFT")
    line.talent:SetWordWrap(false)
    line.tree = line:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    line.tree:SetPoint("LEFT", line.talent, "RIGHT", 6, 0)
    line.tree:SetWidth(96)
    line.tree:SetJustifyH("LEFT")
    line.tree:SetWordWrap(false)
    line.rank = line:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    line.rank:SetPoint("LEFT", line.tree, "RIGHT", 4, 0)
    line.rank:SetWidth(32)
    line.rank:SetJustifyH("RIGHT")
    line.mark = line:CreateTexture(nil, "OVERLAY")
    line.mark:SetSize(14, 14)
    line.mark:SetPoint("LEFT", line.rank, "RIGHT", 6, 0)
    line.mark:SetTexture(READY)
    line:EnableMouse(true)
    line:SetScript("OnEnter", function(owner)
        if not owner.spellID then return end
        GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
        if not pcall(GameTooltip.SetSpellByID, GameTooltip, owner.spellID) or GameTooltip:NumLines() == 0 then
            GameTooltip:SetText(owner.talentName or "?", 1, 1, 1)
        end
        GameTooltip:Show()
    end)
    line:SetScript("OnLeave", function() GameTooltip:Hide() end)
    self.rows[index] = line
    return line
end

local function paint(fontString, r, g, b) fontString:SetTextColor(r, g, b) end

function view:Update()
    if not self:IsShown() then return end
    local widgets, builds, advisor = addon.PanelWidgets, addon.Builds, addon.TalentAdvisor
    local build = builds and builds:Chosen()
    local steps = build and builds:PointSteps(build)
    for _, line in ipairs(self.rows) do line:Hide() end
    if not steps then
        self.title:SetText("Talent Order")
        self.note:SetText(build and "This build's guide gives no point order: place its talents yourself."
            or "Choose a specialization and a variant first.")
        self.content:SetHeight(10)
        return
    end
    self.title:SetText(widgets:ClassText(builds:DisplayName(build)))
    local read = advisor and advisor:Read()
    local level = UnitLevel("player") or 0
    local nextIndex, done = nil, 0
    for index, step in ipairs(steps) do
        local line = row(self, index)
        local have = rankOf(read, step) >= (step.rank or 1)
        local later = step.level and step.level > level
        if have then done = done + 1 end
        local isNext = not have and not nextIndex
        if isNext then nextIndex = index end
        local talent = addon.TalentBuilds.talents[step.spellID]
        local name = step.talent or (talent and talent[1]) or "?"
        line.spellID, line.talentName = step.spellID, name
        line.number:SetText(index .. ".")
        line.icon:SetTexture(addon.TalentLayout:SpellIcon(step.spellID))
        line.talent:SetText(name)
        line.tree:SetText(advisor and advisor:TreeName(step.tree) or tostring(step.tree or ""))
        line.rank:SetText(("%d/%d"):format(step.rank or 1, step.max or 1))
        line.mark:SetShown(have)
        if isNext then
            line.bg:SetColorTexture(1, 0.82, 0, 0.22)
        elseif index % 2 == 0 then
            line.bg:SetColorTexture(1, 1, 1, 0.04)
        else
            line.bg:SetColorTexture(0, 0, 0, 0)
        end
        local r, g, b = 1, 1, 1
        if have then r, g, b = 0.5, 0.5, 0.5
        elseif isNext then r, g, b = 1, 0.82, 0
        elseif later then r, g, b = 0.65, 0.65, 0.65 end
        for _, text in ipairs({ line.number, line.talent, line.rank }) do paint(text, r, g, b) end
        paint(line.tree, r * 0.85, g * 0.85, b * 0.85)
        line.icon:SetDesaturated(have)
        line.icon:SetAlpha(have and 0.6 or 1)
        line:Show()
    end
    self.content:SetHeight(#steps * ROW)
    self.nextIndex = nextIndex
    local unspent = read and read.unspent
    local text = ("You have %d of %d points."):format(done, #steps)
    if nextIndex then text = text .. (" Next: |cffffd100point %d|r (highlighted)."):format(nextIndex) end
    if unspent then text = text .. (" Points to spend now: %d."):format(unspent) end
    self.note:SetText(text .. " Ticked: you have it. Dim: above your level.")
end

-- Scroll so the next point is near the top.
function view:ScrollToNext()
    if not self.scroll or not self.nextIndex then return end
    local range = self.scroll:GetVerticalScrollRange() or 0
    self.scroll:SetVerticalScroll(math.max(0, math.min(range, (self.nextIndex - 3) * ROW)))
end

function view:Open()
    local panelFrame = addon.ControlPanel and addon.ControlPanel.frame
    if not panelFrame or not panelFrame:IsShown() then return end
    if not self.frame then self:Create(panelFrame) end
    self.frame:Show()
    addon.WindowLayers:BringFront(panelFrame)
    self:Update()
    C_Timer.After(0, function() self:ScrollToNext() end)
end

function view:Close()
    if self.frame then self.frame:Hide() end
end

function view:Toggle()
    if self:IsShown() then self:Close() else self:Open() end
end

function view:IsShown()
    return self.frame ~= nil and self.frame:IsShown()
end
