if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.BlockImpactSound = "physics/wood/wood_plank_impact_hard1.wav"
SWEP.MeleeMaterial = "wood"
SWEP.ChopPower = 0.8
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
SWEP.PrintName = "Old Hatchet"
SWEP.Instructions = "An old stylish hatchet, taken from the streets of CHS (City Hall of Smalltown). Seen very bright days.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Damage = 25
SWEP.HoldType = "melee"

SWEP.Weight = 0
SWEP.weight = 1

SWEP.WorldModel = "models/pwb/weapons/w_tomahawk_thrown.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_hatchet.mdl"
SWEP.WorldModelExchange = "models/eu_homicide/w_hatchet.mdl"
SWEP.ViewModel = ""

SWEP.SuicidePos = Vector(28, 6, -31)
SWEP.SuicideAng = Angle(-70, -180, 90)
SWEP.SuicideCutVec = Vector(3, -6, 3)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "player/flesh/flesh_bullet_impact_03.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.HoldPos = Vector(-12,0,0)

SWEP.AttackTime = 0.26
SWEP.AnimTime1 = 1.1
SWEP.WaitTime1 = 0.85
SWEP.ViewPunch1 = Angle(1,1,0)

SWEP.Attack2Time = 0.3
SWEP.AnimTime2 = 0.7
SWEP.WaitTime2 = 0.7

SWEP.basebone = 94

SWEP.weaponPos = Vector(-0.19, 0.03, -2)
SWEP.weaponAng = Angle(-1.7, -66, -92.6)

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Attack_Quick",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/homichet.png")
	SWEP.IconOverride = "entities/zcity/weapon_hatchethmcd.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true
SWEP.AnimAlwaysBack = true
SWEP.BlockTier = 2

SWEP.AttackHit = "Canister.ImpactHard"
SWEP.Attack2Hit = "Canister.ImpactHard"
SWEP.AttackHitFlesh = "snd_jack_hmcd_axehit.wav"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/metal/metal_solid_impact_soft1.wav"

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

if SERVER then
    function SWEP:CustomAttack2()
        local ent = ents.Create("ent_throwable")
        ent.WorldModel = "models/eu_homicide/w_hatchet.mdl"
        local ply = self:GetOwner()
        ent:SetPos(select(1, hg.eye(ply,60,hg.GetCurrentCharacter(ply))) - ply:GetAimVector() * 2)
        ent:SetAngles(ply:EyeAngles() + Angle(0,0,90))
        ent:Spawn()
        ent.wep = self:GetClass()
        ent.owner = ply
        ent.localshit = Vector(4,6,0)
        ent.damage = 30
        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(ply:GetAimVector() * ent.MaxSpeed)
            phys:AddAngleVelocity(Vector(0,0,-ent.MaxSpeed) )
        end
        ply:EmitSound("weapons/slam/throw.wav",50,math.random(95,105))
        ply:SelectWeapon("weapon_hands_sh")
        self:Remove()
        return true
    end
end

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 30
SWEP.DamageSecondary = 9
SWEP.ThroatCutChance = 0.1

SWEP.PenetrationPrimary = 7
SWEP.PenetrationSecondary = 3

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 2
SWEP.PenetrationSizeSecondary = 3

SWEP.StaminaPrimary = 18
SWEP.StaminaSecondary = 21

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
