ESX = exports['es_extended']:getSharedObject()

-- Commande /video réservée aux staff
RegisterCommand('video', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local group = xPlayer.getGroup()
    if group ~= 'admin' and group ~= 'superadmin' then
        TriggerClientEvent('esx:showNotification', source,
            "? Tu n'as pas la permission.")
        return
    end

    local url = args[1]
    if not url then
        TriggerClientEvent('esx:showNotification', source,
            "? Utilisation : /video lien_youtube")
        return
    end

    -- Lance la vidéo pour tous les joueurs
    TriggerClientEvent('esx_video:play', -1, url)
end, false)

-- Commande /stopvideo accessible à tous
RegisterCommand('stopvideo', function(source, args)
    TriggerClientEvent('esx_video:stop', -1)
end, false)
