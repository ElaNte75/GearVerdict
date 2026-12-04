local _, addon = ...
local data = { pending = {}, observed = {} }
addon.ItemData = data

function data:BaseLink(link)
    if type(link) ~= "string" or not addon:IsPublic(link) then return nil end
    local payload = link:match("item:([%d:%-]+)")
    if not payload then return nil end
    local fields = { strsplit(":", payload) }
    for index = 2, 6 do fields[index] = "0" end
    return "item:" .. table.concat(fields, ":")
end

function data:Get(link)
    if not addon:IsPublic(link) then return nil, "Restricted item data" end
    local key = self:BaseLink(link)
    if not key then return nil, "Unknown item" end
    local name, loadedLink, quality, level, required, kind, subtype, stack, equipLoc, icon, price, classID, subclassID = C_Item.GetItemInfo(key)
    if not name then
        local id = tonumber(key:match("item:(%d+)"))
        if id and (not self.pending[id] or time() - self.pending[id] > 30) then
            self.pending[id] = time()
            C_Item.RequestLoadItemDataByID(id)
        end
        return nil, "Item data unavailable"
    end
    if classID ~= 2 and classID ~= 4 then return nil, "Not equipment" end
    local stats = C_Item.GetItemStats(key)
    if type(stats) ~= "table" or not next(stats) then return nil, "No readable base stats" end
    local clean = {}
    for stat, value in pairs(stats) do
        if not addon:IsPublic(value) then return nil, "Restricted stats" end
        if type(value) == "number" then clean[stat] = value end
    end
    local normalized, reason = addon.StatNormalization:Apply(clean)
    if not normalized then return nil, reason end
    clean = normalized
    local item = { key = key, name = name, stats = clean, equipLoc = equipLoc,
        classID = classID, subclassID = subclassID, required = required, quality = quality }
    GearVerdictDB.cache[key] = { stats = clean, equipLoc = equipLoc, seen = time() }
    if not self.observed[key] then
        self.observed[key] = true
        addon.Diagnostics:Log("item", key .. " " .. name)
        for stat, value in pairs(clean) do addon.Diagnostics:Log("base", stat .. "=" .. value) end
    end
    return item
end

function data:Loaded(id, success)
    if success then self.pending[id] = nil end
end

-- Calls callback() once the game has the item's data (name, slot, stats), right away if it already has it.
-- New drops (dungeon loot, rolls) are often not known to the client yet; instead of giving up, the caller
-- waits here and tries again (2026-12-04). One wait per item at a time; every callback is kept.
data.waiting = {}
function data:WhenLoaded(link, callback)
    if type(link) ~= "string" or not addon:IsPublic(link) or type(callback) ~= "function" then return end
    if C_Item.GetItemInfo(link) then callback(); return end
    local id = tonumber(link:match("item:(%d+)"))
    if not id then return end
    local list = self.waiting[id]
    if list then list[#list + 1] = callback; return end
    list = { callback }
    self.waiting[id] = list
    local function finish()
        if self.waiting[id] ~= list then return end
        self.waiting[id] = nil
        for _, call in ipairs(list) do pcall(call) end
    end
    local item = Item and Item.CreateFromItemID and Item:CreateFromItemID(id)
    if item and item.ContinueOnItemLoad and not (item.IsItemEmpty and item:IsItemEmpty()) then
        item:ContinueOnItemLoad(finish)
    else
        if C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(id) end
    end
    -- Safety net (no item mixin, or its answer never comes): look again a few times, then stop.
    local tries = 0
    local function poll()
        if self.waiting[id] ~= list then return end
        tries = tries + 1
        if C_Item.GetItemInfo(link) then finish()
        elseif tries < 20 then C_Timer.After(0.5, poll)
        else self.waiting[id] = nil end
    end
    C_Timer.After(0.5, poll)
end
