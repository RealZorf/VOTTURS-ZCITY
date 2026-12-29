SWEP.Base = "weapon_revolver2"
SWEP.MagIndex = false
SWEP.FakeAttachment = false
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = [["Requiem"]]
SWEP.Author = "Unknown..."
SWEP.Instructions = "Revolver Chambered in 12.7x55 issued to DSO agents for killing very evil residents\n\nrequiem requiem reference"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_357.mdl"
SWEP.WorldModelFake = "models/v_models/c_requiem.mdl"

SWEP.FakePos = Vector(-12.5, 3.5, 7)
SWEP.FakeAng = Angle(0, 0, 4)
SWEP.AttachmentPos = Vector(-2,-1.6,-23.1)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeScale = 1.0

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle01",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
SWEP.NoIdleLoop = true
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 80
SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.2] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.25] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.38] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.65] = "weapons/arccw_ur/sw586/speedloader.ogg",
	[0.85] = "weapons/arccw_ur/sw586/cylinder_in.ogg",
	[1.00] = "weapons/357/357_spin1.wav",
}
SWEP.FakeReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.2] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.25] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.38] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.65] = "weapons/arccw_ur/sw586/speedloader.ogg",
	[0.85] = "weapons/arccw_ur/sw586/cylinder_in.ogg",
	[1.00] = "weapons/357/357_spin1.wav",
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
		[0.38] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(5)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 9, 13 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.52] = function( self, timeMul )
			for i = 6, 13 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.8] = function( self )
			self:GetWM():ManipulateBoneScale(6, vector_origin)
		end,
	}

	function SWEP:ModelCreated(model)
		self:GetWM():ManipulateBoneScale(6, vector_origin)
	end
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/LION_LION.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/arc9_eft_rsh12.png"

SWEP.weight = 3

SWEP.punchmul = 15
SWEP.punchspeed = 0.2
SWEP.podkid = 4

SWEP.LocalMuzzlePos = Vector(19.5,0.8,3)
SWEP.LocalMuzzleAng = Angle(0.5,-0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weaponInvCategory = 2
SWEP.ShellEject = false
SWEP.ShellEject2 = "EjectBrass_57"
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 5
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12.7x55 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 70
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 70
SWEP.Primary.Sound = {"homigrad/weapons/rifle/loud_awp.wav", 80, 90, 100}
SWEP.SupressedSound = {"weapons/tfa_ins2/ak103/ak103_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/revolver/handling/revolver_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.28
SWEP.ReloadTime = 5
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

SWEP.PPSMuzzleEffect = "muzzleflash_m79"

SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.AimHold = "revolver"
SWEP.ZoomPos = Vector(0, 0.8273, 5.3923)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.2, -0.2, -0.2), Angle(-0.2, 0.2, -0.2)}
SWEP.AnimShootMul = 4
SWEP.AnimShootHandMul = 2
SWEP.Ergonomics = 1.12
SWEP.OpenBolt = true
SWEP.Penetration = 11

SWEP.ShockMultiplier = 3

SWEP.ScrappersSlot = "Secondary"

SWEP.CustomShell = "50cal"

SWEP.WorldPos = Vector(-1, -0.6, -0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(6,1.57,21.8)
SWEP.attAng = Angle(0,0,0)
SWEP.lengthSub = 25
SWEP.DistSound = "weapons/m40a1/m40a1_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, -1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.availableAttachments = {
	barrel = {
		["mount"] = Vector(0.9,-0.1,0.0),
		[1] = {"supressor5", Vector(0,0,0), {}},
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-5.35, 2.1, 0.0)},
		["mountAngle"] = Angle(0,0,0),
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.4,0.2), {}},

		["mount"] = Vector(12.5, -1.15, -1),
		["mountAngle"] = Angle(0, -1.35, 90),
		["mountType"] = "picatinny_small"
	},
	grip = {
		["mount"] = Vector(10, 0.5, 0.0),
		["mountType"] = "picatinny"
	}
}

SWEP.RHPos = Vector(10,-5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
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

function SWEP:DrawPost()
end
