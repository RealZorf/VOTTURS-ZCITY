SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Raider X P320"
SWEP.Author = "Flux Defense"
SWEP.Instructions = "The Flux Raider is a popular chassis system for the 9x19 pistol SIG Sauer P320 that adds an integrated brace or stock, extra magazine storage, and a forward grip shroud"
SWEP.Category = "Weapons - Carbines"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pist_glock18.mdl"
SWEP.WorldModelFake = "models/weapons/sobakapol/v_p320flux.mdl"

SWEP.FakePos = Vector(-16, 2.6, 2.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "muzzle"

SWEP.FakeEjectBrassATT = "shell_r"

SWEP.FakeVPShouldUseHand = true

SWEP.stupidgun = false

SWEP.CantFireFromCollision = false

SWEP.AnimList = {
	["idle"] = "helping_hand_extend",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.17] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.4] = "weapons/tfa_ins2/usp_tactical/magrelease.wav",
	[0.45] = "weapons/tfa_ins2/usp_tactical/magout.wav",

	[0.88] = "weapons/universal/uni_crawl_l_03.wav",
	[0.65] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.7] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.22] = "weapons/tfa_ins2/usp_tactical/magrelease.wav",
	[0.3] = "weapons/tfa_ins2/usp_tactical/magout.wav",

	[0.37] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.55] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.6] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.75] = "weapons/m45/m45_boltrelease.wav",
}
SWEP.lmagpos = Vector(0,0,-0.0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,2.5,-2.2)
SWEP.lmagang2 = Angle(0,0,33)
SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/joshzemlinsky/weapons/sof3_beretta_px4_mag.mdl"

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
			else
				hg.CreateMag( self, Vector(-5,3,-10), "333333", true )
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

SWEP.FakeMagDropBone = "tag_mag_01"

SWEP.WepSelectIcon2 = Material("vgui/hud/weapon_p320fluxchassis.png")
SWEP.IconOverride = "entities/weapon_p320fluxchassis.png"

SWEP.CustomShell = "9x19"

SWEP.weight = 1.5

SWEP.ScrappersSlot = "Secondary"

SWEP.weaponInvCategory = 1
SWEP.bigNoDrop = true
SWEP.ShellEject = "EjectBrass_9mm"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 25
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/hndg_glock17/glock_fire_01.wav", 75, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Force = 25
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 4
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
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.1582, 2.472)
SWEP.RHandPos = Vector(-4, 0, -3)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.015, -0.015, 0), Angle(-0.03, 0.015, 0)}
SWEP.Ergonomics = 1.15
SWEP.Penetration = 7

SWEP.punchmul = 1
SWEP.punchspeed = 6

SWEP.WorldPos = Vector(2.9, -1.2, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-7.5, -6.5, 1.2)
SWEP.attAng = Angle(1, -0, 90)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-0.5, 8, 4)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.shouldntDrawHolstered = false
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(4.2,0,0), {}},
		["mount"] = Vector(-1.2,0.37,0.02),
	},
	sight = {
		["mountType"] = {"picatinny","pistolmount"},
		["mount"] = {["picatinny"] = Vector(-9.5, 1.15, 0), ["pistolmount"] = Vector(-7.2, -0.3, 0.05)},
		["mountAngle"] = Angle(0,0,0),
	},
	underbarrel = {
		["mount"] = Vector(12.4, -1.08, 0.18),
		["mountAngle"] = Angle(1, -1.83, 0),
		["mountType"] = "picatinny_small"
	},
	grip = {
		["mount"] = Vector(16.4, -0.4, -0.0),
		["mountType"] = "picatinny"
	}
}

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 2
SWEP.SightSlideOffset = 1.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(70,Vector(0 ,1.25*self.shooanim ,0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

function SWEP:ModelCreated(model)
	model:ManipulateBoneAngles(27,Angle(0 ,0 ,-180 ),false)
	model:ManipulateBoneAngles(28,Angle(17 ,50 ,0 ),false)
	model:ManipulateBoneAngles(29,Angle(0 ,60 ,0 ),false)
	model:ManipulateBoneAngles(46,Angle(0 ,0 ,-180 ),false)
	model:ManipulateBoneAngles(47,Angle(0 ,30 ,0 ),false)
	model:ManipulateBoneAngles(48,Angle(0 ,60 ,0 ),false)
	model:ManipulateBoneScale(66, vector_origin)
	model:ManipulateBoneScale(67, vector_origin)
end

SWEP.LocalMuzzlePos = Vector(3,0.25,1)
SWEP.LocalMuzzleAng = Angle(-0.1,0.9,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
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
