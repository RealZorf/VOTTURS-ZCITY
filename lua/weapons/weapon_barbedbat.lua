if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "Barbed Bat"
SWEP.Instructions = "The mighty bat upgraded with barb wires. Can fracture skulls, use discreetly.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.HoldType = "slam"

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_bat_wood.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_bat_metal.mdl"
SWEP.WorldModelExchange = "models/hatedmekkr/boneworks/weapons/melee/blunts/clubs/bw_wpn_clb_barbed.mdl"
SWEP.DontChangeDropped = false
SWEP.ViewModel = ""
SWEP.modelscale = 1

SWEP.basebone = 94

SWEP.weight = 3.5

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/barbedbat.png")
	SWEP.IconOverride = "entities/zcity/weapon_barbedbat.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 27
SWEP.NeckBreakChance = 0.04
SWEP.DamageSecondary = 12

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 1

SWEP.MaxPenLen = 2

SWEP.PenetrationSizePrimary = 3
SWEP.PenetrationSizeSecondary = 1.5

SWEP.StaminaPrimary = 35
SWEP.StaminaSecondary = 25
SWEP.HeavyAttackStamina = 25

SWEP.HoldPos = Vector(-8,0,0)
SWEP.HoldAng = Angle(0,0,-10)

SWEP.AttackTime = 0.58
SWEP.AnimTime1 = 1.8
SWEP.WaitTime1 = 1.36
SWEP.AttackLen1 = 42
SWEP.ViewPunch1 = Angle(2,4,0)

SWEP.Attack2Time = 0.3
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.9
SWEP.AttackLen2 = 30

SWEP.basebone = 94

SWEP.weaponPos = Vector(7.38, 0.3, -1.7)
SWEP.weaponAng = Angle(-77.3, 4.6, -1.9)

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

SWEP.setlh = true
SWEP.setrh = true
SWEP.TwoHanded = true

SWEP.AttackHit = "physics/wood/wood_plank_impact_hard1.wav"
SWEP.Attack2Hit = "physics/wood/wood_plank_impact_hard1.wav"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/wood/wood_plank_impact_soft2.wav"
SWEP.SwingSound = "baseballbat/swing.ogg"
SWEP.HitFleshExtra = {
    "baseballbat/hit1.ogg",
    "baseballbat/hit2.ogg",
    "baseballbat/hit3.ogg"
}

SWEP.HitFleshPlus = "baseballbat/hitplus.ogg"

SWEP.NoHolster = true

SWEP.BreakBoneMul = 1
SWEP.PainMultiplier = 1.17

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.001

SWEP.AttackRads = 85
SWEP.AttackRads2 = 0

SWEP.SwingAng = -5
SWEP.SwingAng2 = 0

SWEP.MinSensivity = 0.6

SWEP.Attack_Charge_Begin = "Attack_Charge_Begin"
SWEP.Attack_Charge_Idle = "Attack_Charge_Idle"
SWEP.Attack_Charge_End = "Attack_Charge_End"

SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.7
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 1.85
SWEP.HeavyAttackDelay = 0.35
SWEP.HeavyAttackTimeLength = 0.14
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -85
SWEP.HeavyAttackRads = 95

SWEP.CanHeavyAttack = true
SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.HeavyChargeHoldPos = Vector(5, -1, -2)

SWEP.BlockTier = 3
SWEP.MeleeMaterial = "wood"
SWEP.BlockImpactSound = "physics/wood/wood_plank_impact_hard1.wav"

function SWEP:CanPrimaryAttack()
    self.DamageType = DMG_SLASH
    return true
end

function SWEP:CanSecondaryAttack()
    if self:GetOwner().organism and self:GetOwner().organism.larmamputated then return false end
    self.DamageType = DMG_CLUB
    return true
end
