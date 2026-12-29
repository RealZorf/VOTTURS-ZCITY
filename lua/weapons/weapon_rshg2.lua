SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.PrintName = "RShG-2"
SWEP.Author = "NPO Bazalt"
SWEP.Instructions = "A single-use 72.5mm rocket-propelled grenade launcher, designed to engage enemy personnel in open terrain, field shelters, and various types of structures."
SWEP.Category = "Weapons - Grenade Launchers"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rocket_launcher.mdl"
SWEP.WorldModelFake = "models/weapons/arc9/darsu_eft/c_rshg.mdl"

SWEP.FakePos = Vector(-13.5, 3.5, 7.5)
SWEP.FakeAng = Angle(-0, 0, 0)
SWEP.AttachmentPos = Vector(0.3,3.8,-13)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.FakeVPShouldUseHand = true

SWEP.WepSelectIcon2 = Material("entities/weapon_sw_rshg2.png")
SWEP.WepSelectIcon2box = true
SWEP.IconOverride = "entities/weapon_sw_rshg2.png"

SWEP.weight = 4
SWEP.ScrappersSlot = "Primary"
SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(1,2,2)
SWEP.MagModel = "models/weapons/arc9/darsu_eft/w_rshg2_dropped.mdl"
SWEP.FakeMagDropBone = "weapon"
SWEP.lmagpos2 = Vector(0,4,0)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.AnimsEvents = {
	["draw"] = {
		[0.45] = function(self)
			self:EmitSound("weapons/m67/handling/m67_pinpull.wav",75)
		end,
		[0.25] = function(self)
			self:EmitSound("weapons/at4/at4_latch_01.wav",75)
		end,
		[0.65] = function(self)
			self:EmitSound("weapons/at4/at4_latch_02.wav",75)
		end,
		[0.8] = function(self)
			self:EmitSound("weapons/movement/weapon_movement2.wav",75)
		end,
		[0.88] = function(self)
			self:PlayAnim("sights_in",0.4,nil,false)
		end,
	},
	["sights_in"] = {
		[0.97] = function(self)
			self:PlayAnim("idle_sights",1,nil,false)
		end,
	},
	["fire_combined"] = {
		[0.0] = function(self)
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(42, vector_origin)
			end
		end,
		[0.55] = function(self)
			self:EmitSound("weapons/movement/weapon_movement1.wav",75)
		end,
	},
}

SWEP.HG_DiscardAnimations = {["fire_combined"] = 0.75}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.weaponInvCategory = 2
SWEP.ShellEject = ""
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "RPG Rocket"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 1
SWEP.Primary.Sound = {"arccw_uc/common/rocket/fire-05.ogg", 75, 90, 100}
SWEP.Primary.Force = 75
SWEP.Primary.Wait = 2
SWEP.DeploySnd = {"weapons/ins2rpg7/handling/rpg7_fetch.wav", 75, 100, 110}
SWEP.HolsterSnd = {"weapons/ins2rpg7/handling/rpg7_endgrab.wav", 75, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -1.1206, 11.6151)
SWEP.RHandPos = Vector(0,0,0)
SWEP.LHandPos = false
SWEP.Ergonomics = 0.95
SWEP.WorldPos = Vector(-5,-4,0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0,-4,13)
SWEP.attAng = Angle(0,0,0)
SWEP.lengthSub = 25
SWEP.DistSound = "arccw_uc/common/40mm/fire-dist-01.ogg"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(10,3,1)
SWEP.holsteredAng = Angle(0, 0,-260)
SWEP.OpenBolt = true
SWEP.SprayRand = {Angle(-0.05, -0.01, 0), Angle(-0.1, 0.01, 0)}
SWEP.SprayRandOnly = true
SWEP.Penetration = 10
SWEP.ReloadSound = "weapons/tfa_hl2r/rpg/rpg_reload1.wav"
SWEP.ReloadHold = "pistol"
SWEP.AnimShootMul = 5
SWEP.AnimShootHandMul = 5
SWEP.addSprayMul = 1
SWEP.ReloadTime = 5
SWEP.ShootAnimMul = 8
function SWEP:Deploy()
	self.BaseClass.Deploy(self)
	if self:Clip1() >= 1 then
		self:PlayAnim("draw",4,nil,false)
	else
		self:PlayAnim("fire_combined",2,nil,false)
	end
end

function SWEP:OwnerChanged()
	self.BaseClass.OwnerChanged(self)
	if not IsValid(self:GetOwner()) then return end
	if self:Clip1() >= 1 then
		self:PlayAnim("draw",4,nil,false)
	else
		self:PlayAnim("fire_combined",2,nil,false)
	end
end

SWEP.punchmul = 8
SWEP.punchspeed = 6
SWEP.podkid = 1

SWEP.RHPos = Vector(14,-6,7)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(-6,0,-4.5)
SWEP.LHAng = Angle(-0,0,-100)
SWEP.availableAttachments = {}

SWEP.AnimList = {
	["idle"] = "idle_sights",
	["reload"] = "base_reloadempty",
	["unload"] = "fire_combined",
	["reload_empty"] = "base_reloadempty",
}
SWEP.UnloadAnimTime = 1.7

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

	if primary.Next > CurTime() then return false end
	if (primary.NextFire or 0) > CurTime() then return false end
	primary.Next = CurTime() + primary.Wait
	self:SetLastShootTime(CurTime())
	primary.Automatic = weapons.Get(self:GetClass()).Primary.Automatic

	local tr, pos, ang = self:GetTrace(true)
	self:TakePrimaryAmmo(1)
	local owner = self:GetOwner()
	if SERVER then
		local projectile = ents.Create("rshg22_projectile")
		projectile.owner = owner
		projectile:SetPos(pos + ang:Forward() * (owner:GetVelocity():Length()/3) + ang:Right() * 5 + ang:Up() * -0)
		projectile:SetAngles(ang)
		local owncheck = IsValid(owner) and (owner:IsNPC() and owner or owner:InVehicle() and owner:GetVehicle())
		projectile:SetOwner(IsValid(owner) and (owncheck or owner) or self)
		projectile:Spawn()
		projectile:SetModel("models/weapons/comradebear/ww2/proj_panzerfaust30_klein.mdl")
		projectile.Penetration = self.Penetration
		local phys = projectile:GetPhysicsObject()
		if IsValid(phys) then
			local initialVelocity = owner:GetVelocity() + ang:Forward() * 5249
			phys:SetVelocity(initialVelocity)
			phys:EnableGravity(false)
			timer.Simple(0.2, function()
				if IsValid(projectile) and IsValid(phys) then
					phys:EnableGravity(true)
				end
			end)
		end
	end

	self:EmitShoot()
	self:PlayAnim("fire_combined",1.7,nil,false)
	self:GetWM():ManipulateBoneScale(42, vector_origin)
	self:GetWM():ManipulateBoneScale(41, vector_origin)
	self:GetWM():SetSkin(1)
	local att = self:GetMuzzleAtt(nil, true, true)
	self:PrimarySpread()
	ParticleEffect("muzzleflash_m79", att.Pos, att.Ang)
end

SWEP.NoWINCHESTERFIRE = true

SWEP.CanSuicide = false

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(17,2,3),
	Vector(14,0,3),
	Vector(10,1,3),
	Vector(-1,-2,-7),
	Vector(-1,-2,-7),
	Vector(-1,-1,-7),
	Vector(-1,-1,-7),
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
	Angle(0,0,0)
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(0,5,25),
	Angle(0,5,25),
	Angle(5,5,25),
	Angle(3,5,25),
	Angle(0,0,0)
}

SWEP.LocalMuzzlePos = Vector(10,-1.3,5.5)
SWEP.LocalMuzzleAng = Angle(-0.5,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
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

function SWEP:Reload()
end
