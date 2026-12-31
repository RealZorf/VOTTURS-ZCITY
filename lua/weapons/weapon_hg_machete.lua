if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.ThroatCutChance = 0.35
SWEP.ChopPower = 0.8
SWEP.CanHeavyAttack = true
SWEP.HeavyChargeHoldPos = Vector(11, 5.6, -5)
SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.HeavyAttackMaxChargeTime = 1.8
SWEP.HeavyAttackStamina = 24
SWEP.HeavyAttackDamageMul = 2.8
SWEP.HeavyAttackWaitTime = 1.6
SWEP.HeavyAttackAnimTimeBegin = 0.8
SWEP.HeavyAttackRads = 90
SWEP.HeavyAttackSwingAng = -75
SWEP.HeavyAttackTimeLength = 0.14
SWEP.HeavyAttackDelay = 0.32
SWEP.HeavyAttackAnimTimeEnd = 1.7
SWEP.PrintName = "Machete"
SWEP.Instructions = "A machete is a broad blade used either as an agricultural implement similar to an axe, or in combat like a long-bladed knife.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_machete.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_machete.mdl"
SWEP.WorldModelExchange = "models/weapons/tfa_nmrih/w_me_machete.mdl"
SWEP.ViewModel = ""

SWEP.SuicidePos = Vector(20, 1, -27)
SWEP.SuicideAng = Angle(-90, -180, 90)
SWEP.SuicideCutVec = Vector(3, -6, 0)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "weapons/knife/knife_hit1.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.NoHolster = true

SWEP.HoldType = "melee"

SWEP.DamageType = DMG_SLASH

SWEP.HoldPos = Vector(-15,1,-4)
SWEP.HoldAng = Angle(-2,0,-4)

SWEP.AttackTime = 0.5
SWEP.AnimTime1 = 1.75
SWEP.WaitTime1 = 1.35
SWEP.ViewPunch1 = Angle(1,2,0)

SWEP.Attack2Time = 0.15
SWEP.AnimTime2 = 0.7
SWEP.WaitTime2 = 0.8

SWEP.ViewPunchDiv = -50

SWEP.basebone = 94

SWEP.weaponPos = Vector(10,0.5,0.5)
SWEP.weaponAng = Angle(5,-90,-90)

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 29
SWEP.DamageSecondary = 3
SWEP.BleedMultiplier = 1.25
SWEP.PainMultiplier = 1.15

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 0

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 1.5
SWEP.PenetrationSizeSecondary = 0

SWEP.StaminaPrimary = 28
SWEP.StaminaSecondary = 10

SWEP.AttackLen1 = 50
SWEP.AttackLen2 = 35
SWEP.weight = 1.35

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("entities/zcity/machete.png")
	SWEP.IconOverride = "entities/zcity/weapon_hg_machete.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false

SWEP.AttackHit = "snd_jack_hmcd_knifehit.wav"
SWEP.Attack2Hit = "snd_jack_hmcd_knifehit.wav"
SWEP.AttackHitFlesh = "weapons/knife/knife_hit1.wav"
SWEP.Attack2HitFlesh = "physics/flesh/flesh_impact_hard1.wav"
SWEP.DeploySnd = "physics/metal/metal_grenade_impact_soft2.wav"
SWEP.HitFleshExtra = {
    "machete/machetehit1.ogg",
    "machete/machetehit2.ogg",
    "machete/machetehit3.ogg",
    "machete/machetehit4.ogg",
    "machete/machetehit5.ogg",
    "machete/machetehit6.ogg",
}
SWEP.HitFleshExtraPitch = 75
SWEP.SwingSoundPitch = 85

SWEP.BlockTier = 3
SWEP.MeleeMaterial = "metal"
SWEP.BlockImpactSound = "physics/metal/metal_solid_impact_bullet1.wav"

function SWEP:CanSecondaryAttack()
    return false
end

function SWEP:CanPrimaryAttack()
    self.DamageType = DMG_SLASH
    self.AttackHit = "snd_jack_hmcd_knifehit.wav"
    self.Attack2Hit = "snd_jack_hmcd_knifehit.wav"
    self.AttackHitFlesh = "snd_jack_hmcd_axehit.wav"
    return true
end

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.05

SWEP.AttackRads = 65
SWEP.AttackRads2 = 35

SWEP.SwingAng = -15
SWEP.SwingAng2 = 0

SWEP.MultiDmg1 = true
SWEP.MultiDmg2 = false

SWEP.MinSensivity = 0.25
