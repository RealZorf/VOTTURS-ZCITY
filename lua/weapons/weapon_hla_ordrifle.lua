SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "O.C.I.P.R."
SWEP.Author = "Universal Union"
SWEP.Instructions = "O.C.I.P.R. (Overwatch Command Issue Pulse Rifle) is a Dark Energy/pulse-powered assault rifle.\n\nRate of fire 1000 rounds per minute"
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/ocipr/w_ocipr.mdl"
SWEP.WorldModelFake = "models/weapons/ocipr/c_ocipr.mdl"

SWEP.FakePos = Vector(28, -7.2, 8.4)
SWEP.FakeAng = Angle(0, 180, 0)
SWEP.AttachmentPos = Vector(0,0,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "plug1"

SWEP.FakeReloadSounds = {
	[0.35] = "ar1/ar2_reload_rotate.wav",
	[0.20] = "weapons/hmcd_ar2/ar2_magout.wav",
	[0.75] = "weapons/hmcd_ar2/ar2_magin.wav",
	[0.57] = "ar1/ar2_reload_push.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/arc9/stalker2/sr_gauss/sfx_gauss_jamswitchoff.ogg",
	[0.35] = "ar1/ar2_reload_rotate.wav",
	[0.20] = "weapons/hmcd_ar2/ar2_magout.wav",
	[0.75] = "weapons/hmcd_ar2/ar2_magin.wav",
	[0.57] = "ar1/ar2_reload_push.wav",
	[0.88] = "weapons/arc9/stalker2/sr_gauss/sfx_gauss_jamswitchon.ogg"
}
SWEP.MagModel = "models/Items/combine_rifle_cartridge01.mdl"
SWEP.FakeMagDropBone = 1
SWEP.internalholo = Vector(10, 0, 0)
SWEP.holo = Material("effects/sun_textures/birthshock")
SWEP.colorholo = Color(79, 255, 255)
SWEP.internalholosize = 0.8
SWEP.holo_size = 0.5

SWEP.FakeViewBobBone = "hand1"
SWEP.FakeViewBobBaseBone = "pulserifle"
SWEP.ViewPunchDiv = 50

if CLIENT then
	SWEP.FakeReloadEvents = {
	}
end

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(5,1,-1)
SWEP.lmagang2 = Angle(0,-90,0)
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 25
SWEP.Primary.DefaultClip = 25
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "Pulse"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 40
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 40
local math_random = math.random
SWEP.Primary.Sound = {"ar1/wpn_combine_ar_fire_body_0"..math_random(1,4)..".wav", 85, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/mk18/handling/mk18_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.ShootEffect = 5
SWEP.ShellEject = false
SWEP.MuzzleEffectType = 0
SWEP.CustomShell = "Pulse"
SWEP.EjectPos = Vector(5,20,-4)
SWEP.EjectAng = Angle(15,-90,0)
SWEP.ScrappersSlot = "Primary"
SWEP.weight = 3.5
SWEP.NoWINCHESTERFIRE = true
SWEP.punchmul = 0.5
SWEP.punchspeed = 1

SWEP.PPSMuzzleEffect = "new_ar2_muzzle"

SWEP.WepSelectIcon2 = Material("vgui/inventory/osipr.png")
SWEP.IconOverride = "entities/tfa_ocipr.png"

SWEP.availableAttachments = {
}

SWEP.Primary.Wait = 0.06
SWEP.ReloadTime = 3.3
SWEP.ReloadSoundes = {
	"none",
	"none",
	"none",
	"none",
	"weapons/ar2/ar2_magout.wav",
	"none",
	"none",
	"weapons/ar2/ar2_magin.wav",
	"none",
	"weapons/ar2/ar2_reload_rotate.wav",
	"none",
	"weapons/ar2/ar2_push.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 3.3445, 6.102)
SWEP.Spray = {}
for i = 1, 25 do
	SWEP.Spray[i] = Angle(-0.06 - math.cos(i) * 0.03, math.cos(i * i) * 0.04, 0) * 2
end

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}

SWEP.Ergonomics = 1.0
SWEP.OpenBolt = true
SWEP.HaveModel = "models/weapons/arccw/w_irifle.mdl"
SWEP.Penetration = 17
SWEP.WorldPos = Vector(15, -0.5, -1.5)
SWEP.WorldAng = Angle(0, 180, 0)
SWEP.UseCustomWorldModel = true

SWEP.attPos = Vector(0, 0.7, 0)
SWEP.attAng = Angle(0.2, 0.7, 90)
SWEP.lengthSub = 20
SWEP.DistSound = "weapons/newsndw/fire1.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(5, 12, -3)
SWEP.holsteredAng = Angle(210, 0, 160)
SWEP.LocalMuzzlePos = Vector(-3.800,-2.5,3.382)
SWEP.LocalMuzzleAng = Angle(0.4,180.5,0)
SWEP.WeaponEyeAngles = Angle(0,180,0)
SWEP.rotatehuy = 180

SWEP.RHPos = Vector(4,-8.5,5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(10.5,-3,-9)
SWEP.LHAng = Angle(0-10,0,-90)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,1,-2),
	Vector(0,2,-2),
	Vector(0,3,-2),
	Vector(0,3,-8),
	Vector(-8,15,-15),
	Vector(-15,20,-25),
	Vector(-13,12,-5),
	Vector(-6,6,-3),
	Vector(-1,5,-1),
	Vector(0,4,-1),
	"fastreload",
	Vector(0,3,-3),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	"reloadend",
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}

SWEP.ReloadAnimLHAng = {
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
	Angle(0,0,0),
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
	Angle(-25,15,-15),
	Angle(-25,15,-25),
	Angle(-10,15,-25),
	Angle(15,0,-25),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,-5),
	Angle(0,25,-40),
	Angle(0,25,-45),
	Angle(0,25,-25),
	Angle(0,25,-25),
	Angle(0,0,2),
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
