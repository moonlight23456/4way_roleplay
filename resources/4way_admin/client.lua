local onDuty = false
local panelOpen = false

local function notify(message, kind)
    exports['4way_branding']:Notify({
        title = '4WAY ADMIN',
        description = tostring(message or ''),
        type = kind or 'inform'
    })
end

RegisterNetEvent('4way_admin:notify', notify)

RegisterNetEvent('4way_admin:setDuty', function(state)
    onDuty = state == true
    if not onDuty then
        panelOpen = false
        SetNuiFocus(false, false)
        SendNUIMessage({ action = 'close' })
    end
    notify(onDuty and 'Admin Duty bekapcsolva.' or 'Admin Duty kikapcsolva.', onDuty and 'success' or 'inform')
end)

RegisterCommand('adminduty', function()
    TriggerServerEvent('4way_admin:toggleDuty')
end, false)

RegisterCommand('4waypanel', function()
    if not onDuty then
        notify('Előbb lépj Admin Duty-ba: /adminduty', 'error')
        return
    end
    TriggerServerEvent('4way_admin:requestPanel')
end, false)

RegisterKeyMapping('4waypanel', '4WAY Adminpanel megnyitása', 'keyboard', 'O')

RegisterNetEvent('4way_admin:openPanel', function(data)
    if not onDuty then return end
    panelOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', data = data or { players = {} } })
end)

RegisterNetEvent('4way_admin:closePanel', function()
    panelOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end)

RegisterNUICallback('close', function(_, cb)
    panelOpen = false
    SetNuiFocus(false, false)
    cb({ ok = true })
end)

RegisterNUICallback('refresh', function(_, cb)
    if onDuty then TriggerServerEvent('4way_admin:refreshPanel') end
    cb({ ok = true })
end)

RegisterNUICallback('action', function(data, cb)
    if onDuty and data and data.action and data.target then
        TriggerServerEvent('4way_admin:playerAction', data.action, tonumber(data.target))
    end
    cb({ ok = true })
end)

RegisterNetEvent('4way_admin:clientAction', function(action, coords)
    local ped = PlayerPedId()
    if action == 'revive' then
        local c = GetEntityCoords(ped)
        NetworkResurrectLocalPlayer(c.x, c.y, c.z, GetEntityHeading(ped), true, false)
        SetEntityHealth(ped, 200)
        ClearPedTasksImmediately(ped)
    elseif action == 'heal' then
        SetEntityHealth(ped, 200)
        ClearPedBloodDamage(ped)
    elseif action == 'freeze' then
        FreezeEntityPosition(ped, not IsEntityPositionFrozen(ped))
    elseif action == 'bring' and coords then
        SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, false)
    elseif action == 'goto' and coords then
        SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, false)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        SetNuiFocus(false, false)
    end
end)
