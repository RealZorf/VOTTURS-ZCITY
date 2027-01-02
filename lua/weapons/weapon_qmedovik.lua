SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Q Honey Badger"
SWEP.Author = "Q, LLC."
SWEP.Instructions = "The Honey Badger is an AR-pattern personal defense weapon, designed primarily for use in a suppressed configuration. It is chambered in .300 AAC Blackout. In 2017, Kevin Brittingham founded a new company. Along with suppressors and a bolt-action rifle of their design, the company has also developed and marketed an improved Honey Badger."
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_m4a1.mdl"
SWEP.WorldModelFake = "models/uc/badger.mdl"

SWEP.FakePos = Vector(-10, 3.3, 6.5)
SWEP.FakeAng = Angle(0, 0, 0.0)
SWEP.AttachmentPos = Vector(3.8,2.1,-27.8)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.FakeBodyGroups = "00200100000"
SWEP.ZoomPos = Vector(0, -0.0264, 5.5208)
SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.29] = "weapons/arccw_ud/m16/grab.ogg",
	[0.34] = "weapons/arccw_ud/m16/magout_empty.ogg",
	[0.38] = "weapons/ak74/ak74_magout_rattle.wav",

	[0.54] = "weapons/arccw_ud/m16/magin.ogg",
	[0.81] = "weapons/universal/uni_crawl_l_03.wav",
	[0.99] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.20] = "weapons/universal/uni_crawl_l_03.wav",
	[0.23] = "weapons/arccw_ud/m16/magout_empty.ogg",
	[0.30] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.45] = "weapons/arccw_ud/m16/grab.ogg",
	[0.5] = "weapons/arccw_ud/m16/magin.ogg",

	[0.82] = "weapons/arccw_ud/m16/chamber_press.ogg",
	[1.01] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressorbadger", Vector(0,0,0), {}},
		["mount"] = Vector(-1,-0.2,0.0),
	},
	sight = {
		["mountType"] = {"picatinny","ironsight"},
		["mount"] = {ironsight = Vector(-13.2, 1.2, 0.0), picatinny = Vector(-10.7, 1.25, 0.00)},
	},
	grip = {
		["mount"] = Vector(11.5, 0.3, 0.0),
		["mountType"] = "picatinny"
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.35), {}},

		["mount"] = {["picatinny_small"] = Vector(10.75, -0.2, -2.1),["picatinny"] = Vector(12.7,0.2,0)},
		["mountAngle"] = {["picatinny_small"] = Angle(-0.92, -0.25, -180),["picatinny"] = Angle(0.0, 0.25, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["removehuy"] = {
			["picatinny"] = {
			},
			["picatinny_small"] = {
			}
		}
	}
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(3.5,13,7)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.FakeMagDropBone = 42

if CLIENT then
	local vector_full = Vector(1,1,1)
	SWEP.MagModel = "models/uc/badger.mdl"
	SWEP.FakeReloadEvents = {
		[0.27] = function(self,timeMul)
			if self:Clip1() < 1 then
				local ent = hg.CreateMag( self, Vector(0,-50,10), self.FakeBodyGroups or "0", true)
				for i = 0, ent:GetBoneCount() - 1 do
					ent:ManipulateBoneScale(i, vector_origin)
				end
				ent:ManipulateBoneScale(42, vector_full)
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(-450,0,0))
				end

				self:GetWM():ManipulateBoneScale(42, vector_origin)
				self:GetWM():ManipulateBoneScale(43, vector_origin)
				self:GetWM():ManipulateBoneScale(44, vector_origin)
				self:GetWM():ManipulateBoneScale(45, vector_origin)
			end
		end,
		[0.45] = function(self,timeMul)
			self:GetWM():ManipulateBoneScale(42, vector_full)
			self:GetWM():ManipulateBoneScale(43, vector_full)
			self:GetWM():ManipulateBoneScale(44, vector_full)
			self:GetWM():ManipulateBoneScale(45, vector_full)
		end,
		[0.34] = function(self,timeMul)
			if self:Clip1() >= 1 then
				local ent = hg.CreateMag( self, Vector(0,0,-10), self.FakeBodyGroups or "0", true)
				for i = 0, ent:GetBoneCount() - 1 do
					ent:ManipulateBoneScale(i, vector_origin)
				end
				ent:ManipulateBoneScale(42, vector_full)
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(150,0,0))
				end

				self:GetWM():ManipulateBoneScale(42, vector_origin)
				self:GetWM():ManipulateBoneScale(43, vector_origin)
				self:GetWM():ManipulateBoneScale(44, vector_origin)
				self:GetWM():ManipulateBoneScale(45, vector_origin)
			end
		end,
	}
end

SWEP.StartAtt = {"ironsight1", "supressorbadger"}

SWEP.FakeVPShouldUseHand = false

SWEP.weaponInvCategory = 1
SWEP.CustomEjectAngle = Angle(0, 0, 90)
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = ".300 AAC Blackout"

SWEP.CustomShell = "556x45"

SWEP.ScrappersSlot = "Primary"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 48
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 48
SWEP.Primary.Sound = {"weapons/mk18/mk18_fp.wav", 75, 120, 140}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/ak74/handling/ak74_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.SupressedSound = {"weapons/mk18/mk18_suppressed_tp.wav", 65, 90, 100}
SWEP.Primary.Wait = 0.068
SWEP.ReloadTime = 4
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/akp/ak47/ak47_magout.wav",
	"none",
	"weapons/tfa_ins2/akp/ak47/ak47_magin.wav",
	"weapons/tfa_ins2/akp/aks74u/aks_boltback.wav",
	"weapons/tfa_ins2/akp/aks74u/aks_boltrelease.wav",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "pcf_jack_mf_mrifle1"

SWEP.LocalMuzzlePos = Vector(13,-0.0,3.1)
SWEP.LocalMuzzleAng = Angle(-0.2,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.HoldType = "rpg"

SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.Penetration = 17.5
SWEP.Spray = {}
for i = 1, 30 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.02, math.cos(i * i) * 0.02, 0) * 2.5
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/weapon_lynx")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_qmedovik.png"

SWEP.Ergonomics = 1.12
SWEP.WorldPos = Vector(5, -0.8, -1.1)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-2.8, -2, 27.8)
SWEP.attAng = Angle(0, 0.4, 0)
SWEP.lengthSub = 25
SWEP.handsAng = Angle(1, -1.5, 0)
SWEP.DistSound = "m16a4/m16a4_dist.wav"

SWEP.weight = 3

SWEP.RHPos = Vector(3,-6,3.5)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(15,1,-3.3)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.ShootAnimMul = 4.5
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.shooanim = Lerp(FrameTime()*15,self.shooanim or 0,self.ReloadSlideOffset)
		vec[1] = 0
		vec[2] = 2 * self.shooanim
		vec[3] = 0
		wep:ManipulateBonePosition(48,vec,false)
	end
end

SWEP.DOZVUK = true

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
