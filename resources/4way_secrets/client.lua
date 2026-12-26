local nearbyKey

CreateThread(function()
    while true do
        local sleep = 1200
        local coords = GetEntityCoords(PlayerPedId())
        nearbyKey = nil

        for key, secret in pairs(SecretsConfig.Discoveries) do
            local distance = #(coords - secret.coords)
            if distance < SecretsConfig.MarkerDistance then
                sleep = 0
                DrawMarker(2, secret.coords.x, secret.coords.y, secret.coords.z + 0.2, 0.0,0.0,0.0,0.0,0.0,0.0,0.28,0.28,0.28,214,168,79,160,false,true,2,false,nil,nil,false)
                if distance < SecretsConfig.InteractDistance then
                    nearbyKey = key
                    lib.showTextUI('[E] Rejtély felfedezése')
                    if IsControlJustReleased(0, 38) then
                        TriggerServerEvent('4way_secrets:discover', key)
                        Wait(1500)
                    end
                end
            end
        end

        if not nearbyKey then lib.hideTextUI() end
        Wait(sleep)
    end
end)

RegisterNetEvent('4way_secrets:result', function(success, message)
    lib.notify({
        title = '4WAY | TITKOS FELFEDEZÉS',
        description = message,
        type = success and 'success' or 'inform',
        duration = 7000
    })
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then lib.hideTextUI() end
end)
