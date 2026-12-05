-- Catalog IDs and location data adapted from Librarian Books Forever 1.3.6.
-- Copyright (c) 2026 Nacho Roca (thoriphes). See Licenses/Librarian-MIT.txt.
-- https://www.curseforge.com/wow/addons/librarian-forever/files/9944606
local _, KH = ...

KH.LibraryData = {
    recipients = {
        librarian = {
            Alliance = {title = "Garion Wendell", map = 1453, x = 37.6, y = 80.8, place = "Mage Quarter"},
            Horde = {title = "Owen Thadd", map = 1458, x = 73.4, y = 33.0, place = "Magic Quarter"},
        },
        late = {
            Alliance = {title = "Jennea Cannon", map = 1453, x = 38.5, y = 79.5, place = "Mage Quarter"},
            Horde = {title = "Oran Snakewrithe", map = 1458, x = 73.5, y = 32.5, place = "Magic Quarter"},
        },
    },
    zones = {
        [1413] = {name = "The Barrens", continent = 1414},
        [1416] = {name = "Alterac Mountains", continent = 1415},
        [1417] = {name = "Arathi Highlands", continent = 1415},
        [1418] = {name = "Badlands", continent = 1415},
        [1419] = {name = "Blasted Lands", continent = 1415},
        [1420] = {name = "Tirisfal Glades", continent = 1415},
        [1421] = {name = "Silverpine Forest", continent = 1415},
        [1422] = {name = "Western Plaguelands", continent = 1415},
        [1423] = {name = "Eastern Plaguelands", continent = 1415},
        [1425] = {name = "The Hinterlands", continent = 1415},
        [1427] = {name = "Searing Gorge", continent = 1415},
        [1428] = {name = "Burning Steppes", continent = 1415},
        [1429] = {name = "Elwynn Forest", continent = 1415},
        [1431] = {name = "Duskwood", continent = 1415},
        [1432] = {name = "Loch Modan", continent = 1415},
        [1434] = {name = "Stranglethorn Vale", continent = 1415},
        [1435] = {name = "Swamp of Sorrows", continent = 1415},
        [1436] = {name = "Westfall", continent = 1415},
        [1437] = {name = "Wetlands", continent = 1415},
        [1439] = {name = "Darkshore", continent = 1414},
        [1441] = {name = "Thousand Needles", continent = 1414},
        [1442] = {name = "Stonetalon Mountains", continent = 1414},
        [1443] = {name = "Desolace", continent = 1414},
        [1444] = {name = "Feralas", continent = 1414},
        [1445] = {name = "Dustwallow Marsh", continent = 1414},
        [1446] = {name = "Tanaris", continent = 1414},
        [1447] = {name = "Azshara", continent = 1414},
        [1448] = {name = "Felwood", continent = 1414},
        [1452] = {name = "Winterspring", continent = 1414},
        [1454] = {name = "Orgrimmar", continent = 1414},
        [1455] = {name = "Ironforge", continent = 1415},
        [1453] = {name = "Stormwind City", continent = 1415},
        [1458] = {name = "Undercity", continent = 1415},
    },
    books = {
        {item = 203755, quest = 79092, title = "Archmage Theocritus' Research Journal", spots = {
            {map = 1429, x = 65.4, y = 70.1, place = "Tower of Azora", object = "Library Book"},
        }},
        {item = 203754, quest = 79091, title = "Archmage Antonidas: The Unabridged Autobiography", spots = {
            {map = 1455, x = 75.7, y = 10.5, object = "Library Book"},
        }},
        {item = 209845, quest = 78142, title = "Bewitchments and Glamours", spots = {
            {map = 1436, x = 45.4, y = 70.4, place = "Moonbrook", object = "Spellbook"},
        }},
        {item = 208860, quest = 79093, title = "Rumi of Gnomeregan: The Collected Works", spots = {
            {map = 1436, x = 52.7, y = 53.8, place = "Sentinel Hill", object = "Gnomish Tome"},
            {map = 1432, x = 35.6, y = 48.9, place = "Thelsamar", object = "Gnomish Tome"},
        }},
        {item = 209849, quest = 78147, title = "Crimes Against Anatomy", spots = {
            {map = 1431, x = 16.6, y = 28.5, place = "The Darkened Bank", object = "Spellbook"},
        }},
        {item = 209850, quest = 78148, title = "Runes of the Sorcerer-Kings", spots = {
            {map = 1432, x = 77.4, y = 14.0, place = "Mo'grosh Stronghold", object = "Scrolls"},
        }},
        {item = 209848, quest = 78146, title = "Goaz Scrolls", spots = {
            {map = 1437, x = 33.6, y = 47.9, place = "Whelgar's Excavation Site", object = "Scrolls"},
        }},
        {item = 209844, quest = 78127, title = "The Dalaran Digest, Vol. 23", spots = {
            {map = 1421, x = 63.5, y = 63.1, place = "Ambermill", object = "Dalaran Digest"},
        }},
        {item = 210177, quest = 79096, title = "Ataeric: On Arcane Curiosities", spots = {
            {map = 1421, x = 43.4, y = 41.2, place = "The Sepulcher", object = "Arcane Secrets"},
        }},
        {item = 208185, quest = 79095, title = "The Apothecary's Metaphysical Primer", spots = {
            {map = 1420, x = 59.4, y = 52.3, place = "Brill", object = "Apothecary Society Primer"},
        }},
        {item = 209843, quest = 78124, title = "Nar'thalas Almanac, Vol. 74", spots = {
            {map = 1439, x = 59.8, y = 22.3, place = "Ruins of Mathystra", object = "Scrolls"},
        }},
        {item = 209847, quest = 78145, title = "Arcanic Systems Manual", spots = {
            {map = 1413, x = 56.3, y = 8.8, place = "The Sludge Fen", object = "Manual"},
        }},
        {item = 208800, quest = 79097, title = "Baxtan: On Destructive Magics", spots = {
            {map = 1413, x = 62.7, y = 36.3, place = "Ratchet", object = "Goblin Tome"},
        }},
        {item = 209846, quest = 78143, title = "Secrets of the Dreamers", spots = {
            {map = 1413, x = 46.0, y = 36.5},
        }},
        {item = 209851, quest = 78149, title = "Fury of the Land", spots = {
            {map = 1442, x = 74.4, y = 85.7, place = "Grimtotem Post", object = "Scrolls"},
        }},
        {item = 207972, quest = 79094, title = "The Lessons of Ta'zo", spots = {
            {map = 1454, x = 38.7, y = 78.4, object = "Ta'zo Mural"},
        }},
        {item = 213165, quest = 79535, title = "Basilisks: Should Petrification be Feared?", spots = {
            {map = 1434, x = 41.4, y = 50.9, place = "Crystalvein Mine", object = "Research Notes"},
        }},
        {item = 215683, quest = 79947, title = "Geomancy: The Stone-Cold Truth", spots = {
            {map = 1441, x = 34.4, y = 40.1, place = "Darkcloud Pinnacle", object = "Scrolls"},
        }},
        {item = 215815, quest = 79948, title = "Defensive Magics 101", spots = {
            {map = 1416, x = 48.4, y = 57.6, place = "Gallows' Corner", object = "Manual"},
        }},
        {item = 215822, quest = 79952, title = "RwlRwlRwlRwl!", spots = {
            {map = 1445, x = 57.2, y = 20.8, place = "Witch Hill", object = "Waterlogged Book"},
        }},
        {item = 215816, quest = 79949, title = "A Web of Lies: Debunking Myths and Legends", spots = {
            {map = 1417, x = 73.6, y = 65.2, place = "Witherbark Village", object = "Scrolls"},
        }},
        {item = 215817, quest = 79950, title = "Demons and You", spots = {
            {map = 1443, x = 55.1, y = 26.2, place = "Thunder Axe Fortress", object = "Mysterious Book"},
        }},
        {item = 215820, quest = 79951, title = "Mummies: A Guide to the Unsavory Undead", spots = {
            {map = 1418, x = 56.7, y = 39.9, object = "Scrolls"},
        }},
        {item = 220345, quest = 81947, title = "Sanguine Sorcery", spots = {
            {map = 1435, x = 70.0, y = 51.0, place = "Pool of Tears"},
        }},
        {item = 220346, quest = 81949, title = "Legends of the Tidesages", spots = {
            {map = 1446, x = 72.7, y = 47.8, place = "Lost Rigger Cove", object = "Book"},
        }},
        {item = 220349, quest = 81953, title = "Stonewrought Design", spots = {
            {map = 1428, x = 29.0, y = 28.9, place = "Blackrock Mountain"},
        }},
        {item = 228134, quest = 84397, title = "Northern Kalimdor - A Comprehensive Guide", late = true, spots = {
            {map = 1448, x = 65.2, y = 3.3, object = "Book"},
        }},
        {item = 228141, quest = 84402, title = "Necromancy 101", late = true, spots = {
            {map = 1422, x = 69.4, y = 72.8, place = "Caer Darrow"},
        }},
        {item = 228135, quest = 84398, title = "A Study of the Light", late = true, spots = {
            {map = 1423, x = 71.8, y = 48.2, place = "Light's Hope Chapel"},
        }},
        {item = 228138, quest = 84400, title = "The Knight and the Lady", late = true, spots = {
            {map = 1423, x = 47.2, y = 42.3, object = "Book"},
        }},
        {item = 228136, quest = 84399, title = "Ka-Boom!", late = true, spots = {
            {map = 1452, x = 60.7, y = 37.7, place = "Everlook"},
        }},
        {item = 215824, quest = 79953, title = "A Luddite's Guide to Caring for Your Demonic Pet", spots = {
            {map = 1435, x = 61.4, y = 22.4, place = "Fallow Sanctuary", object = "Book"},
        }},
        {item = 220347, quest = 81951, title = "The Liminal and the Arcane", spots = {
            -- Game object 441249; the live spawn has conflicting reports.
            {map = 1444, x = 50.6, y = 15.7, uncertain = true, object = "Book"},
        }},
        {item = 220348, quest = 81952, title = "Everyday Etiquette", spots = {
            {map = 1447, x = 20.7, y = 62.0, place = "Haldarr Encampment", object = "Book"},
        }},
        {item = 220350, quest = 81954, title = "Venomous Journeys", spots = {
            {map = 1425, x = 36.0, y = 72.8, place = "Shadra'Alor", object = "Book"},
        }},
        {item = 220352, quest = 81955, title = "A Mind of Metal", spots = {
            {map = 1427, x = 37.8, y = 49.3, place = "The Cauldron", object = "Book"},
        }},
        {item = 220353, quest = 81956, title = "Conjurer's Codex", spots = {
            {map = 1419, x = 55.4, y = 32.2, object = "Book"},
        }},
        {item = 228132, quest = 84395, title = "Undead Potatoes", late = true, spots = {
            {map = 1422, x = 38.2, y = 54.6, place = "Felstone Field", object = "Book"},
        }},
        {item = 228140, quest = 84401, title = "Scourge: Undead Menace or Misunderstood?", late = true, spots = {
            {map = 1423, x = 26.5, y = 15.0, place = "Stratholme bridge", object = "Book"},
        }},
        {item = 228133, quest = 84396, title = "Magma or Lava?", late = true, spots = {
            {map = 1428, x = 26.0, y = 22.0, place = "Blackrock Mountain"},
        }},
    },
}
