local _, addon = ...
local picker = {}
addon.BuildPicker = picker

-- The build choice of the Specialization page (replaces the three specialization tick boxes, see Data/TalentBuilds.lua),
-- in two steps (2026-11-21): first the specialization (gear is always judged with its weights), then a variant of it
-- (Classic = the leveling guide, or one of the guide page's builds). Below: the Defense/Offense meter (Protection
-- builds), the weapon setup and a short description. (The talent-points bar was removed at the user's request.)
-- Talent placement (Place talents / Auto) lives on the Leveling page.

local ROW_HEIGHT = 22
local LABEL_WIDTH = 78
local BUTTON_GAP = 10
-- The Specialization drop-down is narrow (spec names are short), the Variant one gets the rest (user request
-- 2026-11-26: variant names are long and did not fit). The talent trees live on their own Talents page
-- (2026-11-30); the "Talent Setup" button at the right of the Variant goes there, so nobody stays here not knowing
-- what to do next (user request 2026-11-30).
local SPEC_WIDTH = 170   -- wider since the window grew (user request 2026-11-30)
local SETUP_WIDTH = 110
local function variantWidth()
    local width = addon.ControlPanel and addon.ControlPanel.contentWidth or 452
    return width - 8 - 2 * BUTTON_GAP - SPEC_WIDTH - SETUP_WIDTH
end

-- Defense <-> Offense meter (user request 2026-11-21) for every build except healers: the share of the build's talent
-- points in the defensive tree against the others, from the guide's own points (Builds:DefenseShare). Pure damage
-- builds show "Offense 100%". Its row is always reserved, so nothing below moves; for healers it stays empty.
function picker:BuildMeter(frame, anchor, gap)
    local widgets = addon.PanelWidgets
    -- Exactly as wide as the two drop-downs; the labels keep a fixed width, so "Offense 100%" stays inside.
    local total = SPEC_WIDTH + variantWidth() + BUTTON_GAP
    self.barWidth = total - 2 * (LABEL_WIDTH + 6)
    local row = CreateFrame("Frame", nil, frame)
    row:SetSize(total, 14)
    row:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -gap)
    local left = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    left:SetPoint("LEFT", 0, 0)
    left:SetWidth(LABEL_WIDTH)
    left:SetJustifyH("LEFT")
    widgets:PaintText(left, "note")
    local bar = CreateFrame("Frame", nil, row)
    bar:SetSize(self.barWidth, 6)
    bar:SetPoint("LEFT", row, "LEFT", LABEL_WIDTH + 6, 0)
    local track = bar:CreateTexture(nil, "ARTWORK")
    track:SetAllPoints()
    widgets:Fill(track, "sectionLine")
    -- The marker slides between Defense (left) and Offense (right), in the class color like the talent bar.
    local marker = bar:CreateTexture(nil, "ARTWORK", nil, 2)
    marker:SetSize(8, 14)
    local right = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    right:SetPoint("RIGHT", row, "RIGHT", 0, 0)
    right:SetWidth(LABEL_WIDTH)
    right:SetJustifyH("RIGHT")
    widgets:PaintText(right, "note")
    self.meter = { row = row, left = left, right = right, bar = bar, marker = marker }
    widgets:Tooltip(row, "Defense and offense", function()
        local share, points, total, tree = addon.Builds:DefenseShare(addon.Builds:Chosen())
        if not share then return nil end
        if not tree or points == 0 then
            return "A pure damage build: none of its " .. total .. " talent points are in a defensive tree."
        end
        return points .. " of " .. total .. " talent points are in the " .. tree .. " tree (defense); the other "
            .. (total - points) .. " are in the damage trees (offense). Counted from the guide's build."
    end)
    return row
end

-- "3 / 31 / 17" (the variant's talent points per tree) next to the "Variant" title, with the tree names
-- in its tooltip.
function picker:CreatePoints(frame, title)
    local widgets = addon.PanelWidgets
    local holder = CreateFrame("Frame", nil, frame)
    holder:SetPoint("LEFT", title, "RIGHT", 10, 0)
    holder:SetSize(90, 14)
    self.points = holder:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    self.points:SetPoint("LEFT", 0, 0)
    widgets:PaintText(self.points, "note")
    widgets:Tooltip(holder, "Talent points", function()
        local build = addon.Builds:Chosen()
        return build and build.trees and addon.Builds:TreesText(build) or nil
    end)
end

function picker:ShowPoints(build)
    if not self.points then return end
    local trees = build and build.trees
    self.points:SetText(trees and (trees[1] .. " / " .. trees[2] .. " / " .. trees[3]) or "")
end

function picker:ShowMeter(build)
    local meter = self.meter
    local share = build and addon.Builds:DefenseShare(build)
    meter.left:SetShown(share ~= nil)
    meter.right:SetShown(share ~= nil)
    meter.bar:SetShown(share ~= nil)
    if not share then return end
    local defense = math.floor(share * 100 + 0.5)
    meter.left:SetText(("Defense %d%%"):format(defense))
    meter.right:SetText(("Offense %d%%"):format(100 - defense))
    local r, g, b = addon.PanelWidgets:ClassColor()
    meter.marker:SetColorTexture(r, g, b, 1)
    meter.marker:ClearAllPoints()
    meter.marker:SetPoint("CENTER", meter.bar, "LEFT", self.barWidth * (1 - share), 0)
end

function picker:ShowBuild(build)
    if not self.frame then return end
    self:ShowMeter(build)
    self:ShowPoints(build)
    if not build then
        self.weapons:SetText("")
        self.description:SetText("Choose a specialization above to get gear recommendations and talent hints.")
        return
    end
    -- Weapons: only what to hold, in plain words; the guide's details (speed, named weapons) go in the description.
    local setup, detail = addon.Builds:WeaponSetup(build)
    self.weapons:SetText("Weapons: " .. setup)
    local description = build.description or ""
    if detail then description = description .. " Weapon: " .. detail .. "." end
    local keys = addon.Builds:KeyNames(build, 5)
    if #keys > 0 then description = description .. " Key talents: " .. table.concat(keys, ", ") .. "." end
    if addon.Builds:NoOrder(build) then
        description = description .. (description ~= "" and " " or "") .. "The guide gives only where the points "
            .. "end up at level 60, not their order: Talent Order and talent suggestions are off for this variant."
    end
    if build.classic then
        local source = addon.TalentAdvisor:SourceText(build.spec)
        if source then description = description .. (description ~= "" and " " or "") .. source end
    end
    -- Where the build comes from, at the end (user request 2026-11-26).
    local source = addon.Builds:SourceText(build)
    if source then description = description .. (description ~= "" and " " or "") .. source end
    self.description:SetText(description)
end

-- Level 60 notice (agreed with the user 2026-12-08): the variants open at 60 (Builds:VariantsOpen); once per
-- character a message says so and offers to open the Specialization page.
StaticPopupDialogs.GEARVERDICT_VARIANTS_OPEN = {
    text = "%s",
    button1 = "Choose now",
    button2 = "Later",
    OnAccept = function()
        if addon.ControlPanel then addon.ControlPanel:Toggle("spec") end
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

local levelEvents = CreateFrame("Frame")
levelEvents:RegisterEvent("PLAYER_LEVEL_UP")
levelEvents:SetScript("OnEvent", function(_, _, level)
    local text = GearVerdictDB and addon.Builds and addon.Builds:LevelNotice(level)
    if not text then return end
    StaticPopup_Show("GEARVERDICT_VARIANTS_OPEN", text)
    -- The choice may have changed (Cat or Bear picked); show it once the game reports the new level.
    if C_Timer and addon.ControlPanel then C_Timer.After(2, function() addon.ControlPanel:Update() end) end
end)

function picker:Select(id)
    addon.Builds:Choose(id)
    self:Changed()
end

function picker:SelectSpec(specID)
    addon.Builds:ChooseSpec(specID)
    self:Changed()
end

function picker:Changed()
    self.specPopup:Hide()
    self.variantPopup:Hide()
    if addon.PanelSpecPage then addon.PanelSpecPage:Update() end
    if addon.PanelLevelingPage then addon.PanelLevelingPage:Update() end
    addon:Refresh()
end

-- A drop-down list under `button`; rows are filled on every open (Fill), so the variant list follows the spec.
function picker:Popup(frame, button, width)
    local widgets = addon.PanelWidgets
    local popup = CreateFrame("Frame", nil, frame)
    popup:SetFrameStrata("DIALOG")
    popup:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 0, -2)
    popup:EnableMouse(true)
    local bg = popup:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    widgets:Fill(bg, "contentBg")
    widgets:Border(popup, 0)
    popup.rows = {}
    -- entries: { text, onClick, build (shown in the details while the mouse is over the row) }
    function popup.Fill(_, entries)
        for index, entry in ipairs(entries) do
            local row = popup.rows[index]
            if not row then
                row = widgets:Button(popup, "", width - 6, function(self) self.entry.onClick() end)
                row:SetPoint("TOPLEFT", 3, -3 - (index - 1) * ROW_HEIGHT)
                row:SetHeight(ROW_HEIGHT - 1)
                -- Smaller letters inside the list so long variant names fit (user request 2026-11-26); the
                -- buttons above keep the normal size.
                row:GetFontString():SetFontObject(GameFontNormalSmall)
                row:Repaint() -- the font object brings its own color; put the theme's back
                row:HookScript("OnEnter", function(self)
                    if self.entry.build ~= nil then picker:ShowBuild(self.entry.build or nil) end
                    -- The full variant name, for names longer than the row.
                    if self.entry.build then
                        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                        GameTooltip:SetText(self.entry.text, 1, 1, 1, 1, true)
                        local names = addon.Builds:SourceNames(self.entry.build)
                        if #names > 0 then
                            GameTooltip:AddLine("Source: " .. table.concat(names, " and "), 0.7, 0.7, 0.7)
                        end
                        GameTooltip:Show()
                    end
                end)
                row:HookScript("OnLeave", function()
                    picker:ShowBuild(addon.Builds:Chosen())
                    GameTooltip:Hide()
                end)
                popup.rows[index] = row
            end
            row.entry = entry
            row:SetText(entry.text)
            row:Show()
        end
        for index = #entries + 1, #popup.rows do popup.rows[index]:Hide() end
        popup:SetSize(width, ROW_HEIGHT * #entries + 6)
    end
    popup:Hide()
    return popup
end

function picker:OpenSpecs()
    local entries = {}
    for _, spec in ipairs(addon.Builds:Specs()) do
        local id = spec.id
        entries[#entries + 1] = { text = spec.name, onClick = function() self:SelectSpec(id) end }
    end
    entries[#entries + 1] = { text = "None (no recommendations)", onClick = function() self:SelectSpec(nil) end, build = false }
    self.variantPopup:Hide()
    self.specPopup:Fill(entries)
    self.specPopup:SetShown(not self.specPopup:IsShown())
end

-- Below level 60 the list holds the leveling guides the player can follow (TalentAdvisor:Guides: Icy Veins, and
-- Wowhead only for players who had picked it before).
function picker:LevelingGuideEntries(build)
    local entries, advisor = {}, addon.TalentAdvisor
    for _, key in ipairs(advisor and advisor:Guides() or {}) do
        entries[#entries + 1] = { text = advisor:GuideLabel(key), build = build, onClick = function()
            advisor:SetGuide(key)
            self:Changed()
        end }
    end
    return entries
end

function picker:OpenVariants()
    local spec = addon.Builds:SpecOf(addon.Builds:Chosen())
    if not spec then return end
    if not addon.Builds:VariantsOpen() then
        self.specPopup:Hide()
        self.variantPopup:Fill(self:LevelingGuideEntries(addon.Builds:Chosen()))
        self.variantPopup:SetShown(not self.variantPopup:IsShown())
        return
    end
    local entries = {}
    for _, build in ipairs(addon.Builds:ForSpec(spec)) do
        local id = build.id
        entries[#entries + 1] = { text = addon.Builds:VariantName(build), onClick = function() self:Select(id) end, build = build }
    end
    self.specPopup:Hide()
    self.variantPopup:Fill(entries)
    self.variantPopup:SetShown(not self.variantPopup:IsShown())
end

-- Creates the picker under `anchor`; returns the last region so the page can continue below it.
function picker:Create(frame, anchor, gap)
    local widgets = addon.PanelWidgets
    self.frame = frame
    self.specLabel = widgets:Note(frame, "Specialization", anchor, gap)
    self.specButton = widgets:Button(frame, "", SPEC_WIDTH, function() self:OpenSpecs() end)
    self.specButton:SetPoint("TOPLEFT", self.specLabel, "BOTTOMLEFT", 0, -4)
    self.specButton:SetHeight(28)
    self.variantButton = widgets:Button(frame, "", variantWidth(), function() self:OpenVariants() end)
    self.variantButton:SetPoint("LEFT", self.specButton, "RIGHT", BUTTON_GAP, 0)
    self.variantButton:SetHeight(28)
    self.setupButton = widgets:Button(frame, "Talent Setup", SETUP_WIDTH, function()
        self.specPopup:Hide()
        self.variantPopup:Hide()
        if addon.ControlPanel then addon.ControlPanel:Select("talents") end
    end)
    self.setupButton:SetPoint("LEFT", self.variantButton, "RIGHT", BUTTON_GAP, 0)
    self.setupButton:SetHeight(28)
    widgets:Tooltip(self.setupButton, "Talent Setup", "Opens the Talents page: the talent trees of this variant at "
        .. "level 60, Auto Talents to place your points, and the Talent Order list.")
    self.variantLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    self.variantLabel:SetPoint("BOTTOMLEFT", self.variantButton, "TOPLEFT", 0, 4)
    self.variantLabel:SetText("Variant")
    widgets:PaintText(self.variantLabel, "note")
    self.specPopup = self:Popup(frame, self.specButton, SPEC_WIDTH + 60)
    self.variantPopup = self:Popup(frame, self.variantButton, variantWidth())
    widgets:Tooltip(self.specButton, "Specialization", "The role you play. Gear is always compared with the stat "
        .. "weights of this specialization.")
    -- The tooltip title is the variant's full name (user request 2026-11-26: long names did not fit anywhere).
    self.variantButton:HookScript("OnEnter", function(button)
        local build = addon.Builds:Chosen()
        GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
        GameTooltip:SetText(build and addon.Builds:VariantName(build) or "Variant", 1, 1, 1, 1, true)
        if addon.Builds:VariantsOpen() then
            GameTooltip:AddLine("Which build of this specialization you follow: Leveling (the leveling guide's talent "
                .. "order) or, at any level, one of the guide page's level 60 builds. The level-up hint follows its "
                .. "talents.", nil, nil, nil, true)
        else
            GameTooltip:AddLine("Below level 60 you follow the leveling guide. At 60 you can choose the style you "
                .. "want to play here: raid, dungeon, open world, hybrid or PvP.", nil, nil, nil, true)
        end
        GameTooltip:Show()
    end)
    self.variantButton:HookScript("OnLeave", function() GameTooltip:Hide() end)
    local meter = self:BuildMeter(frame, self.specButton, 14)
    self.weapons = widgets:Note(frame, "", meter, 10)
    self.weapons:SetWordWrap(false)
    -- Normal size (the large font pushed everything below it down); gold when the guide names weapons.
    self.weapons:SetFontObject(GameFontNormal)
    widgets:PaintText(self.weapons, "title")
    self.description = widgets:Note(frame, "", self.weapons, 10)
    self.description:SetWordWrap(true)
    self.description:SetHeight(62)
    return self.description
end

function picker:Update()
    if not self.frame then return end
    local build = addon.Builds:Chosen()
    local spec = addon.Builds:SpecOf(build)
    self.specButton:SetText(spec and (addon.Builds:SpecName(spec) or "?") or "Choose")
    self.variantButton:SetText(build and addon.Builds:VariantName(build) or "-")
    -- Below level 60 only the leveling guides can be picked (LevelingGuideEntries).
    local choices = addon.Builds:VariantsOpen() and #addon.Builds:ForSpec(spec) or #self:LevelingGuideEntries(build)
    self.variantButton:SetEnabled(build ~= nil and choices > 1)
    self.setupButton:SetEnabled(build ~= nil)
    self.specPopup:Hide()
    self.variantPopup:Hide()
    self:ShowBuild(build)
end
