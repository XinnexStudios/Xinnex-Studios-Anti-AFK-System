-- Server-side script for AFK system

local afkPlayers = {}

RegisterNetEvent('afkSystem:playerAFK')
AddEventHandler('afkSystem:playerAFK', function()
    local _source = source
    print('Player ' .. GetPlayerName(_source) .. ' is AFK.')
    afkPlayers[_source] = GetGameTimer()

    if Config.TeleportAFKPlayers then
        -- Teleport player to AFK coordinates
        SetEntityCoords(GetPlayerPed(_source), Config.TeleportCoordinates.x, Config.TeleportCoordinates.y, Config.TeleportCoordinates.z, false, false, false, true)
    end

    Citizen.CreateThread(function()
        local playerSource = _source
        local afkStartTime = GetGameTimer()
        while afkPlayers[playerSource] and (GetGameTimer() - afkStartTime) < Config.KickAfterAFK do
            Citizen.Wait(1000) -- Check every second
        end

        if afkPlayers[playerSource] and (GetGameTimer() - afkStartTime) >= Config.KickAfterAFK then
            DropPlayer(playerSource, Config.KickMessage)
            afkPlayers[playerSource] = nil
        end
    end)
end)

RegisterNetEvent('afkSystem:playerActive')
AddEventHandler('afkSystem:playerActive', function()
    local _source = source
    print('Player ' .. GetPlayerName(_source) .. ' is now active.')
    afkPlayers[_source] = nil
end)