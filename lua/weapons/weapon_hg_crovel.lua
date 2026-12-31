if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PryDoors = true
SWEP.ChopPower = 0.45
SWEP.PrintName = "Crovel"
SWEP.Instructions = "A multifunctional combat shovel based on modern military entrenching tools. Combines a sharpened shovel head, chopping edge, and pry functionality in one tool.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_kf2/w_crovel.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_fubar.mdl"
SWEP.WorldModelExchange = "models/weapons/tfa_kf2/w_crovel.mdl"
SWEP.ViewModel = ""
SWEP.weight = 3.15

SWEP.SuicidePos = Vector(9, 12, 18)
SWEP.SuicideAng = Angle(60, -30, 0)
SWEP.SuicideCutVec = Vector(1, 5, 1)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "player/flesh/flesh_bullet_impact_03.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = false
SWEP.SuicideHoldType = "slam"

SWEP.NoHolster = true

SWEP.HoldType = "camera"

SWEP.DamageType = DMG_SLASH

SWEP.HoldPos = Vector(-11, 0, 0)

SWEP.AttackTime = 0.65
SWEP.AnimTime1 = 2
SWEP.WaitTime1 = 1.4
SWEP.ViewPunch1 = Angle(1, 2, 0)

SWEP.Attack2Time = 0.2
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.8

SWEP.basebone = 94

SWEP.weaponPos = Vector(0, 0, -15)
SWEP.weaponAng = Angle(0, 0, 0)

SWEP.DamageType = DMG_CLUB
SWEP.DamagePrimary = 55
SWEP.DamageSecondary = 18
SWEP.ThroatCutChance = 0.1

SWEP.PenetrationPrimary = 4
SWEP.PenetrationSecondary = 6

SWEP.MaxPenLen = 4

SWEP.PenetrationSizePrimary = 3
SWEP.PenetrationSizeSecondary = 1.25

SWEP.StaminaPrimary = 33
SWEP.StaminaSecondary = 25

SWEP.AttackLen1 = 65
SWEP.AttackLen2 = 45

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

if CLIENT then
    SWEP.WepSelectIcon = Material("vgui/crovel.png")
    SWEP.IconOverride = "entities/zcity/weapon_hg_crovel.png"
    SWEP.BounceWeaponIcon = false
end

SWEP.setlh = true
SWEP.setrh = true

SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.0
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 1.85
SWEP.HeavyAttackDelay = 0.4
SWEP.HeavyAttackTimeLength = 0.14
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -40
SWEP.HeavyAttackRads = 75

SWEP.CanHeavyAttack = true
SWEP.HeavyAttackStamina = 32
SWEP.HeavyChargeHoldPos = Vector(9, -2, -4)

SWEP.BreakBoneMul = 0.55
SWEP.PainMultiplier = 0.9

SWEP.AttackHit = "Canister.ImpactHard"
SWEP.Attack2Hit = "Canister.ImpactHard"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "snd_jack_hmcd_axehit.wav"
SWEP.DeploySnd = "physics/metal/metal_grenade_impact_soft2.wav"

if SERVER then
    util.PrecacheSound("shovelhit.mp3")
    util.PrecacheSound("heavyshovel/hit1.mp3")
    util.PrecacheSound("heavyshovel/hit2.mp3")
    util.PrecacheSound("heavyshovel/hit3.mp3")
end

function SWEP:CanSecondaryAttack()
    self.DamageType = DMG_SLASH
    self.AttackHit = "Canister.ImpactHard"
    self.Attack2Hit = "Canister.ImpactHard"
    return true
end

function SWEP:CanPrimaryAttack()
    self.DamageType = DMG_CLUB
    self.AttackHit = "Concrete.ImpactHard"
    self.Attack2Hit = "Concrete.ImpactHard"
    return true
end

SWEP.AttackTimeLength = 0.10
SWEP.Attack2TimeLength = 0.01

SWEP.AttackRads = 65
SWEP.AttackRads2 = 0

SWEP.SwingAng = -15
SWEP.SwingAng2 = 0
SWEP.BlockTier = 3

SWEP.MinSensivity = 0.6

function SWEP:PrimaryAttackAdd(ent, trace)
    if SERVER and IsValid(ent) and self:IsEntSoft(ent) then
        self:GetOwner():EmitSound("shovelhit.mp3", 50, math.random(95, 115))
        self:GetOwner():EmitSound("heavyshovel/hit" .. math.random(1,3) .. ".mp3", 50, math.random(95, 115))
    end
end
