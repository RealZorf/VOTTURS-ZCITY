if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.BlockImpactSound = "physics/wood/wood_plank_impact_hard1.wav"
SWEP.MeleeMaterial = "wood"
SWEP.PrintName = "Skateboard"
SWEP.Instructions = "A Skateboard with BAKER design, quite slick and good for smashing heads in.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Weight = 0
SWEP.weight = 1.75
SWEP.WorldModel = "models/skateboard5pack/baker_board.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_tool_extinguisher.mdl"
SWEP.WorldModelExchange =  "models/skateboard5pack/baker_board.mdl"
SWEP.ViewModel = ""

SWEP.HoldType = "camera"

SWEP.DamageType = DMG_SLASH

SWEP.HoldPos = Vector(-15,1,2)

SWEP.AttackTime = 0.27
SWEP.AnimTime1 = 1.3
SWEP.WaitTime1 = 1
SWEP.ViewPunch1 = Angle(1,2,0)

SWEP.Attack2Time = 0.25
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.8

SWEP.basebone = 93

SWEP.weaponPos = Vector(0,0,0)
SWEP.weaponAng = Angle(65,0,-15)
SWEP.modelscale = 0.63

SWEP.DamageType = DMG_CLUB
SWEP.DamagePrimary = 20
SWEP.DamageSecondary = 15

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 2

SWEP.MaxPenLen = 5

SWEP.PenetrationSizePrimary = 3
SWEP.PenetrationSizeSecondary = 1.25

SWEP.StaminaPrimary = 20
SWEP.StaminaSecondary = 15

SWEP.AttackLen1 = 65
SWEP.AttackLen2 = 30

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Attack_Quick",
    ["holster"] = "Draw",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/skateboard.png")
	SWEP.IconOverride = "entities/zcity/weapon_hg_skateboard.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = true
SWEP.setrh = true

SWEP.AttackHit = "physics/wood/wood_plank_impact_hard1.wav"
SWEP.Attack2Hit = "physics/wood/wood_plank_impact_hard1.wav"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/metal/metal_grenade_impact_soft1.wav"

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.01

SWEP.BlockTier = 2
SWEP.AttackRads = 60
SWEP.AttackRads2 = 0

SWEP.BreakBoneMul = 0.65
SWEP.PainMultiplier = 0.8

SWEP.SwingAng = -30
SWEP.SwingAng2 = 0

SWEP.holsteredBone = "ValveBiped.Bip01_Pelvis"
SWEP.holsteredPos = Vector(-1.1, -9, -5.3)
SWEP.holsteredAng = Angle(195, 75, 230)

SWEP.HeavyAttackDamageMul = 1.7
SWEP.HeavyAttackWaitTime = 1.5
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 2
SWEP.HeavyAttackDelay = 0.13
SWEP.HeavyAttackTimeLength = 0.15
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -40
SWEP.HeavyAttackRads = 80
SWEP.HeavyAttackStamina = 33
SWEP.HeavyChargeHoldPos = Vector(6, 5, 1)

SWEP.CanHeavyAttack = true
SWEP.HeavyAttackDamageType = DMG_CLUB

function SWEP:CanSecondaryAttack()
    self.DamageType = DMG_CLUB
    return true
end

SWEP.NoHolster = true
SWEP.MinSensivity = 0.75
