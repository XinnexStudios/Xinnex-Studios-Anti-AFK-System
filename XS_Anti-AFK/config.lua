-- Configuration for the AFK System

Config = {}

Config.AFKThreshold = 300000 -- Time in milliseconds before a player is considered AFK (e.g., 5 minutes)
Config.KickAfterAFK = 1800000 -- Time in milliseconds after being AFK before a player is kicked (e.g., 30 minutes)
Config.KickMessage = "You have been kicked for being AFK for too long."
Config.TeleportAFKPlayers = false -- Set to true to teleport AFK players to a specific coordinate
Config.TeleportCoordinates = vector3(0.0, 0.0, 0.0) -- Coordinates to teleport AFK players to