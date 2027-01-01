if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_bandage_sh"
SWEP.PrintName = "Decompression needle"
SWEP.Instructions = "Needle decompression is used to treat tension pneumothorax. LMB to use on yourself; RMB to use on someone else."
SWEP.Category = "ZCity Medicine"
SWEP.Spawnable = true
SWEP.Primary.Wait = 1
SWEP.Primary.Next = 0
SWEP.HoldType = "normal"
SWEP.ViewModel = ""
SWEP.WorldModel = "models/morphine_syrette/morphine.mdl"
SWEP.Model = "models/xqm/cylinderx1.mdl"
SWEP.DropAng = Angle(-90, 0, 0)
if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/icons/ico_decompression_needle.png")
	SWEP.IconOverride = "entities/zcity/weapon_needle.png"
	SWEP.BounceWeaponIcon = false
end
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Slot = 3
SWEP.SlotPos = 1
SWEP.WorkWithFake = true
SWEP.offsetVec = Vector(4.5, -1.3, -0.7)
SWEP.offsetAng = Angle(90, 0, 0)
SWEP.modeNames = {
	[1] = "analgesia"
}

SWEP.DeploySnd = ""
SWEP.HolsterSnd = ""

function SWEP:InitializeAdd()
	self:SetHold(self.HoldType)

	self.modeValues = {
		[1] = 1
	}
end

SWEP.modeValuesdef = {
	[1] = 1,
}

SWEP.showstats = false

local hg_healanims = ConVarExists("hg_healanims") and GetConVar("hg_healanims") or CreateConVar("hg_healanims", 0, FCVAR_REPLICATED + FCVAR_ARCHIVE, "Toggle heal/food animations", 0, 1)

function SWEP:Think()
	if not self:GetOwner():KeyDown(IN_ATTACK) and hg_healanims:GetBool() then
		self:SetHolding(math.max(self:GetHolding() - 4, 0))
	end
end

function SWEP:Animation()
	local hold = self:GetHolding()
    self:BoneSet("r_upperarm", vector_origin, Angle(0, -hold + (100 * (hold / 100)), 0))
    self:BoneSet("r_forearm", vector_origin, Angle(-hold / 6, -hold * 2, -15))
end

function SWEP:OwnerChanged()
	local owner = self:GetOwner()
	if IsValid(owner) and owner:IsNPC() then
		self:NPCHeal(owner, 0.1, "snd_jack_hmcd_bandage.wav")
	end
end

if CLIENT then
	local function part(x, length, width)
		local m = Matrix()
		m:Translate(Vector(x, 0, 0))
		m:Scale(Vector(length, width, width) / 12)
		return m
	end

	local handle, hub, needle = part(-1.25, 1.3, 0.6), part(-0.2, 0.8, 0.4), part(1.95, 3.5, 0.1)

	function SWEP:AfterDrawModel(model, nodraw)
		if nodraw then return end

		model:SetMaterial("models/zcity/capsule")

		render.SetColorModulation(0.75, 0.8, 0.85)
		model:EnableMatrix("RenderMultiply", handle)
		model:SetupBones()
		model:DrawModel()

		render.SetColorModulation(0.8, 0.08, 0.06)
		model:EnableMatrix("RenderMultiply", hub)
		model:SetupBones()
		model:DrawModel()

		render.SetColorModulation(1, 1, 1)
		model:EnableMatrix("RenderMultiply", needle)
		model:SetupBones()
	end
end

if SERVER then
	function SWEP:Heal(ent, mode)
		if ent:IsNPC() then
			self:NPCHeal(ent, 0.1, "snd_jack_hmcd_bandage.wav")
		end

		local org = ent.organism
		if not org then return end

		local owner = self:GetOwner()
		if ent == hg.GetCurrentCharacter(owner) and hg_healanims:GetBool() then
			self:SetHolding(math.min(self:GetHolding() + 4, 100))

			if self:GetHolding() < 100 then return end
		end

		--if ((org.lungsL[2] + org.lungsR[2]) / 2 < 0.5) or org.needle then return end
		
		--if ent != owner and !org.otrub then return end -- meh??
		local entOwner = IsValid(owner.FakeRagdoll) and owner.FakeRagdoll or owner
		entOwner:EmitSound("snd_jack_hmcd_needleprick.wav", 60, math.random(95, 105))
		hg.NotifyPrick(org, owner)
		--org.lungsR[2] = 0
		--org.lungsL[2] = 0
		org.needle = 1

		if !(org.lungsR[2] == 1 or org.lungsL[2] == 1) then
			if math.random(2) == 1 then 
				org.lungsR[2] = 1
			else
				org.lungsL[2] = 1
			end
		end
		
		self.modeValues[1] = 0

		if self.poisoned2 then
			org.poison4 = CurTime()

			self.poisoned2 = nil
		end

		if self.modeValues[1] == 0 then
			owner:SelectWeapon("weapon_hands_sh")
			self:Remove()
		end
	end
end