SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "MG 42"
SWEP.Author = "Mauserwerke AG"
SWEP.Instructions = "Machine gun chambered in 7.92x57mm Mauser\n\nRate of fire 1200 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/comradebear/ww2/c_mg42_early.mdl"
SWEP.FakeScale = 1
SWEP.FakePos = Vector(-10, 4.8, 9.4)
SWEP.FakeAng = Angle(0.0, 0.00, 0)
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
SWEP.ViewPunchDiv = 45

SWEP.FakeReloadSounds = {
	[0.45] = "weapons/m249/m249_coveropen.wav",
	[0.6] = "weapons/m249/m249_beltremove.wav",
	[0.63] = "weapons/m249/m249_shoulder.wav",
	[0.7] = "weapons/m249/m249_beltpullout.wav",
	[0.75] = "weapons/m249/m249_fetchmag.wav",
	[1] = "weapons/m249/m249_coverclose.wav",
	[1.05] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.35] = "weapons/m249/m249_shoulder.wav",
	[0.55] = "weapons/m249/m249_coveropen.wav",
	[0.27] = "weapons/m249/m249_boltback.wav",
	[0.3] = "weapons/m249/m249_boltrelease.wav",

	[0.75] = "weapons/m249/m249_shoulder.wav",
	[0.8] = "weapons/m249/m249_beltpullout.wav",
	[0.83] = "weapons/m249/m249_fetchmag.wav",
	[1.02] = "weapons/m249/m249_coverclose.wav",
	[1.05] = "weapons/m249/m249_shoulder.wav"
}
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"

function SWEP:UpdateMagazineBodygroup(overideClip)
	if CLIENT and IsValid(self:GetWM()) then
		local clipSize = self.Primary.ClipSize or 30
		local currentAmmo = (overideClip or self:Clip1())
		local remainingAmmo = clipSize - currentAmmo - 35
		local bodygroup = math.SnapTo( remainingAmmo / 1, 1)
		self:GetWM():SetBodygroup(1, bodygroup)
	end
end

function SWEP:Initialize()
	self.BaseClass.Initialize(self)
	if CLIENT then
		timer.Simple(0.1, function()
			if IsValid(self) then
				self:UpdateMagazineBodygroup()
			end
		end)
	end
end

function SWEP:SetClip1(amount)
	self.BaseClass.SetClip1(self, amount)
	if CLIENT then
		self:UpdateMagazineBodygroup()
	end
end

function SWEP:OnReloaded()
	self.BaseClass.OnReloaded(self)
	if CLIENT then
		timer.Simple(0.1, function()
			if IsValid(self) then
				self:UpdateMagazineBodygroup()
			end
		end)
	end
end

if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.15] = function( self )
			if self:Clip1() < 1 then
				self:GetWM():SetBodygroup(1, 14)
			end
		end,
		[0.75] = function( self )
			if self:Clip1() < 1 then
				self:UpdateMagazineBodygroup( math.min(self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType()) + self:Clip1(),50) )
			end
		end,
		[0.65] = function( self )
			if self:Clip1() >= 1 then
				self:UpdateMagazineBodygroup( math.min(self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType()) + self:Clip1(),50) )
			end
		end,
	}
end

SWEP.RestPosition = Vector(10, 0, 4)
function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("base_shoot",0.5,nil,false)
		self:UpdateMagazineBodygroup()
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

SWEP.WepSelectIcon2 = Material("vgui/inventory/weapon_mg42")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/arc9_cb_ger_mg42_test.png"

SWEP.CustomShell = "762x54"
SWEP.ShellEject = "EjectBrass_762Nato"
SWEP.CustomSecShell = "m60len"

SWEP.CanSuicide = false

SWEP.ScrappersSlot = "Primary"

SWEP.weight = 4.2
SWEP.LocalMuzzlePos = Vector(30,1.95,5.2)
SWEP.LocalMuzzleAng = Angle(-0.15,0.00,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.ShockMultiplier = 2

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 50
SWEP.Primary.DefaultClip = 50
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.92x57mm Mauser"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 80
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 80
SWEP.Primary.Sound = {"weapons/newsndw/pkmnew_fp.wav", 75, 100, 110}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/fnfal/handling/fnfal_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.0475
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
SWEP.holsteredPos = Vector(0, 9, -8)
SWEP.holsteredAng = Angle(-30, 180, 0)
SWEP.ZoomPos = Vector(0, 1.8919, 7.8907)
SWEP.RHandPos = Vector(-5, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.RHPos = Vector(7,-7,5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8.5,-2,-6)
SWEP.LHAng = Angle(-20,0,-90)
SWEP.Spray = {}
for i = 1, 50 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.04, math.cos(i * i) * 0.07, 0) * 2.5
end

SWEP.Ergonomics = 0.87
SWEP.OpenBolt = true
SWEP.Penetration = 20
SWEP.WorldPos = Vector(4, -0.5, 1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, -1, 0)
SWEP.attAng = Angle(0, -0.2, 0)
SWEP.AimHands = Vector(0, 1.65, -3.65)
SWEP.lengthSub = 15
SWEP.DistSound = "m249/m249_dist.wav"
SWEP.availableAttachments = {
}

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4, self.shooanim or 0, (self:Clip1() > 0 or self.reload) and 0 or 3)
	end
end

function SWEP:AnimHoldPost()
	self:BoneSet("l_finger0", vector_origin, ang1)
	self:BoneSet("l_finger02", vector_origin, ang2)
	if not self.reload then
	end
end

function SWEP:ModelCreated(model)
	self:GetWM():SetBodygroup(2,14)
	for i = 57, 70 do
		self:GetWM():ManipulateBoneScale(i, vector_origin)
	end
end

SWEP.punchmul = 7.1
SWEP.punchspeed = 0.5

SWEP.RecoilMul = 1.0

SWEP.bipodAvailable = true
SWEP.bipodsub = 15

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
