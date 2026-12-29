SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "O.S.I.P.M.G."
SWEP.Author = "Universal Union"
SWEP.Instructions = "O.S.I.P.M.G.(Overwatch Standard Issue Pulse Machine Gun) is a Dark Energy/pulse-powered machine gun\n\nRate of fire 600 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_supplmg.mdl"
SWEP.WorldModelFake = "models/weapons/v_supplmg.mdl"
SWEP.FakeScale = 1
SWEP.FakePos = Vector(-15.5, 6.5, 9.45)
SWEP.FakeAng = Angle(0, -0.0, 10)
SWEP.AttachmentPos = Vector(-0,0.7,0.2)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle01",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}

SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_Forearm"
SWEP.ViewPunchDiv = 35

SWEP.FakeReloadSounds = {
	[0.25] = "weapons/m249/m249_coveropen.wav",
	[0.4] = "ar1/ar2_reload_rotate.wav",
	[0.63] = "weapons/m249/m249_shoulder.wav",
	[0.7] = "weapons/m249/m249_magin.wav",
	[0.75] = "ar1/ar2_reload_push.wav",
	[0.77] = "weapons/m249/m249_fetchmag.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "weapons/m249/m249_coveropen.wav",
	[0.3] = "weapons/arc9/stalker2/sr_gauss/sfx_gauss_jamswitchoff.ogg",
	[0.4] = "ar1/ar2_reload_rotate.wav",
	[0.63] = "weapons/m249/m249_shoulder.wav",
	[0.7] = "weapons/m249/m249_magin.wav",
	[0.75] = "ar1/ar2_reload_push.wav",
	[0.8] = "weapons/arc9/stalker2/sr_gauss/sfx_gauss_jamswitchon.ogg",
	[0.77] = "weapons/m249/m249_fetchmag.wav",
}
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"
SWEP.FakeReloadEvents = {
}

function SWEP:PostFireBullet(bullet)
	local owner = self:GetOwner()
	if ( SERVER or self:IsLocal2() ) and owner:OnGround() then
		if IsValid(owner) and owner:IsPlayer() then
			owner:SetVelocity(owner:GetVelocity() - owner:GetVelocity()/0.45)
		end
	end
	SlipWeapon(self, bullet)
end

SWEP.FakeMagDropBone = "magazine"

SWEP.WepSelectIcon2 = Material("vgui/inventory/combinemg.png")
SWEP.IconOverride = "entities/tfa_suppressor.png"

SWEP.CustomShell = "556x45"
SWEP.CustomSecShell = "m249len"

SWEP.internalholo = Vector(10, 0, 0)
SWEP.holo = Material("effects/sun_textures/birthshock")
SWEP.colorholo = Color(255, 35, 20)
SWEP.internalholosize = 0.8
SWEP.holo_size = 1

SWEP.CanSuicide = false

SWEP.ScrappersSlot = "Primary"

SWEP.weight = 5.5

SWEP.LocalMuzzlePos = Vector(25.632,2.25,-0.7)
SWEP.LocalMuzzleAng = Angle(0.3,0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.ShockMultiplier = 3

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 120
SWEP.Primary.DefaultClip = 120
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "Pulse"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 70
SWEP.Primary.Spread = 0.001
SWEP.Primary.Force = 70
local math_random = math.random
SWEP.Primary.Sound = {"suppressor/suppressor_fire"..math_random(1,4)..".wav", 90, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/fnfal/handling/fnfal_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.082
SWEP.ReloadTime = 4.5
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

SWEP.PPSMuzzleEffect = "muzzleflash_M3"

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "ar2"
SWEP.ZoomPos = Vector(0, 2.5, 8.0)
SWEP.RHandPos = Vector(-5, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.holsteredPos = Vector(2.5, 10, -3)
SWEP.holsteredAng = Angle(220, 0, 180)
SWEP.RHPos = Vector(7,-7,5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8.5,-2,-6)
SWEP.LHAng = Angle(-20,0,-90)
SWEP.Spray = {}
for i = 1, 120 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.04, math.cos(i * i) * 0.05, 0) * 2
end

SWEP.Ergonomics = 0.6
SWEP.OpenBolt = false
SWEP.Penetration = 17
SWEP.WorldPos = Vector(4, -0.5, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(5, -1, 0)
SWEP.attAng = Angle(0, -0.2, 0)
SWEP.AimHands = Vector(0, 1.65, -3.65)
SWEP.lengthSub = 15
SWEP.NoWINCHESTERFIRE = true
SWEP.DistSound = "suppressor/wpn_combine_mg_distant_01.wav"
SWEP.availableAttachments = {
}

SWEP.punchmul = 15
SWEP.punchspeed = 0.11
SWEP.podkid = 0.1

SWEP.RecoilMul = 0.2

SWEP.bipodAvailable = true
SWEP.bipodsub = 15
SWEP.RestPosition = Vector(18, 1, 3)
SWEP.ShellEject = false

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
