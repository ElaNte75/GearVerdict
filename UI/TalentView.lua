local _, addon = ...
local view = {}
addon.TalentView = view

-- The Talents page of the Control Panel (2026-11-30; before that its own window opened by a "Talents" button next to
-- the Specialization and Variant drop-downs). The three talent trees with the points the chosen variant has at
-- level 60. The build's talents: bright, with the finished rank "build/max"; the edge color is the player's progress;
-- the others grey. The mouse over a talent shows the game's tooltip plus the levels its points go in. Below the trees:
-- Auto Talents and Talent Order (the list opens at the side of the Control Panel, UI/TalentOrderView.lua).
-- The Control Panel is built wide enough for the trees at their full size, on every page (NeededSize).
-- The tree layout is the player's own talent tree (Engine/TalentLayout.lua); the points come from the build's
-- order (Builds:PointSteps). Builds without an order show only their totals per tree.

local GAP = 14        -- between the tree boxes
local HEADER = 58     -- title + note above the boxes
local CELL = 46       -- one talent cell (the panel's own Size slider scales it)
local TREE_COLUMNS = 4
local BUTTONS = 38    -- the button row under the trees

function view:Create(parent, panel)
    local widgets = addon.PanelWidgets
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetAllPoints()
    self.frame, self.panel = frame, panel
    self.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    self.title:SetPoint("TOPLEFT", 0, 0)
    self.title:SetPoint("RIGHT", frame, "RIGHT", 0, 0)
    self.title:SetJustifyH("LEFT")
    self.title:SetWordWrap(false)
    self.note = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    self.note:SetPoint("TOPLEFT", self.title, "BOTTOMLEFT", 0, -8)
    self.note:SetPoint("RIGHT", frame, "RIGHT", 0, 0)
    self.note:SetJustifyH("LEFT")
    self.note:SetJustifyV("TOP")
    self.note:SetHeight(26)
    widgets:PaintText(self.note, "note")
    -- User request 2026-11-30: place the remaining points in the build's order, and a numbered list of that order.
    self.order = widgets:Button(frame, "Talent Order", 120, function()
        if addon.TalentOrderView then addon.TalentOrderView:Toggle() end
    end)
    self.order:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
    widgets:Tooltip(self.order, "Talent Order", "A numbered list of where each point of this build goes, in order: "
        .. "tree, talent and rank. Points you already have are ticked; the next one is highlighted. "
        .. "Use it to place your talents yourself.")
    self.auto = widgets:Button(frame, "Auto Talents", 120, function() self:AutoPlace() end)
    self.auto:SetPoint("RIGHT", self.order, "LEFT", -8, 0)
    widgets:Tooltip(self.auto, "Auto Talents", "Puts ALL your unspent talent points into the game's talent window, "
        .. "in the order of this build, and opens it. Points placed earlier but not applied are undone first. It "
        .. "never presses Apply: check the points and press Apply yourself (Reset there undoes them).")
    -- Back to the Specialization page (user request 2026-11-30), the pair of its "Talent Setup" button.
    self.back = widgets:Button(frame, "Specialization", 120, function() panel:Select("spec") end)
    -- In the same row as the other two, at their left: Specialization, Auto Talents, Talent Order.
    self.back:SetPoint("RIGHT", self.auto, "LEFT", -8, 0)
    widgets:Tooltip(self.back, "Specialization", "Back to the Specialization page, to choose another specialization "
        .. "or variant.")
    self.headers, self.icons = {}, {}
    -- Going to another page closes the Talent Order list and forgets the last result. When the whole panel hides
    -- (closed, combat, or closed by the game for a moment, see UI/WindowLayers.lua) the list stays part of it and
    -- comes back with it.
    frame:SetScript("OnHide", function()
        if not (panel.frame and panel.frame:IsShown()) then return end
        self.placeResult = nil
        if addon.TalentOrderView then addon.TalentOrderView:Close() end
    end)
    return frame
end

-- Room the trees of the player's class need (page content, width, height), or nil when the tree cannot be read.
function view:NeededSize()
    local read = addon.TalentLayout and addon.TalentLayout:Read()
    if not read or #read.trees == 0 then return nil end
    local columns = TREE_COLUMNS
    for _, tree in ipairs(read.trees) do columns = math.max(columns, tree.columns) end
    local PAD, TITLE = 6, 22
    local count = #read.trees
    local treeWidth = columns * CELL + 2 * PAD
    return count * treeWidth + GAP * (count - 1), HEADER + TITLE + read.rows * CELL + 2 * PAD + BUTTONS
end

-- Redraw while shown when the player's talents change.
local events = CreateFrame("Frame")
for _, event in ipairs({ "TRAIT_CONFIG_UPDATED", "TRAIT_NODE_CHANGED", "CHARACTER_POINTS_CHANGED", "PLAYER_LEVEL_UP" }) do
    pcall(events.RegisterEvent, events, event)
end
events:SetScript("OnEvent", function()
    if not view:IsShown() or view.pending then return end
    view.pending = true
    C_Timer.After(0.2, function()
        view.pending = nil
        view:Update()
    end)
end)

-- Auto Talents: Engine/TalentPlacer.lua stages the points (never Apply); its result shows on the note line.
function view:AutoPlace()
    if not addon.TalentPlacer then return end
    -- Points placed but not yet applied (e.g. by Auto Talents for another build) are undone first, like the talent
    -- window's Undo, so the new build is placed from a clean tree (user request 2026-11-30). Applied points stay.
    if addon.TalentPlacer:Rollback() then
        C_Timer.After(0.3, function() self:FinishAutoPlace() end)
        return
    end
    self:FinishAutoPlace()
end

function view:FinishAutoPlace()
    local result = addon.TalentPlacer:Run()
    local text = result.text or ""
    if (result.placed or 0) > 0 and result.opened == false then text = text .. " Open the talent window yourself." end
    local color = result.status == "ok" and "ff40e040" or (result.placed or 0) > 0 and "ffffd100" or "ffff4040"
    self.placeResult = ("|c%s%s|r"):format(color, text)
    self:Update()
end

function view:IsShown()
    return self.frame ~= nil and self.frame:IsVisible()
end

-- One box per tree (user request 2026-11-26: the three trees must not look like one): dark fill, thin edge in
-- the theme's line color, the tree name and its points on top.
local PAD, TITLE = 6, 22
local BACKDROP = BackdropTemplateMixin and "BackdropTemplate" or nil
local FLAT = { bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 }

local function header(self, index)
    local box = self.headers[index]
    if not box then
        local widgets = addon.PanelWidgets
        box = CreateFrame("Frame", nil, self.frame, BACKDROP)
        if box.SetBackdrop then box:SetBackdrop(FLAT) end
        box.label = box:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        box.label:SetPoint("TOPLEFT", box, "TOPLEFT", PAD, -6)
        box.label:SetPoint("TOPRIGHT", box, "TOPRIGHT", -PAD, -6)
        box.label:SetJustifyH("CENTER")
        widgets:PaintText(box.label, "section")
        box.line = box:CreateTexture(nil, "ARTWORK")
        box.line:SetHeight(1)
        box.line:SetPoint("TOPLEFT", box, "TOPLEFT", PAD, -TITLE + 2)
        box.line:SetPoint("TOPRIGHT", box, "TOPRIGHT", -PAD, -TITLE + 2)
        widgets:Fill(box.line, "divider")
        self.headers[index] = box
    end
    if box.SetBackdropColor then
        local widgets = addon.PanelWidgets
        box:SetBackdropColor(widgets:Color("fieldBg"))
        box:SetBackdropBorderColor(widgets:Color("sectionLine"))
    end
    return box
end

-- The player's points against the build (user request 2026-11-26): the edge color tells the state.
-- done = as many as the build wants; short = the build wants more; off = points the build does not want (or too
-- many); none = neither has any. Without a point order (Builds:NoOrder) the build wants nothing per talent, so
-- the player's points show as "yours" (white edge) instead of off.
local STATE_COLORS = {
    done = { 0.25, 0.90, 0.25 },
    short = { 1.00, 0.82, 0.00 },
    off = { 1.00, 0.22, 0.22 },
    yours = { 0.90, 0.90, 0.90 },
}

local function stateOf(node, ordered)
    local have, want = node.have or 0, node.rank or 0
    if not ordered then return have > 0 and "yours" or "none" end
    if have > want then return "off" end
    if want > 0 and have == want then return "done" end
    if want > 0 then return "short" end
    return "none"
end

local function showTooltip(icon)
    local node = icon.node
    if not node then return end
    GameTooltip:SetOwner(icon, "ANCHOR_RIGHT")
    local ok = pcall(GameTooltip.SetSpellByID, GameTooltip, node.spellID)
    if not ok or GameTooltip:NumLines() == 0 then GameTooltip:SetText(node.name or "?", 1, 1, 1) end
    GameTooltip:AddLine(" ")
    local state = icon.state
    local color = STATE_COLORS[state] or { 0.6, 0.6, 0.6 }
    GameTooltip:AddLine(("You: %d/%d"):format(node.have or 0, node.max), color[1], color[2], color[3])
    if icon.finals then
        GameTooltip:AddLine(node.rank > 0 and ("Build: %d/%d at level 60 (the guide gives no order)."):format(node.rank,
            node.max) or "Build: not taken.", node.rank > 0 and 1 or 0.6, node.rank > 0 and 1 or 0.6,
            node.rank > 0 and 1 or 0.6, true)
    elseif not icon.ordered then
        GameTooltip:AddLine("This build's guide does not say where its points go.", 0.6, 0.6, 0.6, true)
    elseif node.rank > 0 then
        GameTooltip:AddLine(("Build: %d/%d, points at level %s"):format(node.rank, node.max, node.levelsText),
            1, 1, 1, true)
    else
        GameTooltip:AddLine("Build: not taken.", 0.6, 0.6, 0.6)
    end
    if state == "off" then
        GameTooltip:AddLine(node.rank > 0 and "You have more points here than the build."
            or "The build does not take this talent.", color[1], color[2], color[3], true)
    end
    GameTooltip:Show()
end

local function icon(self, index)
    local button = self.icons[index]
    if button then return button end
    button = CreateFrame("Button", nil, self.frame)
    button:SetFrameLevel(self.frame:GetFrameLevel() + 5) -- above the tree boxes
    button.edge = button:CreateTexture(nil, "BACKGROUND")
    button.edge:SetAllPoints()
    button.texture = button:CreateTexture(nil, "ARTWORK")
    button.texture:SetPoint("TOPLEFT", 2, -2)
    button.texture:SetPoint("BOTTOMRIGHT", -2, 2)
    button.texture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    button.rankBg = button:CreateTexture(nil, "OVERLAY")
    button.rankBg:SetColorTexture(0, 0, 0, 0.75)
    button.rank = button:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    button.rank:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 1, -3)
    button.rankBg:SetPoint("TOPLEFT", button.rank, "TOPLEFT", -2, 1)
    button.rankBg:SetPoint("BOTTOMRIGHT", button.rank, "BOTTOMRIGHT", 1, -1)
    button:SetScript("OnEnter", showTooltip)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    self.icons[index] = button
    return button
end

function view:Update()
    if not self:IsShown() then return end
    local widgets, builds = addon.PanelWidgets, addon.Builds
    local build = builds and builds:Chosen()
    for _, label in ipairs(self.headers) do label:Hide() end
    for _, button in ipairs(self.icons) do button:Hide() end
    local ordered = build ~= nil and builds:PointSteps(build) ~= nil
    self.auto:SetEnabled(ordered)
    self.order:SetEnabled(ordered)
    if addon.TalentOrderView then addon.TalentOrderView:Update() end
    if not build then
        self.title:SetText("Talents")
        self.note:SetText("Choose a specialization and a variant first.")
        return
    end
    self.title:SetText(widgets:ClassText(builds:DisplayName(build)) .. "  -  at level 60")
    local read = addon.TalentLayout:Read()
    if not read then
        self.note:SetText("Your talent tree could not be read, so it cannot be drawn.")
        return
    end
    local steps = builds:PointSteps(build)
    -- A build without an order but with its points at 60 (Class Codex, 2026-12-09) still draws its finished tree.
    local finals = not steps and builds:FinalSteps(build) or nil
    addon.TalentLayout:Plan(read, steps or finals)
    local trees = build.trees
    -- Summary: the player's points against the build's, and how many talents differ.
    local have, want, off = 0, 0, 0
    for _, tree in ipairs(read.trees) do
        have = have + tree.have
        want = want + tree.points
        for _, node in ipairs(tree.nodes) do
            if (steps or finals) and stateOf(node, true) == "off" then off = off + 1 end
        end
    end
    if finals then
        local text = ("This guide gives only where the points end up at level 60, not their order: Talent Order and "
            .. "suggestions are off. You have %d of the build's %d points."):format(have, want)
        if off > 0 then
            text = text .. (" |cffff3838%d talent%s differ%s from the build (red).|r"):format(off,
                off == 1 and "" or "s", off == 1 and "s" or "")
        end
        self.note:SetText(text)
    elseif not steps then
        local total = trees and (trees[1] + trees[2] + trees[3]) or 0
        self.note:SetText(("This guide gives only the points per tree (%s), not where each point goes. "
            .. "Place them yourself. You have %d of its %d points."):format(
            trees and (trees[1] .. " / " .. trees[2] .. " / " .. trees[3]) or "?", have, total))
    else
        local text = ("You have %d of the build's %d points."):format(have, want)
        if off > 0 then
            text = text .. (" |cffff3838%d talent%s differ%s from the build (red).|r"):format(off,
                off == 1 and "" or "s", off == 1 and "s" or "")
        end
        if read.missing > 0 then
            text = text .. (" %d point%s of the build could not be found in your tree."):format(read.missing,
                read.missing == 1 and "" or "s")
        end
        self.note:SetText(text .. " " .. (self.placeResult or "Hover a talent for details."))
    end
    local names = addon.TalentBuilds.treeNames and addon.TalentBuilds.treeNames[select(2, UnitClass("player"))]
    local count = #read.trees
    local columns = TREE_COLUMNS
    for _, tree in ipairs(read.trees) do columns = math.max(columns, tree.columns) end
    -- The Control Panel widens to fit the trees: fixed cell size, the panel's Size slider scales all of it.
    local cell = CELL
    local treeWidth = columns * cell + 2 * PAD
    local boxHeight = TITLE + read.rows * cell + 2 * PAD
    if self.panel and self.panel.FitPage then
        self.panel:FitPage(count * treeWidth + GAP * (count - 1), HEADER + boxHeight + BUTTONS)
    end
    local size = cell - 8
    local used = 0
    for index, tree in ipairs(read.trees) do
        local left = (index - 1) * (treeWidth + GAP)
        local gridLeft = left + math.floor((treeWidth - columns * cell) / 2)
        local box = header(self, index)
        box:ClearAllPoints()
        box:SetPoint("TOPLEFT", self.frame, "TOPLEFT", left, -HEADER)
        box:SetSize(treeWidth, boxHeight)
        -- "yours / build". Builds without an order: the guide's totals; otherwise the points counted on the tree.
        -- The build's points at level 60 first (user request 2026-11-30), the player's own in brackets.
        local points = (steps or finals) and tree.points or (count == 3 and trees and trees[index]) or 0
        local name = count == 3 and names and names[index] or ("Tree " .. index)
        box.label:SetText(("%s  %d  |cffa0a0a0(you %d)|r"):format(name, points, tree.have))
        box:Show()
        for _, node in ipairs(tree.nodes) do
            used = used + 1
            local button = icon(self, used)
            button.node = node
            button:SetSize(size, size)
            button:ClearAllPoints()
            button:SetPoint("TOPLEFT", self.frame, "TOPLEFT", gridLeft + (node.column - 1) * cell + 3,
                -(HEADER + TITLE + PAD + (node.row - 1) * cell + 3))
            button.texture:SetTexture(addon.TalentLayout:SpellIcon(node.spellID))
            local state = stateOf(node, (steps or finals) ~= nil)
            button.state, button.ordered, button.finals = state, steps ~= nil, finals ~= nil
            local lit = state ~= "none"
            button.texture:SetDesaturated(not lit)
            button.texture:SetAlpha(lit and 1 or 0.45)
            local color = STATE_COLORS[state]
            if color then
                button.edge:SetColorTexture(color[1], color[2], color[3], 1)
            else
                button.edge:SetColorTexture(0, 0, 0, 0.6)
            end
            -- The finished tree at level 60 (user request 2026-11-30): a build talent shows "build/max" (5/5, 2/3)
            -- whatever the player has now; the edge color still tells the player's progress. off: "+extra" when
            -- the build has none; yours (no order): the player's points.
            local text = ""
            if node.rank > 0 then
                text = node.rank .. "/" .. node.max
            elseif state == "off" then
                text = "+" .. node.have
            elseif state == "yours" then
                text = tostring(node.have)
            end
            button.rank:SetText(text)
            if color then button.rank:SetTextColor(color[1], color[2], color[3]) end
            button.rankBg:SetShown(text ~= "")
            button:Show()
        end
    end
end
