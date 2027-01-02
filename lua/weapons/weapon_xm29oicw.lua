SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "OICW"
SWEP.Author = "Universal Union"
SWEP.Instructions = "The OICW is a gas-operated assault rifle that was originally developed by Heckler & Koch and later adopted and modified by the Universal Union in the 20th century.\n\nRate of fire 850 rounds per minute."
SWEP.Category = "Weapons - Assault Rifles"
SWEP.Slot = 2
SWEP.SlotPos = 10
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/zcity/w_hk416.mdl"
SWEP.WorldModelFake = "models/weapons/rtb/oicw.mdl"
SWEP.FakePos = Vector(-6.5, 3, 6.0)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.AttachmentPos = Vector(5,3.2,-22.05)
SWEP.AttachmentAng = Angle(0,0,0)
SWEP.FakeAttachment = "1"

SWEP.CanEpicRun = false
SWEP.EpicRunPos = Vector(0,11,1)
SWEP.FakeEjectBrassATT = "2"

SWEP.FakeReloadSounds = {
	[0.15] = "weapons/tfa_ins2_sr25_eft/m14_magrelease.wav",
	[0.2] = "weapons/arccw_ud/m16/magout_empty.ogg",
	[0.27] = "arccw_uc/common/magpouch.ogg",
	[0.6] = "weapons/m4a1/m4a1_magain.wav",
	[0.75] = "weapons/m4a1/m4a1_hit.wav",
}

SWEP.FakeEmptyReloadSounds = {
	[0.15] = "weapons/tfa_ins2_sr25_eft/m14_magrelease.wav",
	[0.2] = "weapons/arccw_ud/m16/magout_empty.ogg",
	[0.27] = "arccw_uc/common/magpouch.ogg",
	[0.5] = "weapons/m4a1/m4a1_magain.wav",
	[0.65] = "weapons/m4a1/m4a1_hit.wav",
	[0.85] = "weapons/arccw_ud/mini14/chamber.ogg",
}
SWEP.MagModel = "models/weapons/arc9/darsu_eft/mods/mag_stanag_fn_mk16_std_556x45_30.mdl"

SWEP.lmagpos = Vector(0,0,0)
SWEP.lmagang = Angle(0,0,0)
SWEP.lmagpos2 = Vector(0,-3.0,0.8)
SWEP.lmagang2 = Angle(-180,0,90)
local vector_full = Vector(1,1,1)
local vecPochtiZero = Vector(0.01,0.01,0.01)
if CLIENT then
	SWEP.FakeReloadEvents = {
		[0.22] = function( self, timeMul )
			hg.CreateMag( self, Vector(0,0,0), nil, true )
			self:GetWM():ManipulateBoneScale(39, vecPochtiZero)
			self:GetWM():ManipulateBoneScale(40, vecPochtiZero)
		end,
		[0.3] = function( self, timeMul )
			self:GetWM():ManipulateBoneScale(39, vector_full)
			self:GetWM():ManipulateBoneScale(40, vector_full)
		end,
	}
end
SWEP.AnimList = {
	["idle"] = "idle_sights",
	["reload"] = "reload",
	["reload_empty"] = "reload_empty",
}

SWEP.WepSelectIcon2 = Material("vgui/hud/tfa_hl2_oicw")
SWEP.IconOverride = "entities/zcity/weapon_xm29oicw.png"

SWEP.CustomShell = "556x45"
SWEP.EjectPos = Vector(4.7,-21.5,7.2)
SWEP.EjectAng = Angle(-0,-80,0)
SWEP.ShockMultiplier = 3
SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_UpperArm"

SWEP.weight = 5.5
SWEP.ScrappersSlot = "Primary"
SWEP.weaponInvCategory = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "5.56x45 mm"
SWEP.Primary.Cone = 0
SWEP.Primary.Damage = 50
SWEP.Primary.Spread = 0
SWEP.Primary.Force = 50

SWEP.Primary.Sound = {"weapons/arccw_ud/m16/fire-300-04.ogg", 75, 90, 100, 2}
SWEP.Primary.SoundEmpty = {"zcitysnd/sound/weapons/mk18/handling/mk18_empty.wav", 75, 105, 110, CHAN_WEAPON, 2}
SWEP.DistSound = "zcitysnd/sound/weapons/mk18/mk18_dist.wav"
SWEP.Primary.Wait = 0.065

SWEP.availableAttachments = {
	barrel = {
		[1] = {"supressor2", Vector(0,0,0), {}},
		[2] = {"supressor8", Vector(1.5,-0.55,-0.2), {}},
		["mount"] = Vector(-3.55,0.5,0.24),
	},
}

SWEP.ReloadTime = 5
SWEP.ReloadSoundes = {
	"none",
	"none",
	"pwb2/weapons/m4a1/ru-556 clip out 1.wav",
	"none",
	"none",
	"pwb2/weapons/m4a1/ru-556 clip in 2.wav",
	"none",
	"none",
	"pwb2/weapons/m4a1/ru-556 bolt back.wav",
	"pwb2/weapons/m4a1/ru-556 bolt forward.wav",
	"none",
	"none",
	"none",
	"none"
}

SWEP.FakeMagDropBone = 39

SWEP.HoldType = "rpg"
SWEP.ZoomPos = Vector(-1, -1.3288, 4.8319)
SWEP.RHPos = Vector(2,-7,3.5)
SWEP.RHAng = Angle(0,0,90)
SWEP.LHPos = Vector(12.5,2.2,-4)
SWEP.LHAng = Angle(-110,-180,0)
SWEP.WorldPos = Vector(-2, -1.5, -2)
SWEP.WorldAng = Angle(0, 0, 0)
function SWEP:AnimationPost()
	self:BoneSet("l_finger0", Vector(0, 0, 0), Angle(-5, -11, 40))
	self:BoneSet("l_finger02", Vector(0, 0, 0), Angle(0, 15, 0))
end

SWEP.LocalMuzzlePos = Vector(29.8,-1.35,-1.2)
SWEP.LocalMuzzleAng = Angle(-0.12,0.12,0)
SWEP.WeaponEyeAngles = Angle(0,0,0.002)
SWEP.attPos = Vector(7, 7.7, 8.5)
SWEP.attAng = Angle(90, 0, 0)
SWEP.Ergonomics = 0.77
SWEP.holsteredPos = Vector(6.5, 6, -4)
SWEP.holsteredAng = Angle(210, 0, 180)
SWEP.UseCustomWorldModel = true
SWEP.RecoilMul = 0.5

function SWEP:DrawPost()
	local wep = self:GetWeaponEntity()
	if CLIENT and IsValid(wep) then
		self.shooanim = LerpFT(0.4,self.shooanim or 0,(self:Clip1() > 0 or self.reload) and 0 or 3)
		wep:ManipulateBonePosition(41,Vector(1.3*self.shooanim ,0 ,0 ),false)
	end
end

function SWEP:ModelCreated(model)
	if CLIENT and self:GetWM() and not isbool(self:GetWM()) then
		self:GetWM():ManipulateBoneScale(44, vector_origin)
		self:GetWM():ManipulateBoneScale(45, vector_origin)
		self:GetWM():SetSubMaterial(2,"effects/arc9/rt")
	end
end
SWEP.localScopePos = Vector(-0,0,6)
SWEP.scopemat = Material("decals/scope.png")
SWEP.mat = Material("effects/arc9/rt")
SWEP.perekrestie = Material("hud/scopes/uc_nvis_reticle2.png", "smooth")
SWEP.scope_blackout = 1100
SWEP.ZoomFOV = 20
SWEP.rot = 0
SWEP.FOVMin = 15
SWEP.FOVMax = 35
SWEP.perekrestieSize = true
SWEP.blackoutsize = 3600
SWEP.sizeperekrestie = 2600
SWEP.dort = true
SWEP.scopedef = true
SWEP.IsThermal = true
if CLIENT then
	local BODY_WARM_TIME = 57
	local FRAME_TIME = 1 / 21
	local SIZE, PIXELS = 512, 96

	local palettes = {
		{
			multiply = Color(50, 60, 45, 255),
			tint = Color(0, 5, 0, 140),
			body = Color(255, 255, 255, 255),
			vehicle = Color(200, 200, 200, 220)
		},
		{
			multiply = Color(20, 30, 120, 255),
			tint = Color(10, 10, 50, 150),
			body = Color(255, 80, 0, 255),
			vehicle = Color(150, 150, 0, 255)
		}
	}

	local palette, nextToggle, nextFrame = 1, 0, 0

	local function target(name, size)
		return GetRenderTargetEx(name, size, size, RT_SIZE_NO_CHANGE, MATERIAL_RT_DEPTH_NONE, bit.bor(1, 256), 0, IMAGE_FORMAT_BGRA8888)
	end

	local lastFrame, smooth, copy, pixels = target("t_rtl_v4", SIZE), target("t_rsm_v4", SIZE), target("t_rtc_v4", SIZE), target("t_rtp_v4", PIXELS)
	local white = CreateMaterial("t_mat_wt", "UnlitGeneric", {["$basetexture"] = "color/white", ["$vertexalpha"] = 1, ["$vertexcolor"] = 1})
	local lastFrameMat = CreateMaterial("t_mlg_v4", "UnlitGeneric", {["$basetexture"] = "t_rtl_v4", ["$ignorez"] = 1, ["$nocull"] = 1})
	local smoothMat = CreateMaterial("t_msm_v4", "UnlitGeneric", {["$basetexture"] = "t_rsm_v4", ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1, ["$ignorez"] = 1, ["$nocull"] = 1})
	local copyMat = CreateMaterial("t_mtc_v4", "UnlitGeneric", {["$basetexture"] = "t_rtc_v4", ["$ignorez"] = 1, ["$nocull"] = 1})
	local pixelsMat = CreateMaterial("t_mtp_v4", "UnlitGeneric", {["$basetexture"] = "t_rtp_v4", ["$ignorez"] = 1, ["$nocull"] = 1})
	hook.Add("PostDrawOpaqueRenderables", "ThermalScopeBodies", function(depth, skybox)
		if skybox or not RENDERING_SCOPE or not RENDERING_SCOPE.IsThermal then return end

		render.SetStencilWriteMask(0xFF)
		render.SetStencilTestMask(0xFF)
		render.SetStencilFailOperation(STENCIL_KEEP)
		render.SetStencilZFailOperation(STENCIL_KEEP)
		render.SetStencilPassOperation(STENCIL_REPLACE)
		render.SetStencilCompareFunction(STENCIL_ALWAYS)
		render.ClearStencil()
		render.SetStencilEnable(true)
		render.SetBlend(0)
		render.OverrideDepthEnable(true, false)
		for _, ent in ents.Iterator() do
			local heat

			if ent:IsPlayer() then
				heat = ent:Alive() and 1
			elseif ent:IsNPC() then
				heat = 1
			elseif ent:IsVehicle() then
				heat = 2
			elseif ent:GetClass() == "prop_ragdoll" then
				local owner = hg.RagdollOwner(ent)
				heat = (IsValid(owner) and owner:Alive() or CurTime() - ent:GetCreationTime() < BODY_WARM_TIME) and 1
			end

			if heat then
				render.SetStencilReferenceValue(heat)
				ent:DrawModel()
			end
		end

		render.OverrideDepthEnable(false, false)
		render.SetBlend(1)
		render.SetStencilEnable(false)
	end)
	hook.Add("PostDrawTranslucentRenderables", "ThermalScopeEffect", function(depth, skybox)
		if skybox or not RENDERING_SCOPE or not RENDERING_SCOPE.IsThermal then return end

		if input.IsKeyDown(KEY_PAD_5) and nextToggle < CurTime() then
			nextToggle = CurTime() + 0.3
			palette = palette % #palettes + 1
			surface.PlaySound("arc9_eft_shared/weapon_light_switcher1.ogg")
		end

		local colors = palettes[palette]

		cam.Start2D()
		surface.SetMaterial(white)
		render.OverrideBlend(true, BLEND_DST_COLOR, BLEND_ZERO, BLENDFUNC_ADD)
		surface.SetDrawColor(colors.multiply)
		surface.DrawRect(0, 0, SIZE, SIZE)
		render.OverrideBlend(true, BLEND_SRC_ALPHA, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD)
		surface.SetDrawColor(colors.tint)
		surface.DrawRect(0, 0, SIZE, SIZE)
		render.OverrideBlend(false)
		render.SetStencilEnable(true)
		render.SetStencilPassOperation(STENCIL_KEEP)
		render.SetStencilCompareFunction(STENCIL_EQUAL)
		render.SetStencilReferenceValue(1)
		surface.SetDrawColor(colors.body)
		surface.DrawRect(0, 0, SIZE, SIZE)
		render.SetStencilReferenceValue(2)
		surface.SetDrawColor(colors.vehicle)
		surface.DrawRect(0, 0, SIZE, SIZE)
		render.SetStencilEnable(false)
		render.CopyRenderTargetToTexture(copy)
		cam.End2D()
		surface.SetDrawColor(255, 255, 255, 255)
		render.PushRenderTarget(pixels)
		cam.Start2D()
		surface.SetMaterial(copyMat)
		surface.DrawTexturedRect(0, 0, PIXELS, PIXELS)
		cam.End2D()
		render.PopRenderTarget()
		cam.Start2D()
		render.PushFilterMag(TEXFILTER.POINT)
		render.PushFilterMin(TEXFILTER.POINT)
		surface.SetMaterial(pixelsMat)
		surface.DrawTexturedRect(0, 0, SIZE, SIZE)
		render.PopFilterMin()
		render.PopFilterMag()
		surface.SetDrawColor(255, 255, 255, 136)
		surface.SetMaterial(smoothMat)
		surface.DrawTexturedRect(0, 0, SIZE, SIZE)
		render.CopyRenderTargetToTexture(smooth)
		if CurTime() >= nextFrame then
			nextFrame = CurTime() + FRAME_TIME
			render.CopyRenderTargetToTexture(lastFrame)
		else
			surface.SetDrawColor(255, 255, 255, 255)
			surface.SetMaterial(lastFrameMat)
			surface.DrawTexturedRect(0, 0, SIZE, SIZE)
		end
		cam.End2D()
	end)
end

SWEP.ReloadAnimLH = {
	Vector(0,0,0),
	Vector(-2,1,-6),
	Vector(-2,2,-6),
	Vector(-2,2,-6),
	Vector(2,7,-10),
	Vector(-15,5,-25),
	Vector(-15,15,-25),
	Vector(-5,15,-25),
	Vector(-2,4,-6),
	Vector(-2,2,-6),
	Vector(-2,2,-6),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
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
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	Vector(0,0,0),
	"fastreload",
	Vector(-3,1,-3),
	Vector(-3,2,-3),
	Vector(-3,3,-3),
	Vector(-9,3,-3),
	Vector(-9,3,-3),
	Vector(0,3,-3),
	"reloadend",
	Vector(0,0,0),
	Vector(0,0,0),
}

SWEP.ReloadAnimLHAng = {
	Angle(0,0,0),
	Angle(-60,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(-90,0,110),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
	Angle(0,0,0),
}

SWEP.ReloadAnimRHAng = {
	Angle(0,0,0),
}

SWEP.ReloadAnimWepAng = {
	Angle(0,0,0),
	Angle(-15,25,-15),
	Angle(-15,25,-25),
	Angle(5,28,-25),
	Angle(5,25,-25),
	Angle(1,24,-22),
	Angle(2,25,-21),
	Angle(-5,24,-22),
	Angle(1,25,-21),
	Angle(0,24,-22),
	Angle(1,25,-32),
	Angle(-5,24,-25),
	Angle(0,25,-26),
	Angle(0,0,2),
	Angle(0,0,0),
}

SWEP.ReloadSlideAnim = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 4, 0, 0, 0, 0}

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
	Angle(15,15,15),
	Angle(15,15,24),
	Angle(15,15,24),
	Angle(15,15,24),
	Angle(15,7,24),
	Angle(10,3,-5),
	Angle(2,3,-15),
	Angle(0,4,-22),
	Angle(0,3,-45),
	Angle(0,3,-45),
	Angle(0,-2,-2),
	Angle(0,0,0)
}
