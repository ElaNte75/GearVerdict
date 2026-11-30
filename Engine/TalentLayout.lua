local _, addon = ...
local layout = {}
addon.TalentLayout = layout

-- Where each talent sits in the player's talent tree, for the Talents view of the Specialization page
-- (UI/TalentView.lua, 2026-11-26). Forever keeps the three classic trees in ONE modern trait tree: every node has
-- posX/posY, one grid cell is 600 units, and the three trees sit side by side with a wide gap between them
-- (seen in the Shaman dump: x 1020-2820 | 5020-6820 | 9080-10880, y 2130-5730). So: split the nodes into trees at
-- the wide gaps (left to right = the class's tree order), then column/row = distance from the tree's left edge /
-- the top, in grid cells.

local function call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, ...)
    if ok then return value end
    return nil
end

local function spellName(spellID)
    local name = C_Spell and call(C_Spell.GetSpellName, spellID)
    if not name and GetSpellInfo then name = call(GetSpellInfo, spellID) end
    return type(name) == "string" and name ~= "" and name or nil
end

function layout:SpellIcon(spellID)
    local icon = C_Spell and call(C_Spell.GetSpellTexture, spellID)
    if not icon and GetSpellTexture then icon = call(GetSpellTexture, spellID) end
    return icon or "Interface\\Icons\\INV_Misc_QuestionMark"
end

-- The smallest distance between two different values (the grid cell), or `fallback`.
local function cellSize(values, fallback)
    table.sort(values)
    local best
    for index = 2, #values do
        local gap = values[index] - values[index - 1]
        if gap > 0 and (not best or gap < best) then best = gap end
    end
    return best or fallback
end

-- Returns nil when the tree cannot be read, else
-- { trees = { { nodes = { node... }, columns = N }, ... }, rows = N },
-- node = { spellID, name, max, have (the player's points now), tree, column, row }.
function layout:Read()
    if not C_ClassTalents or not C_Traits then return nil end
    local configID = call(C_ClassTalents.GetActiveConfigID)
    if not configID then return nil end
    local config = call(C_Traits.GetConfigInfo, configID)
    local treeID = type(config) == "table" and type(config.treeIDs) == "table" and config.treeIDs[1]
    if not treeID then return nil end
    local nodeIDs = call(C_Traits.GetTreeNodes, treeID)
    if type(nodeIDs) ~= "table" then return nil end
    local nodes, xs, ys = {}, {}, {}
    for _, nodeID in ipairs(nodeIDs) do
        local node = call(C_Traits.GetNodeInfo, configID, nodeID)
        if type(node) == "table" and node.isVisible ~= false and tonumber(node.posX) and tonumber(node.posY) then
            local entryID = type(node.activeEntry) == "table" and node.activeEntry.entryID
                or type(node.entryIDs) == "table" and node.entryIDs[1]
            local entry = entryID and call(C_Traits.GetEntryInfo, configID, entryID)
            local definition = type(entry) == "table" and entry.definitionID
                and call(C_Traits.GetDefinitionInfo, entry.definitionID)
            local spellID = type(definition) == "table" and tonumber(definition.spellID)
            if spellID then
                local x, y = tonumber(node.posX), tonumber(node.posY)
                -- have = the points the player has in it now (shown against the build, 2026-11-26).
                nodes[#nodes + 1] = { spellID = spellID, name = spellName(spellID), x = x, y = y,
                    have = tonumber(node.currentRank) or tonumber(node.activeRank) or 0,
                    max = tonumber(node.maxRanks) or tonumber(type(entry) == "table" and entry.maxRanks) or 1 }
                xs[#xs + 1], ys[#ys + 1] = x, y
            end
        end
    end
    if #nodes == 0 then return nil end
    local stepX, stepY = cellSize(xs, 600), cellSize(ys, 600)
    table.sort(nodes, function(a, b) return a.x < b.x end)
    -- A new tree starts where the gap is wider than 3 cells (inside a tree it is at most 2: one empty column).
    local trees, current, lastX = {}, nil, nil
    for _, node in ipairs(nodes) do
        if not current or node.x - lastX > 3 * stepX then
            current = { nodes = {}, left = node.x, columns = 0 }
            trees[#trees + 1] = current
        end
        current.nodes[#current.nodes + 1] = node
        lastX = node.x
    end
    local top = ys[1]
    local rows = 0
    for index, tree in ipairs(trees) do
        for _, node in ipairs(tree.nodes) do
            node.tree = index
            node.column = math.floor((node.x - tree.left) / stepX + 0.5) + 1
            node.row = math.floor((node.y - top) / stepY + 0.5) + 1
            tree.columns = math.max(tree.columns, node.column)
            rows = math.max(rows, node.row)
        end
    end
    return { trees = trees, rows = rows }
end

-- "10-14, 20, 31-32" from a sorted list of levels.
local function levelsText(levels)
    local parts, first, last = {}, nil, nil
    for _, level in ipairs(levels) do
        if last and level == last + 1 then
            last = level
        else
            if first then parts[#parts + 1] = first == last and tostring(first) or (first .. "-" .. last) end
            first, last = level, level
        end
    end
    if first then parts[#parts + 1] = first == last and tostring(first) or (first .. "-" .. last) end
    return table.concat(parts, ", ")
end

-- The build's points laid on the tree: each node gets rank (points at level 60) and levelsText; each tree gets
-- points. steps = the build's leveling steps (or nil: nothing is placed). missing = steps no node was found for.
function layout:Plan(read, steps)
    local bySpell, byName = {}, {}
    for _, tree in ipairs(read.trees) do
        tree.points, tree.have = 0, 0
        for _, node in ipairs(tree.nodes) do
            node.rank, node.levels, node.levelsText = 0, {}, nil
            bySpell[node.spellID] = node
            if node.name then byName[node.name:lower()] = node end
        end
    end
    local missing = 0
    for _, step in ipairs(steps or {}) do
        local node = step.spellID and bySpell[step.spellID] or step.talent and byName[step.talent:lower()]
        if node then
            node.rank = math.max(node.rank, step.rank or 0)
            node.levels[#node.levels + 1] = step.level
        else
            missing = missing + 1
        end
    end
    for _, tree in ipairs(read.trees) do
        for _, node in ipairs(tree.nodes) do
            table.sort(node.levels)
            node.levelsText = #node.levels > 0 and levelsText(node.levels) or nil
            tree.points = tree.points + node.rank
            tree.have = tree.have + (node.have or 0)
        end
    end
    read.missing = missing
    return read
end
