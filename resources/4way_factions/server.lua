local ESX = exports['es_extended']:getSharedObject()

local function factionFor(jobName)
    for name, faction in pairs(Config.Factions) do
        if jobName == name then return name, faction, false end
        if jobName == faction.offJob then return name, faction, true end
    end
end

local function tell(src, message, kind)
    TriggerClientEvent('4way_factions:client:notify', src, message, kind or 'inform')
end

local function audit(src, action, targetId, factionName, details)
    local actor = ESX.GetPlayerFromId(src)
    local target = targetId and ESX.GetPlayerFromId(targetId) or nil
    MySQL.insert('INSERT INTO 4way_faction_logs (actor_identifier, actor_name, target_identifier, target_name, faction, action, details) VALUES (?, ?, ?, ?, ?, ?, ?)', {
        actor and actor.identifier or 'unknown',
        GetPlayerName(src) or 'Unknown',
        target and target.identifier or nil,
        targetId and GetPlayerName(targetId) or nil,
        factionName or 'unknown',
        action,
        tostring(details or ''):sub(1, 1000)
    })
end

local function onlineMembers(factionName)
    local list = {}
    local faction = Config.Factions[factionName]
    for _, player in pairs(ESX.GetExtendedPlayers()) do
        local job = player.job and player.job.name
        if job == factionName or job == faction.offJob then
            local grade = tonumber(player.job.grade) or 0
            list[#list+1] = {
                id = player.source,
                name = GetPlayerName(player.source) or ('ID %s'):format(player.source),
                gradeLabel = faction.grades[grade] or ('Rang %s'):format(grade),
                duty = job == factionName,
                grade = grade
            }
        end
    end
    table.sort(list, function(a,b) return a.grade > b.grade end)
    return list
end

lib.callback.register('4way_factions:server:getDashboard', function(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or not xPlayer.job then return { member=false } end
    local name, faction, offDuty = factionFor(xPlayer.job.name)
    if not faction then return { member=false } end
    local grade = tonumber(xPlayer.job.grade) or 0
    return {
        member=true,
        label=faction.label,
        duty=not offDuty,
        gradeLabel=faction.grades[grade] or 'Ismeretlen rang',
        canManage=grade >= faction.manageGrade,
        members=onlineMembers(name)
    }
end)

RegisterNetEvent('4way_factions:server:toggleDuty', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or not xPlayer.job then return end
    local name, faction, offDuty = factionFor(xPlayer.job.name)
    if not faction then tell(src, 'Nem tartozol támogatott frakcióhoz.', 'error'); return end
    local grade = tonumber(xPlayer.job.grade) or 0
    xPlayer.setJob(offDuty and name or faction.offJob, grade)
    tell(src, offDuty and 'Szolgálatba léptél.' or 'Kiléptél a szolgálatból.', 'success')
    audit(src, offDuty and 'duty_on' or 'duty_off', nil, name, 'Duty állapot módosítva')
end)

local function managerAndTarget(src, targetId)
    local actor, target = ESX.GetPlayerFromId(src), ESX.GetPlayerFromId(targetId)
    if not actor or not target or not actor.job or not target.job then return end
    local factionName, faction = factionFor(actor.job.name)
    if not faction or (tonumber(actor.job.grade) or 0) < faction.manageGrade then return end
    local targetFaction = factionFor(target.job.name)
    if targetFaction and targetFaction ~= factionName then return end
    local a = GetPlayerPed(src)
    local b = GetPlayerPed(targetId)
    if not a or not b or #(GetEntityCoords(a) - GetEntityCoords(b)) > Config.InviteDistance then return end
    return actor, target, factionName, faction
end

RegisterNetEvent('4way_factions:server:hire', function(targetId)
    local src = source
    targetId = tonumber(targetId)
    if not targetId or targetId == src then return end
    local actor, target, factionName, faction = managerAndTarget(src, targetId)
    if not actor then tell(src, 'Nincs jogosultság, vagy a játékos túl messze van.', 'error'); return end
    if target.job.name ~= Config.UnemployedJob then tell(src, 'A játékosnak előbb munkanélkülinek kell lennie.', 'error'); return end
    target.setJob(factionName, 0)
    tell(src, 'Sikeres felvétel.', 'success')
    tell(targetId, 'Felvettek ide: ' .. faction.label, 'success')
    audit(src, 'hire', targetId, factionName, 'Új tag felvétele')
end)

RegisterNetEvent('4way_factions:server:fire', function(targetId)
    local src = source
    targetId = tonumber(targetId)
    if not targetId or targetId == src then return end
    local actor, target, factionName = managerAndTarget(src, targetId)
    if not actor then tell(src, 'Nincs jogosultság, vagy a játékos túl messze van.', 'error'); return end
    local targetFaction = factionFor(target.job.name)
    if targetFaction ~= factionName then tell(src, 'A játékos nem a frakciód tagja.', 'error'); return end
    if (tonumber(target.job.grade) or 0) >= (tonumber(actor.job.grade) or 0) then tell(src, 'Azonos vagy magasabb rangú tagot nem bocsáthatsz el.', 'error'); return end
    target.setJob(Config.UnemployedJob, Config.UnemployedGrade)
    tell(src, 'A játékost eltávolítottad.', 'success')
    tell(targetId, 'Eltávolítottak a frakcióból.', 'error')
    audit(src, 'fire', targetId, factionName, 'Tag elbocsátása')
end)

RegisterNetEvent('4way_factions:server:setGrade', function(targetId, grade)
    local src = source
    targetId, grade = tonumber(targetId), tonumber(grade)
    if not targetId or not grade or targetId == src or grade < 0 or grade > 2 then return end
    local actor, target, factionName, faction = managerAndTarget(src, targetId)
    if not actor then tell(src, 'Nincs jogosultság, vagy a játékos túl messze van.', 'error'); return end
    if factionFor(target.job.name) ~= factionName then tell(src, 'A játékos nem a frakciód tagja.', 'error'); return end
    local actorGrade, targetGrade = tonumber(actor.job.grade) or 0, tonumber(target.job.grade) or 0
    if targetGrade >= actorGrade or grade >= actorGrade then tell(src, 'Csak nálad alacsonyabb rangot módosíthatsz.', 'error'); return end
    local _, _, offDuty = factionFor(target.job.name)
    target.setJob(offDuty and faction.offJob or factionName, grade)
    tell(src, 'A rang módosult.', 'success')
    tell(targetId, 'Új rangod: ' .. (faction.grades[grade] or tostring(grade)), 'success')
    audit(src, 'grade', targetId, factionName, ('Új rang: %s'):format(grade))
end)

print('^3[4WAY]^7 Faction system loaded')
