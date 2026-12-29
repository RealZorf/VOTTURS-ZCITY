SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "MP 34"
SWEP.Author = "Waffenfabrik Steyr"
SWEP.Instructions = "Submachine gun chambered in 9x19mm Parabellum\n\nRate of fire: 600 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/tfa_ins2/w_sterling.mdl"
SWEP.WorldModelFake = "models/weapons/comradebear/ww2/c_mp34.mdl"
SWEP.FakePos = Vector(-11,4.0, 7)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0, 0, 0)
SWEP.AttachmentAng = Angle(0, 0, 0)
SWEP.WepSelectIcon2 = Material("vgui/inventory/newernewer/BERAIDE.png")
SWEP.IconOverride = "vgui/inventory/newernewer/BERAIDE.png"
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(3.2,0.2,-0.25), {}},
		["mount"] = Vector(-0.45,0.40,0.03),
	}
}

SWEP.LocalMuzzlePos = Vector(17.5,1.2,3.5)
SWEP.LocalMuzzleAng = Angle(0.02,-0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reload_empty",
}
SWEP.RecoilMul = 0.95
SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(5, 12, 4)
SWEP.weight = 2.35
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "9x19"
SWEP.WorldPos = Vector(6, -0.8, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.Primary.ClipSize = 32
SWEP.Primary.DefaultClip = 32
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 25
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 15
SWEP.Primary.Sound = {"weapons/mp40/mp40_fp.wav", 75, 120, 130}
SWEP.Primary.Wait = 0.095

SWEP.ReloadTime = 4.7
SWEP.FakeReloadSounds = {
	[0.45] = "weapons/sterling/handling/sterling_magout.wav",
	[0.85] = "weapons/sterling/handling/sterling_magin.wav"
}
SWEP.FakeEmptyReloadSounds = {
	[0.65] = "weapons/sterling/handling/sterling_magout.wav",
	[0.95] = "weapons/sterling/handling/sterling_magin.wav",
	[0.27] = "weapons/rpg7/rpg7_endgrab.wav",
	[0.3] = "weapons/mp40/handling/mp40_boltback.wav",
}
SWEP.ReloadSound = "weapons/ar2/ar2_reload.wav"
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 1.18, 4.6573)
SWEP.RHandPos = Vector(-2, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.Spray = {}
for i = 1, 32 do
	SWEP.Spray[i] = Angle(-0.00 - math.cos(i) * 0.001, math.cos(i * i) * 0.001, 0) * 0.5
end

SWEP.Ergonomics = 1.05
SWEP.OpenBolt = true
SWEP.ShootAnimMul = 1

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(46,Vector(1.15*self.shooanim ,0 ,0 ),false)
	end
end

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 60

SWEP.Penetration = 7
SWEP.lengthSub = 31
SWEP.handsAng = Angle(0, 1, 0)
SWEP.DistSound = "mp5k/mp5k_dist.wav"

SWEP.RHPos = Vector(5,-6,4)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(10.5,-1.5,-4.5)
SWEP.LHAng = Angle(-10,0,-110)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-0.5,0,-2),
	Vector(-6,7,-4),
	Vector(-7,1,-7),
	Vector(-7,1,-7),
	Vector(-13,5,-2),
	Vector(-0.5,0,-2),
	Vector(-0.5,0,-2),
	Vector(-0.5,0,-2),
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
	Vector(0,0,-1),
	Vector(5,1,-2),
	Vector(6,3,-2),
	Vector(6,3,-2),
	Vector(5,3,-2),
	Vector(3,3,-2),
	Vector(3,3,-2),
	Vector(0,4,-1),
	"reloadend",
	Vector(0,5,0),
	Vector(-2,2,1),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0)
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
	Angle(20,-10,-60),
	Angle(20,0,-60),
	Angle(20,0,-60),
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,15,17),
	Angle(-14,14,22),
	Angle(-10,15,24),
	Angle(12,14,23),
	Angle(11,15,20),
	Angle(12,14,19),
	Angle(11,14,20),
	Angle(7,9,21),
	Angle(0,14,-21),
	Angle(0,15,-22),
	Angle(0,18,-23),
	Angle(0,25,-22),
	Angle(-12,24,-25),
	Angle(-15,25,-23),
	-Angle(5,2,2),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 4.5, 0, 0, 0, 0}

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
