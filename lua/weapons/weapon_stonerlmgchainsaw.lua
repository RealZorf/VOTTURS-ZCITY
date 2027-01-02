SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "KAC ChainSAW"
SWEP.Author = "Knight's Armament Company"
SWEP.Instructions = "Machine gun chambered in 5.56x45 mm\n\nRate of fire 550 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_mach_m249para.mdl"
SWEP.WorldModelFake = "models/weapons/arc9/c_gst_chainsaw.mdl"
SWEP.FakeAttachment = "1"
SWEP.FakeScale = 1
SWEP.FakePos = Vector(-20, 3.5, 5)
SWEP.FakeAng = Angle(0.0, 0.00, 0)
SWEP.AttachmentPos = Vector(-0,0.7,0.2)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"
SWEP.FakeBodyGroups = "11111"

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 35

SWEP.FakeReloadSounds = {
	[0.3] = "weapons/m249/m249_coveropen.wav",
	[0.4] = "weapons/m249/m249_magout_full.wav",
	[0.63] = "weapons/m249/m249_shoulder.wav",
	[0.7] = "weapons/m249/m249_magin.wav",
	[0.75] = "weapons/m249/m249_beltpullout.wav",
	[0.77] = "weapons/m249/m249_fetchmag.wav",
	[0.9] = "weapons/m249/m249_coverclose.wav",
	[1] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.2] = "weapons/m249/m249_shoulder.wav",
	[0.9] = "weapons/m249/m249_boltback.wav",
	[0.95] = "weapons/m249/m249_boltrelease.wav",

	[0.3] = "weapons/m249/m249_coveropen.wav",
	[0.38] = "weapons/m249/m249_magout.wav",
	[0.5] = "weapons/m249/m249_shoulder.wav",
	[0.65] = "weapons/m249/m249_magin.wav",
	[0.7] = "weapons/m249/m249_beltpullout.wav",
	[0.73] = "weapons/m249/m249_fetchmag.wav",
	[0.83] = "weapons/m249/m249_coverclose.wav",
	[1.07] = "weapons/m249/m249_shoulder.wav"
}
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"

local function UpdateVisualBullets(mdl,count)
	for i = 1, 11 do
		local boneid = 89 + i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end
SWEP.FakeReloadEvents = {
	[0.52] = function( self )
		if CLIENT then
			UpdateVisualBullets(self:GetWM(),20)
		end
	end,
}

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("fire_ads",0.6,nil,false)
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

SWEP.FakeMagDropBone = "magazine"

SWEP.WepSelectIcon2 = Material("vgui/hud/unclen8_chainsaw")
SWEP.IconOverride = "entities/zcity/weapon_stonerlmgchainsaw.png"

SWEP.CustomShell = "556x45"
SWEP.CustomSecShell = "m249len"

SWEP.CanSuicide = false

SWEP.ScrappersSlot = "Primary"

SWEP.weight = 4

SWEP.LocalMuzzlePos = Vector(19.5,-1.600,0.900)
SWEP.LocalMuzzleAng = Angle(0.3,0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.ShockMultiplier = 3

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 100
SWEP.Primary.DefaultClip = 100
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.56x45 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 44
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 44
SWEP.Primary.Sound = {"m249/m249_fp.wav", 75, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/fnfal/handling/fnfal_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.102
SWEP.ReloadTime = 12.5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/m249/coverup.wav",
	"none",
	"none",
	"pwb/weapons/m249/boxout.wav",
	"none",
	"pwb/weapons/m249/boxin.wav",
	"none",
	"none",
	"none",
	"none",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "muzzleflash_m14"

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.3889, 4.9901)
SWEP.RHandPos = Vector(-5, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.RHPos = Vector(7,-7,5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8.5,-2,-6)
SWEP.LHAng = Angle(-20,0,-90)
SWEP.Spray = {}
for i = 1, 100 do
	SWEP.Spray[i] = Angle(-0.03 - math.cos(i) * 0.02, math.cos(i * i) * 0.04, 0) * 0.35
end

SWEP.holsteredPos = Vector(-1, 7, -1.5)
SWEP.holsteredAng = Angle(210, 0, 170)
SWEP.Ergonomics = 0.7
SWEP.OpenBolt = true
SWEP.Penetration = 15
SWEP.WorldPos = Vector(4, -0.5, 1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(2, 0.2, -0.7)
SWEP.attAng = Angle(0, -0.2, 90)
SWEP.AimHands = Vector(0, 1.65, -3.65)
SWEP.lengthSub = 15
SWEP.DistSound = "m249/m249_dist.wav"
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor2", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(0,-0.35,-0.1), {}},
		["mount"] = Vector(-2.3,-0.2+0.7,0.15),
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.25,0.15), {}},

		["mount"] = {["picatinny_small"] = Vector(5.5, -2.2, 0.66),["picatinny"] = Vector(7.5,0.1,0.05)},
		["mountAngle"] = {["picatinny_small"] = Angle(0.65, -0.2, 0),["picatinny"] = Angle(-0.3, 0.18, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["removehuy"] = {
			["picatinny"] = {
			},
			["picatinny_small"] = {
			}
		}
	},
}

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4, self.shooanim or 0, (self:Clip1() > 0 or self.reload) and 0 or 3)
	end
end

SWEP.punchmul = 5
SWEP.punchspeed = 0.6
SWEP.podkid = 0.02

SWEP.RecoilMul = 0.045

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-4,-6,1),
	Vector(0,-7,-5),
	Vector(0,-9,1),
	Vector(-4,-6,1),
	Vector(-4,2,2),
	Vector(-4,4,2),
	Vector(-4,15,-15),
	Vector(-4,4,2),
	Vector(-4,4,2),
	Vector(-4,2,2),
	Vector(0,-9,1),
	Vector(0,-7,-5),
	Vector(-4,-6,1),
	Vector(-2,-3,1),
	"reloadend",
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,190),
	Angle(0,0,190),
	Angle(0,0,190),
	Angle(0,0,120),
	Angle(0,0,190),
	Angle(0,0,190),
	Angle(0,0,190),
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
	Angle(5,15,0),
	Angle(-15,15,0),
	Angle(-15,15,0),
	Angle(0,0,0),
}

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
