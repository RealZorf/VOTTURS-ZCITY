SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.PrintName = "Carl-Gustaf M3"
SWEP.Author = "Saab Bofors Dynamics"
SWEP.Instructions = "The Carl Gustaf 84 x 245 mm recoilless rifle, is a Swedish-developed 84 mm caliber shoulder-fired recoilless rifle, initially developed by the Royal Swedish Army Materiel Administration during the second half of the 1940s as a crew-served man-portable infantry support gun, which has seen great export success around the globe and continues to be a popular multi-purpose support weapon in use by many nations."
SWEP.Category = "Weapons - Grenade Launchers"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_rocket_launcher.mdl"
SWEP.WorldModelFake = "models/weapons/cw2_shark/v_cgm3.mdl"

SWEP.FakePos = Vector(-17, 6, 10)
SWEP.FakeAng = Angle(0, -0.5, 0)
SWEP.AttachmentPos = Vector(0.3,3.8,-13)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"
SWEP.FakeVPShouldUseHand = true

SWEP.WepSelectIcon2 = Material("vgui/cgm3")
SWEP.IconOverride = "entities/zcity/weapon_carlgustaf.png"
SWEP.FakeEmptyReloadSounds = {
	[0.2] = "weapons/movement/weapon_movement5.wav",
	[0.3] = "arccw_uc/common/rocket/slide1.ogg",
	[0.36] = "weapons/newakm/akmm_magout_rattle.wav",
	[0.5] = "weapons/movement/weapon_movement1.wav",
	[0.76] = "arccw_uc/common/rocket/tap.ogg",
	[0.75] = "arccw_uc/common/rocket/slide2.ogg",
	[0.85] = "arccw_uc/common/rocket/insert.ogg",
	[1] = "weapons/movement/weapon_movement2.wav",
}

SWEP.weight = 8.5
SWEP.ScrappersSlot = "Primary"

SWEP.CanEpicRun = true
SWEP.EpicRunPos = Vector(1,12,-12)
SWEP.FakeViewBobBone = "ValveBiped.Bip01_L_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 30

SWEP.weaponInvCategory = 1
SWEP.ShellEject = ""
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "84 x 245 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 1
SWEP.Primary.Sound = {"arccw_uc/common/rocket/fire-03.ogg", 75, 90, 100}
SWEP.Primary.Force = 75
SWEP.Primary.Wait = 2
SWEP.DeploySnd = {"weapons/ins2rpg7/handling/rpg7_fetch.wav", 75, 100, 110}
SWEP.HolsterSnd = {"weapons/ins2rpg7/handling/rpg7_endgrab.wav", 75, 100, 110}
SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(-11, 2.4057, 9.3076)
SWEP.RHandPos = Vector(0,0,0)
SWEP.LHandPos = false
SWEP.Ergonomics = 0.55
SWEP.WorldPos = Vector(-5,-4,0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0,-4,13)
SWEP.attAng = Angle(0,0,0)
SWEP.lengthSub = 25
SWEP.DistSound = "arccw_uc/common/rocket/fire-dist-02.ogg"
SWEP.holsteredBone = "ValveBiped.Bip01_Spine2"
SWEP.holsteredPos = Vector(12,-9,-12)
SWEP.holsteredAng = Angle(0, 0,-90)
SWEP.OpenBolt = true
SWEP.SprayRand = {Angle(-0.05, -0.01, 0), Angle(-0.1, 0.01, 0)}
SWEP.SprayRandOnly = true
SWEP.Penetration = 10
SWEP.ReloadSound = "weapons/tfa_hl2r/rpg/rpg_reload1.wav"
SWEP.ReloadHold = "pistol"
SWEP.AnimShootMul = 5
SWEP.AnimShootHandMul = 5
SWEP.addSprayMul = 1
SWEP.ReloadTime = 9
SWEP.ShootAnimMul = 8
SWEP.punchmul = 8
SWEP.punchspeed = 6
SWEP.podkid = 1

SWEP.RHPos = Vector(14,-6,7)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(-6,0,-4.5)
SWEP.LHAng = Angle(-0,0,-100)
SWEP.ReloadNoPitch = true
SWEP.localScopePos = Vector(-0,3.9,2.8)
SWEP.scopemat = Material("decals/scope.png")
SWEP.mat = Material("effects/arc9/rt")
SWEP.perekrestie = Material("models/weapons/cw2_shark/cgm3/carl_m3_lense", "smooth")
SWEP.scope_blackout = 360
SWEP.ZoomFOV = 20
SWEP.rot = 0
SWEP.FOVMin = 10
SWEP.FOVMax = 20
SWEP.perekrestieSize = true
SWEP.blackoutsize = 3600
SWEP.sizeperekrestie = 4500
SWEP.dort = true
SWEP.scopedef = true

SWEP.availableAttachments = {}

SWEP.NoIdleLoop = true
SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}

function SWEP:Shoot(override)
	if not self:CanPrimaryAttack() then return false end
	if not self:CanUse() then return false end
	if self:Clip1() == 0 then return end
	local primary = self.Primary
	if not self.drawBullet then
		self.LastPrimaryDryFire = CurTime()
		self:PrimaryShootEmpty()
		primary.Automatic = false
		return false
	end

	if primary.Next > CurTime() then return false end
	if (primary.NextFire or 0) > CurTime() then return false end
	primary.Next = CurTime() + primary.Wait
	self:SetLastShootTime(CurTime())
	primary.Automatic = weapons.Get(self:GetClass()).Primary.Automatic

	local tr, pos, ang = self:GetTrace(true)
	self:TakePrimaryAmmo(1)
	local owner = self:GetOwner()
	if SERVER then
		local projectile = ents.Create("gustaf_projectile")
		projectile.owner = owner
		projectile:SetPos(pos + ang:Forward() * (owner:GetVelocity():Length()/3) + ang:Right() * 5 + ang:Up() * -2)
		projectile:SetAngles(ang)
		local owncheck = IsValid(owner) and (owner:IsNPC() and owner or owner:InVehicle() and owner:GetVehicle())
		projectile:SetOwner(IsValid(owner) and (owncheck or owner) or self)
		projectile:Spawn()
		projectile:SetModel("models/weapons/tfa_hl2r/w_missile_launch.mdl")
		projectile.Penetration = self.Penetration
		local phys = projectile:GetPhysicsObject()
		if IsValid(phys) then
			local initialVelocity = owner:GetVelocity() + ang:Forward() * 5249
			phys:SetVelocity(initialVelocity)
			phys:EnableGravity(false)
			timer.Simple(0.2, function()
				if IsValid(projectile) and IsValid(phys) then
					phys:EnableGravity(true)
				end
			end)
		end
	end

	self:EmitShoot()
	self:PlayAnim("fire",1,false,nil,false,false,true)
	owner:ViewPunch(Angle(math.Rand(-2.5, -3.5),math.Rand(-2.5, -3.5),math.Rand(-2.5, -3.5)))
end

if CLIENT then
	local vector_full = Vector(1, 1, 1)
	function SWEP:ReloadStart()
		if not self or not IsValid(self:GetOwner()) then return end
		hook.Run("HGReloading", self)
		self:SetHold(self.ReloadHold or self.HoldType)
		self:GetOwner():SetAnimation(PLAYER_RELOAD)
	end

	function SWEP:ReloadEnd()
		self:InsertAmmo(1)
		self.ReloadNext = CurTime() + self.ReloadCooldown
		self:Draw()
	end

	function SWEP:ModelCreated(model)
		model:SetSubMaterial(2,"effects/arc9/rt")
	end

	SWEP.FakeReloadEvents = {
		[0.3] = function( self, timeMul )
			local wm = self:GetWM()
			wm:ManipulateBoneScale(43, vector_origin)
		end,
		[0.63] = function( self, timeMul )
			local wm = self:GetWM()
			wm:ManipulateBoneScale(43, vector_full)
		end,
	}

	function SWEP:Reload(time)
		if not time then return end
		local ply = self:GetOwner()
		if ply.organism and (ply.organism.larmamputated or ply.organism.rarmamputated) then return end
		self.LastReload = time
		self:ReloadStart()
		self:ReloadStartPost()
		self.reload = time + (self.StaminaReloadTime or self.ReloadTime) + 0.05
		if self:ShouldUseFakeModel() then
			self:PlayAnim(self:Clip1() == 0 and "reload_empty" or "reload", (self.StaminaReloadTime or self.ReloadTime), false, function()
				self:PlayAnim("idle", 1, not self.NoIdleLoop)
			end)
		end
		self:Step_Reload(CurTime() - 1)
		self.dwr_reverbDisable = true
	end
end
SWEP.NoWINCHESTERFIRE = true

SWEP.CanSuicide = false

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(17,2,3),
	Vector(14,0,3),
	Vector(10,1,3),
	Vector(-1,-2,-7),
	Vector(-1,-2,-7),
	Vector(-1,-1,-7),
	Vector(-1,-1,-7),
	"reloadend",
	Vector(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0)
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(0,5,25),
	Angle(0,5,25),
	Angle(5,5,25),
	Angle(3,5,25),
	Angle(0,0,0)
}

SWEP.LocalMuzzlePos = Vector(13.5,-1.5,6.2)
SWEP.LocalMuzzleAng = Angle(1.05,0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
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

SWEP.SlowReload = true

function SWEP:AdjustMouseSensitivity()
	if self.reload then return 0.1 end
end
