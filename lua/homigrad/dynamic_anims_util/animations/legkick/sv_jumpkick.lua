local damageBase, forceBase, liftBase = 9, 240, 90
local cooldown, minSpeed = 1.8, 140
local stunSpeed, stunTime = 420, 1.75
local reboundSpeed, reboundPush, reboundUp = 360, 150, 260
local reboundGrace, reboundWindow = 0.1, 0.18
local commitTime, commitTurnScale = 0.25, 0.38

local PLAYER = FindMetaTable("Player")
local probeHull, confirmHull, wallHull = Vector(18, 18, 20), Vector(12, 12, 12), Vector(14, 14, 28)
local kicking = {}

function PLAYER:JumpKick()
	local org, now = self.organism, CurTime()
	if not org or org.canmove == false or not self:Alive() or self:GetMoveType() ~= MOVETYPE_WALK or self:WaterLevel() >= 2 then return end
	if (self.PAT_JumpKickActiveUntil or 0) > now or (self.JumpKickCooldown or 0) > now then return end
	if self:GetNWBool("TauntStopMoving", false) or hg.GetCurrentCharacter(self):IsRagdoll() then return end

	local amputated = org.rlegamputated or org.llegamputated
	local dislocated = amputated or org.rlegdislocation or org.llegdislocation
	if dislocated and math.random() < 0.75 then
		self.JumpKickCooldown = now + 0.8
		org.painadd = org.painadd + 18
		self:ViewPunch(Angle(8, math.Rand(-3, 3), math.Rand(-2, 2)))
		hg.LightStunPlayer(self, 1.2)
		return
	end

	if hook.Run("PlayerCanLegAttack", self) == false then return end

	local velocity, angles = self:GetVelocity(), self:EyeAngles()
	local flat = Vector(velocity.x, velocity.y, 0)
	if flat:Length() < minSpeed then return end

	local legDamage = amputated and 1 or math.Clamp(math.max(org.rleg, org.lleg), 0, 1)
	local power = math.Clamp(math.Clamp(math.Remap(org.stamina[1] / org.stamina.max, 0.12, 0.85, 0.45, 1), 0.45, 1)
		* math.Clamp(math.Remap(org.perfusionMoveMul or 1, 0.2, 0.75, 0.48, 1), 0.48, 1)
		* (1 - legDamage * 0.55) * (dislocated and 0.45 or 1) * math.Clamp(org.legstrength or 1, 0.35, 2.5), 0.18, 1.8)

	org.stamina.subadd = org.stamina.subadd + (org.superfighter and 5 or 10)

	self.JumpKickCooldown = now + cooldown
	self.PAT_JumpKickActiveUntil = now + 0.6
	self.JumpKickState = {
		start = now,
		power = power,
		angles = angles,
		jumping = self:KeyDown(IN_JUMP),
		canHit = true,
		landing = true
	}
	kicking[self] = self.JumpKickState

	self:SetNWFloat("InLegKick", now + 0.32)
	self:PlayCustomAnims(angles.p > 20 and angles.p <= 35 and "kick_pistol_25_base" or "kick_pistol_45_base", true, 0.65, false, 0.18)

	local launch = math.Clamp(power, 0.45, 1.25)
	self:SetVelocity((angles:Forward() * 0.35 + flat:GetNormalized() * 0.65):GetNormalized() * 95 * launch + Vector(0, 0, 22 * launch))
	self:EmitSound("player/clothes_generic_foley_0" .. math.random(1, 5) .. ".wav", 65, 100, 1)
end

local function isWall(ent)
	if ent:IsWorld() then return true end
	if not IsValid(ent) or ent:IsPlayer() or ent:IsNPC() or hgIsDoor(ent) then return false end

	local class = ent:GetClass()
	return class ~= "prop_ragdoll" and class ~= "func_breakable_surf" and (ent:GetMoveType() == MOVETYPE_PUSH or IsValid(ent:GetPhysicsObject()))
end

local function getPriority(ent, filter)
	if not IsValid(ent) or ent == filter[1] or ent == filter[2] then return end
	if ent:IsPlayer() then return 70 end
	if ent:IsNPC() then return 58 end
	if hgIsDoor(ent) then return not ent:GetNoDraw() and 24 or nil end

	local class = ent:GetClass()
	if class == "prop_ragdoll" then return 50 end
	if class == "func_breakable_surf" then return 12 end
	if IsValid(ent:GetPhysicsObject()) then return -35 end
end

local function findTarget(start, forward, velocity, filter)
	local endpos = start + velocity * FrameTime() * 6 + forward * 72 - Vector(0, 0, 14)
	local best = util.TraceHull({start = start, endpos = endpos, filter = filter, mins = -probeHull, maxs = probeHull})
	if best.Hit and getPriority(best.Entity, filter) then return best end

	local center, bestScore = (start + endpos) * 0.5, -math.huge
	for _, ent in ipairs(ents.FindInSphere(center, 80)) do
		local priority = getPriority(ent, filter)
		if not priority then continue end

		local target = ent:NearestPoint(center)
		local offset = target - start
		local distance = offset:Length()
		local dot = distance > 0 and offset:Dot(forward) / distance or 1
		local score = dot * 165 - distance + priority
		if distance > 116 or dot < 0.05 or score <= bestScore then continue end

		local tr = util.TraceHull({start = start, endpos = target, filter = filter, mins = -confirmHull, maxs = confirmHull})
		if tr.HitWorld and not hgIsDoor(ent) or tr.Hit and not tr.HitWorld and tr.Entity ~= ent then continue end

		bestScore = score
		best = tr.Entity == ent and tr or {Hit = true, Entity = ent, HitPos = target, PhysicsBone = 0, MatType = MAT_FLESH}
	end

	return best
end

local function slam(ply, kick, forward, velocity)
	local speed = velocity:Length()
	if speed < stunSpeed or velocity:Dot(forward) / speed < 0.55 then return false end

	kick.hit = false
	kick.landing = true
	ply.PAT_JumpKickActiveUntil = nil

	local bounce = forward * -math.Clamp(speed * 0.55, 160, 320)
	bounce.z = math.max(bounce.z, 24)
	ply:SetVelocity(bounce)
	ply:ViewPunch(Angle(10, math.Rand(-2, 2), math.Rand(-3, 3)))
	ply:EmitSound("physics/body/body_medium_impact_hard" .. math.random(1, 6) .. ".wav", 68, math.random(90, 100), 0.9)

	timer.Simple(0.08, function()
		if IsValid(ply) and ply:Alive() then hg.LightStunPlayer(ply, stunTime) end
	end)

	return true
end

local function hitWall(ply, kick, normal, forward, velocity)
	local speed, now, jumpAt = velocity:Length(), CurTime(), kick.jumpAt or 0
	if speed < reboundSpeed or jumpAt <= kick.start + reboundGrace or now - jumpAt > reboundWindow or normal:IsZero() or velocity:Dot(normal) / speed > -0.2 then
		return slam(ply, kick, forward, velocity)
	end

	local outward = Vector(normal.x, normal.y, 0)
	if outward:LengthSqr() <= 0.001 then outward = Vector(-forward.x, -forward.y, 0) end
	outward:Normalize()

	local flat = Vector(velocity.x, velocity.y, 0)
	local lateral = flat - outward * flat:Dot(outward)
	lateral = lateral:LengthSqr() > 1 and lateral:GetNormalized() or vector_origin

	local push = outward * reboundPush + lateral * reboundPush * 0.08 - flat
	push.z = reboundUp - math.min(velocity.z, 0) * 0.25
	ply:SetVelocity(push)

	kick.hit = false
	kick.landing = false
	kick.recoverUntil = nil
	ply.PAT_JumpKickActiveUntil = nil

	ply:ViewPunch(Angle(-6, math.Rand(-1.5, 1.5), math.Rand(-2, 2)))
	ply:EmitSound("physics/body/body_medium_impact_soft" .. math.random(1, 7) .. ".wav", 60, math.random(105, 115), 0.65)
	ply:EmitSound("player/clothes_generic_foley_0" .. math.random(1, 5) .. ".wav", 60, 110, 0.8)

	return true
end

local function impact(ply, kick, tr, wall, forward, velocity)
	local ent = IsValid(tr.Entity) and hg.GetCurrentCharacter(tr.Entity)
	local hitEnt = tr.Hit and ent

	if not wall or hitEnt and not isWall(ent) or tr.Hit and wall.HitPos:DistToSqr(wall.StartPos) > tr.HitPos:DistToSqr(wall.StartPos) + 48 then
		wall = tr.HitWorld and tr
	end
	if not wall and not hitEnt then return end

	kick.canHit = false
	kick.hit = not wall
	ply:EmitSound("player/shove_0" .. math.random(1, 5) .. ".wav", 65, 100, 1)
	ply:EmitSound("weapons/melee/blunt_light" .. math.random(1, 8) .. ".wav", 70, 100, 1)

	if wall then
		if not hitWall(ply, kick, wall.HitNormal, forward, velocity) then ply:SetVelocity(forward * -120) end
		return
	end

	local hands = ply:GetWeapon(ply:HasWeapon("weapon_hg_coolhands") and "weapon_hg_coolhands" or "weapon_hands_sh")
	if hg.TryBlockKick(ply, ent, hands, tr.HitPos) then
		ply:SetVelocity(forward * -40)
		return
	end

	local speed, power = velocity:Length2D(), kick.power
	local damage = damageBase * math.Clamp(speed / 260, 0.75, 1.8) * (1 + math.Clamp(-velocity.z / 500, 0, 0.45)) * power * (ply.organism.superfighter and 1.2 or 1)

	if hgIsDoor(ent) and not ent:GetNoDraw() then
		hg.KickDoor(ply, ent, damage, tr.MatType, forward * 140)
		ply:SetVelocity(forward * -40)
		return
	end

	local forceMul = math.Clamp(power, 0.28, 1.35)
	local force = forward * forceBase * forceMul
	force.z = math.max(force.z, liftBase * forceMul)

	local obstacle = isWall(ent)
	if obstacle then
		if speed >= stunSpeed and slam(ply, kick, forward, velocity) then return end

		local fraction = math.Clamp((speed - minSpeed) / (stunSpeed - minSpeed), 0, 1)
		force = force * Lerp(fraction, 0.04, 0.22)
		force.z = liftBase * Lerp(fraction, 0.04, 0.22)
		damage = damage * Lerp(fraction, 0.08, 0.3)
	end

	local dmginfo = DamageInfo()
	dmginfo:SetAttacker(ply)
	dmginfo:SetInflictor(IsValid(hands) and hands or ply)
	dmginfo:SetDamage(damage)
	dmginfo:SetDamageForce(force * damage)
	dmginfo:SetDamageType(ent:GetClass() == "func_breakable_surf" and DMG_SLASH or DMG_CLUB)
	dmginfo:SetDamagePosition(tr.HitPos)
	dmginfo:SetDamageCustom(9202)

	hg.AddForceRag(ent, tr.PhysicsBone or 0, force * damage * 7, 0.2)

	local ragdoll = ent:GetClass() == "prop_ragdoll"
	if ragdoll then
		if IsValid(ent.ConsLH) then ent.ConsLH:Remove() end
		if IsValid(ent.ConsRH) then ent.ConsRH:Remove() end
		ent.ConsLH, ent.ConsRH = nil, nil

		local owner = hg.RagdollOwner(ent)
		if owner then owner.HandsStun = CurTime() + 1 end
	end

	local oldPenetration, oldPenLen = PenetrationGlobal, MaxPenLenGlobal
	PenetrationGlobal, MaxPenLenGlobal = 1, 1
	ent:TakeDamageInfo(dmginfo)
	PenetrationGlobal, MaxPenLenGlobal = oldPenetration, oldPenLen

	if IsValid(ent) then
		if ragdoll then
			for i = 0, ent:GetPhysicsObjectCount() - 1 do
				local phys = ent:GetPhysicsObjectNum(i)
				if IsValid(phys) then phys:AddVelocity(force) end
			end
		elseif obstacle then
			local phys = ent:GetPhysicsObjectNum(tr.PhysicsBone or 0)
			if not IsValid(phys) then phys = ent:GetPhysicsObject() end
			if IsValid(phys) then phys:ApplyForceOffset(force * math.max(phys:GetMass(), 1) * 2, tr.HitPos) end
		elseif ent:IsPlayer() or ent:IsNPC() then
			ent:SetVelocity(force)
		end

		if ent:IsPlayer() then ent:ViewPunch(Angle(-8, 0, 0)) end
		if ent:IsPlayer() or ragdoll then
			ent:EmitSound("physics/body/body_medium_impact_hard" .. math.random(1, 6) .. ".wav", 60, math.random(90, 105), 0.7)
		end
	end

	ply:SetVelocity(forward * -40)
end

hook.Add("Think", "PAT_JumpKick_ImpactThink", function()
	local now = CurTime()

	for ply, kick in pairs(kicking) do
		if not IsValid(ply) or not ply:Alive() or ply.JumpKickState ~= kick or (ply.PAT_JumpKickActiveUntil or 0) <= now then
			kicking[ply] = nil
			continue
		end

		local airborne = not ply:IsOnGround()
		local canHit = kick.canHit and now >= kick.start + 0.02 and now < kick.start + 0.58
		if not airborne and not canHit then continue end

		local velocity, forward = ply:GetVelocity(), ply:EyeAngles():Forward()
		local flat = Vector(velocity.x, velocity.y, 0)
		if flat:LengthSqr() > 1 then forward = (forward * 0.35 + flat:GetNormalized() * 0.65):GetNormalized() end

		local filter = {ply, hg.GetCurrentCharacter(ply)}
		local start = ply:WorldSpaceCenter() + Vector(0, 0, 4)

		ply:LagCompensation(true)
		local wall = util.TraceHull({
			start = start,
			endpos = start + forward * math.Clamp(velocity:Length() * FrameTime() * 7 + 24, 40, 84),
			filter = filter,
			mins = -wallHull,
			maxs = wallHull,
			mask = MASK_PLAYERSOLID
		})
		wall = wall.Hit and isWall(wall.Entity) and wall
		local tr = (canHit or wall) and findTarget(ply:GetPos() + Vector(0, 0, 32), forward, velocity, filter)
		ply:LagCompensation(false)

		if airborne and wall and not (IsValid(tr.Entity) and hgIsDoor(tr.Entity) and not tr.Entity:GetNoDraw()) then
			kick.canHit = false
			hitWall(ply, kick, wall.HitNormal, forward, velocity)
		elseif canHit then
			impact(ply, kick, tr, wall, forward, velocity)
		end
	end
end)

hook.Add("SetupMove", "PAT_JumpKick_LandingRecovery", function(ply, mv, cmd)
	local kick = ply.JumpKickState
	if not kick then return end

	local now = CurTime()
	local jumping = mv:KeyDown(IN_JUMP)
	if jumping and not kick.jumping then kick.jumpAt = now end
	kick.jumping = jumping

	local committed = now < kick.start + commitTime
	if committed then
		local angles = cmd:GetViewAngles()
		angles.p = kick.angles.p + math.AngleDifference(angles.p, kick.angles.p) * commitTurnScale
		angles.y = kick.angles.y + math.AngleDifference(angles.y, kick.angles.y) * commitTurnScale
		angles.r = 0
		cmd:SetViewAngles(angles)
		mv:SetMoveAngles(angles)
	end

	local active = (ply.PAT_JumpKickActiveUntil or 0) > now
	if active then
		mv:SetSideSpeed(mv:GetSideSpeed() * 0.35)
		mv:SetForwardSpeed(math.max(mv:GetForwardSpeed(), 0))
	end

	if kick.landing and ply:IsOnGround() then
		kick.landing = false
		kick.recoverUntil = now + (kick.hit and 0.08 or 0.2) * math.Clamp(1 / kick.power, 1, 2.4)
	end

	if (kick.recoverUntil or 0) > now then
		mv:SetForwardSpeed(mv:GetForwardSpeed() * 0.55)
		mv:SetSideSpeed(mv:GetSideSpeed() * 0.55)
		mv:SetMaxClientSpeed(mv:GetMaxClientSpeed() * 0.55)
	elseif not committed and not active and not kick.landing then
		ply.JumpKickState = nil
	end
end)

local function reset(ply)
	ply.JumpKickState = nil
	ply.JumpKickCooldown = nil
	ply.PAT_JumpKickActiveUntil = nil
	ply:SetNWFloat("InLegKick", 0)
	if ply:GetNWString("hg_CustomAnim", "") ~= "" then ply:PlayCustomAnims("") end
end

hook.Add("Player Spawn", "PAT_JumpKick_Reset", reset)
hook.Add("Player Getup", "PAT_JumpKick_Reset", reset)
hook.Add("PlayerDeath", "PAT_JumpKick_Reset", reset)
