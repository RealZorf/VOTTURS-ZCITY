if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_base"
SWEP.PrintName = "Tetrodotoxin syringe"
SWEP.Instructions = "Tetrodotoxin is a strong poison that was found by a japanese scientist in 1906. Death occurs from paralysis of the respiratory muscles. Can only be injected in the spinal nerves."
SWEP.Category = "ZCity Other"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Wait = 1
SWEP.Primary.Next = 0
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.HoldType = "normal"
SWEP.ViewModel = ""
SWEP.WorldModel = "models/morphine_syrette/morphine.mdl"
SWEP.Model = "models/xqm/cylinderx1.mdl"
SWEP.Parts = {
	{-3.35, -3.2, 0.684, Vector(0.133, 0.141, 0.149)},
	{-3.2, -2.3, 0.216, Vector(0.133, 0.141, 0.149)},
	{-2.45, -2.3, 1.08, Vector(0.133, 0.141, 0.149)},
	{-2.3, 0.5, 0.72, Vector(1, 1, 1), "models/zcity/meds/syringe_tetrodotoxin"},
	{0.5, 0.65, 0.576, Vector(0.133, 0.141, 0.149)},
	{0.65, 1.05, 0.245, Vector(0.133, 0.141, 0.149)},
	{1.05, 2.55, 0.08, Vector(0.843, 0.855, 0.871)},
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/wep_jack_hmcd_poisonneedle")
	SWEP.IconOverride = "entities/zcity/weapon_traitor_poison1.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.Weight = 0
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Slot = 3
SWEP.SlotPos = 4
SWEP.WorkWithFake = false
SWEP.offsetVec = Vector(3.41, -1.82, -0.8)
SWEP.offsetAng = Angle(90, 0, 0)

function SWEP:OnRemove()
    if CLIENT then SafeRemoveEntity(self.model) end
end

local dropPos = Vector(0, 0, 1.3)
local dropAng = Angle(-90, 0, 0)
function SWEP:DrawWorldModel()
	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then self:DrawWorldModel2() end
end

function SWEP:DrawWorldModel2()
	self.model = IsValid(self.model) and self.model or ClientsideModel(self.Model)
	local WorldModel = self.model
	local owner = hg.GetCurrentCharacter(self:GetOwner())
	WorldModel:SetNoDraw(true)
	if IsValid(owner) then
		local offsetVec = self.offsetVec
		local offsetAng = self.offsetAng
		local lefthand = (owner.organism and owner.organism.rarmamputated) or (owner.zmanipstart ~= nil and owner.zmanipseq == "interact" and not owner.organism.larmamputated)
		local boneid = owner:LookupBone(lefthand and "ValveBiped.Bip01_L_Hand" or "ValveBiped.Bip01_R_Hand")
		if not boneid then return end
		local matrix = owner:GetBoneMatrix(boneid)
		if not matrix then return end
		local newPos, newAng = LocalToWorld(offsetVec, offsetAng, matrix:GetTranslation(), matrix:GetAngles())
		WorldModel:SetPos(newPos)
		WorldModel:SetAngles(newAng)
		if not lefthand then hg.set_holdrh(owner, "syringe_hold") end
		WorldModel:SetupBones()
	else
		WorldModel:SetPos(self:LocalToWorld(dropPos))
		WorldModel:SetAngles(self:LocalToWorldAngles(dropAng))
	end

	hg.draw_model_parts(WorldModel, self.Parts)
end

function SWEP:SetHold(value)
	self:SetWeaponHoldType(value)
	self:SetHoldType(value)
	self.holdtype = value
end

function SWEP:Think()
	self:SetHold(self.HoldType)
end

SWEP.traceLen = 5

function SWEP:GetEyeTrace()
	return hg.eyeTrace(self:GetOwner())
end

local caninjectbone = {
    ["ValveBiped.Bip01_Spine"] = true,
    ["ValveBiped.Bip01_Spine1"] = true,
    ["ValveBiped.Bip01_Spine2"] = true,
	["ValveBiped.Bip01_Neck1"] = true,
}

function SWEP:CanInject(ent,bone) 

    local matrix = ent:GetBoneMatrix(ent:TranslatePhysBoneToBone(bone))
    local pos = matrix:GetTranslation()
    local ang = matrix:GetAngles()

    local TrueVec = ( self:GetOwner():GetPos() - ent:GetPos() ):GetNormalized()
	local LookVec = ent:GetAngles():Forward() * 1
	local DotProduct = LookVec:DotProduct( TrueVec )
	local ApproachAngle=( -math.deg( math.asin(DotProduct) )+90 )

    return ApproachAngle>=120
end

if CLIENT then
	local colred = Color(190,40,40)
	function SWEP:DrawHUD()
		if GetViewEntity() ~= LocalPlayer() then return end
		if LocalPlayer():InVehicle() then return end
        local tr = self:GetEyeTrace()
        local toScreen = tr.HitPos:ToScreen()

		local ply = tr.Entity
		if IsValid(ply) and (ply:IsPlayer() or ply:IsRagdoll()) and caninjectbone[ply:GetBoneName(ply:TranslatePhysBoneToBone(tr.PhysicsBone))] and self:CanInject(ply,tr.PhysicsBone) then
			draw.SimpleText( "Inject", "HomigradFont", toScreen.x + 3, toScreen.y + 27, color_black, TEXT_ALIGN_CENTER )
			draw.SimpleText( "Inject", "HomigradFont", toScreen.x, toScreen.y + 25, colred, TEXT_ALIGN_CENTER )
            surface.SetDrawColor(195,0,0,155)
            surface.DrawRect(toScreen.x-2.5, toScreen.y-2.5, 5, 5)
        else
            surface.SetDrawColor(255,255,255,155)
            surface.DrawRect(toScreen.x-2.5, toScreen.y-2.5, 5, 5)
        end
	end
end

function SWEP:DoPoison(ply)
    if not ply.organism then return end

    local org = ply.organism
    local Owner = self:GetOwner()

	org.poison1 = CurTime()
	hg.NotifyPrick(org, Owner)

    Owner:EmitSound("snd_jack_hmcd_needleprick.wav",30)

    self:Remove()
	Owner:SelectWeapon("weapon_hands_sh")
end

if SERVER then
    hook.Add("Org Clear", "RemovePoison1", function(org)
        org.poison1 = nil
		org.poison1notificate = nil
    end)

	hook.Add("Org Think", "poison1",function(owner, org, timeValue)
		if not owner:IsPlayer() or not owner:Alive() then return end
		if ( (not org.poison1) or (not org.alive) ) or not org.owner:IsPlayer() then return end
		local curtime =  CurTime()
		if (not org.poison1notificate) and ((org.poison1 + 20) < curtime) then
			org.poison1notificate = true
			org.owner:Notify("I can't... properly breathe...", true, "poison1", 3)
			org.owner:EmitSound( ( ThatPlyIsFemale(org.owner) and "vo/npc/female01/moan0"..math.random(5)..".wav" ) or "vo/npc/male01/moan0"..math.random(5)..".wav")
		end

		if (org.poison1 + 30) < curtime then
        	org.o2.regen = 0
		end
	end)
end

function SWEP:SecondaryAttack()
end

function SWEP:Initialize()
	self:SetHold(self.HoldType)
end

function SWEP:PrimaryAttack()
	if SERVER then
        local tr = self:GetEyeTrace()
		local ply = tr.Entity
        if IsValid(ply) and (ply:IsPlayer() or ply:IsRagdoll()) and caninjectbone[ply:GetBoneName(ply:TranslatePhysBoneToBone(tr.PhysicsBone))] and self:CanInject(ply,tr.PhysicsBone) then
			self:DoPoison(ply)
        end
	end
end

function SWEP:Reload()
end