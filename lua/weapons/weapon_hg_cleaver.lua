if SERVER then AddCSLuaFile() end

SWEP.Base = "weapon_melee"
SWEP.ThroatCutChance = 0.3
SWEP.ChopPower = 0.6
SWEP.CanHeavyAttack = true
SWEP.HeavyChargeHoldPos = Vector(11, 8, -7)
SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.HeavyAttackMaxChargeTime = 1.5
SWEP.HeavyAttackStamina = 20
SWEP.HeavyAttackDamageMul = 2.8
SWEP.HeavyAttackWaitTime = 1.4
SWEP.HeavyAttackAnimTimeBegin = 0.65
SWEP.HeavyAttackRads = 85
SWEP.HeavyAttackSwingAng = -75
SWEP.HeavyAttackTimeLength = 0.13
SWEP.HeavyAttackDelay = 0.34
SWEP.HeavyAttackAnimTimeEnd = 1.5
SWEP.PrintName = "Cleaver"
SWEP.Instructions = "A brutal meat cleaver perfect for close-quarters combat. Sharp, Light, and ready to make a mess.\n\nLMB to slash.\nRMB to shove (blunt).\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_cleaver.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_cleaver.mdl"
SWEP.WorldModelExchange = false
SWEP.ViewModel = ""

SWEP.bloodID = 3
SWEP.HoldType = "slam"
SWEP.weight = 1.0

SWEP.HoldPos = Vector(-11, 0, 0)
SWEP.HoldAng = Angle(0, 0, 0)

SWEP.SuicidePos = Vector(30, 5, -25)
SWEP.SuicideAng = Angle(-70, -180, 90)
SWEP.SuicideCutVec = Vector(3, -6, 3)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "player/flesh/flesh_bullet_impact_03.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.AttackTime = 0.25
SWEP.AnimTime1 = 1.1
SWEP.WaitTime1 = 0.9
SWEP.ViewPunch1 = Angle(1, 2, 0)
SWEP.BlockTier = 2

SWEP.Attack2Time = 0.15
SWEP.AnimTime2 = 0.7
SWEP.WaitTime2 = 0.8

SWEP.basebone = 94

SWEP.weaponPos = Vector(0, 0, 0)
SWEP.weaponAng = Angle(0, 0, 0)

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

if CLIENT then
    SWEP.WepSelectIcon = Material("vgui/hud/tfa_nmrih_cleaver.png")
    SWEP.IconOverride = "entities/zcity/weapon_hg_cleaver.png"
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

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 20
SWEP.DamageSecondary = 1

SWEP.PenetrationPrimary = 4
SWEP.PenetrationSecondary = 1

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 1.5
SWEP.PenetrationSizeSecondary = 0

SWEP.StaminaPrimary = 17
SWEP.StaminaSecondary = 12

SWEP.AttackLen1 = 50
SWEP.AttackLen2 = 35

SWEP.NoHolster = true

function SWEP:CanSecondaryAttack()
    self.DamageType = DMG_CLUB
    self.AttackHit = "physics/flesh/flesh_impact_hard"..math.random(1,6)..".wav"
    self.Attack2Hit = "physics/flesh/flesh_impact_hard"..math.random(1,6)..".wav"
    self.Attack2HitFlesh = "physics/flesh/flesh_impact_hard"..math.random(1,6)..".wav"
    self.setlh = true
    self.HoldType = "duel"
    timer.Simple(0.5, function()
        if IsValid(self) then
            self.setlh = false
            self.HoldType = "slam"
        end
    end)
    return true
end

function SWEP:CanPrimaryAttack()
    self.DamageType = DMG_SLASH
    self.AttackHit = "snd_jack_hmcd_knifehit.wav"
    self.Attack2Hit = "snd_jack_hmcd_knifehit.wav"
    self.AttackHitFlesh = "cleaver/hit"..math.random(3)..".mp3"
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

function SWEP:SecondaryAttackAdd(ent, trace)
    if trace.Entity:IsPlayer() or trace.Entity:IsNPC() then
        trace.Entity:SetVelocity(trace.Normal * 70 * (trace.Entity:IsNPC() and 35 or 5))
    end
    local phys = trace.Entity:GetPhysicsObjectNum(trace.PhysicsBone or 0)
    if IsValid(phys) then
        phys:ApplyForceOffset(trace.Normal * 42 * 100, trace.HitPos)
    end
end

SWEP.MinSensivity = 0.25
