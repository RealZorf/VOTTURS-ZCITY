if SERVER then
	AddCSLuaFile()
	util.AddNetworkString("hg_zippo_refill")
end

SWEP.Base = "weapon_tpik_base"
SWEP.PrintName = "Zippo Lighter"
SWEP.Category = "ZCity Other"
SWEP.Instructions = "LMB to light. Hold LMB when lit to reach out and set things on fire. R to close it."
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Slot = 3
SWEP.SlotPos = 5

SWEP.WorldModel = "models/weapons/w_zippolg.mdl"
SWEP.WorldModelReal = "models/weapons/c_zippolg.mdl"

SWEP.UseHands = false

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/zippo.png")
	SWEP.IconOverride = "entities/zcity/weapon_zippo_tpik.png"
end

SWEP.MaxFuel = 100
SWEP.Fuel = 100
SWEP.Ignites = 5
SWEP.HoldPos = Vector(-7, 0, 0)
SWEP.DeploySnd = "zippoopen.mp3"

local ignitable = {cardboard = true, paper = true, papercup = true, carpet = true}
local toIdle = CLIENT and function(self) self:PlayAnim("idle") end or nil

SWEP.AnimList = {
	["deploy"] = {"Draw", 0.77, false, false, toIdle},
	["idle"] = {"Idle", 20, true},
	["ignite_success"] = {"Ignite_Success", 0.67, false, false, toIdle},
	["ignite_fail"] = {"Ignite_Fail", 0.67, false, false, toIdle},
	["reach_start"] = {"Reach_out_Start", 0.67, false, false, CLIENT and function(self) self:PlayAnim("reach_idle") end or nil},
	["reach_idle"] = {"Reach_out_Idle", 22.84, true},
	["reach_end"] = {"Reach_out_End", 0.63, false, false, toIdle},
	["close"] = {"Holster", 0.5},
	["open"] = {"Holster", 0.5, false, true, toIdle}
}

function SWEP:CustomTiming()
	if self.anim ~= "close" and self.anim ~= "open" then return end
	local left = math.Clamp((self.animtime - CurTime()) / self.animspeed, 0, 1)
	return 0.65 * (self.anim == "open" and left or 1 - left)
end

function SWEP:PrimaryAttack()
	if CLIENT or self.Reaching then return end
	self:SetNextPrimaryFire(CurTime() + 0.7)

	if self.Closed then
		self.Closed = false
		self:PlayAnim("open")
		self:GetOwner():EmitSound("zippoopen.mp3", 65)
		return
	end

	if self:GetNWBool("IsLit") then
		if self.Ignites <= 0 then
			self:GetOwner():ChatPrint("This lighter is too worn out to set anything else on fire.")
			return
		end

		self.Reaching = true
		self.Ignited = false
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

function SWEP:Reload()
	if CLIENT or self.Closed or self.Reaching or self:GetNextPrimaryFire() > CurTime() then return end
	self.Closed = true
	self:SetNextPrimaryFire(CurTime() + 0.7)
	self:PlayAnim("close")

	timer.Simple(0.35, function()
		if not IsValid(self) or not IsValid(self:GetOwner()) then return end
		self:SetNWBool("IsLit", false)
		self:GetOwner():EmitSound("zippoclose.mp3", 65)
	end)
end

function SWEP:ThinkAdd()
	if CLIENT then return end
	local owner = self:GetOwner()

	if self.Reaching and (self.Ignited or not owner:KeyDown(IN_ATTACK)) and self:GetNextPrimaryFire() <= CurTime() then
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

	local tr = self.Reaching and not self.Ignited and hg.eyeTrace(owner, 90)
	if not tr or not tr.Hit then
		self.HeatedEnt = nil
		return
	end

	for _, v in ipairs(hg.gasolinePath) do
		if v[2] ~= false or v[1]:DistToSqr(tr.HitPos) > 900 then continue end
		v[2] = CurTime()
		v[3] = owner
		self.Ignited = true
	end

	local ent = tr.Entity
	if self.HeatedEnt ~= ent then
		self.HeatedEnt = ent
		self.IgniteTime = CurTime() + (vFireIsCharacter(ent) and 3 or 1)
	end

	if self.IgniteTime <= CurTime() then
		self.HeatedEnt = nil

		if ent.OnMatches then
			if not ent.LoopSndID then
				ent:OnMatches()
				self.Ignited = true
			end
		elseif (vFireIsCharacter(ent) or string.StartsWith(ent:GetClass(), "prop_physics") and (tr.MatType == MAT_WOOD or ignitable[util.GetSurfacePropName(tr.SurfaceProps)])) and not ent:IsOnFire() then
			local fire = CreateVFire(ent, tr.HitPos, tr.HitNormal, 50, owner)
			if IsValid(fire) then
				fire:SetOwner(owner)
				self.Ignited = true
			end
		end
	end

	if self.Ignited then self.Ignites = self.Ignites - 1 end
end

function SWEP:GetInfo()
	return {self.Fuel, self.Ignites}
end

function SWEP:SetInfo(info)
	if istable(info) then self.Fuel, self.Ignites = info[1], info[2] end
end

function SWEP:OnDrop()
	self.Reaching = false
	self.Closed = false
	self:SetNWBool("IsLit", false)
end

function SWEP:Holster(wep)
	if SERVER then
		if not self.Closed and IsValid(self:GetOwner()) then self:GetOwner():EmitSound("zippoclose.mp3", 65) end
		self:OnDrop()
	end
	return self.BaseClass.Holster(self, wep)
end

if SERVER then
	net.Receive("hg_zippo_refill", function(len, ply)
		if (ply.NextZippoRefill or 0) > CurTime() then return end
		ply.NextZippoRefill = CurTime() + 1

		local ent = net.ReadEntity()
		if not IsValid(ent) or ply:GetPos():DistToSqr(ent:GetPos()) > 150 * 150 then return end
		if not ply:Alive() or not ply.organism or ply.organism.otrub then return end

		local tr = hg.eyeTrace(ply, 150)
		if not tr or tr.Entity ~= ent then return end

		local wep = ply:GetActiveWeapon()
		if not IsValid(wep) or wep:GetClass() ~= "weapon_zippo_tpik" then return end

		local drum = hg.drums[ent:EntIndex()]
		if not drum or drum.Volume <= 0 then
			ply:ChatPrint("This drum is empty!")
			return
		end

		if wep.Fuel >= wep.MaxFuel - 1 then
			ply:ChatPrint("The lighter is already full.")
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
