SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.PrintName = "Milkor MGL"
SWEP.Author = "Milkor (Pty) Ltd"
SWEP.Instructions = "Six-shot Revolver-Type Grenade Launcher Chambered for 40mm Grenades"
SWEP.Category = "Weapons - Grenade Launchers"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/tfa_ins2/w_m1014.mdl"

SWEP.WepSelectIcon2 = Material("vgui/inventory/344a6a6e25caf5cf.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/hud/423gl3"

SWEP.ShellEject = false
SWEP.CustomShell = "ags_shell"
SWEP.weight = 4
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 6
SWEP.Primary.Spread = Vector(0,0,0)
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Grenade 40mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 65
SWEP.Primary.Force = 125
SWEP.UsePhysBullets = true
SWEP.Primary.Sound = {"weapons/m203/m203_tp.wav", 75, 80, 90}
SWEP.SupressedSound = {"weapons/m203/m203_tp.wav", 75, 80, 90}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/fnfal/handling/fnfal_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.2
SWEP.FakeAttachment = "1"
SWEP.OpenBolt = true
SWEP.WorldModelFake = "models/v_models/v_423gl3.mdl"

SWEP.FakePos = Vector(-10, 5, 3)
SWEP.FakeAng = Angle(-2, 0, 0)
SWEP.AttachmentPos = Vector(0,-0.0,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.GunCamPos = Vector(4,-15,-6)
SWEP.GunCamAng = Angle(190,-5,-100)
SWEP.availableAttachments = {
	sight = {
		["mount"] = {picatinny = Vector(-10.5, 2.8, 0.00)},
		["mountType"] = {"picatinny"},
		["empty"] = {
			"empty",
		},
	},
	underbarrel = {
		["mount"] = Vector(-1.5, -2.5, 1.9),
		["mountAngle"] = Angle(0.1, 6, 0),
	},
}
SWEP.StartAtt = {"sightmgl"}

SWEP.FakeEjectBrassATT = "2"

SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.23] = "weapons/m203/handling/m203_openbarrel.wav",
	[0.28] = "weapons/arccw_ur/sw586/extractor1.ogg",
	[0.3] = "weapons/arccw_ur/sw586/rattle.ogg",
	[0.4] = "weapons/m203/handling/m203_deselect.wav",
	[0.47] = "weapons/m203/handling/m203_insertgrenade_01.wav",
	[0.55] = "weapons/m203/handling/m203_deselect.wav",
	[0.57] = "weapons/m203/handling/m203_insertgrenade_01.wav",
	[0.7] = "weapons/m203/handling/m203_deselect.wav",
	[0.72] = "weapons/m203/handling/m203_insertgrenade_02.wav",
	[0.92] = "weapons/m203/handling/m203_closebarrel.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.23] = "weapons/m203/handling/m203_openbarrel.wav",
	[0.28] = "weapons/arccw_ur/sw586/extractor1.ogg",
	[0.3] = "weapons/arccw_ur/sw586/rattle.ogg",
	[0.4] = "weapons/m203/handling/m203_deselect.wav",
	[0.47] = "weapons/m203/handling/m203_insertgrenade_01.wav",
	[0.55] = "weapons/m203/handling/m203_deselect.wav",
	[0.57] = "weapons/m203/handling/m203_insertgrenade_01.wav",
	[0.7] = "weapons/m203/handling/m203_deselect.wav",
	[0.72] = "weapons/m203/handling/m203_insertgrenade_02.wav",
	[0.92] = "weapons/m203/handling/m203_closebarrel.wav",
}

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"

SWEP.AnimList = {
	["idle"] = "idle_raw",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	local ang = Angle(-90, 0, 0)
	ang:RotateAroundAxis(ang:Right(), 180)
	SWEP.FakeReloadEvents = {
		[0.33] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(72)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 71, 83 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.4] = function( self )
			for i = 74, 77 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.55] = function( self )
			for i = 82, 83 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 72, 73 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.7] = function( self )
			for i = 78, 81 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[1.2] = function( self )
			if self:Clip1() >= 1 then
			end
		end,
	}
end

SWEP.cameraShakeMul = 0.5

SWEP.LocalMuzzlePos = Vector(15.5,1.12,-0.6)
SWEP.LocalMuzzleAng = Angle(-0,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
function SWEP:PostFireBullet(bullet)
	SlipWeapon(self, bullet)
end

SWEP.punchmul = 1.5
SWEP.punchspeed = 0.5

SWEP.ReloadSound = "weapons/tfa_ins2/doublebarrel/shellinsert1.wav"
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 1.0877, 3.2894)
SWEP.RHandPos = Vector(-15, -2, 4)
SWEP.LHandPos = false
SWEP.Ergonomics = 0.9
SWEP.Penetration = 0
SWEP.WorldPos = Vector(4, -1, -2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0.3, 0.0, 0)
SWEP.attAng = Angle(0, 0, 0)
SWEP.lengthSub = 20
SWEP.NoIdleLoop = true
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(7.5, 9, -0)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.ReloadTime = 11.5

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 30
SWEP.Supressor = true
SWEP.SetSupressor = true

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

function SWEP:ReloadStartPost()
	if not self or not IsValid(self:GetOwner()) then return end
	hook.Run("HGReloading", self)
end

function SWEP:SendDrum()
	if SERVER then self:SetNWString("drum", table.concat(self.Drum, " ")) end
end

function SWEP:ShiftDrum(val)
	val = math.max(math.Round(val % #self.Drum), 1)
	for i = 1, val do
		table.insert(self.Drum, table.remove(self.Drum, 1))
	end

	self:SetNWInt("drumroll", self:GetNWInt("drumroll", 0) + val)
	self:SetNWString("drum", table.concat(self.Drum, " "))
end

function SWEP:InitializePost()
	self.Drum = {1, 1, 1, 1, 1, 1}
	self.attachments.underbarrel = {[1] = "lasertaser0"}
end

function SWEP:Unload()
	if CLIENT then return end

	for i = 1, #self.Drum do
		self.Drum[i] = 0
	end

	self:SendDrum()
end

function SWEP:GetDrum()
	if (self.DrumLastPredicted or 0) < CurTime() then
		local drum = string.Split(self:GetNWString("drum"), " ")
		for i = 1, #self.Drum do
			self.Drum[i] = tonumber(drum[i]) or 1
		end
	end

	return self.Drum
end

function SWEP:SetDrum(drum)
	self.Drum = drum
	self.DrumLastPredicted = CurTime() + 1
end

local phrases = {
	"Didn't fire...",
	"Lucky me...",
	"I thought that was it...",
	"Still not dead...",
	"I knew it wasn't there! I really did!..",
	"FUCK- Thought it would fire...",
	"HELL YEAH!",
	"Luck is on my side!",
}

local clr_notify = Color(122, 0, 0)
function SWEP:Shoot(override)
	if not self:CanPrimaryAttack() then return false end
	if self:KeyDown(IN_USE) and !IsValid(self:GetOwner().FakeRagdoll) then return false end
	if not self:CanUse() then return false end
	if CLIENT and self:GetOwner() != LocalPlayer() and not override then return false end
	local primary = self.Primary

	if primary.Next > CurTime() then return false end
	if (primary.NextFire or 0) > CurTime() then return false end

	self.Drum = SERVER and self.Drum or CLIENT and self:GetDrum()
	if self.Drum[1] != 1 then
		self.LastPrimaryDryFire = CurTime()
		self:PrimaryShootEmpty()
		primary.Automatic = false
		self:ShiftDrum(1)
		self.shooanim = 1

		local ply = self:GetOwner()
		if SERVER and IsValid(ply) and ply:IsPlayer() and ply.organism and self.Rolled and self:Clip1() > 0 and ply.suiciding then
			ply.organism.adrenalineAdd = ply.organism.adrenalineAdd + self:Clip1()
			ply.organism.fearadd = ply.organism.fearadd + 0.5
			ply:Notify(phrases[math.random(#phrases)], 1, "suicide", nil, nil, clr_notify)
			hg.achievements.AddPlayerAchievement(ply, "deadlygambling", 1)
		end

		return false
	end

	self.Drum[1] = -1
	self:ShiftDrum(1)
	primary.Next = CurTime() + primary.Wait
	self:SetLastShootTime(CurTime())
	primary.Automatic = weapons.Get(self:GetClass()).Primary.Automatic
	self:PrimaryShoot()
	self:PrimaryShootPost()
end

function SWEP:InsertAmmo()
	local owner = self:GetOwner()
	if not owner.GetAmmoCount then self:SetClip1(self:GetMaxClip1()) return end

	local ammo = self:GetPrimaryAmmoType()
	if SERVER then
		owner:GiveAmmo(self:Clip1(), ammo, true)
		self:SetClip1(0)
	end

	local count = owner:GetAmmoCount(ammo)
	local need = math.min(count, self:GetMaxClip1())
	self:SetClip1(need)
	for i = 1, #self.Drum do
		self.Drum[i] = i <= need and 1 or 0
	end

	self:SendDrum()
	owner:SetAmmo(count - need, ammo)
end

function SWEP:PrimaryShootPost()
	if CLIENT then
		if self:Clip1() < 1 then
			self:GetWM():ManipulateBoneScale(73, vector_origin)
		end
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
