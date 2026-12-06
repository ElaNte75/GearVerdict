local _, addon = ...
local hint = {}
addon.TalentHint = hint

-- Shows the talent suggestion as a card above the middle of the screen (see "The card" below). How long it stays is chosen on the Leveling page (10-60 s, default 20).
-- Nothing goes to chat. The choice itself is made in Engine\TalentAdvisor.lua.

hint.SHOW_SECONDS, hint.MIN_SECONDS, hint.MAX_SECONDS = 20, 10, 60
hint.WAIT_SECONDS = 6
hint.TITLE = "GearVerdict"
hint.PREVIEW_TITLE = "GearVerdict Preview"

local function enabled()
    return addon.TalentAdvisor and addon.TalentAdvisor:Enabled() or false
end

-- Seconds the message stays on screen (Leveling page slider).
function hint:ShowSeconds()
    local value = tonumber(GearVerdictDB and GearVerdictDB.options and GearVerdictDB.options.levelingBannerSeconds)
    if not value then return self.SHOW_SECONDS end
    return math.max(self.MIN_SECONDS, math.min(self.MAX_SECONDS, math.floor(value + 0.5)))
end

-- The card (user, 2026-12-06): dark card with a gold frame so it reads well over the talent window. Left: the
-- talent's icon; lines: "GearVerdict" (+ gold "Point N" badge), "Level N", "Tree: X", the talent name, large;
-- bottom: rank, countdown in the bottom-right corner; gold X top right closes it sooner. A message without a talent (preview with no point) shows only the text.
hint.GOLD = { 0.79, 0.64, 0.15 }
hint.CARD_WIDTH, hint.CARD_HEIGHT = 420, 80
hint.LINE_GAP = 3
hint.FALLBACK_ICON = 134400 -- question mark

local BACKDROP = BackdropTemplateMixin and "BackdropTemplate" or nil
local FLAT = "Interface\\Buttons\\WHITE8x8"

local function spellIcon(spellID)
    if not spellID then return nil end
    if C_Spell and C_Spell.GetSpellTexture then
        local ok, icon = pcall(C_Spell.GetSpellTexture, spellID)
        if ok and icon then return icon end
    end
    if GetSpellTexture then
        local ok, icon = pcall(GetSpellTexture, spellID)
        if ok and icon then return icon end
    end
    return nil
end

-- Which point of the build this step is: the guides and builds give one point per level from FIRST_LEVEL on.
function hint:PointNumber(step)
    local first = addon.TalentAdvisor and addon.TalentAdvisor.FIRST_LEVEL or 10
    return step and step.level and (step.level - first + 1) or nil
end

function hint:CreateBanner()
    if self.banner then return self.banner end
    local gold = self.GOLD
    local banner = CreateFrame("Frame", nil, UIParent, BACKDROP)
    banner:SetSize(self.CARD_WIDTH, self.CARD_HEIGHT)
    banner:SetFrameStrata("DIALOG")
    banner:SetClampedToScreen(true)
    banner:SetMovable(true)
    banner:RegisterForDrag("LeftButton")
    banner:SetScript("OnDragStart", function(frame) if not self:Locked() then frame.moving = true; frame:StartMoving() end end)
    banner:SetScript("OnDragStop", function(frame)
        if not frame.moving then return end
        frame.moving = nil
        frame:StopMovingOrSizing()
        self:SavePosition()
    end)
    if banner.SetBackdrop then
        banner:SetBackdrop({ bgFile = FLAT, edgeFile = FLAT, edgeSize = 2 })
        banner:SetBackdropColor(0.08, 0.067, 0.047, 0.96)
        banner:SetBackdropBorderColor(gold[1], gold[2], gold[3], 1)
    end

    -- Icon with its own gold frame.
    local iconFrame = CreateFrame("Frame", nil, banner, BACKDROP)
    iconFrame:SetSize(58, 58)
    iconFrame:SetPoint("LEFT", 12, 0)
    if iconFrame.SetBackdrop then
        iconFrame:SetBackdrop({ edgeFile = FLAT, edgeSize = 2 })
        iconFrame:SetBackdropBorderColor(gold[1], gold[2], gold[3], 1)
    end
    banner.icon = iconFrame:CreateTexture(nil, "ARTWORK")
    banner.icon:SetPoint("TOPLEFT", 2, -2)
    banner.icon:SetPoint("BOTTOMRIGHT", -2, 2)
    banner.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    banner.iconFrame = iconFrame

    -- Gold "Point N" badge, top right.
    local badge = banner:CreateTexture(nil, "ARTWORK")
    badge:SetColorTexture(gold[1], gold[2], gold[3], 1)
    banner.badge = badge
    banner.badgeText = banner:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    banner.badgeText:SetTextColor(0.08, 0.067, 0.047)
    banner.badgeText:SetPoint("TOPRIGHT", -58, -12)
    badge:SetPoint("TOPLEFT", banner.badgeText, "TOPLEFT", -7, 3)
    badge:SetPoint("BOTTOMRIGHT", banner.badgeText, "BOTTOMRIGHT", 7, -3)

    banner.title = banner:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    banner.title:SetTextColor(gold[1], gold[2], gold[3])
    banner.title:SetJustifyH("LEFT")

    -- One item per line (user, 2026-12-06): GearVerdict / Level N / Tree: X / talent name / rank + countdown.
    banner.levelLine = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    banner.levelLine:SetJustifyH("LEFT")
    banner.levelLine:SetTextColor(0.85, 0.83, 0.78)
    banner.treeLine = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    banner.treeLine:SetJustifyH("LEFT")
    banner.treeLine:SetTextColor(gold[1], gold[2], gold[3])

    banner.main = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    banner.main:SetJustifyH("LEFT")
    banner.main:SetTextColor(1, 1, 1)

    -- Bottom line: rank on the left, countdown in the bottom-right corner (user, 2026-12-06).
    banner.timer = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    banner.timer:SetTextColor(0.66, 0.64, 0.58)
    banner.timer:SetJustifyH("LEFT")
    banner.countdown = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    banner.countdown:SetTextColor(0.66, 0.64, 0.58)
    banner.countdown:SetJustifyH("RIGHT")
    banner.countdown:SetPoint("BOTTOMRIGHT", -12, 10)

    -- Close button (gold X, top-right corner): the player can close the card sooner (user, 2026-12-06).
    -- While the card is locked only the buttons take the mouse; the rest of it stays click-through.
    local close = CreateFrame("Button", nil, banner)
    close:SetSize(20, 20)
    close:SetPoint("TOPRIGHT", -6, -6)
    close.label = close:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    close.label:SetPoint("CENTER", 0, 0)
    close.label:SetText("X")
    close.label:SetTextColor(gold[1], gold[2], gold[3])
    close:SetScript("OnEnter", function(button) button.label:SetTextColor(1, 1, 1) end)
    close:SetScript("OnLeave", function(button) button.label:SetTextColor(gold[1], gold[2], gold[3]) end)
    close:SetScript("OnClick", function() banner:Hide() end)
    banner.close = close

    -- Lock (left of the X, user 2026-12-06): unlocked = drag the card anywhere; locked = it stays put and clicks
    -- pass through it to the talent window. The place is always remembered (GearVerdictDB.talentCard).
    local lock = CreateFrame("Button", nil, banner)
    lock:SetSize(20, 20)
    lock:SetPoint("RIGHT", close, "LEFT", -2, 0)
    lock.icon = lock:CreateTexture(nil, "ARTWORK")
    lock.icon:SetAllPoints()
    lock:SetScript("OnClick", function()
        self:SetLocked(not self:Locked())
        if GameTooltip:IsOwned(lock) then lock:GetScript("OnEnter")(lock) end
    end)
    lock:SetScript("OnEnter", function(button)
        GameTooltip:SetOwner(button, "ANCHOR_TOP")
        if self:Locked() then
            GameTooltip:SetText("Locked")
            GameTooltip:AddLine("Click to unlock, then drag the card where you want it.", 1, 1, 1, true)
        else
            GameTooltip:SetText("Unlocked")
            GameTooltip:AddLine("Drag the card where you want it, then click to lock it there.", 1, 1, 1, true)
        end
        GameTooltip:Show()
    end)
    lock:SetScript("OnLeave", function() GameTooltip:Hide() end)
    banner.lock = lock

    banner:SetScript("OnUpdate", function(frame)
        local left = (frame.hideAt or 0) - GetTime()
        if left <= 0 then frame:Hide(); return end
        local seconds = math.ceil(left)
        if seconds ~= frame.shownSeconds then
            frame.shownSeconds = seconds
            frame.countdown:SetText(("closes in %ds"):format(seconds))
        end
    end)
    banner:Hide()
    -- Set after the first Hide: if the card closes in the middle of a drag, still keep where it was left.
    banner:SetScript("OnHide", function(frame)
        if frame.moving then
            frame.moving = nil
            frame:StopMovingOrSizing()
            self:SavePosition()
        end
    end)
    self.banner = banner
    self:RestorePosition()
    self:SetLocked(self:Locked())
    return banner
end

-- Saved place and lock: GearVerdictDB.talentCard = { point, relativePoint, x, y, unlocked }. Locked by default.
function hint:Store()
    if not GearVerdictDB then return {} end
    GearVerdictDB.talentCard = GearVerdictDB.talentCard or {}
    return GearVerdictDB.talentCard
end

function hint:Locked()
    return not self:Store().unlocked
end

function hint:SetLocked(locked)
    self:Store().unlocked = (not locked) or nil
    local banner = self.banner
    if not banner then return end
    banner:EnableMouse(not locked)
    banner.lock.icon:SetTexture(locked and "Interface/Buttons/LockButton-Locked-Up"
        or "Interface/Buttons/LockButton-Unlocked-Up")
end

function hint:SavePosition()
    local banner = self.banner
    if not banner then return end
    local point, _, relativePoint, x, y = banner:GetPoint(1)
    local store = self:Store()
    store.point, store.relativePoint, store.x, store.y = point, relativePoint, x, y
end

function hint:RestorePosition()
    local banner = self.banner
    local store = self:Store()
    banner:ClearAllPoints()
    if store.point and store.x and store.y then
        banner:SetPoint(store.point, UIParent, store.relativePoint or store.point, store.x, store.y)
    else
        banner:SetPoint("CENTER", UIParent, "CENTER", 0, 180)
    end
end

-- Lays the card out with or without the icon (a message without a talent is text only). The lines are stacked
-- one under the other; empty ones (level, tree on a text-only card) are skipped. Returns the text height.
function hint:LayoutBanner(banner, withIcon)
    local left = withIcon and 84 or 16
    banner.iconFrame:SetShown(withIcon)
    banner.title:ClearAllPoints()
    banner.title:SetPoint("TOPLEFT", left, -12)
    banner.title:SetPoint("RIGHT", banner.badge, "LEFT", -8, 0)
    local above, height = banner.title, banner.title:GetStringHeight() or 12
    for _, line in ipairs({ banner.levelLine, banner.treeLine, banner.main }) do
        line:ClearAllPoints()
        if (line:GetText() or "") == "" then
            line:Hide()
        else
            line:Show()
            line:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -self.LINE_GAP)
            line:SetPoint("RIGHT", banner, "RIGHT", -16, 0)
            above = line
            height = height + self.LINE_GAP + (line:GetStringHeight() or 12)
        end
    end
    banner.timer:ClearAllPoints()
    banner.timer:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -5)
    banner.timer:SetPoint("RIGHT", banner.countdown, "LEFT", -8, 0)
    return height + 5 + (banner.timer:GetStringHeight() or 10)
end

-- card = { title, levelText, treeText, name, point, rankText, spellID } (talent card) or title + name only.
function hint:ShowCard(card)
    local banner = self:CreateBanner()
    local withIcon = card.spellID ~= nil or card.icon ~= nil
    if withIcon then banner.icon:SetTexture(card.icon or spellIcon(card.spellID) or self.FALLBACK_ICON) end
    banner.title:SetText(card.title or self.TITLE)
    banner.levelLine:SetText(card.levelText or "")
    banner.treeLine:SetText(card.treeText or "")
    banner.main:SetText(card.name or "")
    if card.point then
        banner.badgeText:SetText(("Point %d"):format(card.point))
        banner.badgeText:Show()
        banner.badge:Show()
    else
        banner.badgeText:SetText("")
        banner.badgeText:Hide()
        banner.badge:Hide()
    end
    banner.timer:SetText(card.rankText or "")
    -- The card grows to fit its lines (and a long "no hint" reason on two lines).
    local height = self:LayoutBanner(banner, withIcon) + 12 + 10
    banner:SetHeight(math.max(self.CARD_HEIGHT, math.ceil(height)))
    banner.hideAt = GetTime() + self:ShowSeconds()
    banner.shownSeconds = nil
    banner:Show()
end

-- The card for a guide step at a level; title defaults to "GearVerdict".
function hint:StepCard(step, level, title)
    return {
        title = title or self.TITLE,
        levelText = ("Level %d"):format(level or step.level),
        -- Which talent tree to look in (user, 2026-12-06).
        treeText = step.tree and ("Tree: %s"):format(addon.TalentAdvisor and addon.TalentAdvisor:TreeName(step.tree)
            or tostring(step.tree)) or nil,
        name = step.talent,
        point = self:PointNumber(step),
        rankText = ("Rank %d/%d"):format(step.rank, step.max),
        spellID = step.spellID,
    }
end

-- Text-only card (kept for messages without a talent).
function hint:ShowBanner(text, title)
    self:ShowCard({ title = title or self.TITLE, name = text })
end

-- Card for a finished suggestion (status "ok"). Nothing goes to chat.
function hint:Display(result)
    if result.step then
        self:ShowCard(self:StepCard(result.step, result.level))
    else
        self:ShowBanner(result.text)
    end
end

-- Level-up flow. The point may arrive a moment after the level, so wait briefly and listen for the change.
function hint:TryPending()
    local pending = self.pending
    if not pending then return end
    if GetTime() > pending.expires then self.pending = nil; return end
    local result = addon.TalentAdvisor:Suggest(pending.level)
    if result.status == "ok" then
        self.pending = nil
        self:Display(result)
    elseif result.status ~= "nopoints" then
        self.pending = nil
    end
end

function hint:OnLevelUp(level)
    if not enabled() then return end
    local started = GetTime()
    self.pending = { level = tonumber(level) or UnitLevel(), expires = started + self.WAIT_SECONDS }
    C_Timer.After(1, function() self:TryPending() end)
    C_Timer.After(self.WAIT_SECONDS + 0.5, function()
        if self.pending and self.pending.expires == started + self.WAIT_SECONDS then self.pending = nil end
    end)
end

function hint:Initialize()
    if self.frame then return end
    local frame = CreateFrame("Frame")
    self.frame = frame
    frame:RegisterEvent("PLAYER_LEVEL_UP")
    pcall(frame.RegisterEvent, frame, "CHARACTER_POINTS_CHANGED")
    frame:SetScript("OnEvent", function(_, event, arg)
        if event == "PLAYER_LEVEL_UP" then
            self:OnLevelUp(arg)
        elseif self.pending then
            C_Timer.After(0.3, function() self:TryPending() end)
        end
    end)
end

-- Preview: same banner with the title "GearVerdict Preview". It shows the next guide point (even one of a
-- later level when everything up to now is taken), else the reason there is none.
function hint:PreviewText(result)
    if result.status == "ok" then return result.text end
    return "No talent hint: " .. (result.why or result.status or "?")
end

function hint:Preview(level)
    local result = addon.TalentAdvisor:Suggest(level, { preview = true })
    if result.status == "ok" and result.step then
        local shownLevel = result.ahead and result.step.level or result.level
        self:ShowCard(self:StepCard(result.step, shownLevel, self.PREVIEW_TITLE))
    else
        self:ShowBanner(self:PreviewText(result), self.PREVIEW_TITLE)
    end
    return result
end
