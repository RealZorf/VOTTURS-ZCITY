SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "M79"
SWEP.Author = "Springfield Armory"
SWEP.Instructions = "The M79 grenade launcher is a single-shot, shoulder-fired, break-action grenade launcher that fires a 40mm grenade, which uses what the US Army calls the High-Low Propulsion System to keep recoil forces low, and first appeared during the Vietnam War."
SWEP.Category = "Weapons - Grenade Launchers"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_shot_m3super90.mdl"

SWEP.WepSelectIcon2 = Material("vgui/inventory/weapon_m79")
SWEP.IconOverride = "entities/zcity/weapon_m79ti.png"

SWEP.addSprayMul = 1
SWEP.ShellEject = false
SWEP.ScrappersSlot = "Primary"
SWEP.CustomShell = "ags_shell"
SWEP.weight = 3
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Grenade 40mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 65
SWEP.Primary.Force = 125
SWEP.Primary.Sound = {"weapons/tfa_ins2/doublebarrel_sawnoff/doublebarrelsawn_fire.wav", 80, 100, 75}
SWEP.Primary.Wait = 0
SWEP.Primary.Spread = Vector(0,0,0)
SWEP.OpenBolt = true
SWEP.WorldModelFake = "models/weapons/arccw/c_ud_m79.mdl"

SWEP.FakePos = Vector(-13, 3.8, 3.5)
SWEP.FakeAng = Angle(0, -0, 0)
SWEP.AttachmentPos = Vector(0,-0.2,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"

SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(2,10,2)
SWEP.FakeEjectBrassATT = "2"

local path = ")weapons/arccw_ur/dbs/"
local common = ")/arccw_uc/common/"
SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds =  {
	[0.25] = path.."open.ogg",
	[0.48] = path.."eject.ogg",
	[0.6] = path.."struggle.ogg",
	[0.70] = common.."dbs-shell-insert-02.ogg",
	[0.95] =  path.."close.ogg",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "arccw_uc/common/40mm/203open.ogg",
	[0.48] = "weapons/arccw_ur/spas12/turn.ogg	",
	[0.6] = "weapons/m203/handling/m203_deselect.wav",
	[0.7] = "arccw_uc/common/40mm/203insert.ogg",
	[0.9] =  "arccw_uc/common/40mm/203close.ogg",
}

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.RecoilMul = 0.1

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
SWEP.NoIdleLoop = true
local vector_full = Vector(1,1,1)
SWEP.FakeReloadEvents = {
	[0.15] = function( self )
		self:GetWM():ManipulateBoneScale(48, vector_origin)
	end,
	[0.6] = function( self )
		self:GetWM():ManipulateBoneScale(48, vector_full)
	end,
}

SWEP.stupidgun = false

SWEP.FakeBodyGroups = "000000"

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) and isstring(self.FakeBodyGroups) then
		self:GetWM():SetBodyGroups(self.FakeBodyGroups)
	end
end

SWEP.cameraShakeMul = 0.05

SWEP.LocalMuzzlePos = Vector(19,0.35,-0.5)
SWEP.LocalMuzzleAng = Angle(0,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Chocking = false

SWEP.punchmul = 0.5
SWEP.punchspeed = 2

SWEP.NumBullet = 1
SWEP.AnimShootMul = 1
SWEP.AnimShootHandMul = 1
SWEP.ReloadSound = "weapons/tfa_ins2/doublebarrel/shellinsert1.wav"
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.29, 1.3151)
SWEP.RHandPos = Vector(-15, -2, 4)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.5, -0.2, 0), Angle(-1, 0.2, 0)}
SWEP.Ergonomics = 0.97
SWEP.Penetration = 0
SWEP.WorldPos = Vector(4, -1, -2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0, 0.0, 0)
SWEP.attAng = Angle(0, 0, 0)
SWEP.lengthSub = 20
SWEP.DistSound = "toz_shotgun/toz_dist.wav"

SWEP.IsPistol = false
SWEP.animposmul = 1.5
SWEP.ReloadTime = 3

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 50

SWEP.Supressor = true
SWEP.SetSupressor = true
SWEP.SupressedSound = {"weapons/m203/m203_tp.wav", 75, 80, 90}

SWEP.ReloadHold = "pistol"

function SWEP:ReloadStartPost()
	if not self or not IsValid(self:GetOwner()) then return end
	self.reloadMiddle = CurTime() + self.ReloadTime / 3
end
SWEP.Shooted = 0
function SWEP:Shoot(override)
	if not self:CanPrimaryAttack() then return false end
	if not self:CanUse() then return false end
	if CLIENT and self:GetOwner() != LocalPlayer() and not override then return false end
	local primary = self.Primary

	if primary.Next > CurTime() then return false end
	if (primary.NextFire or 0) > CurTime() then return false end
	if not self.drawBullet or (self:Clip1() == 0 and not override) then
		self.LastPrimaryDryFire = CurTime()
		self:PrimaryShootEmpty()
		primary.Automatic = false
		return false
	end
	self.Shooted = self.Shooted + 1

	primary.Next = CurTime() + primary.Wait
	self:SetLastShootTime(CurTime())
	self:PrimaryShoot()
	self:PrimaryShootPost()
end

function SWEP:Step()
	self:CoreStep()
	local owner = self:GetOwner()
	if not IsValid(owner) or not IsValid(self) then return end
	if CLIENT then
		if self.reloadMiddle and self.reloadMiddle < CurTime() then
			if self.Shooted > 0 then
				local ammotype = hg.ammotypes[string.lower( string.Replace( self.Primary and self.Primary.Ammo or "nil"," ", "") )].BulletSettings
				self:MakeShell(ammotype.Shell, owner:GetBonePosition(owner:LookupBone("ValveBiped.Bip01_L_Hand")), Angle(0,0,0), Vector(0,0,0))
				self.Shooted = self.Shooted - 1
			else
				self.reloadMiddle = nil
			end
		end
	end
end

function SWEP:PrimaryShootPost()
	if CLIENT and IsValid(self:GetWM()) then
		self:GetWM():ManipulateBoneScale(48, vector_origin)
	end
end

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
SWEP.UsePhysBullets = true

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
