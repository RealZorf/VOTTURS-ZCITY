SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "FN Five-seveN"
SWEP.Author = "FN Herstal"
SWEP.Instructions = "Pistol chambered in 5.7x28mm mm"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.WorldModelFake = "models/weapons/rtx/cs2_fiveseven/v_rtx_cs2fiveseven.mdl"
SWEP.FakePos = Vector(-18, 0.6, 5.8)
SWEP.FakeAng = Angle(0, 0.1, 20)
SWEP.AttachmentPos = Vector(0,0,-0.2)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"

SWEP.FakeVPShouldUseHand = true
SWEP.FakeEjectBrassATT = "1"
SWEP.AnimList = {
	["idle"] = "jog_out",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.NoIdleLoop = true

SWEP.FakeReloadSounds = {
	[0.33] = "weapons/m1911/m1911_magrelease.wav",
	[0.35] = "weapons/m1911/m1911_magout.wav",

	[0.2] = "weapons/universal/uni_pistol_holster.wav",
	[0.6] = "weapons/m1911/m1911_magin.wav",
	[0.8] = "weapons/universal/uni_crawl_l_02.wav",
	[0.65] = "weapons/m1911/m1911_maghit.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.27] = "weapons/m1911/m1911_magrelease.wav",
	[0.29] = "weapons/m1911/m1911_magout.wav",

	[0.37] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.41] = "weapons/universal/uni_crawl_l_05.wav",
	[0.5] = "weapons/m1911/m1911_magin.wav",
	[0.55] = "weapons/m1911/m1911_maghit.wav",
	[0.65] = "weapons/universal/uni_crawl_l_03.wav",
	[0.8] = "weapons/m1911/m1911_boltrelease.wav",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(1.5,0,0)
SWEP.lmagang2 = Angle(0,90,-17)
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	SWEP.FakeReloadEvents = {
		[0.32] = function( self )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(8,20,3) )
				self:GetWM():ManipulateBoneScale(125, vector_origin)
				self:GetWM():ManipulateBoneScale(126, vector_origin)
			end
		end,
		[0.35] = function( self )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(127, vector_full)
			end
		end,
		[0.29] = function( self )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(127, vector_full)
				self:GetWM():ManipulateBoneScale(125, vector_full)
				self:GetWM():ManipulateBoneScale(126, vector_full)
			end
		end,
		[0.85] = function( self )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(125, vector_origin)
				self:GetWM():ManipulateBoneScale(126, vector_origin)
			end
		end,
	}
end
local vector_full = Vector(1,1,1)
function SWEP:RevertMag()
	local wm = self:GetWM()
	if IsValid(wm) and wm:GetManipulateBoneScale(125):IsEqualTol(vector_origin, 0.1) then
		wm:ManipulateBoneScale(125, vector_full)
		wm:ManipulateBoneScale(126, vector_full)
		wm:ManipulateBoneScale(127, vector_origin)
	end
end

SWEP.FakeMagDropBone = "j_mag1"

SWEP.WepSelectIcon2 = Material("vgui/spawnicons/icon_cs2_fiveseven")
SWEP.IconOverride = "vgui/spawnicons/icon_cs2_fiveseven"

SWEP.CustomShell = "57x28"
SWEP.EjectPos = Vector(1,13.6,-4.2)
SWEP.EjectAng = Angle(-80,-75,0)
SWEP.weight = 1.5

SWEP.punchmul = 1.5
SWEP.punchspeed = 3

SWEP.ScrappersSlot = "Secondary"

SWEP.LocalMuzzlePos = Vector(1.25, 1.33, 1.75)
SWEP.LocalMuzzleAng = Angle(0.2,0.1,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "pcf_jack_mf_mrifle1"

SWEP.weaponInvCategory = 2
SWEP.ShellEject = "EjectBrass_57"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "5.7x28 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 32
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/m45/m45_fp.wav", 80, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}

SWEP.availableAttachments = {
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.0), {}},

		["mount"] = Vector(12.3, -0.0, 0.2),
		["mountAngle"] = Angle(1.1, -0.05, 0),
		["mountType"] = "picatinny_small"
	},
	barrel = {
		[1] = {"supressor6", Vector(1.2,0.7,0.2), {}},
		[2] = {"supressor8", Vector(0,0,0), {}},
		["mount"] = Vector(1.4,0.1,0.2),
	}
}

SWEP.Primary.Force = 25
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 3.5
SWEP.ReloadSoundes = {
	"none",
	"weapons/tfa_ins2/usp_tactical/magout.wav",
	"none",
	"none",
	"weapons/tfa_ins2/browninghp/magin.wav",
	"pwb/weapons/fnp45/sliderelease.wav",
	"none",
	"none",
	"none"
}
SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.ZoomPos = Vector(0, 1.2986, 2.4292)
SWEP.RHandPos = Vector(0, -0.5, -1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.03, -0.03, 0), Angle(-0.05, 0.03, 0)}
SWEP.Ergonomics = 1
SWEP.Penetration = 10
SWEP.WorldPos = Vector(4.9, -1.2, -2.2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0.0, -0.0, 0)
SWEP.attAng = Angle(0, 0, 90)
SWEP.lengthSub = 25
SWEP.DistSound = "mp5k/mp5k_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, 0)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 5
SWEP.SightSlideOffset = 1.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 2.2)
		wep:ManipulateBonePosition(118,Vector(-0.8*self.shooanim ,0 ,0 ),false)
	end
end
function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) then
		self:GetWM():ManipulateBoneScale(127, vector_origin)
	end
end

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
