if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "Drill"
SWEP.Instructions = "A Drill is a tool that is used to dismantle/destroy certain objects, anything with a bolt. Can dismantle doors.\n\nLMB to attack.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/props_junk/drill.mdl"
SWEP.WorldModelReal = "models/zac/c_kitchenknife.mdl"
SWEP.WorldModelExchange = "models/props_junk/drill.mdl"

SWEP.SuicidePos = Vector(-9, 1, -15)
SWEP.SuicideAng = Angle(-40, 0, 0)
SWEP.SuicideCutVec = Vector(-1, 1, 8)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 1.5
SWEP.CanSuicide = true
SWEP.SuicideSound = "DrillHit.wav"
SWEP.SuicideNoLH = true

SWEP.basebone = 39

SWEP.weaponPos = Vector(0,0,-3)
SWEP.weaponAng = Angle(25,95,180)
SWEP.modelscale = 0.75

SWEP.BreakBoneMul = 1.6

SWEP.AttackTime = 0.6
SWEP.AnimTime1 = 2.1
SWEP.WaitTime1 = 1.2
SWEP.AttackLen1 = 45
SWEP.ViewPunch1 = Angle(1,1,0)

SWEP.Attack2Time = 0.25
SWEP.AnimTime2 = 0.85
SWEP.WaitTime2 = 1
SWEP.AttackLen2 = 30

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "draw",
    ["attack"] = "attack_stab",
    ["attack2"] = "attack",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/drill.png")
	SWEP.IconOverride = "entities/zcity/weapon_drill.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true

SWEP.HoldType = "melee"

SWEP.DeploySnd = ""

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 35
SWEP.DamageSecondary = 12

SWEP.PenetrationPrimary = 20
SWEP.PenetrationSecondary = 3
SWEP.BleedMultiplier = 1.5

SWEP.MaxPenLen = 3

SWEP.PainMultiplier = 1

SWEP.PenetrationSizePrimary = 4
SWEP.PenetrationSizeSecondary = 1

SWEP.StaminaPrimary = 20
SWEP.StaminaSecondary = 13

SWEP.AttackLen1 = 42
SWEP.AttackLen2 = 35

SWEP.DoorBreakHitsRequired = 3

SWEP.DoorBreakHitCooldown = 0.4

SWEP.BlockTier = 2

function SWEP:CanPrimaryAttack()
    self.DamageType = DMG_SLASH
    self.SwingSound = "drill.mp3"
    return true
end

function SWEP:CanSecondaryAttack()
    self.DamageType = DMG_CLUB
	self.SwingSound = ""
    self.AttackHit = "Canister.ImpactHard"
    self.Attack2Hit = "Canister.ImpactHard"
    return true
end

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 80
SWEP.AttackRads2 = 55

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.AttackHit = "Canister.ImpactHard"
SWEP.Attack2Hit = "Canister.ImpactHard"
SWEP.AttackHitFlesh = "snd_jack_hmcd_knifestab.wav"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/metal/metal_grenade_impact_soft2.wav"
SWEP.SwingSound = "drill.mp3"

SWEP.MultiDmg1 = true
SWEP.MultiDmg2 = false

SWEP.AnimList["Attack_Charge_Begin"] = "idle"
SWEP.AnimList["Attack_Charge_Idle"] = "idle"
SWEP.AnimList["Attack_Charge_End"] = SWEP.AnimList["attack"]

SWEP.CanHeavyAttack = true
SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.NeckBreakChance = 0.01
SWEP.NoReverse = true

SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.7
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 1
SWEP.HeavyAttackAnimTimeEnd = 1.4
SWEP.HeavyAttackDelay = 0.26
SWEP.HeavyAttackTimeLength = 0.1
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackSwingAng = -90
SWEP.HeavyAttackRads = 15
SWEP.HeavyChargeHoldPos = Vector(10, -2, 16)
SWEP.HeavyChargeHoldAng = Angle(60, 0, 0)

function SWEP:PrimaryAttackAdd(ent, trace)
    if SERVER then
        local owner = self:GetOwner()

        if not (IsValid(ent) and hgIsDoor(ent)) and IsValid(owner) then
            owner:EmitSound("DrillHit.wav", 45, math.random(135, 145))
        end

        if IsValid(ent) and hgIsDoor(ent) and IsValid(owner) then
            local now = CurTime()
            local cd = self.DoorBreakHitCooldown or 0.4
            if (ent._drillLastHitTime or 0) + cd <= now then
                ent._drillLastHitTime = now
                ent._drillHitCount = (ent._drillHitCount or 0) + 1

                if ent._drillHitCount >= (self.DoorBreakHitsRequired or 3) then
                    hgBlastThatDoor(ent, owner:GetAimVector() * 50 + owner:GetVelocity())
                    ent._drillHitCount = 0
                    sound.Play("BreakDoor.wav", ent:GetPos(), 90, 135, 1)
                end
            end
        end
    end
end
