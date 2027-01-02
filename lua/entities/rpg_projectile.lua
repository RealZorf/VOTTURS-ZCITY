if SERVER then AddCSLuaFile() end
ENT.Base = "projectile_base"
ENT.Author = "Sadsalat"
ENT.Category = "ZCity Other"
ENT.PrintName = "RPG-7 Rocket"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.Model = "models/weapons/tfa_ins2/w_rpg7_projectile.mdl"
ENT.Sound = "snd_jack_bigsplodeclose.wav"
ENT.SoundFar = "mortar_strike_far_dist_03.wav"
ENT.SoundWater = "iedins/water/ied_water_detonate_01.wav"
ENT.Speed = 5249
ENT.TruhstTime = 0.4
ENT.IconOverride = "entities/rpg_projectile.png"

ENT.BlastDamage = 200
ENT.BlastDis = 7

ENT.UseType = SIMPLE_USE


ENT.SafetyDistance = 7 * 52.49
ENT.AmmoEnt = "ent_ammo_rpg-7projectile"
ENT.AmmoType = "RPG_Round"
ENT.AmmoCount = 1

local base = baseclass.Get("projectile_base")

function ENT:Initialize()
    if SERVER and IsValid(self.owner) and self.owner:IsPlayer() and not self.owner:InVehicle() then
        local start, _, filter = hg.eye(self.owner)

        if start then
            filter[#filter + 1] = self
            local tr = util.TraceLine({start = start, endpos = self:GetPos(), filter = filter})

            if tr.HitWorld then
                self:SetPos(start + tr.Normal * math.max(start:Distance(tr.HitPos) - 24, 0))
            end
        end
    end

    base.Initialize(self)

    self.StartPos = self:GetPos()
end

function ENT:CheckSafetyDistance()
    if not self.SafetyArmed and self:GetPos():Distance(self.StartPos) >= self.SafetyDistance then
        self.SafetyArmed = true
        self:EmitSound("buttons/button16.wav", 50, 150, 0.3)
    end

    return self.SafetyArmed
end

local softSurfaces = {"dirt", "mud", "grass", "sand", "gravel", "snow", "flesh", "foliage"}

local function IsSoftSurface(surfaceProps)
    local surfName = (util.GetSurfacePropName(surfaceProps or 0) or ""):lower()

    for _, name in ipairs(softSurfaces) do
        if surfName:find(name, 1, true) then return true end
    end

    return false
end

local function superfightermoment(self, ent)
    if ent.organism and ent.organism.superfighter then
        if ent:IsPlayer() then hg.Fake(ent) end

        timer.Simple(0,function()
            local rag = hg.GetCurrentCharacter(ent)
            if IsValid(rag) and rag ~= ent then
                local phys = rag:GetPhysicsObject()
                if IsValid(phys) then
                    phys:SetMass(0)
                end
                rag:SetPos(self:GetPos())
                rag:SetParent(self)
                constraint.Weld(rag, self, 1, 0, 0, true, true)
            end
        end)

        return true
    end
end

function ENT:AboutToHit2(trace)
    if superfightermoment(self, trace.Entity) then
        return true
    end
    
    if not trace.Hit or trace.HitSky then return end

    local soft = IsSoftSurface(trace.SurfaceProps)

    if self:CheckSafetyDistance() then
        if not soft then self:Detonate() end
    elseif soft then
        self.Duded = true
    end

    return true
end

function ENT:PhysicsCollide2(data, physobj)
    if self.toremove or self.Exploded then return true end

    if superfightermoment(self, data.HitEntity) and not self.dragvec then
        self.dragvec = data.OurOldVelocity:GetNormalized()
        self.Truhst = CurTime() + 10
        return true
    end

    local soft = IsSoftSurface(data.TheirSurfaceProps)

    if self:CheckSafetyDistance() and not (soft and math.random(100) <= 5) then
        self:Detonate()
        return true
    end

    self.toremove = true

    local stuck = soft and data.HitEntity == game.GetWorld() and util.GetSurfacePropName(data.TheirSurfaceProps) ~= "foliage"
    local normal, velocity = data.HitNormal, data.OurOldVelocity
    local pos = stuck and data.HitPos + normal * 3 or physobj:GetPos() - normal * 4
    local ang = stuck and velocity:Angle() or self:GetAngles()

    timer.Simple(0, function()
        if not IsValid(self) then return end

        local ent = ents.Create(self.AmmoEnt)
        ent.AmmoCount = self.AmmoCount
        ent.Model = self:GetModel()
        ent.ModelScale = 1
        ent:SetPos(pos)
        ent:SetAngles(ang)
        ent:Spawn()

        if not IsValid(ent:GetPhysicsObject()) then
            ent:PhysicsInitBox(ent:GetModelBounds())
        end

        local phys = ent:GetPhysicsObject()

        if stuck then
            function ent:Use() end
            ent:SetCollisionGroup(COLLISION_GROUP_NONE)
            phys:EnableMotion(false)
        else
            phys:SetVelocity((velocity - normal * 2 * velocity:Dot(normal)) * 0.1)
        end

        ent:EmitSound("weapons/pistol/pistol_empty.wav", 60, 100, 0.8)
        self:Remove()
    end)

    return true
end

function ENT:OnTakeDamage(damage)
    if self.Duded and damage:GetDamage() >= 10 then
        self.Duded = false
        self:Detonate()
        return
    end
    
    base.OnTakeDamage(self, damage)
end

local doubt_phrases = {
    "Should I really do this...",
    "What if I explode?",
    "I hope this thing doesn't blow up",
    "Hopefully it won't explode",
    "God give me strength",
    "If it blows up, it blows up..."
}

local relief_phrases = {
    "Thank God",
    "I thought I was going to die",
    "Lord, I thought it was about to explode",
    "What a relief",
    "My God, I thought I was going to die",
    "Hah, not as scary as I thought",
    "Now everything is safe"
}

function ENT:Use(ply)
    if not SERVER then return end
    if not IsValid(ply) or not ply:IsPlayer() then return end

    if self.Duded then
        if self:GetPos():Distance(ply:GetPos()) > 100 then
            return
        end
        
        if not self.UseWarned then
            local doubt_phrase = doubt_phrases[math.random(#doubt_phrases)]
            if ply.Notify then
                ply:Notify(doubt_phrase, 3)
            else
                ply:ChatPrint(doubt_phrase)
            end
            self.UseWarned = true
            return
        end
        
        if not self.ExtractStarted then
            self.ExtractStarted = true
            self.ExtractingPlayer = ply
            ply:ChatPrint("In progress")
            
            local dots = ""
            timer.Create("RPGExtractDots_" .. self:EntIndex(), 1, 6, function()
                if not IsValid(self) or not IsValid(ply) then 
                    timer.Remove("RPGExtractDots_" .. self:EntIndex())
                    return 
                end
                
                if self:GetPos():Distance(ply:GetPos()) > 100 then
                    timer.Remove("RPGExtractDots_" .. self:EntIndex())
                    --ply:ChatPrint("huy")
                    self.ExtractStarted = false
                    self.ExtractingPlayer = nil
                    return
                end
                
                dots = dots .. "."
                ply:ChatPrint("In progress" .. dots)
                
                if dots == "......" then
                    timer.Remove("RPGExtractDots_" .. self:EntIndex())
                    
                    if math.random(1, 2) == 1 then
                        self.Duded = false
                        self:Detonate()
                    else
                        local relief_phrase = relief_phrases[math.random(#relief_phrases)]
                        if ply.Notify then
                            ply:Notify(relief_phrase, 3)
                        else
                            ply:ChatPrint(relief_phrase)
                        end
                        
                        ply:GiveAmmo(self.AmmoCount, self.AmmoType, true)
                        
                        self:Remove()
                    end
                end
            end)
        end
        
        return
    end
    
    if IsValid(ply) then
        ply:PickupObject(self)
    end
end

if SERVER then
    util.AddNetworkString("rpg_explosion_sound")
end


function ENT:PlayDistantExplosionSounds()
    if SERVER then
        net.Start("rpg_explosion_sound")
        net.WriteVector(self:GetPos())
        net.WriteString(self.Sound)
        net.WriteString(self.SoundFar)
        net.Broadcast()
    end
end

--;; shared.lua shit
if CLIENT then
    net.Receive("rpg_explosion_sound", function()
        local explosionPos = net.ReadVector()
        local closeSound = net.ReadString()
        local farSound = net.ReadString()
        
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        
        local distance = ply:GetPos():Distance(explosionPos)
        local time = distance / 17836 

        local tr = util.TraceLine({
            start = explosionPos,
            endpos = explosionPos + Vector(0, 0, 2000),
            mask = MASK_SOLID_BRUSHONLY
        })
        local bRoom = tr.HitSky or not tr.Hit
        local roomMultiplier = bRoom and 1.0 or 0.7
        
        if distance <= 1500 then
            EmitSound(closeSound, explosionPos, 0, CHAN_AUTO, 1, 120 * roomMultiplier, 0, 100, SOUND_LEVEL_GUNFIRE)
        else
            timer.Simple(time, function()
                if not IsValid(ply) then return end
                
                local baseVolume = math.Clamp(150 - (distance / 100), 60, 150) * roomMultiplier
                local farPitch = math.Clamp(100 - (distance / 1000), 70, 95)

                EmitSound(farSound, explosionPos, 0, CHAN_STATIC, 1, baseVolume, 0, farPitch, SOUND_LEVEL_GUNFIRE)
                
                if distance > 3000 then
                    timer.Simple(0.5, function()
                        EmitSound(farSound, explosionPos, 1, CHAN_STATIC, 1, baseVolume * 0.6, 0, farPitch - 15, SOUND_LEVEL_GUNFIRE)
                    end)
                end
            end)
        end
    end)
end

function ENT:Detonate()
    if SERVER then
        self:PlayDistantExplosionSounds()
        self.NoExplosionSound = true 
    end
    
    base.Detonate(self)
end

local ProblematicNPCs = {
    ["npc_combinegunship"] = true,
    ["npc_combinedropship"] = true,
    ["npc_strider"] = true,
    ["npc_helicopter"] = true,
}

if SERVER then
    function ENT:Think()
        if self.Exploded or self.toremove then return end

        self:CheckSafetyDistance()

        local pos = self:GetPos()

        for _, ent in ipairs(ents.FindInSphere(pos, 150)) do
            if ProblematicNPCs[ent:GetClass()] and (pos:Distance(ent:WorldSpaceCenter()) < 200 or pos:Distance(ent:NearestPoint(pos)) < 80) then
                self:Detonate()
                return
            end
        end

        base.Think(self)
    end
end
