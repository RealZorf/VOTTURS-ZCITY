SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "G36C"
SWEP.Author = "Heckler & Koch"
SWEP.Instructions = "The Heckler & Koch G36 is an assault rifle designed in the early 1990s by German weapons manufacturer Heckler & Koch. It is chambered in 5.56x45mm NATO, and replaced the heavier G3 battle rifle chambered in 7.62x51mm.\n\nRate of fire 750 rounds per minute"
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_m4a1.mdl"
SWEP.WorldModelFake = "models/weapons/sobakapol/v_g36c.mdl"

SWEP.FakePos = Vector(-7, 3, 6.9)
SWEP.FakeAng = Angle(2, -0.2, 0)
SWEP.AttachmentPos = Vector(5,3.2,-22.05)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"
SWEP.FakeAttachment = "1"

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(2,12,5)
SWEP.stupidgun = false

SWEP.FakeReloadSounds = {
	[0.42] = "weapons/galil/handling/galil_magrelease.wav",
	[0.45] = "weapons/tfa_ins2/g36a1/g36a1_magout.wav",
	[0.2] = "weapons/newakm/akmm_magout_rattle.wav",
	[0.6] = "weapons/tfa_ins2/g36a1/g36a1_magin.wav",
	[0.8] = "weapons/universal/uni_crawl_l_03.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.32] = "weapons/galil/handling/galil_magrelease.wav",
	[0.35] = "weapons/tfa_ins2/g36a1/g36a1_magout.wav",
	[0.45] = "weapons/newakm/akmm_magout_rattle.wav",
	[0.7] = "weapons/tfa_ins2/g36a1/g36a1_magin.wav",
	[0.8] = "weapons/m4a1/m4a1_boltarelease.wav",
}
SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_stanag_fn_mk16_std_556x45_30.mdl"

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(-0,-1.1,0.5)
SWEP.lmagang2 = Angle(0,0,0)
local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	local vector_full = Vector(1,1,1)
	local vecPochtiZero = Vector(0.01,0.01,0.01)
	SWEP.FakeReloadEvents = {
		[0.15] = function( self, timeMul )
			self:GetWM():ManipulateBoneScale(64, vector_full)
			self:GetWM():ManipulateBoneScale(65, vector_full)
			self:GetWM():ManipulateBoneScale(66, vecPochtiZero)
			self:GetWM():ManipulateBoneScale(67, vecPochtiZero)
		end,
		[0.3] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(66, vector_full)
				self:GetWM():ManipulateBoneScale(67, vector_full)
			end
		end,
		[0.39] = function( self, timeMul )
			if self:Clip1() < 1 then
				local ent = hg.CreateMag( self, Vector(20,50,-0), "333333", true )
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(0,650,0))
				end
				self:GetWM():ManipulateBoneScale(64, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(65, vecPochtiZero)
			end
		end,
		[0.5] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(64, vector_full)
				self:GetWM():ManipulateBoneScale(65, vector_full)
			end
		end,
		[0.9] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(64, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(65, vecPochtiZero)
			end
		end,
		[1.14] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(64, vector_full)
				self:GetWM():ManipulateBoneScale(65, vector_full)
			end
		end,
	}
end
SWEP.AnimList = {
	["idle"] = "idle_raw",
	["reload"] = "reload2",
	["reload_empty"] = "reload",
}

SWEP.WepSelectIcon2 = Material("vgui/inventory/weapon_g36c")
SWEP.IconOverride = "entities/zcity/weapon_g36cron.png"

SWEP.CustomShell = "556x45"

SWEP.ShockMultiplier = 3

SWEP.weight = 3
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.56x45 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 45
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 45

SWEP.Primary.Sound = {"weapons/tfa_ins2/g36a1/g36a1_fp.wav", 75, 90, 100, 2}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/mk18/handling/mk18_empty.wav", 75, 105, 110, CHAN_WEAPON, 2}
SWEP.DistSound = "zcitysnd/sound/weapons/mk18/mk18_dist.wav"
SWEP.Primary.Wait = 0.07

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor2", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(3,0,-0.2), {}},
		["mount"] = Vector(-3,0.45,0.2),
	},
	sight = {
		["mount"] = { picatinny = Vector(-16.5, 2.2, 0.03), ironsight = Vector(-12.8 - 4.5, 2.22 - 0.4, -0.0)},
		["mountAngle"] = { picatinny = Angle(0, 0, 0.00)},
		["mountType"] = {"picatinny", "ironsight"},
	},
	grip = {
		[1] = {"grip3", Vector(1,0,0), {}},
		["mount"] = Vector(6.5 + 9 - 6, -0.8 + 1, -0.0),
		["mountType"] = "picatinny"
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.35), {}},

		["mount"] = {["picatinny_small"] = Vector(9, -0.2, -2.2),["picatinny"] = Vector(12,0.8,0.1)},
		["mountAngle"] = {["picatinny_small"] = Angle(-0.92, -0.17, -180),["picatinny"] = Angle(0.0, 0.27, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["removehuy"] = {
			["picatinny"] = {
			},
			["picatinny_small"] = {
			}
		}
	}
}

SWEP.StartAtt = {"ironsight1"}

SWEP.ReloadTime = 4.3
SWEP.ReloadSoundes = {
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

SWEP.FakeMagDropBone = "tag_mag_01"

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.1285, 7.5314)
SWEP.RHPos = Vector(2,-7,3.5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(12.5,2.2,-4)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.holsteredPos = Vector(3, 8, -7)
SWEP.holsteredAng = Angle(210, 0, 170)
SWEP.WorldPos = Vector(4, -1.5, -0)
SWEP.WorldAng = Angle(0, 0, 0)
function SWEP:AnimationPost()
	self:BoneSet("l_finger0", Vector(0, 0, 0), Angle(-5, -11, 40))
	self:BoneSet("l_finger02", Vector(0, 0, 0), Angle(0, 15, 0))
end

SWEP.LocalMuzzlePos = Vector(18.5,-0.15,4.75)
SWEP.LocalMuzzleAng = Angle(-0.75,-0.28,0)
SWEP.WeaponEyeAngles = Angle(0,0,0.002)
SWEP.attPos = Vector(-4.5, -22.05, -3.2)
SWEP.attAng = Angle(0, 0, 90)
SWEP.Ergonomics = 1.05

SWEP.UseCustomWorldModel = true

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(68,Vector(0 ,1.8*self.shooanim ,0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

function SWEP:ModelCreated(model)
	model:ManipulateBoneAngles(27,Angle(0 ,4 ,-180 ),false)
	model:ManipulateBoneAngles(28,Angle(25 ,25 ,-35 ),false)
	model:ManipulateBoneAngles(29,Angle(0 ,25 ,0 ),false)
	model:ManipulateBoneAngles(46,Angle(0 ,0 ,-180 ),false)
	model:ManipulateBoneAngles(47,Angle(0 ,30 ,0 ),false)
	model:ManipulateBoneAngles(48,Angle(0 ,60 ,0 ),false)
	model:ManipulateBoneScale(66, vector_origin)
	model:ManipulateBoneScale(67, vector_origin)
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-2,1,-6),
	Vector(-2,2,-6),
	Vector(-2,2,-6),
	Vector(2,7,-10),
	Vector(-15,5,-25),
	Vector(-15,15,-25),
	Vector(-5,15,-25),
	Vector(-2,4,-6),
	Vector(-2,2,-6),
	Vector(-2,2,-6),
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
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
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
