SWEP.Base = "weapon_m4super"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Browning Auto-5"
SWEP.Author = "Browning Arms"
SWEP.Instructions = "The Browning Auto-5 was the first mass-produced semi-automatic 12/70 shotgun. Designed by John Browning in 1898 and patented in 1900, it was produced continually for almost 100 years by several makers with production ending in 1998."
SWEP.Category = "Weapons - Shotguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_shot_xm1014.mdl"
SWEP.ReloadSound = "weapons/tfa_ins2/m1014/toz_shell_insert_2.wav"
SWEP.WepSelectIcon2 = Material("vgui/auto5")
SWEP.IconOverride = "entities/zcity/weapon_auto5.png"
SWEP.WorldModelFake = "models/weapons/khrcw2/auto5.mdl"

SWEP.FakePos = Vector(-9.5, 2.8, 3.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.FakeAttachment = "1"
SWEP.AttachmentPos = Vector(-5,-0.05,0.7)
SWEP.AttachmentAng = Angle(0,0,-90)
SWEP.FakeBodyGroups = "000000000"

SWEP.FakeEjectBrassATT = "2"
SWEP.FakeViewBobBone = "CAM_Homefield"
SWEP.FakeReloadSounds = {
	[0.25] = "weapons/ak74/ak74_magout.wav",
	[0.34] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.85] = "weapons/ak74/ak74_magin.wav",
	[0.95] = "weapons/universal/uni_crawl_l_05.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "weapons/ak74/ak74_magout.wav",
	[0.34] = "weapons/ak74/ak74_magout_rattle.wav",
	[0.65] = "weapons/ak74/ak74_magin.wav",
	[0.75] = "weapons/universal/uni_crawl_l_05.wav",

	[0.91] = "weapons/ak74/ak74_boltback.wav",
	[0.96] = "weapons/ak74/ak74_boltrelease.wav",
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"
SWEP.FakeReloadEvents = {
}

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 30

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor5", Vector(-0.2,-0.22,0.1), {}},
	}
}

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(11, 8, -2)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.LocalMuzzlePos = Vector(28.7,0.07,0.3)
SWEP.LocalMuzzleAng = Angle(0.1,-0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weight = 3.5
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "12x70"

SWEP.Primary.ClipSize = 4
SWEP.Primary.DefaultClip = 4
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12/70 gauge"
SWEP.Primary.Cone = 0
SWEP.Primary.Spread = Vector(0.01, 0.01, 0.01)
SWEP.NumBullet = 8

SWEP.Primary.Sound = {"toz_shotgun/toz_fp.wav", 80, 70, 75}
SWEP.Primary.Wait = 0.23
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 65, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 65, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.0527, 1.0646)
SWEP.RHandPos = Vector(-10, -2, 4)
SWEP.LHandPos = Vector(7, -2, 0)
SWEP.SprayRand = {Angle(-0.1, -0.3, 0), Angle(-0.3, 0.3, 0)}
SWEP.Ergonomics = 0.95
SWEP.Penetration = 7
SWEP.WorldPos = Vector(5, -0.5, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(5, 0.7, 0)
SWEP.attAng = Angle(0, -0.1, 90)
SWEP.lengthSub = 18
SWEP.handsAng = Angle(0, -2, 0)
local finger1 = Angle(10, -12, -25)
function SWEP:AnimHoldPost(model)
	self:BoneSet("l_finger0", vector_zero, finger1)
end

function SWEP:GetAnimPos_Insert(time)
	return 0
end

function SWEP:GetAnimPos_Draw(time)
	return 0
end

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "base_reload",
	["reload_empty"] = "base_reload_empty",
	["finish_empty"] = "reloademptyinsert",
	["start_empty"] = "reloadstart",
	["finish"] = "reloadend",
	["insert"] = "reloadinsert",
	["start"] = "reloadstart",
	["cycle"] = "cycle",
}

function SWEP:AnimHoldPost()
end

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) and isstring(self.FakeBodyGroups) then
		self:GetWM():ManipulateBoneScale(48, vector_origin)
		self:GetWM():SetBodyGroups(self.FakeBodyGroups)
	end
end

function SWEP:InitializePost()
	self.AnimStart_Insert = 0
	self.AnimStart_Draw = 0
end

function SWEP:Initialize()
	if self.BaseClass.Initialize then self.BaseClass.Initialize(self) end
	self:SetNWBool("IsCock", false)
end

function SWEP:ThinkAdd()
	if self:Clip1() == 0 then
		self:SetNWBool("IsCock", true)
	end
end

function SWEP:AnimationPost()
end

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,self:Clip1() > 0 and 0 or 0)
		vec[1] = 0
		vec[2] = 0
		vec[3] = -4*self.shooanim
		wep:ManipulateBonePosition(43,vec,false)
	end
end

local function cock(self,time)
	if SERVER then
		self:Draw(true)
	end

	if self:Clip1() == 0 then
		self.drawBullet = nil
	end

	if CLIENT and LocalPlayer() == self:GetOwner() then return end

	net.Start("hgwep draw")
	net.WriteEntity(self)
	net.WriteBool(self.drawBullet)
	net.WriteFloat(CurTime())
	net.Broadcast()
	self.Primary.Next = CurTime() + self.AnimDraw + self.Primary.Wait

	local ply = self:GetOwner()
	self.reloadCoolDown = CurTime() + time
end

SWEP.GunCamPos = Vector(6,-12,-5)
SWEP.GunCamAng = Angle(190,-5,-95)
local vector_full = Vector(1,1,1)
local function reloadFunc(self)
	if not SERVER then return end

	self:SetNetVar("shootgunReload",CurTime() + 1.1)
	self:GetWM():ManipulateBoneScale(48, vector_full)
	self:PlayAnim(self.AnimList["insert"] or "sgreload_insert", 1, false, function()
		self:InsertAmmo(1)
		self:GetWM():ManipulateBoneScale(48, vector_origin)
		local key = hg.KeyDown(self:GetOwner(), IN_RELOAD)
		if key and self:CanReload() then
			reloadFunc(self)
			return
		end
		self:SetNetVar("shootgunReload",CurTime() + (self:GetNWBool("IsCock", false) == true and 1.9 or 0.2))
		local anim = self:GetNWBool("IsCock", false) == true and "finish_empty" or "finish"
		self:PlayAnim(self.AnimList[anim] or "sgreload_finish",self:GetNWBool("IsCock", false) == true and 1.8 or 1,false,function(self)
			if anim == "finish_empty" then
				cock(self,1)
				self:SetNWBool("IsCock", false)
			end
		end,false,true)
	end, false, true)
end

function SWEP:Reload(time)
	local ply = self:GetOwner()
	if ply.organism and (ply.organism.larmamputated or ply.organism.rarmamputated) then return end
	if self.AnimStart_Draw > CurTime() - 0.5 then return end
	if not self:CanUse() then return end
	if self.reloadCoolDown > CurTime() then return end
	if self.Primary.Next > CurTime() then return end
	if self:GetNetVar("shootgunReload",0) > CurTime() then return end

	if self.drawBullet == false and SERVER then
		cock(self,1)
		self:PlayAnim(self.AnimList["cycle"] or "cycle", 1, false, nil, false, true)
		return
	end

	if not self:CanReload() then return end

	if SERVER then
		self:SetNetVar("shootgunReload",CurTime() + 1.1)
		self:PlayAnim(self.AnimList["start"] or "sgreload_start",1,false,function()
			self:SetNetVar("shootgunReload",CurTime() + 1.1)
			reloadFunc(self)
		end,
			false,true)
	end
end

function SWEP:CanPrimaryAttack()
	return not (self:GetNetVar("shootgunReload",0) > CurTime())
end

SWEP.AnimsEvents = {
	["reloademptyinsert"] = {
		[0.0] = function(self)
			self:EmitSound("weapons/arccw_ud/m1014/chback.ogg")
			self:GetWM():ManipulateBoneScale(48, vector_full)
		end,
		[0.12] = function(self)
			self:EmitSound("weapons/m590/m590_pumpforward.wav")
		end,
		[0.18] = function(self)
			self:GetWM():ManipulateBoneScale(48, vector_origin)
		end,
	},
	["reloadinsert"] = {
		[0.0] = function(self)
			self:EmitSound("weapons/spas12/handling/toz_shell_insert_"..math.random(1,3)..".wav")
			self:GetWM():ManipulateBoneScale(48, vector_full)
		end,
		[0.8] = function(self)
			self:GetWM():ManipulateBoneScale(48, vector_origin)
		end,
	}
}

SWEP.RHPos = Vector(1,-4.5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(15,-1,-3)
SWEP.LHAng = Angle(-110,-90,-90)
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
