local MODE = MODE

MODE.name = "sandbox"
MODE.PrintName = "Sandbox"
MODE.Description = "Random spawns and an open spawn menu: props, entities, weapons, vehicles and NPCs. Everyone has a spawn limit."

MODE.start_time = 0
MODE.end_time = 8
MODE.ROUND_TIME = 2700

MODE.LootSpawn = false
MODE.GuiltDisabled = true
MODE.randomSpawns = true
MODE.Chance = 0

MODE.RespawnDelay = 5
MODE.Limits = {props = 50, sents = 10, vehicles = 1, npcs = 3}
MODE.ServerLimits = {props = 600, sents = 150, vehicles = 12, npcs = 20}
