if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_hg_grenade_tpik"
SWEP.PrintName = "Stielhandgranate"
SWEP.Instructions =
[[The Stielhandgranate 24 or Stg. 24, also known as the potato masher, or the doorknocker, was an improvement over the stick grenades used by the Germans during World War I. It has a pyrotechnic delay of 4-5 seconds.

LMB - High ready
While high ready:
RMB to remove spoon.
Reload to insert pin back.

RMB - Low ready
While low ready:
LMB to remove spoon.
Reload to insert pin back.
]]
SWEP.Category = "Weapons - Explosive"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Wait = 2
SWEP.Primary.Next = 0
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.HoldType = "camera"
SWEP.ViewModel = ""
SWEP.WorkWithFake = true

SWEP.WorldModel = "models/weapons/comradebear/ww2/w_stielhandgranate24.mdl"
SWEP.WorldModelReal = "models/weapons/comradebear/ww2/c_stielhandgranate.mdl"
SWEP.WorldModelExchange = false

if CLIENT then
	SWEP.WepSelectIcon = Material("entities/arc9_cb_ger_stielhandgranate24.png")
	SWEP.IconOverride = "entities/arc9_cb_ger_stielhandgranate24.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.Weight = 0
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Slot = 4
SWEP.SlotPos = 4

SWEP.setlh = true
SWEP.setrh = true

SWEP.ENT = "ent_hg_grenade_steilhandgren"

SWEP.AnimsEvents = {
	["pullbackhigh"] = {
		[0.35] = false,
		[0.55] = false,
		[0.3] = function(self)
			self:EmitSound("comradebear/wpn/generic/explosives/m24_screwcap.wav",65)
		end,
		[0.7] = function(self)
			self:EmitSound("weapons/m67/handling/m67_armdraw.wav",65)
		end,
	},
	["pullbacklow"] = {
		[0.35] = false,
		[0.55] = false,
		[0.3] = function(self)
			self:EmitSound("comradebear/wpn/generic/explosives/m24_screwcap.wav",65)
		end,
		[0.7] = function(self)
			self:EmitSound("weapons/m67/handling/m67_armdraw.wav",65)
		end,
	},
	["throw"] = {
	},
	["lowthrow"] = {
	},
}

SWEP.AnimList = {
	["deploy"] = { "draw", 1, false },
	["attack"] = { "throw", 1.5, false, false, function(self)
		if CLIENT then return end

		self:Throw(1800, self.SpoonTime or CurTime(),nil,Vector(2,4,0),Angle(-40,0,0))
		self.InThrowing = false
		self.ReadyToThrow = false
		self.SpoonTime = false
		self.Spoon = true
		timer.Simple(0.6,function()
			if not IsValid(self) then return end
			self.count = self.count - 1
			if self.count < 1 then
				if IsValid(self:GetOwner()) and self:GetOwner():IsPlayer() then
					self:GetOwner():SelectWeapon("weapon_hands_sh")
				end
				self:Remove()
			end
			self:PlayAnim("idle")
			self:SetShowSpoon(true)
			self:SetShowGrenade(true)
			self:SetShowPin(true)
		end)
	end, 0.65 },
	["attack2"] = { "lowthrow", 1.5, false, false, function(self)
		if CLIENT then return end
		self:Throw(800, self.SpoonTime or CurTime(),nil,Vector(0,4,-6),Angle(40,0,0))
		self.InThrowing = false
		self.ReadyToThrow = false
		self.IsLowThrow = false
		self.SpoonTime = false
		self.Spoon = true
		timer.Simple(0.6,function()
			if not IsValid(self) then return end
			self.count = self.count - 1
			if self.count < 1 then
				if IsValid(self:GetOwner()) and self:GetOwner():IsPlayer() then
					self:GetOwner():SelectWeapon("weapon_hands_sh")
				end
				self:Remove()
			end

			self:PlayAnim("idle")
			self:SetShowSpoon(true)
			self:SetShowGrenade(true)
			self:SetShowPin(true)
		end)
	end, 0.8 },
	["pullbackhigh"] = {"pullbackhigh", 1.5, false, false, function(self)
		self:SetShowPin(false)
		self.ReadyToThrow = true
	end,0.6},
	["pullbacklow"] = {"pullbacklow", 1.5, false, false, function(self)
		self:SetShowPin(false)
		self.IsLowThrow = true
		self.ReadyToThrow = true
	end,0.6},
	["revers_pullbackhigh"] = {"pullbackhigh", 2, false, true, function(self)
		self:SetShowPin(true)
	end,0.9},
	["revers_pullbacklow"] = {"pullbacklow", 2, false, true, function(self)
		self:SetShowPin(true)
	end,0.9},
	["idle"] = {"draw", 1, false, false, function(self)
	end}
}

SWEP.HoldPos = Vector(2,0.2,-1.5)
SWEP.HoldAng = Angle(0,0,0)
SWEP.ViewBobCamBase = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewBobCamBone = "ValveBiped.Bip01_R_Hand"
SWEP.ViewPunchDiv = 50

SWEP.CallbackTimeAdjust = 0.1
SWEP.NoTrap = false

SWEP.traceLen = 5

SWEP.ItemsBones = {
	["Grenade"] = {92,88,89,90,91},
	["Spoon"] = {false},
	["Pin"] = {93, false, false},
}

SWEP.spoon = "models/weapons/arc9/darsu_eft/skobas/m67_skoba.mdl"

function SWEP:CreateSpoon(owner)
	if IsValid(owner) then
		owner:ViewPunch(Angle(1, 0, 0))
	else
		owner = self
	end

	owner:EmitSound("comradebear/wpn/generic/explosives/m24_fuse_start.wav", 65)
	hg.EmitAISound(owner:GetPos(), 96, 5, 8)
end

SWEP.CoolDown = 0

SWEP.lpos = Vector(2,0,0)
SWEP.lang = Angle(0,0,0)
