SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "M60E6"
SWEP.Author = "U.S. Ordnance"
SWEP.Instructions = "Modernized Version of the 7.62x51 mm M60 machine gun.\n\nRate of fire 550 rounds per minute"
SWEP.Category = "Weapons - Machineguns"
SWEP.Primary.ClipSize = 100
SWEP.Primary.DefaultClip = 100
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "7.62x51 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 65
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 65
SWEP.Primary.Sound = {"homigrad/weapons/rifle/hmg2.wav", 75, 100, 110}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/fnfal/handling/fnfal_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.SupressedSound = {"homigrad/weapons/rifle/m4a1-1.wav", 65, 90, 100}
SWEP.Primary.Wait = 0.11
SWEP.ReloadTime = 12

SWEP.FakeEjectBrassATT = "2"
SWEP.FakeBodyGroups = "1111213222211"
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/pkm/pkm_coverup.wav",
	"none",
	"none",
	"pwb2/weapons/pkm/pkm_boxout.wav",
	"none",
	"pwb2/weapons/pkm/pkm_boxin.wav",
	"none",
	"none",
	"pwb2/weapons/pkm/pkm_coverdown.wav",
	"none",
	"none",
	"none",
	"none"
}

local function UpdateVisualBullets(mdl,count)
	for i = 1, 27 do
		local boneid = 122 + i
		mdl:ManipulateBoneScale(boneid,i <= count and Vector(1,1,1) or Vector(0,0,0))
	end
end

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("fire",0.25,nil,false)
		UpdateVisualBullets(self:GetWM(),self:Clip1())
	end
	local owner = self:GetOwner()
	if ( SERVER or self:IsLocal2() ) and owner:OnGround() then
		if IsValid(owner) and owner:IsPlayer() then
			owner:SetVelocity(owner:GetVelocity() - owner:GetVelocity()/0.45)
		end
	end
	SlipWeapon(self, bullet)
end

SWEP.CanSuicide = false

SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rif_ak47.mdl"
SWEP.WorldModelFake = "models/weapons/arc9/darsu_eft/c_m60.mdl"

SWEP.FakeAttachment = "1"
SWEP.FakePos = Vector(-8, 5.2, 7.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.RestPosition = Vector(13, 2, 3)
SWEP.AttachmentPos = Vector(1,0,0)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty"
}

SWEP.GunCamPos = Vector(6,-17,-4)
SWEP.GunCamAng = Angle(190,0,-90)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 40

SWEP.FakeReloadSounds = {
	[0.25] = "weapons/m249/m249_coveropen.wav",
	[0.35] = "weapons/m249/m249_beltremove.wav",
	[0.45] = "weapons/m249/m249_magout.wav",
	[0.63] = "weapons/m249/m249_shoulder.wav",
	[0.65] = "weapons/m249/m249_magin.wav",
	[0.74] = "weapons/m249/m249_beltpullout.wav",
	[0.87] = "weapons/m249/m249_beltalign.wav",
	[0.5] = "weapons/m249/m249_fetchmag.wav",
	[0.95] = "weapons/m249/m249_coverclose.wav",
	[1.05] = "weapons/m249/m249_shoulder.wav"
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "weapons/m249/m249_coveropen.wav",
	[0.35] = "weapons/m249/m249_magout.wav",
	[0.4] = "weapons/m249/m249_shoulder.wav",
	[0.55] = "weapons/m249/m249_magin.wav",
	[0.65] = "weapons/m249/m249_beltpullout.wav",
	[0.75] = "weapons/m249/m249_beltalign.wav",
	[0.45] = "weapons/m249/m249_fetchmag.wav",
	[0.85] = "weapons/m249/m249_coverclose.wav",
	[0.97] = "weapons/m249/m249_boltback.wav",
	[1] = "weapons/m249/m249_boltrelease.wav",
	[1.08] = "weapons/m249/m249_shoulder.wav"
}

if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.4] = function( self, timeMul )
			if self:Clip1() < 1 then
				hg.CreateMag( self, Vector(30,0,0), nil, true )
				self:GetWM():SetBodygroup(3,0)
				self:GetWM():SetBodygroup(2,0)
				self:GetWM():SetBodygroup(11,0)
			end
		end,
		[0.45] = function( self, timeMul )
			if self:Clip1() < 1 then
				self:GetWM():SetBodygroup(2,1)
				UpdateVisualBullets(self:GetWM(),40)
				self:GetWM():SetBodygroup(3,1)
				self:GetWM():SetBodygroup(11,1)
			end
		end,
		[0.5] = function( self, timeMul )
			if self:Clip1() >= 1 then
				UpdateVisualBullets(self:GetWM(),40)
			end
		end,
	}
end
SWEP.FakeMagDropBone = 96
SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_m60_dropped.mdl"
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0.0,0,0)
SWEP.lmagang2 = Angle(0,0,0)
SWEP.ScrappersSlot = "Primary"
SWEP.weight = 4.5

SWEP.ShockMultiplier = 2

SWEP.CustomShell = "762x51"
SWEP.CustomSecShell = "m60len"

SWEP.WepSelectIcon2 = Material("vgui/inventory/newernewer/pisunM60.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/inventory/newernewer/pisunM60.png"

SWEP.weaponInvCategory = 1
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 1.0253, 7.3733)
SWEP.RHandPos = Vector(4, -2, 0)
SWEP.LHandPos = Vector(7, -2, -2)
SWEP.ShellEject = "EjectBrass_762Nato"
SWEP.Spray = {}
for i = 1, 100 do
	SWEP.Spray[i] = Angle(-0.05 - math.cos(i) * 0.04, math.cos(i * i) * 0.05, 0) * 2
end

SWEP.LocalMuzzlePos = Vector(28.2,0.95,3.85)
SWEP.LocalMuzzleAng = Angle(-0.0,-0.35,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.PPSMuzzleEffect = "muzzleflash_m24"

SWEP.Ergonomics = 0.8
SWEP.OpenBolt = true
SWEP.Penetration = 20
SWEP.WorldPos = Vector(-1, -0.5, 0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(-0.00, -0.0, 0)
SWEP.AimHands = Vector(0, 1, -3.5)
SWEP.lengthSub = 15
SWEP.DistSound = "m249/m249_dist.wav"
SWEP.bipodAvailable = true
SWEP.bipodsub = 15

SWEP.RecoilMul = 0.4

SWEP.availableAttachments = {
	sight = {
		["mountType"] = {"picatinny", "sightbarrel"},
		["mount"] = {sightbarrel = Vector(-13.5, 0.0, 0.05), picatinny = Vector(-26.3, 2.49, 0.0)}
	},
	barrel = {
		[1] = {"supressor7", Vector(-1.3, -0.1, -0.05), {}},
	},
	underbarrel = {
		["mount"] = {["picatinny_small"] =Vector(1.2, 0.08, 0.5)},
		["mountAngle"] = {["picatinny_small"] = Angle(1.25, 0, 0)},
		["mountType"] = {"picatinny_small"},
		["removehuy"] = {
			["picatinny_small"] = {
			}
		}
	},
	grip = {
		["mount"] = Vector(-0.15,-1.35,-0.02),
		["mountType"] = "picatinny"
	},
}

if CLIENT then
	function SWEP:ThinkAdd()
		local wm = self:GetWM()
		if IsValid(wm) and not self.reload then wm:SetBodyGroups(self:HasAttachment("sight", "ironsightm60") and "1111213221211" or self.FakeBodyGroups) end
	end
end

SWEP.StartAtt = {"ironsightm60"}
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(1, 11, -6)
SWEP.holsteredAng = Angle(210, 0, 170)
SWEP.RHPos = Vector(4,-7,4)
SWEP.RHAng = Angle(0,-12,90)
SWEP.LHPos = Vector(9,-4,-5)
SWEP.LHAng = Angle(-10,10,-120)
function SWEP:ModelCreated(model)
	model:SetBodyGroups(self.FakeBodyGroups)
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(5,-2,7),
	Vector(7,-2,4),
	Vector(-5,-5,1),
	Vector(-5,-5,1),
	Vector(-15,-5,1),
	Vector(-5,-2,15),
	Vector(-5,-5,1),
	Vector(7,-2,4),
	Vector(5,-2,7),
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(45,0,-90),
	Angle(45,0,-90),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(10,0,0),
	Angle(10,0,0),
	Angle(0,15,0),
	Angle(15,15,0),
	Angle(-15,-15,0),
	Angle(-15,-5,0),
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
