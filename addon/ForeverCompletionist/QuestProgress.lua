local _, KH = ...
local Progress = {}
KH.QuestProgress = Progress

-- A chain is made of recorded quest links. Class/race alternatives stay out
-- of another character's route. The limit bounds a click on a large quest hub.
local chainLimit = 120

local function isID(id)
    return type(id) == "number" and id > 0
end

function Progress.HasChain(links, inverse)
    return isID(links.next) or isID(links.active) or isID(links.enabling) or isID(links.breadcrumb)
        or #(links.one or {}) > 0 or #(links.all or {}) > 0
        or #(links.children or {}) > 0 or #(links.breadcrumbs or {}) > 0
        or inverse ~= nil
end

function Progress.Chain(focus, snapshot)
    local adapter = KH.Adapter
    snapshot = snapshot or adapter.Snapshot()
    local frontier, queue, nodes, missing = {}, {}, {}, {}
    local limited = false

    local function include(id, optional)
        if not isID(id) or missing[id] then return nil end
        local row = nodes[id]
        if not row then
            local q = adapter.CardQuest(id, snapshot)
            if not q or (id ~= focus and (q.reason == "WRONG_RACE" or q.reason == "WRONG_CLASS")) then
                missing[id] = true
                return nil
            end
            if #queue >= chainLimit then
                limited = true
                return nil
            end
            row = {quest = q, incoming = 0, outgoing = {}, optional = optional}
            nodes[id] = row
            queue[#queue + 1] = id
        end
        if not optional and not row.queued then
            frontier[#frontier + 1] = id
            row.queued, row.optional = true, row.quest.group == "optional"
        end
        return row
    end

    local function link(id, relatedID, backwards, optional)
        if relatedID == id or not include(relatedID, optional) then return end
        local from, to = id, relatedID
        if backwards then from, to = relatedID, id end
        if not nodes[from].outgoing[to] then
            nodes[from].outgoing[to] = true
            nodes[to].incoming = nodes[to].incoming + 1
        end
    end

    include(focus)
    local cursor = 1
    while cursor <= #frontier do
        local id = frontier[cursor]
        local links = adapter.ChainLinks(id)
        local inverse = adapter.ReverseChainLinks(id) or {}
        for _, previous in ipairs(links.one or {}) do link(id, previous, true) end
        for _, previous in ipairs(links.all or {}) do link(id, previous, true) end
        link(id, links.active, true)
        link(id, links.enabling, true)
        link(id, links.next, false)
        for _, child in ipairs(links.children or {}) do link(id, child, false) end
        for _, breadcrumb in ipairs(links.breadcrumbs or {}) do link(id, breadcrumb, true, true) end
        for _, children in ipairs(inverse.children or {}) do link(id, children, false) end
        for _, previous in ipairs(inverse.previous or {}) do link(id, previous, true) end
        for _, breadcrumb in ipairs(inverse.breadcrumbs or {}) do link(id, breadcrumb, true, true) end
        link(id, links.breadcrumb, false)
        cursor = cursor + 1
    end

    -- Use dependency order. Stable ID order resolves independent branches.
    table.sort(queue)
    local ordered, position, cycle = {}, nil, false
    while #ordered < #queue do
        local first, nextID
        for _, id in ipairs(queue) do
            local row = nodes[id]
            if not row.placed then
                first = first or id
                if row.incoming == 0 then nextID = id; break end
            end
        end
        if not nextID then nextID, cycle = first, true end
        local row = nodes[nextID]
        row.placed = true
        ordered[#ordered + 1] = row
        if nextID == focus then position = #ordered end
        for id in pairs(row.outgoing) do nodes[id].incoming = nodes[id].incoming - 1 end
    end
    return ordered, position, limited, cycle
end

local missedReasons = {
    DISABLING_QUEST_COMPLETED = true,
    EXCLUSIVE_COMPLETED = true,
    NEXTQUESTINCHAIN_ACTIVE_OR_COMPLETED = true,
    BREADCRUMB_FOLLOWUP = true,
}

function Progress.Missed(summary)
    local out = {}
    for _, q in ipairs(summary.rows) do
        if q.status == "excluded" and missedReasons[q.reason] then out[#out + 1] = q end
    end
    return out
end
