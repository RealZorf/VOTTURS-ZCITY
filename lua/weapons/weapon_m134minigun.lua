SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.PrintName = "M134 Minigun"
SWEP.Author = "General Electric"
SWEP.Instructions = "The M134 Minigun is an American 7.62x51mm NATO six-barrel rotary machine gun with a high rate of fire. It features a Gatling-style rotating barrel assembly."
SWEP.Category = "Weapons - Machineguns"
SWEP.Primary.ClipSize = 500
SWEP.Primary.DefaultClip = 500
SWEP.Primary.Ammo = "7.62x51 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 65
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 65
SWEP.Primary.Sound = {"homigrad/weapons/rifle/hmg2.wav", 75, 100, 110}
SWEP.Primary.SoundEmpty = {"weapons/ak47/ak47_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.SupressedSound = {"homigrad/weapons/rifle/m4a1-1.wav", 65, 90, 100}
SWEP.ReloadTime = 12

SWEP.FakeEjectBrassATT = "shell_eject"
SWEP.FakeAttachment = "muzzle"
SWEP.FakeBodyGroups = "00000000"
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
	for i = 1, 13 do
		local boneid = 139 - i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end

function SWEP:PostFireBullet(bullet)
	if CLIENT then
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

SWEP.AnimsEvents = {
	["spin_up"] = {
		[0.0] = function(self)
			self:EmitSound("viper/weapons/dblmg/weap_dblmg_spinup_plr_01.wav",75)
		end,
		[0.95] = function(self)
			if IsValid(self) and !self.Owner:KeyDown(IN_ATTACK) then
				self:PlayAnim("spin_end", 1, false, false)
			end
		end
	},
	["spin_end"] = {
		[0.0] = function(self)
			self:EmitSound("viper/weapons/dblmg/weap_dblmg_spindown_plr_01.wav",75)
		end
	},
}

SWEP.CanSuicide = false

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/viper/mw/weapons/w_dblmg.mdl"
SWEP.WorldModelFake = "models/viper/mw/weapons/v_dblmg.mdl"
SWEP.FakeScale = 1.05
SWEP.FakePos = Vector(-9, 6, 9.5)
SWEP.FakeAng = Angle(6.5, -1.5, 0)
SWEP.AttachmentPos = Vector(1,0,0)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "jog_out",
	["reload"] = "reload_fast",
	["reload_empty"] = "reload"
}
SWEP.NoIdleLoop = true

SWEP.GunCamPos = Vector(6,-17,-4)
SWEP.GunCamAng = Angle(190,0,-90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 30

SWEP.FakeReloadSounds = {
	[0.4] = "weapons/m249/m249_deploygroundhit.wav",
	[0.41] = "weapons/m249/m249_beltremove.wav",
	[0.5] = "weapons/m249/m249_shoulder.wav",
	[0.6] = "weapons/m249/m249_beltpullout.wav",
	[0.75] = "weapons/m249/m249_beltalign.wav",
	[0.45] = "weapons/m249/m249_fetchmag.wav",
	[0.85] = "weapons/ash12.7/clipouth12.wav",
	[0.98] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.4] = "weapons/m249/m249_deploygroundhit.wav",
	[0.5] = "weapons/m249/m249_shoulder.wav",
	[0.6] = "weapons/m249/m249_beltpullout.wav",
	[0.75] = "weapons/m249/m249_beltalign.wav",
	[0.45] = "weapons/m249/m249_fetchmag.wav",
	[0.85] = "weapons/ash12.7/clipouth12.wav",
	[0.98] = "weapons/m249/m249_shoulder.wav"
}

if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.5] = function( self, timeMul )
			UpdateVisualBullets(self:GetWM(),40)
		end
	}
end

function SWEP:Shoot()
	local owner = self:GetOwner()
	if not self:CanPrimaryAttack() or not self:CanUse() then return false end
	if CLIENT and owner != LocalPlayer() then return false end
	if not owner:KeyPressed(IN_ATTACK) then return end

	self:PlayAnim("spin_up", 0.65, nil, false)
	timer.Create("MinigunSpinUp" .. self:EntIndex(), 0.65, 1, function()
		if IsValid(self) and self:KeyDown(IN_ATTACK) then self:StartShooting() end
	end)
end

function SWEP:StartShooting()
	local name = "ShootingTimer" .. self:EntIndex()
	timer.Create(name, self.Primary.Wait, 0, function()
		if not IsValid(self) then timer.Remove(name) return end

		if not self:KeyDown(IN_ATTACK) then
			timer.Remove(name)
			self:PlayAnim("spin_end", 0.9, false, false)
			return
		end

		if self:Clip1() <= 0 then
			self.LastPrimaryDryFire = CurTime()
			self:PrimaryShootEmpty()
			self.Primary.Automatic = false
			timer.Remove(name)
			self:PlayAnim("spin_end", 1, false, false)
			return
		end

		self:PrimaryShootPre()
		self:PrimaryShoot()
		if (self.NextSpinAnim or 0) <= CurTime() then
			self.NextSpinAnim = CurTime() + 0.1
			self:PlayAnim("spin_loop", 0.1, false, false)
		end

		self:PrimaryShootPost()
	end)
end

SWEP.Primary.Automatic = true
SWEP.Primary.Wait = 0.0008

SWEP.FakeMagDropBone = 96
SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_m60_dropped.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0.0,0,0)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.ScrappersSlot = "Primary"
SWEP.weight = 15

SWEP.ShockMultiplier = 2

SWEP.CustomShell = "762x51"

SWEP.WepSelectIcon2 = Material("vgui/spawnicons/icon_cac_lm_dblmg")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_m134minigun.png"

SWEP.weaponInvCategory = 1
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(1, 0.9888, 6.3679)
SWEP.RHandPos = Vector(4, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.ShellEject = "EjectBrass_762Nato"
SWEP.Spray = {}
for i = 1, 500 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.04, math.cos(i * i) * 0.05, 0) * 2
end

SWEP.LocalMuzzlePos = Vector(36,0.2,-0.4)
SWEP.LocalMuzzleAng = Angle(-1,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "muzzleflash_m79"

SWEP.Ergonomics = 0.65
SWEP.OpenBolt = true
SWEP.Penetration = 20
SWEP.WorldPos = Vector(-1, -0.5, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(-0.00, -0.0, 0)
SWEP.AimHands = Vector(0, 1, -3.5)
SWEP.lengthSub = 15
SWEP.DistSound = "m249/m249_dist.wav"

SWEP.RecoilMul = 0.25

SWEP.availableAttachments = {
}

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(7.5, 5, -5)
SWEP.holsteredAng = Angle(200, -20, 160)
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
