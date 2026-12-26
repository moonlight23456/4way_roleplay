local ESX = exports['es_extended']:getSharedObject()
local duty = {}
local frozen = {}

local function allowed(src)
    return IsPlayerAceAllowed(src, '4way.admin')
end

local function logAction(src, action, target, details)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end
    local targetPlayer = target and ESX.GetPlayerFromId(target) or nil
    MySQL.insert('INSERT INTO 4way_admin_logs (staff_identifier, staff_name, action, target_identifier, details) VALUES (?, ?, ?, ?, ?)', {
        xPlayer.identifier, GetPlayerName(src) or 'Unknown', action,
        targetPlayer and targetPlayer.identifier or nil,
        details
    })
    exports['4way_core']:SendDiscordLog('admin', 'Admin művelet', ('%s végrehajtotta: %s'):format(GetPlayerName(src) or 'Unknown', action), {
        { name = 'Célpont', value = target and tostring(target) or 'Nincs', inline = true },
        { name = 'Részletek', value = tostring(details or 'Nincs'):sub(1, 900), inline = false }
    })
end

RegisterNetEvent('4way_admin:toggleDuty', function()
    local src = source
    if not allowed(src) and not IsPlayerAceAllowed(src, '4way.duty') then
        print(('[4WAY SECURITY] %s tried to use staff duty'):format(src))
        return
    end
    duty[src] = not duty[src]
    TriggerClientEvent('4way_admin:setDuty', src, duty[src])
    logAction(src, duty[src] and 'duty_on' or 'duty_off', nil, 'Admin duty changed')
end)

RegisterNetEvent('4way_admin:requestPanel', function()
    local src = source
    if not allowed(src) or not duty[src] then return end
    local players = {}
    for _, id in ipairs(GetPlayers()) do
        local sid = tonumber(id)
        players[#players + 1] = { id = sid, name = GetPlayerName(sid) or 'Unknown', ping = GetPlayerPing(sid) }
    end
    TriggerClientEvent('4way_admin:openPanel', src, { players = players })
end)

RegisterNetEvent('4way_admin:playerAction', function(action, target)
    local src = source
    target = tonumber(target)
    if not allowed(src) or not duty[src] or not target or not GetPlayerName(target) then return end

    local permitted = {
        bring = true, goto = true, revive = true, heal = true, freeze = true
    }
    if not permitted[action] then return end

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
end)

AddEventHandler('playerDropped', function()
    duty[source] = nil
    frozen[source] = nil
end)
