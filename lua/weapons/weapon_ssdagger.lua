if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_melee"
SWEP.PrintName = "SS-Ehrendolch"
SWEP.Instructions = "The SS honour dagger was a ceremonial weapon of the Schutzstaffel. Not sure why would you need it, you're not a nazi, right? \n\nLMB to attack.\nR + LMB to change attack mode.\nRMB to block."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.WorldModel = "models/weapons/combatknife/tactical_knife_iw7_wm.mdl"
SWEP.WorldModelReal = "models/weapons/gleb/c_knife_t.mdl"
SWEP.WorldModelExchange = "models/weapons/syndod/w_ssdagger.mdl"
SWEP.DontChangeDropped = true
SWEP.modelscale = 1
SWEP.modelscale2 = 1

SWEP.SuicidePos = Vector(16, -1, -3)
SWEP.SuicideAng = Angle(-40, 180, 0)
SWEP.SuicideCutVec = Vector(1, -5, 4)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.CanSuicide = true

SWEP.BleedMultiplier = 1.5
SWEP.PainMultiplier = 1.5

SWEP.DamagePrimary = 30
SWEP.DamageSecondary = 15

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false

SWEP.basebone = 76

SWEP.HoldPos = Vector(-2,-5,-5)
SWEP.HoldAng = Angle(-15,20,-10)
SWEP.AttackPos = Vector(0,0,0)
SWEP.AttackingPos = Vector(0,0,0)
SWEP.weaponPos = Vector(-7.7,0,0)
SWEP.weaponAng = Angle(0,180,0)
SWEP.HoldType = "knife"

if CLIENT then
	SWEP.WepSelectIcon = Material("hud/syndod/killicons/ssdagger")
	SWEP.IconOverride = "hud/syndod/killicons/ssdagger"
	SWEP.BounceWeaponIcon = false
end

SWEP.BreakBoneMul = 0.4
SWEP.ImmobilizationMul = 0.4
SWEP.StaminaMul = 0.3
SWEP.HadBackBonus = true

SWEP.attack_ang = Angle(0,0,0)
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

SWEP.AttackTime = 0.01
SWEP.AnimTime1 = 0.8
SWEP.WaitTime1 = 0.6

SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.4

SWEP.AnimList = {
	["idle"] = "idle",
	["deploy"] = "draw",
	["attack"] = "stab_miss",
	["attack2"] = "midslash1",
}

function SWEP:Reload()
	if SERVER then
		if self:GetOwner():KeyPressed(IN_ATTACK) then
			self:SetNetVar("mode", not self:GetNetVar("mode"))
			self:GetOwner():ChatPrint("Changed mode to "..(self:GetNetVar("mode") and "slash." or "stab."))
		end
	end
end

function SWEP:CanPrimaryAttack()
	if self:GetOwner():KeyDown(IN_RELOAD) then return end
	if not self:GetNetVar("mode") then
		return true
	else
		self.allowsec = true
		self:SecondaryAttack(true)
		self.allowsec = nil
		return false
	end
end

function SWEP:CustomBlockAnim(addPosLerp, addAngLerp)
	addPosLerp.z = addPosLerp.z + (self:GetBlocking() and -4 or 0)
	addPosLerp.x = addPosLerp.x + (self:GetBlocking() and 15 or 0)
	addPosLerp.y = addPosLerp.y + (self:GetBlocking() and -7 or 0)
	addAngLerp.r = addAngLerp.r + (self:GetBlocking() and 60 or 0)
	addAngLerp.y = addAngLerp.y + (self:GetBlocking() and 90 or 0)
	addAngLerp.x = addAngLerp.x + (self:GetBlocking() and -60 or 0)
	return true
end

function SWEP:CanSecondaryAttack()
	return self.allowsec and true or false
end

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 45
SWEP.AttackRads2 = 55

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

SWEP.MultiDmg1 = false
SWEP.MultiDmg2 = true
