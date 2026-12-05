local _, KH = ...
local L = KH.Locale.Text
local Books = KH.Books
local template = "AQCLibraryBookPinTemplate"
local icon = "Interface\\Icons\\INV_Misc_Book_09"
local provider
local Pin = {}

function Pin:OnAcquired(book, spot, x, y, status)
    self.book, self.spot, self.status = book, spot, status
    self.Icon:SetTexture(icon)
    self.Icon:SetDesaturated(status == "delivered" or status == "held")
    self:SetPosition(x, y)
end

function Pin:OnReleased()
    self.book, self.spot, self.status = nil, nil, nil
end

function Pin:OnMouseEnter()
    if not self.book then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:AddLine(Books.Name(self.book))
    GameTooltip:AddLine(L("books.status." .. self.status), 1, 1, 1)
    GameTooltip:AddLine(("%s  %.1f, %.1f"):format(Books.ZoneName(self.spot.map), self.spot.x, self.spot.y), 1, 1, 1)
    GameTooltip:AddLine(L("books.open_card"), .85, .79, .66)
    GameTooltip:Show()
end

function Pin:OnMouseLeave()
    if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
end

function Pin:OnClick(button)
    if self.book and button == "LeftButton" then
        self:OnMouseLeave()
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

function AQCInitializeLibraryBookPin(frame)
    Mixin(frame, MapCanvasPinMixin, Pin)
    frame:UseFrameLevelType("PIN_FRAME_LEVEL_AREA_POI")
end

local function mapMode()
    local mode = KH.settings and KH.settings.bookMapMode
    if mode == "missing" or mode == "all" then return mode end
end

local function createProvider()
    provider = CreateFromMixins(MapCanvasDataProviderMixin)

    function provider:RemoveAllData()
        self:GetMap():RemoveAllPinsByTemplate(template)
    end

    function provider:RefreshAllData()
        self:RemoveAllData()
        local mode = mapMode()
        if not mode then return end
        local canvas = self:GetMap()
        local map = canvas:GetMapID()
        if not map then return end
        for _, book in ipairs(KH.LibraryData.books) do
            local status = Books.Status(book)
            if mode == "all" or status == "missing" or status == "unknown" then
                for _, spot in ipairs(book.spots) do
                    local x, y = Books.PinPosition(spot, map)
                    if x then canvas:AcquirePin(template, book, spot, x, y, status) end
                end
            end
        end
    end

    function provider:OnMapChanged()
        self:RefreshAllData()
    end

    WorldMapFrame:AddDataProvider(provider)
end

function Books.RefreshMap()
    if not provider and mapMode() and not InCombatLockdown() and WorldMapFrame
        and MapCanvasPinMixin and MapCanvasDataProviderMixin then
        createProvider()
    end
    if provider and WorldMapFrame:IsShown() then provider:RefreshAllData() end
end
