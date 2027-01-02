local MODE = MODE

MODE.name = "superfighters"
MODE.PrintName = "Superfighters 3D"
MODE.LootSpawn = true
MODE.GuiltDisabled = true
MODE.randomSpawns = true
MODE.noBoxes = true
MODE.DisableDismemberment = true

MODE.GuiltDisabled = true
MODE.Chance = 0.04

local zoneDamage = 5

util.AddNetworkString("supfight_start")
util.AddNetworkString("supfight_end")

local function makeCombatZone(positions)
	if #positions == 0 then return end

	local average = Vector()
	for _, pos in ipairs(positions) do
		average:Add(pos)
	end
	average:Div(#positions)

	local center, closest
	for _, pos in ipairs(positions) do
		local distance = pos:DistToSqr(average)
		if not closest or distance < closest then
			center, closest = pos, distance
		end
	end

	local radiusSqr = 0
	for _, pos in ipairs(positions) do
		radiusSqr = math.max(radiusSqr, pos:DistToSqr(center))
	end

	return {
		center = center,
		radius = math.sqrt(radiusSqr) + 2048,
		startsAt = CurTime() + MODE.ZoneGracePeriod
	}
end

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

	net.Start("supfight_start")
	net.Broadcast()
end

function MODE:CheckAlivePlayers()
	local AlivePlyTbl = {
	}
	for _, ply in player.Iterator() do
		if not zb:CanActivelyParticipate(ply) then continue end
		AlivePlyTbl[#AlivePlyTbl + 1] = ply
	end
	return AlivePlyTbl
end

function MODE:ShouldRoundEnd()
	return (#zb:CheckAlive(true) <= 1)
end

function MODE:RoundStart()
	local spawnPositions = {}
	for _, ply in player.Iterator() do
		if not ply:Alive() or ply:Team() == TEAM_SPECTATOR then continue end
		spawnPositions[#spawnPositions + 1] = ply:GetPos()
		ply:SetSuppressPickupNotices(true)
		ply.noSound = true
		local hands = ply:Give("weapon_hands_sh")

		local inv = ply:GetNetVar("Inventory")
		inv["Weapons"]["hg_sling"] = true
		ply:SetNetVar("Inventory",inv)

		ply:Give("weapon_walkie_talkie")

		ply:SelectWeapon("weapon_hands_sh")

		if ply.organism then
			ply.organism.recoilmul = 0.25
			ply.organism.superfighter = true
		end

		timer.Simple(0.1,function()
			if IsValid(ply) then ply.noSound = false end
		end)

		ply:SetSuppressPickupNotices(false)
		zb.GiveRole(ply, "Superfighter", Color(190,15,15))
	end

	local zone = makeCombatZone(spawnPositions)
	self.nextZoneDamage = zone and zone.startsAt + 1 or nil
	SetNetVar(self.ZoneNetVar, zone)
end

function MODE:GiveWeapons()
end

function MODE:GiveEquipment()
end

MODE.LootTable = {
	{20, {
		{4,"weapon_leadpipe"},
		{3,"weapon_hg_crowbar"},
		{2,"weapon_tomahawk"},
		{2,"weapon_hatchet"},
		{1,"weapon_hg_axe"},
		{1,"weapon_hg_crossbow"},
	}},
	{80, {
		{18,"*ammo*"},
		{9,"weapon_hk_usp"},
		{8,"weapon_revolver357"},
		{8,"weapon_deagle"},
		{8,"weapon_doublebarrel_short"},
		{8,"weapon_doublebarrel"},
		{8,"weapon_remington870"},
		{8,"weapon_glock18c"},
		{7,"weapon_mp5"},
		{6,"weapon_xm1014"},
		{6,"weapon_m9beretta"},
		{6,"weapon_tec9"},
		{6,"weapon_uzi"},
		{6,"weapon_mac11"},
		{5,"weapon_draco"},
		{5,"weapon_p90"},
		{5,"weapon_vector"},
		{5,"weapon_saiga12"},
		{5,"weapon_ak74"},
		{5,"weapon_m4a1"},
		{5,"weapon_m16a2"},
		{5,"weapon_hk416"},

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
		-- {5,"weapon_pkm"},
		-- {5,"weapon_hk21"},
		{5,"weapon_m98b"},
		{2,"weapon_hg_rpg"},
		{3,"weapon_sr25"},
		{3,"weapon_svd"},
		{2,"weapon_m249"},
	}},
}

function MODE:RoundThink()
	local now = CurTime()
	if (self.nextBoxesThink or 0) <= now then
		self.nextBoxesThink = now + (now < zb.ROUND_START + 60 and 1 or 2)
		hook.Run("Boxes Think")
	end

	local zone = GetNetVar(self.ZoneNetVar)
	if zb.ROUND_STATE ~= 1 or not zone or now < zone.startsAt or now < (self.nextZoneDamage or 0) then return end
	self.nextZoneDamage = now + 1

	local radius = self.GetZoneRadius(zone, now)
	for _, ply in player.Iterator() do
		if not ply:Alive() or ply:Team() == TEAM_SPECTATOR then continue end
		if ply.organism and ply.organism.godmode then continue end
		if not self.IsOutsideZone(ply, zone, radius) then continue end

		local health = ply:Health() - zoneDamage
		if health > 0 then
			ply:SetHealth(health)
		else
			ply:Kill()
		end
	end
end

function MODE:PlayerDeath(ply)
end

function MODE:CanSpawn()
end

function MODE:EndRound()
	SetNetVar(self.ZoneNetVar, nil)
	self.nextZoneDamage = nil
	timer.Simple(2,function()
		net.Start("supfight_end")
		local ent = zb:CheckAlive(true)[1]
		net.WriteEntity(IsValid(ent) and ent:Alive() and ent or NULL)
		net.Broadcast()
	end)
end
