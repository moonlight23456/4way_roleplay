local onDuty = false

RegisterNetEvent('4way_admin:setDuty', function(state)
    onDuty = state == true
    exports['4way_branding']:Notify({ title = '4WAY ADMIN', description = onDuty and 'Admin Duty bekapcsolva.' or 'Admin Duty kikapcsolva.', type = onDuty and 'success' or 'inform' })
end)

RegisterCommand('adminduty', function()
    TriggerServerEvent('4way_admin:toggleDuty')
end, false)

RegisterCommand('4waypanel', function()
    if not onDuty then
        exports['4way_branding']:Notify({ title = '4WAY ADMIN', description = 'Előbb lépj Admin Duty-ba: /adminduty', type = 'error' })
        return
    end
    TriggerServerEvent('4way_admin:requestPanel')
end, true)

RegisterKeyMapping('4waypanel', '4WAY Adminpanel megnyitása', 'keyboard', 'O')

RegisterNetEvent('4way_admin:openPanel', function(data)
    if not onDuty then return end

    local options = {
        {
            title = 'Játékosok listája',
            icon = 'users',
            onSelect = function()
                local rows = {}
                for _, player in ipairs(data.players or {}) do
                    rows[#rows + 1] = {
                        title = ('[%s] %s'):format(player.id, player.name),
                        description = player.ping and ('Ping: %s ms'):format(player.ping) or '',
                        onSelect = function()
                            lib.registerContext({
                                id = '4way_player_actions',
                                title = 'Játékos műveletek',
                                menu = '4way_admin_main',
                                options = {
                                    { title = 'Bring', onSelect = function() TriggerServerEvent('4way_admin:playerAction', 'bring', player.id) end },
                                    { title = 'Goto', onSelect = function() TriggerServerEvent('4way_admin:playerAction', 'goto', player.id) end },
                                    { title = 'Revive', onSelect = function() TriggerServerEvent('4way_admin:playerAction', 'revive', player.id) end },
                                    { title = 'Heal', onSelect = function() TriggerServerEvent('4way_admin:playerAction', 'heal', player.id) end },
                                    { title = 'Freeze / unfreeze', onSelect = function() TriggerServerEvent('4way_admin:playerAction', 'freeze', player.id) end }
                                }
                            })
                            lib.showContext('4way_player_actions')
                        end
                    }
                end
                lib.registerContext({ id = '4way_admin_players', title = 'Játékosok', menu = '4way_admin_main', options = rows })
                lib.showContext('4way_admin_players')
            end
        },
        {
            title = 'Duty kikapcsolása',
            icon = 'power-off',
            onSelect = function() TriggerServerEvent('4way_admin:toggleDuty') end
        }
    }

    lib.registerContext({
        id = '4way_admin_main',
        title = '4WAY ROLEPLAY | ADMIN',
        description = 'Fekete-arany adminisztráció',
        options = options
    })
    lib.showContext('4way_admin_main')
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
