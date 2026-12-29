SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "SIG Sauer MMG 338"
SWEP.Author = "SIG Sauer"
SWEP.Instructions = "The SIG Sauer MMG 338, formerly known as the SIG Sauer MG 338 is a medium machine gun chambered in .338 Norma Magnum.\n\nRate of fire 600 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Primary.ClipSize = 100
SWEP.Primary.DefaultClip = 100
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = ".338 Norma Magnum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 165
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 50
SWEP.Primary.Sound = {"homigrad/weapons/rifle/loud_awp3.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/fnfal/handling/fnfal_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.SupressedSound = {"homigrad/weapons/rifle/m4a1-1.wav", 65, 90, 100}
SWEP.Primary.Wait = 0.095
SWEP.ReloadTime = 15

SWEP.FakeEjectBrassATT = "2"
SWEP.FakeBodyGroups = "00000200010"
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/pkm/pkm_coverup.wav",
	"none",
	"none",
	"pwb2/weapons/pkm/pkm_boxout.wav",
	"none",
	"pwb2/weapons/pkm/pkm_boxin.wav",
	"none",
	"none",
	"pwb2/weapons/pkm/pkm_coverdown.wav",
	"none",
	"none",
	"none",
	"none"
}

local function UpdateVisualBullets(mdl,count)
	for i = 1, 12 do
		local boneid = 145 - i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("shoot1",0.4,nil,false)
		UpdateVisualBullets(self:GetWM(),self:Clip1())
	end
	local owner = self:GetOwner()
	if ( SERVER or self:IsLocal2() ) and owner:OnGround() then
		if IsValid(owner) and owner:IsPlayer() then
			owner:SetVelocity(owner:GetVelocity() - owner:GetVelocity()/0.45)
		end
	end
	SlipWeapon(self, bullet)
end

SWEP.CanSuicide = false

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/cod2019/c_lmg_raal.mdl"

SWEP.FakeAttachment = "1"
SWEP.FakePos = Vector(-6.5, 4.2, 7.8)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.RestPosition = Vector(13, 2, 3)
SWEP.AttachmentPos = Vector(1,0,0)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload_short",
	["reload_empty"] = "reload"
}

SWEP.GunCamPos = Vector(6,-17,-4)
SWEP.GunCamAng = Angle(190,0,-90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.16] = "weapons/m249/m249_shoulder.wav",

	[0.22] = "weapons/arccw_ur/ak/presscheck_1.ogg",
	[0.3] = "weapons/m249/m249_beltremove.wav",
	[0.37] = "arccw_uc/common/movement-rifle-04.ogg",
	[0.42] = "arccw_uc/common/movement-rifle-03.ogg",
	[0.5] = "weapons/m249/m249_magout.wav",
	[0.6] = "weapons/m249/m249_shoulder.wav",
	[0.72] = "weapons/m249/m249_magin.wav",
	[0.8] = "weapons/m249/m249_beltpullout.wav",
	[0.85] = "weapons/m249/m249_fetchmag.wav",
	[0.97] = "weapons/arccw_ur/ak/presscheck_2.ogg",
	[1.05] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/m249/m249_shoulder.wav",
	[0.25] = "weapons/m249/m249_boltback.wav",
	[0.3] = "weapons/m249/m249_boltrelease.wav",

	[0.4] = "weapons/arccw_ur/ak/presscheck_1.ogg",
	[0.45] = "arccw_uc/common/movement-rifle-04.ogg",
	[0.50] = "arccw_uc/common/movement-rifle-03.ogg",
	[0.6] = "weapons/m249/m249_magout.wav",
	[0.73] = "weapons/m249/m249_shoulder.wav",
	[0.75] = "weapons/m249/m249_magin.wav",
	[0.8] = "weapons/m249/m249_beltpullout.wav",
	[0.85] = "weapons/m249/m249_fetchmag.wav",
	[1] = "weapons/arccw_ur/ak/presscheck_2.ogg",
	[1.1] = "weapons/m249/m249_shoulder.wav"
}

local vector_full = Vector(1,1,1)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.15] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():SetBodygroup(6,1)
			else
				self:GetWM():ManipulateBoneScale(170, vector_origin)
			end
		end,
		[0.6] = function( self, timeMul )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(0,0,-20), nil, true )
				self:GetWM():SetBodygroup(1,1)
			else
				self:GetWM():ManipulateBoneScale(170, vector_full)
				UpdateVisualBullets(self:GetWM(),40)
			end
		end,
		[0.67] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():SetBodygroup(1,0)
				UpdateVisualBullets(self:GetWM(),40)
				self:GetWM():SetBodygroup(6,0)
			end
		end,
	}
end
SWEP.FakeMagDropBone = 132
SWEP.MagModel = "models/weapons/cod2019/mags/w_lmg_raal_mag.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,0,-2.2)
SWEP.lmagang2 = Angle(0,90,0)
SWEP.ScrappersSlot = "Primary"
SWEP.weight = 6.5

SWEP.ShockMultiplier = 1

SWEP.CustomShell = ".338Lapua"
SWEP.CustomSecShell = "m60len"

SWEP.WepSelectIcon2 = Material("vgui/spawnicons/icon_cac_weapon_lm_slima")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/spawnicons/icon_cac_weapon_lm_slima"

SWEP.weaponInvCategory = 1
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 1.5096, 6.7337)
SWEP.RHandPos = Vector(4, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.ShellEject = "EjectBrass_762Nato"
SWEP.Spray = {}
for i = 1, 100 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.04, math.cos(i * i) * 0.05, 0) * 5
end

SWEP.LocalMuzzlePos = Vector(38.5,1.28,3.7)
SWEP.LocalMuzzleAng = Angle(0.1,-0.2,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "muzzleflash_m79"
SWEP.ShootAnimMul = 5

SWEP.Ergonomics = 0.7
SWEP.OpenBolt = true
SWEP.Penetration = 32.5
SWEP.WorldPos = Vector(-1, -0.5, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(-0.00, -0.0, 0)
SWEP.AimHands = Vector(0, 1, -3.5)
SWEP.lengthSub = 15
SWEP.DistSound = "weapons/tfa_ins2/sks/sks_dist.wav"
SWEP.bipodAvailable = true
SWEP.bipodsub = 15

SWEP.RecoilMul = 0.55

SWEP.SupressedSound = {"weapons/tfa_ins2/g36a1/g36a1_suppressed_fp.wav", 65, 90, 100}

SWEP.availableAttachments = {
	sight = {
		["mount"] = {picatinny = Vector(-29, 2.2, 0.0), ironsight = Vector(-33.5, 2.22, 0.00)},
		["mountType"] = {"picatinny", "ironsight"},
	},
	barrel = {
		[1] = {"supressorsako", Vector(1, -0.1, -0.00), {}},
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.35), {}},

		["mount"] = {["picatinny_small"] = Vector(-5.8, 0.15, -2.3),["picatinny"] = Vector(-0.9,1.2,0.0)},
		["mountAngle"] = {["picatinny_small"] = Angle(-0.75, -0.1, 180),["picatinny"] = Angle(0.15, 0.3, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["noblock"] = true,
	},
	grip = {
		["mount"] = Vector(-3.6,-1.25,-0.0),
		["mountType"] = "picatinny"
	},
}
SWEP.StartAtt = {"ironsight1"}

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(2.5, 11, -6)
SWEP.holsteredAng = Angle(210, 0, 170)
SWEP.RHPos = Vector(4,-7,4)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(9,-4,-5)
SWEP.LHAng = Angle(-10,10,-120)
function SWEP:ModelCreated(model)
	self:GetWM():ManipulateBoneScale(145, vector_origin)
	model:SetBodyGroups(self.FakeBodyGroups)
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(5,-2,7),
	Vector(7,-2,4),
	Vector(-5,-5,1),
	Vector(-5,-5,1),
	Vector(-15,-5,1),
	Vector(-5,-2,15),
	Vector(-5,-5,1),
	Vector(7,-2,4),
	Vector(5,-2,7),
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(45,0,-90),
	Angle(45,0,-90),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(10,0,0),
	Angle(10,0,0),
	Angle(0,15,0),
	Angle(15,15,0),
	Angle(-15,-15,0),
	Angle(-15,-5,0),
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
