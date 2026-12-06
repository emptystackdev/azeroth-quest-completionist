-- Mount IDs match the Forever Mount DB2 (1.60.1.71309). See README.md for source verification.
local _, KH = ...
local sources = {
    horses = {kind = "vendor", faction = "Alliance", point = {map = 1429, x = 84.0, y = 65.4, title = "Katie Hunter"}},
    black_horse = {kind = "vendor", faction = "Alliance", point = {map = 1437, x = 8.6, y = 54.6, title = "Unger Statforth"}},
    rams = {kind = "vendor", faction = "Alliance", point = {map = 1426, x = 63.6, y = 50.6, title = "Veron Amberstill"}},
    cats = {kind = "vendor", faction = "Alliance", point = {map = 1457, x = 38.6, y = 15.6, title = "Lelanai"}},
    striders = {kind = "vendor", faction = "Alliance", point = {map = 1426, x = 49.2, y = 48.0, title = "Milli Featherwhistle"}},
    raptors = {kind = "vendor", faction = "Horde", point = {map = 1411, x = 55.2, y = 75.6, title = "Zjolnir"}},
    wolves = {kind = "vendor", faction = "Horde", point = {map = 1454, x = 69.4, y = 12.4, title = "Ogunaro Wolfrunner"}},
    kodos = {kind = "vendor", faction = "Horde", point = {map = 1412, x = 46.6, y = 62.0, title = "Harb Clawhoof"}},
    lavender = {kind = "vendor", faction = "Horde", point = {map = 1442, x = 46.0, y = 59.8, title = "Tylana Clawhoof"}},
    skeletal = {kind = "vendor", faction = "Horde", point = {map = 1420, x = 59.8, y = 52.6, title = "Zachariah Post"}},
    galestriders = {kind = "access", point = {map = 2521, x = 53.8, y = 81.2, title = "Genn Fairweather"}},
    pack_kodo = {kind = "vendor", points = {
        Alliance = {map = 1433, x = 10.0, y = 73.0, title = "Huey Sunnydale"},
        Horde = {map = 1413, x = 42.0, y = 34.0, title = "Okamache"},
    }},
    frostwolf = {kind = "pvp", faction = "Horde"},
    stormpike = {kind = "pvp", faction = "Alliance"},
    war_horde = {kind = "pvp", faction = "Horde"},
    war_alliance = {kind = "pvp", faction = "Alliance"},
    wintersaber = {kind = "vendor", faction = "Alliance"},
    deathcharger = {kind = "drop"},
    spectral_bear = {kind = "legacy"},
    prideclaw = {kind = "shop"},
    loyal_companion = {kind = "shop"},
    felsteed = {kind = "quest", class = "WARLOCK"},
    dreadsteed = {kind = "quest", class = "WARLOCK"},
    warhorse = {kind = "quest", class = "PALADIN", faction = "Alliance"},
    charger = {kind = "quest", class = "PALADIN", faction = "Alliance"},
    forsaken_warhorse = {kind = "quest", class = "PALADIN", faction = "Horde"},
    forsaken_charger = {kind = "quest", class = "PALADIN", faction = "Horde"},
}
KH.MountSources = sources

local catalog = {}
KH.MountData = catalog

local function add(source, ridingLevel, mounts)
    for _, mount in ipairs(mounts) do
        local id, item = mount[1], mount[2]
        catalog[id] = {source = source, level = ridingLevel, item = item}
    end
end

add("horses", 40, {{6, 5656}, {11, 2414}, {18, 5655}})
add("horses", 60, {{91, 18776}, {92, 18778}, {93, 18777}})
add("black_horse", 40, {{9, 2411}})
add("rams", 40, {{21, 5864}, {24, 5873}, {25, 5872}})
add("rams", 60, {{94, 18786}, {95, 18787}, {96, 18785}})
add("cats", 40, {{26, 8631}, {31, 8632}, {34, 8629}, {2995, 274706}})
add("cats", 60, {{85, 18767}, {87, 18766}, {107, 18902}})
add("striders", 40, {{39, 8563}, {40, 8595}, {43, 13321}, {58, 13322}})
add("striders", 60, {{88, 18774}, {89, 18773}, {90, 18772}})
add("raptors", 40, {{27, 8588}, {36, 8591}, {38, 8592}})
add("raptors", 60, {{97, 18788}, {98, 18789}, {99, 18790}})
add("wolves", 40, {{12, 1041}, {14, 1132}, {19, 5665}, {20, 5668}})
add("wolves", 60, {{104, 18796}, {105, 18797}, {106, 18798}})
add("kodos", 40, {{71, 15277}, {72, 15290}, {3037, 275993}})
add("kodos", 60, {{101, 18793}, {102, 18795}, {103, 18794}})
add("lavender", 40, {{3089, 277960}})
add("skeletal", 40, {{65, 13331}, {66, 13332}, {67, 13333}, {3038, 276063}})
add("skeletal", 60, {{68, 13334}, {100, 18791}, {2996, 274799}})
add("galestriders", 40, {{2955, 269681}, {2958, 269683}, {2997, 274930}})
add("galestriders", 60, {{2952, 269671}, {2954, 269678}, {2998, 274933}})
add("pack_kodo", 60, {{3067, 262766}})
add("frostwolf", nil, {{108, 19029}})
add("stormpike", nil, {{109, 19030}})
add("war_horde", nil, {{76, 18247}, {79, 18246}, {80, 18248}, {82, 18245}})
add("war_alliance", nil, {{75, 18241}, {77, 18243}, {78, 18244}, {81, 18242}})
add("wintersaber", nil, {{55, 13086}})
add("deathcharger", 60, {{69, 13335}})
add("spectral_bear", 60, {{3085, 277718}})
add("prideclaw", nil, {{3111, 280544}})
add("loyal_companion", nil, {{3130, 280611}})
add("felsteed", 40, {{17}})
add("dreadsteed", 60, {{83}})
add("warhorse", 40, {{41}})
add("charger", 60, {{84}})
add("forsaken_warhorse", 40, {{2923}})
add("forsaken_charger", 60, {{3001}})
