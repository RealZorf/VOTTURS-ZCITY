if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.ChopPower = 0.85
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
SWEP.PrintName = "Hatchet"
SWEP.Instructions = "A single-handed striking tool with a sharp blade on one side used to cut and split wood, and a hammerhead on the other side.\n\nLMB to attack.\nRMB to block.\nRMB + LMB to throw.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.HoldType = "melee"

SWEP.SuicidePos = Vector(28, 6, -31)
SWEP.SuicideAng = Angle(-70, -180, 90)
SWEP.SuicideCutVec = Vector(3, -6, 3)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "player/flesh/flesh_bullet_impact_03.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.Weight = 0
SWEP.weight = 1

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_hatchet.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_hatchet.mdl"
SWEP.WorldModelExchange = "models/weapons/tfa_nmrih/w_me_hatchet.mdl"
SWEP.DontChangeDropped = true
SWEP.ViewModel = ""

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

SWEP.weaponPos = Vector(-0.07, 0, -1.9)
SWEP.weaponAng = Angle(0.6, -69, -1.6)

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Attack_Quick",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/wep_jack_hmcd_hatchet")
	SWEP.IconOverride = "entities/zcity/weapon_hatchet.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false
SWEP.NoReverse = true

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

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 24
SWEP.DamageSecondary = 11
SWEP.ThroatCutChance = 0.15

SWEP.PenetrationPrimary = 3
SWEP.PenetrationSecondary = 2

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 2
SWEP.PenetrationSizeSecondary = 3

SWEP.StaminaPrimary = 31
SWEP.StaminaSecondary = 10

SWEP.AttackLen1 = 55
SWEP.AttackLen2 = 30

SWEP.BlockTier = 3
SWEP.MeleeMaterial = "wood"
SWEP.BlockImpactSound = "physics/wood/wood_plank_impact_hard1.wav"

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
    ent.WorldModel = self.WorldModelExchange or self.WorldModel

    local ply = self:GetOwner()

    ent:SetPos(select(1, hg.eye(ply,60,hg.GetCurrentCharacter(ply))) - ply:GetAimVector() * 2)
    ent:SetAngles(ply:EyeAngles())
    ent:SetOwner(self:GetOwner())
    ent:Spawn()
    ent.localshit = Vector(4,6,0)
    ent.wep = self:GetClass()
    ent.owner = ply
    ent.damage = 30
    ent.wallLodgeChance = 0.15

    local phys = ent:GetPhysicsObject()

    if IsValid(phys) then
        phys:SetVelocity(ply:GetAimVector() * ent.MaxSpeed)
        phys:AddAngleVelocity(Vector(0,ent.MaxSpeed,0) )
    end

    ply:SelectWeapon("weapon_hands_sh")
    ply:ViewPunch(Angle(0, 0, -8))

    self:Remove()

    return true
end

SWEP.NoHolster = true

function SWEP:PrimaryAttackAdd(ent)
    if hgIsDoor(ent) and math.random(6) > 3 then
        hgBlastThatDoor(ent,self:GetOwner():GetAimVector() * 50 + self:GetOwner():GetVelocity())
    end
end

SWEP.AttackTimeLength = 0.12
SWEP.Attack2TimeLength = 0.01

SWEP.AttackRads = 75
SWEP.AttackRads2 = 0

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.MinSensivity = 0.55
