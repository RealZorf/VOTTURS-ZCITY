if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "Metal Can"
SWEP.Instructions = "Quite literally just a fucking can\n\nLMB to attack.\nRMB to block.\nRMB + LMB to throw."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.HoldType = "melee"

SWEP.WorldModel = "models/props_junk/garbage_coffeemug001a.mdl"
SWEP.WorldModelReal = "models/weapons/combatknife/tactical_knife_iw7_vm.mdl"
SWEP.WorldModelExchange = "models/props_junk/garbage_metalcan001a.mdl"

SWEP.weaponPos = Vector(0   ,0,0)
SWEP.weaponAng = Angle(0,-90,90)
SWEP.BreakBoneMul = 0.25

SWEP.AnimList = {
	["idle"] = "vm_knifeonly_idle",
	["deploy"] = "vm_knifeonly_raise",
	["attack"] = "vm_knifeonly_stab",
	["attack2"] = "vm_knifeonly_swipe",
}

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/weapon_hg_can.png")
	SWEP.IconOverride = "entities/zcity/weapon_hg_can.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false

SWEP.NoHolster = true

SWEP.DamageType = DMG_CLUB
SWEP.DamagePrimary = 15
SWEP.DamageSecondary = 12

SWEP.PenetrationPrimary = 1.3
SWEP.PenetrationSecondary = 1

SWEP.MaxPenLen = 4

SWEP.PainMultiplier = 0.5

SWEP.PenetrationSizePrimary = 1
SWEP.PenetrationSizeSecondary = 2

SWEP.StaminaPrimary = 6
SWEP.StaminaSecondary = 3

SWEP.AttackLen1 = 45
SWEP.AttackLen2 = 30
SWEP.HoldPos = Vector(-5,3,-4)
SWEP.BlockPos = Vector(-1, 8.5, -4)
SWEP.BlockAng = Angle(0, 0, -30)

SWEP.AttackHit = "SolidMetal.ImpactHard"
SWEP.Attack2Hit = "SolidMetal.ImpactHard"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "SolidMetal.ImpactSoft"

function SWEP:PrimaryAttackAdd(ent, trace)
	if SERVER then
		local owner = self:GetOwner()
	end
end

function SWEP:CustomAttack2()
	local ent = ents.Create("ent_throwable")
	ent.WorldModel = self.WorldModelExchange or self.WorldModel

	local ply = self:GetOwner()
	ent:SetPos(select(1, hg.eye(ply,60,hg.GetCurrentCharacter(ply))) - ply:GetAimVector() * 2)
	ent:SetAngles(ply:EyeAngles())
	ent:SetOwner(self:GetOwner())
	ent:Spawn()
	ent.localshit = Vector(0,0,0)
	ent.wep = self:GetClass()
	ent.owner = ply
	ent.damage = 9
	ent.MaxSpeed = 700
	ent.DamageType = DMG_CLUB
	ent.AttackHit = "SolidMetal.ImpactHard"
	ent.AttackHitFlesh = "Flesh.ImpactHard"
	ent.noStuck = true

	local phys = ent:GetPhysicsObject()
	if IsValid(phys) then
		phys:SetVelocity(ply:GetAimVector() * ent.MaxSpeed)
		phys:AddAngleVelocity(VectorRand() * 300)
	end

	ply:ViewPunch(Angle(0, 0, -8))
	ply:SelectWeapon("weapon_hands_sh")
	self:Remove()
	return true
end

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.01

SWEP.AttackRads = 45
SWEP.AttackRads2 = 0

SWEP.SwingAng = -85
SWEP.SwingAng2 = 0
