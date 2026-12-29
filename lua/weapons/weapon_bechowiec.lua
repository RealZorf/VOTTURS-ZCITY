SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Bechowiec"
SWEP.Author = "Bataliony Chłopskie"
SWEP.Instructions = "Bechowiec was a Polish World War II 9x19 mm submachine gun developed and produced by the underground Bataliony Chłopskie resistance organisation. It was designed in 1943 by Henryk Strąpoć and was produced in underground facilities in the area of Ostrowiec Świętokrzyski. Its name was coined after the Bataliony Chłopskie organization members who were informally called bechowiec.\n\nRate of fire 650 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/pwb2/weapons/w_p90.mdl"
SWEP.WorldModelFake = "models/weapons/vm_ww2_bechowiec.mdl"

SWEP.FakePos = Vector(-18.5, 5.5, 2.3)
SWEP.FakeAng = Angle(0.0, 0.0, 0)
SWEP.AttachmentPos = Vector(5.5, 0.2, 0.45)
SWEP.AttachmentAng = Angle(0, 0, 0)
SWEP.CanEpicRun = true
SWEP.EpicRunPos = Vector(2, 5, 2)
SWEP.FakeAttachment = "1"
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.35] = "weapons/mp40/handling/mp40_magout.wav",

	[0.45] = "weapons/universal/uni_crawl_l_02.wav",
	[0.7] = "weapons/mp40/handling/mp40_magin.wav",
	[0.78] = "weapons/mp40/handling/mp40_maghit.wav",
	[0.94] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.20] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/mp40/handling/mp40_magout.wav",

	[0.4] = "weapons/universal/uni_crawl_l_02.wav",
	[0.6] = "weapons/mp40/handling/mp40_magin.wav",
	[0.79] = "weapons/universal/uni_crawl_l_05.wav",

	[0.81] = "weapons/tfa_ins2/cz805/boltback.wav",
	[0.86] = "weapons/tfa_ins2/mp7/boltrelease.wav",
	[1.02] = "weapons/universal/uni_crawl_l_04.wav",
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
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.WepSelectIcon2 = Material("vgui/inventory/c6781081fa25f0a3.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/ww2_bechowiec.png"

SWEP.weight = 1.9
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "9x19"

SWEP.Primary.ClipSize = 32
SWEP.Primary.DefaultClip = 32
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 25
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 15
SWEP.animposmul = 3
SWEP.Primary.Sound = {"mp5k/mp5k_tp.wav", 75, 120, 130}
SWEP.SupressedSound = {"mp5k/mp5k_suppressed_tp.wav", 55, 90, 100}
SWEP.Primary.Wait = 0.085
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
SWEP.ZoomPos = Vector(0, 1.2426, 8.2037)
SWEP.RHandPos = Vector(-14, -1, 3)
SWEP.LHandPos = false
SWEP.Spray = {}
for i = 1, 32 do
	SWEP.Spray[i] = Angle(-0.015 - math.cos(i) * 0.025, math.cos(i * 8) * 0.025, 0) * 2
end

SWEP.availableAttachments = {
}

SWEP.LocalMuzzlePos = Vector(6, 1.27, 7.57)
SWEP.LocalMuzzleAng = Angle(-0.0, -0.04, 0)
SWEP.WeaponEyeAngles = Angle(-1.5, -0.5, 0)
SWEP.Ergonomics = 1
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.Penetration = 7
SWEP.WorldPos = Vector(10.7, -0.5, 2.5)
SWEP.WorldAng = Angle(2, 0.7, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-5.5, -0.15, -0.5)
SWEP.attAng = Angle(-0.03, -0.3, 0)
SWEP.lengthSub = 10
SWEP.SetSupressor = false
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-1, 9, -10.5)
SWEP.holsteredAng = Angle(210, -5, 180)
SWEP.handsAng = Angle(-10, 5, 0)
SWEP.RHPos = Vector(5.8, -5.5, 3.5)
SWEP.RHAng = Angle(0, 5, 90)
SWEP.LHPos = Vector(7.5, -1, -3.5)
SWEP.LHAng = Angle(-40, 10, -90)
SWEP.ShootAnimMul = 2
SWEP.bigNoDrop = true
SWEP.PistolKinda = true
SWEP.podkid = 0.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,self.ReloadSlideOffset)
		wep:ManipulateBonePosition(97,Vector(-0.9*self.shooanim ,0 ,0 ),false)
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
