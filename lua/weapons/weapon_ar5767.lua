SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "AR-57"
SWEP.Author = "AR57 LLC."
SWEP.Instructions = "Submachine gun chambered in 5.7x28 mm\n\nRate of fire 900 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_smg_p90.mdl"
SWEP.WorldModelFake = "models/weapons/arccw/c_uc_ar57.mdl"
SWEP.FakePos = Vector(-3.8, 3.5, 7.8)
SWEP.FakeAng = Angle(0, 0.3, 3)
SWEP.AttachmentPos = Vector(0,2.2,-28)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeAttachment = "1"
SWEP.FakeBodyGroups = "0000810000"
SWEP.ZoomPos = Vector(0, 0.6724, 7.1886)
SWEP.stupidgun = true

SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(2,12,10)
SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.FakeEjectBrassATT = "2"
SWEP.FakeViewBobBone = "CAM_Homefield"

SWEP.FakeReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.31] = "weapons/tfa_ins2/mwr_p90/wpfoly_p90_reload_clipout_v1.wav",
	[0.4] = "weapons/universal/uni_crawl_l_02.wav",
	[0.85] = "weapons/tfa_ins2/mwr_p90/wpfoly_p90_reload_clipin_v1.wav",
	[0.99] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/tfa_ins2/mwr_p90/wpfoly_p90_reload_clipout_v1.wav",
	[0.4] = "weapons/universal/uni_crawl_l_02.wav",
	[0.7] = "weapons/tfa_ins2/mwr_p90/wpfoly_p90_reload_clipin_v1.wav",
	[0.91] = "weapons/tfa_ins2/mwr_p90/wpfoly_p90_reload_chamber_v1.wav",
	[1.01] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.MagModel = "models/weapons/arccw/c_uc_ar57.mdl"
SWEP.lmagpos = Vector(-0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(2.7,20.5,1.5)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70

SWEP.FakeMagDropBone = 62

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

if CLIENT then
	local vector_full = Vector(1,1,1)
	SWEP.FakeReloadEvents = {
		[0.4] = function(self,timeMul)
			if self:Clip1() < 1 then
				local ent = hg.CreateMag( self, Vector(80,100,20),  self.FakeBodyGroups or "0", true )
				for i = 0, ent:GetBoneCount() - 1 do
					ent:ManipulateBoneScale(i, vector_origin)
				end
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(-0,-450,0))
				end

				ent:ManipulateBoneScale(62, vector_full)
				self:GetWM():ManipulateBoneScale(62, vector_origin)
			end
		end,
		[0.52] = function(self,timeMul)
			self:GetWM():ManipulateBoneScale(62, vector_full)
		end,
	}
end

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) and isstring(self.FakeBodyGroups) then
		self:GetWM():SetBodyGroups(self.FakeBodyGroups)
	end
end
SWEP.FakeVPShouldUseHand = false

SWEP.weaponInvCategory = 1
SWEP.CustomEjectAngle = Angle(0, 0, 90)
SWEP.Primary.ClipSize = 50
SWEP.Primary.DefaultClip = 50
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.7x28 mm"

SWEP.CustomShell = "57x28"

SWEP.ScrappersSlot = "Primary"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 32
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 25
SWEP.Primary.Sound = {"weapons/tfa_ins2/mwr_p90/p90_fire1.wav", 75, 120, 130}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/m14/handling/m14_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.066
SWEP.ReloadTime = 4.5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/p90/magout.wav",
	"none",
	"pwb2/weapons/p90/magin.wav",
	"pwb2/weapons/p90/bolt.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "pcf_jack_mf_mrifle1"

SWEP.LocalMuzzlePos = Vector(22,0.8,4.9)
SWEP.LocalMuzzleAng = Angle(-0.23,0.5,0)
SWEP.WeaponEyeAngles = Angle(-0,0,0)
SWEP.HoldType = "rpg"

SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.Penetration = 10
SWEP.Spray = {}
for i = 1, 50 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.01, math.cos(i * 8) * 0.02, 0) * 2
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/newernewer/sin_shlyhi.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/inventory/newernewer/sin_shlyhi.png"

SWEP.Ergonomics = 1.05
SWEP.WorldPos = Vector(-7, 0, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0.7, 27.8, 2.2)
SWEP.attAng = Angle(0, 0.4, -90)
SWEP.lengthSub = 30
SWEP.handsAng = Angle(-10, 8, 0)
SWEP.DistSound = "mp5k/mp5k_dist.wav"

SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny","ironsight"},
		["mount"] = {ironsight = Vector(-14.5, 2, 0.0), picatinny = Vector(-16, 2, 0.00)},
	},
	grip = {
		["mount"] = Vector(9, 0.65, 0.01),
		["mountType"] = "picatinny"
	},
	barrel = {
		[1] = {"supressor4", Vector(0,0.6,0.1), {}},
		[2] = {"supressor8", Vector(0,0.1,0.07), {}},
		["mount"] = Vector(-1.6,0.0,-0.065),
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.2,0.35), {}},

		["mount"] = {["picatinny_small"] = Vector(10, 0.05, -2.1),["picatinny"] = Vector(13.2,0.9,0)},
		["mountAngle"] = {["picatinny_small"] = Angle(-1.15, -0.15, -180),["picatinny"] = Angle(0.0, 0.25, 0)},
		["mountType"] = {"picatinny_small","picatinny"},
		["removehuy"] = {
			["picatinny"] = {
			},
			["picatinny_small"] = {
			}
		}
	}
}

SWEP.StartAtt = {"ironsight1"}

SWEP.weight = 2.5

SWEP.RHPos = Vector(6,-7.5,3.5)
SWEP.RHAng = Angle(0,-10,90)
SWEP.LHPos = Vector(5,0,-3.5)
SWEP.LHAng = Angle(-15,-10,-90)
SWEP.ShootAnimMul = 3.5

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-2, 9, -4)
SWEP.holsteredAng = Angle(210, 0, 180)
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.shooanim = Lerp(FrameTime()*15,self.shooanim or 0,self.ReloadSlideOffset)
		vec[1] = 0
		vec[2] = 0
		vec[3] = -1.2*self.shooanim
		wep:ManipulateBonePosition(60,vec,false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-5,0,5),
	Vector(-6,2,7),
	Vector(-5,4,1),
	Vector(-5,4,-7),
	Vector(-5,4,-15),
	Vector(-6,2,7),
	Vector(-5,0,5),
	Vector(-5,0,5),
	Vector(-4,0,4),
	Vector(-4,0,3),
	Vector(-3,0,3),
	"fastreload",
	Vector(12,4,2),
	Vector(8,4,2),
	Vector(-8,4,2),
	"reloadend",
	Vector(0,0,0),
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
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,-90,90),
	Angle(0,-90,90),
	Angle(0,-90,90),
	Angle(0,-90,90),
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
	Angle(0,0,0),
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
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 0}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(25,35,25),
	Angle(25,35,26),
	Angle(25,35,27),
	Angle(25,35,26),
	Angle(25,35,25),
	Angle(25,35,24),
	Angle(25,35,25),
	Angle(-5,-15,-15),
	Angle(-10,-5,-15),
	Angle(15,-15,-15),
	Angle(0,24,-23),
	Angle(0,25,-22),
	Angle(-15,24,-25),
	Angle(-15,25,-23),
	Angle(5,0,2),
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
