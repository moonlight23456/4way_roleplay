WorldConfig = {}

WorldConfig.GhostHuntStart = vector3(1702.2, 3291.4, 41.1)
WorldConfig.GhostHuntPoints = {
    vector3(1717.8, 3304.1, 41.2),
    vector3(1688.6, 3271.2, 41.1),
    vector3(1732.4, 3260.5, 41.1)
}
WorldConfig.Reward = { min = 250, max = 450 }

-- A kovetkezo hobbik es civil tevekenysegek bovitesi alapjai.
WorldConfig.Activities = {
    { id = 'ghost_hunter', label = 'Szellemvadász', type = 'secret' },
    { id = 'fisher', label = 'Horgászat', type = 'hobby' },
    { id = 'photographer', label = 'Fotós', type = 'hobby' },
    { id = 'hiker', label = 'Túrázó', type = 'hobby' },
    { id = 'treasure', label = 'Kincskereső', type = 'secret' },
    { id = 'street_racer', label = 'Utcai versenyző', type = 'hobby' },
    { id = 'courier', label = 'Futár', type = 'civil' },
    { id = 'trucker', label = 'Kamionos', type = 'civil' },
    { id = 'lumberjack', label = 'Favágó', type = 'civil' },
    { id = 'miner', label = 'Bányász', type = 'civil' },
    { id = 'builder', label = 'Építőmunkás', type = 'civil' },
    { id = 'farmer', label = 'Gazdálkodó', type = 'civil' }
}
