local ESX = exports['es_extended']:getSharedObject()
local hunts = {}
local cooldowns = {}

RegisterNetEvent('4way_world:beginHunt', function()
    local src = source
    local ped = GetPlayerPed(src)
    if not ped or ped == 0 then return end
    if cooldowns[src] and os.time() < cooldowns[src] then
        TriggerClientEvent('4way_world:cancelHunt', src)
        TriggerClientEvent('4way_branding:notify', src, { title = 'SZELLEMVADÁSZ', description = 'A következő nyomozás előtt pihenned kell.', type = 'error' })
        return
    end
    local coords = GetEntityCoords(ped)
    if #(coords - WorldConfig.GhostHuntStart) > 5.0 then return end
    if hunts[src] then return end
    hunts[src] = { step = 1, started = os.time() }
    TriggerClientEvent('4way_world:nextClue', src, 1)
end)

RegisterNetEvent('4way_world:checkClue', function(step)
    local src = source
    local hunt = hunts[src]
    if not hunt or tonumber(step) ~= hunt.step then return end
    if os.time() - hunt.started < (hunt.step * 4) then return end

    local ped = GetPlayerPed(src)
    if not ped or ped == 0 then return end
    local coords = GetEntityCoords(ped)
    local target = WorldConfig.GhostHuntPoints[hunt.step]
    if not target or #(coords - target) > 5.0 then return end

    hunt.step = hunt.step + 1
    if hunt.step > #WorldConfig.GhostHuntPoints then
        hunts[src] = nil
        cooldowns[src] = os.time() + 600
        local xPlayer = ESX.GetPlayerFromId(src)
        if xPlayer then
            local reward = math.random(WorldConfig.Reward.min, WorldConfig.Reward.max)
            xPlayer.addMoney(reward)
            exports['4way_core']:SendDiscordLog('discoveries', 'Szellemvadászat teljesítve', ('%s lezárta a paranormális nyomozást.'):format(GetPlayerName(src) or 'Unknown'), {
                { name = 'Jutalom', value = ('%s FRC'):format(reward), inline = true }
            })
            MySQL.insert('INSERT INTO 4way_activity_progress (identifier, activity, xp, completed) VALUES (?, ?, ?, 1) ON DUPLICATE KEY UPDATE xp = xp + VALUES(xp), completed = completed + 1', {
                xPlayer.identifier, 'ghost_hunter', 50
            })
            TriggerClientEvent('4way_world:nextClue', src, #WorldConfig.GhostHuntPoints + 1)
        end
    else
        TriggerClientEvent('4way_world:nextClue', src, hunt.step)
    end
end)

AddEventHandler('playerDropped', function()
    hunts[source] = nil
    cooldowns[source] = nil
end)
