SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "MAUL"
SWEP.Author = "Metal Storm"
SWEP.Instructions = "The Multi-shot Accessory Underbarrel Launcher, or MAUL, is a combat shotgun chambered in 12 gauge designed by defunct Brisbane-based company Metal Storm."
SWEP.Category = "Weapons - Shotguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_m4a1.mdl"
SWEP.WorldModelFake = "models/weapons/ma85_aw/weapons/maul/viewmodel.mdl"

SWEP.FakePos = Vector(-19, 5.2, 10.9)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(37,-4.5,4.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "2"
SWEP.FakeBodyGroups = "0000000"

SWEP.FakeScale = 1

SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.4] = "weapons/barrett_m98b/m98b_clipout.wav",
	[0.8] = "weapons/barrett_m98b/m98b_clipin.wav",
	[0.95] = "weapons/universal/uni_crawl_l_05.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.33] = "weapons/barrett_m98b/m98b_clipout.wav",
	[0.7] = "weapons/barrett_m98b/m98b_boltforward.wav",
	[0.83] = "weapons/barrett_m98b/m98b_clipin.wav",
	[0.95] = "weapons/universal/uni_crawl_l_05.wav",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"
SWEP.FakeReloadEvents = {}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 40
SWEP.stupidgun = false

SWEP.AnimList = {
	["idle"] = "reg_idle",
	["reload"] = "reg_reload_quick",
	["reload_empty"] = "reg_reload_silencer",
}

SWEP.FakeVPShouldUseHand = false

SWEP.WepSelectIcon2 = Material("vgui/hud/weapon_maulshotgun.png")
SWEP.IconOverride = "entities/weapon_maulshotgun.png"

SWEP.addSprayMul = 1.1
SWEP.ScrappersSlot = "Primary"
SWEP.CustomShell = "12x70"
SWEP.weight = 1.6
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 5
SWEP.OpenBolt = true
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12/70 gauge"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 16
SWEP.Primary.Spread = Vector(0.013, 0.013, 0.013)
SWEP.Primary.Force = 12
SWEP.Primary.Sound = {"toz_shotgun/toz_fp.wav", 80, 70, 75}
SWEP.Primary.Wait = 0.2
SWEP.NumBullet = 8
SWEP.AnimShootMul = 3
SWEP.AnimShootHandMul = 10
SWEP.ReloadTime = 4.5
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

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 1.3547, 10.0165)
SWEP.RHandPos = Vector(-15, -2, 4)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.ShellEject = "ShotgunShellEject"
SWEP.ShellEject = false
SWEP.SprayRand = {Angle(-0.4, -0.6, 0), Angle(-0.6, 0.6, 0)}
SWEP.Ergonomics = 1
SWEP.Penetration = 7
SWEP.WorldPos = Vector(14, 0, 4.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-21, 4.9, 4.7)
SWEP.attAng = Angle(0.00, -0.0, 90)
SWEP.lengthSub = 20
SWEP.DistSound = "toz_shotgun/toz_dist.wav"
SWEP.SupressedSound = {"arccw_uc/common/12ga/fire-sup-01.ogg", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"weapons/arccw_ud/glock/dryfire.ogg", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Supressor = true
SWEP.SetSupressor = true
SWEP.NoMuzzleEffects = true

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-1.5, 9.8, -14)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.LocalMuzzlePos = Vector(6.7,1.4,8)
SWEP.LocalMuzzleAng = Angle(-0.1, 0.0, 0)
SWEP.WeaponEyeAngles = Angle(0, 0, 0)
SWEP.punchmul = 3
SWEP.punchspeed = 0.6

SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-10.8, 1.75, 0.42)},
	},
	grip = {
		["mount"] = { ["picatinny"] = Vector(9,0.35,0.53) },
		["mountType"] = {"picatinny"}
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.25,0.15), {}},

		["mount"] = {["picatinny_small"] = Vector(6.5, -0.18, 0.35)},
		["mountAngle"] = {["picatinny_small"] = Angle(0.9, 0.15, 0)},
		["mountType"] = {"picatinny_small"},
		["removehuy"] = {
			["picatinny"] = {
			},
			["picatinny_small"] = {
			}
		}
	},
}

SWEP.RHPos = Vector(3,-5.5,3.5)
SWEP.RHAng = Angle(0,-10,90)
SWEP.LHPos = Vector(16,-1,-3.5)
SWEP.LHAng = Angle(-110,-90,-90)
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
