SWEP.Base = "weapon_m4super"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "China Lake"
SWEP.Author = "Naval Air Weapons Station (NAWS) China Lake Facility"
SWEP.Instructions = "Pump-action grenade launcher chambered in 40mm grenades."
SWEP.Category = "Weapons - Grenade Launchers"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_shot_m3super90.mdl"
SWEP.WorldModelFake = "models/easy/cw/weapons/vm_la_t9pump.mdl"
SWEP.FakeScale = 0.98

SWEP.FakePos = Vector(-2.2, 2.3, 6.5)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.FakeAttachment = "muzzle"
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

SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewPunchDiv = 30

SWEP.FakeVPShouldUseHand = false

SWEP.WepSelectIcon2 = Material("vgui/spawnicons/icon_cac_weapon_la_t9pump")
SWEP.IconOverride = "entities/zcity/weapon_chinazeslake.png"

SWEP.LocalMuzzlePos = Vector(22.2,-0.3,4.0)
SWEP.LocalMuzzleAng = Angle(2.5,-0.00,0)
SWEP.WeaponEyeAngles = Angle(-0.0,0.0,0)
SWEP.CustomShell = "ags_shell"

SWEP.ReloadSound = "weapons/remington_870/870_shell_in_1.wav"
SWEP.CockSound = "pwb2/weapons/ithaca37stakeout/pump.wav"
SWEP.weight = 4.5
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.ShellEject = "ShotgunShellEject"
SWEP.AutomaticDraw = false
SWEP.Primary.ClipSize = 3
SWEP.Primary.DefaultClip = 3
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Grenade 40mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Spread = Vector(0.007, 0.007, 0.007)
SWEP.Primary.Sound = {"zcitysnd/sound/weapons/firearms/shtg_remington870/remington_fire_01.wav", 80, 90, 100}
SWEP.availableAttachments = {
}

SWEP.Primary.Wait = 0.25
SWEP.NumBullet = 1
SWEP.AnimShootMul = 3
SWEP.AnimShootHandMul = 6
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 55, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.3593, 6.5063)
SWEP.RHandPos = Vector(0, 0, -1)
SWEP.LHandPos = Vector(7, 0, -2)
SWEP.Ergonomics = 0.85
SWEP.Penetration = 7
SWEP.WorldPos = Vector(0.2, -0.5, 1.2)
SWEP.WorldAng = Angle(0.7, -0.1, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(-2, -0.15, 0)
SWEP.attAng = Angle(0, 0.2, 0)
SWEP.lengthSub = 20

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(2, 8.2, -8)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.AnimList = {
	["idle"] = "jog_out",
	["reload"] = "base_reload_start",
	["reload_empty"] = "reload_start",
	["finish_empty"] = "reload_end",
	["finish"] = "reload_end",
	["insert"] = "reload_loop",
	["start"] = "reload_start",
	["cycle"] = "rechamber",
}
SWEP.NoIdleLoop = true
SWEP.AnimsEvents = {
	["reload_start"] = {
		[0.2] = function(self, mdl)
			mdl:ManipulateBoneScale(mdl:LookupBone("j_shell1"), Vector(1, 1, 1))
		end,
		[0.5] = function(self, mdl)
			self:EmitSound("weapons/gp30/handling/gp30_insertgrenade_0"..math.random(1,2)..".wav")
		end,
	},
	["reload_loop"] = {
		[0.0] = function(self, mdl)
			mdl:ManipulateBoneScale(mdl:LookupBone("j_shell1"), Vector(1, 1, 1))
		end,
		[0.3] = function(self, mdl)
			self:EmitSound("weapons/gp30/handling/gp30_insertgrenade_0"..math.random(1,2)..".wav")
		end,
	},
	["reload_end"] = {
		[0.0] = function(self, mdl)
			mdl:ManipulateBoneScale(mdl:LookupBone("j_shell1"), vector_origin)
		end,
	},
	["rechamber"] = {
		[0.1] = function(self)
			self:EmitSound("arccw_uc/common/40mm/203open.ogg")
		end,
		[0.45] = function(self)
			self:EmitSound("arccw_uc/common/40mm/203close.ogg")
		end
	}
}

SWEP.stupidgun = false

function SWEP:ModelCreated(mdl)
	mdl:ManipulateBoneScale(mdl:LookupBone("j_shell1"), vector_origin)
	mdl:ManipulateBoneScale(mdl:LookupBone("j_shell2"), vector_origin)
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
local function reloadFunc(self)
	if not SERVER then return end

	if not IsValid(self) then return end
	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then self:SetNetVar("shootgunReload", 0) return end

	self:SetNetVar("shootgunReload",CurTime() + 1.6)
	if (self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType())) >= 2 then
		self:PlayAnim(self.AnimList["insert"] or "sgreload_insert", 1.5, false, function()
			if not IsValid(self) then return end
			local owner = self:GetOwner()
			if not IsValid(owner) or not owner:IsPlayer() then self:SetNetVar("shootgunReload", 0) return end

			self:InsertAmmo(1)
			local key = hg.KeyDown(self:GetOwner(), IN_RELOAD)
			if key and self:CanReload() then
				reloadFunc(self)
				return
			end

			if !self.drawBullet then
				cock(self,1)
				self:PlayAnim(self.AnimList["finish_empty"] or "sgreload_finish_empty", 1.2, false, function(self) self:SetNetVar("shootgunReload", 0) end, false, true)
			else
				self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 1.2, false, function(self) self:SetNetVar("shootgunReload", 0) end, false, true)
			end
		end, false, true)
	else
		cock(self,1)
		self.drawBullet = true
		self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 1.2,false,function(self) self:SetNetVar("shootgunReload",0) end,false,true)
	end
end

SWEP.FakeEjectBrassATT = "shell_eject"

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
		self:PlayAnim(self.AnimList["cycle"] or "cycle", 1.2, false, nil, false, true)
		return
	end

	if not self:CanReload() then return end

	if SERVER then
		self:SetNetVar("shootgunReload", CurTime() + 2)
		self:PlayAnim(self.AnimList["start"] or "sgreload_start",1.9,false,function()
			if not IsValid(self) then return end
			local owner = self:GetOwner()
			if not IsValid(owner) or not owner:IsPlayer() then self:SetNetVar("shootgunReload", 0) return end

			if self:Clip1() < 3 then
				reloadFunc(self)
				self:InsertAmmo(1)
			else
				self:InsertAmmo(1)
				self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 1.2,false,function(self) self:SetNetVar("shootgunReload",0) end,false,true)
			end
		end,
			false, true)
	end
end

function SWEP:CanPrimaryAttack()
	return not (self:GetNetVar("shootgunReload",0) > CurTime())
end
SWEP.Supressor = true
SWEP.SetSupressor = true
SWEP.SupressedSound = {"weapons/m203/m203_tp.wav", 75, 80, 90}
SWEP.UsePhysBullets = true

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
