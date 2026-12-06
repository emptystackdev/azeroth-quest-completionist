local _, KH = ...
local L = KH.Locale.Text
local catalog, sources = KH.CompanionData, KH.CompanionSources
local Companions = {}
KH.Companions = Companions

local paidKinds = {shop = true, subscription = true, edition = true, access = true}
local historicalKinds = {edition = true, historical = true}

local function readCollection()
    local journal = C_PetJournal
    if not (journal and journal.GetOwnedPetIDs and journal.GetPetInfoTableByPetID) then
        return {}, false
    end
    local ids = journal.GetOwnedPetIDs()
    if type(ids) ~= "table" then return {}, false end

    local owned, ready = {}, true
    for _, petID in ipairs(ids) do
        local info = journal.GetPetInfoTableByPetID(petID)
        if info and info.speciesID then
            owned[info.speciesID] = info
        else
            ready = false
        end
    end
    return owned, ready
end

function Companions.ItemName(item)
    return C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(item)
end

local function speciesInfo(id)
    local journal = C_PetJournal
    return journal and journal.GetPetInfoTableBySpeciesID and journal.GetPetInfoTableBySpeciesID(id)
end

function Companions.ModelInfo(entry)
    local info = speciesInfo(entry.id)
    local journal = C_PetJournal
    local display = entry.display or (info and info.displayID)
    if (not display or display <= 0) and journal and journal.GetDisplayIDByIndex then
        display = journal.GetDisplayIDByIndex(entry.id, 1)
    end
    local sceneID = journal and journal.GetPetModelSceneInfoBySpeciesID and journal.GetPetModelSceneInfoBySpeciesID(entry.id)
    return display, entry.creature or (info and info.creatureID), sceneID
end

function Companions.SourceText(entry)
    if entry.source then
        local text = L("pets.source." .. entry.source)
        return sources[entry.source].tradeable and text .. " " .. L("pets.tradeable") or text
    end
    local info = speciesInfo(entry.id)
    if info and info.sourceText and info.sourceText:find("%S") then return info.sourceText end
    return L("pets.source_unknown")
end

function Companions.List(showPaid, onlyMissing, query, accountWide)
    local owned, ready = readCollection()
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local rows, counts = {}, {total = 0, owned = 0, target = 0, unknownSource = 0, ready = ready}
    local lower = strlower or string.lower
    query = lower((query or ""):match("^%s*(.-)%s*$"))

    local function add(id, pet)
        local source = sources[pet.source]
        local kind = source and source.kind or "unknown"
        local petFaction = source and source.faction
        if not accountWide and faction and petFaction and petFaction ~= faction then return end
        if not showPaid and paidKinds[kind] then return end

        local info = owned[id]
        local historical = historicalKinds[kind]
        if historical and not info then return end

        local confirmed = source and not historical
        counts.total = counts.total + 1
        if info then counts.owned = counts.owned + 1 end
        if info or confirmed then counts.target = counts.target + 1 end
        if not confirmed and not historical then counts.unknownSource = counts.unknownSource + 1 end
        if onlyMissing and (info or not ready or not confirmed) then return end

        local name = info and info.name or pet.name
        local itemName = query ~= "" and pet.item and Companions.ItemName(pet.item)
        if query ~= "" and tostring(id) ~= query and not (pet.item and tostring(pet.item) == query)
            and not lower(name):find(query, 1, true) and not lower(pet.name):find(query, 1, true)
            and not (itemName and lower(itemName):find(query, 1, true))
            and not (source and lower(L("pets.source." .. pet.source)):find(query, 1, true))
            and not lower(L("pets.kind." .. kind)):find(query, 1, true) then return end

        rows[#rows + 1] = {
            id = id, name = name, icon = info and info.icon or pet.icon,
            item = pet.item, display = info and info.displayID,
            creature = info and info.creatureID or pet.creature,
            kind = kind, source = pet.source, faction = petFaction, point = source and source.point,
            status = info and "owned" or not confirmed and "unverified" or ready and "missing" or "unknown",
        }
    end

    for id, pet in pairs(catalog) do add(id, pet) end
    for id, info in pairs(owned) do
        if not catalog[id] and info.name then add(id, info) end
    end
    table.sort(rows, function(a, b)
        if a.name ~= b.name then return a.name < b.name end
        return a.id < b.id
    end)
    return rows, counts
end
