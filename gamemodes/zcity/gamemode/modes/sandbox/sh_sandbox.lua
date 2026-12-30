local MODE = MODE

MODE.name = "sandbox"
MODE.PrintName = "Sandbox"
MODE.Description = "Random spawns, the full spawn menu and the toolgun for everyone. Everyone has a spawn limit."

MODE.start_time = 0
MODE.end_time = 8
MODE.ROUND_TIME = 2700

MODE.LootSpawn = false
MODE.GuiltDisabled = true
MODE.randomSpawns = true
MODE.Chance = 0

MODE.RespawnDelay = 5
MODE.Limits = {props = 50, sents = 10, vehicles = 1, npcs = 3, ragdolls = 5, constraints = 100, ropeconstraints = 50, other = 10}
MODE.ServerLimits = {props = 600, sents = 150, vehicles = 12, npcs = 20, ragdolls = 25, constraints = 800, ropeconstraints = 300}
