SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Bastard"
SWEP.Author = "Unknown..."
SWEP.Instructions = "The Bastard is 5.45x39 mm carbine and a machine pistol that was created from scrap."
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/krycek/metro_2k33/v_metro_ubludok.mdl"
SWEP.FakePos = Vector(-15.5, 6.4, 7.2)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-2,2.2,-26.9)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeScale = 1
SWEP.FakeAttachment = "1"
SWEP.FakeBodyGroups = "00000"

SWEP.FakeEjectBrassATT = "2"
SWEP.FakeReloadSounds = {
	[0.25] = "weapons/arccw_ur/dbs/mech-01.ogg",
	[0.27] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.7] = "weapons/arccw_ur/1911/mech.ogg",
	[0.9] = "weapons/aks74u/aks_magin.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.3] = "weapons/arccw_ur/1911/slidedrop.ogg",
	[0.32] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.6] = "weapons/arccw_ur/1911/mech.ogg",
	[0.77] = "weapons/aks74u/aks_magin.wav",
	[0.95] = "weapons/aks74u/aks_boltback.wav",
	[1.00] = "weapons/aks74u/aks_boltrelease.wav"
}

local function UpdateVisualBullets(mdl,count)
	if not IsValid(mdl) then return end
	for i = 0, 30 do
		local boneid = 34 - i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end

local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
SWEP.MagModel = "models/weapons/tfa_ins2/c_mwr_p90.mdl"
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.29] = function( self )
			if self:Clip1() >= 1 then
				local ent = hg.CreateMag( self, Vector(0,-30,5) )
				for i = 0, ent:GetBoneCount() - 1 do
					ent:ManipulateBoneScale(i, vector_origin)
				end

				ent:ManipulateBoneScale(14, vector_full)
				ent:ManipulateBoneScale(15, vector_full)
				for i = 2, 32 do
					self:GetWM():ManipulateBoneScale(i, vecPochtiZero)
				end
			end
		end,
		[0.5] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(94, vecPochtiZero)
				UpdateVisualBullets(self:GetWM(),math.min(self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType()) + self:Clip1(),30))
				self:UpdateMagazinePose( math.min(self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType()) + self:Clip1(),30) )
				self:GetWM():ManipulateBoneScale(113, vecPochtiZero)
				self:GetWM():ManipulateBoneScale(2, vector_full)
			end
		end,
		[0.15] = function( self, timeMul )
			if self:Clip1() < 1 then
				for i = 3, 32 do
					self:GetWM():ManipulateBoneScale(i, vecPochtiZero)
				end
			end
		end,
		[0.45] = function( self, timeMul )
			if self:Clip1() < 1 then
				UpdateVisualBullets(self:GetWM(), math.min(self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType()) + self:Clip1(),30))
				self:UpdateMagazinePose( math.min(self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType()) + self:Clip1(),30) )
			end
		end,
	}
end

if CLIENT then
	function SWEP:ThinkAdd()
		local wm = self:GetWM()
		if IsValid(wm) then wm:SetBodyGroups(self:HasAttachment("sight") and "01000" or self.FakeBodyGroups) end
	end
end

SWEP.lmagpos = Vector(-3.2,-5,-12)
SWEP.lmagang = Angle(0,0,90)
SWEP.lmagpos2 = Vector(3,3,-12.3)
SWEP.lmagang2 = Angle(-90,-0,-90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70
SWEP.FakeMagDropBone = "mag"

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.45x39 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 35
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 35
SWEP.OpenBolt = true
SWEP.ShockMultiplier = 2
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/aks74u/aks_fp.wav", 75, 120, 140}
SWEP.SupressedSound = {"ak74/ak74_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/ak47/handling/ak47_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}

SWEP.WepSelectIcon2 = Material("vgui/inventory/2ba5b768c88c2d01.png")
SWEP.IconOverride = "entities/arccw_bastardgun.png"
SWEP.ScrappersSlot = "Primary"
SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-18, 1.16, -0.05)},
	},
}

SWEP.LocalMuzzlePos = Vector(20.8,0.28,3.7)
SWEP.LocalMuzzleAng = Angle(-0.2,0.095,0)
SWEP.WeaponEyeAngles = Angle(0.016,0,0)
SWEP.Primary.Wait = 0.085
SWEP.ReloadTime = 5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/ak103/ak103_magout.wav",
	"weapons/tfa_ins2/ak103/ak103_magoutrattle.wav",
	"weapons/tfa_ins2/ak103/ak103_magin.wav",
	"none",
	"none",
	"weapons/tfa_ins2/ak103/ak103_boltback.wav",
	"weapons/tfa_ins2/ak103/ak103_boltrelease.wav",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "pcf_jack_mf_mrifle1"

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.1912, 4.8979)
SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -3, -2)
SWEP.Spray = {}
for i = 1, 30 do
	SWEP.Spray[i] = Angle(-0.08 - math.cos(i) * 0.1, math.cos(i * i) * 0.1, 0) * 3
end

SWEP.Ergonomics = 0.82
SWEP.HaveModel = "models/pwb/weapons/w_akm.mdl"

SWEP.CustomShell = "545x39"

SWEP.Penetration = 11
SWEP.WorldPos = Vector(5, -0.5,-2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true

SWEP.attPos = Vector(7.7, -2.5, 27)
SWEP.attAng = Angle(0, 0, 0)
SWEP.lengthSub = 20
SWEP.handsAng = Angle(6, 2, 0)
SWEP.AimHands = Vector(-4, 0.5, -4)
SWEP.DistSound = "ak74/ak74_dist.wav"

SWEP.weight = 2.5

SWEP.RHPos = Vector(3,-7,3)
SWEP.RHAng = Angle(0,-8,90)
SWEP.LHPos = Vector(15,2,-3.)
SWEP.LHAng = Angle(-110,-180,0)
function SWEP:UpdateMagazinePose(overideClip)
	if CLIENT and IsValid(self:GetWM()) then
		local clipSize = self.Primary.ClipSize or 30
		local currentAmmo = (overideClip or self:Clip1())
		local remainingAmmo = clipSize - currentAmmo
		local poseparam = math.SnapTo( remainingAmmo / 1, 1)
		self:GetWM():SetPoseParameter("unload", poseparam)
	end
end

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		UpdateVisualBullets(self:GetWM(),self:Clip1())
		self:PlayAnim("shoot1",0.5,nil,false)
	end
end

SWEP.ShootAnimMul = 5

function SWEP:Initialize()
	self.BaseClass.Initialize(self)
	if CLIENT then
		timer.Simple(0.1, function()
			if IsValid(self) then
				UpdateVisualBullets(self:GetWM(),self:Clip1())
				self:UpdateMagazinePose()
			end
		end)
	end
end

function SWEP:OnReloaded()
	self.BaseClass.OnReloaded(self)
	if CLIENT then
		timer.Simple(0.1, function()
			if IsValid(self) then
				UpdateVisualBullets(self:GetWM(),self:Clip1())
				self:UpdateMagazinePose()
			end
		end)
	end
end

function SWEP:SetClip1(amount)
	self.BaseClass.SetClip1(self, amount)
	if CLIENT then
		UpdateVisualBullets(self:GetWM(),self:Clip1())
		self:UpdateMagazinePose()
	end
end

function SWEP:PrimaryShoot()
	self.BaseClass.PrimaryShoot(self)
	if CLIENT then
		self:UpdateMagazinePose()
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-6,7,-9),
	Vector(-15,7,-15),
	Vector(-15,6,-15),
	Vector(-13,5,-5),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	Vector(-1.5,1.5,-8),
	"fastreload",
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2.5, 2.5, 0, 0, 0, 0}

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
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,1),
	Vector(8,1,2),
	Vector(9,4.5,-4.5),
	Vector(9,4.5,-4.5),
	Vector(8,4.5,-4.5),
	Vector(-1,4.5,-4.5),
	Vector(-1,4.5,-4.5),
	Vector(0,4,-1),
	Vector(0,5,0),
	"reloadend",
	Vector(-2,2,1),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-70,0,110),
	Angle(-50,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-60,0,95),
	Angle(0,0,60),
	Angle(0,0,30),
	Angle(0,0,2),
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
	Angle(20,0,-60),
	Angle(20,0,-60),
	Angle(20,0,-60),
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,15,-17),
	Angle(-14,14,-22),
	Angle(-10,15,-24),
	Angle(12,14,-23),
	Angle(11,15,-20),
	Angle(12,14,-19),
	Angle(11,14,-20),
	Angle(7,9,-21),
	Angle(0,14,-21),
	Angle(0,15,-22),
	Angle(0,24,-23),
	Angle(0,25,-22),
	Angle(-15,24,-25),
	Angle(-15,25,-23),
	Angle(5,0,2),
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
