local MODE = MODE

local MAX_EDICTS = 6500
local MAX_WEAPONS = 12
local MAX_LOOSE_ITEMS = 150
local MAX_PROP_RADIUS = 600
local CORPSE_DELAY = 3
local BLOOD_RADIUS = 250

local cooldowns = {
	PlayerSpawnProp = 0.25,
	PlayerGiveSWEP = 0.5,
	PlayerSpawnSWEP = 1,
	PlayerSpawnSENT = 1,
	PlayerSpawnNPC = 1,
	PlayerSpawnVehicle = 3
}

local blockedClasses = {
	gmod_tool = true,
	weapon_physcannon = true,
	weapon_hg_gravitygun = true,
	weapon_spawnmenu_pda = true,
	weapon_vfirethrower = true,
	weapon_bombvest = true,
	weapon_frag = true,
	weapon_slam = true,
	weapon_rpg = true,
	npc_swarm = true,
	npc_swarm_mother = true,
	npc_swarm_sentinel = true,
	npc_swarm_sentry = true,
	npc_helicopter = true,
	npc_combinegunship = true,
	npc_combinedropship = true,
	npc_strider = true,
	nextbot_fear = true,
	bot_fear = true,
	zbox_lootbox = true,
	glide_gtav_akula = true,
	glide_gtav_annihilator = true,
	glide_gtav_avenger = true,
	glide_gtav_buzzard2 = true,
	glide_gtav_blimp = true,
	glide_gtav_blimp2 = true,
	glide_gtav_hunter = true,
	glide_gtav_savage = true,
	gtav_airbus = true,
	gtav_jb700 = true,
	gtav_rhino = true,
	gtav_lazer = true,
	gtav_strikeforce = true,
	gtav_insurgent = true,
	glide_ruscars_vaz2107 = true,
	td_militaryapc1_glide = true,
	td2_policeapc01_glide = true,
	td2_armoredhumvee01_glide = true
}

local blockedCategories = {"explosive", "grenade launcher", "drone", "armed vehicle", "zcity clothes"}

local tickLoad, lastTick, nextPurge, lastPurge = 1, 0, 0, -60

local function isBlocked(class, data)
	if blockedClasses[class] or hg.expItems[class] then return true end

	local category = string.lower(istable(data) and data.Category or scripted_ents.GetMember(class, "Category") or "")
	for _, blocked in ipairs(blockedCategories) do
		if string.find(category, blocked, 1, true) then return true end
	end
end

for hookName, cooldown in pairs(cooldowns) do
	MODE[hookName] = function(self, ply, class, data)
		local now, admin = CurTime(), zb.HasAccess(ply, "staff no limits")
		if zb.ROUND_STATE ~= 1 or ply.organism and ply.organism.otrub then return false end

		if (ply.SandboxNextSpawn or 0) > now and not (admin and ply.SandboxLastSpawn == now) then
			ply.__lastLimitHitTime = engine.TickCount()
			return false
		end

		ply.SandboxLastSpawn = now
		ply.SandboxNextSpawn = now + cooldown

		if tickLoad > 1.5 or ents.GetEdictCount() > MAX_EDICTS then
			ply:ChatPrint("The server is too busy to spawn anything right now.")
			return false
		end

		if not admin and isBlocked(class, data) then
			ply:ChatPrint("You can't spawn that in Sandbox.")
			return false
		end

		if hookName == "PlayerGiveSWEP" and #ply:GetWeapons() >= MAX_WEAPONS and not ply:HasWeapon(class) then
			ply:ChatPrint("You can't carry more weapons.")
			return false
		end
	end
end

function MODE:PlayerCheckLimit(ply, name)
	if name == "glide_vehicles" then name = "vehicles" end

	if not self.Limits[name] then
		if zb.HasAccess(ply, "staff no limits") then return end
		return false
	end

	local own, total = 0, 0
	for _, other in player.Iterator() do
		local count = other:GetCount(name) + (name == "vehicles" and other:GetCount("glide_vehicles") or 0)
		total = total + count
		if other == ply then own = count end
	end

	if total >= self.ServerLimits[name] then
		ply:ChatPrint("The server limit for this is full.")
		return false
	end

	return own < self.Limits[name]
end

local function settleProp(ent)
	if not IsValid(ent) then return end

	local phys = ent:GetPhysicsObject()
	if IsValid(phys) then phys:EnableMotion(false) end
	ent:SetCollisionGroup(COLLISION_GROUP_NONE)

	for _, ply in ipairs(ents.FindInBox(ent:WorldSpaceAABB())) do
		if not ply:IsPlayer() or not ply:Alive() then continue end

		local pos = ply:GetPos() + Vector(0, 0, 2)
		if util.TraceHull({
			start = pos,
			endpos = pos,
			mins = Vector(-15, -15, 0),
			maxs = Vector(15, 15, 68),
			ignoreworld = true,
			filter = function(other) return other == ent end
		}).Hit then
			ent:SetCollisionGroup(COLLISION_GROUP_WORLD)
			return
		end
	end
end

function MODE:PlayerSpawnedProp(ply, model, ent)
	if ent:BoundingRadius() > MAX_PROP_RADIUS and not zb.HasAccess(ply, "staff no limits") then
		ply:ChatPrint("That prop is too big.")
		ent:Remove()
		return
	end

	ent.ExplProof = true
	timer.Simple(0, function() settleProp(ent) end)
end

function MODE:PhysgunPickup(ply, ent)
	if zb.HasAccess(ply, "staff no limits") then return end
	return ent:GetClass() == "prop_physics" and ent:GetCreator() == ply
end

function MODE:OnPhysgunPickup(ply, ent)
	if ent:GetClass() == "prop_physics" and IsValid(ent:GetCreator()) then
		ent:SetCollisionGroup(COLLISION_GROUP_WORLD)
	end
end

function MODE:PhysgunDrop(ply, ent)
	if ent:GetClass() == "prop_physics" and IsValid(ent:GetCreator()) then settleProp(ent) end
end

function MODE:CanPlayerUnfreeze()
	return false
end

function MODE:CanEditVariable(ent, ply)
	if not zb.HasAccess(ply, "staff no limits") then return false end
end

local function dissolveCorpse(rag)
	timer.Simple(CORPSE_DELAY, function()
		if not IsValid(rag) or hg.IsLiveManagedRagdoll(rag) then return end

		for _, ent in ipairs(ents.FindInSphere(rag:GetPos(), BLOOD_RADIUS)) do
			if ent.hg_meat_gib_spawn or ent.HGSeverRootPhys then ent:Dissolve() end
		end

		rag:CallOnRemove("SandboxBlood", function(ent) hg.RemoveBlood(ent:GetPos(), BLOOD_RADIUS) end)
		rag:Dissolve()
		SafeRemoveEntityDelayed(rag, 3)
	end)
end

function MODE:RagdollDeath(ply, rag)
	if ply:IsPlayer() then dissolveCorpse(rag) end
end

function MODE:CreateEntityRagdoll(ent, rag)
	if ent:IsNPC() then dissolveCorpse(rag) end
end

function MODE:OnNPCKilled(npc)
	local wep = npc:GetActiveWeapon()
	timer.Simple(CORPSE_DELAY, function()
		if IsValid(wep) and not IsValid(wep:GetOwner()) then wep:Remove() end
	end)
end

function MODE:PlayerDisconnected(ply)
	for _, list in pairs(g_SBoxObjects[ply:UniqueID()] or {}) do
		for _, ent in pairs(list) do
			if IsValid(ent) and not (ent:IsWeapon() and IsValid(ent:GetOwner())) then ent:Remove() end
		end
	end
end

function MODE:Tick()
	local now = SysTime()
	tickLoad = Lerp(0.02, tickLoad, math.min((now - lastTick) * game.GetTimeScale() / engine.TickInterval(), 10))
	lastTick = now

	if tickLoad < 2.5 or now < nextPurge or zb.ROUND_STATE ~= 1 then return end
	local remove, found = now < lastPurge + 30
	nextPurge = now + 5

	for _, lists in pairs(g_SBoxObjects) do
		for kind, list in pairs(lists) do
			if kind == "props" then continue end

			for _, ent in pairs(list) do
				if not IsValid(ent) or ent:IsWeapon() and IsValid(ent:GetOwner()) then continue end
				found = true

				if remove then
					ent:Remove()
					continue
				end

				for i = 0, ent:GetPhysicsObjectCount() - 1 do
					local phys = ent:GetPhysicsObjectNum(i)
					if IsValid(phys) then phys:Sleep() end
				end
			end
		end
	end

	if not found then return end
	lastPurge = now
	PrintMessage(HUD_PRINTTALK, remove and "The server was overloaded, spawned entities, vehicles and NPCs were removed." or "The server is overloaded, spawned objects were stopped.")
end

local function giveLoadout(ply)
	if not ply:Alive() or ply:Team() == TEAM_SPECTATOR then return end

	ply:SetSuppressPickupNotices(true)
	ply:Give("weapon_hands_sh")
	ply:Give("weapon_physgun")
	ply:SelectWeapon("weapon_hands_sh")
	ply:SetSuppressPickupNotices(false)
	zb.GiveRole(ply, "Sandbox Player", Color(244, 197, 66))
end

function MODE:CanLaunch()
	return true
end

function MODE:Intermission()
	game.CleanUpMap()

	for _, ply in player.Iterator() do
		if ply:Team() ~= TEAM_SPECTATOR then ply:SetupTeam(0) end
	end
end

function MODE:GiveEquipment()
	zb.StaggerPlayers(player.GetAll(), giveLoadout)
end

function MODE:RoundStart()
end

function MODE:RoundThink()
	for _, ply in player.Iterator() do
		ply:GetCount("glide_vehicles")
	end

	if (self.saved.nextItemCheck or 0) > CurTime() then return end
	self.saved.nextItemCheck = CurTime() + 5

	local loose = {}
	for _, ent in ents.Iterator() do
		if ent.Spawnable and ent:GetCollisionGroup() == COLLISION_GROUP_WEAPON and not IsValid(ent:GetOwner()) and not IsValid(ent:GetParent()) and not ent:CreatedByMap() then
			loose[#loose + 1] = ent
		end
	end

	if #loose <= MAX_LOOSE_ITEMS then return end
	table.sort(loose, function(a, b) return a:GetCreationTime() < b:GetCreationTime() end)

	for i = 1, #loose - MAX_LOOSE_ITEMS do
		loose[i]:Remove()
	end
end

function MODE:ShouldRoundEnd()
end

function MODE:EndRound()
end

function MODE:CanSpawn()
end

function MODE:PlayerDeath(ply)
	ply.SandboxRespawnAt = CurTime() + self.RespawnDelay
end

function MODE:PlayerDeathThink(ply)
	if zb.ROUND_STATE ~= 1 or ply:Team() == TEAM_SPECTATOR then return end
	if (ply.SandboxRespawnAt or 0) > CurTime() or not ply:KeyDown(IN_JUMP) then return end

	ply:Spawn()
	if not ply:Alive() then return end
	ply:SetupTeam(0)

	for i = 1, 8 do
		local pos = ply:GetPos() + Vector(0, 0, 2)
		if not util.TraceHull({
			start = pos,
			endpos = pos,
			mins = Vector(-16, -16, 0),
			maxs = Vector(16, 16, 70),
			mask = MASK_PLAYERSOLID,
			filter = ply
		}).Hit then break end

		ply:GetRandomSpawn()
	end

	giveLoadout(ply)
end
