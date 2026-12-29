SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "MP-18"
SWEP.Author = "Izhevsk Mechanical Plant"
SWEP.Instructions = "One-Shot Rifle Chambered in 7.62x54 mm"
SWEP.Category = "Weapons - Sniper Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/tfa_ins2/w_m1014.mdl"

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/MP-18.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "entities/arc9_eft_mp18.png"

SWEP.ShellEject = false
SWEP.ScrappersSlot = "Primary"
SWEP.CustomShell = "12x70"
SWEP.weight = 3
SWEP.addweight = 4
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "7.62x54 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 80
SWEP.Primary.Force = 10
SWEP.Primary.Sound = {"mosin/mosin_tp.wav", 80, 100, 75}
SWEP.Primary.Wait = 0
SWEP.OpenBolt = true
SWEP.WorldModelFake = "models/weapons/tfa_ins2/wpn_mp18_hud_v.mdl"

SWEP.FakePos = Vector(-13, 4.75, 4)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(0,-0.0,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(2,10,2)
SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-25.0, 0.95, 0.5)},
		["mountAngle"] = {picatinny = Angle(1, -0.6, 0.00)},
	},
}

SWEP.FakeEjectBrassATT = "2"

local path = ")weapons/arccw_ur/dbs/"
local common = ")/arccw_uc/common/"
SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.27] = path.."open.ogg",
	[0.4] = path.."eject.ogg",
	[0.60] = path.."struggle.ogg",
	[0.7] = common.."dbs-shell-insert-01.ogg",
	[0.95] =  path.."close.ogg",
}

SWEP.FakeEmptyReloadSounds = {
	[0.27] = path.."open.ogg",
	[0.44] = "weapons/tfa_ins2/mosin/mosin_boltforward.wav",
	[0.65] = path.."struggle.ogg",
	[0.72] = "weapons/tfa_ins2/mosin/mosin_bulletin_2.wav",
	[0.94] =  path.."close.ogg",
}

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"

SWEP.AnimList = {
	["idle"] = "anm_idle",
	["reload"] = "anm_reload",
	["reload_empty"] = "anm_reload",
}
local vector_full = Vector(1,1,1)
SWEP.FakeReloadEvents = {
	[0.15] = function( self )
		if CLIENT and self:Clip1() < 1 then
			self:GetWM():ManipulateBoneScale(4, vector_full)
			self:GetWM():ManipulateBoneScale(3, vector_origin)
		end
	end,
	[0.55] = function( self )
		if CLIENT and self:Clip1() < 1 then
			self:GetWM():ManipulateBoneScale(3, vector_full)
			self:GetWM():ManipulateBoneScale(4, vector_origin)
		end
	end,
}

SWEP.stupidgun = true

SWEP.cameraShakeMul = 0.25

SWEP.LocalMuzzlePos = Vector(31.1,1.15,0.7)
SWEP.LocalMuzzleAng = Angle(0.5,1,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Chocking = false

SWEP.punchmul = 1
SWEP.punchspeed = 0.1

SWEP.ReloadSound = "weapons/tfa_ins2/doublebarrel/shellinsert1.wav"
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.5471, 1.9809)
SWEP.RHandPos = Vector(-15, -2, 4)
SWEP.LHandPos = false
SWEP.Ergonomics = 1
SWEP.Penetration = 15
SWEP.WorldPos = Vector(4, -1, -2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0.62, 0.0, 2.5)
SWEP.attAng = Angle(90, 0, 0)
SWEP.lengthSub = 20
SWEP.DistSound = "mosin/mosin_dist.wav"

SWEP.IsPistol = false
SWEP.ReloadTime = 3.5

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 30

SWEP.NoIdleLoop = true

SWEP.RHPos = Vector(3,-4,3.5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(15,-1,-3.3)
SWEP.LHAng = Angle(-110,-90,-90)
local ang1 = Angle(30, -20, 0)
local ang2 = Angle(-10, 50, 0)
function SWEP:AnimationPost()
	self:BoneSet("l_finger0", vector_origin, ang1)
	self:BoneSet("l_finger02", vector_origin, ang2)
end

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) then
		self:GetWM():ManipulateBoneScale(6, vector_origin)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-2,-5,-5),
	Vector(-2,-5,-5),
	Vector(-2,-5,-12),
	Vector(-2,-4,-8),
	Vector(-2,1,-7),
	Vector(-2,1,-7),
	Vector(-2,1,-5),
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,180),
	Angle(0,0,180),
	Angle(0,0,180),
	Angle(0,0,180),
	Angle(0,0,180),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(2,5,0),
	Angle(2,5,0),
	Angle(5,10,0),
	Angle(5,10,0),
}

function SWEP:GetAnimPos_Insert(time)
	return 0
end

function SWEP:GetAnimPos_Draw(time)
	return 0
end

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
	Angle(-5,15,5),
	Angle(-5,15,15),
	Angle(-5,14,16),
	Angle(-7,16,18),
	Angle(-7,14,20),
	Angle(-6,15,-15),
	Angle(-2,12,-15),
	Angle(0,15,-22),
	Angle(0,14,-45),
	Angle(0,12,-45),
	Angle(0,10,-35),
	Angle(0,0,0)
}
