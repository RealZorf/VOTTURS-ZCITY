SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Ruger MK IV"
SWEP.Author = "Sturm, Ruger & Co."
SWEP.Instructions = "Pistol chambered in .22 lr."
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_pist_fiveseven.mdl"
SWEP.WorldModelFake = "models/weapons/nmrih/rugermkiv/v_fa_mkiv.mdl"

SWEP.FakePos = Vector(-19, 3, 3.8)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-1.6,-0.1,0)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.DOZVUK = true
SWEP.FakeAttachment = "muzzle"
SWEP.FakeEjectBrassATT = "eject"

SWEP.FakeReloadSounds = {
	[0.25] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",

	[0.65] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.7] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.25] = "zcitysnd/sound/weapons/m9/handling/m9_magout.wav",

	[0.6] = "zcitysnd/sound/weapons/m9/handling/m9_magin.wav",
	[0.65] = "zcitysnd/sound/weapons/m9/handling/m9_maghit.wav",
	[0.9] = "zcitysnd/sound/weapons/m9/handling/m9_boltrelease.wav",
}
SWEP.MagModel = "models/weapons/zcity/c_p22.mdl"
local vector_full = Vector(1,1,1)
SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,-5.1,3.0)
SWEP.lmagang2 = Angle(0,0,-25)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.15] = function( self )
			self:GetWM():ManipulateBoneScale(61, vector_origin)
		end,
		[0.3] = function( self )
			if self:Clip1() < 1 then
				local ent = hg.CreateMag( self, Vector(0,-10,-10) )
				ent:SetSubMaterial(1,"models/zcity/skins/walther_p22/classic/walther1")
				ent:SetSubMaterial(0,"models/zcity/skins/walther_p22/classic/walther2")
				for i = 0, ent:GetBoneCount() - 1 do
					ent:ManipulateBoneScale(i, vector_origin)
				end
				ent:ManipulateBoneScale(92, vector_full)
				ent:SetBodygroup(1,1)
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(300,0,0))
				end

				self:GetWM():ManipulateBoneScale(56, vector_origin)
				self:GetWM():ManipulateBoneScale(61, vector_origin)
			end
		end,
		[0.4] = function( self )
			if self:Clip1() < 1 then
				self:GetWM():ManipulateBoneScale(56, vector_full)
				self:GetWM():ManipulateBoneScale(61, vector_full)
			end
		end,
		[0.34] = function( self )
			if self:Clip1() >= 1 then
				local ent = hg.CreateMag( self, Vector(0,-10,-10) )
				ent:SetSubMaterial(1,"models/zcity/skins/walther_p22/classic/walther1")
				ent:SetSubMaterial(0,"models/zcity/skins/walther_p22/classic/walther2")
				for i = 0, ent:GetBoneCount() - 1 do
					ent:ManipulateBoneScale(i, vector_origin)
				end
				ent:ManipulateBoneScale(92, vector_full)
				ent:SetBodygroup(1,1)
				local phys = ent:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddAngleVelocity(Vector(300,0,0))
				end

				self:GetWM():ManipulateBoneScale(56, vector_origin)
				self:GetWM():ManipulateBoneScale(61, vector_origin)
			end
		end,
		[0.48] = function( self )
			if self:Clip1() >= 1 then
				self:GetWM():ManipulateBoneScale(56, vector_full)
				self:GetWM():ManipulateBoneScale(61, vector_full)
			end
		end,
	}
end

SWEP.AnimList = {
	["idle"] = "idle",
	["reload"] = "reload",
	["reload_empty"] = "reload_dry",
}
SWEP.NoIdleLoop = true

SWEP.FakeMagDropBone = 56

SWEP.WepSelectIcon2 = Material("vgui/hud/weapon_rugermk4.png")
SWEP.IconOverride = "entities/zcity/weapon_rugermk4.png"

SWEP.weaponInvCategory = 4

SWEP.weight = 0.75
SWEP.punchmul = 1.5
SWEP.punchspeed = 5
SWEP.CustomShell = "9x19"

SWEP.ScrappersSlot = "Secondary"

SWEP.LocalMuzzlePos = Vector(3.4,0.2,2.35)
SWEP.LocalMuzzleAng = Angle(-0.0,-0.0,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 10
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".22 Long Rifle"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 16

SWEP.Primary.Sound = {"arccw_uc/common/fire-22-01.ogg", 70, 90, 100}
SWEP.Primary.SoundFP = {"arccw_uc/common/fire-22-01.ogg", 70, 90, 100}

SWEP.DistSound = ""

SWEP.SupressedSound = {"arccw_uc/common/fire-22-supp.ogg", 65, 90, 100}
SWEP.SupressedSoundFP = {"arccw_uc/common/fire-22-supp.ogg", 65, 90, 100}

SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/makarov/handling/makarov_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor4", Vector(0,0,0), {}},
		[2] = {"supressor6", Vector(2.2,0.0,-0.0), {}},

		["mount"] = Vector(-0.9,0.5,0.07),
	},
	sight = {
		["mountType"] = {"picatinny"},
		["mount"] = {["picatinny"] = Vector(-3.9, 0.7, 0.07)},
	},
}

SWEP.Primary.Force = 20
SWEP.Primary.Wait = PISTOLS_WAIT
SWEP.ReloadTime = 3
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb/weapons/fnp45/clipout.wav",
	"none",
	"pwb/weapons/fnp45/clipin.wav",
	"pwb/weapons/fnp45/sliderelease.wav",
	"none",
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "pcf_jack_mf_tpistol"

SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.ZoomPos = Vector(0, 0.1714, 3.2037)
SWEP.RHandPos = Vector(-2, 0, 0)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.01, -0.01, 0), Angle(-0.00, 0.01, 0)}
SWEP.Ergonomics = 1.51
SWEP.AnimShootMul = 2
SWEP.AnimShootHandMul = 0.1
SWEP.addSprayMul = 0.2
SWEP.Penetration = 6.5
SWEP.WorldPos = Vector(4,-1.5,-2)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(2, 0, 0)
SWEP.attAng = Angle(-0.0,-0.0,90)
SWEP.lengthSub = 25

SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, 1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.ShockMultiplier = 0.8
SWEP.HurtMultiplier = 1
SWEP.PainMultiplier = 1

SWEP.RHPos = Vector(12,-4.5,3.5)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
SWEP.podkid = 0.8

SWEP.ShootAnimMul = 4.5
SWEP.SightSlideOffset = 1.2

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 2.2)
		wep:ManipulateBonePosition(55,Vector(-0.65*self.shooanim ,0 ,0 ),false)
	end
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(-3,-1,-5),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-12,1,-22),
	Vector(-2,-1,-3),
	"fastreload",
	Vector(0,0,0),
	"reloadend",
	"reloadend",
}
SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(30,-10,0),
	Angle(60,-20,0),
	Angle(70,-40,0),
	Angle(90,-30,0),
	Angle(40,-20,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRH = {
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(-2,0,0),
	Vector(-1,0,0),
	Vector(0,0,0)
}
SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(15,2,20),
	Angle(15,2,20),
	Angle(0,0,0)
}
SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(5,15,15),
	Angle(-5,21,14),
	Angle(-5,21,14),
	Angle(5,20,13),
	Angle(5,22,13),
	Angle(1,22,13),
	Angle(1,21,13),
	Angle(2,22,12),
	Angle(-5,21,16),
	Angle(-5,22,14),
	Angle(-4,23,13),
	Angle(7,22,8),
	Angle(7,12,3),
	Angle(2,6,1),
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
