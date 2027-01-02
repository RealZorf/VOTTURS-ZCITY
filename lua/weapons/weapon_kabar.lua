if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.StabModes = true
SWEP.ThroatCutChance = 0.4
SWEP.PrintName = "KA-BAR"
SWEP.Instructions = "They wont last long."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = true

SWEP.WorldModel = "models/weapons/tfa_ins2/w_marinebayonet.mdl"
SWEP.WorldModelReal = "models/weapons/gleb/c_knife_t.mdl"
SWEP.WorldModelExchange = "models/weapons/tfa_ins2/w_marinebayonet.mdl"
SWEP.DontChangeDropped = true
SWEP.modelscale = 0.85
SWEP.modelscale2 = 1

SWEP.BleedMultiplier = 1.5
SWEP.PainMultiplier = 3

SWEP.DamagePrimary = 300
SWEP.DamageSecondary = 55

SWEP.AttackTime = 0.95
SWEP.AnimTime1 = 3
SWEP.WaitTime1 = 1.8
SWEP.AttackLen1 = 65

SWEP.Attack2Time = 0.45
SWEP.AnimTime2 = 1.5
SWEP.WaitTime2 = 1
SWEP.AttackLen2 = 40

SWEP.setlh = true
SWEP.setrh = true

SWEP.basebone =76

SWEP.weaponPos = Vector(-2,0,0)
SWEP.weaponAng = Angle(0,0,100)

SWEP.HoldType = "knife"

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/tfa_ins2_kabar")
	SWEP.IconOverride = "entities/zcity/weapon_kabar.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.BreakBoneMul = 1
SWEP.ImmobilizationMul = 1

SWEP.HoldPos = Vector(-4.3,0,-4.1)
SWEP.HoldAng = Angle(-15,0,0)

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "draw",
    ["attack"] = "stab",
    ["attack2"] = "midslash1",
}

SWEP.Attack2HitFlesh = "hit_flesh7.wav"
SWEP.BlockTier = 2

function SWEP:Initialize()
    self.attackanim = 0
    self.sprintanim = 0
    self.animtime = 0
    self.animspeed = 1
    self.reverseanim = false
    self.Initialzed = true
    self:PlayAnim("idle",10,true)

    self:SetAttackLength(60)
    self:SetAttackWait(0)

    self:SetHold(self.HoldType)

    self:InitAdd()
end

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 35
SWEP.AttackRads2 = 65

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.MultiDmg1 = false
SWEP.MultiDmg2 = true

function SWEP:Think()
    if SERVER then
        local owner = self:GetOwner()
        if IsValid(owner) and owner:IsPlayer() and owner:GetNetVar("slowDown", 0) ~= 0 then
            owner:SetNetVar("slowDown", 0)
        end
    end

    if self.BaseClass and self.BaseClass.Think then
        self.BaseClass.Think(self)
    end
end

function SWEP:PrimaryAttackAdd(ent, trace)
    if SERVER and self:IsEntSoft(ent) then

        local stabGibSound = "stab_gib" .. math.random(1, 3) .. ".wav"
        self:GetOwner():EmitSound(stabGibSound, 50, math.random(95, 105))
    end
end
