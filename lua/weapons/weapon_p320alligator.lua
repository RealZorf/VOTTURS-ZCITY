SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = [["Alligator Snapper"]]
SWEP.Author = "Kendo Tactical Arms"
SWEP.Instructions = "A reliable semi-automatic 9x19 mm handgun. The full-sized frame and compact slide improve the overall fit of the compensator."
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pist_fiveseven.mdl"
SWEP.WorldModelFake = "models/weapons/ridge/re9/pistols/chands_alligator.mdl"
SWEP.FakePos = Vector(-16.5, 4.5, 3.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "muzzleflash1"
SWEP.FakeEjectBrassATT = "case"

SWEP.FakeVPShouldUseHand = true

SWEP.CantFireFromCollision = true

function SWEP:OnCantReload()
	if self.Inspecting and self.Inspecting > CurTime() then return end
	if self:Clip1() >= 1 then
		self.Inspecting = CurTime() + 4
		self:PlayAnim("inspect",4,false,function(self)
			self:PlayAnim("idle",1)
		end,false,true)
	else
		self.Inspecting = CurTime() + 6.5
		self:PlayAnim("inspect_empty",6.5,false,function(self)
			self:PlayAnim("idle",1)
		end,false,true)
	end
end
local vector_full = Vector(1, 1, 1)
SWEP.AnimsEvents = {
	["inspect"] = {
		[0.0] = function(self)
			for i = 47, 49 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 50, 52 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.1] = function(self)
			self:EmitSound("weapons/m9/m9_maghit.wav",55)
		end,
		[0.35] = function(self)
			self:EmitSound("weapons/m9/m9_boltback.wav",55)
		end,
		[0.55] = function(self)
			self:EmitSound("weapons/m9/m9_boltrelease.wav",55)
		end,
		[0.8] = function(self)
			self:EmitSound("universal/uni_crawl_r_04.wav",55)
		end,
	},
	["inspect_empty"] = {
		[0.0] = function(self)
			for i = 47, 49 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 50, 52 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.1] = function(self)
			self:EmitSound("weapons/m9/m9_magout.wav",55)
		end,
		[0.3] = function(self)
			self:EmitSound("weapons/m9/m9_boltrelease.wav",55)
		end,
		[0.4] = function(self)
			self:EmitSound("universal/uni_crawl_r_04.wav",55)
		end,
		[0.55] = function(self)
			self:EmitSound("zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav",55)
		end,
		[0.65] = function(self)
			self:EmitSound("weapons/universal/uni_pistol_draw_01.wav",55)
		end,
		[0.7] = function(self)
			self:EmitSound("weapons/m9/m9_magin.wav",55)
		end,
		[0.75] = function(self)
			self:EmitSound("weapons/m9/m9_maghit.wav",55)
		end,
		[0.8] = function(self)
			self:EmitSound("universal/uni_crawl_r_02.wav",55)
		end,
		[0.85] = function(self)
			self:EmitSound("weapons/m9/m9_boltback.wav",55)
		end,
		[0.9] = function(self)
			self:EmitSound("universal/uni_crawl_r_01.wav",55)
		end,
	},
	["idle_dry"] = {
		[0.0] = function(self)
			self:AttachAnim()
		end
	},
}

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload_ammo1",
	["reload_empty"] = "reload_ammo_empty",
	["unload"] = "idle_dry",
	["reload_unloaded"] = "reload_ammo_empty",
}
SWEP.UnloadAnimTime = 1

SWEP.FakeReloadSounds = {
	[0.2] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.35] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",
	[0.5] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.65] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.82] = "weapons/universal/uni_pistol_holster.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",
	[0.5] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.6] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.8] = "zcitysnd/sound/weapons/m9/handling/m9_boltrelease.wav",
}

SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/weapons/ridge/re9/pistols/w_alligator_mag.mdl"
SWEP.lmagpos = Vector(0,0,-0.0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,0,0)
SWEP.lmagang2 = Angle(90,0,-90)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.15] = function( self )
			for i = 47, 49 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 50, 52 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.27] = function( self )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(0,-30,5) )
				for i = 47, 49 do
					self:GetWM():ManipulateBoneScale(i, vector_origin)
				end
			end
		end,
		[0.4] = function( self )
			if self:Clip1() < 1 then
				for i = 47, 49 do
					self:GetWM():ManipulateBoneScale(i, vector_full)
				end
			end
		end,
		[0.22] = function( self )
			if self:Clip1() >= 1 then
				for i = 50, 52 do
					self:GetWM():ManipulateBoneScale(i, vector_full)
				end
			end
		end,
		[0.85] = function( self )
			if self:Clip1() >= 1 then
				for i = 47, 49 do
					self:GetWM():ManipulateBoneScale(i, vector_origin)
				end
			end
		end,
	}
end

SWEP.FakeMagDropBone = 47

function SWEP:ModelCreated(model)
	model:ManipulateBoneScale(50, vector_origin)
	model:ManipulateBoneScale(51, vector_origin)
	model:ManipulateBoneScale(52, vector_origin)
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/huesos.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_p320alligator.png"

SWEP.CustomShell = "9x19"

SWEP.weight = 1

SWEP.ScrappersSlot = "Secondary"

SWEP.weaponInvCategory = 2
SWEP.ShellEject = "EjectBrass_9mm"
SWEP.Primary.ClipSize = 21
SWEP.Primary.DefaultClip = 21
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 22
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/hndg_glock17/glock_fire_01.wav", 75, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 55, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Force = 22
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 4.5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/fnp45/clipout.wav",
	"none",
	"none",
	"none",
	"pwb/weapons/fnp45/clipin.wav",
	"pwb/weapons/fnp45/sliderelease.wav",
	"none",
	"none",
	"none",
	"none"
}
SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.ZoomPos = Vector(0, 0.0428, 1.8326)
SWEP.RHandPos = Vector(-4, 0, -3)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.01, -0.01, 0), Angle(-0.02, 0.01, 0)}
SWEP.Ergonomics = 1.3
SWEP.Penetration = 7

SWEP.punchmul = 1.0
SWEP.punchspeed = 5
SWEP.WorldPos = Vector(2.9, -1.2, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0, 1.15, 6.45)
SWEP.attAng = Angle(0, -0.0, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, 1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor3", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(3.5,-0.2,0), {}},

		["mount"] = Vector(-0.8,0.5,0.05),
	},
	sight = {
		["mountType"] = {"pistolmount"},
		["mount"] = {["pistolmount"] = Vector(-5.5, -0.55, 0.1)},
		["mountAngle"] = Angle(0,0,0),
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.45,0.3,0.2), {}},

		["mount"] = Vector(12, -1.6, -0.965),
		["mountAngle"] = Angle(0.0, -1.05, 90),
		["mountType"] = "picatinny_small"
	},
}

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 1
SWEP.SightSlideOffset = 1.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,self.ReloadSlideOffset)
		wep:ManipulateBonePosition(42,Vector(-0.92*self.shooanim, 0,-0 ),false)
	end
end

function SWEP:OwnerChanged()
	if !IsValid(self:GetWM()) then return end

	self:PlayAnim( self:Clip1() < 1 and "idle_dry" or "idle",10,nil,nil,nil,true)
end

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		if self:Clip1() < 2 then
			self:PlayAnim("shoot1_dry",1,nil,false)
		end
	end
end
local vector_full = Vector(1, 1, 1)
function SWEP:AnimHoldPost()
	if CLIENT then
		if self:Clip1() < 1 and not self.reload then
			for i = 48, 49 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
			self:GetWM():ManipulateBoneScale(53, vector_origin)
		end
		if self:Clip1() >= 1 and not self.reload then
			for i = 48, 49 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			self:GetWM():ManipulateBoneScale(53, vector_full)
		end
	end
end

SWEP.LocalMuzzlePos = Vector(5.0,0.065,1.15)
SWEP.LocalMuzzleAng = Angle(0.15,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.podkid = 0.7

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(-3,-1,-5),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-2,-1,-3),
	"fastreload",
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
	Angle(6,0,5),
	Angle(15,0,14),
	Angle(16,0,16),
	Angle(4,0,12),
	Angle(-6,0,-2),
	Angle(-15,7,-15),
	Angle(-16,18,-35),
	Angle(-17,17,-42),
	Angle(-18,16,-44),
	Angle(-14,10,-46),
	Angle(-2,2,-4),
	Angle(0,0,0)
}
