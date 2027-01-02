if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.ChopPower = 0.75
SWEP.CanHeavyAttack = true
SWEP.HeavyAttackDamageType = DMG_SLASH
SWEP.HeavyAttackMaxChargeTime = 1.5
SWEP.HeavyAttackStamina = 22
SWEP.HeavyAttackDamageMul = 2
SWEP.HeavyAttackWaitTime = 1.4
SWEP.HeavyAttackAnimTimeBegin = 0.7
SWEP.HeavyAttackRads = 80
SWEP.HeavyAttackSwingAng = -65
SWEP.HeavyAttackTimeLength = 0.16
SWEP.HeavyAttackDelay = 0.15
SWEP.HeavyAttackAnimTimeEnd = 1.4
SWEP.PrintName = "Tomahawk"
SWEP.Instructions = "A single-handed striking tool designed to be used as a melee weapon by military personnel or as a hunting tool. Can break down doors.\n\nLMB to attack.\nRMB to block.\nRMB + LMB to throw.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Damage = 25
SWEP.HoldType = "melee"

SWEP.Weight = 0
SWEP.weight = 1.5

SWEP.WorldModel = "models/pwb/weapons/w_tomahawk_thrown.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_hatchet.mdl"
SWEP.WorldModelExchange = "models/pwb/weapons/w_tomahawk_thrown.mdl"
SWEP.ViewModel = ""

SWEP.SuicidePos = Vector(-12, -4, -8)
SWEP.SuicideAng = Angle(-0, 30, -50)
SWEP.SuicideCutVec = Vector(-2, -6, 2)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "player/flesh/flesh_bullet_impact_03.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.HoldPos = Vector(-12,0,0)
SWEP.HoldAng = Angle(0,0,0)

SWEP.AttackTime = 0.6
SWEP.AnimTime1 = 1.85
SWEP.WaitTime1 = 1.2
SWEP.AttackLen1 = 45
SWEP.ViewPunch1 = Angle(1,1,0)

SWEP.Attack2Time = 0.6
SWEP.AnimTime2 = 1.85
SWEP.WaitTime2 = 1
SWEP.AttackLen2 = 30

SWEP.basebone = 94

SWEP.weaponPos = Vector(0,0,-2)
SWEP.weaponAng = Angle(0, -69, 90)

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Attack_Quick",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("pwb/sprites/tomahawk")
	SWEP.IconOverride = "entities/zcity/weapon_tomahawk.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false

SWEP.AttackHit = "Canister.ImpactHard"
SWEP.Attack2Hit = "Canister.ImpactHard"
SWEP.AttackHitFlesh = "snd_jack_hmcd_axehit.wav"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/metal/metal_solid_impact_soft1.wav"
SWEP.SwingSound = "baseballbat/swing.ogg"
SWEP.HitFleshExtra = {
    "hatchet/hatchethit1.ogg",
    "hatchet/hatchethit2.ogg",
    "hatchet/hatchethit3.ogg",

}
SWEP.HitFleshExtraPitch = 105
SWEP.SwingSoundPitch = {115, 120}

SWEP.BlockTier = 2
SWEP.MeleeMaterial = "metal"
SWEP.BlockImpactSound = "physics/metal/metal_solid_impact_bullet1.wav"

function SWEP:CanPrimaryAttack()
    self.DamageType = DMG_SLASH
    self.AttackHit = "Canister.ImpactHard"
    self.Attack2Hit = "Canister.ImpactHard"
    return true
end

function SWEP:CanSecondaryAttack()
    self.DamageType = DMG_CLUB
    self.AttackHit = "Concrete.ImpactHard"
    self.Attack2Hit = "Concrete.ImpactHard"
    return true
end

function SWEP:CustomAttack2()
    local ent = ents.Create("ent_throwable")
    ent.WorldModel = "models/pwb/weapons/w_tomahawk_thrown.mdl"

    local ply = self:GetOwner()

    ent:SetPos(select(1, hg.eye(ply,60,hg.GetCurrentCharacter(ply))) - ply:GetAimVector() * 2)
    ent:SetAngles(ply:EyeAngles() + Angle(0,0,90))
    ent:Spawn()

    ent.wep = self:GetClass()
    ent.owner = ply
    ent.localshit = Vector(4,6,0)
    ent.damage = 25

    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(ply:GetAimVector() * ent.MaxSpeed)
        phys:AddAngleVelocity(Vector(0,0,-ent.MaxSpeed) )
    end

    ply:SelectWeapon("weapon_hands_sh")

    self:Remove()
    return true
end

function SWEP:PrimaryAttackAdd(ent)
    if hgIsDoor(ent) and math.random(6) > 3 then
        hgBlastThatDoor(ent, self:GetOwner():GetAimVector() * 50 + self:GetOwner():GetVelocity())
    end
end

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 28
SWEP.DamageSecondary = 9
SWEP.ThroatCutChance = 0.15

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 3

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 2
SWEP.PenetrationSizeSecondary = 3

SWEP.StaminaPrimary = 24
SWEP.StaminaSecondary = 20

SWEP.AttackLen1 = 40
SWEP.AttackLen2 = 30

SWEP.NoHolster = true

SWEP.AttackTimeLength = 0.155
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 85
SWEP.AttackRads2 = 0

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.MinSensivity = 0.4
