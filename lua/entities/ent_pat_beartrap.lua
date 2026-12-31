AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Bear Trap"
ENT.Spawnable = false

if CLIENT then return end

ENT.StunTime = 3
ENT.NPCDamage = 65
ENT.LeglessDamage = 45

local feet = {
	lleg = "ValveBiped.Bip01_L_Foot",
	rleg = "ValveBiped.Bip01_R_Foot"
}

function ENT:Initialize()
	self:SetModel("models/stiffy360/beartrap.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetUseType(SIMPLE_USE)
	self:ResetSequence("ClosedIdle")

	local phys = self:GetPhysicsObject()
	if IsValid(phys) then phys:EnableMotion(false) end

	timer.Simple(0.6, function()
		if not IsValid(self) then return end
		self.Armed = true
		self:ResetSequence("OpenIdle")
	end)
end

function ENT:Snap(ent, limb)
	self.Armed = false
	self:SetAutomaticFrameAdvance(true)
	self:ResetSequence("Snap")
	self:SetCycle(0)
	self:EmitSound("beartrap.wav", 75, 100)

	timer.Simple(0.18, function()
		if not IsValid(self) then return end
		self:SetAutomaticFrameAdvance(false)
		self:ResetSequence("ClosedIdle")
	end)

	local pos = self:GetPos()
	local attacker = IsValid(self.owner) and self.owner or self
	local org = ent:IsPlayer() and ent.organism

	if org and limb then hg.organism.AmputateLimb(org, limb, attacker) end

	if org and limb and org[limb .. "amputated"] then
		ent:Notify("The bear trap shredded your leg!", 1, "pat_beartrap", 1, nil, Color(255, 70, 70))
	else
		local dmg = DamageInfo()
		dmg:SetDamage(org and self.LeglessDamage or self.NPCDamage)
		dmg:SetDamageType(DMG_SLASH)
		dmg:SetDamagePosition(pos)
		dmg:SetDamageForce(vector_up)
		dmg:SetAttacker(attacker)
		dmg:SetInflictor(self)
		ent:TakeDamageInfo(dmg)
	end

	if org then
		timer.Simple(0, function()
			if IsValid(ent) and ent:Alive() then hg.LightStunPlayer(ent, self.StunTime) end
		end)
	end

	for _ = 1, 5 do
		local start = pos + VectorRand() * 16
		start.z = pos.z + math.abs(start.z - pos.z) + 4

		local tr = util.TraceLine({start = start, endpos = start - vector_up * 96, filter = {self, ent}})
		if tr.Hit then util.Decal("Blood", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal) end
	end
end

function ENT:Think()
	self:NextThink(CurTime() + (self.AutomaticFrameAdvance and 0 or 0.05))
	if not self.Armed then return true end

	local pos = self:GetPos()
	for _, ent in ipairs(ents.FindInSphere(pos, 24)) do
		if ent:IsNPC() then
			self:Snap(ent)
			break
		end

		local ply = ent:IsPlayer() and ent or ent:IsRagdoll() and hg.RagdollOwner(ent)
		if not ply or not ply:Alive() or not ply.organism or ply:GetObserverMode() ~= OBS_MODE_NONE then continue end
		if ply:GetMoveType() == MOVETYPE_NOCLIP and not IsValid(ply.FakeRagdoll) then continue end

		local char = hg.GetCurrentCharacter(ply)
		local nearest, limb, limbDist = math.huge, nil, math.huge
		for leg, name in pairs(feet) do
			local bone = char:LookupBone(name)
			local matrix = bone and char:GetBoneMatrix(bone)
			local dist = (matrix and matrix:GetTranslation() or char:NearestPoint(pos)):DistToSqr(pos)

			nearest = math.min(nearest, dist)
			if dist < limbDist and not ply.organism[leg .. "amputated"] then limb, limbDist = leg, dist end
		end

		if nearest <= 484 then
			self:Snap(ply, limb)
			break
		end
	end

	return true
end

function ENT:Use(ply)
	if not ply:IsPlayer() or ply:HasWeapon("weapon_beartrap_homigrad") then return end

	ply:Give("weapon_beartrap_homigrad")
	if ply:HasWeapon("weapon_beartrap_homigrad") then self:Remove() end
end
