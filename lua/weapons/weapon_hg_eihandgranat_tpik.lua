if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_hg_stilya_tpik"
SWEP.PrintName = "Eihandgranate"
SWEP.Instructions =
[[The Model 39 Eihandgranate, also known as Eihandgranate 39, Eihandgranate Modell 39 or simply Granate 39, was the German Wehrmacht’s most widely produced hand grenade during World War II, even predating the Model 24 Stielhandgranate. It has a delay of 4.5 seconds.

Reload looking on surface will set tripwire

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
SWEP.WorldModel = "models/weapons/comradebear/ww2/w_eihandgranate39.mdl"
SWEP.WorldModelReal = "models/weapons/comradebear/ww2/c_eihandgranate39.mdl"
SWEP.WorldModelExchange = false

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/inventory/newernewer/KYSHAI_IABLICHKO_SUKA_eihandgranate39.png")
	SWEP.IconOverride = "vgui/inventory/newernewer/KYSHAI_IABLICHKO_SUKA_eihandgranate39.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.Weight = 0
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false

SWEP.ENT = "ent_hg_grenade_eihandgren"

SWEP.AnimList = {
	["deploy"] = { "base_draw", 1, false },
	["attack"] = { "throw", 1, false, false, function(self)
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
	end, 0.4 },
	["attack2"] = { "throwlow", 1, false, false, function(self)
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
	end, 0.5 },
	["pullbackhigh"] = {"pullbackhigh", 1.5, false, false, function(self)
		self:SetShowPin(false)
		self.ReadyToThrow = true
	end,0.5},
	["pullbacklow"] = {"pullbacklow", 1.5, false, false, function(self)
		self:SetShowPin(false)
		self.IsLowThrow = true
		self.ReadyToThrow = true
	end,0.5},
	["trapplace"] = {"pullbacklow", 1.8, false, false, function(self)
		self.ReadyToTrap = true
	end},
	["idle"] = {"base_draw", 1, false,false,function(self)
	end}
}

SWEP.HoldPos = Vector(-0.5,0.5,-0)
SWEP.HoldAng = Angle(0,0,0)
SWEP.NoTrap = false

SWEP.ViewBobCamBase = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewBobCamBone = "ValveBiped.Bip01_R_Hand"
SWEP.ViewPunchDiv = 50

SWEP.CallbackTimeAdjust = 5

SWEP.traceLen = 5

SWEP.ItemsBones = {
	["Grenade"] = {39,40,41,42},
	["Spoon"] = {},
	["Pin"] = {},
}

SWEP.CoolDown = 0
