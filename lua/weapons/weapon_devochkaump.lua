SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "HK UMP45"
SWEP.Author = "Heckler & Koch"
SWEP.Instructions = "Submachine gun chambered in .45 ACP\n\nRate of fire 700 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_smg_ump45.mdl"
SWEP.WorldModelFake = "models/weapons/arc_eft_ump/eft_ump/models/c_eft_ump.mdl"

SWEP.FakePos = Vector(-7, 3.7, 7.85)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0,-0.15,0.3)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.OpenBolt = false
SWEP.FakeScale = 1.0
SWEP.FakeEjectBrassATT = "2"
SWEP.attAng = Angle(0, 0, 90)
SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(2,10,2)
SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.32] = "weapons/ump45/ump45_magrelease.wav",
	[0.35] = "weapons/ump45/ump45_magout.wav",
	[0.4] = "universal/uni_crawl_r_04.wav",
	[0.5] = "universal/uni_ads_in_06.wav",
	[0.9] = "weapons/ump45/ump45_magin.wav",
}
SWEP.FakeEmptyReloadSounds = {
	[0.23] = "weapons/ump45/ump45_magrelease.wav",
	[0.25] = "weapons/ump45/ump45_magout.wav",
	[0.35] = "universal/uni_crawl_r_04.wav",
	[0.7] = "weapons/ump45/ump45_magin.wav",
	[1.0] = "universal/uni_ads_in_06.wav",
	[0.9] = "weapons/ump45/ump45_boltback.wav",
	[0.95] = "weapons/ump45/ump45_boltrelease.wav",
}

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_15.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,-1,0)
SWEP.lmagang2 = Angle(0,0,-20)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70
SWEP.FakeMagDropBone = "b_wpn_mag"

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}
if CLIENT then
	SWEP.FakeReloadEvents = {
	}
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/newernewer/Jena_45.png")
SWEP.IconOverride = "entities/zcity/weapon_devochkaump.png"

SWEP.LocalMuzzlePos = Vector(18.3,0.075,3.5)
SWEP.LocalMuzzleAng = Angle(0,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weight = 2.5
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "9x19"
SWEP.EjectPos = Vector(3.9,16.2,-4.5)
SWEP.EjectAng = Angle(-35,-90,0)
SWEP.WorldPos = Vector(1, -1.8, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = ".45 ACP"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 23
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 20
SWEP.animposmul = 1
SWEP.Primary.Sound = {"homigrad/weapons/pistols/p228-1.wav", 75, 120, 130}
SWEP.Primary.Wait = 0.085
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.5,0.2,-0.2), {}},
		["mount"] = Vector(-0.6,0.63,-0.25),
	},
	sight = {
		["mount"] = { picatinny = Vector(-11, 2.4, -0.27)},
		["mountType"] = {"picatinny"},
		["empty"] = {
			"empty",
		},
	},
	grip = {
		["mount"] = Vector(12.5, 0.45, -0.3),
		["mountType"] = "picatinny"
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.15), {}},

		["mount"] = {["picatinny_small"] = Vector(10.7, 0.05, -0.05)},
		["mountAngle"] = {["picatinny_small"] = Angle(0.95, 0, 0)},
		["mountType"] = {"picatinny_small"},
		["noblock"] = true,
	}
}

SWEP.ReloadTime = 4
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/vectorsmg/magout.wav",
	"none",
	"none",
	"pwb2/weapons/vectorsmg/magin.wav",
	"none",
	"weapons/tfa_ins2/mp7/boltback.wav",
	"pwb2/weapons/vectorsmg/boltrelease.wav",
	"none",
	"none",
	"none",
	"none"
}
SWEP.ReloadSound = "weapons/ar2/ar2_reload.wav"
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.0527, 6.1075)
SWEP.RHandPos = Vector(-2, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(2.5, 7.5, -5.5)
SWEP.holsteredAng = Angle(210, 0, 170)
SWEP.Spray = {}
SWEP.randmul = 0.3

for i = 1, 30 do
	SWEP.Spray[i] = Angle(0, math.cos(i * i) * 0.04, 0) * 0.5
end

SWEP.Ergonomics = 1.1
SWEP.ShootAnimMul = 2

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("fire",0.08,nil,false)
	end
end

SWEP.Penetration = 7
SWEP.lengthSub = 31
SWEP.handsAng = Angle(0, 1, 0)
SWEP.DistSound = "mp5k/mp5k_dist.wav"

SWEP.RHPos = Vector(3,-6,4)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(13,-2,-3.5)
SWEP.LHAng = Angle(-40,0,-90)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,-5,-4),
	Vector(-15,5,-7),
	Vector(-15,5,-15),
	Vector(0,-5,-4),
	Vector(0,-5,-4),
	Vector(0,0,0),
	"fastreload",
	Vector(2,2,0),
	Vector(2,2,0),
	Vector(2,2,0),
	Vector(-4,2,0),
	Vector(0,0,0),
	"reloadend",
	Vector(0,0,0)
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 5, 5, 0, 0, 0, 0, 0, 0}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(-35,0,0),
	Angle(-55,0,0),
	Angle(-75,0,0),
	Angle(-75,0,0),
	Angle(-75,0,0),
	Angle(-25,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(0,25,25),
	Angle(5,25,25),
	Angle(-5,25,25),
	Angle(0,0,-15),
	Angle(0,0,-25),
	Angle(-25,0,-25),
	Angle(-15,0,-15),
	Angle(0,0,0)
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
