-- Client-side script for AFK detection

local lastActivity = GetGameTimer()
local afkThreshold = Config.AFKThreshold
local isAFK = false

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000) -- Check every second

        if IsControlJustPressed(0, 1) or IsControlJustPressed(0, 2) or IsAnyControlPressed() or IsPedShooting(PlayerPedId()) or IsPedJumping(PlayerPedId()) or IsPedRunning(PlayerPedId()) or IsPedWalking(PlayerPedId()) then
            lastActivity = GetGameTimer()
            if isAFK then
                isAFK = false
                TriggerServerEvent('afkSystem:playerActive')
            end
        end

        if (GetGameTimer() - lastActivity) > afkThreshold and not isAFK then
            isAFK = true
            TriggerServerEvent('afkSystem:playerAFK')
        end
    end
end)

RegisterNetEvent('afkSystem:kickPlayer')
AddEventHandler('afkSystem:kickPlayer', function(reason)
    -- Implement kick logic here, e.g., kick(reason)
    print('You have been kicked for AFK: ' .. reason)
end)