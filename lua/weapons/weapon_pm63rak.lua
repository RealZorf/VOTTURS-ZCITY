SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "PM-63 RAK"
SWEP.Author = "FB Radom"
SWEP.Instructions = "The PM-63 RAK is a Polish 9x18mm Makarov submachine gun, designed by Piotr Wilniewczyc in cooperation with Tadeusz Bednarski, Grzegorz Czubak and Marian Wakalski.\n\nRate of fire 650 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/tfa_ins2/w_uzi.mdl"
SWEP.WorldModelFake = "models/weapons/arccw/v_amp63_bocw.mdl"
SWEP.FakePos = Vector(-16.5, 2.5, 6.5)
SWEP.FakeAng = Angle(0, 0, 2.5)
SWEP.FakeAttachment = "1"
SWEP.FakeEjectBrassATT = "2"
SWEP.AttachmentPos = Vector(0,0,-0.2)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/makarov/makarov_fp.wav", 75, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/makarov/makarov_suppressed_fp.wav", 65, 90, 100}
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40
SWEP.punchmul = 1
SWEP.IsPistol = true
SWEP.podkid = 0.09
SWEP.PistolKinda = true
SWEP.punchspeed = 5
SWEP.FakeReloadSounds = {
	[0.25] = "weapons/universal/uni_crawl_l_03.wav",
	[0.4] = "weapons/m9/m9_magout.wav",

	[0.60] = "weapons/universal/uni_crawl_l_02.wav",
	[0.75] = "weapons/m9/m9_magin.wav",
	[0.8] = "weapons/m9/m9_maghit.wav",
	[0.94] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",

	[0.80] = "weapons/universal/uni_crawl_l_02.wav",
	[0.30] = "weapons/m9/m9_magout.wav",
	[0.6] = "weapons/m9/m9_magin.wav",
	[0.65] = "weapons/m9/m9_maghit.wav",
	[0.45] = "weapons/universal/uni_crawl_l_05.wav",
	[0.9] = "weapons/m9/m9_boltback.wav",
	[1.02] = "weapons/universal/uni_crawl_l_04.wav",
}

if CLIENT then
	SWEP.FakeReloadEvents = {
	}
end

SWEP.FakeMagDropBone = 74
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_15.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,-1,0)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.WepSelectIcon2 = Material("vgui/spawnicons/icon_cac_weapon_pi_t9fullauto")
SWEP.IconOverride = "vgui/spawnicons/icon_cac_weapon_pi_t9fullauto"
SWEP.weight = 1.1
SWEP.ScrappersSlot = "Secondary"
SWEP.weaponInvCategory = 2
SWEP.CustomShell = "9x18"
SWEP.Primary.ClipSize = 15
SWEP.Primary.DefaultClip = 15
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "9x18 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 8
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 20
SWEP.CanEpicRun = true
SWEP.EpicRunPos = Vector(-1,3,5)
SWEP.animposmul = 0.8
SWEP.Primary.Wait = 0.09
SWEP.ReloadTime = 4
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.25,-0.2,-0.0), {}},
		["mount"] = Vector(-0.45,0.6,-0.0),
	},
}
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/uzi/clipout.wav",
	"none",
	"none",
	"pwb/weapons/uzi/clipin.wav",
	"none",
	"none",
	"weapons/tfa_ins2/mp7/boltback.wav",
	"pwb2/weapons/vectorsmg/boltrelease.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.2439, 5.0758)
SWEP.RHandPos = Vector(-15, 0, 3)
SWEP.LHandPos = false
SWEP.Spray = {}
for i = 1, 15 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.01, math.cos(i * 5) * 0.01, 0) * 0.1
end

SWEP.LocalMuzzlePos = Vector(6,0.2,4.2)
SWEP.LocalMuzzleAng = Angle(-0.35,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Ergonomics = 1.05
SWEP.OpenBolt = true
SWEP.Penetration = 4
SWEP.WorldPos = Vector(3, -1.2, -1.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0.0, -0.0)
SWEP.attAng = Angle(0, 0, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "zcitysnd/sound/weapons/makarov/makarov_dist.wav"
SWEP.AnimShootMul = 0.5
SWEP.AnimShootHandMul = 0.01

SWEP.holsteredBone = "ValveBiped.Bip01_Pelvis"
SWEP.holsteredPos = Vector(-4, 0, 0)
SWEP.holsteredAng = Angle(200, 100, 180)
SWEP.shouldntDrawHolstered = true

SWEP.RHPos = Vector(10,-6.5,3.5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8,-0.1,-3.5)
SWEP.LHAng = Angle(-110,-90,-90)
function SWEP:AnimHoldPost(model)
	self:BoneSet("l_finger0", Vector(0, 0, 0), Angle(10, -12, 0))
end
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(99,Vector(0.9*self.shooanim ,0 ,0 ),false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,5,-5),
	Vector(-4,10,-5),
	Vector(-15,15,-25),
	Vector(-4,10,-5),
	Vector(0,5,-5),
	"fastreload",
	Vector(-1,-5,4),
	Vector(-1,-5,-5),
	Vector(-3,0,0),
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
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
	Angle(0,0,45),
	Angle(15,0,45),
	Angle(0,5,45),
	Angle(0,2,42),
	Angle(-5,0,15),
	Angle(10,0,-15),
	Angle(-15,0,-10),
	Angle(5,0,-0),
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
