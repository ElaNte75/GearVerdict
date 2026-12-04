local _, addon = ...
local panel = {}
addon.ControlPanel = panel

-- The single GearVerdict window: header, left menu, one page at a time, footer with a note and Close.
-- Each page lives in its own module with :Create(parent, panel) returning its frame, and :Update().
-- Window behavior (options): windowPosition, lockWindow, hideInCombat, reopenAfterCombat.

local WIDTH, HEIGHT = 660, 570
local SIDEBAR, HEADER, FOOTER, PADDING = 172, 60, 48, 18
local LOGO = "Interface\\AddOns\\GearVerdict\\Media\\icon.tga"
local ICONS = "Interface\\Icons\\"
panel.contentWidth = WIDTH - SIDEBAR - 2 * PADDING

-- Menu order (2026-12-04, user request): three groups, from what is used most to what is set once.
-- Your game (spec, talents, leveling, loot) / how GearVerdict judges and looks / information.
-- groupStart = a thin line and a little space above this entry.
panel.pages = {
    { key = "spec", icon = "class", label = "Specialization", module = "PanelSpecPage",
      note = "Choose the specialization GearVerdict compares gear for." },
    -- The talent trees of the chosen variant (2026-11-30, before that a window of its own).
    { key = "talents", icon = "Ability_Marksmanship", label = "Talents", module = "TalentView",
      note = "The talent trees of your variant at level 60, and placing its points." },
    { key = "leveling", icon = "INV_Misc_Book_09", label = "Leveling", module = "PanelLevelingPage",
      note = "Help while leveling: which talent to take next." },
    -- Every equippable item looted, with what GearVerdict said then (2026-12-04).
    { key = "lootHistory", icon = "INV_Box_01", label = "Loot History", module = "PanelLootHistoryPage",
      note = "What you looted, what GearVerdict said, and what you equipped." },
    { key = "weights", icon = "INV_Misc_Note_01", label = "Custom Weights", module = "PanelWeightsPage",
      note = "How much each stat is worth for your specialization.", groupStart = true },
    { key = "options", icon = "INV_Misc_Spyglass_02", label = "Options", module = "PanelOptionsPage",
      note = "How upgrades look in your bags and in tooltips." },
    { key = "interface", icon = "INV_Misc_Gear_01", label = "Interface", module = "PanelInterfacePage",
      note = "Colors of this window and how it behaves." },
    { key = "facts", icon = "INV_Misc_QuestionMark", label = "Facts", module = "PanelFactsPage",
      note = "What GearVerdict does, what it does not do, and what is planned.", groupStart = true },
}

local function options() return GearVerdictDB.options end

local function line(frame, width, height)
    local texture = frame:CreateTexture(nil, "BORDER")
    texture:SetSize(width, height)
    addon.PanelWidgets:Fill(texture, "divider")
    return texture
end

-- The page icon; "class" = the player's class emblem (round, from the game's class icons).
local function setIcon(texture, icon)
    local _, classFile = UnitClass("player")
    local coords = icon == "class" and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[classFile]
    if coords then
        texture:SetTexture("Interface\\TargetingFrame\\UI-Classes-Circles")
        texture:SetTexCoord(coords[1], coords[2], coords[3], coords[4])
    else
        texture:SetTexture(ICONS .. (icon ~= "class" and icon or "INV_Misc_Book_11"))
        texture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
end

local function navButton(parent, label, icon)
    local widgets = addon.PanelWidgets
    local button = CreateFrame("Button", nil, parent)
    button:SetHeight(30)
    button.bg = button:CreateTexture(nil, "BACKGROUND")
    button.bg:SetAllPoints()
    local highlight = button:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetAllPoints()
    widgets:Fill(highlight, "navHighlightBg")
    button.bar = button:CreateTexture(nil, "ARTWORK")
    button.bar:SetPoint("TOPLEFT")
    button.bar:SetPoint("BOTTOMLEFT")
    button.bar:SetWidth(3)
    button.icon = button:CreateTexture(nil, "ARTWORK")
    button.icon:SetSize(18, 18)
    button.icon:SetPoint("LEFT", 11, 0)
    setIcon(button.icon, icon)
    button.text = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    button.text:SetPoint("LEFT", button.icon, "RIGHT", 8, 0)
    button.text:SetPoint("RIGHT", -4, 0)
    button.text:SetJustifyH("LEFT")
    button.text:SetWordWrap(false)
    button.text:SetText(label)
    function button:SetSelected(selected)
        if selected then
            widgets:Fill(self.bg, "navSelectedBg", true)
            widgets:Fill(self.bar, "checked", true)
        else
            self.bg:SetColorTexture(0, 0, 0, 0)
        end
        self.bar:SetShown(selected)
        self.icon:SetDesaturated(not selected)
        self.icon:SetAlpha(selected and 1 or 0.75)
        self.text:SetTextColor(widgets:Color(selected and "navSelectedText" or "navText"))
    end
    button:SetSelected(false)
    return button
end

function panel:Select(key)
    self.selected = key
    for _, page in ipairs(self.pages) do
        local isSelected = page.key == key
        self.buttons[page.key]:SetSelected(isSelected)
        if self.frames[page.key] then self.frames[page.key]:SetShown(isSelected) end
        if isSelected then self.frame.subtitle:SetText(page.note) end
    end
    self:Update()
end

-- One size for every page (user request 2026-11-30: the window must not grow and shrink between pages). It is
-- chosen once, when the window is built: big enough for the Talents page's trees of the player's class
-- (TalentView:NeededSize, `width` x `height` of page content), never below the old normal size.
local INSET_MARGINS = (PADDING - 2) + (PADDING - 4)
function panel:WindowSize()
    local width, height = WIDTH, HEIGHT
    local needW, needH
    if addon.TalentView then needW, needH = addon.TalentView:NeededSize() end
    if needW and needH then
        width = math.max(width, SIDEBAR + 2 * PADDING + needW)
        height = math.max(height, HEADER + FOOTER + INSET_MARGINS + needH)
    end
    return width, height
end

-- Safety only: should the trees ever need more room than the size chosen at build time, the window grows once
-- (it never shrinks).
function panel:FitPage(width, height)
    if not self.frame then return end
    local currentW, currentH = self.frame:GetSize()
    local needW, needH = SIDEBAR + 2 * PADDING + width, HEADER + FOOTER + INSET_MARGINS + height
    if needW > currentW + 0.5 or needH > currentH + 0.5 then
        self.frame:SetSize(math.max(currentW, needW), math.max(currentH, needH))
    end
end

function panel:ApplyTheme()
    addon.PanelWidgets:ApplyTheme()
    if self.frame then self:Select(self.selected) end
end

function panel:Update()
    if not self.frame or not self.frame:IsShown() then return end
    for _, page in ipairs(self.pages) do
        local module = addon[page.module]
        if page.key == self.selected and module and module.Update then module:Update() end
    end
end

-- Window size (Size slider in the footer): 70% to 150%, default 100%. 100% = what used to be 90% (user request
-- 2026-11-30: the old 90% is the right size), so the window is drawn at BASE_SCALE x the slider's value.
-- Saved values from before are converted once (old 90% -> new 100%), so the window keeps its size.
local BASE_SCALE = 0.9
function panel:Scale()
    local opts = options()
    if not opts.panelScaleRebased then
        local old = tonumber(opts.panelScale)
        if old then opts.panelScale = math.floor(old / BASE_SCALE * 20 + 0.5) / 20 end
        opts.panelScaleRebased = true
    end
    local value = tonumber(opts.panelScale) or 1
    return math.max(0.7, math.min(1.5, value))
end

function panel:ApplyScale()
    if self.frame then self.frame:SetScale(self:Scale() * BASE_SCALE) end
end

function panel:SavePosition()
    local point, _, relativePoint, x, y = self.frame:GetPoint()
    options().windowPosition = { point = point, relativePoint = relativePoint, x = x, y = y }
end

function panel:RestorePosition()
    local position = options().windowPosition
    self.frame:ClearAllPoints()
    if position and position.point then
        self.frame:SetPoint(position.point, UIParent, position.relativePoint or position.point, position.x or 0, position.y or 0)
    else
        self.frame:SetPoint("CENTER")
    end
end

function panel:ResetPosition()
    options().windowPosition = nil
    if self.frame then self:RestorePosition() end
end

function panel:StartMoving()
    if not options().lockWindow then self.frame:StartMoving() end
end

function panel:StopMoving()
    self.frame:StopMovingOrSizing()
    if not options().lockWindow then self:SavePosition() end
end

-- Combat: hide if wanted, and open again afterwards only if it was open and the player wants that.
function panel:CombatStarted()
    if self.frame and self.frame:IsShown() and options().hideInCombat ~= false then
        self.hiddenByCombat = true
        self.frame:Hide()
    end
end

function panel:CombatEnded()
    if self.hiddenByCombat and options().reopenAfterCombat ~= false and self.frame then self.frame:Show() end
    self.hiddenByCombat = false
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_REGEN_DISABLED")
events:RegisterEvent("PLAYER_REGEN_ENABLED")
events:SetScript("OnEvent", function(_, event)
    if not GearVerdictDB or not GearVerdictDB.options then return end
    if event == "PLAYER_REGEN_DISABLED" then panel:CombatStarted() else panel:CombatEnded() end
end)

function panel:Build()
    local widgets = addon.PanelWidgets
    options().debugWindowSize, options().debugSidebarWidth = nil, nil
    local frame = CreateFrame("Frame", "GearVerdictControlPanel", UIParent)
    self.frame = frame
    local width, height = self:WindowSize()
    -- The pages are laid out for this width (they read contentWidth when they are created).
    self.contentWidth = width - SIDEBAR - 2 * PADDING
    frame:SetSize(width, height)
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function() self:StartMoving() end)
    frame:SetScript("OnDragStop", function() self:StopMoving() end)
    frame:SetScript("OnShow", function() self:Update() end)
    frame:SetScript("OnHide", function()
        if addon.WeightTransferDialog then addon.WeightTransferDialog:Hide() end
    end)
    -- Layer and focus shared with the game's talent window (UI/WindowLayers.lua, 2026-11-30).
    -- After every SetScript: SetScript would drop its hooks.
    addon.WindowLayers:Track(frame)
    frame:Hide()
    self:RestorePosition()
    tinsert(UISpecialFrames, "GearVerdictControlPanel")
    widgets:Background(frame, "frameBg")
    widgets:Border(frame)

    local header = CreateFrame("Frame", nil, frame)
    header:SetPoint("TOPLEFT")
    header:SetPoint("TOPRIGHT")
    header:SetHeight(HEADER)
    widgets:Background(header, "headerBg")
    local footer = CreateFrame("Frame", nil, frame)
    footer:SetPoint("BOTTOMLEFT")
    footer:SetPoint("BOTTOMRIGHT")
    footer:SetHeight(FOOTER)
    widgets:Background(footer, "footerBg")
    local sidebar = CreateFrame("Frame", nil, frame)
    sidebar:SetPoint("TOPLEFT", 0, -HEADER)
    sidebar:SetPoint("BOTTOMLEFT", 0, FOOTER)
    sidebar:SetWidth(SIDEBAR)
    widgets:Background(sidebar, "sidebarBg")
    local content = CreateFrame("Frame", nil, frame)
    content:SetPoint("TOPLEFT", sidebar, "TOPRIGHT")
    content:SetPoint("BOTTOMRIGHT", 0, FOOTER)
    widgets:Background(content, "contentBg")
    local headerLine = frame:CreateTexture(nil, "BORDER")
    headerLine:SetHeight(1)
    widgets:Fill(headerLine, "sectionLine")
    headerLine:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT")
    headerLine:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT")
    local footerLine = line(frame, width, 1)
    footerLine:SetPoint("TOPLEFT", footer, "TOPLEFT")
    footerLine:SetPoint("TOPRIGHT", footer, "TOPRIGHT")
    local sidebarLine = line(frame, 1, height - HEADER - FOOTER)
    sidebarLine:SetPoint("TOPRIGHT", sidebar, "TOPRIGHT")
    sidebarLine:SetPoint("BOTTOMRIGHT", sidebar, "BOTTOMRIGHT")

    local logo = header:CreateTexture(nil, "ARTWORK")
    logo:SetSize(38, 38)
    logo:SetPoint("LEFT", 14, 0)
    logo:SetTexture(LOGO)
    local title = header:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -3)
    widgets:PaintText(title, "title")
    title:SetText("GearVerdict")
    local accent = header:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    accent:SetPoint("LEFT", title, "RIGHT", 6, 0)
    widgets:PaintText(accent, "titleAccent")
    accent:SetText("Control Panel")
    frame.subtitle = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    frame.subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -5)
    frame.subtitle:SetPoint("RIGHT", header, "RIGHT", -14, 0)
    frame.subtitle:SetJustifyH("LEFT")
    frame.subtitle:SetWordWrap(false)
    widgets:PaintText(frame.subtitle, "subtitle")
    local version = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    version:SetPoint("TOPRIGHT", -16, -16)
    widgets:PaintText(version, "note")
    version:SetText("v" .. addon.version)

    local close = widgets:Button(footer, "Close", 90, function() frame:Hide() end)
    close:SetPoint("RIGHT", -16, 0)
    -- The note sits at the bottom of the left menu; the footer's left side holds the window's Size slider
    -- (user request 2026-11-26, same slider as the Talents window).
    local sideNote = sidebar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sideNote:SetPoint("BOTTOMLEFT", 14, 12)
    sideNote:SetPoint("RIGHT", sidebar, "RIGHT", -8, 0)
    sideNote:SetJustifyH("LEFT")
    widgets:PaintText(sideNote, "note")
    sideNote:SetText("Changes apply right away.")
    local sizeLabel = footer:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    sizeLabel:SetPoint("LEFT", 18, 0)
    sizeLabel:SetText("Size")
    -- Applied when the mouse lets go (scaling while dragging would move the slider itself).
    self.size = widgets:Slider(footer, 70, 150, 5, 140,
        function() return math.floor(self:Scale() * 100 + 0.5) end,
        function(value) options().panelScale = value / 100 end,
        function(value) return value .. "%" end)
    self.size:SetPoint("LEFT", sizeLabel, "RIGHT", 12, 0)
    self.size:HookScript("OnMouseUp", function() self:ApplyScale() end)
    widgets:Tooltip(self.size, "Size", "How big this window is: 70% to 150%.")
    self.size:Refresh()
    self:ApplyScale()

    local inset = CreateFrame("Frame", nil, content)
    inset:SetPoint("TOPLEFT", PADDING, -PADDING + 2)
    inset:SetPoint("BOTTOMRIGHT", -PADDING, PADDING - 4)
    self.inset = inset
    self.buttons, self.frames = {}, {}
    local previous
    for index, page in ipairs(self.pages) do
        local button = navButton(sidebar, page.label, page.icon)
        if index == 1 then
            button:SetPoint("TOPLEFT", 0, -14)
        elseif page.groupStart then
            -- A thin line between the menu groups.
            local divider = sidebar:CreateTexture(nil, "ARTWORK")
            divider:SetHeight(1)
            divider:SetPoint("TOPLEFT", previous, "BOTTOMLEFT", 12, -7)
            divider:SetPoint("RIGHT", sidebar, "RIGHT", -12, 0)
            widgets:Fill(divider, "divider")
            button:SetPoint("TOPLEFT", previous, "BOTTOMLEFT", 0, -15)
        else
            button:SetPoint("TOPLEFT", previous, "BOTTOMLEFT", 0, -2)
        end
        button:SetPoint("RIGHT", sidebar, "RIGHT", -1, 0)
        button:SetScript("OnClick", function() self:Select(page.key) end)
        self.buttons[page.key], previous = button, button
        local module = addon[page.module]
        if module then
            local pageFrame = module:Create(inset, self)
            pageFrame:Hide()
            self.frames[page.key] = pageFrame
        end
    end
end

function panel:Toggle(key)
    if not self.frame then self:Build() end
    if self.frame:IsShown() and not key then
        self.frame:Hide()
        return
    end
    self.hiddenByCombat = false
    if key or not self.selected then self:Select(key or "spec") end
    self.frame:Show()
end
