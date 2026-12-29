SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Crossbow"
SWEP.Instructions = "A crossbow that shoots arrows, not much else to say."
SWEP.Category = "Weapons - Other"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_crossbow.mdl"
SWEP.WorldModelFake = "models/ma85_bo/crossbow/viewmodel.mdl"

SWEP.FakePos = Vector(-2.5, 5, 6.3)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeBodyGroups = "0000"

SWEP.FakeVPShouldUseHand = true
SWEP.FakeAttachment = "1"

SWEP.AnimList = {
	["idle"] = "reg_idle",
	["reload"] = "reg_reload",
	["reload_empty"] = "reg_reload",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {}

SWEP.FakeEmptyReloadSounds = {
	[0.18] = "weapons/universal/uni_crawl_l_03.wav",
	[0.25] = "weapons/bow_deerhunter/bow_pullback_03.wav",

	[0.6] = "weapons/bow_deerhunter/arrow_fetch_04.wav",
	[0.7] = "weapons/bow_deerhunter/arrow_load_02.wav",
	[0.9] = "weapons/bow_deerhunter/arrow_load_03.wav",
	[1] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-16.8, 0.15, -0.0)},
	},
}

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(-10,0,0)
SWEP.lmagpos2 = Vector(0,3.5,0.3)
SWEP.lmagang2 = Angle(0,0,-110)
SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"

local vector_full = Vector(1,1,1)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.6] = function(self) self:GetWM():ManipulateBoneScale(84, vector_full) end
	}
end

SWEP.FakeMagDropBone = "glock_mag"
SWEP.WepSelectIcon2 = Material("vgui/inventory/crossbow.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/entities/cw2_bo_crossbow"
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.ShellEject = ""
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Arrow"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 1
SWEP.Primary.Sound = {"weapons/bow_deerhunter/bow_fire_01.wav", 75, 90, 100}
SWEP.Primary.Force = 25
SWEP.Primary.Wait = 0.1
SWEP.ReloadTime = 3
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 2.9763, 5.8174)
SWEP.RHandPos = Vector(0,0,0)
SWEP.LHandPos = Vector(13,0,0)
SWEP.Ergonomics = 0.95
SWEP.WorldPos = Vector(0,1.1,-1)
SWEP.WorldAng = Angle(2, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0,-6.5,2)
SWEP.attAng = Angle(-0,0,90)
SWEP.lengthSub = 25
SWEP.DistSound = ""
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(4, 12.5, -4.7)
SWEP.holsteredAng = Angle(-150, -10, 180)
SWEP.OpenBolt = true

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
SWEP.AnimShootMul = 0.3
SWEP.AnimShootHandMul = 0.5
SWEP.addSprayMul = 0.2

SWEP.Penetration = 1

SWEP.weight = 2.5

SWEP.NoMuzzleEffects = true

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

		bullet.Pos = point
		bullet.Dir = ang:Forward()
		bullet.Speed = 255

		bullet.Damage = 45
		bullet.Force = 80

		bullet.AmmoType = "Arrow"
		bullet.Attacker = owner.suiciding and Entity(0) or owner
		bullet.IgnoreEntity = not owner.suiciding and (owner.InVehicle and owner:InVehicle() and owner:GetVehicle() or hg.GetCurrentCharacter(owner)) or nil

		bullet.Penetration = 1

		hg.PhysBullet.CreateBullet(bullet)
	end

	self:EmitShoot()
	self:PrimarySpread()
	self:TakePrimaryAmmo(1)
	self:GetWM():ManipulateBoneScale(84, vector_origin)
	self:PlayAnim("reg_fire",0.05,false,nil,false,false,true)
end

function SWEP:ReloadStart()
	if not self or not IsValid(self:GetOwner()) then return end
	hook.Run("HGReloading", self)
end

function SWEP:ReloadEnd()
	self:InsertAmmo(1)
	self.ReloadNext = CurTime() + self.ReloadCooldown
	self:Draw()
end

function SWEP:OwnerChanged()
	if !IsValid(self:GetWM()) then return end

	self:PlayAnim( self:Clip1() < 1 and "reg_idle_empty" or "reg_idle",10,nil,nil,nil,true)
end
SWEP.NoWINCHESTERFIRE = true

SWEP.LocalMuzzlePos = Vector(20.041,3,4.3)
SWEP.LocalMuzzleAng = Angle(0.3,0,0)
SWEP.WeaponEyeAngles = Angle(-2,0,0)
if CLIENT then
	function SWEP:ThinkAdd()
		local wm = self:GetWM()
		if IsValid(wm) then wm:SetBodyGroups(self:HasAttachment("sight") and "1111" or self.FakeBodyGroups) end
	end
end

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
