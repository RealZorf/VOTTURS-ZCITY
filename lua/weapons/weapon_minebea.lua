SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "PM-9"
SWEP.Author = "Minebea Co."
SWEP.Instructions = "Submachine gun chambered in 9x19 mm\n\nRate of fire 1100 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_smg_mp5.mdl"
SWEP.WorldModelFake = "models/weapons/v_ins_pm9.mdl"

SWEP.FakePos = Vector(-9.0, 3, 5.0)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(1,-0.0,-0.0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.CanEpicRun = true
SWEP.EpicRunPos = Vector(2,10,7)
SWEP.FakeReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.4] = "weapons/ump45/ump45_magout.wav",

	[0.65] = "weapons/universal/uni_crawl_l_02.wav",
	[0.8] = "weapons/ump45/ump45_magin.wav",
	[0.94] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/ump45/ump45_magout.wav",

	[0.42] = "weapons/universal/uni_crawl_l_02.wav",
	[0.62] = "weapons/ump45/ump45_magin.wav",
	[0.72] = "weapons/universal/uni_crawl_l_05.wav",
	[0.83] = "weapons/ump45/ump45_boltback.wav",
	[0.92] = "weapons/mp5k/mp5k_boltrelease.wav",
	[1.02] = "weapons/universal/uni_crawl_l_04.wav",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_15.mdl"
local vector_full = Vector(1,1,1)
SWEP.lmagpos2 = Vector(0,-1,0)
SWEP.lmagang2 = Angle(0,0,-10)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 60
SWEP.FakeMagDropBone = 3

SWEP.FakeReloadEvents = {
	[0.2] = function( self, timeMul )
		if CLIENT and self:Clip1() < 1 then
		end
	end,
	[0.35] = function( self )
		if CLIENT and self:Clip1() < 1 then
			hg.CreateMag( self, Vector(0,35,0) )
			self:GetWM():ManipulateBoneScale(3, vector_origin)
		end
	end,
	[0.45] = function( self )
		if CLIENT and self:Clip1() < 1 then
			self:GetWM():SetBodygroup(1,0)
			self:GetWM():ManipulateBoneScale(3, vector_full)
		end
	end,
}

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reload_empty",
}

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_ins2_pm9")
SWEP.IconOverride = "entities/zcity/weapon_minebea.png"

SWEP.CustomShell = "9x19"

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(4, 9, 0)
SWEP.holsteredAng = Angle(210, -5, 180)
SWEP.LocalMuzzlePos = Vector(14.328,0.45,2.3)
SWEP.LocalMuzzleAng = Angle(-0.55,-0.026,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weight = 2.5
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.ShellEject = "EjectBrass_9mm"
SWEP.Primary.ClipSize = 32
SWEP.Primary.DefaultClip = 32
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 20
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 20
SWEP.animposmul = 2
SWEP.Primary.Sound = {"sounds_zcity/uzi/close.wav", 75, 120, 130}
SWEP.Primary.Wait = 0.044

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.4,0.3,0), {}},
		["mount"] = Vector(-4.1,0.4,0.02),
	},
	sight = {
		["mount"] = Vector(-13, 1.2, 0.06),
		["mountType"] = "picatinny",
		["empty"] = {"empty", {}},
		["removehuy"] = {},
	},
}

SWEP.ReloadTime = 4.5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/mp7/magout.wav",
	"none",
	"none",
	"weapons/tfa_ins2/mp7/magin.wav",
	"none",
	"weapons/tfa_ins2/mp7/boltback.wav",
	"weapons/tfa_ins2/mp7/boltrelease.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.3922, 3.8596)
SWEP.RHandPos = Vector(1, -1, 0)
SWEP.LHandPos = false
SWEP.Spray = {}
for i = 1, 32 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.01, math.cos(i * 8) * 0.01, 0) * 0.6
end

SWEP.Ergonomics = 1.15
SWEP.Penetration = 7
SWEP.WorldPos = Vector(-3, 0, -2.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.lengthSub = 25
SWEP.OpenBolt = true
SWEP.handsAng = Angle(-15, 9, 0)
SWEP.DistSound = "mp5k/mp5k_dist.wav"

SWEP.RHPos = Vector(8,-7,3)
SWEP.RHAng = Angle(-5,4,90)
SWEP.LHPos = Vector(9,-0.5,-3.3)
SWEP.LHAng = Angle(-40,15,-100)
SWEP.ShootAnimMul = 1.6

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(2,Vector(-0.8*self.shooanim ,0 ,0 ),false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0)
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0)
}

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
	Vector(0,0,2),
	"fastreload",
	Vector(-5,2,-1),
	Vector(-12,1,-3),
	Vector(-10,1,-3),
	Vector(-5,4,-1),
	"reloadend",
	"reloadend"
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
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
	Angle(-15,15,-24),
	Angle(0,0,0)
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 5, 5, 0, 0, 0, 0, 0, 0}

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
	Angle(15,0,5),
	Angle(15,0,14),
	Angle(15,0,14),
	Angle(15,0,15),
	Angle(15,0,16),
	Angle(12,0,5),
	Angle(2,0,-15),
	Angle(0,0,-45),
	Angle(0,0,-45),
	Angle(0,0,-45),
	Angle(0,0,-45),
	Angle(5,15,-65),
	Angle(5,15,-65),
	Angle(4,15,-65),
	Angle(0,0,0)
}
