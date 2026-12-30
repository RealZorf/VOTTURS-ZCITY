AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.BlastDis = 680
ENT.BlastDamage = 65
ENT.ConcussionDis = 1365
ENT.ShrapnelCount = 160
ENT.ShrapnelSlice = 18
ENT.SoundRadius = 6000

function ENT:Initialize()
	self:SetModel(self.WorldModel)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
	self:SetUseType(ONOFF_USE)
	self:DrawShadow(true)
	self.MotionTriggerIsActivated = false
	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()
		phys:EnableMotion(false) 
	end
end

function ENT:Think()
	self:NextThink(CurTime() + 0.1)
	if not self.MotionTriggerIsActivated or self.Exploded then return true end

	local pos, ang = LocalToWorld(self.offsetPos, self.offsetAng, self:GetPos(), self:GetAngles())
	ang:RotateAroundAxis(ang:Up(), -self.DetectionAngle / 2)

	for i = 1, self.DetectionRays do
		local ent = util.TraceLine({
			start = pos,
			endpos = pos + ang:Forward() * self.DetectionDistance,
			filter = self,
			mask = MASK_SHOT
		}).Entity

		if IsValid(ent) and (ent:IsPlayer() or ent:IsNPC() or ent:IsRagdoll() and ent:GetVelocity():LengthSqr() > 1) then
			self:ActivateExplosive()
			break
		end

		ang:RotateAroundAxis(ang:Up(), self.DetectionAngle / (self.DetectionRays - 1))
	end

	return true
end

function ENT:PhysicsCollide(data, phys)
	if self.CanBeKnockedOver and data.Speed > 80 then
		phys:EnableMotion(true)
		phys:Wake()

		local force = data.Speed * 0.2
		phys:ApplyForceOffset(data.HitNormal * force * 10, data.HitPos)
	end
end

function ENT:Use(activator)
	if not self.MotionTriggerIsActivated then
		self.MotionTriggerIsActivated = true
		self:EmitSound("snds_jack_gmod/toolbox" .. math.random(1,7) .. ".wav",55,100,1)
		if IsValid(activator) and activator:IsPlayer() then
			activator:ViewPunch(Angle(2,0,0))
		end
	end
end

function ENT:ActivateExplosive()
	if self.Exploded then return end
	self.Exploded = true
	local selfPos = self:GetPos()
	local pos, ang = LocalToWorld(self.offsetPos, self.offsetAng, selfPos, self:GetAngles())
	local front = ang:Forward()

	local co = coroutine.create(function()
		for i = 1, self.ShrapnelCount do
			local dir = (ang + Angle(math.Rand(-10, 3), math.Rand(-28, 28), 0)):Forward()

			if i > 100 then
				local tr = util.TraceLine({
					start = pos,
					endpos = pos + dir * 56756,
					filter = self,
					mask = MASK_SHOT
				})
				if tr.Entity == game.GetWorld() then util.Decal("ExplosiveGunshot",tr.HitPos+tr.HitNormal,tr.HitPos-tr.HitNormal) continue end
			end

			self:FireLuaBullets({
				Src = pos,
				Dir = dir,
				Force = 2,
				Damage = 16,
				Penetration = math.Clamp(self.ShrapnelCount / i, 5, 10) * 10,
				AmmoType = "Metal Debris",
				Attacker = IsValid(self.owner) and self.owner or self,
				Distance = 56756,
				Callback = hg.bulletHit,
				Tracer = 10000,
				DisableLagComp = true,
				noricochet = true,
				Filter = {self}
			})

			if i % self.ShrapnelSlice == 0 then
				coroutine.yield()
				if not IsValid(self) then return end
			end
		end

		self.ShrapnelDone = true
	end)

	coroutine.resume(co)

	local index = self:EntIndex()

	timer.Create("GrenadeCheck_" .. index, 0.01, 0, function()
		if !IsValid(self) then
			timer.Remove("GrenadeCheck_" .. index)
			return
		end

		if coroutine.status(co) ~= "dead" then
			local ok = coroutine.resume(co)
			if not ok then
				self.ShrapnelDone = true
			end
		end

		if self.ShrapnelDone or coroutine.status(co) == "dead" then
			util.ScreenShake(selfPos, 20, 20, 1, self.ConcussionDis)
			SafeRemoveEntity(self)
			timer.Remove("GrenadeCheck_" .. index)
		end
	end)

	local recipients = RecipientFilter()
	for _, ply in player.Iterator() do
		if ply:GetPos():DistToSqr(selfPos) <= self.SoundRadius * self.SoundRadius then recipients:AddPlayer(ply) end
	end

	net.Start("projectileFarSound", true)
		net.WriteString(table.Random(self.Sound))
		net.WriteString(table.Random(self.SoundFar))
		net.WriteVector(selfPos)
		net.WriteEntity(self)
		net.WriteBool(self:WaterLevel() > 0)
		net.WriteString(self.SoundWater)
	net.Send(recipients)

	timer.Simple(0.3,function()
		ParticleEffect("pcf_jack_groundsplode_medium",selfPos+vector_up*1,ang)
	end)

	for _, ent in ipairs(ents.FindInSphere(pos, self.ConcussionDis)) do
		if ent == self or not ent:IsSolid() or IsValid(ent.FakeRagdoll) then continue end

		local center = ent:WorldSpaceCenter()
		local dir = center - pos
		local dist = dir:Length()
		dir:Normalize()

		local inBlast = dist < self.BlastDis and dir:Dot(front) > 0.5
		if not inBlast and not ent:IsPlayer() then continue end

		local tr = util.TraceLine({start = pos, endpos = center, filter = self, mask = MASK_SHOT})
		if tr.Hit and tr.Entity ~= ent then continue end

		if ent:IsPlayer() then ent:AddTinnitus(math.Clamp(10 * (1 - dist / self.ConcussionDis), 2, 10), true) end
		if not inBlast then continue end

		local damage = self.BlastDamage * (1 - pos:Distance(tr.HitPos) / self.BlastDis)
		local dmginfo = DamageInfo()
		dmginfo:SetDamage(damage)
		dmginfo:SetDamageType(DMG_BLAST)
		dmginfo:SetAttacker(IsValid(self.owner) and self.owner or game.GetWorld())
		dmginfo:SetInflictor(self)
		dmginfo:SetDamagePosition(pos)
		dmginfo:SetDamageForce(dir * damage * 300)
		ent:TakeDamageInfo(dmginfo)
	end
end

function ENT:OnTakeDamage(dmginfo)
	if not dmginfo then return end
	if dmginfo:GetInflictor() == self then return end
	if dmginfo:IsDamageType(DMG_BLAST + DMG_BULLET + DMG_BUCKSHOT + DMG_BURN) then
		self:ActivateExplosive()
	end
end
