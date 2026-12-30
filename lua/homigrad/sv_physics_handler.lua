local server_is_crashed = false
local overloadedTicks = 0

local physenv, RunConsoleCommand, game = physenv, RunConsoleCommand, game
local physenv_GetPhysicsPaused = physenv.GetPhysicsPaused
local physenv_GetLastSimulationTime = physenv.GetLastSimulationTime
local ents_FindByClass = ents.FindByClass

function hg.BurstRagdoll(rag)
	if rag.__removed__ then return end
	rag.__removed__ = true

	local pos

	for i = 0, rag:GetPhysicsObjectCount() - 1 do
		local phys = rag:GetPhysicsObjectNum(i)
		if not IsValid(phys) then continue end

		if not pos and util.IsInWorld(phys:GetPos()) then
			pos = phys:GetPos()
		end

		phys:SetVelocity(vector_origin)
		phys:EnableMotion(false)
	end

	timer.Simple(0, function()
		if not IsValid(rag) then return end

		if pos then
			sound.Play("physics/body/body_medium_break" .. math.random(2, 4) .. ".wav", pos, 80, math.random(80, 95))
			sound.Play("physics/flesh/flesh_bloody_break.wav", pos, 80, math.random(85, 105))

			for i = 1, 8 do
				local dir = VectorRand():GetNormalized()

				util.Decal("Blood", pos, pos + dir * 130, rag)

				net.Start("hg_bloodimpact")
				net.WriteVector(pos)
				net.WriteVector(dir * 0.5)
				net.WriteFloat(4)
				net.WriteInt(1, 8)
				net.SendPVS(pos)
			end

			local effect = EffectData()
			effect:SetOrigin(pos)
			effect:SetNormal(vector_up)
			effect:SetScale(16)
			util.Effect("BloodImpact", effect, true, true)

			SpawnMeatGore(rag, pos, 12, Vector(0, 0, 400), 0.85)
		end

		rag:Remove()
	end)
end

function hg.BlastPush(ent, force)
	local last = ent:GetPhysicsObjectCount() - 1
	local mass = 0

	for i = 0, last do
		local phys = ent:GetPhysicsObjectNum(i)
		if IsValid(phys) then mass = mass + phys:GetMass() end
	end

	force = force / math.max(mass, 25)

	for i = 0, last do
		local phys = ent:GetPhysicsObjectNum(i)
		if IsValid(phys) then phys:AddVelocity(force) end
	end
end

hook.Add("Tick", "vphysics_cathcer", function()
	if physenv_GetPhysicsPaused() then
		if server_is_crashed then return end
		server_is_crashed = true

		PrintMessage(HUD_PRINTTALK, "Physics are crashed, restart schedule created")

		timer.Create("PhysicsCrashedSchedule", 10, 1, function()
			engine.CloseServer()
			timer.Simple(0, function()
				RunConsoleCommand("changelevel", game.GetMap())
			end)
		end)

		return
	end

	local simTime = physenv_GetLastSimulationTime()
	overloadedTicks = simTime > 0.03 and overloadedTicks + 1 or 0
	if overloadedTicks < 3 and simTime < 0.1 then return end
	overloadedTicks = 0

	for _, ent in ents.Iterator() do
		if not ent:IsRagdoll() then
			if ent:GetMoveType() ~= MOVETYPE_VPHYSICS or ent:IsVehicle() or ent.IsGlideVehicle or IsValid(ent:GetParent()) then continue end

			local phys = ent:GetPhysicsObject()
			if not IsValid(phys) or phys:IsAsleep() or not phys:IsMotionEnabled() or not phys:IsPenetrating() then continue end

			if ent.hg_lagStuck then
				if string.StartsWith(ent:GetClass(), "prop_physics") then
					ent:Fire("Break")
				else
					sound.Play("physics/metal/metal_box_break" .. math.random(2) .. ".wav", ent:GetPos(), 75, math.random(95, 110))

					local effect = EffectData()
					effect:SetOrigin(ent:GetPos())
					util.Effect("ManhackSparks", effect, true, true)
				end

				SafeRemoveEntityDelayed(ent, 0.1)
				continue
			end

			ent.hg_lagStuck = true
			phys:EnableMotion(false)

			timer.Simple(5, function()
				if not IsValid(phys) then return end
				phys:EnableMotion(true)
				phys:Sleep()
			end)

			continue
		end

		local owner = hg.RagdollOwner(ent)
		if owner and owner:InVehicle() then continue end

		local stuckParts = 0

		for i = 0, ent:GetPhysicsObjectCount() - 1 do
			local phys = ent:GetPhysicsObjectNum(i)
			if not IsValid(phys) or phys:IsAsleep() then continue end

			if phys:IsPenetrating() then stuckParts = stuckParts + 1 end

			if stuckParts >= 3 or phys:GetVelocity():LengthSqr() > 9000000 then
				hg.BurstRagdoll(ent)
				break
			end
		end
	end
end)

local doorTypes = {
	["prop_door_rotating"] = {var = "m_eDoorState", [1] = true, [3] = true},
	["func_door*"] = {var = "m_toggle_state", mustPenetrate = true, [2] = true, [3] = true}
}

local doorMargin = Vector(16, 16, 4)
local doorItems = {}

timer.Create("hg_door_items", 0.1, 0, function()
	local now = CurTime()

	for class, doorType in pairs(doorTypes) do
		for _, door in ipairs(ents_FindByClass(class)) do
			if not doorType[door:GetInternalVariable(doorType.var)] then continue end
			door.hg_lastMove = now

			local mins, maxs = door:WorldSpaceAABB()

			for _, item in ipairs(ents.FindInBox(mins - doorMargin, maxs + doorMargin)) do
				if item:GetMoveType() ~= MOVETYPE_VPHYSICS or item:IsRagdoll() or item:IsVehicle() or IsValid(item:GetParent()) then continue end
				if doorItems[item] and doorItems[item][door] then continue end

				local phys = item:GetPhysicsObject()
				local doorPhys = door:GetPhysicsObject()
				if not IsValid(phys) or not IsValid(doorPhys) or not phys:IsMotionEnabled() then continue end
				if not item:IsWeapon() and item:GetCollisionGroup() ~= COLLISION_GROUP_WEAPON and phys:GetMass() > 10 then continue end
				if doorType.mustPenetrate and not phys:IsPenetrating() then continue end

				local pair = ents.Create("logic_collision_pair")
				if not IsValid(pair) then return end

				pair:SetKeyValue("startdisabled", 1)
				pair:SetPhysConstraintObjects(phys, doorPhys)
				pair:Spawn()
				pair:Activate()
				pair:Input("DisableCollisions")
				pair.hg_itemPhys = phys

				doorItems[item] = doorItems[item] or {}
				doorItems[item][door] = pair
			end
		end
	end

	for item, pairList in pairs(doorItems) do
		for door, pair in pairs(pairList) do
			if IsValid(pair) then
				if IsValid(pair.hg_itemPhys) and IsValid(door) then
					if door.hg_lastMove == now or util.IsOBBIntersectingOBB(item:GetPos(), item:GetAngles(), item:OBBMins(), item:OBBMaxs(), door:GetPos(), door:GetAngles(), door:OBBMins(), door:OBBMaxs(), 2) then continue end
					pair:Input("EnableCollisions")
				end

				pair:Remove()
			end

			pairList[door] = nil
		end

		if not next(pairList) then doorItems[item] = nil end
	end
end)

local hg_prop_settle_delay = ConVarExists("hg_prop_settle_delay") and GetConVar("hg_prop_settle_delay") or CreateConVar("hg_prop_settle_delay", "6", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Delay before loose props get put to sleep and moved to a lighter collision group.", 0, 300)
local hg_prop_sleep_velocity = ConVarExists("hg_prop_sleep_velocity") and GetConVar("hg_prop_sleep_velocity") or CreateConVar("hg_prop_sleep_velocity", "22", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Maximum linear velocity for a prop to be considered settled by the optimizer.", 0, 500)
local hg_prop_sleep_ang_velocity = ConVarExists("hg_prop_sleep_ang_velocity") and GetConVar("hg_prop_sleep_ang_velocity") or CreateConVar("hg_prop_sleep_ang_velocity", "35", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Maximum angular velocity for a prop to be considered settled by the optimizer.", 0, 1000)
local hg_prop_use_debris_collision = ConVarExists("hg_prop_use_debris_collision") and GetConVar("hg_prop_use_debris_collision") or CreateConVar("hg_prop_use_debris_collision", "1", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Move settled loose props into COLLISION_GROUP_DEBRIS to reduce heavy prop collisions.", 0, 1)

local propClasses = {
	"prop_physics",
	"prop_physics_multiplayer"
}

local function IsPermaAllProp(ent)
	if not IsValid(ent) then return false end

	if ent.PermaID ~= nil then return true end
	if ent.PermaAllNormalPropFix then return true end
	if ent.PermaAllStaticStyle then return true end
	if ent:GetNWBool("IsPermaEntity", false) then return true end
	if ent:GetNWString("_PermaUID", "") ~= "" then return true end

	return false
end

local function IsLooseOptimizableProp(ent)
	if not IsValid(ent) then return false end

	-- Do not touch PermaAll entities.
	-- PermaAll already manages frozen/collision state itself.
	if IsPermaAllProp(ent) then return false end

	if IsValid(ent:GetParent()) then return false end
	if ent:GetCustomCollisionCheck() then return false end
	if ent:IsPlayerHolding() then return false end
	if constraint.HasConstraints(ent) then return false end
	if ent:CreatedByMap() then return false end
	if ent.zcity_collision_proxy or IsValid(ent.hg_collision_source) then return false end
	if hg.GetLootBoxData and hg.GetLootBoxData(ent) then return false end

	return true
end

local function RestoreOptimizedProp(ent)
	if not ent.hg_prop_optimizer_collision_changed then return end

	if ent:GetCollisionGroup() == COLLISION_GROUP_DEBRIS then
		local wantedCollisionGroup = ent.hg_prop_optimizer_collision_group or COLLISION_GROUP_NONE
		hg.SafeSetCollisionGroup(ent, wantedCollisionGroup)
	end

	ent.hg_prop_optimizer_collision_changed = nil
end

local function PropIsSettled(phys, maxVelSqr, maxAngVelSqr)
	if not IsValid(phys) then return false end
	if phys:GetVelocity():LengthSqr() > maxVelSqr then return false end
	if phys:GetAngleVelocity():LengthSqr() > maxAngVelSqr then return false end

	return true
end

timer.Create("hg_prop_optimizer", 4, 0, function()
	local now = CurTime()
	local maxVelSqr = hg_prop_sleep_velocity:GetFloat() ^ 2
	local maxAngVelSqr = hg_prop_sleep_ang_velocity:GetFloat() ^ 2
	local useDebrisCollision = hg_prop_use_debris_collision:GetBool()

	for _, class in ipairs(propClasses) do
		for _, ent in ipairs(ents_FindByClass(class)) do
			if not IsValid(ent) then continue end

			ent.hg_prop_optimizer_spawn = ent.hg_prop_optimizer_spawn or now

			local phys = ent:GetPhysicsObject()
			if not IsValid(phys) then
				RestoreOptimizedProp(ent)
				continue
			end

			if not IsLooseOptimizableProp(ent) then
				RestoreOptimizedProp(ent)
				continue
			end

			if (now - ent.hg_prop_optimizer_spawn) < hg_prop_settle_delay:GetFloat() then
				continue
			end

			if not PropIsSettled(phys, maxVelSqr, maxAngVelSqr) then
				RestoreOptimizedProp(ent)
				continue
			end

			if useDebrisCollision and ent:GetCollisionGroup() ~= COLLISION_GROUP_DEBRIS then
				ent.hg_prop_optimizer_collision_group = ent:GetCollisionGroup()
				ent.hg_prop_optimizer_collision_changed = true
				hg.SafeSetCollisionGroup(ent, COLLISION_GROUP_DEBRIS)
			end

			phys:Sleep()
		end
	end
end)
