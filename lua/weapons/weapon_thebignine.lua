SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.PrintName = "The Big Nine"
SWEP.Author = "Glock GmbH"
SWEP.Instructions = "Sonion:sob: :sob:"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_snip_g3sg1.mdl"
SWEP.WorldModelFake = "models/weapons/daxble/c_dax_bigglock.mdl"
SWEP.PenetrationMultiplier = 5
SWEP.DamageMultiplier = 10

SWEP.FakePos = Vector(-21, 2.34, 3.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0.5,-1.2,-6.5)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.RecoilMul = 10

SWEP.FakeEjectBrassATT = "2"

SWEP.FakeVPShouldUseHand = true

SWEP.stupidgun = true

SWEP.CantFireFromCollision = true

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "empty_reload",
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.23] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/arccw_ur/dbs/mech-06.ogg",
	[0.31] = "weapons/tfa_ins2/cz805/magout.wav",

	[0.45] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.6] = "weapons/tfa_ins2/cz805/magin.wav",
	[0.8] = "weapons/tfa_ins2/cz805/maghit.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.23] = "weapons/universal/uni_crawl_l_03.wav",
	[0.3] = "weapons/arccw_ur/dbs/mech-06.ogg",
	[0.31] = "weapons/tfa_ins2/cz805/magout.wav",

	[0.37] = "weapons/universal/uni_pistol_draw_01.wav",
	[0.55] = "weapons/tfa_ins2/cz805/magin.wav",
	[0.75] = "weapons/tfa_ins2/cz805/maghit.wav",
	[0.95] = "weapons/tfa_ins2/cz805/boltforward.wav",
}
SWEP.lmagpos = Vector(1.8,0,-0.3)
SWEP.lmagang = Angle(-10,0,0)
SWEP.lmagpos2 = Vector(0,3.5,0.3)
SWEP.lmagang2 = Angle(0,0,-110)
SWEP.GunCamPos = Vector(2.2,-17,-3)
SWEP.GunCamAng = Angle(180,0,-90)
SWEP.MagModel = "models/weapons/zcity/w_glockmag.mdl"

if CLIENT then
	SWEP.FakeReloadEvents = {
	}
end

SWEP.FakeMagDropBone = "glock_mag"

SWEP.WepSelectIcon2 = Material("vgui/inventory/eddd/big_glock.png")
SWEP.IconOverride = "entities/weapon_pwb_glock17.png"

SWEP.CustomShell = "50cal"

SWEP.weight = 10

SWEP.ScrappersSlot = "Secondary"

SWEP.weaponInvCategory = 1
SWEP.ShellEject = "50cal"
SWEP.CustomSecShell = "ags_shell"
SWEP.Primary.ClipSize = 17
SWEP.Primary.DefaultClip = 17
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "9x19 mm Parabellum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 25
SWEP.Primary.Sound = {"homigrad/weapons/rifle/very_loud_rifle.wav", 90, 90, 100}
SWEP.SupressedSound = {"zcitysnd/sound/weapons/m45/m45_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Force = 25
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 6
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
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -1.1503, 3.6915)
SWEP.RHandPos = Vector(-4, 0, -3)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-1, -1, 0), Angle(-1, 1, 0)}
SWEP.Ergonomics = 0.8
SWEP.Penetration = 7
SWEP.podkid = 8

SWEP.punchmul = 8
SWEP.punchspeed = 3

SWEP.WorldPos = Vector(2.9, -1.2, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, -0, 6.5)
SWEP.attAng = Angle(0, -0.2, 0)
SWEP.lengthSub = 25
SWEP.DistSound = "barretsoundz/xm1014-1-distant.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(2, 6, 5)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.shouldntDrawHolstered = false
SWEP.availableAttachments = {
	underbarrel = {
		["mount"] = Vector(-3, -2.9, 0.1),
		["mountAngle"] = Angle(-0.1, 0.1, 0),
	},
}

SWEP.RHPos = Vector(12,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ShootAnimMul = 3
SWEP.SightSlideOffset = 1.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,((self:Clip1() > 0 or self.reload) and 0) or 1.8)
		wep:ManipulateBonePosition(41,Vector(-2*self.shooanim ,0 ,0 ),false)
		local mul = self:Clip1() > 0 and 1 or 0
	end
end

SWEP.LocalMuzzlePos = Vector(10.8,-1.2,2.5)
SWEP.LocalMuzzleAng = Angle(-1,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "muzzleflash_m79"
function SWEP:InitializePost()
	self.attachments.underbarrel = {[1] = "laserrpg0"}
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
