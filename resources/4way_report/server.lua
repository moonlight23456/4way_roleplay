local ESX = exports['es_extended']:getSharedObject()
local cooldown = {}

RegisterNetEvent('4way_report:create', function(category, subject, message)
    local src = source
    local now = os.time()
    if cooldown[src] and now - cooldown[src] < 120 then
        TriggerClientEvent('4way_report:notify', src, 'Várj két percet az új report előtt.', 'error')
        return
    end

    local valid = { player = true, bug = true, question = true, other = true }
    if not valid[category] or type(subject) ~= 'string' or type(message) ~= 'string' then return end
    subject, message = subject:sub(1, 100), message:sub(1, 1000)
    if #subject < 4 or #message < 10 then return end

    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    cooldown[src] = now
    local id = MySQL.insert.await('INSERT INTO 4way_reports (player_identifier, player_name, category, subject, message) VALUES (?, ?, ?, ?, ?)', {
        xPlayer.identifier, GetPlayerName(src) or 'Unknown', category, subject, message
    })
    exports['4way_core']:SendDiscordLog('reports', 'Új játékos report', ('#%s | %s | %s'):format(id, GetPlayerName(src) or 'Unknown', subject), {
        { name = 'Kategória', value = category, inline = true },
        { name = 'Üzenet', value = message:sub(1, 900), inline = false }
    })
    TriggerClientEvent('4way_report:notify', src, ('Report elküldve. Azonosító: #%s'):format(id), 'success')

    for _, playerId in ipairs(GetPlayers()) do
        local staff = tonumber(playerId)
        if IsPlayerAceAllowed(staff, '4way.report') or IsPlayerAceAllowed(staff, '4way.admin') then
            TriggerClientEvent('4way_report:notify', staff, ('Új report #%s | %s'):format(id, subject), 'inform')
        end
    end
end)

RegisterCommand('reports', function(src)
    if src == 0 or IsPlayerAceAllowed(src, '4way.report') or IsPlayerAceAllowed(src, '4way.admin') then
        local rows = MySQL.query.await('SELECT id, player_name, category, subject, status, created_at FROM 4way_reports WHERE status != ? ORDER BY created_at ASC LIMIT 50', { 'closed' })
        if src == 0 then
            for _, row in ipairs(rows) do print(('#%s %s [%s] %s'):format(row.id, row.player_name, row.status, row.subject)) end
        else
            TriggerClientEvent('4way_branding:notify', src, { title = '4WAY REPORT', description = ('Nyitott reportok: %s.'):format(#rows), type = 'inform' })
        end
    end
end, false)

AddEventHandler('playerDropped', function()
    cooldown[source] = nil
end)
