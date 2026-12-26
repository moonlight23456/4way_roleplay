local ESX = exports['es_extended']:getSharedObject()
local joinedAt, previous = {}, {}
local lastAlert = {}

local function logDetection(src, reason, details)
    local xPlayer = ESX.GetPlayerFromId(src)
    local identifier = xPlayer and xPlayer.identifier or nil
    local playerName = GetPlayerName(src) or ('ID %s'):format(src)

    MySQL.insert('INSERT INTO 4way_anticheat_logs (identifier, player_name, reason, details) VALUES (?, ?, ?, ?)', {
        identifier, playerName, reason, tostring(details or ''):sub(1, 1500)
    })
    exports['4way_core']:SendDiscordLog('anticheat', 'Anti-cheat riasztás', ('%s | %s'):format(playerName, reason), {
        { name = 'Játékos ID', value = tostring(src), inline = true },
        { name = 'Részletek', value = tostring(details or 'Nincs'):sub(1, 900), inline = false }
    })

    print(('[4WAY AC] %s (%s) | %s | %s'):format(playerName, src, reason, details or ''))
    for _, id in ipairs(GetPlayers()) do
        local staff = tonumber(id)
        if IsPlayerAceAllowed(staff, '4way.anticheat') then
            TriggerClientEvent('4way_branding:notify', staff, {
                title = '4WAY ANTI-CHEAT',
                description = ('%s | %s'):format(playerName, reason),
                type = 'warning'
            })
        end
    end
end

AddEventHandler('playerJoining', function()
    local src = source
    joinedAt[src] = os.time()
    previous[src] = nil
    lastAlert[src] = {}
end)

AddEventHandler('playerDropped', function()
    joinedAt[source] = nil
    previous[source] = nil
    lastAlert[source] = nil
end)

CreateThread(function()
    while true do
        Wait(5000)
        local now = os.time()

        for _, rawId in ipairs(GetPlayers()) do
            local src = tonumber(rawId)
            if src and (not joinedAt[src] or now - joinedAt[src] > 45) then
                local ped = GetPlayerPed(src)
                if ped and ped ~= 0 then
                    local coords = GetEntityCoords(ped)
                    local vehicle = GetVehiclePedIsIn(ped, false)
                    local old = previous[src]

                    if old then
                        local elapsed = math.max(1, now - old.time)
                        local distance = #(coords - old.coords)
                        local threshold = (vehicle and vehicle ~= 0) and 650.0 or 220.0

                        if distance > threshold and elapsed <= 8 then
                            if not lastAlert[src].teleport or now - lastAlert[src].teleport > 60 then
                                lastAlert[src].teleport = now
                                logDetection(src, 'rapid_position_change', ('distance=%.1fm elapsed=%ss'):format(distance, elapsed))
                            end
                        end
                    end

                    previous[src] = { coords = coords, time = now }
                end
            end
        end
    end
end)

AddEventHandler('explosionEvent', function(sender, eventData)
    if not sender or sender <= 0 or not GetPlayerName(sender) then return end
    local now = os.time()
    lastAlert[sender] = lastAlert[sender] or {}
    if not lastAlert[sender].explosion or now - lastAlert[sender].explosion > 15 then
        lastAlert[sender].explosion = now
        local explosionType = eventData and eventData.explosionType or 'unknown'
        logDetection(sender, 'explosion_event', ('type=%s'):format(tostring(explosionType)))
    end
end)

print('^3[4WAY AC]^7 Conservative anomaly logging started. No automatic bans are enabled.')
