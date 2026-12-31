if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "Screwdriver"
SWEP.Instructions = "A Screwdriver that is used to dismantle almost anything with a bolt, Which you repurposed to attack people. Can Disarm IED's."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/props/tier/screwdriver.mdl"
SWEP.WorldModelReal = "models/zac/c_kitchenknife.mdl"
SWEP.WorldModelExchange = "models/props/tier/screwdriver.mdl"

SWEP.SuicidePos = Vector(-6, 2, -5)
SWEP.SuicideAng = Angle(-30, 0, 0)
SWEP.SuicideCutVec = Vector(-1, 0, 3)
SWEP.SuicideCutAng = Angle(0, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.basebone = 39

SWEP.weaponPos = Vector(0,0,0)
SWEP.weaponAng = Angle(0,0,180)

SWEP.BreakBoneMul = 0.25

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "draw",
    ["attack"] = "attack_stab",
    ["attack2"] = "attack",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("entities/wm_screwdriver_k.png")
	SWEP.IconOverride = "entities/zcity/weapon_screwdriver.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true

SWEP.HoldType = "melee"

SWEP.DeploySnd = ""

SWEP.AttackHit = "weapons/knife/knife_hitwall1.wav"
SWEP.Attack2Hit = "snd_jack_hmcd_knifehit.wav"

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 10

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 2
SWEP.BleedMultiplier = 0.7

SWEP.MaxPenLen = 2

SWEP.PainMultiplier = 0.9

SWEP.PenetrationSizePrimary = 1.5
SWEP.PenetrationSizeSecondary = 1

SWEP.StaminaPrimary = 10
SWEP.StaminaSecondary = 10

SWEP.AttackLen1 = 35
SWEP.AttackLen2 = 32

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 80
SWEP.AttackRads2 = 55

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.MultiDmg1 = false
SWEP.MultiDmg2 = true

function SWEP:PrimaryAttackAdd(ent, trace)
	if not SERVER then return end
	if not IsValid(ent) then return end

	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then return end

	if ent:GetClass() == "weapon_traitor_ied" and ent.OnDefuseHit then
		ent:OnDefuseHit(owner)
		return
	end

	if ent:GetModel() == "models/props_junk/cardboard_jox004a.mdl" then

		if not ent.IEDDefuseHits then
			ent.IEDDefuseHits = 0
			ent.IEDDefused = false
		end

		if ent.IEDDefused then return end

		ent.IEDDefuseHits = ent.IEDDefuseHits + 1

		ent:EmitSound("ambient/energy/spark" .. math.random(1,6) .. ".wav", 60, math.random(90, 110))

		if ent.IEDDefuseHits >= 2 then

			ent.IEDDefused = true
			ent:EmitSound("ambient/energy/electric_loop.wav", 70, 80)
		end
	end
end
