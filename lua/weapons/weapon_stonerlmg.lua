SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Stoner 63 Commando"
SWEP.Author = "Knight's Armament Company"
SWEP.Instructions = "The Commando is a derivative of the LMG configuration chambered in 5.56x45. It is fed from the right by a 100-round box magazine and has the charging handle located on the bottom of the handguard for easier access. To save weight, the Commando eschews the quick-change barrel found on the other belt-fed configurations. This variant was used by some United States Navy SEAL units in the Vietnam War.\n\nRate of fire 900 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_mach_m249para.mdl"
SWEP.WorldModelFake = "models/weapons/arc9/c_arc9_stoner63_bocw.mdl"
SWEP.FakeAttachment = "1"
SWEP.FakeScale = 1
SWEP.FakePos = Vector(-12, 4.8, 9.45)
SWEP.FakeAng = Angle(0, 0, 1)
SWEP.AttachmentPos = Vector(-0,0.7,0.2)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeBodyGroups = "00010000"

SWEP.FakeEjectBrassATT = "2"

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 50

SWEP.FakeReloadSounds = {
	[0.16] = "weapons/m249/m249_shoulder.wav",
	[0.23] = "weapons/tfa_ins2/akm_bw/rattle.wav",
	[0.24] = "weapons/fnfal/fnfal_magrelease.wav",
	[0.35] = "weapons/m249/m249_coveropen.wav",
	[0.45] = "weapons/m249/m249_magout.wav",
	[0.73] = "weapons/m249/m249_shoulder.wav",
	[0.6] = "weapons/m249/m249_magin.wav",
	[0.63] = "weapons/m249/m249_beltpullout.wav",
	[0.65] = "weapons/m249/m249_fetchmag.wav",
	[0.8] = "weapons/m249/m249_coverclose.wav",
	[0.85] = "weapons/tfa_ins2/akm_bw/rattle.wav",
	[0.89] = "weapons/m4a1/m4a1_maghitrelease.wav",
	[1.02] = "weapons/rpk/rpk_boltback.wav",
	[1.05] = "weapons/m4a1/m4a1_boltarelease.wav",
	[1.07] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/m249/m249_shoulder.wav",
	[0.23] = "weapons/tfa_ins2/akm_bw/rattle.wav",
	[0.24] = "weapons/fnfal/fnfal_magrelease.wav",
	[0.35] = "weapons/m249/m249_coveropen.wav",
	[0.45] = "weapons/m249/m249_magout.wav",
	[0.73] = "weapons/m249/m249_shoulder.wav",
	[0.6] = "weapons/m249/m249_magin.wav",
	[0.63] = "weapons/m249/m249_beltpullout.wav",
	[0.65] = "weapons/m249/m249_fetchmag.wav",
	[0.8] = "weapons/m249/m249_coverclose.wav",
	[0.85] = "weapons/tfa_ins2/akm_bw/rattle.wav",
	[0.89] = "weapons/m4a1/m4a1_maghitrelease.wav",
	[1.02] = "weapons/rpk/rpk_boltback.wav",
	[1.05] = "weapons/m4a1/m4a1_boltarelease.wav",
	[1.07] = "weapons/m249/m249_shoulder.wav"
}
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"

local function UpdateVisualBullets(mdl,count)
	for i = 1, 14 do
		local boneid = 111 + i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end
SWEP.FakeReloadEvents = {
	[0.5] = function( self )
		if CLIENT then
			UpdateVisualBullets(self:GetWM(),20)
		end
	end,
}

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("fire",0.1,nil,false)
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

SWEP.WepSelectIcon2 = Material("vgui/inventory/stoner63lmg.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/arc9_bocw_stoner63.png"

SWEP.CustomShell = "556x45"
SWEP.CustomSecShell = "m249len"

SWEP.CanSuicide = false

SWEP.ScrappersSlot = "Primary"

SWEP.weight = 4.1

SWEP.LocalMuzzlePos = Vector(24.0,0.880,6.35)
SWEP.LocalMuzzleAng = Angle(-0.15,0.00,0)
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
SWEP.Primary.Wait = 0.052
SWEP.ReloadTime = 10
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
SWEP.holsteredPos = Vector(0, 9, -8)
SWEP.holsteredAng = Angle(-30, 180, 0)
SWEP.ZoomPos = Vector(0, 0.8833, 7.9137)
SWEP.RHandPos = Vector(-5, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.RHPos = Vector(7,-7,5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8.5,-2,-6)
SWEP.LHAng = Angle(-20,0,-90)
SWEP.Spray = {}
for i = 1, 100 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.03, math.cos(i * i) * 0.06, 0) * 2.5
end

SWEP.Ergonomics = 0.8
SWEP.OpenBolt = true
SWEP.Penetration = 15
SWEP.WorldPos = Vector(4, -2, 1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, -1, 0)
SWEP.attAng = Angle(0, -0.2, 0)
SWEP.AimHands = Vector(0, 1.65, -3.65)
SWEP.lengthSub = 15
SWEP.DistSound = "m249/m249_dist.wav"
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor2", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(0,0,0), {}},
		["mount"] = Vector(-2,0.75,0.01),
	},
}

SWEP.punchmul = 15
SWEP.punchspeed = 0.15
SWEP.podkid = 0.05

SWEP.RecoilMul = 0.25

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
