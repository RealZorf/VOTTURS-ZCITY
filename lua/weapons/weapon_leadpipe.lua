if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "Lead Pipe"
SWEP.Instructions = "Part of a lead pipe, you could beat someone up with it, good stuff for a riot.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_pipe_lead.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_pipe_lead.mdl"
SWEP.WorldModelExchange = false
SWEP.ViewModel = ""

SWEP.bloodID = 3

SWEP.HoldType = "melee"
SWEP.weight = 1.5

SWEP.HoldPos = Vector(-13,0,0)
SWEP.HoldAng = Angle(0,0,0)

SWEP.AttackTime = 0.58
SWEP.AnimTime1 = 1.6
SWEP.WaitTime1 = 1.2
SWEP.ViewPunch1 = Angle(1,2,0)

SWEP.Attack2Time = 0.34
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.8

SWEP.basebone = 94

SWEP.weaponPos = Vector(0,0,0)
SWEP.weaponAng = Angle(0,0,0)

SWEP.CanHeavyAttack = true
SWEP.HeavyAttackDamageType = DMG_CLUB
SWEP.NeckBreakChance = 0.01
SWEP.NoReverse = true

SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.7
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 1.85
SWEP.HeavyAttackDelay = 0.36
SWEP.HeavyAttackTimeLength = 0.18
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -85
SWEP.HeavyAttackRads = 95
SWEP.HeavyChargeHoldPos = Vector(5,1,1)

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/tfa_nmrih_lpipe")
	SWEP.IconOverride = "entities/zcity/weapon_leadpipe.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false

SWEP.AttackHit = "Canister.ImpactHard"
SWEP.Attack2Hit = "Canister.ImpactHard"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/wood/wood_plank_impact_soft2.wav"
SWEP.HitFleshPlus = "leadpipe/hit1.ogg"
SWEP.HitFleshExtraPitch = {110, 115}
SWEP.SwingSound = "baseballbat/swing.ogg"
SWEP.SwingSoundPitch = {120, 130}
SWEP.HitFleshExtra = {
    "leadpipe/hit1.ogg",
}

SWEP.DamageType = DMG_CLUB
SWEP.DamagePrimary = 22
SWEP.DamageSecondary = 9

SWEP.PenetrationPrimary = 2
SWEP.PenetrationSecondary = 3

SWEP.MaxPenLen = 3

SWEP.PenetrationSizePrimary = 2
SWEP.PenetrationSizeSecondary = 2

SWEP.StaminaPrimary = 26
SWEP.StaminaSecondary = 15
SWEP.HeavyAttackStamina = 24

SWEP.AttackLen1 = 52
SWEP.AttackLen2 = 30

SWEP.NoHolster = true

SWEP.AttackTimeLength = 0.155
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 85
SWEP.AttackRads2 = 0

SWEP.SwingAng = 180
SWEP.SwingAng2 = 0

SWEP.MinSensivity = 0.5

SWEP.BlockTier = 3
SWEP.MeleeMaterial = "metal"
SWEP.BlockImpactSound = "physics/metal/metal_solid_impact_bullet1.wav"

function SWEP:ThinkAdd()
    self.setlh = self:GetChargeState() ~= 0
end
