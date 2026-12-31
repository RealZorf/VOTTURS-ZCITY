SWEP.Base = "weapon_m4super"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "M24"
SWEP.Author = "Remington Arms"
SWEP.Instructions = "Sniper rifle chambered in 7.62x51"
SWEP.Category = "Weapons - Sniper Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_snip_awp.mdl"
SWEP.WorldModelFake = "models/weapons/m24/v_inss_m24.mdl"

SWEP.FakePos = Vector(-6.5, 3.4, 11.1)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-1.5,0,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.BarrelLength = 40
SWEP.SUPBarrelLenght = 47
SWEP.OpenBolt = false
SWEP.CantFireFromCollision = false

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 30

SWEP.FakeVPShouldUseHand = false

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_inss_m24_new")
SWEP.IconOverride = "entities/zcity/weapon_m24remington.png"

SWEP.LocalMuzzlePos = Vector(29, 0.25, 8.2)
SWEP.LocalMuzzleAng = Angle(0.4,-0.0,0)
SWEP.WeaponEyeAngles = Angle(-0.7,0.1,0)
SWEP.CustomShell = "762x51"

SWEP.ReloadSound = "weapons/tfa_ins2/k98/m40a1_boltlatch.wav"
SWEP.CockSound = "weapons/tfa_ins2/k98/m40a1_boltlatch.wav"
SWEP.DistSound = "mosin/mosin_dist.wav"
SWEP.weight = 3.5
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.ShellEject = "RifleShellEject"
SWEP.AutomaticDraw = false
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 5
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "7.62x51 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Spread = 0
SWEP.Primary.Sound = {"weapons/tfa_ins2/k98/m40a1_fp.wav", 80, 90, 100}
SWEP.SupressedSound = {"mosin/mosin_suppressed_fp.wav", 80, 90, 100}
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor7", Vector(1.6,0,0), {}},
	},
	sight = {
		["mountType"] = "picatinny",
		["mount"] = Vector(-22.8, 1.1, 0),
	},
}

SWEP.StartAtt = {"optic6"}
SWEP.Primary.Wait = 0.25
SWEP.NumBullet = 8
SWEP.AnimShootMul = 3
SWEP.AnimShootHandMul = 10
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.2076, 9.6177)
SWEP.RHandPos = Vector(0, 0, -1)
SWEP.LHandPos = Vector(7, 0, -2)
SWEP.Ergonomics = 1.05
SWEP.Penetration = 7
SWEP.WorldPos = Vector(2.2, -0.5, 5)
SWEP.WorldAng = Angle(0.7, -0.1, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0.4, -0.15, 0)
SWEP.attAng = Angle(0, 0.2, 0)
SWEP.lengthSub = 20

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(0, 8, -14)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_fire_end",
	["reload_empty"] = "base_fire_end",
	["finish_empty"] = "base_reload_end",
	["finish"] = "base_reload_end_empty",
	["insert"] = "base_reload_insert",
	["start"] = "base_reload_start",
	["cycle"] = "base_fire_end",
}
local math = math
local math_random = math.random
local vector_full = Vector(1,1,1)
SWEP.AnimsEvents = {
	["base_reload_start"] = {
		[0.15] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltlatch.wav", 45, math_random(95, 105))
		end,
		[0.3] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltback.wav", 45, math_random(95, 105))
		end,
		[0.99] = function(self)
			self:GetWM():ManipulateBoneScale(66, vector_full)
		end,
	},
	["base_reload_insert"] = {
		[0.1] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_bulletin_"..math_random(1,4)..".wav", 45, math_random(95, 105))
		end,
	},
	["base_reload_end"] = {
		[0.01] = function(self)
			self:GetWM():ManipulateBoneScale(66, vector_origin)
		end,
		[0.2] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltforward.wav", 45, math_random(95, 105))
		end,
		[0.35] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltlatch.wav", 45, math_random(95, 105))
		end,
	},
	["base_reload_end_empty"] = {
		[0.01] = function(self)
			self:GetWM():ManipulateBoneScale(66, vector_origin)
		end,
		[0.2] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltforward.wav", 45, math_random(95, 105))
		end,
		[0.35] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltlatch.wav", 45, math_random(95, 105))
		end,
	},
	["base_fire_end"] = {
		[0.1] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltlatch.wav", 45, math_random(95, 105))
		end,
		[0.2] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltback.wav", 45, math_random(95, 105))
		end,
		[0.3] = function(self)
			self:RejectShell(self.ShellEject)
			self:EmitSound("weapons/m40a1/m40a1_boltforward.wav", 45, math_random(95, 105))
		end,
		[0.5] = function(self)
			self:EmitSound("weapons/m40a1/m40a1_boltlatch.wav", 45, math_random(95, 105))
		end
	}
}

SWEP.stupidgun = false

function SWEP:InitializePost()
	self.AnimStart_Insert = 0
	self.AnimStart_Draw = 0
end

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) then
		self:GetWM():ManipulateBoneScale(66, vector_origin)
	end
end

function SWEP:AnimationPost()
	local animpos = math.Clamp(self:GetAnimPos_Draw(CurTime()),0,1)
	local sin = 1 - animpos
	if sin >= 0.5 then
		sin = 1 - sin
	else
		sin = sin * 1
	end
	sin = sin * 2

	sin = math.ease.InOutSine(sin)
	if sin > 0 then
		self.LHPos[1] = 18 - sin * 6
		self.RHPos[1] = 1 - sin * 4
		self.inanim = true
	else
		self.inanim = nil
	end

	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		wep:ManipulateBonePosition(4,Vector(0,0,sin * -3),false)
	end
end

function SWEP:GetAnimPos_Insert(time)
	return 0
end

function SWEP:GetAnimPos_Draw(time)
	return 0
end

local function cock(self,time)
	if SERVER then
		self:Draw(true, true)
	end

	if self:Clip1() == 0 then
		self.drawBullet = nil
	end

	if CLIENT and LocalPlayer() == self:GetOwner() then return end

	net.Start("hgwep draw")
	net.WriteEntity(self)
	net.WriteBool(self.drawBullet)
	net.WriteFloat(CurTime())
	net.Broadcast()
	self.Primary.Next = CurTime() + self.AnimDraw + self.Primary.Wait

	local ply = self:GetOwner()
	self.reloadCoolDown = CurTime() + time
end

SWEP.GunCamPos = Vector(6,-12,-5)
SWEP.GunCamAng = Angle(190,-5,-95)
local vector_full = Vector(1,1,1)
local function reloadFunc(self)
	if CLIENT then return end

	self:SetNetVar("shootgunReload",CurTime() + 1.1)
	if self.MagIndex then
		self:GetWM():ManipulateBoneScale(self.MagIndex, vector_full)
	end

	self:PlayAnim(self.AnimList["insert"] or "base_reload_Insert", 1, false, function()
		self:InsertAmmo(1)
		if self.MagIndex then
			self:GetWM():ManipulateBoneScale(self.MagIndex, vector_origin)
		end

		local key = hg.KeyDown(self:GetOwner(), IN_RELOAD)
		if key and self:CanReload() then
			reloadFunc(self)
			return
		end

		if !self.drawBullet then
			cock(self,1)
			self:PlayAnim(self.AnimList["finish_empty"] or "base_Fire_end", 1.5, false, function(self) self:SetNetVar("shootgunReload", 0) end, false, true)
		else
			self:PlayAnim(self.AnimList["finish"] or "reload_end", 1.5, false, function(self) self:SetNetVar("shootgunReload", 0) end, false, true)
		end
	end, false, true)
end

SWEP.FakeEjectBrassATT = "2"

function SWEP:Reload(time)
	local ply = self:GetOwner()
	if self.AnimStart_Draw > CurTime() - 0.5 then return end
	if not self:CanUse() then return end
	if self.reloadCoolDown > CurTime() then return end
	if self.Primary.Next > CurTime() then return end
	if self:GetNetVar("shootgunReload",0) > CurTime() then return end

	if self.drawBullet == false and SERVER then
		cock(self,1.5)
		self:SetNetVar("shootgunReload",CurTime() + 1.3)
		self:PlayAnim(self.AnimList["cycle"] or "cycle", 1.5, false, nil, false, true)
		return
	end

	if not self:CanReload() then return end

	if SERVER then
		self:SetNetVar("shootgunReload",CurTime() + 1.1)
		self:PlayAnim(self.AnimList["start"] or "Reload_Start",1,false,function()
			reloadFunc(self)
		end,
			false,true)
	end
end

function SWEP:CanPrimaryAttack()
	return not (self:GetNetVar("shootgunReload",0) > CurTime())
end

SWEP.InspectAnimWepAng = {
	Angle(0,0,0),
	Angle(4,4,15),
	Angle(10,15,25),
	Angle(10,15,25),
	Angle(10,15,25),
	Angle(-6,-15,-15),
	Angle(1,15,-45),
	Angle(15,25,-55),
	Angle(15,25,-55),
	Angle(15,25,-55),
	Angle(0,0,0),
	Angle(0,0,0)
}
