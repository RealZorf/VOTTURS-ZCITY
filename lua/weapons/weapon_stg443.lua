SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "SturmGewehr 44"
SWEP.Author = "C. G. Haenel Waffen und Fahrradfabrik"
SWEP.Instructions = "The StG 44 is a German 7.92x33 mm Kurz assault rifle developed during World War II by Hugo Schmeisser. It is also known by its early designations as the MP 43. MP 43 and StG 44 were different designations for what was essentially the same rifle with minor updates in production."
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/comradebear/ww2/c_stg44.mdl"
SWEP.FakeModelPresets = {
	"models/weapons/comradebear/ww2/c_stg44.mdl",
	"models/weapons/comradebear/ww2/c_mp43.mdl",
}

DEFINE_BASECLASS( "homigrad_base" )
SWEP.FakePos = Vector(-9, 2.6, 5.8)
SWEP.FakeAng = Angle(-0, 0.0, 0)
SWEP.AttachmentPos = Vector(3,3,-26.8)
SWEP.AttachmentAng = Angle(0,-1.5,0)
SWEP.FakeAttachment = "muzzle"
SWEP.FakeBodyGroups = "111100"

SWEP.FakeEjectBrassATT = "2"
SWEP.stupidgun = true

SWEP.FakeViewBobBone = "CAM_Homefield"

SWEP.FakeReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.5] = "weapons/ak47/ak47_magout.wav",
	[0.55] = "weapons/newakm/akmm_magout_rattle.wav",

	[0.82] = "weapons/ak47/ak47_magin.wav",
	[1] = "weapons/universal/uni_crawl_l_03.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.22] = "weapons/universal/uni_crawl_l_03.wav",
	[0.42] = "weapons/ak47/ak47_magout.wav",
	[0.47] = "weapons/newakm/akmm_magout_rattle.wav",
	[0.7] = "weapons/ak47/ak47_magin.wav",

	[0.88] = "weapons/m4a1/m4a1_boltaback.wav",
	[0.93] = "weapons/tfa_ins2/ak103/ak103_boltrelease.wav",
	[1.01] = "weapons/universal/uni_crawl_l_04.wav",
}

SWEP.MagModel = "models/btk/nam_akmmag.mdl"

SWEP.lmagpos = Vector(0,0,1)
SWEP.lmagang = Angle(30,0,0)
SWEP.lmagpos2 = Vector(0,-2.5,1)
SWEP.lmagang2 = Angle(0,0,-90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 60
SWEP.FakeMagDropBone = 57

SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reloadempty",
}
SWEP.UnloadAnimTime = 3

if CLIENT then
	SWEP.FakeReloadEvents = {
	}
end

SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.FakeVPShouldUseHand = false

SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.92x33mm Kurz"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 48
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 48
SWEP.ShockMultiplier = 2

SWEP.Primary.Sound = {"weapons/ak47/ak47_tp.wav", 85, 90, 100}
SWEP.Primary.SoundFP = {"weapons/ak47/ak47_fp.wav", 85, 90, 100}

SWEP.SupressedSound = {"weapons/ak47/ak47_suppressed_tp.wav", 65, 90, 100}
SWEP.SupressedSoundFP = {"weapons/ak47/ak47_suppressed_fp.wav", 65, 90, 100}

SWEP.Primary.SoundEmpty = {"weapons/ak47/ak47_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}

SWEP.DistSound = "weapons/ak47/ak47_dist.wav"

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_ins2_stg44")
SWEP.IconOverride = "entities/zcity/weapon_stg443.png"
SWEP.ScrappersSlot = "Primary"

SWEP.Primary.Wait = 0.095
SWEP.ReloadTime = 4.7
SWEP.ReloadSoundes = {
	"none",
	"none",
	"none",
	"weapons/tfa_ins2/ak103/ak103_magout.wav",
	"none",
	"weapons/tfa_ins2/ak103/ak103_magin.wav",
	"none",
	"weapons/tfa_ins2/ak103/ak103_boltback.wav",
	"weapons/tfa_ins2/ak103/ak103_boltrelease.wav",
	"none",
	"none",
	"none"
}

SWEP.LocalMuzzlePos = Vector(25.65,0.35,2.15)
SWEP.LocalMuzzleAng = Angle(-0.0,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "pcf_jack_mf_mrifle1"

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.3296, 4.8122)
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor8", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.4,0.7,0), {}},
		["mount"] = Vector(-0.65,-0.15,0),
		["mountAngle"] = Angle(0,0,0)
	},
	sight = {
		["mountType"] = "stg44mount" or "",
		["mount"] = Vector(-23.95, -0.3, 3.2),
		["mountAngle"] = Angle(0,0,90),
	},
}

SWEP.RHandPos = Vector(-12, -1, 4)
SWEP.LHandPos = Vector(7, -3, -2)
SWEP.Spray = {}
for i = 1, 30 do
	SWEP.Spray[i] = Angle(-0.02 - math.cos(i) * 0.03, math.cos(i * i) * 0.02, 0) * 1.5
end

SWEP.Ergonomics = 0.88
SWEP.HaveModel = "models/pwb/weapons/w_akm.mdl"

SWEP.CustomShell = "762x39"

SWEP.Penetration = 12.7
SWEP.WorldPos = Vector(4, -1, -1.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true

SWEP.attPos = Vector(-2, -3, 26.8)
SWEP.attAng = Angle(-0, 1.6, 0)
SWEP.lengthSub = 20
SWEP.handsAng = Angle(3, -1, 0)
SWEP.AimHands = Vector(-4, 0.5, -4)
local stgZoom, mpZoom = Vector(0, 0.3296, 4.8122), Vector(0, 0.3263, 4.7825)
if CLIENT then
	function SWEP:ThinkAdd()
		local wm = self:GetWM()
		if not IsValid(wm) then return end

		local stg = wm:GetModel() == "models/weapons/comradebear/ww2/c_stg44.mdl"
		if not stg then self.attachments.sight = nil end
		self.PrintName = stg and "SturmGewehr 44" or "MP 43"
		self.ZoomPos = stg and stgZoom or mpZoom
	end
end

SWEP.weight = 3.5

SWEP.RHPos = Vector(3,-6.5,3.5)
SWEP.RHAng = Angle(0,-8,90)
SWEP.LHPos = Vector(15,1.5,-3.5)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.ShootAnimMul = 5

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.shooanim = Lerp(FrameTime()*15,self.shooanim or 0,self.ReloadSlideOffset)
		vec[1] = 0
		vec[2] = 1.2*self.shooanim
		vec[3] = 0
		wep:ManipulateBonePosition(45,vec,false)
		wep:ManipulateBonePosition(44,vec,false)
	end
end

function SWEP:ModelCreated(model)
	model:SetModel(self:GetRandomModel() or "models/weapons/comradebear/ww2/c_stg44.mdl")
end

function SWEP:PostSetupDataTables()
	self:NetworkVar("String",0,"RandomModel")
	if ( CLIENT ) then
		self:NetworkVarNotify( "RandomModel", self.OnVarChanged )
	end
end

function SWEP:OnVarChanged( name, old, new )
	if !IsValid(self:GetWM()) then return end

	self:GetWM():SetModel(new)
end

function SWEP:InitializePost()
	self:SetRandomModel(self.FakeModelPresets[math.random(#self.FakeModelPresets)])
end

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
