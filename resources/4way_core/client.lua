CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(500) end
    Wait(2500)
    lib.notify({
        title = '4WAY ROLEPLAY',
        description = 'Üdvözlünk a szerveren!',
        type = 'success',
        duration = 5000
    })
end)
