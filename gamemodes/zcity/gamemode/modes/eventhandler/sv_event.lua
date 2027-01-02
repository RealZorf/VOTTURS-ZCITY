local MODE = MODE

MODE.name = "event"
MODE.PrintName = "Event"
MODE.LootSpawn = false
MODE.GuiltDisabled = true
MODE.randomSpawns = true

MODE.Chance = 0

MODE.EndLogicType = 2 
MODE.EventersList = {} 
MODE.LootEnabled = false

local radius = nil
local mapsize = 7500

util.AddNetworkString("event_start")
util.AddNetworkString("event_end")
util.AddNetworkString("event_eventers_update")
util.AddNetworkString("event_loot_update")
util.AddNetworkString("event_loot_sync")
util.AddNetworkString("event_loot_add")
util.AddNetworkString("event_loot_remove")
util.AddNetworkString("event_loot_request")

function MODE:CanLaunch()
    return true
end

function MODE:Intermission()
	game.CleanUpMap()

	for k, ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then
			continue
		end
		
		ApplyAppearance(ply)
		ply:SetupTeam(0)
	end

	local rndpoints = zb.GetMapPoints("RandomSpawns")
	zonepoint = table.Random(rndpoints)

	net.Start("event_start")
	net.Broadcast()
end

function MODE:CheckAlivePlayers()
	local AlivePlyTbl = {}
	for _, ply in player.Iterator() do
		if not zb:CanActivelyParticipate(ply) then continue end
		AlivePlyTbl[#AlivePlyTbl + 1] = ply
	end
	return AlivePlyTbl
end

function MODE:ShouldRoundEnd()
    if self.EndLogicType == 1 then
        local aliveCount = 0
        local eventerCount = 0
        
        for _, ply in ipairs(zb:CheckAlive(true)) do
            aliveCount = aliveCount + 1
            if self.EventersList[ply:SteamID()] then
                eventerCount = eventerCount + 1
            end
        end
        
        return (aliveCount == eventerCount)
    elseif self.EndLogicType == 2 then
        return (#zb:CheckAlive(true) <= 1)
    elseif self.EndLogicType == 3 then
        return false
    end
    
    return (#zb:CheckAlive(true) <= 1) 
end

function MODE:RoundStart()
    self.EventersList = {}
    for _, ply in player.Iterator() do
        if zb.HasAccess(ply, "staff events") then
            self.EventersList[ply:SteamID()] = true
        end
    end
    
    net.Start("event_eventers_update")
    local data = {}
    for id, _ in pairs(self.EventersList) do
        table.insert(data, id)
    end
    net.WriteTable(data)
    net.Broadcast()

	for _, ply in player.Iterator() do
		if not ply:Alive() then continue end
		ply:SetSuppressPickupNotices(true)
		ply.noSound = true
		local hands = ply:Give("weapon_hands_sh")
		ply:SelectWeapon("weapon_hands_sh")

		timer.Simple(0.1,function()
			if IsValid(ply) then ply.noSound = false end
		end)

		ply:SetSuppressPickupNotices(false)
        
        if self.EventersList[ply:SteamID()] then
            zb.GiveRole(ply, "Eventer", Color(50, 200, 50))
        else
            zb.GiveRole(ply, GetGlobalString("ZB_EventRole","Player"), Color(190,15,15))
        end
	end

    if self.LootEnabled then
        if timer.Exists("EventLootSpawnTimer") then
            timer.Remove("EventLootSpawnTimer")
        end
        
        timer.Create("EventLootSpawnTimer", 5, 0, function() 
            if MODE.LootEnabled then
                hook.Run("Boxes Think")
            end
        end)
    end
end

function MODE:GiveWeapons()
end

function MODE:GiveEquipment()
end

function MODE:RoundThink()
    if self.LootEnabled and (self.nextBoxesThink or 0) < CurTime() then
        self.nextBoxesThink = CurTime() + 2
        hook.Run("Boxes Think")
    end
    
	if (zb.ROUND_START or 0) + 20 < CurTime() then
		-- radius = (mapsize * math.max(( (zb.ROUND_START + 300) - CurTime()) / 300,0.025))
		-- for _, ent in ents.Iterator() do
		-- 	if ent:GetPos():Distance( zonepoint and zonepoint.pos or Vector(0,0,0)) > radius then
		-- 		MakeDissolver( ent, ent:GetPos(), 0 )
		-- 	end
		-- end
	end
end

MODE.LootTable = {
    {50, {
        {4,"weapon_leadpipe"},
        {3,"weapon_hg_crowbar"},
        {2,"weapon_tomahawk"},
        {2,"weapon_hatchet"},
        {1,"weapon_hg_axe"},
        {1,"weapon_hg_crossbow"},
    }},
    {50, {
        {9,"*ammo*"},
        {9,"weapon_hk_usp"},
        {8,"weapon_revolver357"},
        {8,"weapon_deagle"},
        {8,"weapon_doublebarrel_short"},
        {8,"weapon_doublebarrel"},
        {8,"weapon_remington870"},
        {8,"weapon_glock18c"},
        {7,"weapon_mp5"},
        {6,"weapon_xm1014"},
        {6,"ent_armor_vest3"},
        {5,"ent_armor_helmet1"},
        {5,"weapon_mp7"},
        {5,"weapon_sks"},
        {5,"ent_armor_vest4"},
        {5,"weapon_hg_molotov_tpik"},
        {5,"weapon_hg_pipebomb_tpik"},
        {5,"weapon_claymore"},
        {5,"weapon_hg_f1_tpik"},
        {5,"weapon_traitor_ied"},
        {5,"weapon_hg_slam"},
        {5,"weapon_hg_grenade_tpik"},
        {5,"weapon_ptrd"},
        {5,"weapon_akm"},
        {5,"weapon_m98b"},
        {2,"weapon_hg_rpg"},
        {3,"weapon_sr25"},
    }},
}

MODE.CustomLootTable = {
    {50, {}}
}

function MODE:GetLootTable()
    if self.CustomLootTable[1][2] and #self.CustomLootTable[1][2] > 0 then
        return self.CustomLootTable[1][2]
    end
    
    return self.LootTable[2][2]
end

net.Receive("event_loot_request", function(len, ply)
    if not zb.HasAccess(ply, "staff events") and not MODE.EventersList[ply:SteamID()] then return end
    
    net.Start("event_loot_sync")
    net.WriteTable(MODE.CustomLootTable[1][2] or {})
    net.Send(ply)
end)

local serverIdentifier = string.Trim(string.lower(GetConVar("hostname"):GetString()))
serverIdentifier = string.gsub(serverIdentifier, "[^%w]", "_")

function MODE:SaveLootTable()
    if not file.Exists("zbattle", "DATA") then
        file.CreateDir("zbattle")
    end
    
    if not file.Exists("zbattle/event_loot", "DATA") then
        file.CreateDir("zbattle/event_loot")
    end
    
    local data = util.TableToJSON(self.CustomLootTable)
    file.Write("zbattle/event_loot/loot_table_" .. serverIdentifier .. ".txt", data)
    print("[Event Mode] Loot table saved for server: " .. serverIdentifier)
end

local function validLootEntry(weight, class)
    weight = tonumber(weight)
    if not weight or weight ~= weight or weight <= 0 or weight > 10000 then return end
    if not isstring(class) then return end
    -- class names can contain - . / (weapon_mp-80, ent_ammo_12/70gauge)
    class = string.Trim(class)
    if #class < 1 or #class > 64 or string.find(class, "[%c%s\"]") then return end
    return {weight, class}
end

function MODE:LoadLootTable()
    if not file.Exists("zbattle/event_loot/loot_table_" .. serverIdentifier .. ".txt", "DATA") then
        print("[Event Mode] No saved loot table found for server: " .. serverIdentifier)
        self.CustomLootTable = { {50, {}} }
        return
    end
    
    local data = file.Read("zbattle/event_loot/loot_table_" .. serverIdentifier .. ".txt", "DATA")
    if not data or data == "" then
        print("[Event Mode] Empty or corrupt loot table file for server: " .. serverIdentifier)
        self.CustomLootTable = { {50, {}} }
        return
    end
    
    local success, loadedTable = pcall(util.JSONToTable, data)
    if not success or not loadedTable then
        print("[Event Mode] Failed to parse loot table JSON for server: " .. serverIdentifier)
        self.CustomLootTable = { {50, {}} }
        return
    end
    
    local entries = istable(loadedTable) and istable(loadedTable[1]) and loadedTable[1][2]
    if not istable(entries) then
        print("[Event Mode] Bad loot table data for server: " .. serverIdentifier)
        self.CustomLootTable = { {50, {}} }
        return
    end

    local clean = {}
    for _, entry in ipairs(entries) do
        local valid = istable(entry) and validLootEntry(entry[1], entry[2])
        if valid then clean[#clean + 1] = valid end
    end

    self.CustomLootTable = { {50, clean} }
    print("[Event Mode] Loot table loaded for server: " .. serverIdentifier .. " with " .. #self.CustomLootTable[1][2] .. " items")
end

hook.Add("Initialize", "ZB_EventLoadLootTable", function()
    timer.Simple(1, function()
        if SERVER and MODE and MODE.LoadLootTable then
            MODE:LoadLootTable()
        end
    end)
end)

net.Receive("event_loot_add", function(len, ply)
    if not zb.HasAccess(ply, "staff events") and not MODE.EventersList[ply:SteamID()] then return end
    
    local itemData = net.ReadTable()
    
    if not istable(itemData) then return end

    local entry = validLootEntry(itemData.weight, itemData.class)
    if not entry then return end
    
    table.insert(MODE.CustomLootTable[1][2], entry)
    
    MODE:SaveLootTable()
    
    local recipients = {}
    for _, p in player.Iterator() do
        if zb.HasAccess(p, "staff events") or MODE.EventersList[p:SteamID()] then
            table.insert(recipients, p)
        end
    end
    
    net.Start("event_loot_sync")
    net.WriteTable(MODE.CustomLootTable[1][2])
    net.Send(recipients)
    
    ply:ChatPrint("Added item: " .. entry[2] .. " with weight " .. entry[1])
end)

net.Receive("event_loot_remove", function(len, ply)
    if not zb.HasAccess(ply, "staff events") and not MODE.EventersList[ply:SteamID()] then return end
    
    local itemIndex = net.ReadUInt(16)
    
    if not MODE.CustomLootTable[1][2][itemIndex] then return end
    
    local removedItem = MODE.CustomLootTable[1][2][itemIndex][2]
    table.remove(MODE.CustomLootTable[1][2], itemIndex)
    
    MODE:SaveLootTable()
    
    local recipients = {}
    for _, p in player.Iterator() do
        if zb.HasAccess(p, "staff events") or MODE.EventersList[p:SteamID()] then
            table.insert(recipients, p)
        end
    end
    
    net.Start("event_loot_sync")
    net.WriteTable(MODE.CustomLootTable[1][2])
    net.Send(recipients)
    
    ply:ChatPrint("Removed item: " .. removedItem)
end)

concommand.Add("zb_event_loot_reset", function(ply, _, _, _)
    if not IsValid(ply) then return end
    if not zb.HasAccess(ply, "staff events") and not MODE.EventersList[ply:SteamID()] then return end
    
    MODE.CustomLootTable = {
        {50, {}}
    }
    
    MODE:SaveLootTable()
    
    local recipients = {}
    for _, p in player.Iterator() do
        if zb.HasAccess(p, "staff events") or MODE.EventersList[p:SteamID()] then
            table.insert(recipients, p)
        end
    end
    
    net.Start("event_loot_sync")
    net.WriteTable(MODE.CustomLootTable[1][2])
    net.Send(recipients)
    
    ply:ChatPrint("Loot table has been reset")
end)

concommand.Add("zb_event_loot_save", function(ply, _, _, _)
    if not zb.HasAccess(ply, "staff events") then return end
    
    MODE:SaveLootTable()
    ply:ChatPrint("Loot table saved for server: " .. serverIdentifier)
end)

concommand.Add("zb_event_lootpoll", function(ply, _, _, _)
    if not IsValid(ply) then return end
    if not zb.HasAccess(ply, "staff events") and not MODE.EventersList[ply:SteamID()] then
        ply:ChatPrint("You don't have access to this command")
        return
    end
    
    net.Start("event_loot_request")
    net.Send(ply)
end)

concommand.Add("zb_event_name", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    SetGlobalString("ZB_EventName", table.concat(args, " "))
end)

concommand.Add("zb_event_role", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    SetGlobalString("ZB_EventRole", table.concat(args, " "))
end)

concommand.Add("zb_event_objective", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    SetGlobalString("ZB_EventObjective", table.concat(args, " "))
end)

concommand.Add("zb_event_endlogic", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    local logicType = tonumber(args[1]) or 2
    logicType = math.Clamp(logicType, 1, 3)
    MODE.EndLogicType = logicType
    ply:ChatPrint("Event end logic set to: " .. logicType)
end)

concommand.Add("zb_event_loot", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    
    local enabled = tonumber(args[1]) == 1
    if enabled and CurrentRound() ~= MODE then return end
    MODE.LootEnabled = enabled
    MODE.LootSpawn = enabled
    
    if enabled and not timer.Exists("EventLootSpawnTimer") then
        timer.Create("EventLootSpawnTimer", 5, 0, function() 
            if MODE.LootEnabled then
                hook.Run("Boxes Think")
            end
        end)
    elseif not enabled and timer.Exists("EventLootSpawnTimer") then
        timer.Remove("EventLootSpawnTimer")
    end
    
    ply:ChatPrint("Event loot " .. (enabled and "enabled" or "disabled"))
end)

hook.Add("PlayerInitialSpawn", "ZB_EventLootSync", function(ply)
    timer.Simple(5, function()
        if IsValid(ply) and (zb.HasAccess(ply, "staff events") or MODE.EventersList[ply:SteamID()]) then
            net.Start("event_loot_sync")
            net.WriteTable(MODE.CustomLootTable[1][2] or {})
            net.Send(ply)
            
        end
    end)
end)

hook.Add("HG_PlayerSay", "ZB_EventLootCommand", function(ply, txtTbl, text)
    if string.lower(text) == "!eventloot" and (zb.HasAccess(ply, "staff events") or MODE.EventersList[ply:SteamID()]) then
        ply:ConCommand("zb_event_loot_menu")
        txtTbl[1] = ""
    end
end)

hook.Add("InitPostEntity", "ZB_EventLootInitCheck", function()
    timer.Simple(3, function()
        print("[Event Mode] Checking loot system status...")
        if MODE.LootEnabled then
            print("[Event Mode] Loot system is enabled")
            if not timer.Exists("EventLootSpawnTimer") then
                timer.Create("EventLootSpawnTimer", 5, 0, function() 
                    if MODE.LootEnabled then
                        hook.Run("Boxes Think")
                    end
                end)
            end
        else
            print("[Event Mode] Loot system is disabled")
        end
    end)
end)

concommand.Add("zb_event_eventer_add", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    local target = player.GetBySteamID(args[1] or "") or player.GetByID(tonumber(args[1]) or 0)
    
    if IsValid(target) then
        MODE.EventersList[target:SteamID()] = true
        ply:ChatPrint("Added " .. target:Nick() .. " as an eventer")
        
        if zb.ROUND_STATE == 1 and CurrentRound() == MODE then
            zb.GiveRole(target, "Eventer", Color(50, 200, 50))
        end
        
        net.Start("event_eventers_update")
        local data = {}
        for id, _ in pairs(MODE.EventersList) do
            table.insert(data, id)
        end
        net.WriteTable(data)
        net.Broadcast()
    end
end)

concommand.Add("zb_event_eventer_remove", function(ply, _, _, args)
    if not zb.HasAccess(ply, "staff events") then return end
    local target = player.GetBySteamID(args[1] or "") or player.GetByID(tonumber(args[1]) or 0)
    
    if IsValid(target) then
        MODE.EventersList[target:SteamID()] = nil
        ply:ChatPrint("Removed " .. target:Nick() .. " as an eventer")
        
        if zb.ROUND_STATE == 1 and CurrentRound() == MODE then
            zb.GiveRole(target, GetGlobalString("ZB_EventRole","Player"), Color(190,15,15))
        end
        
        net.Start("event_eventers_update")
        local data = {}
        for id, _ in pairs(MODE.EventersList) do
            table.insert(data, id)
        end
        net.WriteTable(data)
        net.Broadcast()
    end
end)

concommand.Add("zb_event_end", function(ply, _, _, _)
    if not zb.HasAccess(ply, "staff events") then return end
    
    if zb.ROUND_STATE == 1 and CurrentRound() == MODE then
        zb:EndRound()
        ply:ChatPrint("Ending the event round...")
    else
        ply:ChatPrint("No event round is currently active.")
    end
end)

function MODE:PlayerDeath()
end

function MODE:CanSpawn()
end

function MODE:EndRound()
    if timer.Exists("EventLootSpawnTimer") then
        timer.Remove("EventLootSpawnTimer")
    end
    
    timer.Simple(2, function()
        net.Start("event_end")
        local ent = zb:CheckAlive(true)[1]
        net.WriteEntity(IsValid(ent) and ent:Alive() and ent or NULL)
        net.Broadcast()
    end)
end