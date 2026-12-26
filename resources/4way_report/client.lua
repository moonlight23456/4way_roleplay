RegisterCommand('report', function()
    local input = lib.inputDialog('4WAY | Játékos report', {
        { type = 'select', label = 'Kategória', required = true, options = {
            { value = 'player', label = 'Játékos' },
            { value = 'bug', label = 'Hiba / bug' },
            { value = 'question', label = 'Kérdés' },
            { value = 'other', label = 'Egyéb' }
        }},
        { type = 'input', label = 'Tárgy', required = true, min = 4, max = 100 },
        { type = 'textarea', label = 'Leírás', required = true, min = 10, max = 1000 }
    })
    if not input then return end
    TriggerServerEvent('4way_report:create', input[1], input[2], input[3])
end, false)

RegisterNetEvent('4way_report:notify', function(message, kind)
    exports['4way_branding']:Notify({ title = '4WAY REPORT', description = message, type = kind or 'inform' })
end)
