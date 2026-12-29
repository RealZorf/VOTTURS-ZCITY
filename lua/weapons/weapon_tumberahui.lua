SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Tumbera"
SWEP.Author = "Unknown..."
SWEP.Instructions = "Handmade single-shot 12/70 shotgun."
SWEP.Category = "Weapons - Shotguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_shot_m3super90.mdl"

SWEP.WepSelectIcon2 = Material("vgui/inventory/eddd/Palka_raz_v_gody.png")
SWEP.IconOverride = "vgui/inventory/eddd/Palka_raz_v_gody.png"

SWEP.addSprayMul = 3
SWEP.ShellEject = false
SWEP.ScrappersSlot = "Primary"
SWEP.CustomShell = "12x70"
SWEP.weight = 2
SWEP.addweight = 3
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12/70 gauge"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 16
SWEP.Primary.Spread = Vector(0.065, 0.065, 0.065)
SWEP.Primary.Force = 12
SWEP.Primary.Sound = {"weapons/tfa_ins2/doublebarrel_sawnoff/doublebarrelsawn_fire.wav", 80, 100, 75}
SWEP.SupressedSound = {"weapons/arccw_ud/870/fire-sup-05.ogg", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"weapons/m84/m84_bounce_01.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0
SWEP.OpenBolt = true
SWEP.WorldModelFake = "models/weapons/w_makeshift/tumbera.mdl"
SWEP.FakeScale = 0.95

SWEP.FakePos = Vector(-7.5, 3.0, 2.7)
SWEP.FakeAng = Angle(0, -0, 0)
SWEP.AttachmentPos = Vector(0,-0.2,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "muzzleflash"

SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.CanEpicRun = true
SWEP.EpicRunPos = Vector(2,0,2)
SWEP.FakeEjectBrassATT = "2"
SWEP.availableAttachments = {
	barrel = {
		["mount"] = Vector(0.45,.65,-0.05),
		[1] = {"supressor6", Vector(0,0,0), {}},
	},
}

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
	[0.25] = "universal/uni_bipodretract.wav",
	[0.48] = path.."eject.ogg",
	[0.6] = path.."struggle.ogg",
	[0.69] = common.."dbs-shell-insert-01.ogg",
	[0.95] =  "universal/uni_bipoddeploy_start.wav",
}

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"

SWEP.AnimList = {
	["idle"] = "idle_sights",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
SWEP.NoIdleLoop = true

SWEP.stupidgun = false

SWEP.FakeBodyGroups = "000000"

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) and isstring(self.FakeBodyGroups) then
		self:GetWM():SetBodyGroups(self.FakeBodyGroups)
	end
end

SWEP.cameraShakeMul = 0.8

SWEP.LocalMuzzlePos = Vector(15.8,0.3,0.2)
SWEP.LocalMuzzleAng = Angle(0,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Chocking = false

SWEP.punchmul = 1.8
SWEP.punchspeed = 0.5

SWEP.NumBullet = 8
SWEP.AnimShootMul = 3
SWEP.AnimShootHandMul = 12
SWEP.ReloadSound = "weapons/tfa_ins2/doublebarrel/shellinsert1.wav"

SWEP.holsteredPos = Vector(10.5, 8, -3)
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.2966, 2.4456)
SWEP.RHandPos = Vector(-15, -2, 4)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.8, -0.4, 0), Angle(-2, 0.4, 0)}
SWEP.Ergonomics = 0.85
SWEP.Penetration = 7
SWEP.WorldPos = Vector(4, -1, -2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-0, 0.0, 0)
SWEP.attAng = Angle(0, 0, 0)
SWEP.lengthSub = 20
SWEP.DistSound = "toz_shotgun/toz_dist.wav"

SWEP.animposmul = 1.5
SWEP.ReloadTime = 4.5
SWEP.podkid = 4

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 90

SWEP.ReloadHold = "pistol"

function SWEP:ReloadStartPost()
	if not self or not IsValid(self:GetOwner()) then return end
	self.reloadMiddle = CurTime() + self.ReloadTime / 3
end
SWEP.Shooted = 0
function SWEP:Shoot(_, ply, override)
	if IsValid(self) then
		if not self:CanPrimaryAttack() then return false end
		if not self:CanUse() then return false end
		if CLIENT and self:GetOwner() != LocalPlayer() and not override then return false end
		if not self:GetNWBool("IsShooting") then
			self:PlayAnim("fire",1,nil,false)
			self:SetNWBool("IsShooting", true)
			timer.Simple(0.35, function()
				local primary = self.Primary
				self:SetNWBool("IsShooting", false)
				if primary.Next > CurTime() then return false end
				if (primary.NextFire or 0) > CurTime() then return false end
				if not self.drawBullet or (self:Clip1() == 0 and not override) then
					self.LastPrimaryDryFire = CurTime()
					self:PrimaryShootEmpty()
					primary.Automatic = false
					return false
				end
				if not IsValid(self:GetOwner()) then return end
				local ply = self:GetOwner()
				local wep = IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon()
				if wep:GetClass() == "weapon_tumberahui" then
					self.Shooted = self.Shooted + 1

					primary.Next = CurTime() + primary.Wait
					self:SetLastShootTime(CurTime())
					self:PrimaryShoot()
					self:PrimaryShootPost()
				end
			end)
		end
	end
end

function SWEP:PrimaryShootPost()
	self:SetNWBool("IsShooting", false)
end

function SWEP:Step()
	self:CoreStep()
	local owner = self:GetOwner()
	if not IsValid(owner) or not IsValid(self) then return end
	if CLIENT then
		if self.reloadMiddle and self.reloadMiddle < CurTime() then
			if self.Shooted > 0 then
				local ammotype = hg.ammotypes[string.lower( string.Replace( self.Primary and self.Primary.Ammo or "nil"," ", "") )].BulletSettings
				self:MakeShell(ammotype.Shell, owner:GetBonePosition(owner:LookupBone("ValveBiped.Bip01_R_Hand")), Angle(0,0,0), Vector(0,0,0))
				self.Shooted = self.Shooted - 1
			else
				self.reloadMiddle = nil
			end
		end
	end
end

function SWEP:Initialize()
	if self.BaseClass.Initialize then self.BaseClass.Initialize(self) end
	self:SetNWBool("IsShooting", false)
end

SWEP.AnimsEvents = {
	["fire"] = {
		[0.0] = function(self)
			self:EmitSound("universal/uni_gl_beginreload_01.wav",75)
		end,
	},
}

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
