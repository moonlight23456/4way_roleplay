local ESX = exports['es_extended']:getSharedObject()
local playerLoaded = false
local lastPayload

local function getCash(data)
    for _, account in ipairs(data.accounts or {}) do
        if account.name == 'money' then return account.money or 0 end
    end
    return data.money or 0
end

local function sendHud()
    if not playerLoaded then return end
    local data = ESX.GetPlayerData()
    local ped = PlayerPedId()
    local job = data.job and data.job.label or 'Civil'
    local payload = {
        action = 'update',
        visible = not IsPauseMenuActive(),
        name = GetPlayerName(PlayerId()),
        id = GetPlayerServerId(PlayerId()),
        job = job,
        cash = getCash(data),
        health = math.max(0, GetEntityHealth(ped) - 100),
        armor = GetPedArmour(ped)
    }
    SendNUIMessage(payload)
    lastPayload = payload
end

RegisterNetEvent('esx:playerLoaded', function()
    playerLoaded = true
    Wait(1500)
    exports['4way_branding']:Notify({
        title = '4WAY ROLEPLAY',
        description = 'Üdvözlünk a szerveren! Jó játékot kívánunk.',
        type = 'success'
    })
    sendHud()
end)

RegisterNetEvent('esx:setJob', function()
    Wait(250)
    sendHud()
end)

RegisterNetEvent('esx:setAccountMoney', function()
    sendHud()
end)

CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(500) end
    Wait(5000)
    if ESX.IsPlayerLoaded and ESX.IsPlayerLoaded() then playerLoaded = true end
    while true do
        sendHud()
        Wait(1000)
    end
end)

local function showNotify(data)
    data = data or {}
    SendNUIMessage({
        action = 'notify',
        title = data.title or '4WAY ROLEPLAY',
        description = data.description or '',
        type = data.type or 'inform'
    })
end

RegisterNetEvent('4way_branding:notify', showNotify)
exports('Notify', showNotify)
