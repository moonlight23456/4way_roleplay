local activeActivity
local currentPoint

local function notify(message, kind)
    exports['4way_branding']:Notify({ title = '4WAY TEVÉKENYSÉGEK', description = message, type = kind or 'inform' })
end

local function openActivities()
    local categories = { 'civil', 'hobby', 'secret' }
    local options = {}

    for _, category in ipairs(categories) do
        local categoryOptions = {}
        for id, activity in pairs(ActivitiesConfig.Jobs) do
            if activity.category == category then
                categoryOptions[#categoryOptions + 1] = {
                    title = activity.label,
                    description = activity.description,
                    onSelect = function()
                        TriggerServerEvent('4way_activities:start', id)
                    end
                }
            end
        end

        table.sort(categoryOptions, function(a, b) return a.title < b.title end)
        if #categoryOptions > 0 then
            options[#options + 1] = {
                title = ActivitiesConfig.CategoryLabels[category],
                menu = '4way_activities_' .. category,
                arrow = true
            }
            lib.registerContext({
                id = '4way_activities_' .. category,
                title = ActivitiesConfig.CategoryLabels[category],
                menu = '4way_activities_main',
                options = categoryOptions
            })
        end
    end

    options[#options + 1] = {
        title = 'Jelenlegi tevékenység leállítása',
        icon = 'stop',
        onSelect = function() TriggerServerEvent('4way_activities:stop') end
    }

    lib.registerContext({
        id = '4way_activities_main',
        title = '4WAY | Munkák és hobbik',
        options = options
    })
    lib.showContext('4way_activities_main')
end

RegisterCommand('tevekenysegek', openActivities, false)
RegisterCommand('munka', openActivities, false)

RegisterNetEvent('4way_activities:sync', function(data)
    activeActivity = data
    currentPoint = data and ActivitiesConfig.Jobs[data.id].points[data.step] or nil

    if data then
        notify(('Elkezdted: %s. Kövesd a GPS-t!'):format(ActivitiesConfig.Jobs[data.id].label), 'success')
        SetNewWaypoint(currentPoint.x, currentPoint.y)
    else
        notify('A tevékenységet befejezted vagy leállítottad.')
    end
end)

RegisterNetEvent('4way_activities:updateStep', function(data)
    activeActivity = data
    currentPoint = ActivitiesConfig.Jobs[data.id].points[data.step]
    SetNewWaypoint(currentPoint.x, currentPoint.y)
    notify(('Következő állomás: %s/%s'):format(data.step, #ActivitiesConfig.Jobs[data.id].points), 'success')
end)

RegisterNetEvent('4way_activities:completed', function(amount)
    notify(('Feladat teljesítve! Jutalom: %s FRC'):format(amount), 'success')
end)

CreateThread(function()
    while true do
        local sleep = 1000
        if activeActivity and currentPoint then
            local coords = GetEntityCoords(PlayerPedId())
            local distance = #(coords - currentPoint)
            if distance < ActivitiesConfig.MarkerDistance then
                sleep = 0
                DrawMarker(2, currentPoint.x, currentPoint.y, currentPoint.z + 0.25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.35, 0.35, 0.35, 214, 168, 79, 180, false, true, 2, false, nil, nil, false)
                if distance < ActivitiesConfig.InteractDistance then
                    lib.showTextUI('[E] Feladat elvégzése')
                    if IsControlJustReleased(0, 38) then
                        TriggerServerEvent('4way_activities:completeStep')
                        Wait(1000)
                    end
                else
                    lib.hideTextUI()
                end
            else
                lib.hideTextUI()
            end
        else
            lib.hideTextUI()
        end
        Wait(sleep)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then lib.hideTextUI() end
end)
