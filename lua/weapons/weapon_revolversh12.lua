SWEP.Base = "weapon_revolver2"
SWEP.MagIndex = false
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "RSh-12"
SWEP.Author = "KBP Instrument Design Bureau"
SWEP.Instructions = "Revolver chambered in 12.7x55 mm\n\nrequiem reference"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_357.mdl"
SWEP.WorldModelFake = "models/kreigaboy/eft_rsh12/v_eft_rsh12.mdl"
SWEP.FakePos = Vector(-8, 3.5, 7)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-2,-1.6,-23.1)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeScale = 1.05

SWEP.AnimsEvents = {
	["inspect"] = {
		[0.0] = function(self)
			self:EmitSound("universal/uni_crawl_r_02.wav",55)
		end,
		[0.15] = function(self)
			self:EmitSound("weapons/arccw_ur/1911/mech.ogg",55)
		end,
		[0.28] = function(self)
			self:EmitSound("weapons/arccw_ur/sw586/cylinder_rotate_small.ogg",55)
		end,
		[0.34] = function(self)
			self:EmitSound("weapons/arccw_ur/sw586/cylinder_rotate_tiny.ogg",55)
		end,
		[0.22] = function(self)
			self:EmitSound("arccw_uc/common/pistol_rattle_2.ogg",55)
		end,
		[0.45] = function(self)
			self:EmitSound("weapons/arccw_ur/sw329/cyl_open.ogg",55)
		end,
		[0.52] = function(self)
			self:EmitSound("universal/uni_crawl_r_03.wav",55)
		end,
		[0.65] = function(self)
			self:EmitSound("universal/uni_crawl_r_05.wav",55)
		end,
		[0.75] = function(self)
			self:EmitSound("weapons/357/357_spin1.wav",55)
		end,
		[0.8] = function(self)
			self:EmitSound("weapons/arccw_ur/sw586/spin.ogg",55)
		end,
		[0.85] = function(self)
			self:EmitSound("weapons/arccw_ur/sw586/cylinder_in.ogg",55)
		end,
	},
}

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "jog_out",
	["reload"] = "reload_5",
	["reload_empty"] = "reload_5",
}
SWEP.NoIdleLoop = true
SWEP.FakeAttachment = "reflex"
SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 60
SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.2] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.23] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.35] = "weapons/arccw_ur/sw329/extractor_1.ogg",
	[0.38] = "weapons/arccw_ur/sw329/drophammer.ogg",
	[0.39] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.7] = "weapons/arccw_ur/sw586/speedloader.ogg",
	[0.9] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
}
SWEP.FakeReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.2] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.23] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.35] = "weapons/arccw_ur/sw329/extractor_1.ogg",
	[0.38] = "weapons/arccw_ur/sw329/drophammer.ogg",
	[0.39] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.7] = "weapons/arccw_ur/sw586/speedloader.ogg",
	[0.9] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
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
		[0.39] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(147)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 147, 152 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.55] = function( self, timeMul )
			for i = 140, 146 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.72] = function( self, timeMul )
			for i = 147, 152 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 141, 146 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.83] = function( self, timeMul )
			self:GetWM():ManipulateBoneScale(140, vector_origin)
		end,
	}
	function SWEP:ModelCreated(model)
		for i = 140, 146 do
			self:GetWM():ManipulateBoneScale(i, vector_origin)
		end
	end
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/Shopa-12.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/entities/arccw_mw_tyr"

SWEP.weight = 3.5

SWEP.punchmul = 20
SWEP.punchspeed = 0.3
SWEP.podkid = 4

SWEP.LocalMuzzlePos = Vector(16,1.4,3.1)
SWEP.LocalMuzzleAng = Angle(0,0,0)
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
SWEP.Primary.Wait = 0.5
SWEP.ReloadTime = 7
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
SWEP.ZoomPos = Vector(0, 1.3612, 5.2308)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.3, -0.3, -0.3), Angle(-0.3, 0.3, -0.3)}
SWEP.AnimShootMul = 4
SWEP.AnimShootHandMul = 2
SWEP.Ergonomics = 0.92
SWEP.OpenBolt = true
SWEP.Penetration = 11

SWEP.ShockMultiplier = 3

SWEP.ScrappersSlot = "Secondary"

SWEP.CustomShell = "50cal"

SWEP.WorldPos = Vector(-1, -0.6, -0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(8,1.6,21)
SWEP.attAng = Angle(0,0,0)
SWEP.lengthSub = 25
SWEP.DistSound = "weapons/m40a1/m40a1_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, -1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.availableAttachments = {
	barrel = {
		["mount"] = Vector(0.65,0.05,0.03),
		[1] = {"supressor5", Vector(0,0,0), {}},
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-4.2, 2.1, 0.0)},
		["mountAngle"] = Angle(0,0,0),
	},
	underbarrel = {
		[1] = {"laser5", Vector(0.0,0.4,0.2), {}},

		["mount"] = Vector(12.2, -0.7, -1),
		["mountAngle"] = Angle(0, -1, 90),
		["mountType"] = "picatinny_small"
	},
	grip = {
		["mount"] = Vector(11.5, 1, 0.0),
		["mountType"] = "picatinny"
	}
}

SWEP.RHPos = Vector(10,-5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
function SWEP:DrawPost()
	local owner = self:GetOwner()
	if IsValid(owner) and owner.GetActiveWeapon and IsValid(owner:GetActiveWeapon()) and owner:GetActiveWeapon() ~= self then return end

	self:DrawBoneMerge("models/kreigaboy/eft_rsh12/atts/patron_12,7x55_ps12.mdl")
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.05,self.shooanim or 0,0)
		self.DrumAng = LerpFT(0.05,self.DrumAng or 0,self:GetNWInt("drumroll",0))
		wep:ManipulateBoneAngles(157,Angle(0,0,-(360/5)*(self.reload and 0 or self.DrumAng)))
	end
end

function SWEP:OnCantReload()
	if self.Inspecting and self.Inspecting > CurTime() then return end
	self.Inspecting = CurTime() + 9.2
	self:PlayAnim("inspect",9.5,false,function(self)
		self:PlayAnim("jog_out",1)
	end,false,true)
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
