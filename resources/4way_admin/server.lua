local ESX = exports['es_extended']:getSharedObject()
local duty = {}
local frozen = {}

local function notify(src, message, kind)
    TriggerClientEvent('4way_admin:notify', src, message, kind or 'inform')
end

local function allowed(src)
    return IsPlayerAceAllowed(src, '4way.admin')
end

local function canUseDuty(src)
    return allowed(src) or IsPlayerAceAllowed(src, '4way.duty')
end

local function logAction(src, action, target, details)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end
    local targetPlayer = target and ESX.GetPlayerFromId(target) or nil
    MySQL.insert('INSERT INTO 4way_admin_logs (staff_identifier, staff_name, action, target_identifier, details) VALUES (?, ?, ?, ?, ?)', {
        xPlayer.identifier, GetPlayerName(src) or 'Unknown', action,
        targetPlayer and targetPlayer.identifier or nil,
        tostring(details or ''):sub(1, 2000)
    })
    exports['4way_core']:SendDiscordLog('admin', 'Admin művelet', ('%s végrehajtotta: %s'):format(GetPlayerName(src) or 'Unknown', action), {
        { name = 'Célpont', value = target and tostring(target) or 'Nincs', inline = true },
        { name = 'Részletek', value = tostring(details or 'Nincs'):sub(1, 900), inline = false }
    })
end

local function getPlayers()
    local players = {}
    for _, id in ipairs(GetPlayers()) do
        local sid = tonumber(id)
        local xPlayer = ESX.GetPlayerFromId(sid)
        players[#players + 1] = {
            id = sid,
            name = GetPlayerName(sid) or 'Ismeretlen',
            ping = GetPlayerPing(sid),
            job = xPlayer and xPlayer.job and xPlayer.job.label or 'Ismeretlen',
            group = xPlayer and xPlayer.getGroup and xPlayer.getGroup() or 'user'
        }
    end
    table.sort(players, function(a, b) return a.id < b.id end)
    return players
end

local function sendDashboard(src)
    if not allowed(src) or not duty[src] then
        notify(src, 'Ehhez admin jogosultság és aktív Admin Duty szükséges.', 'error')
        return
    end
    TriggerClientEvent('4way_admin:openPanel', src, {
        players = getPlayers(),
        rank = exports['4way_core']:GetStaffRank(src) or 'staff',
        online = #GetPlayers()
    })
end

RegisterNetEvent('4way_admin:toggleDuty', function()
    local src = source
    if not canUseDuty(src) then
        notify(src, 'Nincs jogosultságod az Admin Duty használatához. Ellenőrizd a server.cfg ACE beállításait.', 'error')
        print(('[4WAY SECURITY] %s tried to use staff duty without 4way.admin/4way.duty'):format(src))
        return
    end
    duty[src] = not duty[src]
    TriggerClientEvent('4way_admin:setDuty', src, duty[src])
    logAction(src, duty[src] and 'duty_on' or 'duty_off', nil, 'Admin duty changed')
    if not duty[src] then
        TriggerClientEvent('4way_admin:closePanel', src)
    end
end)

RegisterNetEvent('4way_admin:requestPanel', function()
    sendDashboard(source)
end)

RegisterNetEvent('4way_admin:refreshPanel', function()
    sendDashboard(source)
end)

RegisterNetEvent('4way_admin:playerAction', function(action, target)
    local src = source
    target = tonumber(target)
    if not allowed(src) or not duty[src] then
        notify(src, 'A művelethez admin jogosultság és aktív Admin Duty szükséges.', 'error')
        return
    end
    if not target or target == src or not GetPlayerName(target) then
        notify(src, 'Érvénytelen játékos azonosító.', 'error')
        return
    end

    local permitted = { bring = true, ['goto'] = true, revive = true, heal = true, freeze = true }
    if type(action) ~= 'string' or not permitted[action] then
        notify(src, 'Ismeretlen admin művelet.', 'error')
        return
    end

    local srcPed, targetPed = GetPlayerPed(src), GetPlayerPed(target)
    if not srcPed or not targetPed or srcPed == 0 or targetPed == 0 then return end

    if action == 'bring' then
        local coords = GetEntityCoords(srcPed)
        TriggerClientEvent('4way_admin:clientAction', target, 'bring', { x = coords.x, y = coords.y, z = coords.z })
    elseif action == 'goto' then
        local coords = GetEntityCoords(targetPed)
        TriggerClientEvent('4way_admin:clientAction', src, 'goto', { x = coords.x, y = coords.y, z = coords.z })
    elseif action == 'freeze' then
        frozen[target] = not frozen[target]
        TriggerClientEvent('4way_admin:clientAction', target, 'freeze')
    else
        TriggerClientEvent('4way_admin:clientAction', target, action)
    end

    logAction(src, action, target, ('target=%s'):format(target))
    notify(src, ('Művelet végrehajtva: %s | ID: %s'):format(action, target), 'success')
end)

AddEventHandler('playerDropped', function()
    duty[source] = nil
    frozen[source] = nil
end)

print('^3[4WAY ADMIN]^7 Admin duty and server-side permission checks loaded.')
