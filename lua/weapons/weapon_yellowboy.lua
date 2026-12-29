SWEP.Base = "weapon_m4super"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Winchester Model 1866"
SWEP.Author = "Winchester Repeating Arms Company"
SWEP.Instructions = [[Nicknamed the "Yellow Boy" for the characteristic hue of the receiver, the Winchester Model 1866 was an improved version of the Henry 1860, in particular allowing for faster and easier loading. Chambered in .38 Special.]]
SWEP.Category = "Weapons - Sniper Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_shot_m3super90.mdl"
SWEP.WorldModelFake = "models/weapons/tfre/c_henryrifle.mdl"

SWEP.FakePos = Vector(-16, 4.8, 8.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(2,0,0)
SWEP.AttachmentAng = Angle(0,0,0)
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

SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Thigh"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 50

SWEP.FakeVPShouldUseHand = false

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/Ogon_po_Dinozavram_i_Gay.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/entities/tfa_tfre_yellowboy"
SWEP.DistSound = "mp5k/mp5k_dist.wav"

SWEP.LocalMuzzlePos = Vector(38.8,0.55,4.5)
SWEP.LocalMuzzleAng = Angle(0.15,-0.02,0)
SWEP.WeaponEyeAngles = Angle(-0.7,0.1,0)
SWEP.CustomShell = "10mm"

SWEP.ReloadSound = "weapons/remington_870/870_shell_in_1.wav"
SWEP.CockSound = "pwb2/weapons/ithaca37stakeout/pump.wav"
SWEP.weight = 2
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.ShellEject = "EjectBrass_57"
SWEP.AutomaticDraw = false
SWEP.Primary.ClipSize = 13
SWEP.podkid = 0
SWEP.Primary.DefaultClip = 13
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".38 Special"
SWEP.Primary.Cone = 0
SWEP.Primary.Spread = Vector(0.0, 0.0, 0.0)
SWEP.Primary.Damage = 40
SWEP.Primary.Force = 30
SWEP.Primary.Sound = {"weapons/kf2_winchester/fire.wav", 80, 90, 100}
SWEP.SupressedSound = {"toz_shotgun/toz_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"weapons/mp5k/mp5k_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.availableAttachments = {
}

SWEP.Primary.Wait = 0.25
SWEP.NumBullet = 1
SWEP.AnimShootMul = 1
SWEP.AnimShootHandMul = 1
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, 0.5109, 5.3165)
SWEP.RHandPos = Vector(0, 0, -1)
SWEP.LHandPos = Vector(7, 0, -2)
SWEP.Ergonomics = 1.1
SWEP.Penetration = 10
SWEP.WorldPos = Vector(0.2, -0.5, 1.2)
SWEP.WorldAng = Angle(0.7, -0.1, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0.4, -0.15, 0)
SWEP.attAng = Angle(0, 0.2, 0)
SWEP.lengthSub = 20

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(4, 8, -7.5)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.EjectPos = Vector(4.2,27,-3.5)
SWEP.EjectAng = Angle(-90,-90,0)
SWEP.AnimList = {
	["idle"] = "idle01",
	["reload"] = "reload1",
	["reload_empty"] = "reload1",
	["finish_empty"] = "reload3",
	["finish"] = "reload3",
	["insert"] = "reload2",
	["start"] = "reload1",
	["cycle"] = "pump",
}
SWEP.NoIdleLoop = true
SWEP.AnimsEvents = {
	["reload2"] = {
		[0.27] = function(self, mdl)
			self:EmitSound("weapons/kf2_winchester/bulletinsert"..math.random(2,5)..".wav")
			mdl:ManipulateBoneScale(mdl:LookupBone("polymsh_detached6"), Vector(1, 1, 1))
		end,
	},
	["reload3"] = {
		[0.0] = function(self, mdl)
			mdl:ManipulateBoneScale(mdl:LookupBone("polymsh_detached6"), vector_origin)
		end,
	},
	["pump"] = {
		[0.0] = function(self)
			self:EmitSound("weapons/kf2_winchester/lever.wav")
		end,
	}
}

SWEP.stupidgun = false

function SWEP:PostFireBullet(bullet)
	if CLIENT then
		self:PlayAnim("fire01",1,nil,false)
	end
end

function SWEP:ModelCreated(mdl)
	mdl:ManipulateBoneScale(mdl:LookupBone("polymsh_detached6"), vector_origin)
end

function SWEP:AnimationPost()
	local animpos = math.Clamp(self:GetAnimPos_Draw(CurTime()),0,1)
	local sin = 1 - animpos
	if sin >= 0.5 then
		sin = 1 - sin
	else
		sin = sin * 1
	end
	sin = sin * 2

	sin = math.ease.InOutSine(sin)
	if sin > 0 then
		self.LHPos[1] = 18 - sin * 6
		self.RHPos[1] = 1 - sin * 4
		self.inanim = true
	else
		self.inanim = nil
	end

	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		wep:ManipulateBonePosition(4,Vector(0,0,sin * -3),false)
	end
end

function SWEP:GetAnimPos_Insert(time)
	return 0
end

function SWEP:GetAnimPos_Draw(time)
	return 0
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
	if CLIENT then self:PlaySnd(self.CockSound or "weapons/shotgun/shotgun_cock.wav",true,CHAN_AUTO) end

	local ply = self:GetOwner()
	self.reloadCoolDown = CurTime() + time
end

SWEP.GunCamPos = Vector(6,-12,-5)
SWEP.GunCamAng = Angle(190,-5,-95)
SWEP.MagIndex = 55
local vector_full = Vector(1,1,1)
local function reloadFunc(self)
	if not SERVER then return end

	self:SetNetVar("shootgunReload",CurTime() + 1.1)
	if self.MagIndex then
		self:GetWM():ManipulateBoneScale(self.MagIndex, vector_full)
	end

	self:PlayAnim(self.AnimList["insert"] or "sgreload_insert", 0.9, false, function()
		self:InsertAmmo(1)
		if self.MagIndex then
			self:GetWM():ManipulateBoneScale(self.MagIndex, vector_origin)
		end

		local key = hg.KeyDown(self:GetOwner(), IN_RELOAD)
		if key and self:CanReload() then
			reloadFunc(self)
			return
		end

		if !self.drawBullet then
			cock(self,1)
			self:PlayAnim(self.AnimList["finish_empty"] or "sgreload_finish_empty", 0.7, false, function(self) self:SetNetVar("shootgunReload", 0) end, false, true)
		else
			self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 0.7, false, function(self) self:SetNetVar("shootgunReload", 0) end, false, true)
		end
	end, false, true)
end

SWEP.FakeEjectBrassATT = "polymsh1"

function SWEP:Reload(time)
	if self.AnimStart_Draw > CurTime() - 0.5 then return end
	if not self:CanUse() then return end
	if self.reloadCoolDown > CurTime() then return end
	if self.Primary.Next > CurTime() then return end
	if self:GetNetVar("shootgunReload", 0) > CurTime() then return end
	local ply = self:GetOwner()
	if ply.organism and (ply.organism.larmamputated or ply.organism.rarmamputated) then return end

	if self.drawBullet == false and SERVER then
		cock(self,1)
		self:SetNetVar("shootgunReload",CurTime() + 0.5)
		self:PlayAnim(self.AnimList["cycle"] or "cycle", 0.73, false, nil, false, true)
		return
	end

	if not self:CanReload() then return end

	if SERVER then
		self:SetNetVar("shootgunReload", CurTime() + 1.1)
		self:PlayAnim(self.AnimList["start"] or "sgreload_start",0.8,false,function()
			reloadFunc(self)
		end,
			false, true)
	end
end

function SWEP:CanPrimaryAttack()
	return not (self:GetNetVar("shootgunReload",0) > CurTime())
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
	Angle(-5,9,5),
	Angle(-5,9,14),
	Angle(-5,9,16),
	Angle(-6,10,15),
	Angle(-5,9,16),
	Angle(-10,15,-15),
	Angle(-2,22,-15),
	Angle(0,25,-32),
	Angle(0,24,-45),
	Angle(0,22,-55),
	Angle(0,20,-56),
	Angle(0,0,0)
}
