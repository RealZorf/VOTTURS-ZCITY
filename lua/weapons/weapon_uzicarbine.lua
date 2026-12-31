SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Uzi carbine"
SWEP.Author = "Action Arms"
SWEP.Instructions = "The Uzi carbine is similar in appearance to the 9x19 mm Uzi submachine gun. The Uzi carbine is fitted with a 400-millimetre (16 in) barrel, to meet the minimum rifle barrel length requirement for civilian sales in the United States."
SWEP.Category = "Weapons - Carbines"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/tfa_ins2/w_uzi.mdl"
SWEP.WorldModelFake = "models/weapons/arccw/c_ud_uzi.mdl"
SWEP.FakePos = Vector(-20, 3.2, 6.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0,0,-0.2)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.Primary.Sound = {"sounds_zcity/uzi/close.wav", 75, 120, 130}
SWEP.FakeAttachment = "1"
SWEP.FakeEjectBrassATT = "2"
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload_16",
	["reload_empty"] = "reload_empty_16",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40
SWEP.punchmul = 1
SWEP.FakeBodyGroups = "0110000000"
SWEP.punchspeed = 3.5
SWEP.FakeReloadSounds = {
	[0.25] = "weapons/universal/uni_crawl_l_03.wav",
	[0.35] = "weapons/mp40/handling/mp40_magrelease.wav",
	[0.4] = "weapons/mp40/handling/mp40_magout.wav",

	[0.60] = "weapons/universal/uni_crawl_l_02.wav",
	[0.7] = "weapons/mp40/handling/mp40_magin.wav",
	[0.85] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",

	[0.80] = "weapons/universal/uni_crawl_l_02.wav",
	[0.25] = "weapons/mp40/handling/mp40_magrelease.wav",
	[0.35] = "weapons/mp40/handling/mp40_magout.wav",
	[0.7] = "weapons/mp40/handling/mp40_magin.wav",
	[0.45] = "weapons/universal/uni_crawl_l_05.wav",
	[0.85] = "weapons/mp40/handling/mp40_boltback.wav",
	[0.9] = "weapons/tfa_ins2/cz805/boltforward.wav",
	[1.02] = "weapons/universal/uni_crawl_l_04.wav",
}
local vector_full = Vector(1, 1, 1)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.25] = function( self )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(54, vector_full)
			end
		end,
		[0.91] = function( self )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(49, vector_origin)
				self:GetWM():ManipulateBoneScale(50, vector_origin)
				self:GetWM():ManipulateBoneScale(51, vector_origin)
				self:GetWM():ManipulateBoneScale(52, vector_origin)
				self:GetWM():ManipulateBoneScale(53, vector_origin)
			end
		end,
		[1.14] = function( self )
			self:GetWM():ManipulateBoneScale(49, vector_full)
			self:GetWM():ManipulateBoneScale(50, vector_full)
			self:GetWM():ManipulateBoneScale(51, vector_full)
			self:GetWM():ManipulateBoneScale(52, vector_full)
			self:GetWM():ManipulateBoneScale(53, vector_full)
			self:GetWM():ManipulateBoneScale(54, vector_origin)
			self:PlayAnim("idle",1,false)
		end,
		[0.15] = function( self )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(49, vector_origin)
				self:GetWM():ManipulateBoneScale(50, vector_origin)
				self:GetWM():ManipulateBoneScale(51, vector_origin)
				self:GetWM():ManipulateBoneScale(52, vector_origin)
				self:GetWM():ManipulateBoneScale(53, vector_origin)
				self:GetWM():ManipulateBoneScale(54, vector_full)
			end
		end,
		[0.41] = function( self )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(20,15,0) )
				self:GetWM():ManipulateBoneScale(54, vector_origin)
			end
		end,
		[0.55] = function( self )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(54, vector_full)
			end
		end,
	}
end

SWEP.stupidgun = true

function SWEP:RevertMag()
	local wm = self:GetWM()
	if IsValid(wm) and wm:GetManipulateBoneScale(49):IsEqualTol(vector_origin, 0.1) then
		wm:ManipulateBoneScale(49, vector_full)
		wm:ManipulateBoneScale(50, vector_full)
		wm:ManipulateBoneScale(51, vector_full)
		wm:ManipulateBoneScale(52, vector_full)
		wm:ManipulateBoneScale(53, vector_full)
		wm:ManipulateBoneScale(54, vector_origin)
	end
end

function SWEP:ModelCreated(model)
	model:ManipulateBoneScale(54, vector_origin)
	model:SetBodyGroups(self.FakeBodyGroups)
end

SWEP.FakeMagDropBone = 54
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(-1,0,0)
SWEP.lmagang2 = Angle(180,180,70)
SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_cold_war_mp2a1")
SWEP.IconOverride = "entities/zcity/weapon_uzicarbine.png"
SWEP.weight = 2.5
SWEP.ScrappersSlot = "Secondary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "9x19"
SWEP.Primary.ClipSize = 16
SWEP.Primary.DefaultClip = 16
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 20
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 20
SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(-1,3,5)
SWEP.animposmul = 1.5
SWEP.Primary.Wait = 0.11
SWEP.ReloadTime = 3.5
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(-5.8,0.2,-0.1), {}},
		["mount"] = Vector(-0,0.565,0.05),
	},
}
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/uzi/clipout.wav",
	"none",
	"none",
	"pwb/weapons/uzi/clipin.wav",
	"none",
	"none",
	"weapons/tfa_ins2/mp7/boltback.wav",
	"pwb2/weapons/vectorsmg/boltrelease.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.3296, 4.5749)
SWEP.RHandPos = Vector(-15, 0, 3)
SWEP.LHandPos = false
SWEP.Spray = {}
for i = 1, 16 do
	SWEP.Spray[i] = Angle(-0.01 - math.cos(i) * 0.01, math.cos(i * 5) * 0.01, 0) * 0.4
end

SWEP.LocalMuzzlePos = Vector(18,0.36,2.5)
SWEP.LocalMuzzleAng = Angle(-0.0,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Ergonomics = 1
SWEP.OpenBolt = false
SWEP.Penetration = 7
SWEP.WorldPos = Vector(3, -1.2, -1.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(6.5, 0.0, -0.0)
SWEP.attAng = Angle(0, 0, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "mp5k/mp5k_dist.wav"
SWEP.AnimShootMul = 0.4
SWEP.AnimShootHandMul = 0.01

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-0.5, 7.5, -0)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.RHPos = Vector(10,-6.5,3.5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(8,-0.1,-3.5)
SWEP.LHAng = Angle(-110,-90,-90)
function SWEP:AnimHoldPost(model)
	self:BoneSet("l_finger0", Vector(0, 0, 0), Angle(10, -12, 0))
end
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(46,Vector(0 ,0 ,2.0+-0.75*self.shooanim),false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,5,-5),
	Vector(-4,10,-5),
	Vector(-15,15,-25),
	Vector(-4,10,-5),
	Vector(0,5,-5),
	"fastreload",
	Vector(-1,-5,4),
	Vector(-1,-5,-5),
	Vector(-3,0,0),
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
	Angle(0,0,90),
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
	Angle(0,0,45),
	Angle(15,0,45),
	Angle(0,5,45),
	Angle(0,2,42),
	Angle(-5,0,15),
	Angle(10,0,-15),
	Angle(-15,0,-10),
	Angle(5,0,-0),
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
