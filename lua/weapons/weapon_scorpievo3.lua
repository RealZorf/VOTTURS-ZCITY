SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "CZ Scorpion Evo 3"
SWEP.Author = "Česká zbrojovka Uherský Brod"
SWEP.Instructions = "Submachine gun chambered in 9x19 mm\n\nRate of fire 1150 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/pwb2/weapons/w_p90.mdl"
SWEP.WorldModelFake = "models/weapons/tfa_ins2/c_scorpion_evo.mdl"

SWEP.FakePos = Vector(-22, 2.5, 10)
SWEP.FakeAng = Angle(1.0, 0.5, 0)
SWEP.AttachmentPos = Vector(5.5, 0.2, 0.45)
SWEP.AttachmentAng = Angle(0, 0, 0)
SWEP.FakeAttachment = "1"
SWEP.FakeEjectBrassATT = "2"

SWEP.CanEpicRun = true
SWEP.EpicRunPos = Vector(2, 5, 2)
SWEP.FakeReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.35] = "weapons/tfa_ins2/krissv/mp5k_magout.wav",

	[0.65] = "weapons/universal/uni_crawl_l_02.wav",
	[0.8] = "weapons/tfa_ins2/krissv/mp5k_magin.wav",
	[0.94] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.2] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/tfa_ins2/krissv/mp5k_magout.wav",

	[0.65] = "weapons/universal/uni_crawl_l_02.wav",
	[0.6] = "weapons/tfa_ins2/krissv/mp5k_magin.wav",
	[0.75] = "weapons/universal/uni_crawl_l_04.wav",
	[0.85] = "weapons/ump45/ump45_boltback.wav",
	[0.92] = "weapons/tfa_ins2/mp5a4/mp5k_boltrelease.wav",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_15.mdl"

SWEP.lmagpos = Vector(0, 0, 0)
SWEP.lmagang = Angle(0, 0, 0)
SWEP.lmagpos2 = Vector(0, -1.1, 3.5)
SWEP.lmagang2 = Angle(0, 0, -17)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 60
SWEP.FakeMagDropBone = 73

SWEP.FakeReloadEvents = {
}

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reload_empty",
}

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_ins2_sc_evo")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_scorpievo3.png"

SWEP.weight = 2
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "9x19"

SWEP.dwr_customIsSuppressed = true
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 25
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 15
SWEP.animposmul = 2
SWEP.Primary.Sound = {"mp5k/mp5k_tp.wav", 75, 120, 130}
SWEP.SupressedSound = {"mp5k/mp5k_suppressed_tp.wav", 55, 90, 100}
SWEP.Primary.Wait = 0.052
SWEP.ReloadTime = 4.5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/tmp/clipout.wav",
	"none",
	"none",
	"pwb/weapons/tmp/clipin.wav",
	"none",
	"none",
	"weapons/tfa_ins2/mp7/boltback.wav",
	"none",
	"weapons/tfa_ins2/mp7/boltrelease.wav",
	"none",
	"none",
	"none",
	"none"
}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.4911, 8.4015)
SWEP.RHandPos = Vector(-14, -1, 3)
SWEP.LHandPos = false
SWEP.Spray = {}
for i = 1, 30 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.02, math.cos(i * 8) * 0.02, 0) * 0.1
end

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.8,0,-0.2), {}},
		["mount"] = Vector(-1.6,0.5,0.1),
	},
	sight = {
		["mount"] = { ironsight = Vector(-17.5, 2.35, 0.05), picatinny = Vector(-15.8, 2.35, 0.1)},
		["mountAngle"] = { ironsight = Angle(0, 0, 0.0), picatinny = Angle(0, 0, 0.00)},
		["mountType"] = {"picatinny", "ironsight"},
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.15), {}},

		["mount"] = {["picatinny_small"] = Vector(9, -0.1, -0.05),["picatinny"] = Vector(8.4,1.35,0.05)},
		["mountAngle"] = {["picatinny_small"] = Angle(1.03, 0.0, 0),["picatinny"] = Angle(0.05, 0.45, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["noblock"] = true,
	}
}
SWEP.StartAtt = {"ironsight1"}

SWEP.LocalMuzzlePos = Vector(4.1, 0.55, 5.200)
SWEP.LocalMuzzleAng = Angle(1.25, 0.4, 0)
SWEP.WeaponEyeAngles = Angle(-1.5, -0.5, 0)
SWEP.Ergonomics = 1
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.OpenBolt = false
SWEP.Penetration = 7
SWEP.WorldPos = Vector(13.7, -0.5, 2.5)
SWEP.WorldAng = Angle(2, 0.7, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-4.5, -0.5, -0.5)
SWEP.attAng = Angle(-0.03, -0.3, 0)
SWEP.lengthSub = 10
SWEP.SetSupressor = false
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-2.5, 9, -8)
SWEP.holsteredAng = Angle(210, -5, 180)
SWEP.handsAng = Angle(-10, 5, 0)
SWEP.RHPos = Vector(5.8, -5.5, 3.5)
SWEP.RHAng = Angle(0, 5, 90)
SWEP.LHPos = Vector(7.5, -1, -3.5)
SWEP.LHAng = Angle(-40, 10, -90)
SWEP.ShootAnimMul = 1

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,self.ReloadSlideOffset)
		wep:ManipulateBonePosition(52,Vector(0 ,12.25*self.shooanim ,0 ),false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0)
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0)
}
SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 5, 5, 0, 0, 0, 0, 0, 0}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,2,4),
	Vector(0,0,5),
	Vector(-5,-3,9),
	Vector(-15,-15,2),
	Vector(-15,-15,2),
	Vector(-2,1,8),
	Vector(0,0,4),
	Vector(0,0,4),
	Vector(0,0,4),
	"fastreload",
	Vector(-4,1,-3),
	Vector(-8,1,-3),
	Vector(-8,1,-3),
	Vector(-4,4,-1),
	"reloadend",
	"reloadend"
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-25,25,-44),
	Angle(-15,25,-45),
	Angle(-25,25,-45),
	Angle(-35,26,-44),
	Angle(-35,25,-45),
	Angle(-25,25,-44),
	Angle(-25,25,-44),
	Angle(-45,45,-55),
	Angle(-35,45,-55),
	Angle(-25,25,-44),
	Angle(0,0,0)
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
