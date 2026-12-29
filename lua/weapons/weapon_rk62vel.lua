SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "RK 62"
SWEP.Author = "Valmet"
SWEP.Instructions = "The RK 62, officially 7.62 RK 62 and commercially M62, is an 7.62x39 mm assault rifle manufactured by Valmet and Sako. It is the standard issue infantry weapon of the Finnish Defence Forces."
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/fml/rifle/c_rk62.mdl"

SWEP.FakePos = Vector(-11, 3.7, 5.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(3,3,-26.8)
SWEP.AttachmentAng = Angle(0,-1.5,0)
SWEP.FakeAttachment = "1"
SWEP.FakeBodyGroups = "00000"

SWEP.FakeEjectBrassATT = "2"
SWEP.EjectAng = Angle(-180,0,0)
SWEP.FakeViewBobBone = "CAM_Homefield"

SWEP.FakeReloadSounds = {
	[0.35] = "weapons/newakm/akmm_magout.wav",
	[0.45] = "weapons/newakm/akmm_magout_rattle.wav",
	[0.85] = "weapons/newakm/akmm_magin.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.5] = "weapons/newakm/akmm_magout.wav",
	[0.6] = "weapons/newakm/akmm_magout_rattle.wav",
	[0.9] = "weapons/newakm/akmm_magin.wav",
	[0.4] = "weapons/galil/handling/galil_boltback.wav",
	[0.95] = "weapons/galil/handling/galil_boltrelease.wav",
}

SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_ak_magpul_pmag_30_ak_akm_gen_m3_762x39_30.mdl"

local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.55] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(42, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(43, vecPochtiZero)
			end
		end,
		[0.77] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(42, vector_full)
				self:GetWM():ManipulateBoneScale(43, vector_full)
			end
		end,
		[0.38] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(42, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(43, vecPochtiZero)
			end
		end,
		[0.7] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(42, vector_full)
				self:GetWM():ManipulateBoneScale(43, vector_full)
			end
		end,
	}
end

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,0,0)
SWEP.lmagang2 = Angle(90,90,0)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "Weapon_Muzzle"
SWEP.ViewPunchDiv = 40
SWEP.FakeMagDropBone = 45

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "dry",
}

local vector_full = Vector(1,1,1)
SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.FakeVPShouldUseHand = false

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.62x39 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 50
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 50
SWEP.ShockMultiplier = 2

SWEP.Primary.Sound = {"weapons/newakm/akmm_tp.wav", 85, 90, 100}
SWEP.Primary.SoundFP = {"weapons/newakm/akmm_fp.wav", 85, 90, 100}

SWEP.SupressedSound = {"weapons/newakm/akmm_suppressed_tp.wav", 65, 90, 100}
SWEP.SupressedSoundFP = {"weapons/newakm/akmm_suppressed_fp.wav", 65, 90, 100}

SWEP.Primary.SoundEmpty = {"weapons/newakm/akmm_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}

SWEP.DistSound = "weapons/newakm/akmm_dist.wav"

SWEP.WepSelectIcon2 = Material("vgui/inventory/newernewer/rk_62.png")
SWEP.IconOverride = "vgui/inventory/newernewer/rk_62.png"
SWEP.ScrappersSlot = "Primary"
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor8", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(-1.8,1.15,-0.0), {}},
		["mount"] = Vector(0.5,-0.32,0.02),
		["mountAngle"] = Angle(0,2,0)
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-19.9, 2.0, 0.1)},
	},
	mount = {
		["picatinny"] = {
			"mount3",
			Vector(-17	, -0.7, -0.9),
			{},
			["mountType"] = "picatinny",
		},
	},
}

SWEP.Primary.Wait = 0.085
SWEP.ReloadTime = 5.5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"none",
	"weapons/tfa_ins2/ak103/ak103_magout.wav",
	"none",
	"weapons/tfa_ins2/ak103/ak103_magin.wav",
	"none",
	"weapons/tfa_ins2/ak103/ak103_boltback.wav",
	"weapons/tfa_ins2/ak103/ak103_boltrelease.wav",
	"none",
	"none",
	"none"
}

SWEP.LocalMuzzlePos = Vector(24.5,-0.17,2.85)
SWEP.LocalMuzzleAng = Angle(-0.17,-0.00,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "pcf_jack_mf_mrifle1"

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.178, 5.2868)
SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -3, -2)
SWEP.Spray = {}
for i = 1, 30 do
	SWEP.Spray[i] = Angle(-0.02 - math.cos(i) * 0.03, math.cos(i * i) * 0.02, 0) * 2.5
end

SWEP.Ergonomics = 0.9
SWEP.HaveModel = "models/pwb/weapons/w_akm.mdl"

SWEP.CustomShell = "762x39"

SWEP.Penetration = 15
SWEP.WorldPos = Vector(4, -1, -1.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true

SWEP.attPos = Vector(-26.8, -2.5, 2.9)
SWEP.attAng = Angle(-0, 90, -90)
SWEP.lengthSub = 20
SWEP.handsAng = Angle(3, -1, 0)
SWEP.AimHands = Vector(-4, 0.5, -4)
SWEP.weight = 3

SWEP.RHPos = Vector(3,-6.5,3.5)
SWEP.RHAng = Angle(0,-8,90)
SWEP.LHPos = Vector(15,1.5,-3.5)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.ShootAnimMul = 8.5

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0, self.ReloadSlideOffset)
		vec[1] = 0
		vec[2] = -1.0*self.shooanim
		vec[3] = 0
		wep:ManipulateBonePosition(44,vec,false)
	end
end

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
