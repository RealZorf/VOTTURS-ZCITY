if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PryDoors = true
SWEP.PrintName = "Crowbar"
SWEP.Instructions = "The Crowbar is a two-handed tool which can be used as a melee weapon. It is also an iconic signature weapon of Gordon Freeman. Can break down doors.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_crowbar.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_fubar.mdl"
SWEP.WorldModelExchange = "models/weapons/tfa_nmrih/w_me_crowbar.mdl"
SWEP.ViewModel = ""
SWEP.weight = 1.5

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

SWEP.HoldType = "revolver"

SWEP.DamageType = DMG_SLASH

SWEP.HoldPos = Vector(-11, 0, 0)
SWEP.HoldAng = Angle()

SWEP.AttackTime = 0.5
SWEP.AnimTime1 = 1.65
SWEP.WaitTime1 = 1.7
SWEP.ViewPunch1 = Angle(1, 2, 0)
SWEP.weight = 4.5

SWEP.Attack2Time = 0.4
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 1

SWEP.basebone = 94

SWEP.weaponPos = Vector(0, 0, -17.9)
SWEP.weaponAng = Angle(0, -90, 0)

SWEP.DamageType = DMG_CLUB
SWEP.DamagePrimary = 30
SWEP.NeckBreakChance = 0.02
SWEP.DamageSecondary = 11

SWEP.PenetrationPrimary = 4
SWEP.PenetrationSecondary = 3

SWEP.MaxPenLen = 4

SWEP.PenetrationSizePrimary = 3
SWEP.PenetrationSizeSecondary = 1.25

SWEP.StaminaPrimary = 29
SWEP.StaminaSecondary = 24
SWEP.HeavyAttackStamina = 24

SWEP.AttackLen1 = 60
SWEP.AttackLen2 = 45

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

if CLIENT then
    SWEP.WepSelectIcon = Material("vgui/hud/tfa_nmrih_crowbar")
    SWEP.IconOverride = "entities/zcity/weapon_hg_crowbar.png"
    SWEP.BounceWeaponIcon = false
end

SWEP.setlh = true
SWEP.setrh = true
SWEP.TwoHanded = true

SWEP.AttackHit = "Canister.ImpactHard"
SWEP.Attack2Hit = "Canister.ImpactHard"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "snd_jack_hmcd_axehit.wav"
SWEP.DeploySnd = "physics/metal/metal_grenade_impact_soft2.wav"
SWEP.HitFleshExtra = {
    "shovelcrowbarshared/shovelhit1.ogg",
    "shovelcrowbarshared/shovelhit2.ogg",
}
SWEP.HitFleshExtraPitch = 85
SWEP.SwingSound = "baseballbat/swing.ogg"
SWEP.SwingSoundPitch = {115, 125}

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

SWEP.HeavyAttackDamageType = DMG_CLUB
SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.0
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 1.85
SWEP.HeavyAttackDelay = 0.4
SWEP.HeavyAttackTimeLength = 0.14
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -72
SWEP.HeavyAttackRads = 70

SWEP.CanHeavyAttack = true
SWEP.HeavyChargeHoldPos = Vector(9, -1, -2)

SWEP.BlockTier = 3
SWEP.MeleeMaterial = "metal"
SWEP.BlockImpactSound = "physics/metal/metal_solid_impact_bullet1.wav"

function SWEP:PrimaryAttackAdd(ent)
    if hgIsDoor(ent) and math.random(10) > 8 then
        hgBlastThatDoor(ent,self:GetOwner():GetAimVector() * 30 + self:GetOwner():GetVelocity())
    end
end

SWEP.MinSensivity = 0.6
