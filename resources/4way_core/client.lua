CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(500) end
    Wait(2500)
    exports['4way_branding']:Notify({ title = '4WAY ROLEPLAY', description = 'Üdvözlünk a szerveren!', type = 'success' })
end)
