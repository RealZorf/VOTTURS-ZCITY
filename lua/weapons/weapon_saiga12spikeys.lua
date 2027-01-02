SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Spike X1S"
SWEP.Author = "Center Balance Rifle Platform Systems"
SWEP.Instructions = "The Spike X1S is a bullpup conversion kit made by CBRPS designed for the 12/70 Saiga-12 shotgun series."
SWEP.Category = "Weapons - Shotguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_m4a1.mdl"
SWEP.WorldModelFake = "models/weapons/tfa_ins2/c_saiga_spike.mdl"

SWEP.FakePos = Vector(-19, 4, 10.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(37,-4.5,4.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "muzzle"
SWEP.FakeBodyGroups = "0000000"

SWEP.FakeScale = 0.95

SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.45] = "weapons/arccw_ur/ak/12ga/magout.ogg",
	[0.5] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.82] = "weapons/arccw_ur/ak/12ga/magin.ogg",
	[0.95] = "weapons/universal/uni_crawl_l_05.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.4] = "weapons/arccw_ur/ak/12ga/magout.ogg",
	[0.44] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.62] = "weapons/arccw_ur/ak/12ga/magin.ogg",
	[0.75] = "weapons/universal/uni_crawl_l_05.wav",

	[0.87] = "weapons/arccw_ur/ak/chback_308.ogg",
	[0.95] = "weapons/arccw_ur/ak/chamber_308.ogg",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"
SWEP.FakeReloadEvents = {}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 90
SWEP.stupidgun = false

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reloadempty",
}

SWEP.FakeVPShouldUseHand = false

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_ins2_saiga_spike")
SWEP.IconOverride = "entities/zcity/weapon_saiga12spikeys.png"

SWEP.addSprayMul = 0.8
SWEP.ScrappersSlot = "Primary"
SWEP.CustomShell = "12x70"
SWEP.weight = 3.5
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 5
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12/70 gauge"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 16
SWEP.Primary.Spread = Vector(0.009, 0.009, 0.009)
SWEP.Primary.Force = 12
SWEP.Primary.Sound = {"toz_shotgun/toz_fp.wav", 80, 70, 75}
SWEP.Primary.Wait = 0.19
SWEP.NumBullet = 8
SWEP.AnimShootMul = 3
SWEP.AnimShootHandMul = 10
SWEP.ReloadTime = 5.8
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/ak103/ak103_magout.wav",
	"weapons/tfa_ins2/ak103/ak103_magoutrattle.wav",
	"weapons/tfa_ins2/ak103/ak103_magin.wav",
	"weapons/tfa_ins2/ak103/ak103_boltback.wav",
	"weapons/tfa_ins2/ak103/ak103_boltrelease.wav",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "muzzleflash_M3"

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.969, 10.0825)
SWEP.RHandPos = Vector(-15, -2, 4)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.ShellEject = "ShotgunShellEject"
SWEP.SprayRand = {Angle(-0.1, -0.2, 0), Angle(-0.2, 0.2, 0)}
SWEP.Ergonomics = 0.87
SWEP.Penetration = 7
SWEP.WorldPos = Vector(14, 0, 4.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-37, 4.6, -4.5)
SWEP.attAng = Angle(0.0, -0.0, 0)
SWEP.lengthSub = 20
SWEP.DistSound = "toz_shotgun/toz_dist.wav"

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-3, 9, -11.5)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.LocalMuzzlePos = Vector(14,1,7)
SWEP.LocalMuzzleAng = Angle(0, 0.0, 0)
SWEP.WeaponEyeAngles = Angle(0, 0, 0)
SWEP.punchmul = 3
SWEP.punchspeed = 1

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor5", Vector(0,0,0), {}},
		["mount"] = Vector(-2.5,-0.1,0.0),
	},
	sight = {
		["mount"] = { ironsight = Vector(-23.5, 1.7, 0.0), picatinny = Vector(-21.9, 2, 0.00)},
		["mountType"] = {"picatinny", "ironsight"},
		["empty"] = {
			"empty",
		},
	},
	grip = {
		["mount"] = Vector(5.7, -0.35, 0.0),
		["mountType"] = "picatinny"
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.2), {}},

		["mount"] = {["picatinny_small"] = Vector(1.5, -0.05, 0.25),["picatinny"] = Vector(8.5,0.65,0.0)},
		["mountAngle"] = {["picatinny_small"] = Angle(0.92, 0.05, 0),["picatinny"] = Angle(-0.05, 0.5, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["noblock"] = true,
	}
}

SWEP.StartAtt = {"ironsight1"}

SWEP.RHPos = Vector(3,-5.5,3.5)
SWEP.RHAng = Angle(0,-10,90)
SWEP.LHPos = Vector(16,-1,-3.5)
SWEP.LHAng = Angle(-110,-90,-90)
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.shooanim = Lerp(FrameTime()*15,self.shooanim or 0,self.ReloadSlideOffset)
		vec[1] = 0
		vec[2] = 0
		vec[3] = -3*self.shooanim
		wep:ManipulateBonePosition(40,vec,false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,2,-5),
	Vector(0,2,-6),
	Vector(0,8,-5),
	Vector(-6,7,-6),
	Vector(-15,7,-15),
	Vector(-15,6,-15),
	Vector(-13,5,-5),
	Vector(-2,3,-5),
	Vector(0,3,-5),
	Vector(0,3,-5),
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
	"fastreload",
	Vector(0,0,1),
	Vector(8,1,2),
	Vector(9,2,-1),
	Vector(9,2,-2),
	Vector(8,2,-2),
	Vector(-1,3,1),
	Vector(-2,3,1),
	Vector(-5,3,1),
	"reloadend",
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-70,0,110),
	Angle(-50,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-60,0,95),
	Angle(0,0,60),
	Angle(0,0,30),
	Angle(0,0,10),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,15,-17),
	Angle(-14,14,-22),
	Angle(-10,15,-24),
	Angle(12,14,-23),
	Angle(11,15,-20),
	Angle(12,14,-19),
	Angle(11,14,-20),
	Angle(7,17,-9),
	Angle(0,24,-21),
	Angle(0,25,-22),
	Angle(0,24,-23),
	Angle(0,25,-22),
	Angle(-15,24,-25),
	Angle(-15,25,-23),
	Angle(5,0,2),
	Angle(0,0,0),
}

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
