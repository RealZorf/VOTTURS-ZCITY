if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.StabModes = true
SWEP.ThroatCutChance = 0.35
SWEP.PrintName = "Buck 120 General"
SWEP.Instructions = "Large hunting knife, has a blood drain, which allows you to make stabs with strong bleeding. Used in the movie Scream as the killer's primary weapon.\n\nLMB to attack.\nR + LMB to change attack mode.\nRMB to block."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/combatknife/tactical_knife_iw7_wm.mdl"
SWEP.WorldModelReal = "models/weapons/gleb/c_knife_t.mdl"
SWEP.WorldModelExchange = "models/zcity/weapons/custom_knife/buck.mdl"
SWEP.DontChangeDropped = true
SWEP.modelscale = 1.2
SWEP.modelscale2 = 1

SWEP.SuicidePos = Vector(16, -1, -3)
SWEP.SuicideAng = Angle(-40, 180, 0)
SWEP.SuicideCutVec = Vector(1, -5, 4)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.CanSuicide = true

SWEP.BleedMultiplier = 1.3
SWEP.PainMultiplier = 1.5

SWEP.DamagePrimary = 20
SWEP.DamageSecondary = 10

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false

SWEP.basebone = 76

SWEP.HoldPos = Vector(-2,-5,-5)
SWEP.HoldAng = Angle(-15,20,-10)

SWEP.weaponPos = Vector(-1,0,0)
SWEP.weaponAng = Angle(90,-90,0)

SWEP.HoldType = "knife"

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/icons/ico_buck120.png")
	SWEP.IconOverride = "entities/zcity/weapon_buck200knife.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.BreakBoneMul = 0.5
SWEP.ImmobilizationMul = 0.45

SWEP.BlockTier = 2
SWEP.MeleeMaterial = "metal"
SWEP.BlockImpactSound = "physics/metal/metal_solid_impact_bullet1.wav"

function SWEP:Initialize()
    self.attackanim = 0
    self.sprintanim = 0
    self.animtime = 0
    self.animspeed = 1
    self.reverseanim = false
    self.Initialzed = true
    self:PlayAnim("idle",10,true)

    self:SetHold(self.HoldType)

    self:InitAdd()
end

SWEP.AttackTime = 0.3
SWEP.AnimTime1 = 1
SWEP.WaitTime1 = 0.55

SWEP.AnimTime2 = 0.7
SWEP.WaitTime2 = 0.4

SWEP.AnimList = {
    ["idle"] = "idle",
    ["deploy"] = "draw",
    ["attack"] = "stab_miss",
    ["attack2"] = "midslash1",
}

SWEP.BlockPos = Vector(15, -7, -4)
SWEP.BlockAng = Angle(-60, 90, 60)

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 35
SWEP.AttackRads2 = 65

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.MultiDmg1 = false
SWEP.MultiDmg2 = true
