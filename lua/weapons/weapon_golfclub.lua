if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "Golf Club"
SWEP.Instructions = "A golf club is a precision tool designed to drive balls across the green, combining balance, leverage, and a solid swing.\n\nLMB to attack.\nRMB to block.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_l4d_mw2019/melee/w_golfclub.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_l4d_mw2019/melee/c_golfclub.mdl"
SWEP.DontChangeDropped = false
SWEP.ViewModel = ""
SWEP.modelscale = 1

SWEP.Weight = 0
SWEP.weight = 2

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/tfa_mw2019_golf_club")
	SWEP.IconOverride = "entities/zcity/weapon_golfclub.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.HoldType = "camera"

SWEP.DamageType = DMG_CLUB
SWEP.DamagePrimary = 30
SWEP.DamageSecondary = 15

SWEP.PenetrationPrimary = 2.5
SWEP.PenetrationSecondary = 1.5

SWEP.MaxPenLen = 2

SWEP.PenetrationSizePrimary = 2
SWEP.PenetrationSizeSecondary = 1

SWEP.StaminaPrimary = 26
SWEP.StaminaSecondary = 7

SWEP.HoldPos = Vector(-7,0,0)

SWEP.AttackTime = 0.5
SWEP.AnimTime1 = 1.5
SWEP.WaitTime1 = 0.95
SWEP.AttackLen1 = 65
SWEP.ViewPunch1 = Angle(2,4,0)

SWEP.BlockTier = 3

SWEP.Attack2Time = 0.3
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.8
SWEP.AttackLen2 = 40

SWEP.basebone = 94

SWEP.weaponPos = Vector(0,0,0)
SWEP.weaponAng = Angle(0,0,0)

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "deploy",
    ["attack"] = "swing_e_w",
    ["attack2"] = "secondary_swing",
}

SWEP.setlh = true
SWEP.setrh = true
SWEP.TwoHanded = true

SWEP.AnimList["Attack_Charge_Begin"] = "idle"
SWEP.AnimList["Attack_Charge_Idle"] = "idle"
SWEP.AnimList["Attack_Charge_End"] = SWEP.AnimList["attack"]

SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.0
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 2
SWEP.HeavyAttackDelay = 0.38
SWEP.HeavyAttackTimeLength = 0.16
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -50
SWEP.HeavyAttackRads = 75
SWEP.HeavyChargeHoldPos = Vector(-6, 1, -10)
SWEP.HeavyChargeHoldAng = Angle(-80, 0, 0)

SWEP.CanHeavyAttack = true
SWEP.HeavyAttackDamageType = DMG_CLUB

SWEP.AttackHit = "weapons/tfa_l4d_mw2019/golf_club/wpn_golf_club_impact_world1.wav"
SWEP.Attack2Hit = "weapons/tfa_l4d_mw2019/golf_club/wpn_golf_club_impact_world2.wav"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "weapons/tfa_l4d_mw2019/golf_club/golf_club_deploy_1.wav"

function SWEP:CanPrimaryAttack()
    self.GolfFleshSound = "weapons/tfa_l4d_mw2019/golf_club/wpn_golf_club_melee_0"..math.random(1,2)..".wav"
    return true
end

function SWEP:PrimaryAttackAdd(ent, trace)
    if SERVER and self:IsEntSoft(trace.Entity) and self.GolfFleshSound then
        local owner = self:GetOwner()
        if IsValid(owner) then

            local currentTime = CurTime()
            if not self.LastFleshSoundTime or (currentTime - self.LastFleshSoundTime) > 0.15 then
                self.LastFleshSoundTime = currentTime

                owner:EmitSound(self.GolfFleshSound, 50, math.random(95, 110))
            end
        end
    end
end

SWEP.NoHolster = true

SWEP.BreakBoneMul = 0.5
SWEP.PainMultiplier = 0.7

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.001

SWEP.AttackRads = 90
SWEP.AttackRads2 = 5

SWEP.SwingAng = -30
SWEP.SwingAng2 = 0

SWEP.MinSensivity = 0.6
