if SERVER then AddCSLuaFile() end

SWEP.PrintName = "Bear Trap"
SWEP.Author = "Pat"
SWEP.Category = "ZCity Other"
SWEP.Instructions = "A steel trap that tears off the leg of whoever steps in it.\n\nLeft click to place it on the ground.\nPress E on the trap to pick it up again."
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.HoldType = "slam"
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Slot = 4
SWEP.SlotPos = 3

SWEP.WorldModel = "models/stiffy360/beartrap.mdl"
SWEP.ViewModel = ""

function SWEP:Initialize()
	self:SetHoldType(self.HoldType)
end

function SWEP:Deploy()
	self:SetNextPrimaryFire(CurTime() + 0.3)
	return true
end

function SWEP:GetPlacement()
	local owner = self:GetOwner()
	local tr = hg.eyeTrace(owner, 90)
	if not tr or not tr.Hit or tr.HitSky or tr.HitNormal.z < 0.65 or tr.HitPos:DistToSqr(owner:GetPos()) > 8100 then return end
	if tr.Entity:IsPlayer() or tr.Entity:IsNPC() or tr.Entity:IsRagdoll() then return end

	local ang = tr.HitNormal:Angle()
	ang:RotateAroundAxis(ang:Right(), -90)
	return tr.HitPos + tr.HitNormal * 1.2, ang
end

function SWEP:PrimaryAttack()
	if CLIENT then return end

	local pos, ang = self:GetPlacement()
	if not pos then return end

	local owner = self:GetOwner()
	local trap = ents.Create("ent_pat_beartrap")
	trap:SetPos(pos)
	trap:SetAngles(ang)
	trap.owner = owner
	trap:Spawn()
	trap:EmitSound("physics/metal/chain_impact_hard2.wav", 60, 110)

	owner:SelectWeapon("weapon_hands_sh")
	self:Remove()
end

function SWEP:SecondaryAttack()
end

if SERVER then return end

SWEP.WepSelectIcon2 = Material("vgui/weapon_beartrap_homigrad.png")
SWEP.WepSelectIcon2box = true
SWEP.IconOverride = "vgui/weapon_beartrap_homigrad.png"
SWEP.BounceWeaponIcon = false

local handPos, handAng = Vector(8, -3, -1), Angle(-33.826, -67.24, 142.995)
local model

local function drawTrap(pos, ang, scale)
	if not IsValid(model) then
		model = ClientsideModel("models/stiffy360/beartrap.mdl")
		model:SetNoDraw(true)
	end

	model:SetModelScale(scale)
	model:SetPos(pos)
	model:SetAngles(ang)
	model:SetupBones()
	model:DrawModel()
end

function SWEP:DrawWorldModel()
	local owner = self:GetOwner()
	if not IsValid(owner) then
		self:DrawModel()
		return
	end

	local org = owner.organism
	local left = org and (org.rarmamputated or owner.zmanipstart and owner.zmanipseq == "interact" and not org.larmamputated)
	local bone = owner:LookupBone(left and "ValveBiped.Bip01_L_Hand" or "ValveBiped.Bip01_R_Hand")
	local matrix = bone and owner:GetBoneMatrix(bone)
	if not matrix then return end

	local pos, ang = LocalToWorld(handPos, handAng, matrix:GetTranslation(), matrix:GetAngles())
	drawTrap(pos, ang, 0.8)
end

local wireframe = Material("models/wireframe")

function SWEP:DrawHUD()
	local pos, ang = self:GetPlacement()
	if not pos then return end

	cam.Start3D()
		render.MaterialOverride(wireframe)
		drawTrap(pos, ang, 1)
		render.MaterialOverride()
	cam.End3D()
end
