if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_bandage_sh"
SWEP.PrintName = "Naloxone"
SWEP.Instructions = "A medicine designed to deal with opiate overdose. RMB to inject into someone else."
SWEP.Category = "ZCity Medicine"
SWEP.Spawnable = true
SWEP.Primary.Wait = 1
SWEP.Primary.Next = 0
SWEP.HoldType = "normal"
SWEP.ViewModel = ""
SWEP.WorldModel = "models/bloocobalt/l4d/items/w_eq_adrenaline.mdl"
SWEP.DropPos = Vector(0, 1.54, 0.76)
SWEP.DropAng = Angle(0, 90, 0)
SWEP.Model = "models/xqm/cylinderx1.mdl"
SWEP.Parts = {
	{-3.45, -3.3, 0.855, Vector(0.439, 0.188, 0.588)},
	{-3.3, -2.3, 0.27, Vector(0.439, 0.188, 0.588)},
	{-2.45, -2.3, 1.35, Vector(0.439, 0.188, 0.588)},
	{-2.3, 1, 0.9, Vector(1, 1, 1), "models/zcity/meds/syringe_naloxone"},
	{1, 1.15, 0.72, Vector(0.439, 0.188, 0.588)},
	{1.15, 1.55, 0.306, Vector(0.439, 0.188, 0.588)},
	{1.55, 3.15, 0.08, Vector(0.843, 0.855, 0.871)},
}
if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/icons/ico_nalaxone.png")
	SWEP.IconOverride = "entities/zcity/weapon_naloxone.png"
	SWEP.BounceWeaponIcon = false
end
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Slot = 3
SWEP.SlotPos = 1
SWEP.WorkWithFake = true
SWEP.offsetVec = Vector(3.31, -1.82, -0.6)
SWEP.offsetAng = Angle(90, 0, 0)
SWEP.HoldRH = "syringe_hold"
SWEP.modeNames = {
	[1] = "naloxone"
}

SWEP.DeploySnd = ""
SWEP.HolsterSnd = ""

SWEP.showstats = false

function SWEP:InitializeAdd()
	self:SetHold(self.HoldType)

	self.modeValues = {
		[1] = 1
	}
end

SWEP.modeValuesdef = {
	[1] = 1,
}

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
		self:NPCHeal(owner, 0.1, "snd_jack_hmcd_needleprick.wav")
	end
end

if SERVER then
	function SWEP:Heal(ent, mode)
		if ent:IsNPC() then
			self:NPCHeal(ent, 0.1, "snd_jack_hmcd_needleprick.wav")
		end

		local org = ent.organism
		if not org then return end

		local owner = self:GetOwner()
		if ent == hg.GetCurrentCharacter(owner) and hg_healanims:GetBool() then
			self:SetHolding(math.min(self:GetHolding() + 4, 100))

			if self:GetHolding() < 100 then return end
		end

		local entOwner = IsValid(owner.FakeRagdoll) and owner.FakeRagdoll or owner
		entOwner:EmitSound("snd_jack_hmcd_needleprick.wav", 60, math.random(95, 105))
		hg.NotifyPrick(org, owner)

		org.naloxoneadd = math.min(org.naloxoneadd + self.modeValues[1], 1)
		self:RefreshPerfusionTreatment(ent, 0.18)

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
