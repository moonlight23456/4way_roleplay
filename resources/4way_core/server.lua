local ESX = exports['es_extended']:getSharedObject()

exports('GetCurrencyLabel', function()
    return Config.Brand.currency
end)

exports('GetStaffRank', function(source)
    for group, _ in pairs(Config.StaffGroups) do
        if IsPlayerAceAllowed(source, ('4way.rank.%s'):format(group)) then
            return group
        end
    end
    if IsPlayerAceAllowed(source, '4way.admin') then return 'staff' end
    return nil
end)

RegisterNetEvent('4way:server:logAdminAction', function(action, targetIdentifier, details)
    local src = source
    if not IsPlayerAceAllowed(src, '4way.admin') then
        print(('[4WAY SECURITY] Unauthorized admin log event from %s'):format(src))
        return
    end

    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    MySQL.insert('INSERT INTO 4way_admin_logs (staff_identifier, staff_name, action, target_identifier, details) VALUES (?, ?, ?, ?, ?)', {
        xPlayer.identifier,
        GetPlayerName(src) or 'Unknown',
        tostring(action):sub(1, 64),
        targetIdentifier and tostring(targetIdentifier):sub(1, 80) or nil,
        details and tostring(details):sub(1, 2000) or nil
    })
end)

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    print('^3[4WAY]^7 Core loaded | FRC | black/gold')
end)
