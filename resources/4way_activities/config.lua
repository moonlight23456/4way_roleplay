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
            vector3( prod or 2550.0, 4680.0, 34.0)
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
}

ActivitiesConfig.CategoryLabels = {
    civil = 'Civil munkák',
    hobby = 'Hobbik',
    secret = 'Titkos tevékenységek'
}
