SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "APS"
SWEP.Author = "Tula Arms Plant"
SWEP.Instructions = "The APS underwater assault rifle is an underwater firearm using 5.66x120 Steel Darts designed by the Soviet Union in the early 1970s. Also magically modified to automaticaly pull the slide back lol.\nVery inaccurate when not in water."
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/ghosts/c_ghosts_aps.mdl"

SWEP.FakePos = Vector(-10, 4.5, 6.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.FakeEjectBrassATT = "2"
SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-24.5, 1.95, 0.05)},
	},
}

SWEP.FakeVPShouldUseHand = true

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.18] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/newakm/akmm_magout.wav",
	[0.34] = "weapons/newakm/akmm_magout_rattle.wav",

	[0.65] = "weapons/newakm/akmm_magin.wav",
	[0.8] = "weapons/universal/uni_crawl_l_03.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.18] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/newakm/akmm_magout.wav",
	[0.34] = "weapons/newakm/akmm_magout_rattle.wav",

	[0.65] = "weapons/newakm/akmm_magin.wav",
	[0.8] = "weapons/universal/uni_crawl_l_03.wav",
}

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(-0,0,0)
SWEP.lmagpos2 = Vector(0.5,0,-3.5)
SWEP.lmagang2 = Angle(0,90,0)
SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/weapons/arc9/atts/bocw_ugr_magazine_ext1.mdl"

local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.34] = function(self, timeMul )
			hg.CreateMag( self, Vector(20,30,0) )
			self:GetWM():ManipulateBoneScale(81, vecPochtiZero)
		end,
		[0.52] = function(self, timeMul )
			self:GetWM():ManipulateBoneScale(81, vector_full)
		end
	}
end

SWEP.FakeMagDropBone = 81
SWEP.WepSelectIcon2 = Material("vgui/inventory/77399eb90b0c46ce.png")
SWEP.IconOverride = "entities/zcity/weapon_apsunderwater.png"
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 26
SWEP.Primary.DefaultClip = 26
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.66x120 Steel Darts"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 1
SWEP.Primary.Sound = {"weapons/m14/m14_tp.wav", 75, 90, 100}
SWEP.Primary.Force = 20
SWEP.Primary.Wait = 0.095
SWEP.ReloadTime = 4.5
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.9599, 5.9163)
SWEP.RHandPos = Vector(0,0,0)
SWEP.LHandPos = Vector(13,0,0)
SWEP.Ergonomics = 0.9
SWEP.WorldPos = Vector(0,-0.6,-1)
SWEP.WorldAng = Angle(2, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0.5,-6.45,1.2)
SWEP.attAng = Angle(0,0,90)
SWEP.lengthSub = 25
SWEP.DistSound = "weapons/makarov/makarov_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(3, 12, -2)
SWEP.holsteredAng = Angle(-150, -10, 180)
SWEP.OpenBolt = true
SWEP.SprayRand = {Angle(-0.05, -0.01, 0), Angle(-0.1, 0.01, 0)}
SWEP.SprayRandOnly = true

SWEP.handsAng = Angle(-5, -1, 0)
SWEP.ReloadSound = "weapons/crossbow/reload1.wav"
SWEP.ReloadSoundes = {
	"none",
	"weapons/tfa_hl2r/crossbow/crossbow_deploy.wav",
	"none",
	"weapons/tfa_hl2r/crossbow/bolt_load2.wav",
	"none",
	"weapons/tfa_hl2r/ar2/weapon_movement1.wav",
	"none",
	"none",
	"none"
}
SWEP.AnimShootMul = 2
SWEP.AnimShootHandMul = 5
SWEP.addSprayMul = 2

SWEP.Penetration = 10

SWEP.weight = 4

function SWEP:Shoot(override)
	if not self:CanPrimaryAttack() then return false end
	if not self:CanUse() then return false end
	if self:Clip1() == 0 then return end
	local primary = self.Primary
	if not self.drawBullet then
		self.LastPrimaryDryFire = CurTime()
		self:PrimaryShootEmpty()
		primary.Automatic = false
		return false
	end
	local owner = self:GetOwner()
	if primary.Next > CurTime() then return false end
	if (primary.NextFire or 0) > CurTime() then return false end
	primary.Next = CurTime() + primary.Wait
	self:SetLastShootTime(CurTime())
	primary.Automatic = weapons.Get(self:GetClass()).Primary.Automatic

	local tr,pos,ang = self:GetTrace(true)
	local owner = self:GetOwner()
	if SERVER then
		local dist, point = util.DistanceToLine(pos, pos - ang:Forward() * 50, owner:EyePos())
		local bullet = {}
		if owner:WaterLevel() > 2 then
			bullet.Pos = point
			bullet.Dir = ang:Forward()
			bullet.Speed = 280
			bullet.Damage = 80
			bullet.Force = 20

			bullet.AmmoType = "Armature"
			bullet.Attacker = owner.suiciding and Entity(0) or owner
			bullet.IgnoreEntity = not owner.suiciding and (owner.InVehicle and owner:InVehicle() and owner:GetVehicle() or hg.GetCurrentCharacter(owner)) or nil
			bullet.Penetration = 10
			hg.PhysBullet.CreateBullet(bullet)
		else

			bullet.Pos = point
			bullet.Dir = ang:Forward()
			bullet.Speed = 100
			bullet.Damage = 75
			bullet.Force = 20
			bullet.Spread = self.Primary.Spread
			bullet.AmmoType = "Armature"
			bullet.Attacker = owner.suiciding and Entity(0) or owner
			bullet.IgnoreEntity = not owner.suiciding and (owner.InVehicle and owner:InVehicle() and owner:GetVehicle() or hg.GetCurrentCharacter(owner)) or nil
			bullet.Penetration = 10
			hg.PhysBullet.CreateBullet(bullet)
		end
	end

	self:EmitShoot()
	self:PrimarySpread()
	self:TakePrimaryAmmo(1)
	self.drawBullet = false
	if self.AutomaticDraw then self:Draw() end
	self:PlaySnd(self.Primary.SoundEmpty, true, CHAN_AUTO)
	local attpos = self:GetMuzzleAtt(nil, true, true).Pos
	local attang = self:GetMuzzleAtt(nil, true, true).Ang
	ParticleEffect( "muzzleflash_suppressed", attpos, attang )
end

function SWEP:ReloadStart()
	if not self or not IsValid(self:GetOwner()) then return end
	hook.Run("HGReloading", self)
end

SWEP.NoWINCHESTERFIRE = true
SWEP.Primary.Spread = Vector(0.025, 0.025, 0.025)
SWEP.PPSMuzzleEffect = "muzzleflash_suppressed"

SWEP.LocalMuzzlePos = Vector(25.7,1.0,2.85)
SWEP.LocalMuzzleAng = Angle(1,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.CanSuicide = true

SWEP.RHPos = Vector(5.5,-7.5,4)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(14,-1,-5)
SWEP.LHAng = Angle(-90,-90,-90)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-7,10,-10),
	Vector(-2,-5,0),
	Vector(1,-9,5),
	Vector(1,-7,0),
	"reloadend",
	Vector(-4,-1,0),
	Vector(0,0,0),
	Vector(0,0,0)
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-180,180,0),
	Angle(-180,180,-45),
	Angle(-180,180,15),
	Angle(-185,185,15),
	Angle(-2,5,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-5,16,1),
	Angle(-3,14,2),
	Angle(12,15,-1),
	Angle(-5,14,0),
	Angle(0,16,0),
	Angle(0,-2,-2),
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
