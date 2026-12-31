SWEP.Base = "weapon_m4super"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "SWD Street Sweeper"
SWEP.Author = "Cobray Co."
SWEP.Instructions = "The Armsel Striker, also known as the Sentinel Arms Co Striker-12, Protecta, Protecta Bulldog and SWD Street Sweeper is a 12/70 shotgun with a revolving cylinder that was designed for riot control and combat."
SWEP.Category = "Weapons - Shotguns"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_shot_xm1014.mdl"
SWEP.ReloadSound = "weapons/tfa_ins2/m1014/toz_shell_insert_2.wav"
SWEP.WepSelectIcon2 = Material("pwb/sprites/protecta")
SWEP.IconOverride = "entities/zcity/weapon_protecta.png"
SWEP.WorldModelFake = "models/weapons/arc9/c_arc9_streetsweeper_bocw.mdl"

SWEP.FakePos = Vector(-9, 3.5, 2.2)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.FakeAttachment = "1"
SWEP.AttachmentPos = Vector(-5,-0.05,0.7)
SWEP.AttachmentAng = Angle(0,0,-90)
SWEP.FakeBodyGroups = "001000010"
SWEP.FakeScale = 0.95

SWEP.EjectPos = Vector(6,10,-2.5)
SWEP.EjectAng = Angle(180,15,0)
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
		[1] = {"supressor5", Vector(-0.5,-0.1,0.1), {}},
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-16.35, 1.75, 0.15)},
	},
}

SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(7, 8, -0.5)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.LocalMuzzlePos = Vector(20.3,-0.5,-0.9)
SWEP.LocalMuzzleAng = Angle(0.0,-0.5,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weight = 4
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.CustomShell = "12x70"

SWEP.Primary.ClipSize = 12
SWEP.Primary.DefaultClip = 12
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "12/70 gauge"
SWEP.Primary.Cone = 0
SWEP.Primary.Spread = Vector(0.015, 0.015, 0.0015)
SWEP.NumBullet = 8
SWEP.OpenBolt = true

SWEP.Primary.Sound = {"toz_shotgun/toz_fp.wav", 80, 70, 75}
SWEP.Primary.Wait = 0.165
SWEP.DeploySnd = {"homigrad/weapons/draw_hmg.mp3", 65, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/hmg_holster.mp3", 65, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(0, -0.3098, 0.5537)
SWEP.RHandPos = Vector(-10, -2, 4)
SWEP.LHandPos = Vector(7, -2, 0)
SWEP.SprayRand = {Angle(-0.1, -0.3, 0), Angle(-0.3, 0.3, 0)}
SWEP.Ergonomics = 0.97
SWEP.Penetration = 7
SWEP.WorldPos = Vector(5, -0.5, -2.8)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(5.5, 0.0, 0.7)
SWEP.attAng = Angle(0, -0.25, -180)
SWEP.lengthSub = 18
SWEP.handsAng = Angle(0, -2, 0)
local finger1 = Angle(10, -12, -25)
if CLIENT then
	function SWEP:ThinkAdd()
		local wm = self:GetWM()
		if IsValid(wm) then wm:SetBodyGroups(self:HasAttachment("sight") and "001000000" or self.FakeBodyGroups) end
	end
end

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
	["finish_empty"] = "reload_out",
	["start_empty"] = "reload_in",
	["finish"] = "reload_out",
	["insert"] = "reload_loop",
	["start"] = "reload_in",
	["cycle"] = "ready",
}

function SWEP:AnimHoldPost()
end

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) and isstring(self.FakeBodyGroups) then
		self:GetWM():SetBodyGroups(self.FakeBodyGroups)
	end
end

function SWEP:InitializePost()
	self.AnimStart_Insert = 0
	self.AnimStart_Draw = 0
end

function SWEP:AnimationPost()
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
local function reloadFunc(self)
	if not SERVER then return end

	self:SetNetVar("shootgunReload",CurTime() + 1.8)
	if self:Clip1() < 11 and (self:GetOwner():GetAmmoCount(self:GetPrimaryAmmoType())) >= 1 then
		self:PlayAnim(self.AnimList["insert"] or "sgreload_insert", 1.7, false, function()
			self:InsertAmmo(1)
			local key = hg.KeyDown(self:GetOwner(), IN_RELOAD)
			if key and self:CanReload() then
				reloadFunc(self)
				return
			end

			self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 1,false,function(self) self:SetNetVar("shootgunReload",0) end,false,true)
		end, false, true)
	else
		self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 1,false,function(self) self:SetNetVar("shootgunReload",0) end,false,true)
	end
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
		self:SetNetVar("shootgunReload",CurTime() + (self:Clip1() == 0 and 2.1 or 2.1))
		local anim = self:Clip1() == 0 and "start_empty" or "start"
		self:PlayAnim(self.AnimList[anim] or "sgreload_start",self:Clip1() == 0 and 2 or 2,false,function()
			self:SetNetVar("shootgunReload",CurTime() + 2.1)
			if anim == "start_empty" or anim == "start" and self:Clip1() < 11 then
				self:InsertAmmo(1)
				cock(self,1)
			else
				self:InsertAmmo(1)
				cock(self,1)
				self:PlayAnim(self.AnimList["finish"] or "sgreload_finish", 1,false,function(self) self:SetNetVar("shootgunReload",0) end,false,true)
			end
			reloadFunc(self)
		end,
			false,true)
	end
end

function SWEP:CanPrimaryAttack()
	return not (self:GetNetVar("shootgunReload",0) > CurTime())
end

SWEP.AnimsEvents = {
	["reload_in"] = {
		[0.25] = function(self)
			self:EmitSound("weapons/remington_870/870_insertshell_"..math.random(1,3)..".wav")
		end,
		[0.7] = function(self)
			self:EmitSound("weapons/spas12/handling/toz_pumpback.wav")
		end,
	},
	["reload_loop"] = {
		[0.0] = function(self)
			self:EmitSound("weapons/remington_870/870_insertshell_"..math.random(1,3)..".wav")
		end,
		[0.5] = function(self)
			self:EmitSound("weapons/spas12/handling/toz_pumpback.wav")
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
