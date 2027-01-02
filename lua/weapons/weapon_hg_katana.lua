if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.ParryWindow = 0.45
SWEP.ThroatCutChance = 0.5
SWEP.ChopPower = 1.1
SWEP.CanHeavyAttack = true
SWEP.HeavyChargeHoldAng = Angle(-5, -12, 15)
SWEP.HeavyChargeHoldPos = Vector(4, 0, 2)
SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.HeavyAttackMaxChargeTime = 1.8
SWEP.HeavyAttackStamina = 26
SWEP.HeavyAttackDamageMul = 2.8
SWEP.HeavyAttackWaitTime = 1.8
SWEP.HeavyAttackAnimTimeBegin = 0.6
SWEP.HeavyAttackRads = 100
SWEP.HeavyAttackSwingAng = -15
SWEP.HeavyAttackTimeLength = 0.14
SWEP.HeavyAttackDelay = 0.5
SWEP.HeavyAttackAnimTimeEnd = 1.53
SWEP.PrintName = "Katana"
SWEP.Instructions = "A traditional Japanese katana featuring a curved, single-edged blade designed for precision and balance. Lightweight and efficient, it allows for quick, controlled swings and smooth handling in close-range use.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/hatedmekkr/boneworks/weapons/melee/blades/swords/bw_wpn_swd_katana.mdl"
SWEP.WorldModelReal = "models/swordtemp/c_kf2_katana.mdl"
SWEP.WorldModelExchange = "models/hatedmekkr/boneworks/weapons/melee/blades/swords/bw_wpn_swd_katana.mdl"
SWEP.ViewModel = ""

SWEP.SuicidePos = Vector(20, 1, -27)
SWEP.SuicideAng = Angle(-90, -180, 90)
SWEP.SuicideCutVec = Vector(3, -6, 0)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "weapons/knife/knife_hit1.wav"
SWEP.CanSuicide = false
SWEP.SuicideNoLH = true

SWEP.NoHolster = true

SWEP.HoldType = "melee"

SWEP.DamageType = DMG_SLASH

SWEP.HoldPos = Vector(-6,1,-4)
SWEP.HoldAng = Angle(-2,0,-4)

SWEP.AttackTime = 0.48
SWEP.AnimTime1 = 1.45
SWEP.WaitTime1 = 1.65
SWEP.ViewPunch1 = Angle(1,2,0)

SWEP.Attack2Time = 0.15
SWEP.AnimTime2 = 0.7
SWEP.WaitTime2 = 0.8

SWEP.ViewPunchDiv = -50

SWEP.basebone = 46

SWEP.weaponPos = Vector(0,0,0)
SWEP.weaponAng = Angle(0, -96, 0)

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 40
SWEP.DamageSecondary = 3
SWEP.BleedMultiplier = 1.35
SWEP.PainMultiplier = 1.2

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 0

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 1.5
SWEP.PenetrationSizeSecondary = 0

SWEP.StaminaPrimary = 35
SWEP.StaminaSecondary = 10

SWEP.AttackLen1 = 65
SWEP.AttackLen2 = 35
SWEP.weight = 3

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "deploy",
    ["attack"] = "swing_l",
    ["Attack_Charge_Begin"] = "idle",
    ["Attack_Charge_Idle"] = "idle",
    ["Attack_Charge_End"] = "swing_l2",

}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/katana.png")
	SWEP.IconOverride = "entities/zcity/weapon_hg_katana.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = true
SWEP.setrh = true
SWEP.TwoHanded = true

SWEP.AttackHit = "snd_jack_hmcd_knifehit.wav"
SWEP.Attack2Hit = "snd_jack_hmcd_knifehit.wav"
SWEP.AttackHitFlesh = "machete/machetehit1.ogg"
SWEP.Attack2HitFlesh = "physics/flesh/flesh_impact_hard1.wav"
SWEP.DeploySnd = "physics/metal/metal_grenade_impact_soft2.wav"
SWEP.SwingSound = "machete/macheteswing1.ogg"
SWEP.HitFleshExtra = {
    "hit_flesh1.wav",
    "hit_flesh2.wav",
    "hit_flesh3.wav",
    "hit_flesh4.wav",
    "hit_flesh5.wav",
    "hit_flesh6.wav",
    "hit_flesh7.wav",
    "hit_flesh8.wav",
    }
SWEP.HitFleshExtraPitch = 85
SWEP.SwingSoundPitch = 110

SWEP.HitFleshPlus = "machete/machetehit1.ogg"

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

SWEP.SwingAng = -8
SWEP.SwingAng2 = 0

SWEP.MultiDmg1 = true
SWEP.MultiDmg2 = false

SWEP.MinSensivity = 0.25
