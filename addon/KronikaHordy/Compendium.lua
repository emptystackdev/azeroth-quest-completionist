local _, KH = ...
local Compendium = {}
KH.Compendium = Compendium

local function polishText(text, playerName)
    if type(text) ~= "string" or text == "" then return nil end
    text = text:gsub("%$[Bb]", "\n")
    text = text:gsub("%$[Nn]", function() return playerName or "" end)
    local female = type(UnitSex) == "function" and UnitSex("player") == 3
    text = text:gsub("%$[Gg]([^:;]*):([^;]*);", function(male, feminine)
        return female and feminine or male
    end)
    if text:find("%S") then return text end
end

function Compendium.PolishQuest(id, playerName)
    local db = _G.ForeverRosettaStoneDB
    if type(db) ~= "table" or db.apiVersion ~= 3 or type(db.GetQuest) ~= "function" then return nil end
    local ok, row = pcall(db.GetQuest, db, id, "plPL")
    if ok and type(row) == "table" then
        local description, summary = polishText(row.description, playerName), polishText(row.summary, playerName)
        if description or summary then
            return {
                description = description,
                summary = summary,
                source = row.hasAITranslation and "Forever Rosetta Stone · tłumaczenie z pomocą AI"
                    or "Forever Rosetta Stone",
            }
        end
    end
    return nil
end

local function sameMap(points)
    local result, seen = {}, {}
    for _, point in ipairs(points) do
        if point.map == points[1].map then
            local key = string.format("%.2f:%.2f", point.x, point.y)
            if not seen[key] then
                seen[key] = true
                result[#result + 1] = point
            end
        end
    end
    return result
end

function Compendium.OpenMap(points)
    local first = points[1]
    if not first then return false end
    if InCombatLockdown() then return false, "combat" end
    local installed = false
    if type(TomTom) == "table" and type(TomTom.AddWaypoint) == "function" then
        local marks = sameMap(points)
        for i = 1, math.min(6, #marks) do
            local point = marks[i]
            local ok, id = pcall(TomTom.AddWaypoint, TomTom, point.map, point.x / 100, point.y / 100,
                {title = point.title, source = KH.displayName, persistent = false, crazy = i == 1, silent = true})
            if ok and id then installed = true end
        end
    end
    if not installed and C_Map and UiMapPoint and type(UiMapPoint.CreateFromCoordinates) == "function"
        and type(C_Map.CanSetUserWaypointOnMap) == "function" and type(C_Map.SetUserWaypoint) == "function" then
        local ok, supported = pcall(C_Map.CanSetUserWaypointOnMap, first.map)
        if ok and supported then
            local created, point = pcall(UiMapPoint.CreateFromCoordinates, first.map, first.x / 100, first.y / 100)
            if created and point then
                local set, accepted = pcall(C_Map.SetUserWaypoint, point)
                installed = set and accepted == true
            end
        end
    end
    if installed and C_Map and type(C_Map.OpenWorldMap) == "function" then pcall(C_Map.OpenWorldMap, first.map) end
    return installed
end
