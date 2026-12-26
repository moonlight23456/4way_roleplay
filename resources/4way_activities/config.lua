ActivitiesConfig = {}

ActivitiesConfig.InteractDistance = 2.2
ActivitiesConfig.MarkerDistance = 25.0
ActivitiesConfig.MinimumStepSeconds = 4
ActivitiesConfig.CooldownSeconds = 12

-- A pontok GTA V koordináták. A szerver minden állomást távolság alapján ellenőriz.
ActivitiesConfig.Jobs = {
    courier = {
        label = 'Futár',
        category = 'civil',
        description = 'Csomagok kézbesítése városi címekre.',
        reward = { min = 180, max = 280 },
        xp = 12,
        points = {
            vector3(78.9, 111.8, 81.2),
            vector3(170.4, -1799.2, 29.3),
            vector3(-321.3, -1545.9, 31.0)
        }
    },
    trucker = {
        label = 'Kamionos',
        category = 'civil',
        description = 'Áru fuvarozása ipari és raktári pontok között.',
        reward = { min = 450, max = 650 },
        xp = 25,
        points = {
            vector3(1197.1, -3253.5, 7.1),
            vector3(863.2, -3203.5, 5.9),
            vector3(267.8, -3015.2, 5.8)
        }
    },
    lumberjack = {
        label = 'Favágó',
        category = 'civil',
        description = 'Erdészeti munka a vidéki erdős területeken.',
        reward = { min = 220, max = 340 },
        xp = 16,
        points = {
            vector3(1902.2, 4922.4, 48.9),
            vector3(1845.8, 5027.1, 55.1),
            vector3(1765.4, 4839.8, 41.8)
        }
    },
    miner = {
        label = 'Bányász',
        category = 'civil',
        description = 'Kitermelési munka a kőbányában.',
        reward = { min = 260, max = 390 },
        xp = 18,
        points = {
            vector3(2950.1, 2787.3, 40.5),
            vector3(2922.8, 2791.2, 40.5),
            vector3(2972.6, 2820.4, 43.4)
        }
    },
    builder = {
        label = 'Építőmunkás',
        category = 'civil',
        description = 'Építési és karbantartási feladatok.',
        reward = { min = 240, max = 360 },
        xp = 17,
        points = {
            vector3(115.2, -384.4, 41.8),
            vector3(97.1, -393.8, 41.3),
            vector3(129.5, -376.2, 42.0)
        }
    },
    farmer = {
        label = 'Gazdálkodó',
        category = 'civil',
        description = 'Mezőgazdasági feladatok Grapeseed környékén.',
        reward = { min = 210, max = 330 },
        xp = 15,
        points = {
            vector3(2440.4, 4977.2, 46.8),
            vector3(2514.6, 4817.3, 34.9),
            vector3(2550.0, 4680.0, 34.0)
        }
    },
    fisher = {
        label = 'Horgász',
        category = 'hobby',
        description = 'Horgászat a part menti kijelölt helyeken.',
        reward = { min = 140, max = 240 },
        xp = 10,
        points = {
            vector3(1299.2, 4216.4, 33.9),
            vector3(1965.2, 4634.1, 40.2),
            vector3(3876.4, 4464.1, 2.7)
        }
    },
    photographer = {
        label = 'Fotós',
        category = 'hobby',
        description = 'Látványosságok és tájképek dokumentálása.',
        reward = { min = 130, max = 230 },
        xp = 10,
        points = {
            vector3(-1034.6, -2733.6, 20.2),
            vector3(-425.2, 1123.4, 325.9),
            vector3(1692.1, 3757.4, 34.7)
        }
    },
    hiker = {
        label = 'Túrázó',
        category = 'hobby',
        description = 'Túraútvonalak bejárása a hegyvidéken.',
        reward = { min = 120, max = 210 },
        xp = 9,
        points = {
            vector3(501.2, 5604.8, 797.9),
            vector3(1305.4, 4326.1, 38.2),
            vector3(-442.2, 1596.1, 358.5)
        }
    },
    street_racer = {
        label = 'Utcai versenyző',
        category = 'hobby',
        description = 'Nem hivatalos, zárt útvonalas ügyességi futam.',
        reward = { min = 180, max = 300 },
        xp = 14,
        points = {
            vector3( -220.0, -2040.0, 27.6),
            vector3( 820.0, -1050.0, 27.8),
            vector3( 1190.0, -1500.0, 34.8)
        }
    },
    treasure = {
        label = 'Kincskereső',
        category = 'secret',
        description = 'Elrejtett nyomok felkutatása a világban.',
        reward = { min = 300, max = 500 },
        xp = 24,
        points = {
            vector3(-1512.4, 4432.1, 7.1),
            vector3( -180.2, 6380.4, 31.5),
            vector3( 2875.2, 4380.4, 50.2)
        }
    },
    diver = {
        label = 'Búvár',
        category = 'hobby',
        description = 'Víz alatti merülőpontok felkeresése.',
        reward = { min = 190, max = 310 },
        xp = 15,
        points = {
            vector3(-1600.2, 5250.4, 1.0),
            vector3(-3420.4, 967.2, 8.3),
            vector3(3860.4, 4460.2, 1.0)
        }
    },
    dogwalker = {
        label = 'Kutyasétáltató',
        category = 'hobby',
        description = 'Kutyasétáltatás és parkok bejárása.',
        reward = { min = 110, max = 190 },
        xp = 8,
        points = {
            vector3(-1305.4, -1270.2, 4.9),
            vector3(-545.2, -203.4, 38.2),
            vector3( -72.4,  -818.1, 326.2)
        }
    }

    taxi = {
        label = 'Taxis',
        category = 'civil',
        description = 'Utasok felvétele és célba juttatása.',
        reward = { min = 190, max = 310 },
        xp = 15,
        points = {
            vector3(895.2, -179.4, 74.7),
            vector3(-1034.6, -2733.6, 20.2),
            vector3( -551.4, -191.8, 38.2)
        }
    },
    garbage = {
        label = 'Hulladékszállító',
        category = 'civil',
        description = 'Városi hulladékgyűjtési útvonal.',
        reward = { min = 240, max = 360 },
        xp = 17,
        points = {
            vector3(-321.3, -1545.9, 31.0),
            vector3( -17.8, -1442.2, 31.1),
            vector3(  98.2, -1282.4, 29.3)
        }
    },
    tow = {
        label = 'Autómentő',
        category = 'civil',
        description = 'Meghibásodott járművek elszállítása.',
        reward = { min = 250, max = 380 },
        xp = 18,
        points = {
            vector3(409.4, -1623.1, 29.3),
            vector3(1180.2, -330.5, 69.3),
            vector3(-1155.4, -2005.2, 13.2)
        }
    },
    security = {
        label = 'Biztonsági őr',
        category = 'civil',
        description = 'Járőrözés kijelölt szolgálati pontokon.',
        reward = { min = 210, max = 330 },
        xp = 15,
        points = {
            vector3(-561.4, -132.2, 38.2),
            vector3(  24.4, -1346.2, 29.5),
            vector3(  12.4, -1098.2, 29.8)
        }
    },
    busdriver = {
        label = 'Buszsofőr',
        category = 'civil',
        description = 'Városi és elővárosi megállók bejárása.',
        reward = { min = 230, max = 350 },
        xp = 16,
        points = {
            vector3(454.2, -600.3, 28.6),
            vector3(-252.4, -886.1, 30.6),
            vector3(307.2, -766.4, 29.3)
        }
    },
    electrician = {
        label = 'Villanyszerelő',
        category = 'civil',
        description = 'Hálózati karbantartás és hibapontok ellenőrzése.',
        reward = { min = 260, max = 390 },
        xp = 19,
        points = {
            vector3(717.4, -976.2, 24.9),
            vector3(  44.2, -1748.3, 29.5),
            vector3( 890.2, -2172.4, 30.5)
        }
    },
    hunter = {
        label = 'Vadász',
        category = 'hobby',
        description = 'Kijelölt vadászterületek felkeresése.',
        reward = { min = 170, max = 280 },
        xp = 13,
        points = {
            vector3(-1493.4, 4981.2, 63.4),
            vector3(-1127.4, 4900.2, 218.2),
            vector3(  1450.2,  6330.4, 23.9)
        }
    },
    pilot = {
        label = 'Pilóta',
        category = 'civil',
        description = 'Repülőtéri ellenőrzőpontok és szállítási útvonalak.',
        reward = { min = 320, max = 480 },
        xp = 22,
        points = {
            vector3(-1034.6, -2733.6, 20.2),
            vector3( 1736.4,  3288.2, 41.2),
            vector3( 2122.4,  4796.2, 41.1)
        }
    },
    reporter = {
        label = 'Újságíró',
        category = 'civil',
        description = 'Helyszíni tudósítások és városi hírek gyűjtése.',
        reward = { min = 160, max = 260 },
        xp = 12,
        points = {
            vector3(-598.4, -929.2, 23.9),
            vector3(  196.2, -934.4, 30.7),
            vector3(  -44.4, -1752.2, 29.4)
        }
    },
    realestate = {
        label = 'Ingatlanügynök',
        category = 'civil',
        description = 'Ingatlanok bemutatása és helyszíni felmérése.',
        reward = { min = 180, max = 300 },
        xp = 14,
        points = {
            vector3(-710.4, 268.2, 84.4),
            vector3(-127.2, -641.4, 168.8),
            vector3( 342.2, 437.4, 149.4)
        }
    },
    cardealer = {
        label = 'Autókereskedő',
        category = 'civil',
        description = 'Bemutatótermi és tesztvezetési állomások.',
        reward = { min = 200, max = 320 },
        xp = 15,
        points = {
            vector3(-33.4, -1102.2, 26.4),
            vector3(-45.2, -1097.4, 26.4),
            vector3(-773.4, -233.2, 37.1)
        }
    },
    mechanic = {
        label = 'Szerelő',
        category = 'civil',
        description = 'Szervizállomások és alkatrészpontok ellenőrzése.',
        reward = { min = 220, max = 340 },
        xp = 16,
        points = {
            vector3(-347.2, -133.4, 39.0),
            vector3(731.4, -1088.2, 22.2),
            vector3(1174.4, 2640.2, 37.8)
        }
    },
}

ActivitiesConfig.CategoryLabels = {
    civil = 'Civil munkák',
    hobby = 'Hobbik',
    secret = 'Titkos tevékenységek'
}
