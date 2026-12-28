if SERVER then
	AddCSLuaFile()
	util.AddNetworkString("hg_zippo_refill")
end

SWEP.Base = "weapon_tpik_base"
SWEP.PrintName = "Zippo Lighter"
SWEP.Category = "ZCity Other"
SWEP.Instructions = "LMB to light. Hold LMB when lit to reach out and set things on fire."
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Slot = 3
SWEP.SlotPos = 5

SWEP.WorldModel = "models/weapons/w_zippolg.mdl"
SWEP.WorldModelReal = "models/weapons/c_zippolg.mdl"

SWEP.UseHands = false

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/zippo.png")
	SWEP.IconOverride = "vgui/zippo.png"
end

SWEP.MaxFuel = 80
SWEP.Fuel = 80
SWEP.HoldPos = Vector(-7, 0, 0)
SWEP.DeploySnd = "zippoopen.mp3"

local toIdle = CLIENT and function(self) self:PlayAnim("idle") end or nil

SWEP.AnimList = {
	["deploy"] = {"Draw", 0.77, false, false, toIdle},
	["idle"] = {"Idle", 20, true},
	["ignite_success"] = {"Ignite_Success", 0.67, false, false, toIdle},
	["ignite_fail"] = {"Ignite_Fail", 0.67, false, false, toIdle},
	["reach_start"] = {"Reach_out_Start", 0.67, false, false, CLIENT and function(self) self:PlayAnim("reach_idle") end or nil},
	["reach_idle"] = {"Reach_out_Idle", 22.84, true},
	["reach_end"] = {"Reach_out_End", 0.63, false, false, toIdle}
}

function SWEP:PrimaryAttack()
	if CLIENT or self.Reaching then return end
	self:SetNextPrimaryFire(CurTime() + 0.7)

	if self:GetNWBool("IsLit") then
		self.Reaching = true
		self:PlayAnim("reach_start")
		return
	end

	local success = self.Fuel > 0 and math.random(100) <= 40 + self.Fuel / self.MaxFuel * 40
	self:PlayAnim(success and "ignite_success" or "ignite_fail")
	self:GetOwner():EmitSound(success and "zipposuccess.mp3" or "zippoattempt.mp3", 65)
	if not success then return end

	timer.Simple(0.25, function()
		if IsValid(self) and IsValid(self:GetOwner()) and self:GetOwner():GetActiveWeapon() == self then
			self:SetNWBool("IsLit", true)
		end
	end)
end

function SWEP:ThinkAdd()
	if CLIENT then return end
	local owner = self:GetOwner()

	if self.Reaching and not owner:KeyDown(IN_ATTACK) and self:GetNextPrimaryFire() <= CurTime() then
		self.Reaching = false
		self:PlayAnim("reach_end")
		self:SetNextPrimaryFire(CurTime() + 0.7)
	end

	if not self:GetNWBool("IsLit") then return end

	self.Fuel = self.Fuel - FrameTime()
	if self.Fuel <= 0 then
		self:SetNWBool("IsLit", false)
		return
	end

	local tr = self.Reaching and hg.eyeTrace(owner, 90)
	if not tr or not tr.Hit then
		self.HeatedEnt = nil
		return
	end

	for _, v in ipairs(hg.gasolinePath) do
		if v[2] ~= false or v[1]:DistToSqr(tr.HitPos) > 900 then continue end
		v[2] = CurTime()
		v[3] = owner
	end

	local ent = tr.Entity
	if self.HeatedEnt ~= ent then
		self.HeatedEnt = ent
		self.IgniteTime = CurTime() + (vFireIsCharacter(ent) and 3 or 1)
	end
	if self.IgniteTime > CurTime() then return end
	self.HeatedEnt = nil

	if ent.OnMatches then
		if not ent.LoopSndID then ent:OnMatches() end
	elseif (vFireIsCharacter(ent) or string.StartsWith(ent:GetClass(), "prop_")) and not ent:IsOnFire() then
		local fire = CreateVFire(ent, tr.HitPos, tr.HitNormal, 50, owner)
		if IsValid(fire) then fire:SetOwner(owner) end
	end
end

function SWEP:OnDrop()
	self.Reaching = false
	self:SetNWBool("IsLit", false)
end

function SWEP:Holster(wep)
	if SERVER then
		self:OnDrop()
		if IsValid(self:GetOwner()) then self:GetOwner():EmitSound("zippoclose.mp3", 65) end
	end
	return self.BaseClass.Holster(self, wep)
end

if SERVER then
	net.Receive("hg_zippo_refill", function(len, ply)
		local ent = net.ReadEntity()
		if not IsValid(ent) or ply:GetPos():DistToSqr(ent:GetPos()) > 150 * 150 then return end

		local wep = ply:GetActiveWeapon()
		if not IsValid(wep) or wep:GetClass() ~= "weapon_zippo_tpik" then return end

		local drum = hg.drums[ent:EntIndex()]
		if not drum or drum.Volume <= 0 then
			ply:ChatPrint("This drum is empty!")
			return
		end

		wep.Fuel = wep.MaxFuel
		wep:EmitSound("ambient/water/water_spray1.wav")
		ply:ChatPrint("Lighter refilled!")
		drum.Volume = math.max(0, drum.Volume - 10)
	end)
else
	function SWEP:DrawPostWorldModel()
		if not self:GetNWBool("IsLit") then return end

		local att = self.worldModel:GetAttachment(math.max(self.worldModel:LookupAttachment("flame"), 1))
		if not att then return end

		if not IsValid(self.fire) then self.fire = CreateParticleSystemNoEntity("Lighter_flame", att.Pos) end
		local fire = self.fire
		if not IsValid(fire) then return end
		fire:SetControlPoint(0, att.Pos)

		timer.Create("zippo_flame" .. self:EntIndex(), 0.2, 1, function()
			if IsValid(fire) then fire:StopEmissionAndDestroyImmediately() end
		end)

		local dlight = DynamicLight(self:EntIndex())
		if not dlight then return end
		dlight.pos = att.Pos
		dlight.r = 255
		dlight.g = 150
		dlight.b = 50
		dlight.brightness = 2
		dlight.size = 200
		dlight.decay = 1000
		dlight.dietime = CurTime() + 0.1
	end

	hook.Add("radialOptions", "RefillZippoOption", function()
		local wep = LocalPlayer():GetActiveWeapon()
		if not IsValid(wep) or wep:GetClass() ~= "weapon_zippo_tpik" then return end

		local tr = hg.eyeTrace(LocalPlayer(), 100)
		local ent = tr and tr.Entity
		if not IsValid(ent) or not hg.gas_models[ent:GetModel()] then return end

		hg.radialOptions[#hg.radialOptions + 1] = {function()
			net.Start("hg_zippo_refill")
			net.WriteEntity(ent)
			net.SendToServer()
		end, "Refill Lighter"}
	end)
end
