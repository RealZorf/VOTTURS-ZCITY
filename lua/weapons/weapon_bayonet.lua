if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.StabModes = true
SWEP.ThroatCutChance = 0.3
SWEP.PrintName = "Bayonet"
SWEP.Instructions = "Return to origins. Smuggled from Homicity, A deadly weapon that hasnt seen bright days."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/tfa_ins2/w_marinebayonet.mdl"
SWEP.WorldModelReal = "models/weapons/gleb/c_knife_t.mdl"
SWEP.WorldModelExchange = "models/weapons/tfa_ins2/w_marinebayonet.mdl"
SWEP.DontChangeDropped = true
SWEP.modelscale = 0.85
SWEP.modelscale2 = 1

SWEP.SuicidePos = Vector(20, -5, -3)
SWEP.SuicideAng = Angle(-40, 180, 0)
SWEP.SuicideCutVec = Vector(1, -5, 4)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true

SWEP.BleedMultiplier = 1.5
SWEP.PainMultiplier = 3

SWEP.DamagePrimary = 18
SWEP.DamageSecondary = 10

SWEP.AttackTime = 0.35
SWEP.AnimTime1 = 1.3
SWEP.WaitTime1 = 0.66
SWEP.AttackLen1 = 65

SWEP.BlockTier = 2

SWEP.Attack2Time = 0.25
SWEP.AnimTime2 = 0.95
SWEP.WaitTime2 = 0.45
SWEP.AttackLen2 = 40

SWEP.setlh = true
SWEP.setrh = true

SWEP.basebone =76

SWEP.weaponPos = Vector(-2,0,0)
SWEP.weaponAng = Angle(0,0,100)

SWEP.HoldType = "knife"

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/weapon_bayonet.png")
	SWEP.IconOverride = "entities/zcity/weapon_bayonet.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.BreakBoneMul = 1
SWEP.ImmobilizationMul = 1

SWEP.HoldPos = Vector(-4.3,0,-4.1)
SWEP.HoldAng = Angle(-15,0,0)

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "draw",
    ["attack"] = "stab_miss",
    ["attack2"] = "midslash1",
}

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
