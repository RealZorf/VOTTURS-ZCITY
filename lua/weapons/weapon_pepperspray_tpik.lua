if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_tpik_base"
local sprayRange = CreateConVar("pepperspray_range", "190", FCVAR_REPLICATED + FCVAR_ARCHIVE, "Effective range of the pepper spray")
local sprayCapacity = CreateConVar("pepperspray_capacity", "100", FCVAR_REPLICATED + FCVAR_ARCHIVE, "Total spray amount")
local sprayDrain = CreateConVar("pepperspray_drain_per_tick", "1", FCVAR_REPLICATED + FCVAR_ARCHIVE, "Spray amount consumed per attack tick")
SWEP.PrintName = "Pepper Spray"
SWEP.Instructions = "Non-lethal self-defense tool. Causes temporary blindness and irritation."
SWEP.Category = "ZCity Other"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Slot = 1
SWEP.SlotPos = 1
SWEP.IconOverride = "entities/weapon_pepperspray_tpik.png"
if CLIENT then
    SWEP.WepSelectIcon = Material("entities/weapon_pepperspray_tpik.png")
    SWEP.WepSelectIcon2 = Material("entities/weapon_pepperspray_tpik.png")
end
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"
SWEP.ViewModel = "models/weapons/custom/v_pepperspray.mdl"
SWEP.WorldModel = "models/weapons/custom/pepperspray.mdl"
SWEP.WorldModelReal = "models/weapons/custom/v_pepperspray.mdl"
SWEP.WorldModelExchange = false
SWEP.weaponPos = Vector(0, 0, 0)
SWEP.weaponAng = Angle(0, 0, 0)
SWEP.HoldPos = Vector(-3.8, -6, 0)
SWEP.HoldAng = Angle(0, 0, 10)
SWEP.HoldType = "slam"
SWEP.modelscale = 1
SWEP.modelscale2 = 1
SWEP.AnimList = {
    ["deploy"] = { "draw", 1, false },
    ["start_spray"] = { "startsh", 0.5, false },
    ["stop_spray"] = { "stopsh", 0.3, false }
}
SWEP.DeploySnd = "PepperSpray.Shake"
sound.Add({
    name = "PepperSpray.Loop",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = 60,
    pitch = {95, 105},
    sound = "weapons/pepperspray/spray_loop.wav"
})
sound.Add({
    name = "PepperSpray.Shake",
    channel = CHAN_WEAPON,
    volume = 1.0,
    level = 60,
    pitch = {95, 105},
    sound = "weapons/pepperspray/shake.wav"
})

function SWEP:PrimaryAttack()
    if CLIENT or self.SprayAmount <= 0 then return end
    self:SetNextPrimaryFire(CurTime() + 0.05)
    self.SprayAmount = self.SprayAmount - sprayDrain:GetFloat()
    if not self:GetNWBool("IsSpraying") then
        self:SetNWBool("IsSpraying", true)
        self:PlayAnim("start_spray")
    end
    local start, aim, filter = hg.eye(self:GetOwner(), sprayRange:GetFloat())
    if not start then return end
    local tr = util.TraceLine({
        start = start,
        endpos = start + aim,
        filter = filter,
        mask = MASK_SHOT
    })
    local ent = tr.Entity
    local org = IsValid(ent) and ent.organism
    local eyes = org and ent:GetAttachment(ent:LookupAttachment("eyes"))
    if not eyes or eyes.Pos:DistToSqr(tr.HitPos) > 100 or eyes.Ang:Forward():Dot(aim) > 0 then return end
    local armors = (hg.RagdollOwner(ent) or ent).armors or {}
    local head, face = hg.armor.head[armors.head], hg.armor.face[armors.face]
    if head and head.coversface or face and face.coversface then return end
    org.painadd = (org.painadd or 0) + 1.2
    org.disorientation = math.min((org.disorientation or 0) + 2.5, 14)
end
local sprays
if CLIENT then
    local emitter = nil
    local offX = CreateClientConVar("pepperspray_offset_x", "17", true, false, "Spray offset Forward")
    local offY = CreateClientConVar("pepperspray_offset_y", "3", true, false, "Spray offset Right")
    local offZ = CreateClientConVar("pepperspray_offset_z", "-6", true, false, "Spray offset Up")
    local sndDelay = CreateClientConVar("pepperspray_sound_delay", "0.04", true, false, "Delay between spray sound loops")
    sprays = ents.FindByClass("weapon_pepperspray_tpik")
    hook.Add("Think", "PepperSprayParticles", function()
        for i = #sprays, 1, -1 do
            local swep = sprays[i]
            if not IsValid(swep) then
                table.remove(sprays, i)
            elseif swep:GetNWBool("IsSpraying", false) then
                local owner = swep:GetOwner()
                if not IsValid(owner) then continue end
                if not emitter then 
                    emitter = ParticleEmitter(owner:GetPos()) 
                else
                    emitter:SetPos(owner:GetPos())
                end
                local aimang = owner:EyeAngles()
                local muzzle = owner:GetShootPos() 
                             + aimang:Forward() * offX:GetFloat() 
                             + aimang:Right() * offY:GetFloat() 
                             + aimang:Up() * offZ:GetFloat()
                local dir = aimang:Forward()
                swep.NextParticle = swep.NextParticle or 0
                if swep.NextParticle < CurTime() then
                    swep.NextParticle = CurTime() + 0.03
                    local p = emitter:Add("effects/splash2", muzzle)
                    if p then
                        p:SetVelocity(dir * math.Rand(400, 600) + VectorRand() * 30)
                        p:SetDieTime(math.Rand(0.4, 0.6))
                        p:SetStartAlpha(180)
                        p:SetEndAlpha(0)
                        p:SetStartSize(math.Rand(1, 2))
                        p:SetEndSize(math.Rand(8, 12))
                        p:SetRoll(math.Rand(0, 360))
                        p:SetRollDelta(math.Rand(-5, 5))
                        p:SetColor(255, 150, 0)
                        p:SetAirResistance(150)
                        p:SetGravity(Vector(0, 0, -100))
                        p:SetLighting(false)
                    end
                    local trImpact = util.TraceLine({
                        start = muzzle,
                        endpos = muzzle + dir * sprayRange:GetFloat(),
                        filter = owner
                    })
                    if trImpact.Hit then
                        local p = emitter:Add("effects/splash2", trImpact.HitPos + trImpact.HitNormal * 2)
                        if p then
                            p:SetVelocity(trImpact.HitNormal * math.Rand(1, 3))
                            p:SetDieTime(math.Rand(15, 25))
                            p:SetStartAlpha(220)
                            p:SetEndAlpha(0)
                            p:SetStartSize(math.Rand(3, 5))
                            p:SetEndSize(math.Rand(5, 7))
                            p:SetRoll(math.Rand(0, 360))
                            p:SetColor(255, 130, 0)
                            p:SetGravity(Vector(0, 0, -5))
                        end
                    end
                end
                swep.NextSoundPlayCL = swep.NextSoundPlayCL or 0
                if swep.NextSoundPlayCL < CurTime() then
                    swep:EmitSound("PepperSpray.Loop", 65, 100, 1, CHAN_WEAPON)
                    swep.NextSoundPlayCL = CurTime() + sndDelay:GetFloat()
                end
            end
        end
    end)
end
function SWEP:ThinkAdd()
    if CLIENT or not self:GetNWBool("IsSpraying") then return end
    if self.SprayAmount > 0 and self:GetOwner():KeyDown(IN_ATTACK) then return end
    self:SetNWBool("IsSpraying", false)
    self:PlayAnim("stop_spray")
end
function SWEP:OnDrop()
    self:SetNWBool("IsSpraying", false)
end
function SWEP:Holster(wep)
    if SERVER then self:OnDrop() end
    return self.BaseClass.Holster(self, wep)
end
function SWEP:PreDrawViewModel(vm, wep, ply)
    if IsValid(ply) and (IsValid(ply.FakeRagdoll) or (ply.IsFirstPerson and not ply:IsFirstPerson())) then
        return true
    end
end
function SWEP:Initialize()
    self:SetHold(self.HoldType)
    self.SprayAmount = sprayCapacity:GetFloat()
    if CLIENT and not table.HasValue(sprays, self) then sprays[#sprays + 1] = self end
end
