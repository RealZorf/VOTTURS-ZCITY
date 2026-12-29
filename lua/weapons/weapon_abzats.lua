SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.PrintName = "Abzats"
SWEP.Author = "Unknown..."
SWEP.Instructions = "The Heavy Automatic Shotgun or Abzats is a makeshift firearm. It resembles a cut-down DShK machine gun, rechambered and rebored for 23x75 shotgun shells, and completely redesigned to be wielded by one user."
SWEP.Category = "Weapons - Shotguns"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "23x75 SH10"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 20
SWEP.Primary.Spread = Vector(0.025, 0.025, 0.025)
SWEP.Primary.Force = 6

SWEP.Primary.Sound = {"weapons/darsu_eft/ks23/ks23_fire_outdoor_close.ogg", 80, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/ak47/handling/ak47_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.22
SWEP.ReloadTime = 12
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
	for i = 1, 8 do
		local boneid = 53 - i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("shoot",0.5,nil,false)
		UpdateVisualBullets(self:GetWM(),self:Clip1())
	end
	local owner = self:GetOwner()
	if ( SERVER or self:IsLocal2() ) and owner:OnGround() then
		if IsValid(owner) and owner:IsPlayer() then
			owner:SetVelocity(owner:GetVelocity() - owner:GetVelocity()/0.45)
		end
	end
end

SWEP.CanSuicide = false

SWEP.PPSMuzzleEffect = "pcf_jack_mf_mshotgun"

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_mach_m249para.mdl"
SWEP.WorldModelFake = "models/weapons/c_abzats.mdl"
SWEP.FakeScale = 0.95
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(4, -8, -12)
SWEP.holsteredAng = Angle(210, 0, 200)
SWEP.FakeAttachment = "1"
SWEP.FakePos = Vector(-26, 6.3, 10)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(1,0,0)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.NumBullet = 10

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}

SWEP.GunCamPos = Vector(6,-17,-4)
SWEP.GunCamAng = Angle(190,0,-90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.15] = "weapons/m249/m249_shoulder.wav",
	[0.25] = "weapons/pkm/coverup.wav",
	[0.45] = "weapons/pkm/bullet.wav",
	[0.32] = "weapons/pkm/boxout.wav",
	[0.55] = "weapons/pkm/boxin.wav",

	[0.75] = "weapons/pkm/chain.wav",
	[0.95] = "weapons/pkm/coverdown.wav",
	[0.87] = "weapons/pkm/coversmack.wav",
}

SWEP.NoIdleLoop = true
SWEP.FakeEmptyReloadSounds = {
	[0.15] = "weapons/m249/m249_shoulder.wav",
	[0.25] = "weapons/pkm/coverup.wav",
	[0.45] = "weapons/pkm/bullet.wav",
	[0.32] = "weapons/pkm/boxout.wav",
	[0.55] = "weapons/pkm/boxin.wav",

	[0.75] = "weapons/pkm/chain.wav",
	[0.95] = "weapons/pkm/coverdown.wav",
	[0.87] = "weapons/pkm/coversmack.wav",
}
SWEP.MagModel = "models/weapons/c_abzats.mdl"
local vector_full = Vector(1,1,1)
SWEP.FakeReloadEvents = {
	[0.31] = function( self )
		if CLIENT then
			local ent = hg.CreateMag( self, Vector(0,0,-10),nil, true )
			for i = 0, ent:GetBoneCount() - 1 do
				ent:ManipulateBoneScale(i, vector_origin)
			end
			ent:ManipulateBoneScale(52, vector_full)
			for i = 46, 52 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end
	end,
	[0.48] = function( self )
		if CLIENT then
			self:GetWM():ManipulateBoneScale(52, vector_full)
			UpdateVisualBullets(self:GetWM(),20)
		end
	end,
}
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(8,12,-28)
SWEP.lmagang2 = Angle(0,0,-90)
SWEP.FakeMagDropBone = 52

SWEP.ScrappersSlot = "Primary"
SWEP.weight = 18

SWEP.ShockMultiplier = 2

SWEP.CustomShell = "23x75sh10"
SWEP.CustomSecShell = "m60len"

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/Abzats.png")
SWEP.IconOverride = "entities/arccw_abzats.png"

SWEP.weaponInvCategory = 1
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.3527, 10.3396)
SWEP.RHandPos = Vector(4, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.ShellEject = "ShotgunShellEject"
SWEP.FakeEjectBrassATT = "2"
SWEP.Spray = {}
for i = 1, 20 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.04, math.cos(i * i) * 0.05, 0) * 5
end

SWEP.LocalMuzzlePos = Vector(42.5,-0.7,5.35)
SWEP.LocalMuzzleAng = Angle(-0.2,-0.05,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Ergonomics = 0.6
SWEP.OpenBolt = true
SWEP.Penetration = 8
SWEP.WorldPos = Vector(7, -0.5, 3)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(-0.05, -0.2, 0)
SWEP.AimHands = Vector(0, 1, -3.5)
SWEP.lengthSub = 15
SWEP.DistSound = "toz_shotgun/toz_dist.wav"

SWEP.RecoilMul = 0.5

SWEP.availableAttachments = {
}

SWEP.RHPos = Vector(4,-7,4)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(9,-4,-5)
SWEP.LHAng = Angle(-10,10,-120)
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
