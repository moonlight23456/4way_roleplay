local ESX = exports['es_extended']:getSharedObject()
local cooldown = {}

RegisterNetEvent('4way_secrets:discover', function(key)
    local src = source
    if type(key) ~= 'string' then return end
    local secret = SecretsConfig.Discoveries[key]
    if not secret then return end

    local now = os.time()
    if cooldown[src] and now - cooldown[src] < 3 then return end
    cooldown[src] = now

    local ped = GetPlayerPed(src)
    if not ped or ped == 0 then return end
    local coords = GetEntityCoords(ped)
    if #(coords - secret.coords) > (SecretsConfig.InteractDistance + 2.0) then return end

    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    local exists = MySQL.scalar.await('SELECT 1 FROM 4way_discoveries WHERE identifier = ? AND discovery_key = ? LIMIT 1', {
        xPlayer.identifier, key
    })

    if exists then
        TriggerClientEvent('4way_secrets:result', src, false, 'Ezt a rejtélyt már felfedezted.')
        return
    end

    MySQL.insert.await('INSERT INTO 4way_discoveries (identifier, discovery_key) VALUES (?, ?)', {
        xPlayer.identifier, key
    })

    xPlayer.addMoney(secret.reward)
    exports['4way_core']:SendDiscordLog('discoveries', 'Titkos felfedezés', ('%s megtalálta: %s'):format(GetPlayerName(src) or 'Unknown', secret.label), {
        { name = 'Jutalom', value = ('%s FRC'):format(secret.reward), inline = true }
    })
    MySQL.update('INSERT INTO 4way_activity_progress (identifier, activity, xp, completed) VALUES (?, ?, ?, 1) ON DUPLICATE KEY UPDATE xp = xp + VALUES(xp), completed = completed + 1', {
        xPlayer.identifier, 'secret_discoveries', secret.xp
    })

    TriggerClientEvent('4way_secrets:result', src, true, ('%s – jutalom: %s FRC'):format(secret.label, secret.reward))
end)

AddEventHandler('playerDropped', function()
    cooldown[source] = nil
end)
