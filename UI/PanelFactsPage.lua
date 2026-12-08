local _, addon = ...
local page = {}
addon.PanelFactsPage = page

-- Facts page (rewritten 2026-11-26 at the user's request): a plain leaflet, not a technical log. What GearVerdict
-- does today, what it does not do yet, what is planned, what it will never do, and a clear "check it yourself".
-- Text only; edit the `sections` table below when something changes.

local sections = {
    { title = "Please read first", warning = true, text = "GearVerdict is a new addon and it is still growing. "
        .. "Take its advice as help, not as the final word. Before you sell or destroy an item, or press Apply in "
        .. "the talent window, take a look yourself." },
    { title = "What it does today", bullets = {
        "Compares armor, rings, necks, cloaks, weapons and shields by the stats that matter for your role.",
        "Below level 60 it follows your spec's leveling guide; at level 60 it switches by itself to the level 60 "
            .. "weights, where Hit counts until you reach the hit cap.",
        "Shows an upgrade arrow in your bags (Bagnon), on quest rewards, at vendors and in the Dungeon Journal.",
        "Pops up a notice when an upgrade goes into your bags.",
        "When no quest reward is an upgrade, marks the one that sells for the most with a gold coin.",
        "Offers talent builds from the Wowhead and Icy Veins guides, shows their talent trees and compares them with the points you "
            .. "already spent.",
        "Suggests your next talent at each level and can place the points for you. You press Apply yourself.",
        "Lets you change how much each stat is worth (Custom Weights).",
    } },
    { title = "What it does not do yet", bullets = {
        "Special effects are not counted: \"Use:\" effects, procs, set bonuses, gems and enchants. Trinkets are "
            .. "not judged.",
        "For damage roles, Armor and Stamina count as zero. You can change this on the Custom Weights page.",
        "A few builds' guides do not say in which order the points go. For those, talents are not suggested or "
            .. "placed.",
        "The guides end at level 60.",
    } },
    { title = "What is planned", bullets = {
        "More talent builds from other guide sites, once they publish builds for level 60.",
    } },
    { title = "What it will never do", bullets = {
        "Press Apply in the talent window, or equip, sell or buy anything for you.",
        "Know better than the guides: it is only as right as the guides and the numbers it is built on.",
        "Send your data anywhere. Everything stays on your computer.",
    } },
    { title = "Found something odd?", text = "If a result looks wrong to you, tell the developer what you expected "
        .. "and which items or talents it was about. Every odd case helps to make GearVerdict better." },
}

function page:Create(parent, panel)
    local widgets = addon.PanelWidgets
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetAllPoints()
    self.frame = frame

    local scroll = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT")
    scroll:SetPoint("BOTTOMRIGHT", -22, 0)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize((panel and panel.contentWidth or 358) - 24, 10)
    scroll:SetScrollChild(content)
    scroll:SetScript("OnSizeChanged", function(_, width) content:SetWidth(math.max(width, 10)) end)
    self.scroll, self.content = scroll, content

    local previous
    for index, section in ipairs(sections) do
        local line = widgets:Section(content, section.title, previous, index > 1 and widgets.GAP_SECTION - 4 or nil)
        previous = line
        local texts = {}
        if section.text then texts[1] = section.text end
        for _, bullet in ipairs(section.bullets or {}) do texts[#texts + 1] = "\226\128\162  " .. bullet end
        for _, text in ipairs(texts) do
            previous = widgets:Note(content, text, previous, 6)
            previous:SetWordWrap(true)
            -- "Please read first" stands out in the warning color and the normal (larger) font.
            if section.warning then
                previous:SetFontObject(GameFontHighlight)
                widgets:PaintText(previous, "warning")
            end
            self.last = previous
        end
    end
    return frame
end

function page:Update()
    if not self.frame or not self.last then return end
    -- Size the scrolling area to the text once it has been laid out.
    C_Timer.After(0, function()
        local top, bottom = self.content:GetTop(), self.last:GetBottom()
        if top and bottom then self.content:SetHeight(math.max(top - bottom + 12, 10)) end
    end)
end
