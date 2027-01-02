SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "LS/26"
SWEP.Author = "Valtion kivääritehdas"
SWEP.Instructions = "The Lahti-Saloranta M/26 is a light machine gun which was designed by Aimo Lahti and Arvo Saloranta in 1926. The weapon was able to fire in both full automatic and semi-automatic modes.\n\nRate of fire 550 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_snip_awp.mdl"
SWEP.WorldModelFake = "models/weapons/v_lahti_m26.mdl"
SWEP.FakeScale = 0.95
SWEP.FakePos = Vector(-14.5, 6.8, 9.0)
SWEP.FakeAng = Angle(0.0, 1, 0)
SWEP.AttachmentPos = Vector(-0,0.7,0.2)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reload_empty",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.16] = "weapons/m249/m249_shoulder.wav",
	[0.35] = "weapons/fnfal/fnfal_magrelease.wav",
	[0.4] = "weapons/arccw_ud/mini14/magout.ogg",
	[0.45] = "weapons/ak47/ak47_magout_rattle.wav",
	[0.7] = "weapons/arccw_ud/mini14/magin.ogg",
	[1.04] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/m249/m249_shoulder.wav",
	[0.25] = "weapons/fnfal/fnfal_boltback.wav",
	[0.3] = "weapons/fnfal/fnfal_boltrelease.wav",

	[0.52] = "weapons/arccw_ud/mini14/magout.ogg",
	[0.56] = "weapons/ak47/ak47_magout_rattle.wav",
	[0.85] = "weapons/arccw_ud/mini14/magin.ogg",
	[1.04] = "weapons/m249/m249_shoulder.wav"
}
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"

SWEP.RestPosition = Vector(18, 2, 6)
SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_lahti_m26")
SWEP.IconOverride = "entities/zcity/weapon_lapti26.png"

SWEP.CustomShell = "762x54"
SWEP.ShellEject = "EjectBrass_762Nato"

SWEP.CanSuicide = false

SWEP.ScrappersSlot = "Primary"

SWEP.weight = 5

SWEP.LocalMuzzlePos = Vector(38,1.45,4.7)
SWEP.LocalMuzzleAng = Angle(1.2,-1.3,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.ShockMultiplier = 2

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.92x57mm Mauser"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 80
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 80
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/rpk/rpk_tp.wav", 75, 100, 110}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/ak47/handling/ak47_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.11
SWEP.ReloadTime = 8.5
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

SWEP.PPSMuzzleEffect = "muzzleflash_MINIMI"

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.holsteredPos = Vector(0, 10.8, -9)
SWEP.holsteredAng = Angle(-35, 180, 0)
SWEP.ZoomPos = Vector(0, 2.6928, 8.039)
SWEP.RHandPos = Vector(-5, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.RHPos = Vector(7,-7,5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8.5,-2,-6)
SWEP.LHAng = Angle(-20,0,-90)
SWEP.Spray = {}
for i = 1, 20 do
	SWEP.Spray[i] = Angle(-0.04 - math.cos(i) * 0.03, math.cos(i * i) * 0.06, 0) * 1
end

SWEP.Ergonomics = 0.85
SWEP.OpenBolt = true
SWEP.Penetration = 20
SWEP.WorldPos = Vector(4, -0.5, 1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, -1, 0)
SWEP.attAng = Angle(-90, -0.2, 0)
SWEP.AimHands = Vector(0, 1.65, -3.65)
SWEP.lengthSub = 15
SWEP.DistSound = "m249/m249_dist.wav"
SWEP.availableAttachments = {
}

SWEP.punchmul = 4
SWEP.punchspeed = 1

SWEP.RecoilMul = 0.65

SWEP.bipodAvailable = true
SWEP.bipodsub = 15
SWEP.stupidgun = true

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
