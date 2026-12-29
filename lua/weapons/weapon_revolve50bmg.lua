SWEP.Base = "weapon_revolver2"
SWEP.MagIndex = false
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Taurus Raging Balls"
SWEP.Author = "Taurus"
SWEP.Instructions = "Hand Cannon chambered in .50 BMG."
SWEP.Category = "Weapons - Pistols"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_357.mdl"
SWEP.WorldModelFake = "models/dejtriyev/weapons/50bmg_revolver_vmodel.mdl"
SWEP.FakePos = Vector(-13.5, 3.8, 7)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(-2,-1.6,-23.1)
SWEP.AttachmentAng = Angle(0,0,90)
SWEP.FakeScale = 1.05

SWEP.FakeVPShouldUseHand = true
SWEP.AnimList = {
	["idle"] = "idle1",
	["reload"] = "reload",
	["reload_empty"] = "reload",
}
SWEP.FakeAttachment = "1"
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_L_UpperArm"
SWEP.ViewPunchDiv = 70
SWEP.FakeEmptyReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.28] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.30] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.41] = "weapons/arccw_ur/sw329/drophammer.ogg",
	[0.42] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.82] = "weapons/barrett_m98b/m98b_boltpush.wav",
	[0.84] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
}
SWEP.FakeReloadSounds = {
	[0.16] = "weapons/universal/uni_crawl_l_03.wav",
	[0.28] = "weapons/arccw_ur/sw329/cyl_latch.ogg",
	[0.30] = "weapons/arccw_ur/sw329/cyl_open.ogg",
	[0.41] = "weapons/arccw_ur/sw329/drophammer.ogg",
	[0.42] = "weapons/tfa_ins2/thanez_cobra/revolver_dump_rounds_01.wav",
	[0.52] = "weapons/universal/uni_crawl_l_01.wav",
	[0.82] = "weapons/barrett_m98b/m98b_boltpush.wav",
	[0.84] = "weapons/arccw_ur/sw586/cylinder_in.ogg"
}
SWEP.MagModel = "models/weapons/upgrades/w_magazine_m45_8.mdl"

SWEP.lmagpos = Vector(2.,0,0)
SWEP.lmagang = Angle(-10,0,0)
SWEP.lmagpos2 = Vector(0,-1.5,0.7)
SWEP.lmagang2 = Angle(0,0,0)
if CLIENT then
	local vector_full = Vector(1, 1, 1)
	local ang = Angle(-90, 0, 0)
	ang:RotateAroundAxis(ang:Right(), 180)
	SWEP.FakeReloadEvents = {
		[0.35] = function( self )
			if self:Clip1() < 1 then
			end
		end,
		[0.15] = function( self, timeMul )
			if self:Clip1() >= 1 then
			end
		end,
		[0.42] = function( self, timeMul )
			if CLIENT then
				local owner = self:GetOwner()
				local drum = self:GetDrum()
				for i = 1, #drum do
					if self.CustomShell and drum[i] == -1 then
						local pos, ang = self:GetWM():GetBonePosition(43)
						self:MakeShell(self.CustomShell, pos, ang, Vector(0,0,0))
					end
				end
			end
			for i = 43, 47 do
				self:GetWM():ManipulateBoneScale(i, vector_origin)
			end
		end,
		[0.78] = function( self, timeMul )
			for i = 43, 47 do
				self:GetWM():ManipulateBoneScale(i, vector_full)
			end
		end,
	}
end

SWEP.WepSelectIcon2 = Material("vgui/inventory/eddd/balls.png")
SWEP.WepSelectIcon2box = false
SWEP.IconOverride = "vgui/inventory/eddd/balls.png"

SWEP.weight = 3

SWEP.punchmul = 5
SWEP.punchspeed = 0.1
SWEP.podkid = 20

SWEP.LocalMuzzlePos = Vector(19,0.95,3.9)
SWEP.LocalMuzzleAng = Angle(0.77,0.2,0)
SWEP.WeaponEyeAngles = Angle(0,0,0)
SWEP.weaponInvCategory = 2
SWEP.ShellEject = false
SWEP.ShellEject2 = "RifleShellEject"
SWEP.Primary.ClipSize = 3
SWEP.Primary.DefaultClip = 3
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ".50 BMG"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 145
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 100
SWEP.Primary.Sound = {"weapons/easternfront/ptrd41/ptrd41_fp.wav", 80, 90, 100}
SWEP.SupressedSound = {"weapons/tfa_ins2/ak103/ak103_suppressed_fp.wav", 65, 90, 100}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/revolver/handling/revolver_empty.wav", 75, 100, 105, CHAN_WEAPON, 2}
SWEP.Primary.Wait = 0.5
SWEP.ReloadTime = 5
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
	"none",
	"none"
}

SWEP.PPSMuzzleEffect = "muzzleflash_m79"

SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.AimHold = "revolver"
SWEP.ZoomPos = Vector(0, 0.8636, 5.1286)
SWEP.RHandPos = Vector(0, 0, 1)
SWEP.LHandPos = false
SWEP.SprayRand = {Angle(-0.3, -0.3, -0.3), Angle(-0.3, -0.3, -0.3)}
SWEP.AnimShootMul = 7
SWEP.AnimShootHandMul = 5
SWEP.Ergonomics = 0.9
SWEP.OpenBolt = true
SWEP.Penetration = 60

SWEP.ShockMultiplier = 3

SWEP.ScrappersSlot = "Secondary"

SWEP.CustomShell = "50cal"

SWEP.RecoilMul = 17

SWEP.WorldPos = Vector(-1, -0.6, -0)
SWEP.WorldAng = Angle(0, 0, 0)
SWEP.UseCustomWorldModel = true
SWEP.attPos = Vector(1.8,23,-1.65)
SWEP.attAng = Angle(0,0,-90)
SWEP.lengthSub = 25
SWEP.DistSound = "barretsoundz/xm1014-1-distant.wav"
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, -2, -1)
SWEP.holsteredAng = Angle(0, 20, 30)
SWEP.shouldntDrawHolstered = true

SWEP.availableAttachments = {
}

SWEP.RHPos = Vector(10,-5,3)
SWEP.RHAng = Angle(0,-5,90)
SWEP.LHPos = Vector(-1.2,-1.4,-2.8)
SWEP.LHAng = Angle(5,9,-100)
function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.05,self.shooanim or 0,0)
		self.DrumAng = LerpFT(0.05,self.DrumAng or 0,self:GetNWInt("drumroll",0))
		wep:ManipulateBoneAngles(41,Angle(-(360/3)*(self.reload and 0 or self.DrumAng),0,0))
	end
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

SWEP.ReloadSlideAnim = {0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0}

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
	Angle(-5,-5,65),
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

function SWEP:ModelCreated()
end
