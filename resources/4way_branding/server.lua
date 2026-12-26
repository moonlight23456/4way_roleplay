local ESX = exports['es_extended']:getSharedObject()

AddEventHandler('playerDropped', function()
    -- Nincs perzisztens HUD állapot; minden adat az ESX aktuális játékosadataiból frissül.
end)
