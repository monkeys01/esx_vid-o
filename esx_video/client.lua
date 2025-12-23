ESX = exports['es_extended']:getSharedObject()

-- Jouer une vidéo
RegisterNetEvent('esx_video:play')
AddEventHandler('esx_video:play', function(url)
    SendNUIMessage({
        action = "play",
        url = url
    })
end)

-- Stopper la vidéo
RegisterNetEvent('esx_video:stop')
AddEventHandler('esx_video:stop', function()
    SendNUIMessage({
        action = "stop"
    })
end)
