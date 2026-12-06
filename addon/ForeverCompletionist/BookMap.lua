local _, KH = ...
local L = KH.Locale.Text
local Books = KH.Books
local template = "ForeverCompletionistLibraryBookPinTemplate"
local icon = "Interface\\Icons\\INV_Misc_Book_09"
local provider
local Pin = {}

local function setMarker(frame, book, spot, status)
    frame.book, frame.spot, frame.status = book, spot, status
    frame.Icon:SetTexture(icon)
    frame.Icon:SetDesaturated(status == "delivered" or status == "held")
end

function Pin:OnAcquired(book, spot, x, y, status)
    setMarker(self, book, spot, status)
    self:SetPosition(x, y)
    self:ApplyCurrentScale()
end

function Pin:OnReleased()
    Pin.OnMouseLeave(self)
    self.book, self.spot, self.status = nil, nil, nil
end

function Pin:OnMouseEnter()
    if not self.book then return end
    KH.UI.ShowTooltip(self, Books.Name(self.book), {
        L("books.status." .. self.status),
        ("%s  %.1f, %.1f"):format(Books.ZoneName(self.spot.map), self.spot.x, self.spot.y),
        L("books.open_card"),
    })
end

function Pin:OnMouseLeave()
    local tooltip = KH.UI.tooltip
    if tooltip and tooltip:IsOwned(self) then KH.UI.HideTooltip() end
end

function Pin:OnClick(button)
    if self.book and button == "LeftButton" then
        Pin.OnMouseLeave(self)
        KH.UI.OpenBook(self.book)
    end
end

-- MapCanvas refreshes pooled pins even when the map opens during combat.
function Pin:CheckMouseButtonPassthrough(...)
    if not self.aqcPassthrough and not InCombatLockdown()
        and MapCanvasPinMixin.CheckMouseButtonPassthrough then
        MapCanvasPinMixin.CheckMouseButtonPassthrough(self, ...)
        self.aqcPassthrough = true
    end
end

function ForeverCompletionistInitializeLibraryBookPin(frame)
    Mixin(frame, MapCanvasPinMixin, Pin)
    frame:UseFrameLevelType("PIN_FRAME_LEVEL_AREA_POI")
    frame:SetIgnoreGlobalPinScale(true)
    frame:SetScalingLimits(1, 1, 1)
end

local function mapMode()
    local mode = KH.settings and KH.settings.bookMapMode
    if mode == "missing" or mode == "all" then return mode end
end

local function eachVisibleSpot(mode, draw)
    if not mode then return end
    for _, book in ipairs(KH.LibraryData.books) do
        local status = Books.Status(book)
        if mode == "all" or status == "missing" or status == "unknown" then
            for _, spot in ipairs(book.spots) do
                if not spot.uncertain then draw(book, spot, status) end
            end
        end
    end
end

local function createProvider()
    provider = CreateFromMixins(MapCanvasDataProviderMixin)

    function provider:RemoveAllData()
        self:GetMap():RemoveAllPinsByTemplate(template)
    end

    function provider:RefreshAllData()
        self:RemoveAllData()
        local canvas = self:GetMap()
        local map = canvas:GetMapID()
        if not map then return end
        eachVisibleSpot(mapMode(), function(book, spot, status)
            local x, y = Books.PinPosition(spot, map)
            if x then canvas:AcquirePin(template, book, spot, x, y, status) end
        end)
    end

    function provider:OnMapChanged()
        self:RefreshAllData()
    end

    WorldMapFrame:AddDataProvider(provider)
end

local MINIMAP_ICON_SIZE = 17
local minimapLayer, minimapCount = nil, 0
local minimapPins, worldSpots = {}, {}

-- Blizzard's world vector is north/west in that order. Both player and book
-- use the same conversion from the map so the markers match the world map.
local function worldLocation(map, position)
    if not position then return end
    local continent, world = C_Map.GetWorldPosFromMapPos(map, position)
    if not world then return end
    local north, west = world:GetXY()
    if north and west then return continent, west, north end
end

local function updateMinimap()
    local radius = C_Minimap.GetViewRadius()
    local width, height = Minimap:GetWidth(), Minimap:GetHeight()
    local map = C_Map.GetBestMapForUnit("player")
    local position = map and C_Map.GetPlayerMapPosition(map, "player")
    local continent, west, north = worldLocation(map, position)
    local rotate = GetCVar and GetCVar("rotateMinimap") == "1"
        and not (C_Minimap.IsRotateMinimapIgnored and C_Minimap.IsRotateMinimapIgnored())
    local heading = 0
    if rotate then heading = GetPlayerFacing and GetPlayerFacing() end
    local ready = radius and radius > 0 and width > MINIMAP_ICON_SIZE and height > MINIMAP_ICON_SIZE
        and continent and heading
    local cos, sin, xScale, yScale, edge, square
    if ready then
        cos, sin = math.cos(heading), math.sin(heading)
        xScale, yScale = width / (2 * radius), height / (2 * radius)
        edge = radius * (1 - MINIMAP_ICON_SIZE / math.min(width, height))
        square = GetMinimapShape and GetMinimapShape() == "SQUARE"
    end
    for i = 1, minimapCount do
        local pin = minimapPins[i]
        local shown = false
        if ready and pin.world.continent == continent then
            local east, up = west - pin.world.west, pin.world.north - north
            local x, y = east * cos + up * sin, up * cos - east * sin
            shown = square and math.max(math.abs(x), math.abs(y)) <= edge
                or x * x + y * y <= edge * edge
            if shown then
                pin:ClearAllPoints()
                pin:SetPoint("CENTER", minimapLayer, "CENTER", x * xScale, y * yScale)
            end
        end
        pin:SetShown(shown)
    end
end

local function newMinimapPin()
    local pin = CreateFrame("Button", nil, minimapLayer, "ForeverCompletionistLibraryBookMarkerTemplate")
    pin:SetSize(MINIMAP_ICON_SIZE, MINIMAP_ICON_SIZE)
    pin:SetScript("OnEnter", Pin.OnMouseEnter)
    pin:SetScript("OnLeave", Pin.OnMouseLeave)
    pin:SetScript("OnHide", Pin.OnMouseLeave)
    pin:SetScript("OnClick", Pin.OnClick)
    return pin
end

local function refreshMinimap(mode)
    if not (mode and Minimap and C_Minimap and C_Minimap.GetViewRadius and C_Map
        and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition and C_Map.GetWorldPosFromMapPos
        and CreateVector2D) then
        if minimapLayer then minimapLayer:Hide() end
        return
    end
    if not minimapLayer then
        minimapLayer = CreateFrame("Frame", nil, Minimap)
        minimapLayer:SetAllPoints()
        minimapLayer:SetFrameLevel(Minimap:GetFrameLevel() + 5)
        local elapsed = 0
        minimapLayer:SetScript("OnUpdate", function(_, dt)
            elapsed = elapsed + dt
            if elapsed < .1 then return end
            elapsed = 0
            updateMinimap()
        end)
    end
    minimapCount = 0
    eachVisibleSpot(mode, function(book, spot, status)
        local world = worldSpots[spot]
        if not world then
            local continent, west, north = worldLocation(spot.map, CreateVector2D(spot.x / 100, spot.y / 100))
            if not continent then return end
            world = {continent = continent, west = west, north = north}
            worldSpots[spot] = world
        end
        minimapCount = minimapCount + 1
        local pin = minimapPins[minimapCount] or newMinimapPin()
        minimapPins[minimapCount] = pin
        pin.world = world
        setMarker(pin, book, spot, status)
    end)
    for i = minimapCount + 1, #minimapPins do
        minimapPins[i]:Hide()
        Pin.OnReleased(minimapPins[i])
    end
    minimapLayer:SetShown(minimapCount > 0)
    if minimapCount > 0 then updateMinimap() end
end

function Books.RefreshMap()
    local mode = mapMode()
    refreshMinimap(mode)
    if not provider and mode and not InCombatLockdown() and WorldMapFrame
        and MapCanvasPinMixin and MapCanvasDataProviderMixin then
        createProvider()
    end
    if provider and WorldMapFrame:IsShown() then provider:RefreshAllData() end
end
