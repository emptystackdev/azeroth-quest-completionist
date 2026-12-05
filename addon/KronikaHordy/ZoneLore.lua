local _, KH = ...

-- Chapter text describes the world and points to quest cards by ID.
-- reviewedQuestPackage marks a completed editorial pass across both factions.
KH.ZoneLore = {
    [1] = { -- Dun Morogh
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Krajobraz po wojnie krasnoludów",
                text = "Dun Morogh otacza Ironforge, o które po śmierci króla Modimusa walczyły trzy klany. Bronzebeard utrzymali stolicę, Wildhammer i Dark Iron założyli własne siedziby. W Forever wyprawa do Old Ironforge pozwala zejść pod współczesne miasto i zobaczyć, czemu między krasnoludami wciąż mówi się o dawnych rachunkach.",
                quests = {96393, 96395},
            },
            {
                title = "Co dzieje się pod śniegiem",
                text = "Z Kharanos widać jeszcze inny konflikt. Trolle Frostmane zasiedliły przejścia w górach, a w dolinach pojawiają się troggi. Zadania zwiadowców pokazują, jak bardzo krasnoludy zależą od kilku dróg między miastem a odciętymi posterunkami.",
                quests = {287},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/War_of_the_Three_Hammers",
            "https://www.60.tools/quests/96393",
            "https://www.60.tools/quests/287",
        },
    },
    [3] = { -- Badlands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Zapis pozostawiony w kamieniu",
                text = "Skaliste pustkowia kryją Uldaman, gdzie tytani zostawili urządzenia i zapis historii swoich tworów. W Kronikach pojawiają się ziemni, przodkowie krasnoludów. W grze trop prowadzi od badaczy i odzyskiwanych przedmiotów do platynowych dysków w głębi wykopalisk.",
                quests = {2202, 2283, 2439},
            },
            {
                title = "Przybysze w Badlands",
                text = "W Kargath Horda ma posterunek pośród ziem troggów, ogrów i smoków. Lotwil i Fuzruk prowadzą tu z kolei próby na fragmentach kamiennych żywiołaków. Ta sama droga prowadzi więc do jednej z najstarszych zagadek Azeroth i do warsztatu badacza, któremu ciągle brakuje części.",
                quests = {710},
            },
        },
        sources = {
            "https://www.60.tools/quests/2439",
            "https://www.60.tools/quests/710",
            "https://warcraft.wiki.gg/wiki/Ironforge_-_the_Awakening_of_the_Dwarves",
        },
    },
    [4] = { -- Blasted Lands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "To, czego strzegła Nethergarde",
                text = "W Przez Mroczny Portal Nethergarde obserwuje przejście, przez które po Drugiej Wojnie wraca zagrożenie z Draenoru. Z twierdzy widać, jak blisko siebie leżą posterunek i portal. Blasted Lands zajmują południową część dawnego Black Morass. Na północ od przełęczy zachowały się bagna zwane dziś Swamp of Sorrows.",
            },
            {
                title = "Dwie wyprawy w spaloną ziemię",
                text = "Kum’isha tkwi po tej stronie portalu i skupia się na kryształach noszonych przez okoliczne stworzenia. Fallen Hero of the Horde prosi zaś o pomoc w sprawie demonów i ludzi, z którymi walczył. Jeden zaczyna od przedmiotów, drugi od rachunku z przeszłości.",
                quests = {2521, 3501, 3628},
            },
        },
        sources = {
            "https://www.simonandschuster.net/books/World-of-Warcraft-Beyond-the-Dark-Portal/Aaron-Rosenberg/WORLD-OF-WARCRAFT/9781416550860",
            "https://warcraft.wiki.gg/wiki/Black_Morass",
            "https://www.60.tools/quests/2521",
            "https://www.60.tools/quests/3628",
        },
    },
    [8] = { -- Swamp of Sorrows
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Orkowy posterunek i świątynia pod wodą",
                text = "W pierwszym Warcrafcie Stonard należy do orkowych osad na bagnach. W czasach Forever ta sama nazwa oznacza posterunek Hordy, który utrzymuje kontakty z Kargath i wymienia zapasy z The Harborage. W środku bagien Atal’ai trzymają się świątyni zatopionej przez Yserę, która próbowała powstrzymać kult Hakkara.",
                quests = {1418, 1424, 1445},
            },
            {
                title = "Mała umowa po wielkich wojnach",
                text = "Dar umawia się z draenei z The Harborage na wymianę zapasów za ryby. Gdy ginie kurier, warto pamiętać, o co naprawdę toczy się sprawa. Dotrzymanie umowy wymaga, żeby członkowie Hordy i draenei z dwóch osobnych osad zajęli się tym samym problemem.",
                quests = {93663},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Stonard_(WC1_Orc)",
            "https://warcraft.wiki.gg/wiki/Temple_of_Atal%27Hakkar",
            "https://www.60.tools/quests/93663",
        },
    },
    [10] = { -- Duskwood
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Straż złożona z sąsiadów",
                text = "Duskwood leży o krok od spokojniejszych dróg Elwynn. Ludzie z Darkshire utrzymują własną Nocną Straż, kiedy na drogach mnożą się nieumarli i wilkołaki. Los Morgana Ladimore’a poznajesz przez miejscową straż i zapiski o jego rodzinie. To historia żołnierza wracającego z wojen do domu, którego już nie pamięta takim, jakim go zostawił.",
                quests = {227, 228},
            },
            {
                title = "Czego chce pustelnik z Raven Hill",
                text = "Abercrombie prosi o kwiaty, jedzenie i rozmaite przysługi, przez które poznajesz ludzi mieszkających przy skraju lasu. Jego zlecenia zyskują inne znaczenie, gdy zestawi się je z tym, co o pustelniku wiedzą mieszkańcy. Warto czytać jego prośby w kolejności.",
                quests = {156, 159},
            },
        },
        sources = {
            "https://www.60.tools/quests/227",
            "https://www.60.tools/quests/228",
            "https://www.60.tools/quests/156",
            "https://www.60.tools/quests/159",
        },
    },
    [11] = { -- Wetlands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Dragonmaw po Drugiej Wojnie",
                text = "W Falach Ciemności orkowie latali na czerwonych smokach. W Wetlands wciąż można spotkać oddziały Dragonmaw przy ruinach Dun Algaz i na drogach ku Grim Batol. Zależnie od tego, do kogo trafisz z meldunkiem, spotkasz ludzi badających pozycje orków albo chcących odzyskać wykopaliska spod ich nosa.",
                quests = {95663, 95682},
            },
            {
                title = "Co przerwano na wykopaliskach",
                text = "Nieumarli krasnoludowie utrudniają Whelgarowi odzyskanie znalezisk ze starego stanowiska. Forever ma też osobną linię zaginionej ekspedycji, która prowadzi przez mokradła do Excavation Site. Znalezisko może skończyć na biurku badacza albo w rękach kogoś z drugiego kontynentu, kto potrafi wyjaśnić jego pochodzenie.",
                quests = {299, 95646, 95647, 95664},
            },
        },
        sources = {
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://www.60.tools/quests/299",
            "https://www.60.tools/quests/95682",
            "https://www.60.tools/quests/95664",
        },
    },
    [12] = { -- Elwynn Forest
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Jak blisko wojna podeszła pod Stormwind",
                text = "W kampanii ludzi pierwszego Warcrafta okolice Northshire były jednym z miejsc walk o Stormwind. W Forever wracasz do odbudowanej krainy. Przy klasztorze martwią się koboldami w kopalni, a już przy Goldshire straż trafia na ślady bractwa w czerwonych chustach.",
                quests = {7, 15, 18},
            },
            {
                title = "Przez most do Westfall",
                text = "Z urzędowych raportów w Elwynn wyłania się sieć Defias. Rozmowy w karczmie i po strażnicach prowadzą do ludzi, którzy słyszeli więcej po drugiej stronie granicy. Jeśli historia kopalń wydaje się zbyt mała jak na spisek, idź tropem zapisków do Sentinel Hill.",
                quests = {65},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Northshire_Abbey_(WC1_Human)",
            "https://www.60.tools/quests/18",
            "https://www.60.tools/quests/65",
        },
    },
    [14] = { -- Durotar
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Dlaczego Durotar nosi imię Durotana",
                text = "Thrall nazwał nową krainę na cześć swego ojca, wodza Frostwolf. Z Powstania Hordy znasz już Durotana z czasów poprzedzających przejście przez portal. W samym Durotarze jego imię zostało na mapie, a kolejne pokolenie orków zaczyna życie przy Razor Hill i stawia pierwsze kroki ku Orgrimmarowi.",
            },
            {
                title = "Dom na brzegu, wyspy w rękach Zalazane’a",
                text = "Od Sen’jin Village widać Echo Isles. Trolle Darkspear mieszkają na wybrzeżu, ponieważ Zalazane przejął ich dawne siedziby i podporządkował sobie część mieszkańców. Przy Razor Hill pojawia się inna sprawa. Zaginione dostawy i Burning Blade pokazują, ilu rywali ma Horda również na własnym brzegu.",
                quests = {818, 826, 834, 5728},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Durotar",
            "https://www.60.tools/quests/826",
            "https://www.60.tools/quests/834",
        },
    },
    [15] = { -- Dustwallow Marsh
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Jaina po drugiej stronie morza",
                text = "Theramore jest siedzibą ludzi, którzy pod wodzą Jainy przeprawili się z Lordaeronu do Kalimdoru. Dla przybysza Hordy drugim punktem odniesienia jest Brackenwall Village. To dlatego spalona karczma przy trakcie ma znaczenie dla obu stron. Każda zbiera własne relacje i szuka kogoś, kto rozpozna pozostawione przedmioty.",
                quests = {1251, 1261},
            },
            {
                title = "Bagna poza drogą do Theramore",
                text = "U Jarla w Swamplight Manor zaczyna się od drobnych przysług, podczas gdy wzdłuż wybrzeża krążą tropy znacznie poważniejszej sprawy. W Forever wieści o sekretnym więzieniu prowadzą w stronę Alcaz. Brackenwall i Theramore mają więc powody, żeby obserwować także to, co dzieje się daleko od głównej drogi.",
                quests = {1206, 1218, 95262, 95309},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Theramore_Isle",
            "https://www.60.tools/quests/1251",
            "https://www.60.tools/quests/95262",
            "https://www.60.tools/quests/95309",
        },
    },
    [16] = { -- Azshara
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Wybrzeże nazwane po królowej",
                text = "Przed Wielkim Rozłamem w tej części Kalimdoru stały osady nocnych elfów. Nazwa Azshara zachowała pamięć o ich królowej, a ruiny Eldarath i obecność naga przypominają, jaka historia tkwi pod tym wybrzeżem. Jediga z Hordy wysyła cię po tablice z Eldarath właśnie dlatego, że wiedza wciąż leży w gruzach.",
                quests = {3517},
            },
            {
                title = "Kim jest swój człowiek w obozie elfów",
                text = "W Betrayed sprawa zaczyna się od poszukiwania wysłannika z Undercity wśród elfów w Azsharze. Od północy dochodzi wątek furbolgów Blackmaw. Forever pozwala podejść do lasu od ich strony, zamiast widzieć furbolgi wyłącznie jako grupy przy drogach.",
                quests = {3505, 92065, 92343},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Azshara_(zone)",
            "https://www.60.tools/quests/3517",
            "https://www.60.tools/quests/3505",
            "https://www.60.tools/quests/92065",
        },
    },
    [17] = { -- The Barrens
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Drogi, których osady potrzebują do życia",
                text = "Crossroads stoi pośrodku Barrens, Ratchet łączy ląd z handlem morskim, a Camp Taurajo patrzy na południe. Centaury zagrażają osadom i karawanom. Na wybrzeżu gobliny zabiegają o działające szlaki mimo piratów i problemów, do których potrafią doprowadzić własne wynalazki.",
                quests = {863, 871},
            },
            {
                title = "Oaza, która miała zazielenić Barrens",
                text = "Druid Naralex chciał przywrócić życie suchej krainie, czerpiąc ze Szmaragdowego Snu. W Wailing Caverns jego uczniowie stali się częścią zagrożenia dla okolicznych oaz. Kiedy po wyjściu niesiesz Glowing Shard z pomocą ludzi z Ratchet, badanie jaskini okazuje się początkiem sprawy, którą chcą usłyszeć inni druidzi.",
                quests = {914, 6981},
            },
        },
        sources = {
            "https://www.60.tools/quests/863",
            "https://www.60.tools/quests/871",
            "https://www.60.tools/quests/914",
            "https://www.60.tools/quests/6981",
        },
    },
    [25] = { -- Blackrock Mountain
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Góra, przy której upadł Lothar",
                text = "W Falach Ciemności Blackrock Spire jest miejscem bitwy Lothara z Orgrimem. Wędrówka między Burning Steppes a Searing Gorge prowadzi przez tę samą górę. To także miejsce związane z dużo starszą wojną krasnoludów i przybyciem Ragnarosa.",
            },
            {
                title = "Władza na dole i u góry",
                text = "W podziemiach Dark Iron trzymają własne miasto, kuźnie i więzienie. W górnej twierdzy działa inny ośrodek władzy Blackrock. Zlecenia od ducha Franclorna i rozkazy z Kargath prowadzą w dwie różne strony tej samej góry.",
                quests = {3801, 4903, 4974},
            },
        },
        sources = {
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://warcraft.wiki.gg/wiki/War_of_the_Three_Hammers",
            "https://www.60.tools/quests/3801",
            "https://www.60.tools/quests/4903",
        },
    },
    [28] = { -- Western Plaguelands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Spichlerz Lordaeronu i kotły Plagi",
                text = "Andorhal było ważnym ośrodkiem handlu zbożem w Lordaeronie. W Forever pola przy drogach zajmuje Plaga. Przy zadaniach z kotłami najpierw zdobywasz dostęp do każdej farmy, a potem próbujesz zmienić to, co rozchodzi się z kotła po okolicy.",
                quests = {5096, 5228},
            },
            {
                title = "Co zostało z rodu Barovów",
                text = "Nad jeziorem stoi Caer Darrow, dawna wyspa rodu Barovów. Spadkobiercy chcą odzyskać dokumenty własności z Scholomance. Nazwy spisanych dóbr pozwalają zrozumieć, jak daleko poza samą wyspę sięgał majątek rodziny.",
                quests = {5341, 5343},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Andorhal",
            "https://www.60.tools/quests/5228",
            "https://www.60.tools/quests/5341",
            "https://www.60.tools/quests/5343",
        },
    },
    [33] = { -- Stranglethorn Vale
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Starsza historia niż port w Booty Bay",
                text = "W dżungli leżą ruiny Gurubashi, a w The Drowned City ślady historii I’lalai. Wyprawa po tablice pokazuje obok siebie to, co dało się odczytać na miejscu, i to, co współczesne trolle opowiadają o przeszłości. Więcej o dawnej potędze Gurubashi opowiada również księga The Twin Empires.",
                quests = {95773, 95775},
            },
            {
                title = "Dżungla ma kilka różnych gospodarzy",
                text = "Grom’gol patroluje drogi, Venture Co. wyrąbuje las, a Booty Bay walczy z Bloodsail o swobodę handlu. W obozie Nesingwary’ego nikt na początku nie pyta o te granice. Barnil zbiera strony rękopisu, podczas gdy troje myśliwych urządza własne próby przy tych samych ścieżkach.",
                quests = {595, 604, 185, 190, 194, 338},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/The_Twin_Empires",
            "https://www.60.tools/quests/95775",
            "https://www.60.tools/quests/595",
            "https://www.60.tools/quests/338",
        },
    },
    [36] = { -- Alterac Mountains
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Król, którego decyzję nadal widać na mapie",
                text = "Aiden Perenolde przepuścił Hordę przez góry w Drugiej Wojnie. W Forever pozostała po jego państwie próżnia. W zrujnowanej twierdzy siedzą ogry, a ludzie Syndicate walczą o wpływy. Nagaz i poszukiwania Gol’dira pokazują, czemu Syndicate stanowi też problem dla Hordy.",
                quests = {503, 533, 537},
            },
            {
                title = "Drugie śledztwo pod górą",
                text = "Alterac prowadzi też do Dalaranu, miasta magów znanego z wyprawy przeciw Draenorowi. W grze droga przez Prison Break In i Dalaran Patrols wprowadza w sprawy ludzi strzegących miasta. Blood in the Streets ciągnie śledztwo w stronę kanałów i wyprawy do City of Dalaran.",
                quests = {544, 545, 92434, 96984},
            },
        },
        sources = {
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://www.simonandschuster.net/books/World-of-Warcraft-Beyond-the-Dark-Portal/Aaron-Rosenberg/WORLD-OF-WARCRAFT/9781416550860",
            "https://www.60.tools/quests/537",
            "https://www.60.tools/quests/92434",
        },
    },
    [38] = { -- Loch Modan
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Jezioro utrzymane przez krasnoludy",
                text = "Nad Loch Modan zapora Stonewrought zatrzymuje wodę spływającą ze wschodnich gór. Od strony Wetlands widać jej rozmiar, od Thelsamar znaczenie dla tutejszych osad. Te same drogi prowadzą na północ ku Menethil, gdzie w czasach wojny liczyło się każde bezpieczne przejście dla ludzi i zaopatrzenia.",
            },
            {
                title = "Wykopaliska za jeziorem",
                text = "Ironband próbuje dokończyć pracę pośród troggów, a straż pilnuje przełęczy. Gdy zabierasz z wykopu idole i raport, możesz prześledzić drogę znaleziska do większej wyprawy. Krasnoludowie odkopują w ten sposób fragmenty własnego pochodzenia opisane dalej w Uldaman.",
                quests = {224, 267, 297, 298, 2439},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Stonewrought_Dam",
            "https://www.60.tools/quests/297",
            "https://www.60.tools/quests/298",
            "https://www.60.tools/quests/2439",
        },
    },
    [40] = { -- Westfall
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Kraina, która wystawiła własną milicję",
                text = "Po odbudowie Stormwind mieszkańcy Westfall wciąż potrzebują ochrony na farmach. Gryan Stoutmantle organizuje milicję w Sentinel Hill. Prośby o odparcie bandytów nabierają znaczenia, kiedy zobaczysz puste zabudowania i dawnych rolników, których jedyny stały patrol stoi tutaj.",
                quests = {12, 13},
            },
            {
                title = "Co ma Moonbrook do odbudowy Stormwind",
                text = "Za Defias stoją kamieniarze związani z odbudową Stormwind i sporem o zapłatę. Tutejsze śledztwo pokazuje drogę od czerwonych chust na farmach do organizacji ukrytej pod Moonbrook. Wątek, który zaczyna się na gościńcu, ma drugi koniec wewnątrz murów odbudowanej stolicy.",
                quests = {65, 132, 166, 373},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Stonemasons_Guild",
            "https://www.60.tools/quests/12",
            "https://www.60.tools/quests/65",
            "https://www.60.tools/quests/373",
        },
    },
    [41] = { -- Deadwind Pass
        noQuestPool = true,
        chapters = {
            {
                title = "Wieża, przy której kończą się zwykłe drogi",
                text = "Deadwind Pass łączy Duskwood z bagnami na wschodzie. Z dna wąwozu widać Karazhan, dawną siedzibę Medivha. W pierwszym Warcrafcie wieża jest celem wyprawy ludzi. Z książki Ostatni Strażnik można znać ją jako dom, w którym młody Khadgar miał uczyć się od maga, zanim poznał jego rolę w otwarciu portalu.",
            },
            {
                title = "To, co widać podczas przejazdu",
                text = "Na południu przy wieży zostały zabudowania i ślady po ludziach, którzy dawniej tu mieszkali. Można przystanąć nad drogą i zobaczyć, czemu Karazhan jest tak łatwo przeoczyć w drodze ze Stormwind na wschód, mimo że wydarzenia z nim związane dotyczą obu stron gór.",
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Karazhan_(WC1_Human)",
            "https://warcraft.wiki.gg/wiki/The_Last_Guardian_(History_of_Warcraft)",
            "https://warcraft.wiki.gg/wiki/Deadwind_Pass",
        },
    },
    [44] = { -- Redridge Mountains
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Lakeshire stoi na drodze do Blackrock",
                text = "Most w Lakeshire utrzymuje połączenie osady z Elwynn, choć z gór schodzą gnolle i oddziały Blackrock. W Ruins of Stonewatch widać, jak blisko podeszli orkowie. Zlecenia straży dotyczą i samego utrzymania drogi, i dotarcia do ludzi kierujących najazdami.",
                quests = {20, 124, 126, 180},
            },
            {
                title = "Góry na mapie Pierwszej Wojny",
                text = "W pierwszym Warcrafcie Redridge pojawia się jako miejsce najazdów orków. W Forever dawna granica nabiera nowego kształtu, gdy boczna droga z kierunku Burning Steppes prowadzi w głąb Riverglades. Po chwili krajobraz przestaje wyglądać jak zaplecze wielkiej wojny i zaczyna przypominać pogranicze pełne własnych osad.",
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Redridge_Mountains",
            "https://www.60.tools/quests/20",
            "https://www.60.tools/quests/180",
            "https://www.youtube.com/watch?v=hTCBfrFZ2qU",
        },
    },
    [45] = { -- Arathi Highlands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Państwo Thoradina i imię Doomhammera",
                text = "Nazwa Arathi przypomina o Arathorze, dawnym państwie ludzi, i Thoradinie, który zjednoczył jego plemiona. Stromgarde stoi na ziemiach dawnego Strom. Z kolei Hammerfall upamiętnia Orgrima po wydarzeniach, które nastąpiły już po Drugiej Wojnie. Mur Thoradina i oba posterunki pozwalają zobaczyć, jak odległe epoki zostawiły ślad w jednej krainie.",
            },
            {
                title = "Co jest za murami i za górami",
                text = "W środku krainy kamienne kręgi wiążą żywiołaki, więc znaleziony kryształ nabiera znaczenia dopiero przy kolejnych kręgach. Na południu szlak chowa się pod górami. W Faldir’s Cove załoga Blackwater próbuje odzyskać ładunek i zrozumieć znaleziska, z którymi można potem trafić do Booty Bay.",
                quests = {635, 651, 662, 663, 665},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Arathor_and_the_Troll_Wars",
            "https://warcraft.wiki.gg/wiki/Hammerfall",
            "https://www.60.tools/quests/651",
            "https://www.60.tools/quests/662",
        },
    },
    [46] = { -- Burning Steppes
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Pole bitwy u podnóża góry",
                text = "Armie z Fal Ciemności zmierzyły się pod Blackrock, między innymi na ziemiach, które dziś otaczają płonące zbocza. W Forever podejście od południa prowadzi od śladów dawnej wojny do nowych wart orków. Z Morgan’s Vigil i Flame Crest obie frakcje obserwują ruch wokół tej samej góry.",
            },
            {
                title = "Po co zbiera się esencję smoków",
                text = "Po okolicy wciąż krążą młode czarne smoki. Tinkee bada je przyrządem, który pozwala zebrać esencję, a zlecenia Hordy łączą ruch oddziałów Blackrock z wnętrzem twierdzy. Wędrówka od małych smoków przy drodze po ślady ich opiekunów daje zupełnie inną perspektywę na wojskową kontrolę góry.",
                quests = {4726, 4903},
            },
        },
        sources = {
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://warcraft.wiki.gg/wiki/Burning_Steppes",
            "https://www.60.tools/quests/4726",
            "https://www.60.tools/quests/4903",
        },
    },
    [47] = { -- The Hinterlands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Gryfy z książki wciąż mają tu gniazda",
                text = "W Falach Ciemności Kurdran i Wildhammer walczą na gryfach. W Hinterlands można podejść pod Aerie Peak i zobaczyć bazę tych jeźdźców. Gdy mistrz gryfów szuka zaginionego potomka Swiftwinga, dawna więź klanu z gryfami staje się powodem całej wyprawy po okolicy.",
                quests = {1450, 2988},
            },
            {
                title = "Revantusk po drugiej stronie wzgórz",
                text = "Z plaży osady Revantusk widać, jak blisko przebiega granica między trzema klanami trolli. Witherbark mieszkają w swoich wioskach, a Vilebranch mają siłę do uderzenia z tarasów Jintha’Alor. Wyprawa po starszego Torntuska i śledzenie rytuałów Hexx pokazują, co konflikt znaczy dla jednej wioski.",
                quests = {7844, 7845, 7861, 2933},
            },
        },
        sources = {
            "https://worldofwarcraft.blizzard.com/en-gb/news/9979033/the-library-tides-of-darkness",
            "https://www.60.tools/quests/2988",
            "https://www.60.tools/quests/7845",
            "https://www.60.tools/quests/7861",
        },
    },
    [51] = { -- Searing Gorge
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Dlaczego góra wciąż płonie",
                text = "Searing Gorge leży przy ogniu rozbudzonym przez wezwanie Ragnarosa w wojnie trzech klanów krasnoludów. Dzisiaj Dark Iron drążą Cauldron i utrzymują strażnice wokół rozpadliny. Pochodnia Windblade’a powstaje z tego, co znajdziesz przy ich własnych oddziałach, żywiołakach i wyznawcach Ragnarosa.",
                quests = {3441, 3452},
            },
            {
                title = "Spór wewnątrz Dark Iron",
                text = "W Thorium Point bractwo potrzebuje przepisu na topnik, który wykradł nadzorca Maltorius. Z osobna archeolog Dorius szuka kamieni Suntara i zostawia wiadomość o ekipie przy wykopaliskach. Obie sprawy prowadzą pod rozpadlinę, gdzie łatwo przeoczyć ludzi uwięzionych między kuźniami.",
                quests = {7701, 7722, 3367},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/War_of_the_Three_Hammers",
            "https://www.60.tools/quests/3441",
            "https://www.60.tools/quests/7722",
            "https://www.60.tools/quests/3367",
            "https://legacyofwarcraft.com/db/forever/quest/97487.html",
        },
    },
    [85] = { -- Tirisfal Glades
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Nad dawną stolicą Lordaeronu",
                text = "Kto pamięta dwór Terenasa z Fal Ciemności, może przejść z Brill do ruin miasta, w którym zbierało się Przymierze. Między cmentarzami a młynami mieszkają teraz Forsaken. W Deathknell i Brill uczysz się, że nowa społeczność powstaje wśród ludzi, którzy nadal pamiętają nazwy i drogi starego królestwa.",
                quests = {381, 382},
            },
            {
                title = "Czego chce aptekarz z Brill",
                text = "A New Plague zaczyna się od składników zebranych przy okolicznych stworzeniach. Uczeni traktują zarazę jako narzędzie w walce o przetrwanie, a Scarlet Crusade uznaje zmarłych za wroga. W Forever prośby z Brill prowadzą również z powrotem do powierzchniowych ruin nad Undercity.",
                quests = {367, 368, 92401, 95216},
            },
        },
        sources = {
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://www.60.tools/quests/367",
            "https://www.60.tools/quests/381",
            "https://www.60.tools/quests/92401",
        },
    },
    [130] = { -- Silverpine Forest
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Las między dawnymi królestwami",
                text = "Silverpine leży między Tirisfal a bramą Gilneas. Pyrewood i Shadowfang Keep przypominają o magu Arugalu, który próbował użyć worgenów przeciw Pladze. W grze masz szansę zobaczyć wieś od strony ludzi z The Sepulcher, których najbardziej obchodzi to, czy przez las da się bezpiecznie przeprowadzić własnych zwiadowców.",
                quests = {421, 1014},
            },
            {
                title = "Dom nad jeziorem wygląda niewinnie",
                text = "W okolicach jeziora początek drugiego wątku daje nieznajomy i zapis do oddania Bethorowi Iceshardowi. Próba ustalenia, kim był mieszkaniec wyspy, zmienia się w opowieść o kimś, kto znał tę okolicę, gdy jeszcze należała do żywych.",
                quests = {357, 366},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Arugal",
            "https://www.60.tools/quests/1014",
            "https://www.60.tools/quests/357",
            "https://www.60.tools/quests/366",
        },
    },
    [139] = { -- Eastern Plaguelands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Droga między kaplicą a miastem",
                text = "Light’s Hope Chapel trzyma się pośród ziem, których drogi prowadzą do zniszczonego Stratholme. Ludzie Argent Dawn zajmują posterunki, a ślady Scarlet Crusade prowadzą do osobnych umocnień. Tak można zrozumieć, dlaczego z tej samej krainy jedne zadania prowadzą do grobów, a inne do przygotowań przeciw nekropolii.",
                quests = {6021, 9123},
            },
            {
                title = "Tirion z Drugiej Wojny i rodzina po wojnie",
                text = "Tirion Fordring należy do pierwszego pokolenia paladynów Srebrnej Dłoni. W Eastern Plaguelands spotkanie zaczyna od zwyczajnych próśb związanych z okoliczną zwierzyną. Dopiero jeśli usiądziesz i posłuchasz historii jego rodziny, wyprawa po stary obraz w Stratholme nabierze osobistego sensu.",
                quests = {5542, 5742, 5848},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Tirion_Fordring",
            "https://www.60.tools/quests/9123",
            "https://www.60.tools/quests/5742",
            "https://www.60.tools/quests/5848",
        },
    },
    [141] = { -- Teldrassil
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Nowe drzewo i stare oczekiwania",
                text = "Teldrassil jest drzewem posadzonym przez druidów po wojnie, kiedy nocne elfy musiały znaleźć nowe miejsce dla swoich osad. Dolanaar i Darnassus powstały na jego gałęziach. Zadania od początku pozwalają dostrzec rysę w tym pomyśle. W pozornie spokojnym lesie chorują stworzenia i zmienia się zachowanie Gnarlpine.",
                quests = {459, 475},
            },
            {
                title = "Co zostawiono ukryte w ostępach",
                text = "Sprawa Gnarlpine rozwija się od podejrzeń straży z Dolanaar do szukania reliktów w Barrow Den. Gdy idziesz do kolejnego drzewa albo kurhanu, patrz, co się stało z jego zwykłymi mieszkańcami. To przez nich widać, co na drzewie zaczęło odbiegać od planu druidów.",
                quests = {476, 483},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Teldrassil",
            "https://www.60.tools/quests/475",
            "https://www.60.tools/quests/476",
            "https://www.60.tools/quests/483",
        },
    },
    [148] = { -- Darkshore
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Auberdine i ruiny dawnego wybrzeża",
                text = "Auberdine stoi na wybrzeżu, przy którym zostały ruiny dawnego Kalimdoru. W Bashal’Aran i Ameth’Aran możesz zajrzeć do dawnych osad nocnych elfów. Gdy śledzisz zapiski i duchy w ruinach, docierasz do historii, która zaczęła się długo przed budową domów w Auberdine.",
                quests = {954, 953},
            },
            {
                title = "Czego można się dowiedzieć na plaży",
                text = "Nie wszystkie znaleziska z wybrzeża należą do elfów. Wyrzucone na brzeg stworzenia i szczątki interesują badaczy, a Remtravel potrzebuje ochrony na stanowisku archeologicznym. Auberdine działa dzięki ruchowi wzdłuż brzegu, więc te sprawy szybko wychodzą poza praktyczne pytanie, co morze wyrzuciło dziś na piasek.",
                quests = {4722, 729, 943},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Darkshore",
            "https://www.60.tools/quests/953",
            "https://www.60.tools/quests/4722",
            "https://www.60.tools/quests/729",
        },
    },
    [215] = { -- Mulgore
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Równina, na której taureni mogli osiąść",
                text = "Plemię Cairne’a przez lata wędrowało i odpierało ataki centaurów. Mulgore stało się jego domem, a na płaskowyżach nad równiną wyrosło Thunder Bluff. Na dole młodzi taureni nauczą się tropić zwierzynę i przejść próby, które wiążą ich ze wspólnotą oraz Ziemią-Matką.",
                quests = {747, 750, 776},
            },
            {
                title = "Pamięć o domu zaczyna się od drobiazgów",
                text = "Z Bloodhoof Village widać sąsiedztwo obozowisk quilboarów i miejsc, w których przyjezdni szukają surowców. Zadania przy początku drogi mówią o zachowaniu zwykłego porządku. Jest też prostsza opowieść z Bloodhoof Village. Ahab Wheathoof martwi się o psa Kyle’a, którego ludzie ze wsi naprawdę znają.",
                quests = {780},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Mulgore",
            "https://www.60.tools/quests/776",
            "https://www.wowhead.com/forever/npc=277154/kyle-the-frenzied",
        },
    },
    [267] = { -- Hillsbrad Foothills
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Port dla uchodźców z Fal Ciemności",
                text = "Southshore przyjęło uchodźców ze zniszczonego Stormwind. Możesz dziś spojrzeć na wodę z miejsca, które w książce łączy upadek południowego królestwa z wejściem Lordaeronu do wojny. Pobliskie farmy i młyn pozostają osią konfliktu, chociaż jego strony zmieniły się od czasów, gdy przypływali rozbitkowie.",
            },
            {
                title = "Jak bitwa o wzgórza rozlewa się na sąsiadów",
                text = "Polecenia z Tarren Mill prowadzą od pól i kowala do strzeżonego Dun Garok. Aptekarze mają własne plany wobec Southshore. Gdy w dzienniku pojawia się Dalaran, odchodzisz od wojny o gospodarstwa i zaczynasz śledztwo dotyczące magów oraz ludzi zamkniętych w ich mieście.",
                quests = {527, 528, 509, 513, 544, 545},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Southshore",
            "https://www.60.tools/quests/527",
            "https://www.60.tools/quests/513",
            "https://www.60.tools/quests/544",
        },
    },
    [331] = { -- Ashenvale
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Las na drodze dwóch wojen",
                text = "W Warcraft III wejście Warsong do lasów sprowadziło spór o drewno i doprowadziło do spotkania z Cenariusem. W Forever nadal widać, dlaczego Warsong chcą utrzymać posterunki, a nocne elfy bronią ścieżek. Wyprawa po zaopatrzenie przeprowadza cię od obozów Warsong do goblinów handlujących sprzętem.",
                quests = {6571},
            },
            {
                title = "Ruul i problem, który krąży po lesie",
                text = "Na bocznych ścieżkach lasu działają także furbolgi i satyrowie. Ruul jest zakładnikiem furbolgów Thistlefur. Prośba o rogi satyrów pochodzi z obozu Hordy, który martwi się o działalność demonów. Nad wodą podobne obawy zbiera zwiad przed Blackfathom Deeps.",
                quests = {6482, 6441, 6562, 6563},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Ashenvale",
            "https://www.60.tools/quests/6571",
            "https://www.60.tools/quests/6482",
            "https://www.60.tools/quests/6563",
        },
    },
    [357] = { -- Feralas
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Miasto elfów, którego nie widać od razu spod drzew",
                text = "Ruiny Eldre’Thalas powstały jeszcze za czasów dawnego Kalimdoru. Dziś ogry Gordok zajmują część miasta, a szukający wiedzy trafiają do znacznie starszych komnat. Kiedy elfy wysyłają cię po ślad zagubionego uczonego, idziesz oglądać miejsce z bardzo różnymi mieszkańcami nawet w obrębie jednego muru.",
                quests = {7441, 7481, 7482},
            },
            {
                title = "Zaginiony kurier i plany gnolli",
                text = "Camp Mojache broni się przed Woodpaw, podczas gdy Feathermoon próbuje odnaleźć kuriera Raschala. Dwa śledztwa prowadzą różnymi drogami ku temu samemu gniazdu Zukk’ash. Jeśli potem w Tanaris gobliny poproszą cię o zbadanie wysychających źródeł, rozpoznasz w tym kolejną sprawę związaną z silithidami.",
                quests = {2862, 2903, 4124, 7730, 82},
            },
            {
                title = "Wyprawy na zachód od Feathermoon",
                text = "Shandris nie chce odsłonić twierdzy, gdy naga Hatecrest zajmują Solarsal. Z kolei w ruinach Ravenwind Troyas szuka pochodzenia znalezionej laski. Żeby wypożyczyć księgę, przyjdzie ci zdobyć aparat w Tanaris i zrobić zdjęcie żółwiowi aż w Hinterlands.",
                quests = {2866, 2939, 2941},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Eldre%27Thalas",
            "https://www.60.tools/quests/4124",
            "https://www.60.tools/quests/7730",
            "https://www.60.tools/quests/2941",
        },
    },
    [361] = { -- Felwood
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Las, którego strażnicy widzą własną chorobę",
                text = "Felwood leży na podejściu do Hyjal. Ślady wojny z Legionem widać w skażonych wodach, zwierzętach i roślinach. Cenarion Circle prosi o próbki i pomoc w oczyszczaniu, a wystarczy przyjrzeć się choremu kwiatowi, by zobaczyć, z jak małych elementów składa się tu odbudowa całego lasu.",
                quests = {4101, 4102, 2878},
            },
            {
                title = "Furbolgi przy przejściu do Winterspring",
                text = "Timbermaw trzymają tunel w miejscu, przez które przechodzi się między trzema krainami. Zaufanie zdobywa się, pomagając im w sprawie odłamów Deadwood i Winterfall. To pozwala spojrzeć na atakujących furbolgów z punktu widzenia ich sąsiadów, którzy próbują się odgrodzić od tego samego skażenia.",
                quests = {8460, 8461, 8464},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Felwood",
            "https://www.60.tools/quests/4101",
            "https://www.60.tools/quests/2878",
            "https://www.60.tools/quests/8460",
        },
    },
    [400] = { -- Thousand Needles
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Życie na iglicach",
                text = "Freewind Post stoi nad dnem kanionu, a drogi Grimtotem biegną po mostach i półkach skalnych. Wiadomości zebrane w obozach mówią więcej o zamiarach klanu, zaś przy eskorcie Arnaka przekonasz się, ile te same mosty znaczą dla ludzi próbujących się stąd wydostać.",
                quests = {5064, 4904},
            },
            {
                title = "Tor z problemem na drugim kontynencie",
                text = "Shimmering Flats to solna równina, na której gobliny i gnomy organizują wyścigi. Brak części prowadzi do poszukiwania sponsora, a Pozzikowi ma się przydać projekt regulatora Venture Co. w Stranglethorn. Dlatego Goblin Sponsorship można zacząć na pustyni, a po plany iść aż nad Lake Nazferiti. Inny trop od toru prowadzi do owadów, które zaczynają interesować badaczy w całym Kalimdorze.",
                quests = {1175, 1181, 1182, 1148, 1184},
            },
        },
        sources = {
            "https://www.60.tools/quests/4904",
            "https://www.60.tools/quests/5064",
            "https://www.60.tools/quests/1182",
            "https://www.60.tools/quests/1184",
        },
    },
    [405] = { -- Desolace
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Skąd się wzięły centaury i sucha ziemia",
                text = "Dla klanów Desolace święty wąwóz Maraudon przechowuje historię ich początków. Zaetar, potomek Cenariusa, związał się z ziemną księżniczką Theradras. Z tej historii wywodzi się pochodzenie centaurów, a przemiana krainy zaczęła się, gdy Theradras czerpała z jej sił życiowych. Na powierzchni widać skutki w krajobrazie pomiędzy cmentarzyskiem kodo a Valley of Spears.",
            },
            {
                title = "Magram, Gelkis i koszty przysługi",
                text = "Wybór klanu oznacza dla centaurów deklarację wobec jego rywali. Zadania Magram i Gelkis prowadzą do własnych przywódców, a część kłopotów sięga przez Valley of Bones aż do Shen’dralas. Karawana Gizeltona i sprawa portali demonów należą do osobnych wątków, które także skorzystają z twojej obecności na tych drogach.",
                quests = {1367, 1368, 96222, 5943, 5821, 5581},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Desolace",
            "https://warcraft.wiki.gg/wiki/Maraudon",
            "https://www.60.tools/quests/1367",
            "https://www.60.tools/quests/5581",
            "https://worldofwarcraft.blizzard.com/en-gb/news/24304071/world-of-warcraft-forever-found-photos-panel-recap",
        },
    },
    [406] = { -- Stonetalon Mountains
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Las działa jak granica",
                text = "Na jednej drodze w Stonetalon spotykają się drwale Venture Co., obrońcy Sun Rock Retreat i oddziały Grimtotem. Dla goblinów góry są miejscem pracy, z lotniskiem i maszynami do wyrębu. Dla miejscowych taurenów prace sięgają ziem, od których zależy życie osady. Kiedy aptekarka wysyła cię do portu Venture Co., widać nawet, jak kompania utrzymuje łączność na odległość.",
                quests = {1062, 1086},
            },
            {
                title = "Przejścia, o które warto walczyć",
                text = "Droga przez wąskie kotliny nie daje wielu objazdów. Grimtotem mają posterunki na górskich ścieżkach, a w Charred Vale swoje gniazda założyły harpie. Dla obrońców osad zadania przeciw Grundigowi czy napastnikom z doliny są sposobem, żeby z tych przejść dało się nadal korzystać.",
                quests = {6629},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Stonetalon_Mountains",
            "https://www.60.tools/quests/1062",
            "https://www.60.tools/quests/1086",
            "https://www.60.tools/quests/6629",
        },
    },
    [440] = { -- Tanaris
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Woda ma właścicieli",
                text = "Gadgetzan potrzebuje studni, które przejęli Wastewander. Kolejne źródła wysychają obok gniazda Centipaar, więc dochodzenie goblinów zaczyna przypominać sprawę silithidów z Feralas. Niezależnie od tego Marin Noggenfogger też chce się wreszcie napić. Jego pomysł na napój prowadzi aż po składnik z Hinterlands.",
                quests = {1690, 992, 82, 2605, 2641},
            },
            {
                title = "Port i pustynne królestwo trolli",
                text = "Steamwheedle Port potrzebuje spokoju na szlakach, a w Lost Rigger Cove piraci mają rozpisane rejsy, które chcą ograbić. W głębi lądu Sandfury pilnują Zul’Farrak. Gdy czeka cię wyprawa do miasta, zwróć uwagę, że hydrę Gahz’rillę znają i badacze dawnych ozdób, i goblin, który zleca zdobycie jej łuski.",
                quests = {8366, 2876, 3161, 2770},
            },
        },
        sources = {
            "https://www.60.tools/quests/992",
            "https://www.60.tools/quests/82",
            "https://www.60.tools/quests/2641",
            "https://www.60.tools/quests/2876",
            "https://www.60.tools/quests/3161",
        },
    },
    [490] = { -- Un'Goro Crater
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Krater i urządzenia tytanów",
                text = "Powietrze zmienia się niemal od razu po zejściu z pustyni Tanaris. W Un’Goro wśród pradawnych zwierząt stoją pylony, które badaczka J.D. Collie próbuje uruchomić przy pomocy kolorowych kryształów. To wątek dla kogoś, kto w Kronikach czytał o porządkowaniu Azeroth i chce przyjrzeć się pozostałym po nim urządzeniom.",
                quests = {4284, 4285},
            },
            {
                title = "Eksperymenty, które odbywają się równolegle",
                text = "W Marshal’s Refuge uczono się przetrwania i zbierano rzeczy po zaginionych badaczach. Uczeni z Gadgetzan mają osobny powód, by szukać próbek w kraterze. W Un’Goro rośnie kolonia Gorishi, a Pestlezugg chce sprawdzić, czy uda się zwabić jej królową w gnieździe.",
                quests = {3881, 4141, 4496, 4507},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Un%27Goro_Crater",
            "https://www.60.tools/quests/4284",
            "https://www.60.tools/quests/3881",
            "https://www.60.tools/quests/4507",
        },
    },
    [493] = { -- Moonglade
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Azyl między górami",
                text = "Moonglade leży przy jeziorze Elune’ara. Nighthaven jest wspólnym punktem dla druidów taurenów i nocnych elfów, którzy poza doliną służą różnym frakcjom. Gdy młody druid spotyka ducha wielkiego niedźwiedzia, uczy się tu innego sposobu patrzenia na zwierzęta niż w zwykłych zadaniach łowieckich.",
                quests = {5929, 5930},
            },
            {
                title = "Co trafia pod opiekę kręgu",
                text = "Do Nighthaven przychodzą wieści o zjawiskach z innych stron Kalimdoru. Rabine i archiwista Umber proszą o dalsze ślady, które pomagają zrozumieć, co dzieje się poza doliną. Na tle tych spraw dobrze widać, dlaczego Cenarion Circle utrzymuje tu ludzi, którzy zajmują się także księgami i relacjami z daleka.",
                quests = {1123, 6844},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Moonglade",
            "https://www.60.tools/quests/5929",
            "https://www.60.tools/quests/1123",
            "https://www.60.tools/quests/6844",
        },
    },
    [616] = { -- Mount Hyjal
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Po bitwie z Warcrafta III",
                text = "W Warcraft III bitwa na Hyjal skupia się wokół drzewa Nordrassil. W Forever możesz wejść na górę po wydarzeniach pokazanych w grze strategicznej. Zadania rozłożone po zboczach pozwalają zobaczyć, co dla ocalałych znaczy powrót do miejsc, w których kiedyś stały umocnienia i posterunki.",
                quests = {91688, 91697},
            },
            {
                title = "Dlaczego znów sadzą i oczyszczają",
                text = "Na zboczach wciąż potrzeba ludzi przy posterunkach i prac przy skażonej ziemi. Polecenia związane z korzeniami oraz wiatrem dotyczą małych fragmentów góry, na których odnowa może zacząć się od konkretnego działania. Tak wygląda ta sama góra oglądana z drogi przez Darkwhisper Gorge.",
                quests = {91881, 92016, 92017},
            },
        },
        sources = {
            "https://worldofwarcraft.blizzard.com/en-gb/news/24304071/world-of-warcraft-forever-found-photos-panel-recap",
            "https://worldofwarcraft.blizzard.com/en-us/news/24315820",
            "https://www.60.tools/quests/91688",
            "https://www.60.tools/quests/92016",
        },
    },
    [618] = { -- Winterspring
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Przejście do krainy śniegu",
                text = "Szlak z Felwood prowadzi przez siedzibę Timbermaw. Po drugiej stronie ich krewni z Winterfall stali się zagrożeniem dla okolic, więc po obu stronach tunelu sprawdzasz inne skutki tego samego problemu. Sama droga pozwala zobaczyć, dlaczego współpraca z Timbermaw dotyczy więcej niż jednej wioski.",
                quests = {8461, 8464},
            },
            {
                title = "Ślady w śniegu wokół Everlook",
                text = "Everlook daje odpocząć między wyprawami. Okrążając miasto, można trafić na badania nad stworzeniami, które opuściły zwykłe siedliska, oraz na szlak prowadzący pod samo Hyjal. Goblińskie miasteczko leży zaskakująco blisko miejsc, którymi zajmują się Cenarion Circle i strażnicy góry.",
                quests = {4808, 4861},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Winterspring",
            "https://www.60.tools/quests/8464",
            "https://www.60.tools/quests/4861",
            "https://worldofwarcraft.blizzard.com/en-gb/news/24304071/world-of-warcraft-forever-found-photos-panel-recap",
        },
    },
    [1377] = { -- Silithus
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Mur, który pamięta wojnę sprzed tysiąca lat",
                text = "Ahn’Qiraj leży za murem wzniesionym po Wojnie Ruchomych Piasków, gdy nocne elfy i smocze stada walczyły z qiraji. Na terenach wokół muru badacze z Cenarion Hold śledzą nowe ruchy rojów. Jeśli wcześniej robiłeś zadania o silithidach w Feralas lub Tanaris, tu trafiasz pod budowle związane z dużo starszą wojną.",
                quests = {8285, 8304},
            },
            {
                title = "Co kultyści robią na pustyni",
                text = "Twilight’s Hammer ma w Silithus własne obozy, skąd można zabrać zaszyfrowane listy. Kamienie wiatru i przedmioty kultystów wiążą się z rytuałami przywołania. Jeśli znasz tę nazwę z Riverglades, tutaj zobaczysz tę samą organizację działającą wokół innych ruin.",
                quests = {8318, 8348},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands",
            "https://www.60.tools/quests/8285",
            "https://www.60.tools/quests/8318",
            "https://www.60.tools/quests/8348",
        },
    },
    [1497] = { -- Undercity
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Pod salą tronową Terenasa",
                text = "Ruiny nad Undercity są pozostałością stolicy Lordaeronu. W Falach Ciemności na dworze Terenasa spotykali się przedstawiciele państw, które miały powstrzymać Hordę. W Forever przechodzisz przez ten sam kompleks z członkami Hordy i schodzisz do miasta, które urządzili sobie Forsaken.",
            },
            {
                title = "Wiadomości, które zbiegają się pod ziemią",
                text = "Aptekarze w podziemiach przyjmują raporty i próbki z odległych posterunków. Pokazuje to odpowiedź na prośby Zinge. Do Royal Quarter docierają też wieści z Alteracu, gdzie niełatwo odróżnić dawnych stronników miejscowego króla od ludzi pracujących dla nowych panów.",
                quests = {232, 864, 495},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Capital_City",
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://www.60.tools/quests/232",
            "https://www.60.tools/quests/495",
        },
    },
    [1519] = { -- Stormwind City
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Miasto odbudowane po Pierwszej Wojnie",
                text = "Stormwind upadło w pierwszym Warcrafcie. W Falach Ciemności jego ocaleni mieszkańcy pojawiają się po drugiej stronie morza, a w Forever można przejść przez odbudowane miasto. Ślad dawnych wojen znajdziesz między innymi w Dolinie Bohaterów, gdzie most prowadzi między posągami ludzi i elfów związanych z wyprawą za Mroczny Portal.",
            },
            {
                title = "Przez bramę ze sprawą z Westfall",
                text = "Śledztwo po zadaniach z Defias prowadzi do więzienia Stockade i dalej do straży oraz dworu. Pamiętaj o kamieniarzach zatrudnionych przy odbudowie. Nawet jeśli od dawna przechodzisz przez bramy bez zatrzymywania się, dla tego wątku istotne jest, kto je kiedyś wznosił i jak wyglądał spór o wynagrodzenie.",
                quests = {373, 389, 392, 396},
            },
        },
        sources = {
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://warcraft.wiki.gg/wiki/Valley_of_Heroes",
            "https://warcraft.wiki.gg/wiki/Stonemasons_Guild",
            "https://www.60.tools/quests/373",
            "https://www.60.tools/quests/396",
        },
    },
    [1537] = { -- Ironforge
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Stolica pod górą i sala odkrywców",
                text = "Ironforge stało się stolicą Bronzebeard po wojnie trzech krasnoludzkich klanów. W Hall of Explorers gromadzi się znaleziska z całych gór, w tym z Uldaman. Dyski z wykopalisk łączą dzisiejszych krasnoludów z ziemnymi, których historię poznajesz w Kronikach.",
                quests = {707, 2439},
            },
            {
                title = "Starsze sale pod współczesną kuźnią",
                text = "W Forever prośby o dawny dobytek i wieści o intruzach prowadzą pod miasto. Stare komnaty przypominają o tym, że historia Ironforge zaczęła się na długo przed obecnymi mieszkańcami. Z drugiej strony w Tinker Town przybysze z Gnomereganu chcą odzyskać swój własny utracony dom.",
                quests = {96393, 96403},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/War_of_the_Three_Hammers",
            "https://warcraft.wiki.gg/wiki/Ironforge_-_the_Awakening_of_the_Dwarves",
            "https://www.60.tools/quests/2439",
            "https://www.60.tools/quests/96393",
        },
    },
    [1637] = { -- Orgrimmar
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Orgrim na mapie młodej Hordy",
                text = "Thrall nadał stolicy imię Orgrima Doomhammera, wodza znanego ci z Fal Ciemności. Valley of Wisdom skupia sprawy Thralla, a przez Valley of Strength przechodzą posłańcy i ludzie przybywający po sprzęt. Widać, jak starą pamięć zachowuje miasto założone na zupełnie nowym kontynencie.",
            },
            {
                title = "Co Horda ukrywa pod własną stolicą",
                text = "Pod miastem, w Ragefire Chasm, działają wrogowie, których Thrall próbuje rozpoznać z pomocą ludzi, których wysyła po dowody i zapiski. Później wybierasz się z Orgrimmaru do świata, w którym posterunki Hordy przesyłają do stolicy własne wiadomości, na przykład z walk w Ashenvale.",
                quests = {5725, 5728, 235},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Orgrimmar",
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://www.60.tools/quests/5728",
            "https://www.60.tools/quests/235",
        },
    },
    [1638] = { -- Thunder Bluff
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Płaskowyże Cairne’a",
                text = "Thunder Bluff łączy kilka wierzchołków mostami, w tym osobne wzniesienia szamanów, druidów i łowców. Władza Cairne’a ma tu własne miejsce nad równiną, na której jego lud wreszcie osiadł. Kiedy patrzysz z mostu na Mulgore, dobrze widać, jak blisko stolicy zaczyna się zwykłe życie taurenów.",
            },
            {
                title = "Polowania i święty płomień",
                text = "Łowcy z Hunter Rise wysyłają po trofea od Barrens aż po Alterac. Inni taurenowie zajmują się świętym płomieniem i miejscami, które znaczą dla nich więcej niż zwierzyna. Z obydwu rodzajów zadań widać, dlaczego młody adept po wyprawie tak często wraca do opowieści i nauczycieli na szczycie.",
                quests = {1130, 1131, 1136, 1195, 1196},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Thunder_Bluff",
            "https://www.60.tools/quests/1136",
            "https://www.60.tools/quests/1195",
        },
    },
    [1657] = { -- Darnassus
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Miasto obok świątyni Elune",
                text = "Darnassus stoi na Teldrassil. Po utracie dawnych siedzib to tu nocne elfy gromadzą wysłanników, kapłanki i druidów. Pomiędzy świątynią a gajem widać, jak wiele miejsca w życiu miasta zajmują zarazem Elune i opieka nad lasami.",
            },
            {
                title = "Wieści z drzewa i zza morza",
                text = "Najbliżsi posłańcy przynoszą sprawy związane z Dolanaar i stworzeniami na drzewie. Inni śledzą ruiny i niepokoje w Darkshore. Później trafiają tu także raporty o silithidach z Feralas i Tanaris, bo uczeni w świątyni mają wiedzę potrzebną, żeby powiązać odległe przypadki.",
                quests = {2518, 2519, 730, 4267, 162},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Darnassus",
            "https://www.60.tools/quests/2519",
            "https://www.60.tools/quests/730",
            "https://www.60.tools/quests/4267",
            "https://www.60.tools/quests/162",
        },
    },
    [16591] = { -- Riverglades
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Sunnyglade wraca z pierwszego Warcrafta",
                text = "Sunnyglade pojawia się już w Warcraft: Orcs & Humans. Księga w Farholde opisuje najazd Starej Hordy w Pierwszej Wojnie. Według tego zapisu ocalała wieża magów, a część mieszkańców uprowadzono. W Forever oglądasz ruiny po tych wydarzeniach. Tran’gul wysyła tam ludzi Hordy, bo Twilight’s Hammer szuka czegoś pod zabudowaniami.",
                quests = {94672, 94680, 94727},
            },
            {
                title = "Farholde, Meadowsbrook i wojna pamiętana w domach",
                text = "Demar Brant z Brotherhood of the Horse pamięta Drugą Wojnę. Opowiada o niej młodym pod murami Farholde w opowiadaniu Cost of Honor. W okolicach Meadowsbrook skutki dawnych i nowych konfliktów widać na farmach. Dobrym przykładem jest Komuk. Jego młot jest dla Farholde dowodem, że jeźdźcy spotkają na drogach jednego groźnego ogra mniej.",
                quests = {93971, 94926},
            },
            {
                title = "Dlaczego Bolder’ok odszedł od Młota",
                text = "W Falach Ciemności klan Cho’galla ruszył z Gul’danem szukać Grobowca Sargerasa. W Forever Twilight’s Hammer zajmuje Twilight’s Shroud i Krol’dok. Bolder’ok tworzą ogry, które odeszły od proroków kultu. Zlecenia Clubtoe przy Sunnyglade dają wgląd w to, czym dla jego ludu stały się ich obietnice większej siły.",
                quests = {95601, 94745, 94968, 94972},
            },
            {
                title = "Gobliny utrzymują połączenie z Kalimdorem",
                text = "Powderfuse Port handluje z obiema frakcjami. Ze Steamwheedle przychodzą nawet przesyłki, których zawartość lepiej wozić ostrożnie. Dla goblinów Riverglades to punkt na trasie przez morze, choć dla jeźdźców i orków te same drogi są terenem ciągłych sporów.",
                quests = {93976, 95144},
            },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/A_Wartorn_Land_and_The_Brotherhood",
            "https://worldofwarcraft.blizzard.com/en-us/news/24316096",
            "https://ftp.blizzard.com/pub/misc/Warcraft%202%20Battlenet%20edition.PDF",
            "https://www.youtube.com/watch?v=hTCBfrFZ2qU",
            "https://www.60.tools/quests/94727",
            "https://www.60.tools/quests/95601",
            "https://www.60.tools/quests/94926",
            "https://blizzardarchive.com/pub/Misc/INSIDE.PDF",
        },
    },
    [16593] = { -- Zephras Isle
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Od Eldre’Thalas do wyspy na wietrze",
                text = "Przodkowie Skyborne opuścili Eldre’Thalas po Wojnie Starożytnych. Długo później ich dom znalazł schronienie w Skywall, gdzie pomogły im duchy wiatru. Własną przygodę zaczynają od spotkania ze starszym w Thendal Grove przy drzewie, które sami nazywają wielkim ojcem.",
                quests = {92460, 92464},
            },
            {
                title = "Dwie drogi do obrony tej samej wyspy",
                text = "Windshapers opierają swoją wiedzę na więzi z żywiołami, High Order czerpie z magii arkanicznej. Na Zephras oba środowiska mają coś do udowodnienia i różne roszczenia do miejsc mocy. Kiedy sprawa zahacza o kult przy Shrine of Akir, powodzenie wyprawy zaczyna zależeć od pracy ludzi z obydwu tradycji.",
                quests = {92595, 92596, 92640},
            },
        },
        sources = {
            "https://worldofwarcraft.blizzard.com/en-gb/news/24304071/world-of-warcraft-forever-found-photos-panel-recap",
            "https://www.60.tools/quests/92460",
            "https://www.60.tools/quests/92595",
            "https://www.60.tools/quests/92596",
            "https://www.60.tools/quests/92640",
        },
    },
    [16606] = { -- Darkspear Islands
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Darkspear mają dobrą pamięć do domów na wyspach",
                text = "W Durotarze można usłyszeć, jak Darkspear stracili siedziby na Echo Isles i osiedli przy brzegu. Darkspear Islands dodają osobny rozdział rywalizacji na wodzie. W zadaniach Horda wzywa do powstrzymania ludzi Theramore, którzy przysyłają wsparcie swoim oddziałom.",
                quests = {826, 98887, 98891},
            },
            {
                title = "Wyspy oczami drugiej załogi",
                text = "Zadania Theramore mówią o utrzymaniu zdobyczy i pomocy siłom, które już walczą. Po obydwu stronach oddajesz dowody udziału w tym samym starciu. Sąsiedztwo Theramore i Durotaru od dawna stawia ich patrole na krótkim odcinku morza.",
                quests = {98895, 98897, 98903},
            },
        },
        sources = {
            "https://www.60.tools/quests/826",
            "https://www.60.tools/quests/98891",
            "https://www.60.tools/quests/98897",
            "https://www.60.tools/map/darkspear-islands/darkspear-islands",
        },
    },
    [16651] = { -- Shen'dralas
        reviewedQuestPackage = true,
        chapters = {
            {
                title = "Trop Shen’dralar po drugiej stronie Valley of Bones",
                text = "Shen’dralas otwiera drogę między Desolace a Mulgore i wiąże się z elfami z dawnego Eldre’Thalas. Nazwę Shen’dralar możesz kojarzyć z Dire Maul. Tutaj do wiedzy o ich przeszłości prowadzą ogrody, stary dziennik i poszukiwanie kogoś, kto potrafi rozpoznać pozostawione zapiski.",
                quests = {93341, 93394, 93644},
            },
            {
                title = "Centaury prowadzą własne wykopaliska",
                text = "Magram i inni mieszkańcy Desolace widzą w okolicy szansę na przewagę. Kości, nekromanci i ślady w Valley of Bones łączą wojnę klanów ze sprawą, która odbija się za granicą Desolace. Warto pamiętać, po co przybyły tu centaury, gdy kolejne zadania wiodą w stronę elfich ruin.",
                quests = {92844, 92846, 93034},
            },
        },
        sources = {
            "https://worldofwarcraft.blizzard.com/en-gb/news/24304071/world-of-warcraft-forever-found-photos-panel-recap",
            "https://worldofwarcraft.blizzard.com/en-us/news/24315820",
            "https://www.60.tools/quests/93341",
            "https://www.60.tools/quests/93644",
            "https://www.60.tools/quests/92844",
        },
    },
}
