if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_bandage_sh"
SWEP.PrintName = "Fentanyl"
SWEP.Instructions = "Fentanyl is a highly potent synthetic piperidine opioid primarily used as an analgesic. Fentanyl dose must be strictly observed, as it can quickly lead to opiate overdose. Label says that ~20% is a maximum daily dose. RMB to inject into someone else."
SWEP.Category = "ZCity Medicine"
SWEP.Spawnable = true
SWEP.Primary.Wait = 1
SWEP.Primary.Next = 0
SWEP.HoldType = "normal"
SWEP.ViewModel = ""
SWEP.WorldModel = "models/morphine_syrette/morphine.mdl"
SWEP.SubMats = {[2] = "models/zcity/meds/syrette_cap_blue", [3] = "models/zcity/meds/syrette_fentanyl"}
if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/icons/ico_fent.png")
	SWEP.IconOverride = "entities/zcity/weapon_fentanyl.png"
	SWEP.BounceWeaponIcon = false
end
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Slot = 5
SWEP.SlotPos = 1
SWEP.WorkWithFake = true
SWEP.offsetVec = Vector(3.25, -1.82, -0.2)
SWEP.offsetAng = Angle(0, 0, 180)
SWEP.HoldRH = "syringe_hold"
SWEP.modeNames = {
	[1] = "analgesic"
}

SWEP.DeploySnd = ""
SWEP.HolsterSnd = ""

function SWEP:InitializeAdd()
	self:SetHold(self.HoldType)

	self.modeValues = {
		[1] = 1,
	}
end

SWEP.ofsV = Vector(0,8,-3)
SWEP.ofsA = Angle(-90,-90,90)
SWEP.modeValuesdef = {
	[1] = {1, true},
}

SWEP.showstats = true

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
		self:SpawnGarbage()
		self:NPCHeal(owner, 0.4, "snd_jack_hmcd_needleprick.wav")
	end
end

if SERVER then
	local FENTANYL_GUILT_THRESHOLD = 0.3
	local FENTANYL_THRESHOLD_HARM = 5

	function SWEP:Heal(ent, mode)
		if ent:IsNPC() then
			self:SpawnGarbage()
			self:NPCHeal(ent, 0.4, "snd_jack_hmcd_needleprick.wav")
		end

		local org = ent.organism
		if not org then return end

		if self.modeValues[1] <= 0 then return end

		local owner = self:GetOwner()
		if ent == hg.GetCurrentCharacter(owner) and hg_healanims:GetBool() then
			self:SetHolding(math.Clamp(self:GetHolding() + 100, 0, 50))

			--if self:GetHolding() < 100 then return end
		end
		
		local entOwner = IsValid(owner.FakeRagdoll) and owner.FakeRagdoll or owner

		local injected = math.min(FrameTime() * 1, self.modeValues[1])
		org.analgesiaAdd = math.min(org.analgesiaAdd + injected * 2, 4)
		self.modeValues[1] = math.max(self.modeValues[1] - injected, 0)
		hg.NotifyPrick(org, owner)

		owner.ZCFentanylInjectedInto = owner.ZCFentanylInjectedInto or setmetatable({}, {__mode = "k"})
		local previousDose = math.max(0, tonumber(owner.ZCFentanylInjectedInto[org]) or 0)
		local totalDose = previousDose + injected
		owner.ZCFentanylInjectedInto[org] = totalDose

		if owner ~= org.owner and injected > 0 and totalDose > FENTANYL_GUILT_THRESHOLD then
			local harmfulDose = math.max(0, totalDose - math.max(previousDose, FENTANYL_GUILT_THRESHOLD))
			local thresholdCrossed = previousDose <= FENTANYL_GUILT_THRESHOLD
			local harm = harmfulDose * ((zb and zb.MaximumHarm) or 10) + (thresholdCrossed and FENTANYL_THRESHOLD_HARM or 0)
			local dmgInfo = DamageInfo()
			dmgInfo:SetAttacker(owner)
			dmgInfo:SetInflictor(self)
			dmgInfo:SetDamageCustom(9203)
			hook.Run("HomigradDamage", org.owner, dmgInfo, HITGROUP_RIGHTARM, hg.GetCurrentCharacter(org.owner), harm)
		end

		if self.poisoned2 then
			org.poison4 = CurTime()

			self.poisoned2 = nil
		end

		if self.modeValues[1] != 0 then
			entOwner:EmitSound("pshiksnd")
		else
			--owner:SelectWeapon("weapon_hands_sh")
			--self:Remove()
		end
	end
end
