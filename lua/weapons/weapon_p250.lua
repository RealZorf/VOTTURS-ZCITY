SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "P250"
SWEP.Author = "SIG Sauer"
SWEP.Instructions = "Pistol chambered in 9x19 mm Parabellum"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pist_fiveseven.mdl"
SWEP.WorldModelFake = "models/weapons/sobakapol/v_p250.mdl"
SWEP.FakePos = Vector(-15.5, 3, 2.95)
SWEP.FakeAng = Angle(2.5, -0.5, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"
SWEP.FakeAttachment = "1"

SWEP.FakeVPShouldUseHand = true

SWEP.CantFireFromCollision = false

SWEP.AnimList = {
	["idle"] = "item_extend",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.FakeReloadSounds = {
	[0.2] = "weapons/universal/uni_crawl_l_03.wav",
	[0.4] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",
	[0.6] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.75] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.9] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.30] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",
	[0.45] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.55] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.85] = "zcitysnd/sound/weapons/m9/handling/m9_boltrelease.wav",
}

SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/joshzemlinsky/weapons/sof3_beretta_px4_mag.mdl"
SWEP.lmagpos = Vector(0,0,-0.0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,2.5,-2.2)
SWEP.lmagang2 = Angle(0,0,30)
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
		[0.35] = function( self, timeMul )
			if self:Clip1() < 1 then
				local ent = hg.CreateMag( self, Vector(-5,20,0),"11111", true )
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(250,0,0))
				end
				self:GetWM():ManipulateBoneScale(64, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(65, vecPochtiZero)
			end
		end,
		[0.4] = function( self, timeMul )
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

SWEP.FakeMagDropBone = 64
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 50

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/Petyx_250_Rublei.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/arc9_eft_p226r.png"

SWEP.CustomShell = "9x19"

SWEP.weight = 1

SWEP.ScrappersSlot = "Secondary"

SWEP.weaponInvCategory = 2
SWEP.ShellEject = "EjectBrass_9mm"
SWEP.Primary.ClipSize = 17
SWEP.Primary.DefaultClip = 17
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 22
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/hndg_glock17/glock_fire_01.wav", 75, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 55, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Force = 22
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 3.8
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/fnp45/clipout.wav",
	"none",
	"none",
	"none",
	"pwb/weapons/fnp45/clipin.wav",
	"pwb/weapons/fnp45/sliderelease.wav",
	"none",
	"none",
	"none",
	"none"
}
SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.ZoomPos = Vector(0, -0.1417, 1.8985)
SWEP.RHandPos = Vector(-4, 0, -3)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.03, -0.03, 0), Angle(-0.05, 0.03, 0)}
SWEP.Ergonomics = 1.2
SWEP.Penetration = 7

SWEP.punchmul = 1.5
SWEP.punchspeed = 3
SWEP.WorldPos = Vector(2.9, -1.2, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-7.2, 1.2, 6.5)
SWEP.attAng = Angle(1, -0, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, 1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.6,0.25,-0.4), {}},
		["mount"] = Vector(-0.685,0.4,0.02),
	},
	underbarrel = {
		[1] = {"laser5", Vector(0,0.2,0.35), {}},

		["mount"] = Vector(12.45, -0.2, -2.25),
		["mountAngle"] = Angle(-0.6, 0.03, 180),
		["mountType"] = "picatinny_small"
	},
}

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 3
SWEP.SightSlideOffset = 1.2

function SWEP:ModelCreated(model)
	model:ManipulateBoneAngles(27,Angle(0 ,4 ,-180 ),false)
	model:ManipulateBoneAngles(28,Angle(25 ,25 ,-35 ),false)
	model:ManipulateBoneAngles(29,Angle(0 ,25 ,0 ),false)
	model:ManipulateBoneAngles(46,Angle(0 ,0 ,-180 ),false)
	model:ManipulateBoneAngles(47,Angle(-20 ,20 ,0 ),false)
	model:ManipulateBoneAngles(48,Angle(0 ,50 ,0 ),false)
	model:ManipulateBoneScale(66, vector_origin)
	model:ManipulateBoneScale(67, vector_origin)
end

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(68,Vector(0 ,1.05*self.shooanim ,0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

SWEP.LocalMuzzlePos = Vector(2.2,-0.1,1.4)
SWEP.LocalMuzzleAng = Angle(0.2,0.48,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(-3,-1,-5),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-2,-1,-3),
	"fastreload",
	Vector(0,0,0),
	"reloadend",
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(30,-10,0),
	Angle(60,-20,0),
	Angle(70,-40,0),
	Angle(90,-30,0),
	Angle(40,-20,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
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
	Vector(-2,0,0),
	Vector(-1,0,0),
	Vector(0,0,0)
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
	Angle(0,0,0),
	Angle(15,2,20),
	Angle(15,2,20),
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(5,15,15),
	Angle(-5,21,14),
	Angle(-5,21,14),
	Angle(5,20,13),
	Angle(5,22,13),
	Angle(1,22,13),
	Angle(1,21,13),
	Angle(2,22,12),
	Angle(-5,21,16),
	Angle(-5,22,14),
	Angle(-4,23,13),
	Angle(7,22,8),
	Angle(7,12,3),
	Angle(2,6,1),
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
	Angle(6,0,5),
	Angle(15,0,14),
	Angle(16,0,16),
	Angle(4,0,12),
	Angle(-6,0,-2),
	Angle(-15,7,-15),
	Angle(-16,18,-35),
	Angle(-17,17,-42),
	Angle(-18,16,-44),
	Angle(-14,10,-46),
	Angle(-2,2,-4),
	Angle(0,0,0)
}
