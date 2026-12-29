SWEP.Base = "weapon_revolver2"
SWEP.MagIndex = false
SWEP.podkid = false
SWEP.FakeAttachment = false
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "MTs255-12"
SWEP.Author = "TsKIB SOO"
SWEP.Instructions = "The MTs255 is a Russian revolver shotgun chambered in 12/70 fed by a 5-round swing-out cylinder."
SWEP.Category = "Weapons - Shotguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_m4a1.mdl"
SWEP.WorldModelFake = "models/weapons/tfa_ins2/c_mc255.mdl"

SWEP.FakePos = Vector(-0.5, 4.3, 8)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-2,-1.6,-23.1)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeScale = 0.95
SWEP.stupidgun = true

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "base_idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reload",
}
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70
SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.28] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.30] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.44] = "weapons/arccw_ur/dbs/grab.ogg",
	[0.45] = "weapons/arccw_ur/dbs/shell-fall-04.ogg",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.7] = "weapons/arccw_ur/sw329/speedloader.ogg",
	[0.71] = "arccw_uc/common/dbs-shell-insert-07.ogg",
	[0.72] = "arccw_uc/common/dbs-shell-insert-05.ogg",
	[0.9] = "weapons/arccw_ur/sw329/cyl_close.ogg"
}
SWEP.FakeReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.28] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.30] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.44] = "weapons/arccw_ur/dbs/grab.ogg",
	[0.45] = "weapons/arccw_ur/dbs/shell-fall-04.ogg",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.7] = "weapons/arccw_ur/sw329/speedloader.ogg",
	[0.71] = "arccw_uc/common/dbs-shell-insert-07.ogg",
	[0.72] = "arccw_uc/common/dbs-shell-insert-05.ogg",
	[0.9] = "weapons/arccw_ur/sw329/cyl_close.ogg"
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"

SWEP.lmagpos = Vector(2.,0,0)
SWEP.lmagang = Angle(-10,0,0)
SWEP.lmagpos2 = Vector(0,-1.5,0.7)
SWEP.lmagang2 = Angle(0,0,0)
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	local ang = Angle(-90, 0, 0)
	ang:RotateAroundAxis(ang:Right(), 180)
	SWEP.FakeReloadEvents = {
		[0.35] = function( self )
			if self:Clip1() < 1 then
			end
		end,
		[0.15] = function( self, timeMul )
			if self:Clip1() >= 1 then
			end
		end,
		[0.45] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(49)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 49, 53 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.57] = function( self, timeMul )
			for i = 49, 56 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.85] = function( self )
			self:GetWM():ManipulateBoneScale(56, vector_origin)
		end,
	}

	function SWEP:ModelCreated(model)
		self:GetWM():ManipulateBoneScale(56, vector_origin)
	end
end

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_ins2_mc255")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/hud/tfa_ins2_mc255"

SWEP.weight = 3.5

SWEP.punchmul = 2.5
SWEP.punchspeed = 0.7

SWEP.LocalMuzzlePos = Vector(44.5,0.25,5.3)
SWEP.LocalMuzzleAng = Angle(0.,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "pcf_jack_mf_mshotgun"

SWEP.weaponInvCategory = 1
SWEP.NumBullet = 8
SWEP.ShellEject = false
SWEP.ShellEject2 = "ShotgunShellEject"
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 5
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12/70 gauge"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 16
SWEP.Primary.Spread = Vector(0.009, 0.009, 0.009)
SWEP.Primary.Force = 12
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/shtg_remington870/remington_fire_01.wav", 80, 90, 100}
SWEP.SupressedSound = {"toz_shotgun/toz_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/revolver/handling/revolver_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.3
SWEP.ReloadTime = 6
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
	"none",
	"none"
}

SWEP.ShockMultiplier = 3

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.AimHold = "rpg"
SWEP.ZoomPos = Vector(0, 0.1813, 6.6052)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.15, -0.15, -0.15), Angle(-0.15, 0.15, -0.15)}
SWEP.AnimShootMul = 4
SWEP.AnimShootHandMul = 2
SWEP.Ergonomics = 1.05
SWEP.OpenBolt = true
SWEP.Penetration = 7

SWEP.ScrappersSlot = "Primary"

SWEP.CustomShell = "12x70"

SWEP.WorldPos = Vector(-11, -0.6, 2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(1.8,23,-1.65)
SWEP.attAng = Angle(0,0,-90)
SWEP.lengthSub = 25
SWEP.DistSound = "toz_shotgun/toz_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(-2.5, 8, -6.5)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.shouldntDrawHolstered = false

SWEP.availableAttachments = {
	barrel = {
		["mount"] = Vector(0.6,0.0,0.05),
		[1] = {"supressor5", Vector(0,0,0), {}},
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-29.5, 1.35, 0.07)},
		["mountAngle"] = Angle(0,0,0),
	},
}

SWEP.RHPos = Vector(10,-5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.05,self.shooanim or 0,0)
		self.DrumAng = LerpFT(0.05,self.DrumAng or 0,self:GetNWInt("drumroll",0))
	end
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

SWEP.ReloadSlideAnim = {0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0}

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
	Angle(-5,-5,65),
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

function SWEP:PrimaryShootEmpty()
	self.BaseClass.PrimaryShootEmpty(self)
	self:PlayAnim("iron_dryfire", 0.5, nil, false)
end

function SWEP:PrimaryShootPost()
	self:PlayAnim("iron_dryfire", 0.5, nil, false)
end
