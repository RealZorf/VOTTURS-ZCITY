SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "AR-10"
SWEP.Author = "ArmaLite"
SWEP.Instructions = "The ArmaLite AR-10 is the 7.62x51 predecessor of the AR-15. The original AR-10 design (modified and manufactured by the Dutch company Artillerie Inrichtingen) saw limited military use in several countries and a very small number of civilian sales.\n\nRate of fire 700 rounds per minute"
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_m4a1.mdl"

SWEP.WorldModelFake = "models/weapons/khrcw2/ar10.mdl"

SWEP.FakePos = Vector(-8, 2.5, 6.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(3.5,-0.2,-0.05)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.FakeEjectBrassATT = "2"
SWEP.FakeReloadSounds = {
	[0.27] = "weapons/m4a1/m4a1_magrelease.wav",
	[0.3] = "weapons/m4a1/m4a1_magout.wav",
	[0.8] = "weapons/m4a1/m4a1_magain.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.2] = "weapons/m4a1/m4a1_magrelease.wav",
	[0.3] = "weapons/m4a1/m4a1_magout.wav",
	[0.6] = "weapons/m4a1/m4a1_magain.wav",
	[0.66] = "weapons/m4a1/m4a1_hit.wav",
	[0.9] = "weapons/m14/m14_boltback.wav",
	[0.95] = "weapons/ak47/ak47_boltrelease.wav",
}
SWEP.MagModel = "models/kali/weapons/10rd m14 magazine.mdl"

SWEP.FakeMagDropBone = "mag"

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,-2,0)
SWEP.lmagang2 = Angle(0,0,-90)
local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.37] = function( self, timeMul )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(10,50,0), "111111")
				self:GetWM():ManipulateBoneScale(46, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(47, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(48, vecPochtiZero)
			end
		end,
		[0.45] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(46, vector_full)
				self:GetWM():ManipulateBoneScale(47, vector_full)
				self:GetWM():ManipulateBoneScale(48, vector_full)
			end
		end,
	}
end

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reloadretro",
	["reload_empty"] = "emptyreloadretro",
}

SWEP.ScrappersSlot = "Primary"
SWEP.WepSelectIcon2 = Material("vgui/inventory/ar10")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_ar10.png"
SWEP.weight = 3.5
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "762x51"

SWEP.AutomaticDraw = true
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.62x51 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Spread = 0
SWEP.Primary.Damage = 65
SWEP.Primary.Force = 65
SWEP.Primary.Sound = {"weapons/tfa_ins2/m1garand/garand_fp.wav", 65, 90, 100}
SWEP.SupressedSound = {"homigrad/weapons/rifle/m4a1-1.wav", 65, 90, 100}
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor7", Vector(-4.7, 0.22, -0.33), {}},
	},
}

SWEP.LocalMuzzlePos = Vector(29,-0.12,3.05)
SWEP.LocalMuzzleAng = Angle(-0.13,-0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "muzzleflash_SR25"

SWEP.ShockMultiplier = 2

SWEP.handsAng2 = Angle(-1, -0.5, 0)
SWEP.Primary.Wait = 0.085
SWEP.NumBullet = 1
SWEP.AnimShootMul = .8
SWEP.AnimShootHandMul = 11
SWEP.ReloadTime = 5.3
SWEP.ReloadSoundes = {
	"none",
	"none",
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
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.1384, 5.6164)
SWEP.RHandPos = Vector(-8, -2, 6)
SWEP.LHandPos = Vector(6, -3, 1)
SWEP.AimHands = Vector(-10, 1.8, -6.1)
SWEP.SprayRand = {Angle(-0.06, -0.06, 0), Angle(-0.07, 0.06, 0)}
SWEP.Ergonomics = 0.9
SWEP.Penetration = 15
SWEP.ZoomFOV = 20
SWEP.WorldPos = Vector(5, -1.2, -1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.handsAng = Angle(4, -2, 0)
SWEP.scopemat = Material("decals/scope.png")
SWEP.perekrestie = Material("decals/perekrestie8.png", "smooth")
SWEP.localScopePos = Vector(-21, 3.95, -0.2)
SWEP.scope_blackout = 400
SWEP.maxzoom = 3.5
SWEP.rot = 37
SWEP.FOVMin = 3.5
SWEP.FOVMax = 10
SWEP.huyRotate = 25
SWEP.FOVScoped = 40
SWEP.holsteredPos = Vector(5, 7.3, -5.5)
SWEP.addSprayMul = 1
SWEP.cameraShakeMul = 0.8

SWEP.ShootAnimMul = 5

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,self:Clip1() > 0 and 0 or 0)
		wep:ManipulateBonePosition(44,Vector(0 ,0 ,-1.25*self.shooanim ),false)
	end
end

SWEP.lengthSub = 15

SWEP.RHPos = Vector(2,-6.5,3.5)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(16,1.9,-3.2)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-2,2,-10),
	Vector(-2,2,-11),
	Vector(-2,3,-11),
	Vector(-2,7,-13),
	Vector(-8,15,-25),
	Vector(-15,5,-25),
	Vector(-5,5,-25),
	Vector(-2,4,-11),
	Vector(-2,2,-11),
	Vector(-2,2,-11),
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
	Angle(0,0,95),
	Angle(0,0,60),
	Angle(0,0,30),
	Angle(0,0,2),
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
