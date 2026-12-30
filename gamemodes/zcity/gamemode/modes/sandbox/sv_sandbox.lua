local MODE = MODE

local MAX_EDICTS = 6500
local MAX_WEAPONS = 12
local MAX_LOOSE_ITEMS = 150
local MAX_PROP_RADIUS = 600
local CORPSE_DELAY = 3
local BLOOD_RADIUS = 250
local LOOSE_WEAPON_TIME = 8
local MAX_DUPE_ENTITIES = 80
local MAX_DUPE_CONSTRAINTS = 150

MODE.UseDynamicSpawning = true

local cooldowns = {
	PlayerSpawnProp = 0.25,
	PlayerSpawnEffect = 0.25,
	PlayerSpawnRagdoll = 1,
	PlayerGiveSWEP = 0.5,
	PlayerSpawnSWEP = 1,
	PlayerSpawnSENT = 1,
	PlayerSpawnNPC = 1,
	PlayerSpawnVehicle = 3
}

local explosiveHooks = {
	PlayerGiveSWEP = true,
	PlayerSpawnSWEP = true,
	PlayerSpawnSENT = true,
	PlayerSpawnNPC = true
}

local tickLoad, lastTick, nextPurge, lastPurge = 1, 0, 0, -60
local adminOnly, looseWeapons = {}, {}

local function isMine(ply, ent)
	return ent:GetCreator() == ply or zb.HasAccess(ply, "staff no limits")
end

local function isBusy(ply)
	if tickLoad <= 1.5 and ents.GetEdictCount() <= MAX_EDICTS then return false end
	ply:ChatPrint("The server is too busy to spawn anything right now.")
	return true
end

local function onCooldown(ply, key, seconds, name)
	ply.SandboxCooldowns = ply.SandboxCooldowns or {}

	local left = (ply.SandboxCooldowns[key] or 0) - CurTime()
	if left > 0 then
		ply:ChatPrint("You can spawn " .. name .. " again in " .. math.ceil(left) .. " seconds.")
		return true
	end
	ply.SandboxCooldowns[key] = CurTime() + seconds
end

local function isExplosive(class)
	if not isstring(class) then return false end
	if MODE.Explosives[class] ~= nil then return MODE.Explosives[class] end
	return hg.IsExplosive(class)
end

local function isExplosiveProp(model)
	if MODE.Explosives[model] ~= nil then return MODE.Explosives[model] end
	if hg.expItems[model] then return true end

	local info = util.GetModelInfo(model)
	return info and info.ModelKeyValues and string.find(string.lower(info.ModelKeyValues), "explosive_damage", 1, true) ~= nil
end

for hookName, cooldown in pairs(cooldowns) do
	MODE[hookName] = function(self, ply, class, data)
		if zb.ROUND_STATE ~= 1 or ply.organism and ply.organism.otrub then return false end

		if self.Restricted[class] or self.Restricted[data] then
			ply:ChatPrint("You can't spawn that in Sandbox.")
			return false
		end

		local now, staff = CurTime(), zb.HasAccess(ply, "staff no limits")
		local sameSpawn = ply.SandboxToolTime == now or hookName == "PlayerSpawnVehicle" and ply.SandboxLastSpawn == now
		if not staff and not sameSpawn and (ply.SandboxNextSpawn or 0) > now then
			ply.__lastLimitHitTime = engine.TickCount()
			return false
		end

		ply.SandboxLastSpawn = now
		ply.SandboxNextSpawn = now + cooldown
		if isBusy(ply) then return false end

		local owned = hookName == "PlayerGiveSWEP" and ply:HasWeapon(class)
		if hookName == "PlayerGiveSWEP" and not owned and #ply:GetWeapons() >= MAX_WEAPONS then
			ply:ChatPrint("You can't carry more weapons.")
			return false
		end

		if staff or owned then return end

		local item = hookName == "PlayerSpawnNPC" and data or class
		if self.Launchers[item] then
			if onCooldown(ply, "launcher", self.LauncherCooldown, "rocket launchers and rockets") then return false end
		elseif hookName == "PlayerSpawnProp" and isExplosiveProp(item) or explosiveHooks[hookName] and isExplosive(item) then
			if onCooldown(ply, item, self.ExplosiveCooldown, "this explosive") then return false end
		end
	end
end

function MODE:CanTool(ply, trace, tool, _, button)
	if zb.ROUND_STATE ~= 1 or ply.organism and ply.organism.otrub then return false end

	if self.Restricted[tool] then
		ply:ChatPrint("You can't use that tool in Sandbox.")
		return false
	end

	local ent, staff = trace.Entity, zb.HasAccess(ply, "staff no limits")
	if IsValid(ent) and not isMine(ply, ent) and not zb.HasAccess(ply, "tool gun") and not (tool == "duplicator" and button == 1) and tool ~= "creator" then return false end
	if tool == "creator" then return end
	if button == 1 and isBusy(ply) then return false end
	if button == 1 and not staff and self.Explosives[tool] and onCooldown(ply, tool, self.ExplosiveCooldown, "this explosive") then return false end

	if tool == "duplicator" and button == 1 and ply.CurrentDupe then
		if (ply.SandboxNextPaste or 0) > CurTime() then return false end
		ply.SandboxNextPaste = CurTime() + 3

		local sents, explosives = 0, false
		for _, data in pairs(ply.CurrentDupe.Entities) do
			local class = data.Class
			if self.Restricted[class] or self.Restricted[data.Equipment] then
				ply:ChatPrint("That dupe has something you can't spawn in Sandbox.")
				return false
			end
			explosives = explosives or self.Launchers[class] or self.Launchers[data.Equipment] or isExplosive(class) or isExplosive(data.Equipment)
			if scripted_ents.GetStored(class) and not duplicator.FindEntityClass(class) then sents = sents + 1 end
		end

		if not staff and (explosives or table.Count(ply.CurrentDupe.Entities) > MAX_DUPE_ENTITIES or table.Count(ply.CurrentDupe.Constraints) > MAX_DUPE_CONSTRAINTS or sents > 0 and ply:GetCount("sents") + sents > self.Limits.sents) then
			ply:ChatPrint(explosives and "You can't paste explosives." or "That dupe is too big.")
			return false
		end

		timer.Simple(0, function()
			if not IsValid(ply) then return end
			for _, pasted in pairs((cleanup.GetList()[ply:UniqueID()] or {}).duplicates or {}) do
				if IsValid(pasted) and not IsValid(pasted:GetCreator()) then
					pasted:SetCreator(ply)
					ply:AddCount("sents", pasted)
				end
			end
		end)
	end

	ply.SandboxToolTime = CurTime()
end

function MODE:CanProperty(ply, property, ent)
	if zb.ROUND_STATE ~= 1 or self.Restricted[property] then return false end
	local access = zb.ContextProperties[property]
	if IsValid(ent) and not isMine(ply, ent) and not (access and zb.HasAccess(ply, access)) then return false end
end

function MODE:OnEntityCreated(ent)
	if not IsValid(ent) then return end

	if self.Restricted[ent:GetClass()] then
		timer.Simple(0, function() SafeRemoveEntity(ent) end)
	elseif ent:IsWeapon() then
		looseWeapons[ent] = CurTime()
	end
end

function MODE:PlayerCanPickupWeapon(ply, wep)
	if self.Restricted[wep:GetClass()] or wep:IsFlagSet(FL_DISSOLVING) then return false end
end

function MODE:PlayerCheckLimit(ply, name)
	if name == "glide_vehicles" or name == "glide_trailers" then name = "vehicles" end

	local limit = self.Limits[name] or self.Limits.other
	local own, total = 0, 0
	for _, other in player.Iterator() do
		local count = other:GetCount(name)
		total = total + count
		if other == ply then own = count end
	end

	if total >= (self.ServerLimits[name] or limit * 10) then
		ply:ChatPrint("The server limit for this is full.")
		return false
	end

	if self.Limits[name] or not zb.HasAccess(ply, "staff no limits") then return own < limit end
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

	if not IsValid(ent:GetCreator()) then ent:SetCreator(ply) end
	ent.ExplProof = true
	timer.Simple(0, function() settleProp(ent) end)
end

function MODE:PhysgunPickup(ply, ent)
	if not isMine(ply, ent) then return false end
end

function MODE:OnPhysgunPickup(ply, ent)
	if ent:GetClass() == "prop_physics" and IsValid(ent:GetCreator()) then
		ent:SetCollisionGroup(COLLISION_GROUP_WORLD)
	end
end

function MODE:PhysgunDrop(ply, ent)
	if ent:GetClass() == "prop_physics" and IsValid(ent:GetCreator()) then settleProp(ent) end
end

function MODE:CanPlayerUnfreeze(ply, ent)
	if not isMine(ply, ent) then return false end
end

function MODE:CanEditVariable(ent, ply)
	if not isMine(ply, ent) then return false end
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
			for _, ent in pairs(list) do
				if not IsValid(ent) or ent:IsWeapon() and IsValid(ent:GetOwner()) then continue end

				if remove and kind ~= "props" then
					found = true
					ent:Remove()
					continue
				end

				for i = 0, ent:GetPhysicsObjectCount() - 1 do
					local phys = ent:GetPhysicsObjectNum(i)
					if not IsValid(phys) or not phys:IsMotionEnabled() then continue end

					found = true
					if kind == "props" then phys:EnableMotion(false) else phys:Sleep() end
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
	ply.noSound = true
	ply:Give("weapon_hands_sh")
	ply:Give("weapon_physgun")
	ply:Give("gmod_tool")
	ply:Give("gmod_camera")
	ply:SelectWeapon("weapon_hands_sh")
	ply:SetSuppressPickupNotices(false)
	timer.Simple(0.1, function() if IsValid(ply) then ply.noSound = false end end)
	zb.GiveRole(ply, "Sandbox Player", Color(244, 197, 66))
end

function MODE:CanLaunch()
	return true
end

function MODE:Intermission()
	looseWeapons = {}
	game.CleanUpMap()

	for _, name in ipairs({"Weapon", "SpawnableEntities", "NPC", "Vehicles"}) do
		for _, data in pairs(list.GetForEdit(name)) do
			if data.AdminOnly then adminOnly[#adminOnly + 1] = data end
		end
	end
	for _, stored in pairs(scripted_ents.GetList()) do
		if stored.t.AdminOnly then adminOnly[#adminOnly + 1] = stored.t end
	end
	for _, data in ipairs(adminOnly) do data.AdminOnly = false end

	zb.DynamicSpawns.Start(self, {}, function()
		for _, ply in player.Iterator() do
			if ply:Team() ~= TEAM_SPECTATOR then ply:SetupTeam(0) end
		end
	end)
end

function MODE:GiveEquipment()
	zb.StaggerPlayers(player.GetAll(), giveLoadout)
end

function MODE:RoundStart()
end

function MODE:RoundThink()
	for _, ply in player.Iterator() do
		ply:GetCount("vehicles")
	end

	for wep, since in pairs(looseWeapons) do
		if not IsValid(wep) then
			looseWeapons[wep] = nil
		elseif IsValid(wep:GetOwner()) or IsValid(wep:GetParent()) or wep:GetVelocity():LengthSqr() > 100 then
			looseWeapons[wep] = CurTime()
		elseif CurTime() - since >= LOOSE_WEAPON_TIME then
			looseWeapons[wep] = nil
			wep:Dissolve()
			SafeRemoveEntityDelayed(wep, 3)
		end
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
	for _, data in ipairs(adminOnly) do data.AdminOnly = true end
	adminOnly = {}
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
