local huntActive = false
local currentStep = 1

local function startGhostHunt()
    if huntActive then
        exports['4way_branding']:Notify({ title = 'PARANORMÁLIS JELENSÉG', description = 'Már folyamatban van egy nyomozásod.', type = 'error' })
        return
    end
    huntActive = true
    currentStep = 1
    exports['4way_branding']:Notify({ title = '4WAY | SZELLEMVADÁSZ', description = 'A rádió furcsa zajt fogott. Keresd meg a három paranormális nyomot a környéken!', type = 'inform' })
    TriggerServerEvent('4way_world:beginHunt')
end

CreateThread(function()
    while true do
        local wait = 1000
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local dist = #(coords - WorldConfig.GhostHuntStart)
        if dist < 20.0 then
            wait = 0
            DrawMarker(2, WorldConfig.GhostHuntStart.x, WorldConfig.GhostHuntStart.y, WorldConfig.GhostHuntStart.z + 0.2, 0.0,0.0,0.0,0.0,0.0,0.0,0.35,0.35,0.35,214,168,79,180,false,true,2,false,nil,nil,false)
            if dist < 2.0 then
                lib.showTextUI('[E] Paranormális kutatás indítása')
                if IsControlJustReleased(0, 38) then startGhostHunt() end
            else
                lib.hideTextUI()
            end
        else
            lib.hideTextUI()
        end
        Wait(wait)
    end
end)

RegisterNetEvent('4way_world:nextClue', function(step)
    currentStep = step
    if step <= #WorldConfig.GhostHuntPoints then
        local p = WorldConfig.GhostHuntPoints[step]
        SetNewWaypoint(p.x, p.y)
        exports['4way_branding']:Notify({ title = 'SZELLEMVADÁSZ', description = ('Új nyom rögzítve (%s/3). Kövesd a GPS-t!'):format(step), type = 'success' })
    else
        huntActive = false
        exports['4way_branding']:Notify({ title = 'SZELLEMVADÁSZ', description = 'A nyomozás lezárult. Jelentés elküldve.', type = 'success' })
    end
end)

RegisterNetEvent('4way_world:cancelHunt', function()
    huntActive = false
    currentStep = 1
end)

CreateThread(function()
    while true do
        Wait(500)
        if huntActive and currentStep <= #WorldConfig.GhostHuntPoints then
            local coords = GetEntityCoords(PlayerPedId())
            local point = WorldConfig.GhostHuntPoints[currentStep]
            if #(coords - point) < 3.0 then
                TriggerServerEvent('4way_world:checkClue', currentStep)
                Wait(5000)
            end
        end
    end
end)
