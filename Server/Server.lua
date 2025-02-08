QBCore = exports['qb-core']:GetCoreObject()

RegisterServerEvent('Rovoard:Open')
AddEventHandler('Rovoard:Open', function ()
    local src = source
    local xPlayers = QBCore.Functions.GetPlayers()
    local players = {}
    local data = {}
    local robos = {}

    for i = 1, #xPlayers, 1 do
        local player = QBCore.Functions.GetPlayer(xPlayers[i])
        if player then
            table.insert(players, {
                source = xPlayers[i],
                name = GetPlayerName(xPlayers[i]),
                ping = GetPlayerPing(xPlayers[i]),
                max = GetConvarInt('sv_maxclients', 32),
                total = #xPlayers
            })
        end
    end

    table.sort(players, function(a, b) return a.source < b.source end)

    for k, v in pairs(Config.Jobs) do 
        local count = 0
        for _, playerId in pairs(xPlayers) do
            local player = QBCore.Functions.GetPlayer(playerId)
            if player and player.PlayerData.job.name == v.job then
                count = count + 1
            end
        end
        table.insert(data, {job = v.job, label = v.label, count = count, color = v.color})
    end  

    for k, v in pairs(Config.Robos) do 
        local contador = 0
        for _, playerId in pairs(xPlayers) do
            local player = QBCore.Functions.GetPlayer(playerId)
            if player and player.PlayerData.job.name == v.job then
                contador = contador + 1
            end
        end
        table.insert(robos, {job = v.job, contador = contador, label = v.label, required = v.required})
    end

    TriggerClientEvent('Rovoard:Open', src, players, data, robos)
end)
