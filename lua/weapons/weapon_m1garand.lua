SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Mk 2 Mod 1"
SWEP.Author = "Springfield Armory"
SWEP.Instructions = "The M1 Garand or M1 rifle is a semi-automatic rifle that was the service rifle of the U.S. Army and U.S. Marine Corps. during World War II and the Korean War. The Mk 2 Mod 1 is a M1 Garand variant, rechambered for 7.62x51mm NATO."
SWEP.Category = "Weapons - Sniper Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_snip_g3sg1.mdl"
SWEP.WorldModelFake = "models/weapons/comradebear/ww2/c_garand.mdl"

SWEP.FakePos = Vector(-9,3.4, 6.1)
SWEP.FakeAng = Angle(-0.0, -0.0, 0)
SWEP.FakeScale = 0.9
SWEP.AttachmentPos = Vector(3.8,2.1,-27.8)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "muzzle"
SWEP.FakeBodyGroups = "0000000"
SWEP.ZoomPos = Vector(0, 0.7383, 4.8979)
SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.25] = "weapons/tfa_ins2/m1garand/handling/garand_magrelease.wav",
	[0.35] = "weapons/tfa_ins2/m1garand/handling/garand_magout.wav",
	[0.36] = "weapons/tfa_ins2/m1garand/handling/garand_ping_01.wav",
	[0.43] = "weapons/tfa_ins2/m1garand/handling/garand_fetchmag.wav",

	[0.65] = "weapons/tfa_ins2/m1garand/handling/garand_magin.wav",
	[0.75] = "weapons/tfa_ins2/m1garand/handling/garand_maghit.wav",
	[0.8] = "weapons/tfa_ins2/m1garand/handling/garand_boltrelease.wav",
	[0.87] = "weapons/universal/uni_crawl_l_03.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "weapons/tfa_ins2/m1garand/handling/garand_fetchmag.wav",

	[0.5] = "weapons/tfa_ins2/m1garand/handling/garand_magin.wav",
	[0.65] = "weapons/tfa_ins2/m1garand/handling/garand_maghit.wav",
	[0.7] = "weapons/tfa_ins2/m1garand/handling/garand_boltrelease.wav",

	[0.85] = "weapons/universal/uni_crawl_l_01.wav",
}

SWEP.MagModel = "models/weapons/comradebear/ww2/clip_garand_empty.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,0.0,0)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 50

SWEP.FakeMagDropBone = 118

SWEP.AnimsEvents = {
	["iron_idle_empty"] = {
		[0.0] = function(self)
			self:AttachAnim()
			self:GetWM():ManipulateBoneScale(118, vector_origin)
			for i = 128, 135 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end
	},
	["iron_fire_last"] = {
		[0.0] = function(self)
			self:EmitSound("weapons/tfa_ins2/m1garand/handling/garand_ping_03.wav",105)
		end,
		[0.09] = function(self)
			hg.CreateMag( self, Vector(0,-30,40) )
			for i = 128, 135 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
			self:GetWM():ManipulateBoneScale(118, vector_origin)
		end,
	},
}

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "base_reloadfull",
	["unload"] = "iron_idle_empty",
	["reload_empty"] = "base_reloadempty",
}

SWEP.UnloadAnimTime = 1
local vector_full = Vector(1,1,1)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.35] = function( self )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(118, vector_full)
				for i = 128, 135 do
					self:GetWM():ManipulateBoneScale(i, vector_full)
				end
			end
		end,
		[0.36] = function( self )
			if self:Clip1() >= 1 then
				hg.CreateMag( self, Vector(0,-30,40) )
				self:RejectShell(self.ShellEject)
				for i = 128, 135 do
					self:GetWM():ManipulateBoneScale(i, vector_origin)
				end
				self:GetWM():ManipulateBoneScale(118, vector_origin)
			end
		end,
		[0.55] = function( self )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(118, vector_full)
				for i = 128, 135 do
					self:GetWM():ManipulateBoneScale(i, vector_full)
				end
			end
		end,
	}
end

SWEP.FakeVPShouldUseHand = false

SWEP.BurstNum = 0

function SWEP:ThinkAdd()
	if self:GetWM() and not isbool(self:GetWM()) then
		if self:Clip1() < 1 then
			self.ReloadTime = 4.5
		else
			self.ReloadTime = 8.5
		end
	end
end

function SWEP:OwnerChanged()
	self.BaseClass.OwnerChanged(self)
	if !IsValid(self:GetWM()) then return end

	self:PlayAnim( self:Clip1() < 1 and "iron_idle_empty" or "idle",10,nil,nil,nil,true)
end

SWEP.weaponInvCategory = 1
SWEP.CustomEjectAngle = Angle(0, 0, 90)
SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 8
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "7.62x51 mm"
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor7", Vector(-0.4, -0.1, 0), {}},
	},
	sight = {
		["mount"] = {stg44mount = Vector(-18, -0.5, 1.5)},
		["mountType"] = {"stg44mount"},
		["mountAngle"] = Angle(0,0,90),
		["empty"] = {
			"empty",
		},
	},
}

SWEP.CustomShell = "762x51"

SWEP.ScrappersSlot = "Primary"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 65
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 65
SWEP.Primary.Sound = {"weapons/tfa_ins2/m1garand/garand_fp.wav", 75, 120, 140}
SWEP.SupressedSound = {"homigrad/weapons/rifle/m4a1-1.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/ak74/handling/ak74_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.11
SWEP.ReloadTime = 5
SWEP.OpenBolt = true

SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/akp/ak47/ak47_magout.wav",
	"none",
	"weapons/tfa_ins2/akp/ak47/ak47_magin.wav",
	"weapons/tfa_ins2/akp/aks74u/aks_boltback.wav",
	"weapons/tfa_ins2/akp/aks74u/aks_boltrelease.wav",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "muzzleflash_SR25"

SWEP.LocalMuzzlePos = Vector(28.3,0.75,4.15)
SWEP.LocalMuzzleAng = Angle(-0.55,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.HoldType = "rpg"

SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.Penetration = 15
SWEP.Spray = {}
for i = 1, 8 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.02, math.cos(i * i) * 0.01, 0) * 0.2
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/eddd/Garantus.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_m1garand.png"

SWEP.Ergonomics = 1.0
SWEP.WorldPos = Vector(5, -0.8, -1.1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-3, -2.1, 27.8)
SWEP.attAng = Angle(0, 0.0, 0)
SWEP.lengthSub = 25
SWEP.handsAng = Angle(1, -1.5, 0)
SWEP.DistSound = "weapons/m14/m14_dist.wav"
function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) and isstring(self.FakeBodyGroups) then
		self:GetWM():SetSkin(2)
		self:GetWM():SetBodyGroups(self.FakeBodyGroups)
		self:GetWM():ManipulateBoneScale(116, vector_origin)
		self:GetWM():ManipulateBoneScale(117, vector_origin)
		self:GetWM():ManipulateBoneScale(119, vector_origin)
	end
end
SWEP.RecoilMul = 0.8

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		if self:Clip1() < 2 then
			self:PlayAnim("iron_fire_last",0.8,nil,false)
		else
			self:PlayAnim("iron_fire_1",0.35,nil,false)
		end
	end
end

SWEP.weight = 4

SWEP.RHPos = Vector(3,-6,3.5)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(15,1,-3.3)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.ShootAnimMul = 3

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1,7,-3),
	Vector(-7,15,-15),
	Vector(-7,15,-15),
	Vector(-1,7,-3),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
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
	Vector(0,0,2),
	Vector(8,1,2),
	Vector(8,2.5,-2),
	Vector(7,2.5,-2),
	Vector(6,2.5,-2),
	Vector(3,2.5,-2),
	Vector(3,2.5,-1),
	Vector(0,4,-1),
	"reloadend",
	Vector(0,5,0),
	Vector(-2,2,1),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-80,0,110),
	Angle(-20,0,110),
	Angle(-30,0,110),
	Angle(-20,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-20,0,45),
	Angle(-2,0,-3),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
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
	Angle(20,-10,-20),
	Angle(20,0,-20),
	Angle(20,0,-20),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 0}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,15,-17),
	Angle(-14,14,-22),
	Angle(-10,15,-24),
	Angle(12,14,-23),
	Angle(11,15,-20),
	Angle(12,14,-19),
	Angle(11,14,-20),
	Angle(7,17,-22),
	Angle(0,14,-21),
	Angle(0,15,-22),
	Angle(0,24,-23),
	Angle(0,25,-22),
	Angle(-15,24,-25),
	Angle(-15,25,-23),
	Angle(5,0,2),
	Angle(0,0,0),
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
