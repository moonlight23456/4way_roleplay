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


local function sendDiscordLog(channel, title, description, fields)
    local webhook = Config.Webhooks and Config.Webhooks[channel]
    if type(webhook) ~= 'string' or webhook == '' then return false end

    local embed = {
        title = tostring(title or '4WAY ROLEPLAY'):sub(1, 256),
        description = tostring(description or ''):sub(1, 4000),
        color = 14001743,
        fields = type(fields) == 'table' and fields or {},
        footer = { text = '4WAY ROLEPLAY | Audit log' },
        timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ')
    }

    PerformHttpRequest(webhook, function(status)
        if status and status >= 400 then
            print(('[4WAY DISCORD] Webhook %s returned HTTP %s'):format(channel, status))
        end
    end, 'POST', json.encode({
        username = '4WAY ROLEPLAY',
        embeds = { embed }
    }), { ['Content-Type'] = 'application/json' })

    return true
end

exports('SendDiscordLog', sendDiscordLog)


local playerNames = {}

AddEventHandler('playerJoining', function()
    local src = source
    local name = GetPlayerName(src) or ('ID %s'):format(src)
    playerNames[src] = name
    MySQL.insert('INSERT INTO 4way_player_logs (player_identifier, player_name, event, details) VALUES (NULL, ?, ?, ?)', {
        name, 'join', 'Connected to 4WAY ROLEPLAY'
    })
    sendDiscordLog('player', 'Játékos csatlakozott', ('%s csatlakozott a szerverhez.'):format(name), {
        { name = 'Szerver ID', value = tostring(src), inline = true }
    })
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    local name = playerNames[src] or GetPlayerName(src) or ('ID %s'):format(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    local identifier = xPlayer and xPlayer.identifier or nil
    if identifier then
        MySQL.insert('INSERT INTO 4way_player_logs (player_identifier, player_name, event, details) VALUES (?, ?, ?, ?)', {
            identifier, name, 'leave', tostring(reason or 'Disconnected'):sub(1, 500)
        })
    else
        MySQL.insert('INSERT INTO 4way_player_logs (player_identifier, player_name, event, details) VALUES (NULL, ?, ?, ?)', {
            name, 'leave', tostring(reason or 'Disconnected'):sub(1, 500)
        })
    end
    sendDiscordLog('player', 'Játékos kilépett', ('%s elhagyta a szervert.'):format(name), {
        { name = 'Szerver ID', value = tostring(src), inline = true },
        { name = 'Indok', value = tostring(reason or 'Ismeretlen'):sub(1, 900), inline = false }
    })
    playerNames[src] = nil
end)
