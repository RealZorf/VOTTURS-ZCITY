SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "SIG MCX Spear"
SWEP.Author = "SIG Sauer"
SWEP.Instructions = "The SIG MCX Spear (stylized as MCX-SPEAR) is a multi-caliber rifle developed by the American division of SIG Sauer for the NGSW program. The SIG MCX Spear is based on SIG’s previous submission for the CSASS program (SIG MCX-MR), it is primarily chambered in .277 Fury with RPM of 900."
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_snip_g3sg1.mdl"
SWEP.WorldModelFake = "models/weapons/reshed/mcxspear/arc9_reshed_mcxspear.mdl"

SWEP.FakePos = Vector(-14,5.3, 6)
SWEP.FakeAng = Angle(-0.0, -0.0, 0)
SWEP.FakeBodyGroups = "01000"
SWEP.AttachmentPos = Vector(3.8,2.1,-27.8)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.ZoomPos = Vector(0, 0.5768, 5.3197)
SWEP.FakeAttachment = "1"

SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeReloadSounds = {
	[0.25] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/arccw_ud/m16/grab.ogg",
	[0.47] = "weapons/m4a1/m4a1_magrelease.wav",
	[0.5] = "weapons/m4a1/m4a1_magout.wav",
	[0.73] = "weapons/m4a1/m4a1_magain.wav",
	[0.9] = "weapons/universal/uni_crawl_l_01.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "weapons/universal/uni_crawl_l_03.wav",

	[0.2] = "weapons/arccw_ud/m16/grab.ogg",
	[0.23] = "weapons/m4a1/m4a1_magrelease.wav",
	[0.25] = "weapons/m4a1/m4a1_magout.wav",
	[0.65] = "weapons/m4a1/m4a1_magain.wav",
	[0.75] = "weapons/tfa_ins2/m4a1/m4a1_hit.wav",

	[0.9] = "weapons/tfa_ins2/xm177/xm177_boltback.wav",
	[1] = "weapons/m4a1/m4a1_boltarelease.wav",
}

SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_ar10_lancer_l7_awm_762x51_20.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,2.4,-1)
SWEP.lmagang2 = Angle(-0,-0,-90)
SWEP.FakeMagDropBone = 43
SWEP.NoIdleLoop = true

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}
local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.25] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(44, vector_full)
			end
		end,
		[0.95] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(43, vecPochtiZero)
			end
		end,
		[0.26] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(101, vector_full)
			end
		end,
		[0.28] = function( self, timeMul )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(-6,-10,-5), "1111", true )
				self:GetWM():ManipulateBoneScale(43, vecPochtiZero)
			end
		end,
		[0.45] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(43, vector_full)
			end
		end,
	}
end

function SWEP:RevertMag()
	local wm = self:GetWM()
	if IsValid(wm) and wm:GetManipulateBoneScale(43):IsEqualTol(vecPochtiZero, 0.1) then
		wm:ManipulateBoneScale(43, vector_full)
		wm:ManipulateBoneScale(44, vector_origin)
	end
end

SWEP.FakeVPShouldUseHand = false

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = ".277 Fury"
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor7", Vector(-1.2, -0.18, -0.00), {}},
	},
	sight = {
		["mount"] = { picatinny = Vector(-20, 1.72, 0.05), ironsight = Vector(-21.8, 1.72, 0.05)},
		["mountAngle"] = { picatinny = Angle(0, 0, 0.00)},
		["mountType"] = {"picatinny", "ironsight"},
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.22,0.1), {}},

		["mount"] = {["picatinny_small"] = Vector(6.8, -0.3, 0.35),["picatinny"] = Vector(10.7,0.72,0.05)},
		["mountAngle"] = {["picatinny_small"] = Angle(0.9, 0.0, 0),["picatinny"] = Angle(-0.05, 0.45, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["noblock"] = true,
	},
	grip = {
		["mount"] = Vector(2.4 + 9.3 - 6, -1 + 1.05, 0.03),
		["mountType"] = "picatinny"
	},
}

SWEP.StartAtt = {"ironsight1"}

SWEP.CustomShell = "762x51"

SWEP.ScrappersSlot = "Primary"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 50
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 50
SWEP.Primary.Sound = {"weapons/tfa_ins2/m1garand/garand_fp.wav", 65, 90, 100}
SWEP.SupressedSound = {"m14/m14_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/ak74/handling/ak74_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.056
SWEP.ReloadTime = 5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/akp/ak47/ak47_magout.wav",
	"none",
	"weapons/tfa_ins2/akp/ak47/ak47_magin.wav",
	"weapons/tfa_ins2/akp/aks74u/aks_boltback.wav",
	"weapons/tfa_ins2/akp/aks74u/aks_boltrelease.wav",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "muzzleflash_SR25"

SWEP.LocalMuzzlePos = Vector(21.1,0.6,2.25)
SWEP.LocalMuzzleAng = Angle(-0.0,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.HoldType = "rpg"

SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.Penetration = 26.8
SWEP.Spray = {}
for i = 1, 20 do
	SWEP.Spray[i] = Angle(-0.03 - math.cos(i) * 0.01, math.cos(i * i) * 0.03, 0) * 0.5
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/sig_mcx_spear_.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/arc9_eft_spear.png"

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70

SWEP.Ergonomics = 0.95
SWEP.WorldPos = Vector(5, -0.8, -1.1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0, -2, 27.85)
SWEP.attAng = Angle(0, 0.0, 0)
SWEP.lengthSub = 25
SWEP.handsAng = Angle(1, -1.5, 0)
SWEP.DistSound = "m16a4/m16a4_dist.wav"

SWEP.weight = 3.5

SWEP.RHPos = Vector(3,-6,3.5)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(15,1,-3.3)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.ShootAnimMul = 3

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(45,Vector(0 ,0 ,-1.23*self.shooanim ),false)
	end
end

function SWEP:ModelCreated(model)
	self:GetWM():ManipulateBoneScale(44, vecPochtiZero)
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1,7,-3),
	Vector(-7,15,-15),
	Vector(-7,15,-15),
	Vector(-1,7,-3),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	"fastreload",
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,2),
	Vector(8,1,2),
	Vector(8,2.5,-2),
	Vector(7,2.5,-2),
	Vector(6,2.5,-2),
	Vector(3,2.5,-2),
	Vector(3,2.5,-1),
	Vector(0,4,-1),
	"reloadend",
	Vector(0,5,0),
	Vector(-2,2,1),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-80,0,110),
	Angle(-20,0,110),
	Angle(-30,0,110),
	Angle(-20,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-20,0,45),
	Angle(-2,0,-3),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(20,-10,-20),
	Angle(20,0,-20),
	Angle(20,0,-20),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 0}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,15,-17),
	Angle(-14,14,-22),
	Angle(-10,15,-24),
	Angle(12,14,-23),
	Angle(11,15,-20),
	Angle(12,14,-19),
	Angle(11,14,-20),
	Angle(7,17,-22),
	Angle(0,14,-21),
	Angle(0,15,-22),
	Angle(0,24,-23),
	Angle(0,25,-22),
	Angle(-15,24,-25),
	Angle(-15,25,-23),
	Angle(5,0,2),
	Angle(0,0,0),
}

SWEP.InspectAnimLH = {
	Vector(0,0,0)
}
SWEP.InspectAnimLHAng = {
	Angle(0,0,0)
}
SWEP.InspectAnimRH = {
	Vector(0,0,0)
}
SWEP.InspectAnimRHAng = {
	Angle(0,0,0)
}
SWEP.InspectAnimWepAng = {
	Angle(0,0,0),
	Angle(15,15,15),
	Angle(15,15,24),
	Angle(15,15,24),
	Angle(15,15,24),
	Angle(15,7,24),
	Angle(10,3,-5),
	Angle(2,3,-15),
	Angle(0,4,-22),
	Angle(0,3,-45),
	Angle(0,3,-45),
	Angle(0,-2,-2),
	Angle(0,0,0)
}
