SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "PPSH-41"
SWEP.Author = "USSR"
SWEP.Instructions = "Soviet submachine gun chambered in 7.62x25 mm\n\nRate of fire 1250 rounds per minute"
SWEP.Category = "Weapons - Machine-Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/pwb2/weapons/w_p90.mdl"
SWEP.WorldModelFake = "models/weapons/comradebear/ww2/c_ppsh41_late.mdl"

SWEP.FakePos = Vector(-14.8, 3.50, 7.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-9,3.3,28)
SWEP.AttachmentAng = Angle(180,0,180)
SWEP.FakeEjectBrassATT = "2"
SWEP.WepSelectIcon2 = Material("vgui/inventory/weapon_ppsh41")
SWEP.IconOverride = "entities/zcity/weapon_ppsh.png"
SWEP.FakeReloadSounds = {
	[0.35] = "weapons/makarov/makarov_magrelease.wav",
	[0.42] = "weapons/ump45/ump45_magout.wav",
	[0.50] = "weapons/universal/uni_crawl_l_03.wav",
	[0.89] = "weapons/ump45/ump45_magin.wav",
	[0.95] = "weapons/universal/uni_crawl_l_05.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.30] = "weapons/makarov/makarov_magrelease.wav",
	[0.35] = "weapons/ump45/ump45_magout.wav",
	[0.45] = "weapons/universal/uni_crawl_l_03.wav",
	[0.65] = "weapons/ump45/ump45_magin.wav",
	[0.75] = "weapons/universal/uni_crawl_l_05.wav",

	[0.92] = "weapons/ppsh/ppsh_boltback.wav",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 60

SWEP.LocalMuzzlePos = Vector(18.2,1.1,4.5)
SWEP.LocalMuzzleAng = Angle(0.0,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.FakeBodyGroups = "0000"

SWEP.weight = 2
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "10mm"
SWEP.WorldPos = Vector(6, -0.8, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.62x25 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 35
SWEP.Primary.Spread = 0
SWEP.Primary.ClipSize = 35
SWEP.Primary.DefaultClip = 35
SWEP.attPos = Vector(-8, 28, 3)
SWEP.attAng = Angle(180, -0.0, 90)
SWEP.Primary.Force = 35
SWEP.Primary.Sound = {"weapons/tfa_ins2/ump45/ump45_fp.wav", 75, 120, 130}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/aks74u/handling/aks_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.047
SWEP.OpenBolt = true
SWEP.availableAttachments = {
	magwell = {
		[1] = {"magpapsh",Vector(-6.3,-5,0), {}},
		["mount"] = Vector(-13,5.5,0.15),
		["mountAngle"] = Angle(0,110,0)
	},
}

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reloadempty",
}

SWEP.ReloadTime = 4.6
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/vectorsmg/magout.wav",
	"none",
	"none",
	"pwb2/weapons/vectorsmg/magin.wav",
	"none",
	"none",
	"weapons/tfa_ins2/mp7/boltback.wav",
	"pwb2/weapons/vectorsmg/boltrelease.wav",
	"none",
	"none",
	"none",
	"none"
}
SWEP.ReloadSound = "weapons/ar2/ar2_reload.wav"
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 1.1075, 5.7911)
SWEP.RHandPos = Vector(-2, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.Spray = {}
for i = 1, 71 do
	SWEP.Spray[i] = Angle(-0.00 - math.cos(i) * 0.001, math.cos(i * i) * 0.001, 0) * 4
end

SWEP.Ergonomics = 0.95
SWEP.ShootAnimMul = 2

local drumAnims = {
	["idle"] = "base_idle_drum",
	["reload"] = "base_reload_drum",
	["reload_empty"] = "base_reloadempty_drum",
}

local stickAnims = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reloadempty",
}

local drumSounds = {
	[0.35] = "weapons/makarov/makarov_magrelease.wav",
	[0.4] = "weapons/ppsh/ppsh_magout.wav",
	[0.50] = "weapons/universal/uni_crawl_l_03.wav",
	[0.85] = "weapons/ppsh/ppsh_magin.wav",
	[0.95] = "weapons/ump45/ump45_magin.wav",
	[1.03] = "weapons/universal/uni_crawl_l_05.wav",
}

local drumEmptySounds = {
	[0.45] = "weapons/makarov/makarov_magrelease.wav",
	[0.5] = "weapons/ppsh/ppsh_magout.wav",
	[0.6] = "weapons/universal/uni_crawl_l_03.wav",
	[0.9] = "weapons/ppsh/ppsh_magin.wav",
	[1] = "weapons/ump45/ump45_magin.wav",
	[0.17] = "weapons/universal/uni_crawl_l_05.wav",
	[0.25] = "weapons/ppsh/ppsh_boltback.wav",
}

local stickSounds = {
	[0.35] = "weapons/makarov/makarov_magrelease.wav",
	[0.42] = "weapons/ump45/ump45_magout.wav",
	[0.50] = "weapons/universal/uni_crawl_l_03.wav",
	[0.89] = "weapons/ump45/ump45_magin.wav",
	[0.95] = "weapons/universal/uni_crawl_l_05.wav",
}

local stickEmptySounds = {
	[0.6] = "weapons/makarov/makarov_magrelease.wav",
	[0.65] = "weapons/ump45/ump45_magout.wav",
	[0.7] = "weapons/universal/uni_crawl_l_03.wav",
	[0.95] = "weapons/ump45/ump45_magin.wav",
	[0.99] = "weapons/universal/uni_crawl_l_05.wav",
	[0.35] = "weapons/ppsh/ppsh_boltback.wav",
}

function SWEP:ThinkAdd()
	local wm = self:GetWM()
	local drum = tobool(self:HasAttachment("magwell"))
	if not IsValid(wm) or self.DrumMag == drum and self.DrumModel == wm then return end

	self.DrumMag = drum
	self.DrumModel = wm
	self.AnimList = drum and drumAnims or stickAnims
	self.ReloadTime = drum and 6.8 or 4.6
	self.Ergonomics = drum and 0.85 or 0.95
	self.weight = drum and 3 or 2
	self.FakeReloadSounds = drum and drumSounds or stickSounds
	self.FakeEmptyReloadSounds = drum and drumEmptySounds or stickEmptySounds
	wm:SetBodyGroups(drum and "0010" or self.FakeBodyGroups)
	if not self.reload then self:PlayAnim("idle", 1, false) end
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
	local Skin = math.random(0,1)
	self:SetGlockSkin(Skin)
end

function SWEP:ModelCreated(model)
	model:SetBodyGroups(self.FakeBodyGroups)
	model:SetSkin(self:GetGlockSkin())
end

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(96,Vector(0 ,-1.7*self.shooanim ,0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

SWEP.holsteredPos = Vector(3.5, 9.5, -5)
SWEP.holsteredAng = Angle(210, 0, 170)
SWEP.Penetration = 7
SWEP.lengthSub = 31
SWEP.handsAng = Angle(0, 1, 0)
SWEP.DistSound = "mp5k/mp5k_dist.wav"

SWEP.RHPos = Vector(5,-6,4)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(10.5,-1.5,-4.5)
SWEP.LHAng = Angle(-10,0,-110)
SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-0.5,0,-2),
	Vector(-6,7,-4),
	Vector(-7,1,-7),
	Vector(-7,1,-7),
	Vector(-13,5,-2),
	Vector(-0.5,0,-2),
	Vector(-0.5,0,-2),
	Vector(-0.5,0,-2),
	"fastreload",
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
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
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,-1),
	Vector(5,1,-2),
	Vector(6,3,-2),
	Vector(6,3,-2),
	Vector(5,3,-2),
	Vector(3,3,-2),
	Vector(3,3,-2),
	Vector(0,4,-1),
	"reloadend",
	Vector(0,5,0),
	Vector(-2,2,1),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0)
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
	Angle(20,-10,-60),
	Angle(20,0,-60),
	Angle(20,0,-60),
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,15,17),
	Angle(-14,14,22),
	Angle(-10,15,24),
	Angle(12,14,23),
	Angle(11,15,20),
	Angle(12,14,19),
	Angle(11,14,20),
	Angle(7,9,21),
	Angle(0,14,-21),
	Angle(0,15,-22),
	Angle(0,18,-23),
	Angle(0,25,-22),
	Angle(-12,24,-25),
	Angle(-15,25,-23),
	-Angle(5,2,2),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 4.5, 0, 0, 0, 0}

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
