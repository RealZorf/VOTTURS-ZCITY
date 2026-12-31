if SERVER then AddCSLuaFile() end

SWEP.Base = "weapon_melee"
SWEP.BlockTier = 4
SWEP.ThroatCutChance = 0.8
SWEP.ChopPower = 1
SWEP.PrintName = "Chainsaw"
SWEP.Instructions = "The Chainsaw, A Widely used around the world to harvest wood. Press R to turn on/off."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Weight = 0
SWEP.bloodID = 3
SWEP.weight = 4.5

SWEP.WorldModel = "models/weapons/tfa_nmrih/w_me_chainsaw.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_chainsaw.mdl"
SWEP.WorldModelExchange = false
SWEP.ViewModel = ""

SWEP.HoldType = "camera"
SWEP.HoldPos = Vector(-4, -2, 1)
SWEP.HoldAng = Angle(0, 0, 0)

SWEP.DamageType = DMG_SLASH

SWEP.AttackTime = 0.4
SWEP.AnimTime1 = 1.9
SWEP.WaitTime1 = 1.3
SWEP.ViewPunch1 = Angle(1, 2, 0)

SWEP.Attack2Time = 0.3
SWEP.AnimTime2 = 1
SWEP.WaitTime2 = 0.8

SWEP.basebone = 94

SWEP.weaponPos = Vector(0, 0, 0)
SWEP.weaponAng = Angle(0, -90, 0)

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 30
SWEP.DamageSecondary = 15
SWEP.DamageHoldAttack = 15

SWEP.PenetrationPrimary = 5
SWEP.PenetrationSecondary = 7

SWEP.BleedMultiplier = 1.5
SWEP.PainMultiplier = 1.5

SWEP.MaxPenLen = 6

SWEP.PenetrationSizePrimary = 3
SWEP.PenetrationSizeSecondary = 1.25

SWEP.StaminaPrimary = 35
SWEP.StaminaSecondary = 25

SWEP.AttackLen1 = 85
SWEP.AttackLen2 = 45

SWEP.PropDamageMultiplier = 2.5

SWEP.AnimList = {
    ["idle"] = "Idle",
    ["deploy"] = "Draw",
    ["attack"] = "Attack_Quick",
    ["attack2"] = "Shove",
}

if CLIENT then
    SWEP.WepSelectIcon = Material("vgui/hud/tfa_nmrih_chainsaw.png")
    SWEP.IconOverride = "entities/zcity/weapon_hg_chainsaw.png"
    SWEP.BounceWeaponIcon = false
end

SWEP.setlh = true
SWEP.setrh = true
SWEP.TwoHanded = true

SWEP.ChainsawHitSounds = {
    "chainsaw/hit1.mp3",
    "chainsaw/hit2.mp3",
    "chainsaw/hit3.mp3",
    "chainsaw/hit4.mp3",
    "chainsaw/hit5.mp3",
    "chainsaw/hit6.mp3",
    "chainsaw/hit7.mp3",
    "chainsaw/hit8.mp3"
}

SWEP.AttackHit = "snd_jack_hmcd_axehit.wav"
SWEP.Attack2Hit = "snd_jack_hmcd_axehit.wav"
SWEP.AttackHitFlesh = "snd_jack_hmcd_axehit.wav"
SWEP.Attack2HitFlesh = "snd_jack_hmcd_axehit.wav"
SWEP.DeploySnd = "weapons/universal/uni_weapon_draw_01.wav"

SWEP.NoHolster = true

function SWEP:Initialize()

    if self.BaseClass and self.BaseClass.Initialize then
        self.BaseClass.Initialize(self)
    end

    self:SetNWBool("chainsawon", false)
    self:SetNWInt("Gasoline", 100)
    self.NextGasDecrease = 0
    self.lastStateChange = 0
    self.holdAttackTimer = 0
    self.isHoldAttacking = false
    self.holdAttackStarted = false
    self.transitionTimer = 0
    self.animationLocked = false
    self.animationUnlockTime = 0

    self.isPlayingIdleLoop = false
    self.soundTimers = {}

    self.idleLoopSound = nil
    self.sawLoopSound = nil

    self:UpdateAnimList()
end

function SWEP:GetRandomChainsawHitSound()
    if not self.ChainsawHitSounds or #self.ChainsawHitSounds == 0 then
        return "snd_jack_hmcd_axehit.wav"
    end
    return self.ChainsawHitSounds[math.random(1, #self.ChainsawHitSounds)]
end

function SWEP:UpdateAnimList()
    if self:GetNWBool("chainsawon", false) then

        self.AnimList = {
            ["idle"] = "IdleOn",
            ["deploy"] = "Draw",
            ["attack"] = "Idle_To_Attack",
            ["attack_on"] = "Attack_On",
            ["attack_end"] = "Attack_To_Idle",
            ["attack2"] = "Attack_To_Idle",
            ["turnon"] = "TurnOn",
            ["turnoff"] = "TurnOff",
        }
    else

        self.AnimList = {
            ["idle"] = "Idle",
            ["deploy"] = "Draw",
            ["attack"] = "Attack_Quick",
            ["attack2"] = "Shove",
            ["turnon"] = "TurnOn",
            ["turnoff"] = "TurnOff",
        }
    end
end

hook.Add("EntityNetworkedVarChanged", "ChainsawStateChange", function(ent, name, oldval, newval)
    if name == "chainsawon" and IsValid(ent) and ent.AnimList then
        ent:UpdateAnimList()
    end
end)

function SWEP:Reload()
    if SERVER then
        if self:GetOwner():KeyPressed(IN_RELOAD) then

            if self.isHoldAttacking then return end

            local newState = not self:GetNWBool("chainsawon", false)

            if newState and self:GetNWInt("Gasoline", 0) <= 0 then
                self:EmitSound("Weapon_Pistol.Empty")
                return
            end

            self:SetNWBool("chainsawon", newState)
            self.lastStateChange = CurTime()

            self.animationLocked = true

            if self.isHoldAttacking then
                self:EndHoldAttack()
            end

            if newState then
                self:PlayAnim("turnon", 1.5, false, nil, false, true)
                self.animationUnlockTime = CurTime() + 1.5

                self:PlayTurnOnSounds()
            else
                self:PlayAnim("turnoff", 1.5, false, nil, false, true)
                self.animationUnlockTime = CurTime() + 1.5

                self:PlayTurnOffSounds()
            end

            self:UpdateAnimList()
        end
    end
end

function SWEP:CanPrimaryAttack()

    if self:IsInTransition() then return false end

    self.DamageType = DMG_SLASH
    self.AttackHit = "Concrete.ImpactHard"
    self.Attack2Hit = "Concrete.ImpactHard"

    return true
end

function SWEP:CanSecondaryAttack()

    if self:IsInTransition() then return false end

    if self:GetNWBool("chainsawon", false) then return false end

    self.DamageType = DMG_SLASH
    self.AttackHit = "Canister.ImpactHard"
    self.Attack2Hit = "Canister.ImpactHard"

    return true
end

function SWEP:IsInTransition()

    if (self.transitionTimer or 0) > CurTime() then return true end
    if self.animationLocked then return true end
    if (self.animationUnlockTime or 0) > CurTime() then return true end
    return false
end

function SWEP:PlayAnim(anim, time, loop, rate, startpos, noSound)

    if self:IsInTransition() and (anim == "Attack_Quick" or anim == "Shove") then
        return
    end

    if self.BaseClass and self.BaseClass.PlayAnim then
        return self.BaseClass.PlayAnim(self, anim, time, loop, rate, startpos, noSound)
    end
end

function SWEP:PrimaryAttack()

    if self:IsInTransition() then
        return
    end

    if not self:CanPrimaryAttack() then return end

    self:UpdateAnimList()

    if self:GetNWBool("chainsawon", false) then

        self:StartHoldAttack()
        return
    else

        if not self:IsInTransition() and self.BaseClass and self.BaseClass.PrimaryAttack then
            self.BaseClass.PrimaryAttack(self)
        end
    end
end

function SWEP:SecondaryAttack()

    if self:IsInTransition() then
        return
    end

    if not self:CanSecondaryAttack() then return end

    self:UpdateAnimList()

    if not self:GetNWBool("chainsawon", false) then

        if not self:IsInTransition() and self.BaseClass and self.BaseClass.SecondaryAttack then
            self.BaseClass.SecondaryAttack(self)
        end
    end
end

function SWEP:StartHoldAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) or not ply:IsPlayer() then return end

    if self.isHoldAttacking then return end
    if self.animationLocked then return end

    self.isHoldAttacking = true
    self.holdAttackStarted = false
    self.animationLocked = true

    self.transitionTimer = CurTime() + 0.5

    self:UpdateAnimList()

    self:PlayAnim("attack", 0.5, false, nil, false)
    self.holdAttackTransitionTime = CurTime() + 0.5

    self:PlayAttackTransitionSound("chainsaw_idletosaw")
end

function SWEP:StartContinuousAttack()
    if not self.isHoldAttacking then return end

    self:PlayAnim("attack_on", 1.0, true)
    self.holdAttackStarted = true
    self.holdAttackTimer = CurTime() + 0.1
    self.animationLocked = false

    self:StartSawLoop()
end

function SWEP:Think()
    local is_on = self:GetNWBool("chainsawon", false)
    if SERVER and is_on then
        if not self.NextGasDecrease then self.NextGasDecrease = 0 end

        local interval = 1
        if self.isHoldAttacking then
            interval = 0.33
        end

        if CurTime() >= self.NextGasDecrease then
            self.NextGasDecrease = CurTime() + interval
            local currentGas = self:GetNWInt("Gasoline", 0)
            if currentGas > 0 then
                self:SetNWInt("Gasoline", currentGas - 1)
            else
                self:SetNWBool("chainsawon", false)
                self.lastStateChange = CurTime()

                if self.isHoldAttacking then
                    self:EndHoldAttack()
                end

                if IsValid(self:GetOwner()) then
                    self:PlayAnim("turnoff", 1.5, false, nil, false, true)
                    self.animationUnlockTime = CurTime() + 1.5
                end

                self:PlayTurnOffSounds()
                self:UpdateAnimList()
            end
        end
    end

    if SERVER and is_on and not IsValid(self:GetOwner()) then
        self:NextThink(CurTime())
        return true
    end

    if self.animationLocked and (self.animationUnlockTime or 0) < CurTime() then
        self.animationLocked = false
    end

    if self.isHoldAttacking and not self.holdAttackStarted and (self.holdAttackTransitionTime or 0) < CurTime() then
        if IsValid(self) and self.isHoldAttacking then
            self:StartContinuousAttack()
        end
    end

    if not (self:GetNWBool("chainsawon", false) and self.isHoldAttacking) then
        if self.BaseClass and self.BaseClass.Think then
            self.BaseClass.Think(self)
        end
    end

    if self:GetNWBool("chainsawon", false) and self.isHoldAttacking then
        local owner = self:GetOwner()
        if not IsValid(owner) then
            self:EndHoldAttack()
            return
        end

        if not owner:KeyDown(IN_ATTACK) then
            self:EndHoldAttack()
            return
        end

        if self.holdAttackStarted and (self.holdAttackTimer or 0) < CurTime() then

            timer.Simple(0.01, function()
                if IsValid(self) and self.holdAttackStarted then
                    self:DoHoldAttackDamage()
                end
            end)
            self.holdAttackTimer = CurTime() + 0.1
        end
    end

    if SERVER and is_on and not IsValid(self:GetOwner()) then
        self:CheckDangerTouch()
    end
end

function SWEP:CheckDangerTouch()
    if not SERVER then return end
    if not self:GetNWBool("chainsawon", false) then return end
    if IsValid(self:GetOwner()) then return end

    local nextCheck = self.nextDangerCheck or 0
    if CurTime() < nextCheck then return end
    self.nextDangerCheck = CurTime() + 0.5

    local pos = self:GetPos()

    for _, ply in ipairs(player.GetAll()) do
        if ply:Alive() and not ply:IsSpec() and ply:GetPos():Distance(pos) <= 45 then

            local dmg = DamageInfo()
            dmg:SetAttacker(game.GetWorld())
            dmg:SetInflictor(self)
            dmg:SetDamage(5)
            dmg:SetDamageType(DMG_SLASH)
            dmg:SetDamagePosition(pos)
            ply:TakeDamageInfo(dmg)

            util.Decal("Blood", ply:GetPos() + Vector(0,0,10), ply:GetPos() - Vector(0,0,10), self)

            ply:EmitSound("snd_jack_hmcd_axehit.wav", 50, math.random(95,105))

            local dir = (ply:GetPos() - pos):GetNormalized()
            ply:SetVelocity(dir * 100 + Vector(0,0,50))
        end
    end
end

function SWEP:DoHoldAttackDamage()
    if not SERVER then return end

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    local ent = hg.GetCurrentCharacter(owner)
    if not IsValid(ent) then return end

    self.HitEnts = {owner, ent}

    owner:LagCompensation(true)
    local eyetr = hg.eyeTrace(owner, self.AttackLen1 + math.min(owner:GetVelocity():Length()/15, 40), ent)
    local trace

    if not self:IsEntSoft(eyetr.Entity) then

        local bestTrace = eyetr
        local found = false

        if IsValid(eyetr.Entity) and eyetr.Entity ~= owner and eyetr.Entity ~= ent then
            bestTrace = eyetr
            found = true
        else

            for i = 1, 9 do
                local angle = owner:EyeAngles()
                local spread = 15
                local yawOffset = (i - 5) * (spread / 4)
                local pitchOffset = math.sin(i * 0.5) * (spread / 6)

                angle.yaw = angle.yaw + yawOffset
                angle.pitch = angle.pitch + pitchOffset

                local tr = {}
                tr.start = owner:EyePos()
                tr.endpos = owner:EyePos() + angle:Forward() * (self.AttackLen1 + math.min(owner:GetVelocity():Length()/15, 40))
                tr.filter = self.HitEnts
                local size = 0.2
                tr.mins = -Vector(size, size, size)
                tr.maxs = Vector(size, size, size)

                local sweepTrace = util.TraceLine(tr)

                if IsValid(sweepTrace.Entity) and sweepTrace.Entity ~= owner and sweepTrace.Entity ~= ent then
                    bestTrace = sweepTrace
                    found = true
                    break
                end
            end
        end

        trace = bestTrace
    else
        trace = eyetr
    end

    owner:LagCompensation(false)

    if IsValid(trace.Entity) and trace.Entity ~= owner and trace.Entity ~= ent then

        local soundLevel = 75
        local pitch = math.random(95, 100)

        if self:IsEntSoft(trace.Entity) then

            local hitSound = self:GetRandomChainsawHitSound()
            self:EmitSound(hitSound, soundLevel, pitch)
        else

            local surfaceData = util.GetSurfaceData(trace.SurfaceProps)
            if surfaceData and surfaceData.bulletImpactSound then
                self:EmitSound(surfaceData.bulletImpactSound, soundLevel, pitch)
            else

                self:EmitSound("physics/concrete/concrete_impact_bullet1.wav", soundLevel, pitch)
            end
        end

        if self:IsEntSoft(trace.Entity) then
            if self.DamageType == DMG_SLASH then
                util.Decal("Blood", trace.HitPos + trace.HitNormal * 15, trace.HitPos - trace.HitNormal * 15, owner)
                util.Decal("Blood", trace.HitPos + trace.HitNormal * 2, owner:GetPos(), trace.Entity)
            end
        end

        local vellen = ent:GetVelocity():Length()
        local mul = 1 / math.Clamp((180 - owner.organism.stamina[1]) / 90, 1, 1.3)
        mul = mul * math.Clamp(vellen / 250, 0.9, 1.25)
        mul = mul * (ent ~= owner and 0.75 or 1)
        mul = mul * (owner.MeleeDamageMul or 1)

        if owner.organism.superfighter then
            mul = mul * 5
        end

        local baseDamage = self.DamageHoldAttack
        local dmg = math.random(baseDamage - 1, baseDamage + 1) * mul

        dmg = dmg / 1.5

        if not (trace.Entity:IsPlayer() or trace.Entity:IsRagdoll() or trace.Entity:IsNPC()) then
            dmg = dmg * (self.PropDamageMultiplier or 1)

            local entClass = trace.Entity:GetClass()
            if string.find(entClass, "door") or string.find(entClass, "gate") then
                dmg = dmg * 1.5
            end
        end

        if IsValid(hg.RagdollOwner(trace.Entity)) then
            local phys = trace.Entity:GetPhysicsObjectNum(trace.PhysicsBone or 0)
            if IsValid(phys) then
                phys:ApplyForceOffset(trace.Normal * dmg * 100, trace.HitPos)
            end
        end

        local dmginfo = DamageInfo()
        dmginfo:SetAttacker(owner)
        dmginfo:SetInflictor(self)
        dmginfo:SetDamage(dmg)
        dmginfo:SetDamageForce(trace.Normal * dmg)
        dmginfo:SetDamageType(DMG_SLASH)
        dmginfo:SetDamagePosition(trace.HitPos)

        trace.Entity:TakeDamageInfo(dmginfo)

        if trace.Entity:IsPlayer() or trace.Entity:IsRagdoll() then
            local ply = hg.RagdollOwner(trace.Entity) or trace.Entity
            if ply:IsPlayer() then
                local normal = Angle(0, 0, 0)
                normal:RotateAroundAxis(normal:Forward(), -(self.SwingAng or -90))
                normal:RotateAroundAxis(normal:Up(), -1 * (self.AttackRads or 65))

                local dot = ply:GetAimVector():Dot(trace.Normal)

                ply:ViewPunch((normal * -dot) * dmg / 30 * 1.25)
                ply:SetVelocity((trace.Normal:Angle() + normal):Forward() * -5 * dmg * 1.25 + trace.Normal * dmg * 5 * 1.25)
            end
        end

        local phys = trace.Entity:GetPhysicsObjectNum(trace.PhysicsBone or 0)
        if IsValid(phys) then
            phys:ApplyForceOffset(trace.Normal * dmg * 100, trace.HitPos)
        end

        self:PrimaryAttackAdd(trace.Entity, trace)

        if owner.organism and (trace.Entity:IsPlayer() or trace.Entity:IsRagdoll()) then
            local adrenalineGain = math.Clamp(dmg * 0.005, 0.02, 0.1)
            owner.organism.adrenalineAdd = math.min(owner.organism.adrenalineAdd + adrenalineGain, 4)
        end

        if owner:IsPlayer() then
            owner:ViewPunch(Angle(math.random(-1, 1), math.random(-2, 2), 0))
        end
    end
end

function SWEP:EndHoldAttack()
    if not self.isHoldAttacking then return end

    self.isHoldAttacking = false
    self.holdAttackStarted = false
    self.animationLocked = true

    self:StopSawLoop()

    self:UpdateAnimList()

    self:PlayAnim("attack_end", 0.5, false, nil, false)
    self.animationUnlockTime = CurTime() + 0.5

    self:PlayAttackTransitionSound("chainsaw_sawtoidle")

    timer.Simple(0.6, function()
        if IsValid(self) and self:GetNWBool("chainsawon", false) and not self.isHoldAttacking then
            self:StartIdleLoop()
        end
    end)
end

function SWEP:CanBlock()

    if (self.lastStateChange or 0) + 1.5 > CurTime() then return false end

    if self.BaseClass and self.BaseClass.CanBlock then
        return self.BaseClass.CanBlock(self)
    end

    return false
end

function SWEP:CheckOvertake(target)
    if not SERVER then return false end
    if not IsValid(target) or not target:IsPlayer() then return false end

    local attacker = self:GetOwner()
    if not IsValid(attacker) or not attacker:IsPlayer() then return false end

    local targetWeapon = target:GetActiveWeapon()
    if not IsValid(targetWeapon) or not targetWeapon.ismelee then return false end

    local isBlocking = false
    if targetWeapon.GetIsBlocking then
        isBlocking = targetWeapon:GetIsBlocking()
    elseif targetWeapon.GetBlocking then
        isBlocking = targetWeapon:GetBlocking()
    end

    if not isBlocking then return false end

    if not attacker.organism or not target.organism or target.organism.godmode then return false end

    local attackerStamina = attacker.organism.stamina and attacker.organism.stamina[1] or 0
    local attackerAdrenaline = attacker.organism.adrenaline or 0
    local attackerCondition = attackerStamina + (attackerAdrenaline * 10)

    local defenderStamina = target.organism.stamina and target.organism.stamina[1] or 0
    local defenderAdrenaline = target.organism.adrenaline or 0
    local defenderCondition = defenderStamina + (defenderAdrenaline * 10)

    local conditionDiff = attackerCondition - defenderCondition
    if conditionDiff < 20 then return false end

    local baseChance = math.random(15, 25)
    local bonusChance = math.min(conditionDiff * 0.3, 20)
    local totalChance = baseChance + bonusChance

    if math.random(1, 100) > totalChance then return false end

    if targetWeapon.EndBlock then
        targetWeapon:EndBlock()
    end
    if targetWeapon.SetBlockCooldown then
        targetWeapon:SetBlockCooldown(CurTime() + 4.0)
    end

    local staminaPenalty = math.random(25, 40)
    target.organism.stamina.subadd = target.organism.stamina.subadd + staminaPenalty

    if target.organism then
        target.organism.stun = CurTime() + 1.5
    end

    if math.random(1, 100) <= math.random(30, 40) then
        timer.Simple(0.1, function()
            if IsValid(target) and IsValid(targetWeapon) then
                hg.drop(target)
            end
        end)

        local knockbackForce = (target:GetPos() - attacker:GetPos()):GetNormalized() * 200
        target:SetVelocity(knockbackForce + Vector(0, 0, 50))
    end

    attacker:EmitSound("physics/metal/metal_solid_impact_hard" .. math.random(1, 5) .. ".wav", 70, math.random(90, 110))
    target:EmitSound("physics/body/body_medium_break" .. math.random(2, 4) .. ".wav", 65, math.random(95, 105))

    if attacker.organism then
        attacker.organism.adrenalineAdd = math.min(attacker.organism.adrenalineAdd + 0.2, 4)
    end

    return true
end

function SWEP:PrimaryAttackAdd(ent)

    if hgIsDoor(ent) and math.random(7) > 3 then
        hgBlastThatDoor(ent, self:GetOwner():GetAimVector() * 50 + self:GetOwner():GetVelocity())
    end

    if ent:IsPlayer() then
        self:CheckOvertake(ent)
    end
end

function SWEP:PlayTurnOnSounds()

    if not self.soundTimers then
        self.soundTimers = {}
    end

    self:ClearSoundTimers()

    self.soundTimers["failedstart"] = timer.Simple(0.1, function()
        if IsValid(self) and IsValid(self:GetOwner()) then
            self:EmitSound("weapons/melee/chainsaw/chainsaw_failedstart.wav", 75, 100, 1, CHAN_WEAPON)
        end
    end)

    self.soundTimers["successstart"] = timer.Simple(0.2, function()
        if IsValid(self) and IsValid(self:GetOwner()) then
            self:EmitSound("weapons/melee/chainsaw/chainsaw_successstart.wav", 75, 100, 1, CHAN_WEAPON2)

            timer.Simple(0.1, function()
                if IsValid(self) and IsValid(self:GetOwner()) and self:GetNWBool("chainsawon", false) then
                    self:StartIdleLoop()
                end
            end)
        end
    end)
end

function SWEP:PlayTurnOffSounds()

    self:StopIdleLoop()
    self:StopSawLoop()

    if not self.soundTimers then
        self.soundTimers = {}
    end

    self:ClearSoundTimers()

    if IsValid(self) and IsValid(self:GetOwner()) then
        self:EmitSound("weapons/melee/chainsaw/chainsaw_turnoff.wav", 75, 100, 1, CHAN_WEAPON)
    end
end

function SWEP:StartIdleLoop()

    self:StopSawLoop()

    if not self.isPlayingIdleLoop then
        self.isPlayingIdleLoop = true
        if IsValid(self) and IsValid(self:GetOwner()) then

            self.idleLoopSound = CreateSound(self, "weapons/melee/chainsaw/chainsaw_idleloop.wav")
            if self.idleLoopSound then
                self.idleLoopSound:Play()
                self.idleLoopSound:SetSoundLevel(75)
            end
        end
    end
end

function SWEP:StopIdleLoop()
    if self.isPlayingIdleLoop then
        self.isPlayingIdleLoop = false
        if self.idleLoopSound then
            self.idleLoopSound:Stop()
            self.idleLoopSound = nil
        end
    end
end

function SWEP:StartSawLoop()

    self:StopIdleLoop()

    if not self.sawLoopSound then
        if IsValid(self) and IsValid(self:GetOwner()) then

            self.sawLoopSound = CreateSound(self, "weapons/melee/chainsaw/chainsaw_sawloop.wav")
            if self.sawLoopSound then
                self.sawLoopSound:Play()
                self.sawLoopSound:SetSoundLevel(75)
            end
        end
    end
end

function SWEP:StopSawLoop()
    if self.sawLoopSound then
        self.sawLoopSound:Stop()
        self.sawLoopSound = nil
    end
end

function SWEP:PlayAttackTransitionSound(soundName)
    if IsValid(self) and IsValid(self:GetOwner()) then
        self:EmitSound("weapons/melee/chainsaw/" .. soundName .. ".wav", 75, 100, 1, CHAN_ITEM)
    end
end

function SWEP:ClearSoundTimers()

    if not self.soundTimers then
        self.soundTimers = {}
        return
    end

    for name, timerRef in pairs(self.soundTimers) do
        if timer.Exists(timerRef) then
            timer.Remove(timerRef)
        end
    end
    self.soundTimers = {}
end

function SWEP:Holster(wep)

    self:StopIdleLoop()
    self:StopSawLoop()
    if self.soundTimers then
        self:ClearSoundTimers()
    end

    if self.BaseClass and self.BaseClass.Holster then
        return self.BaseClass.Holster(self, wep)
    end

    return true
end

function SWEP:OnDrop()
    if not SERVER then return end

    if self:GetNWBool("chainsawon", false) then

        local droppedEnt = self

        local hasIdleLoop = self.isPlayingIdleLoop and self.idleLoopSound
        local hasSawLoop = self.sawLoopSound

        if hasIdleLoop then
            timer.Simple(0.1, function()
                if IsValid(droppedEnt) then
                    droppedEnt.droppedIdleLoopSound = CreateSound(droppedEnt, "weapons/melee/chainsaw/chainsaw_idleloop.wav")
                    if droppedEnt.droppedIdleLoopSound then
                        droppedEnt.droppedIdleLoopSound:Play()
                        droppedEnt.droppedIdleLoopSound:SetSoundLevel(75)
                    end
                end
            end)
        end

        if hasSawLoop then
            timer.Simple(0.1, function()
                if IsValid(droppedEnt) then
                    droppedEnt.droppedSawLoopSound = CreateSound(droppedEnt, "weapons/melee/chainsaw/chainsaw_sawloop.wav")
                    if droppedEnt.droppedSawLoopSound then
                        droppedEnt.droppedSawLoopSound:Play()
                        droppedEnt.droppedSawLoopSound:SetSoundLevel(75)
                    end
                end
            end)
        end

        self.hasDroppedSounds = true
    end

    self:StopIdleLoop()
    self:StopSawLoop()

    if self.BaseClass and self.BaseClass.OnDrop then
        self.BaseClass.OnDrop(self)
    end
end

function SWEP:Equip(newOwner)
    if not SERVER then return end

    if self.hasDroppedSounds then
        if self.droppedIdleLoopSound then
            self.droppedIdleLoopSound:Stop()
            self.droppedIdleLoopSound = nil
        end
        if self.droppedSawLoopSound then
            self.droppedSawLoopSound:Stop()
            self.droppedSawLoopSound = nil
        end
        self.hasDroppedSounds = false

        if self:GetNWBool("chainsawon", false) then
            timer.Simple(0.1, function()
                if IsValid(self) and IsValid(newOwner) and self:GetOwner() == newOwner then
                    if not self.isHoldAttacking then
                        self:StartIdleLoop()
                    else
                        self:StartSawLoop()
                    end
                end
            end)
        end
    end

    if self.BaseClass and self.BaseClass.Equip then
        self.BaseClass.Equip(self, newOwner)
    end
end

function SWEP:OnRemove()

    self:StopIdleLoop()
    self:StopSawLoop()

    if self.droppedIdleLoopSound then
        self.droppedIdleLoopSound:Stop()
        self.droppedIdleLoopSound = nil
    end
    if self.droppedSawLoopSound then
        self.droppedSawLoopSound:Stop()
        self.droppedSawLoopSound = nil
    end

    if self.soundTimers then
        self:ClearSoundTimers()
    end

    if self.BaseClass and self.BaseClass.OnRemove then
        self.BaseClass.OnRemove(self)
    end
end

SWEP.AttackTimeLength = 0.155
SWEP.Attack2TimeLength = 0.01

SWEP.AttackRads = 95
SWEP.AttackRads2 = 0

SWEP.SwingAng = -165
SWEP.SwingAng2 = 0

SWEP.MinSensivity = 0.87
