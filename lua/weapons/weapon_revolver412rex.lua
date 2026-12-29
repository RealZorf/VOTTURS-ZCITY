SWEP.Base = "weapon_revolver2"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "MP-412 REX"
SWEP.Author = "Izhevsk Mechanical Plant"
SWEP.Instructions = "Revolver chambered in .357 Magnum and compatible with .38 Special"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_357.mdl"
SWEP.WorldModelFake = "models/weapons/private_arsenals/c_mp412.mdl"

SWEP.FakePos = Vector(-19.0, 4.85, 4.5)
SWEP.FakeAng = Angle(-0.15, 0, 1)
SWEP.AttachmentPos = Vector(0,0,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 70

SWEP.AmmoTypes2 = {
	[".357 Magnum"] = {
		[1] = {".357 Magnum"},
		[2] = {".38 Special"},
	},
}

function SWEP:RevolverPostInit()
	self.FakeEmptyReloadSounds = {
		[0.2] = "weapons/universal/uni_crawl_l_03.wav",
		[0.3] = "weapons/arccw_ur/sw586/cylinder_out.ogg",
		[0.40] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
		[0.52] = "weapons/universal/uni_crawl_l_01.wav",
		[0.70] = "weapons/tfa_ins2/thanez_cobra/revolver_speed_loader_insert_01.wav",
		[0.90] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
	}
	self.FakeReloadSounds = {
		[0.2] = "weapons/universal/uni_crawl_l_03.wav",
		[0.3] = "weapons/arccw_ur/sw586/cylinder_out.ogg",
		[0.40] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
		[0.52] = "weapons/universal/uni_crawl_l_01.wav",
		[0.70] = "weapons/tfa_ins2/thanez_cobra/revolver_speed_loader_insert_01.wav",
		[0.90] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
	}

	function self:DrawPost()
	end
end

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	SWEP.FakeReloadEvents = {
		[0.2] = function( self, timeMul )
			for i = 114, 119 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.48] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(111)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 114, 119 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.55] = function( self )
			for i = 114, 120 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.5] = function( self )
			for i = 99, 108 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 99, 108 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.9] = function( self )
			for i = 99, 108 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 104, 108 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.85] = function( self )
			self:GetWM():ManipulateBoneScale(120, vector_origin)
		end,
	}

	function SWEP:ModelCreated(model)
		self:GetWM():ManipulateBoneScale(120, vector_origin)
	end
end
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
SWEP.NoIdleLoop = true

SWEP.WepSelectIcon2 = Material("vgui/inventory/newernewer/412_rex_son.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/inventory/newernewer/412_rex_son.png"

SWEP.PPSMuzzleEffect = "muzzleflash_pistol_rbull"

SWEP.weight = 2.5

SWEP.ScrappersSlot = "Secondary"

SWEP.LocalMuzzlePos = Vector(3.95,1,3.0)
SWEP.LocalMuzzleAng = Angle(0.2,-0.1,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weaponInvCategory = 2
SWEP.ShellEject = false
SWEP.ShellEject2 = "EjectBrass_57"
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 6
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".357 Magnum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 45
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 30
SWEP.Primary.Sound = {"homigrad/weapons/pistols/deagle-1.wav", 75, 90, 100}
SWEP.SupressedSound = {"weapons/tfa_ins2/usp_tactical/fp_suppressed1.wav", 65, 90, 100}
SWEP.Primary.Wait = 0.22
SWEP.ReloadTime = 5.0
SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.AimHold = "revolver"
SWEP.ZoomPos = Vector(0, 0.9789, 3.8431)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.1, -0.2, 0), Angle(-0.2, 0.2, 0)}
SWEP.AnimShootMul = 5
SWEP.AnimShootHandMul = 30
SWEP.Ergonomics = 1
SWEP.OpenBolt = true
SWEP.Penetration = 10

SWEP.CustomShell = "10mm"

function SWEP:PostFireBullet(bullet)
	SlipWeapon(self, bullet)
end

SWEP.punchmul = 15
SWEP.punchspeed = 0.5
SWEP.podkid = 3

SWEP.WorldPos = Vector(4.5, -1.6, -1.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(0, 0, 90)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, -1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.RHPos = Vector(12,-5,4)
SWEP.RHAng = Angle(5,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",
	"none",
	"none",
	"weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	"none",
	"none",
	"none",
	"weapons/tfa_ins2/thanez_cobra/revolver_speed_loader_insert_01.wav",
	"none",
	"weapons/tfa_ins2/thanez_cobra/revolver_close_chamber.wav",
	"none",
	"none",
	"none"
}

function SWEP:AnimHoldPost(model)
end

local magnumSound = {"homigrad/weapons/pistols/deagle-1.wav", 75, 90, 100}
local specialSound = {"zcitysnd/sound/weapons/revolver/revolver_fp.wav", 75, 90, 100}

function SWEP:ThinkAdd()
	local magnum = self.Primary.Ammo == ".357 Magnum"
	self.AnimShootMul = magnum and 10 or 4
	self.AnimShootHandMul = magnum and 45 or 2
	self.punchmul = magnum and 15 or 5
	self.punchspeed = magnum and 0.8 or 1
	self.podkid = magnum and 3.5 or 2.5
	self.Penetration = 10
	self.Primary.Force = 30
	self.Primary.Damage = magnum and 45 or 40
	self.Primary.Sound = magnum and magnumSound or specialSound
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(4,1,2),
	Vector(3,0,1),
	Vector(-5,3,-4),
	Vector(-7,1,3),
	Vector(5,2,-2),
	Vector(0,0,0),
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,-40),
	Angle(0,0,-50),
	Angle(0,0,-30),
	Angle(-25,35,-20),
	Angle(-35,25,-10),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,5,-25),
	Angle(-15,5,-15),
	Angle(-20,5,5),
	Angle(-12,0,-15),
	Angle(-5,0,-20),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(-5,-5,65),
	Angle(0,0,15),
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
