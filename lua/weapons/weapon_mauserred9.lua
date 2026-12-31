SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = [[M1916 Prussian "Red 9"]]
SWEP.Author = "Mauser"
SWEP.Instructions = "During World War I, the Imperial German Army contracted with Mauser for 150,000 C96 pistols chambered in 9x19 mm to offset the slow production of the standard-issue DWM P.08 pistol."
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pist_fiveseven.mdl"
SWEP.WorldModelFake = "models/khrcw2/doipack/c96.mdl"
SWEP.FakePos = Vector(-15, 3, 3)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeVPShouldUseHand = true
SWEP.FakeAttachment = "1"

SWEP.CantFireFromCollision = false

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload_clip",
	["reload_empty"] = "base_reload_empty_clip",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 80

SWEP.FakeReloadSounds = {
	[0.3] = "weapons/m1911/m1911_boltback.wav",
	[0.32] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.4] = "weapons/doipack/c96carbine/handling/c96carbine_fetchmag.wav",
	[0.6] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_in.wav",
	[0.65] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_rounds_in_01.wav",
	[0.68] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_rounds_in_02.wav",
	[0.85] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_remove.wav",
	[0.86] = "weapons/doipack/c96carbine/handling/c96carbine_boltrelease.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.20] = "weapons/doipack/c96carbine/handling/c96carbine_fetchmag.wav",
	[0.5] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_in.wav",
	[0.6] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_rounds_in_01.wav",
	[0.65] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_rounds_in_02.wav",
	[0.85] = "weapons/doipack/c96carbine/handling/c96_strippr_clip_remove.wav",
	[0.86] = "weapons/doipack/c96carbine/handling/c96carbine_boltrelease.wav",
}

SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,-0.5,0)
SWEP.lmagang2 = Angle(0,0,-10)
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	SWEP.FakeReloadEvents = {
		[0.32] = function( self, timeMul )
			if self:Clip1() >= 1 then
				local owner = self:GetOwner()
				local clip = self:Clip1()
				for i = 1, clip do
					if self.CustomShell then
						local pos = self:GetWM():GetBonePosition(43)
						local ang = self:GetWM():GetManipulateBoneAngles(43)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,00))
					end
				end
			end
		end,
		[0.43] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(51, vector_full)
				for i = 93, 102 do
					self:GetWM():ManipulateBoneScale(i, vector_full)
				end
			end
		end,
		[0.71] = function( self, timeMul )
			if self:Clip1() >= 1 then
				for i = 93, 102 do
					self:GetWM():ManipulateBoneScale(i, vector_origin)
				end
			end
		end,
		[0.9] = function( self, timeMul )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(51, vector_origin)
			end
		end,
		[0.25] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(51, vector_full)
				for i = 93, 102 do
					self:GetWM():ManipulateBoneScale(i, vector_full)
				end
			end
		end,
		[0.68] = function( self, timeMul )
			if self:Clip1() < 1 then
				for i = 93, 102 do
					self:GetWM():ManipulateBoneScale(i, vector_origin)
				end
			end
		end,
		[0.91] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(51, vector_origin)
			end
		end,
	}
end

SWEP.FakeMagDropBone = 102

SWEP.WepSelectIcon2 = Material("vgui/inventory/weapon_c96")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/zcity/weapon_mauserred9.png"

SWEP.CustomShell = "9x19"

SWEP.weight = 1

SWEP.ScrappersSlot = "Secondary"

SWEP.weaponInvCategory = 2
SWEP.ShellEject = "EjectBrass_9mm"
SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 10
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 22
SWEP.OpenBolt = true
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/hndg_glock17/glock_fire_01.wav", 75, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 55, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Force = 22
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 6.5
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
SWEP.ZoomPos = Vector(0, 0.3692, 2.0567)
SWEP.RHandPos = Vector(-4, 0, -3)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.03, -0.03, 0), Angle(-0.05, 0.03, 0)}
SWEP.Ergonomics = 1.0
SWEP.Penetration = 7

SWEP.punchmul = 1
SWEP.punchspeed = 3.5
SWEP.WorldPos = Vector(2.9, -1.2, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0.5, 1.2, 6.5)
SWEP.attAng = Angle(0, -0.2, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, 1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(0.0,0.2,-0.35), {}},
		["mount"] = Vector(-0.275,0.4,0.02),
	}
}

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 2.5
SWEP.SightSlideOffset = 1

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 2.2)
		wep:ManipulateBonePosition(53,Vector(0, 0.75*self.shooanim,0 ),false)
	end
end

function SWEP:ThinkAdd()
	if self:GetWM() and not isbool(self:GetWM()) then
		if self:Clip1() < 1 then
			self.ReloadTime = 4
		else
			self.ReloadTime = 9.5
		end
	end
end

function SWEP:PostSetupDataTables()
	self:NetworkVar("Int",0,"GlockSkin")
	if ( CLIENT ) then
		self:NetworkVarNotify( "GlockSkin", self.OnVarChanged2 )
	end
end

function SWEP:OnVarChanged2( name, old, new )
	if !IsValid(self:GetWM()) then return end

	self:GetWM():SetSkin(new)
end

function SWEP:InitializePost()
	local Skin = 0
	if math.random(0,100) > 97 then
		Skin = 1
	end
	self:SetGlockSkin(Skin)
end

function SWEP:ModelCreated(model)
	self:GetWM():ManipulateBoneScale(47, vector_origin)
	self:GetWM():ManipulateBoneScale(51, vector_origin)
	model:SetSkin(self:GetGlockSkin())
	for i = 93, 102 do
		self:GetWM():ManipulateBoneScale(i, vector_origin)
	end
end

SWEP.LocalMuzzlePos = Vector(5.1,0.38,1.47)
SWEP.LocalMuzzleAng = Angle(1,-0.01,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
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
