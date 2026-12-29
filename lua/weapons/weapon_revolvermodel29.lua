SWEP.Base = "weapon_revolver2"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "S&W M29"
SWEP.Author = "Smith & Wesson"
SWEP.Instructions = "Revolver chambered in .44 Remington Magnum"
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_357.mdl"
SWEP.WorldModelFake = "models/weapons/tfre/c_bungholio_m29.mdl"

SWEP.FakePos = Vector(-22, 3.15, 5.12)
SWEP.FakeAng = Angle(-0.15, 0, 1)
SWEP.AttachmentPos = Vector(0,0,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "muzzle"

function SWEP:RevolverPostInit()
	self.FakeEmptyReloadSounds = {
		[0.16] = "weapons/universal/uni_crawl_l_03.wav",
		[0.25] = "weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",
		[0.45] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
		[0.52] = "weapons/universal/uni_crawl_l_01.wav",
		[0.85] = "weapons/tfa_ins2/thanez_cobra/revolver_speed_loader_insert_01.wav",
		[0.97] = "weapons/tfa_ins2/thanez_cobra/revolver_close_chamber.wav"
	}
	self.FakeReloadSounds = {
		[0.16] = "weapons/universal/uni_crawl_l_03.wav",
		[0.25] = "weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",
		[0.45] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
		[0.52] = "weapons/universal/uni_crawl_l_01.wav",
		[0.85] = "weapons/tfa_ins2/thanez_cobra/revolver_speed_loader_insert_01.wav",
		[0.97] = "weapons/tfa_ins2/thanez_cobra/revolver_close_chamber.wav"
	}

	function self:DrawPost()
		local wep = self:GetWM()
		self.vec = self.vec or Vector(0,0,0)
		local vec = self.vec
		if CLIENT and IsValid(wep) and not self:ShouldUseFakeModel() then
			self.DrumAng = LerpFT(0.05,self.DrumAng or 0,self:GetNWInt("drumroll",0))
			wep:ManipulateBoneAngles(3,Angle(0,-(360/6)*self.DrumAng,0))
		end
	end
end

function SWEP:OnCantReload()
	if self.Inspecting and self.Inspecting > CurTime() then return end
	self.Inspecting = CurTime() + 3
	self:PlayAnim("inspect"..math.random(1,2),2.5,false,function(self)
		self:PlayAnim("idle",1)
	end,false,true)
end

SWEP.AnimsEvents = {
	["inspect1"] = {
		[0.1] = function(self)
			self:EmitSound("universal/uni_crawl_r_05.wav",55)
		end,
		[0.4] = function(self)
			self:EmitSound("weapons/tfa_ins2/thanez_cobra/revolver_cock_hammer_ready.wav",55)
		end,
		[0.7] = function(self)
			self:EmitSound("weapons/tfa_ins2/thanez_cobra/revolver_cock_hammer.wav",55)
		end,
		[0.8] = function(self)
			self:EmitSound("universal/uni_crawl_r_04.wav",55)
		end,
	},
	["inspect2"] = {
		[0.1] = function(self)
			self:EmitSound("universal/uni_crawl_r_05.wav",55)
		end,
		[0.25] = function(self)
			self:EmitSound("weapons/357/357_spin1.wav",55)
		end,
		[0.6] = function(self)
			self:EmitSound("universal/uni_crawl_r_04.wav",55)
		end,
	},
}

SWEP.MagModel = "models/weapons/upgrades/w_magazine_m1a1_30.mdl"
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	SWEP.FakeReloadEvents = {
		[0.2] = function( self, timeMul )
			for i = 6, 11 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,

		[0.56] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(6)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 6, 11 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.75] = function( self )
			for i = 6, 11 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
			for i = 12, 13 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
		[0.92] = function( self )
			for i = 12, 13 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
	}

	function SWEP:ModelCreated(model)
		for i = 12, 13 do
			self:GetWM():ManipulateBoneScale(i, vector_origin)
		end
	end
end
SWEP.AnimList = {
	["idle"] = "idle_ironsighted",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
SWEP.NoIdleLoop = true

SWEP.WepSelectIcon2 = Material("vgui/inventory/newericons/M29_Sin.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/entities/tfa_bungholio_m29"

SWEP.PPSMuzzleEffect = "muzzleflash_pistol_rbull"

SWEP.weight = 3

SWEP.ScrappersSlot = "Secondary"

SWEP.LocalMuzzlePos = Vector(12.2,0,2.965)
SWEP.LocalMuzzleAng = Angle(-1,-0.02,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weaponInvCategory = 2
SWEP.ShellEject = false
SWEP.ShellEject2 = "EjectBrass_57"
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 6
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".44 Remington Magnum"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 40
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 40
SWEP.Primary.Sound = {"homigrad/weapons/pistols/deagle-1.wav", 75, 90, 100}
SWEP.SupressedSound = {"weapons/tfa_ins2/usp_tactical/fp_suppressed1.wav", 65, 90, 100}
SWEP.Primary.Wait = 0.2
SWEP.ReloadTime = 4.5
SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.AimHold = "revolver"
SWEP.ZoomPos = Vector(0, -0.0527, 3.8662)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.1, -0.2, 0), Angle(-0.2, 0.2, 0)}
SWEP.AnimShootMul = 8
SWEP.AnimShootHandMul = 40
SWEP.Ergonomics = 0.9
SWEP.OpenBolt = true
SWEP.Penetration = 10

SWEP.CustomShell = "10mm"

function SWEP:PostFireBullet(bullet)
	SlipWeapon(self, bullet)
end

SWEP.punchmul = 12
SWEP.punchspeed = 0.3
SWEP.podkid = 2.5

SWEP.WorldPos = Vector(4.5, -1.6, -1.5)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(0, 0, 0)
SWEP.attAng = Angle(0, 0, 90)
SWEP.lengthSub = 25
SWEP.DistSound = "m9/m9_dist.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, -1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.RHPos = Vector(12,-5,4)
SWEP.RHAng = Angle(5,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.ReloadSoundes = {
	"none",
	"none",
	"weapons/tfa_ins2/swmodel10/revolver_open_chamber.wav",
	"none",
	"none",
	"weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	"none",
	"none",
	"none",
	"weapons/tfa_ins2/thanez_cobra/revolver_speed_loader_insert_01.wav",
	"none",
	"weapons/tfa_ins2/thanez_cobra/revolver_close_chamber.wav",
	"none",
	"none",
	"none"
}

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	self.vec = self.vec or Vector(0,0,0)
	local vec = self.vec
	if CLIENT and IsValid(wep) then
		self.DrumAng = LerpFT( 0.05, self.DrumAng or 0,self:GetNWInt("drumroll",0) )
		wep:ManipulateBoneAngles(3,Angle(0,0,-(360/6)*(self.reload and 0 or self.DrumAng)))
	end
end

function SWEP:AnimHoldPost(model)
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(4,1,2),
	Vector(3,0,1),
	Vector(-5,3,-4),
	Vector(-7,1,3),
	Vector(5,2,-2),
	Vector(0,0,0),
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,-40),
	Angle(0,0,-50),
	Angle(0,0,-30),
	Angle(-25,35,-20),
	Angle(-35,25,-10),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0}

SWEP.ReloadAnimRH = {
	Vector(0,0,0)
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,5,-25),
	Angle(-15,5,-15),
	Angle(-20,5,5),
	Angle(-12,0,-15),
	Angle(-5,0,-20),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(0,0,-25),
	Angle(-5,-5,65),
	Angle(0,0,15),
	Angle(0,0,0)
}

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
