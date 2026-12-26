local ESX = exports['es_extended']:getSharedObject()
local active = {}
local lastAction = {}

local function notify(src, message, kind)
    TriggerClientEvent('ox_lib:notify', src, {
        title = '4WAY TEVÉKENYSÉGEK',
        description = message,
        type = kind or 'inform'
    })
end

RegisterNetEvent('4way_activities:start', function(activityId)
    local src = source
    if type(activityId) ~= 'string' then return end

    local activity = ActivitiesConfig.Jobs[activityId]
    if not activity then return end

    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    active[src] = { id = activityId, step = 1, startedAt = os.time(), lastStepAt = os.time() }
    TriggerClientEvent('4way_activities:sync', src, { id = activityId, step = 1 })
end)

RegisterNetEvent('4way_activities:stop', function()
    local src = source
    active[src] = nil
    TriggerClientEvent('4way_activities:sync', src, nil)
end)

RegisterNetEvent('4way_activities:completeStep', function()
    local src = source
    local state = active[src]
    if not state then return end

    local now = os.time()
    if lastAction[src] and now - lastAction[src] < ActivitiesConfig.CooldownSeconds then
        notify(src, 'Kérlek várj egy kicsit a következő feladat előtt.', 'error')
        return
    end

    if now - state.lastStepAt < ActivitiesConfig.MinimumStepSeconds then return end

    local activity = ActivitiesConfig.Jobs[state.id]
    local target = activity and activity.points[state.step]
    local ped = GetPlayerPed(src)
    if not target or not ped or ped == 0 then return end

    local coords = GetEntityCoords(ped)
    if #(coords - target) > (ActivitiesConfig.InteractDistance + 2.5) then
        print(('[4WAY SECURITY] Activity distance check failed for player %s'):format(src))
        return
    end

    lastAction[src] = now
    state.step = state.step + 1
    state.lastStepAt = now

    if state.step > #activity.points then
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then active[src] = nil return end

        local reward = math.random(activity.reward.min, activity.reward.max)
        xPlayer.addMoney(reward)

        MySQL.update('INSERT INTO 4way_activity_progress (identifier, activity, xp, completed) VALUES (?, ?, ?, 1) ON DUPLICATE KEY UPDATE xp = xp + VALUES(xp), completed = completed + 1', {
            xPlayer.identifier, state.id, activity.xp
        })

        exports['4way_core']:SendDiscordLog('activities', 'Tevékenység teljesítve', ('%s teljesítette: %s'):format(GetPlayerName(src) or 'Unknown', activity.label), {
            { name = 'Jutalom', value = ('%s FRC'):format(reward), inline = true },
            { name = 'Azonosító', value = xPlayer.identifier, inline = true }
        })
        TriggerClientEvent('4way_activities:completed', src, reward)
        state.step = 1
        state.lastStepAt = now
    end

    TriggerClientEvent('4way_activities:updateStep', src, { id = state.id, step = state.step })
end)

AddEventHandler('playerDropped', function()
    active[source] = nil
    lastAction[source] = nil
end)
