SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "F90 MBR"
SWEP.Author = "Lithgow Arms"
SWEP.Instructions = "The F90 Modular Bullpup Rifle is an export-focused, highly modular evolution of the 5.56x45mm F90 assault rifle tailored with NATO-standard interoperability.\n\nRate of fire 740 rounds per minute"
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/zcity/w_hk416.mdl"
SWEP.WorldModelFake = "models/weapons/sobakapol/v_fff90.mdl"

SWEP.FakePos = Vector(-4, 2.82, 5)
SWEP.FakeAng = Angle(3.85, -0.95, 0)
SWEP.AttachmentPos = Vector(5,3.2,-22.05)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"

SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(0,11,1)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeReloadSounds = {
	[0.27] = "weapons/tfa_ins2_sr25_eft/m14_magrelease.wav",
	[0.3] = "weapons/tfa_ins2_sr25_eft/m14_magout.wav",
	[0.8] = "weapons/tfa_ins2_sr25_eft/m14_magin.wav",
	[0.9] = "weapons/tfa_ins2_sr25_eft/m16_hit.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.23] = "weapons/tfa_ins2_sr25_eft/m14_magrelease.wav",
	[0.25] = "weapons/arccw_ud/m16/magout_empty.ogg",
	[0.27] = "weapons/tfa_ins2_sr25_eft/m14_magrelease.wav",
	[0.65] = "weapons/tfa_ins2_sr25_eft/m14_magin.wav",
	[0.9] = "weapons/tfa_ins2_sr25_eft/m14_boltrelease.wav",
}
SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_stanag_fn_mk16_std_556x45_30.mdl"

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(-0,-1.1,0.5)
SWEP.lmagang2 = Angle(-0,0,0)
local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.27] = function( self, timeMul )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(0,7,0), nil, true )
				self:GetWM():ManipulateBoneScale(64, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(65, vecPochtiZero)
			end
		end,
		[0.35] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(64, vector_full)
				self:GetWM():ManipulateBoneScale(65, vector_full)
			end
		end,
	}
end
SWEP.AnimList = {
	["idle"] = "idle_raw",
	["reload"] = "reload",
	["reload_empty"] = "reload2",
}
SWEP.NoIdleLoop = true

SWEP.WepSelectIcon2 = Material("vgui/hud/weapon_f90ron.png")
SWEP.IconOverride = "entities/zcity/weapon_f90ron.png"

SWEP.CustomShell = "556x45"

SWEP.ShockMultiplier = 3
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"

SWEP.weight = 3
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.56x45 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 50
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 50

SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/mil_m16a4/m16_fire_01.wav", 75, 90, 100, 2}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/mk18/handling/mk18_empty.wav", 75, 105, 110, CHAN_WEAPON, 2}
SWEP.DistSound = "zcitysnd/sound/weapons/mk18/mk18_dist.wav"
SWEP.Primary.Wait = 0.072

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor2", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(0.5,0,-0.2), {}},
		["mount"] = Vector(-3.7,0.43,0.2),
	},
	sight = {
		["mount"] = { ironsight = Vector(-18.9, 1.55, 0.01), picatinny = Vector(-16.89, 1.5, 0.05)},
		["mountType"] = {"picatinny", "ironsight"},
		["empty"] = {
			"empty",
		},
	},
	grip = {
		["mount"] = Vector(8.5, 0.1, 0.01),
		["mountType"] = "picatinny"
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.3,0.15), {}},

		["mount"] = {["picatinny_small"] = Vector(2.8, -0.7, 0.38),["picatinny"] = Vector(7.05,0.55,0.05)},
		["mountAngle"] = {["picatinny_small"] = Angle(0.95, -0.1, 0),["picatinny"] = Angle(0, 0.33, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["noblock"] = true,
	}
}

SWEP.ReloadTime = 5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/m4a1/ru-556 clip out 1.wav",
	"none",
	"none",
	"pwb2/weapons/m4a1/ru-556 clip in 2.wav",
	"none",
	"none",
	"pwb2/weapons/m4a1/ru-556 bolt back.wav",
	"pwb2/weapons/m4a1/ru-556 bolt forward.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.FakeMagDropBone = "tag_mag_01"

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.2604, 5.3181)
SWEP.RHPos = Vector(2,-7,3.5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(12.5,2.2,-4)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.WorldPos = Vector(-2, -1.5, -2)
SWEP.WorldAng = Angle(0, 0, 0)
function SWEP:AnimationPost()
	self:BoneSet("l_finger0", Vector(0, 0, 0), Angle(-5, -11, 40))
	self:BoneSet("l_finger02", Vector(0, 0, 0), Angle(0, 15, 0))
end

SWEP.LocalMuzzlePos = Vector(24.2,-0.2,2.4)
SWEP.LocalMuzzleAng = Angle(0,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0.002)
SWEP.attPos = Vector(-3, -22.03, -3.2)
SWEP.attAng = Angle(0, 0, 90)
SWEP.StartAtt = {"ironsight1"}

SWEP.Ergonomics = 1.09
SWEP.holsteredPos = Vector(3, 6.5, -2.5)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.UseCustomWorldModel = true

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(66,Vector(0 ,2.2*self.shooanim ,0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

function SWEP:ModelCreated(model)
	model:ManipulateBoneAngles(27,Angle(0 ,4 ,-180 ),false)
	model:ManipulateBoneAngles(28,Angle(25 ,25 ,-35 ),false)
	model:ManipulateBoneAngles(29,Angle(0 ,50 ,0 ),false)
	model:ManipulateBoneAngles(46,Angle(0 ,0 ,-180 ),false)
	model:ManipulateBoneAngles(47,Angle(0 ,30 ,0 ),false)
	model:ManipulateBoneAngles(48,Angle(0 ,60 ,0 ),false)
end
SWEP.RecoilMul = 0.8

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-2,1,-6),
	Vector(-2,2,-6),
	Vector(-2,2,-6),
	Vector(2,7,-10),
	Vector(-15,5,-25),
	Vector(-15,15,-25),
	Vector(-5,15,-25),
	Vector(-2,4,-6),
	Vector(-2,2,-6),
	Vector(-2,2,-6),
	Vector(0,0,0),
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
	"fastreload",
	Vector(-3,1,-3),
	Vector(-3,2,-3),
	Vector(-3,3,-3),
	Vector(-9,3,-3),
	Vector(-9,3,-3),
	Vector(0,3,-3),
	"reloadend",
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-60,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,25,-15),
	Angle(-15,25,-25),
	Angle(5,28,-25),
	Angle(5,25,-25),
	Angle(1,24,-22),
	Angle(2,25,-21),
	Angle(-5,24,-22),
	Angle(1,25,-21),
	Angle(0,24,-22),
	Angle(1,25,-32),
	Angle(-5,24,-25),
	Angle(0,25,-26),
	Angle(0,0,2),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 4, 0, 0, 0, 0}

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
