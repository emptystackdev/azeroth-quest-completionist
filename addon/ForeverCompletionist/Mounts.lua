local _, KH = ...
local L = KH.Locale.Text
local catalog, sources = KH.MountData, KH.MountSources
local Mounts = {}
KH.Mounts = Mounts

local function extra(id)
    local journal = C_MountJournal
    if journal and journal.GetMountInfoExtraByID then
        return journal.GetMountInfoExtraByID(id)
    end
end

function Mounts.ModelInfo(entry)
    local display, _, _, selfMount, _, scene = extra(entry.id)
    if selfMount then return end
    local journal = C_MountJournal
    if (not display or display <= 0) and journal and journal.GetMountAllCreatureDisplayInfoByID then
        local models = journal.GetMountAllCreatureDisplayInfoByID(entry.id)
        for _, model in ipairs(models or {}) do
            if model.isVisible and model.creatureDisplayID > 0 then
                display = model.creatureDisplayID
                break
            end
        end
    end
    return display, nil, scene
end

function Mounts.SourceText(entry)
    if entry.source then return L("mounts.source." .. entry.source) end
    local _, _, text = extra(entry.id)
    if text and text:find("%S") then return text end
    return L("mounts.source_unknown")
end

function Mounts.UsabilityText(entry)
    local journal = C_MountJournal
    if entry.status ~= "owned" or not (journal and journal.GetMountUsabilityByID) then return end
    local usable, reason = journal.GetMountUsabilityByID(entry.id, false)
    if usable == true then return L("mounts.usable") end
    if usable == false then
        if type(reason) == "string" and reason:find("%S") then return reason end
        return L("mounts.unusable")
    end
end

-- C_MountJournal returns Enum.PvPFaction for faction-specific mounts.
local journalFactions = {[0] = "Horde", [1] = "Alliance"}

function Mounts.List(showPaid, onlyMissing, query, accountWide)
    local rows, counts = {}, {total = 0, owned = 0, target = 0, unknownSource = 0, ready = false}
    local journal = C_MountJournal
    if not (journal and journal.GetMountIDs and journal.GetMountInfoByID) then return rows, counts end
    local ids = journal.GetMountIDs()
    if type(ids) ~= "table" or not next(ids) then return rows, counts end

    local mountIDs = {}
    for _, id in pairs(ids) do mountIDs[id] = true end
    -- Include reviewed mounts even if a journal view excludes them.
    for id in pairs(catalog) do mountIDs[id] = true end

    local hasJournalData, incomplete = false, false
    local faction = UnitFactionGroup("player")
    local _, class = UnitClass("player")
    local lower = strlower or string.lower
    query = lower((query or ""):match("^%s*(.-)%s*$"))
    for id in pairs(mountIDs) do
        local name, spell, icon, _, _, sourceType, _, factionSpecific, factionID, hidden, collected = journal.GetMountInfoByID(id)
        if name and type(collected) == "boolean" then hasJournalData = true end
        local data = catalog[id]
        local source = data and sources[data.source]
        local kind = source and source.kind or "unknown"
        local paid = kind == "shop" or kind == "access" or sourceType == 10
        local mountFaction = factionSpecific and journalFactions[factionID] or nil
        if source then mountFaction = source.faction end
        local mountClass = source and source.class
        local inScope = accountWide or (not mountFaction or mountFaction == faction)
            and (not mountClass or mountClass == class)
        local visible = source or collected or not hidden and name and not name:match("^%[PH%]")
        if name and inScope and visible and (showPaid or not paid) then
            local known = source ~= nil
            counts.total = counts.total + 1
            if collected then counts.owned = counts.owned + 1 end
            if collected or known then counts.target = counts.target + 1 end
            if not known then counts.unknownSource = counts.unknownSource + 1 end
            if known and collected == nil then incomplete = true end

            local item = data and data.item
            local entry = {
                id = id, name = name, icon = icon, item = item, spell = spell, kind = kind,
                source = data and data.source, level = data and data.level, faction = mountFaction, class = mountClass,
                point = source and (source.point or source.points and source.points[faction]),
                status = collected and "owned" or not known and "unverified" or collected == false and "missing" or "unknown",
            }
            if not onlyMissing or entry.status == "missing" then
                local itemName = query ~= "" and item and C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(item)
                local kindLabel = kind == "pvp" and L("mounts.kind.pvp") or L("pets.kind." .. kind)
                if query == "" or tostring(id) == query or (spell and tostring(spell) == query) or (item and tostring(item) == query)
                    or lower(name):find(query, 1, true) or (itemName and lower(itemName):find(query, 1, true))
                    or lower(kindLabel):find(query, 1, true)
                    or lower(Mounts.SourceText(entry)):find(query, 1, true) then
                    rows[#rows + 1] = entry
                end
            end
        end
    end
    counts.ready = hasJournalData and not incomplete
    table.sort(rows, function(a, b)
        if a.name ~= b.name then return a.name < b.name end
        return a.id < b.id
    end)
    return rows, counts
end
