SWEP.Base = "weapon_revolver2"
SWEP.MagIndex = false
SWEP.FakeAttachment = false
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "S&W M327 R8"
SWEP.Author = "Smith & Wesson"
SWEP.Instructions = "The Smith & Wesson Model 327 is a scandium alloy framed revolver chambered in .357 Magnum able to chamber and fire .38 Special."
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_357.mdl"
SWEP.WorldModelFake = "models/weapons/cs2/r8/v_r8.mdl"

SWEP.FakePos = Vector(-10.5, 2.9, 6.7)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-2,-1.6,-23.1)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.AmmoTypes2 = {
	[".38 Special"] = {
		[1] = {".38 Special"},
		[2] = {".357 Magnum"},
	},
}

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "jog_out",
	["reload"] = "reload_5",
	["reload_empty"] = "reload_5",
}
SWEP.NoIdleLoop = true
SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 60

SWEP.FakeReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.25] = "weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",
	[0.38] = "weapons/arccw_ur/dbs/mech-05.ogg",
	[0.39] = "weapons/arccw_ur/sw586/extractor1.ogg",
	[0.4] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.5] = "weapons/universal/uni_crawl_l_01.wav",
	[0.71] = "weapons/tfa_ins2/swmodel10/revolver_speed_loader_insert_01.wav",
	[0.91] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
}

SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.25] = "weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",
	[0.38] = "weapons/arccw_ur/dbs/mech-05.ogg",
	[0.39] = "weapons/arccw_ur/sw586/extractor1.ogg",
	[0.4] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.5] = "weapons/universal/uni_crawl_l_01.wav",
	[0.71] = "weapons/tfa_ins2/swmodel10/revolver_speed_loader_insert_01.wav",
	[0.91] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"

SWEP.lmagpos = Vector(2.,0,0)
SWEP.lmagang = Angle(-10,0,0)
SWEP.lmagpos2 = Vector(0,-1.5,0.7)
SWEP.lmagang2 = Angle(0,0,0)
function SWEP:OnCantReload()
	if self.Inspecting and self.Inspecting > CurTime() then return end
	self.Inspecting = CurTime() + 2.5
	self:PlayAnim("inspect",8.5,false,function(self)
		self:PlayAnim("jog_out",1)
	end,false,true)
end

SWEP.AnimsEvents = {
	["inspect"] = {
		[0.0] = function(self)
			self:EmitSound("arccw_uc/common/movement-pistol-04.ogg",55)
		end,
		[0.05] = function(self)
			self:EmitSound("arccw_uc/common/movement-shotgun-01.ogg",55)
		end,
		[0.10] = function(self)
			self:EmitSound("arccw_uc/common/movement-shotgun-02.ogg",55)
		end,
		[0.15] = function(self)
			self:EmitSound("arccw_uc/common/movement-shotgun-03.ogg",55)
		end,
		[0.2] = function(self)
			self:EmitSound("arccw_uc/common/pistol_rattle_1.ogg",55)
		end,
		[0.25] = function(self)
			self:EmitSound("arccw_uc/common/movement-shotgun-03.ogg",55)
		end,
		[0.3] = function(self)
			self:EmitSound("arccw_uc/common/movement-shotgun-01.ogg",55)
		end,
		[0.35] = function(self)
			self:EmitSound("arccw_uc/common/movement-smg-03.ogg",55)
		end,
		[0.4] = function(self)
			self:EmitSound("arccw_uc/common/pistol_rattle_2.ogg",55)
		end,
		[0.5] = function(self)
			self:EmitSound("arccw_uc/common/movement-rifle-02.ogg",55)
		end,
		[0.55] = function(self)
			self:EmitSound("arccw_uc/common/pistol_rattle_4.ogg",55)
		end,
		[0.6] = function(self)
			self:EmitSound("arccw_uc/common/pistol_rattle_3.ogg",55)
		end,
		[0.75] = function(self)
			self:EmitSound("weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",55)
		end,
		[0.85] = function(self)
			self:EmitSound("weapons/arccw_ur/sw586/cylinder_in.ogg",55)
		end,
		[0.9] = function(self)
			self:EmitSound("universal/uni_crawl_r_02.wav",55)
		end,
	},
}

if CLIENT then
	local vector_full = Vector(1, 1, 1)
	local ang = Angle(-90, 0, 0)
	ang:RotateAroundAxis(ang:Right(), 180)
	SWEP.FakeReloadEvents = {
		[0.58] = function( self, timeMul )
			for i = 226, 232 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.37] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(143)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 143, 149 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.77] = function( self )
			for i = 227, 232 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.8] = function( self )
			for i = 143, 149 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.9] = function( self )
			self:GetWM():ManipulateBoneScale(226, vector_origin)
		end,
	}

	function SWEP:ModelCreated(model)
		for i = 226, 232 do
			self:GetWM():ManipulateBoneScale(i, vector_origin)
		end
	end
end

SWEP.WepSelectIcon2 = Material("vgui/spawnicons/icon_cac_weapon_pi_r8")
SWEP.IconOverride = "vgui/spawnicons/icon_cac_weapon_pi_r8"

SWEP.weight = 2.5

SWEP.punchmul = 5
SWEP.punchspeed = 1
SWEP.podkid = 2

SWEP.LocalMuzzlePos = Vector(11,0.84,4.25)
SWEP.LocalMuzzleAng = Angle(0.1,-0.05,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weaponInvCategory = 2
SWEP.ShellEject = false
SWEP.ShellEject2 = "EjectBrass_57"
SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 8
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".38 Special"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 40
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 30
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/revolver/revolver_fp.wav", 75, 90, 100}
SWEP.SupressedSound = {"weapons/tfa_ins2/usp_tactical/fp_suppressed1.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/revolver/handling/revolver_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.195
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

SWEP.PPSMuzzleEffect = "muzzleflash_pistol_rbull"

SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.AimHold = "revolver"
SWEP.ZoomPos = Vector(0, 0.8339, 5.1582)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.1, -0.2, 0), Angle(-0.2, 0.2, 0)}
SWEP.AnimShootMul = 4
SWEP.AnimShootHandMul = 2
SWEP.Ergonomics = 0.97
SWEP.OpenBolt = true
SWEP.Penetration = 10

SWEP.ShockMultiplier = 3

SWEP.ScrappersSlot = "Secondary"

SWEP.CustomShell = "10mm"

SWEP.WorldPos = Vector(-1, -0.6, -0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(1.1,1.5,23)
SWEP.attAng = Angle(0,-0.2,0)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, -1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(1.5,0.15,0.0), {}},
		["mount"] = Vector(-1,0.55,-0.05),
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-4.5, 1.05, -0.05)}
	},
	underbarrel = {
		["mount"] = Vector(1, -2.8, -0.15),
		["mountAngle"] = Angle(0.22, 8, 0),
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
		wep:ManipulateBoneAngles(113,Angle(0,0,-(360/8)*self.DrumAng))
	end
end

local magnumSound = {"homigrad/weapons/pistols/deagle-1.wav", 75, 90, 100}
local specialSound = {"zcitysnd/sound/weapons/revolver/revolver_fp.wav", 75, 90, 100}

function SWEP:ThinkAdd()
	local magnum = self.Primary.Ammo ~= ".38 Special"
	self.AnimShootMul = magnum and 10 or 4
	self.AnimShootHandMul = magnum and 45 or 2
	self.punchmul = magnum and 15 or 5
	self.punchspeed = magnum and 0.8 or 1
	self.podkid = 3.5
	self.Penetration = 10
	self.Primary.Force = 30
	self.Primary.Damage = magnum and 45 or 40
	self.Primary.Sound = magnum and magnumSound or specialSound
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
