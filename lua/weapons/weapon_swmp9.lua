SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "S&W M&P9"
SWEP.Author = "Smith & Wesson"
SWEP.Instructions = "The Smith & Wesson Military & Police is a short-recoil operated, locked breech semi-automatic pistol designed in 2005 for use by police departments and military forces. This version is M&P9 chambered in 9x19 mm"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/bnw_eder22/w_eder22.mdl"
SWEP.WorldModelFake = "models/sentry/weapons/c_mp9.mdl"
SWEP.FakePos = Vector(-17, 2.5, 2.7)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"

SWEP.FakeEjectBrassATT = "2"

SWEP.FakeVPShouldUseHand = true

SWEP.stupidgun = false

SWEP.CantFireFromCollision = true

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reloadempty",
}

SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.3] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",

	[0.39] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.6] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.65] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.3] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",

	[0.39] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.55] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.6] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.85] = "zcitysnd/sound/weapons/m9/handling/m9_boltrelease.wav",
}
SWEP.lmagpos = Vector(0,0,-0.0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(-1.2,0,0.0)
SWEP.lmagang2 = Angle(-90,-30,-90)
SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"

if CLIENT then
	local vector_full = Vector(1, 1, 1)
	SWEP.FakeReloadEvents = {
		[0.3] = function( self )
			hg.CreateMag( self, Vector(5,10,10) )
			self:GetWM():ManipulateBoneScale(51, vector_origin)
			self:GetWM():ManipulateBoneScale(50, vector_origin)
		end,
		[0.40] = function( self )
			self:GetWM():ManipulateBoneScale(51, vector_full)
			self:GetWM():ManipulateBoneScale(50, vector_full)
		end,
	}
end

SWEP.FakeMagDropBone = "30rndassaultclip"

SWEP.WepSelectIcon2 = Material("vgui/entities/tfa_mp_9_pro_v2")
SWEP.IconOverride = "vgui/entities/tfa_mp_9_pro_v2"
SWEP.WepSelectIcon2box = true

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
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Force = 22
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 4.2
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
SWEP.ZoomPos = Vector(0, 0.2109, 1.414)
SWEP.RHandPos = Vector(-4, 0, -3)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.03, -0.03, 0), Angle(-0.05, 0.03, 0)}
SWEP.Ergonomics = 1.15
SWEP.Penetration = 7

SWEP.punchmul = 1.5
SWEP.punchspeed = 3.5

SWEP.WorldPos = Vector(2.9, -1.2, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, -0, 6.5)
SWEP.attAng = Angle(0, -0.2, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, 1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(3.0,0,0), {}},
		["mount"] = Vector(-1.31,1.6,0),
	},
	underbarrel = {
		["mount"] = Vector(11.8, -0.22, -1),
		["mountAngle"] = Angle(0, -0.8, 90),
		["mountType"] = "picatinny_small"
	},
}

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 2.5
SWEP.SightSlideOffset = 1.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(49,Vector(-1*self.shooanim  ,0  ,-0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

SWEP.LocalMuzzlePos = Vector(4.5,0.25,0.65)
SWEP.LocalMuzzleAng = Angle(0.3,0.25,0)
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
