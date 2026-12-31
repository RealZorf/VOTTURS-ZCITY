if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_hg_grenade_tpik"
SWEP.PrintName = "RDG-1"
SWEP.Instructions =
[[The RDG-1 is a Soviet burning-type smoke grenade.]]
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
SWEP.basebone = 39
SWEP.WorkWithFake = true

SWEP.WorldModel = "models/weapons/comradebear/ww2/w_rdg1.mdl"
SWEP.WorldModelReal = "models/weapons/comradebear/ww2/c_rdg1.mdl"
SWEP.WorldModelExchange = false

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/tfa_nam_rdg1")
	SWEP.IconOverride = "entities/zcity/weapon_hg_rudg1_tpik.png"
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

SWEP.ENT = "ent_hg_grenade_rdg1smoke"

SWEP.AnimsEvents = {
	["pullbackhigh"] = {
		[0.35] = false,
		[0.55] = false,
		[0.2] = function(self)
			self:EmitSound("weapons/mk18/mk18_fireselect.wav",65)
		end,
		[0.5] = function(self)
			self:EmitSound("weapons/m45/m45_boltback.wav",65)
		end,
		[0.65] = function(self)
			self:EmitSound("weapons/tfa/lowammo.wav",65)
			self.idleSnd = self:StartLoopingSound("weapons/m18/smokeburn_dist.wav")
		end,
		[0.75] = function(self)
			self:EmitSound("weapons/m67/handling/m67_armdraw.wav",65)
		end,
	},
	["pullbacklow"] = {
		[0.35] = false,
		[0.25] = function(self)
			self:EmitSound("weapons/mk18/mk18_fireselect.wav",65)
		end,
		[0.55] = function(self)
			self:EmitSound("weapons/m45/m45_boltback.wav",65)
		end,
		[0.7] = function(self)
			self:EmitSound("weapons/tfa/lowammo.wav",65)
			self.idleSnd = self:StartLoopingSound("weapons/m18/smokeburn_dist.wav")
		end,
		[0.8] = function(self)
			self:EmitSound("weapons/m67/handling/m67_armdraw.wav",65)
		end,
	},
	["throw"] = {
	},
	["lowthrow"] = {
	},
}

SWEP.AnimList = {
	["deploy"] = { "base_draw", 1, false },
	["attack"] = { "throw", 0.6, false, false, function(self)
		if CLIENT then return end

		self:Throw(1300, self.SpoonTime or CurTime(),nil,Vector(2,4,0),Angle(-40,0,0))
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
	end, 0.5 },
	["attack2"] = { "throwlow", 0.6, false, false, function(self)
		if CLIENT then return end
		self:Throw(650, self.SpoonTime or CurTime(),nil,Vector(0,4,-6),Angle(40,0,0))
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
	end, 0.6 },
	["pullbackhigh"] = {"pullbackhigh", 2, false, false, function(self)
		self:SetShowPin(false)
		self.ReadyToThrow = true
	end,0.6},
	["pullbacklow"] = {"pullbacklow", 1.7, false, false, function(self)
		self:SetShowPin(false)
		self.IsLowThrow = true
		self.ReadyToThrow = true
	end,0.3},
	["revers_pullbackhigh"] = {"pullbackhigh", 2, false, true, function(self)
		self:SetShowPin(true)
	end,0.9},
	["revers_pullbacklow"] = {"pullbacklow", 2, false, true, function(self)
		self:SetShowPin(true)
	end,0.9},
	["idle"] = {"base_draw", 1, false, false, function(self)
	end}
}

SWEP.HoldPos = Vector(1,0.6,-0.5)
SWEP.HoldAng = Angle(0,0,0)
SWEP.ViewBobCamBase = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewBobCamBone = "ValveBiped.Bip01_R_Hand"
SWEP.ViewPunchDiv = 50

SWEP.CallbackTimeAdjust = 0.1
SWEP.NoTrap = true

SWEP.traceLen = 5

if CLIENT then
	function SWEP:OnRemove()
		if self.idleSnd then self:StopLoopingSound(self.idleSnd) end
	end
end

SWEP.ItemsBones = {
	["Grenade"] = {39,41,42,43},
	["Spoon"] = {false},
	["Pin"] = {40, false, false},
}

SWEP.spoon = false

SWEP.CoolDown = 0

SWEP.lpos = Vector(2,0,0)
SWEP.lang = Angle(0,0,0)
SWEP.NoSpoon = true
SWEP.throwsound = "weapons/m18/m18_detonate.wav"
