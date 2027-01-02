SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Grizzly Mark V"
SWEP.Author = "L.A.R. Manufacturing Inc."
SWEP.Instructions = "The Grizzly Win Mag pistols were conceived, invented, designed, engineered and developed in the 1980s by the sole inventor, Perry Arnett, who licensed his patent for an interchangeable caliber semi-automatic pistol to L.A.R. Manufacturing Inc. This one is Grizzly Mark V, fitted for the .50 Magnum cartridge."
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pist_deagle.mdl"
SWEP.WorldModelFake = "models/zeron/weapons/v_grizzly.mdl"
SWEP.FakeAttachment = "muzzle"
SWEP.FakeEjectBrassATT = "shell_eject"
SWEP.FakePos = Vector(-16, 0, 6)
SWEP.FakeAng = Angle(0, 0, 11.5)
SWEP.AttachmentPos = Vector(0.05,-0.3,0)
SWEP.AttachmentAng = Angle(90,0,0)
SWEP.FakeMagDropBone = 133
SWEP.FakeBodyGroups = "01000"
SWEP.stupidgun = false

function SWEP:OnCantReload()
	if self.Inspecting and self.Inspecting > CurTime() then return end
	self.Inspecting = CurTime() + 9.2
	self:PlayAnim("inspect",9.5,false,function(self)
		self:PlayAnim("idle",1)
	end,false,true)
end

SWEP.AnimsEvents = {
	["inspect"] = {
		[0.0] = function(self)
			self:EmitSound("universal/uni_crawl_r_02.wav",55)
		end,
		[0.13] = function(self)
			self:EmitSound("weapons/m45/m45_magout.wav",55)
		end,
		[0.2] = function(self)
			self:EmitSound("arccw_uc/common/smg_pistol_magdrop_1.ogg",55)
		end,
		[0.3] = function(self)
			self:EmitSound("arccw_uc/common/pistol_rattle_2.ogg",55)
		end,
		[0.42] = function(self)
			self:EmitSound("universal/uni_crawl_r_05.wav",55)
		end,
		[0.55] = function(self)
			self:EmitSound("universal/uni_crawl_r_03.wav",55)
		end,
		[0.65] = function(self)
			self:EmitSound("universal/uni_crawl_r_04.wav",55)
		end,
		[0.77] = function(self)
			self:EmitSound("universal/uni_crawl_r_01.wav",55)
		end,
		[0.85] = function(self)
			self:EmitSound("weapons/m45/m45_magin.wav",55)
		end,
		[0.88] = function(self)
			self:EmitSound("weapons/m45/m45_maghit.wav",55)
		end,
	},
}

SWEP.FakeVPShouldUseHand = false
SWEP.AnimList = {
	["idle"] = "jog_out",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}
SWEP.NoIdleLoop = true

function SWEP:ModelCreated(model)
	model:ManipulateBoneScale(134, vector_origin)
end

SWEP.FakeReloadSounds = {
	[0.45] = "weapons/universal/uni_crawl_l_03.wav",
	[0.4] = "weapons/m45/m45_magout.wav",

	[0.2] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.8] = "weapons/universal/uni_crawl_l_05.wav",
	[0.55] = "weapons/m45/m45_magin.wav",
	[0.65] = "weapons/m45/m45_maghit.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.2] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/m45/m45_magout.wav",

	[0.35] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.55] = "weapons/m45/m45_magin.wav",
	[0.65] = "weapons/m45/m45_maghit.wav",
	[0.8] = "weapons/arccw_ur/deagle/chamber.ogg",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(-0,0,-1)
SWEP.lmagang2 = Angle(180,-90,-110)
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	SWEP.FakeReloadEvents = {
		[0.31] = function( self, timeMul )
			if self:Clip1() < 1 then
				local ent = hg.CreateMag( self, Vector(-15,40,15) )
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(700,0,0))
				end
				self:GetWM():ManipulateBoneScale(133, vector_origin)
			end
		end,
		[0.48] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(133, vector_full)
			end
		end,
		[0.25] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(134, vector_full)
			end
		end,
		[0.85] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(133, vector_origin)
			end
		end,
		[0.92] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(134, vector_origin)
			end
		end,
		[0.93] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(133, vector_full)
			end
		end,
	}
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/Maslo.png")
SWEP.IconOverride = "entities/zcity/weapon_grizzlymkv.png"
SWEP.CustomShell = "50ae"

SWEP.EjectAddAng = Angle(0,0,0)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 60

SWEP.weight = 1.5

SWEP.ScrappersSlot = "Secondary"

SWEP.LocalMuzzlePos = Vector(9.7,-0.05,2.65)
SWEP.LocalMuzzleAng = Angle(-0.0,0,0.0)
SWEP.WeaponEyeAngles = Angle(0,0,90)
SWEP.weaponInvCategory = 2
SWEP.ShellEject = "EjectBrass_57"
SWEP.Primary.ClipSize = 7
SWEP.Primary.DefaultClip = 7
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".50 Action Express"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 40
SWEP.Primary.Sound = {"weapons/arccw_ur/deagle/fire-01.ogg", 75, 60, 70}
SWEP.SupressedSound = {"weapons/m45/m45_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/m1911/handling/m1911_empty.wav", 75, 95, 100, CHAN_WEAPON, 2}
SWEP.Primary.Force = 30
SWEP.Primary.Wait = 0.17
SWEP.ReloadTime = 4

function SWEP:PostFireBullet(bullet)
	SlipWeapon(self, bullet)
end

SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/pl14/magout.wav",
	"none",
	"none",
	"pwb2/weapons/pl14/magin.wav",
	"pwb2/weapons/pl14/sliderelease.wav",
	"none",
	"none",
	"none"
}

SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.ZoomPos = Vector(0, -0.0659, 3.7443)
SWEP.RHandPos = Vector(0, -0.5, -1)
SWEP.LHandPos = false
SWEP.Ergonomics = 0.96
SWEP.Penetration = 11
SWEP.SprayRand = {Angle(-0.45, -0.25, 0), Angle(-0.55, 0.25, 0)}
SWEP.AnimShootMul = 4.5
SWEP.AnimShootHandMul = 2.5
SWEP.WorldPos = Vector(2.5, -1.5, -1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(-90, -0, 0)
SWEP.lengthSub = 20
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor6", Vector(2.1,0.7,0), {}},
		[2] = {"supressor8", Vector(0,0,0), {}},
		["mount"] = Vector(0.12,0.2,-0.08),
		["mountAngle"] = Angle(0,0,0)
	},
}

SWEP.ShockMultiplier = 2

SWEP.DistSound = "weapons/arccw_ur/deagle/fire_dist.ogg"
SWEP.holsteredBone = "ValveBiped.Bip01_Pelvis"
SWEP.holsteredPos = Vector(-2, 5, 3.5)
SWEP.holsteredAng = Angle(20, -90, -90)
SWEP.shouldntDrawHolstered = true

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 7.5

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(114,Vector(-0.97*self.shooanim ,0 ,0 ),false)
	end
end

SWEP.punchmul = 5
SWEP.punchspeed = 1
SWEP.podkid = 3

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(-3,-1,-5),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-2,-1,-3),
	Vector(0,0,0),
	"reloadend",
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(30,-10,0),
	Angle(60,-20,0),
	Angle(70,-40,0),
	Angle(90,-30,0),
	Angle(40,-20,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(-2,0,0),
	Vector(-1,0,0),
	Vector(0,0,0)
}
SWEP.ReloadAnimRHAng = {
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
	Angle(15,2,20),
	Angle(15,2,20),
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(5,15,15),
	Angle(-5,21,14),
	Angle(-5,21,14),
	Angle(5,20,13),
	Angle(5,22,13),
	Angle(1,22,13),
	Angle(1,21,13),
	Angle(2,22,12),
	Angle(-5,21,16),
	Angle(-5,22,14),
	Angle(-4,23,13),
	Angle(7,22,8),
	Angle(7,12,3),
	Angle(2,6,1),
	Angle(0,0,0)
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
