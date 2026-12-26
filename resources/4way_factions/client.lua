local function notify(message, kind)
    exports['4way_branding']:Notify({ title = '4WAY ROLEPLAY', description = message, type = kind or 'inform' })
end

local function openMenu(data)
    if not data.member then notify('Nem tartozol támogatott frakcióhoz.', 'error'); return end
    local options = {
        { title = data.duty and 'Szolgálat befejezése' or 'Szolgálat megkezdése', icon = 'power-off',
          onSelect = function() TriggerServerEvent('4way_factions:server:toggleDuty'); Wait(300); ExecuteCommand('frakcio') end },
        { title = 'Online frakciótagok', icon = 'users', description = tostring(#data.members) .. ' online tag',
          onSelect = function()
              local rows = {}
              for _, m in ipairs(data.members) do
                  rows[#rows+1] = { title = ('[%s] %s'):format(m.id, m.name), description = m.gradeLabel .. (m.duty and ' | Szolgálatban' or ' | Szolgálaton kívül') }
              end
              if #rows == 0 then rows[1] = { title = 'Nincs online tag', disabled = true } end
              lib.registerContext({ id = '4way_faction_roster', title = 'Frakciótagok', menu = '4way_faction_menu', options = rows })
              lib.showContext('4way_faction_roster')
          end }
    }
    if data.canManage then
        options[#options+1] = { title = 'Új tag felvétele', icon = 'user-plus', onSelect = function()
            local v = lib.inputDialog('Új frakciótag', {{ type='number', label='Játékos szerver ID', required=true, min=1 }})
            if v then TriggerServerEvent('4way_factions:server:hire', tonumber(v[1])) end
        end }
        options[#options+1] = { title = 'Tag elbocsátása', icon = 'user-minus', onSelect = function()
            local v = lib.inputDialog('Tag elbocsátása', {{ type='number', label='Játékos szerver ID', required=true, min=1 }})
            if v then TriggerServerEvent('4way_factions:server:fire', tonumber(v[1])) end
        end }
        options[#options+1] = { title = 'Rang módosítása', icon = 'ranking-star', onSelect = function()
            local v = lib.inputDialog('Rang módosítása', {
                { type='number', label='Játékos szerver ID', required=true, min=1 },
                { type='number', label='Új rang (0–2)', required=true, min=0, max=2 }
            })
            if v then TriggerServerEvent('4way_factions:server:setGrade', tonumber(v[1]), tonumber(v[2])) end
        end }
    end
    lib.registerContext({ id = '4way_faction_menu', title = data.label, options = options })
    lib.showContext('4way_faction_menu')
end

RegisterCommand('frakcio', function()
    lib.callback('4way_factions:server:getDashboard', false, function(data) openMenu(data or { member=false }) end)
end, false)
RegisterKeyMapping('frakcio', '4WAY frakciómenü', 'keyboard', 'F6')
RegisterNetEvent('4way_factions:client:notify', function(message, kind) notify(message, kind) end)
