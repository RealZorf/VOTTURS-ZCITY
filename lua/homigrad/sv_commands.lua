if SERVER then
    hg = hg or {}

    util.AddNetworkString("PunishLightningEffect")
    util.AddNetworkString("AnotherLightningEffect")
    util.AddNetworkString("PluvCommand")

    local ZC_GOD_MODEL = "models/player/jesus/jesus.mdl"
    local ZC_POWER_RECOIL_MUL = 0.25
    local ZC_POWER_MELEE_MAX_DISTANCE_SQR = 180 * 180
    local ZC_POWER_MELEE_FORCE = 22000
    local ZC_POWER_MELEE_UP_FORCE = 7000
    local ZC_POWER_MELEE_SWING_VELOCITY_MUL = 35
    local ZC_POWER_MELEE_HIT_COOLDOWN = 0.2
    local ZC_POWER_UP_VECTOR = Vector(0, 0, 1)
    local ZC_MIN_MODEL_SCALE = 0.1
    local ZC_MAX_MODEL_SCALE = 10

    local function ZC_NormalizeModelScale(scale)
        scale = tonumber(scale)
        if not scale then return nil end

        return math.Clamp(scale, ZC_MIN_MODEL_SCALE, ZC_MAX_MODEL_SCALE)
    end

    local function ZC_ApplyScaleToEntity(ent, scale)
        if not IsValid(ent) then return end

        if ent.SetNWFloat then
            ent:SetNWFloat("ZCModelScale", scale)
        end

        if not ent.SetModelScale then return end
        if ent.IsRagdoll and ent:IsRagdoll() then
            ent:SetModelScale(1, 0)
            if hg.ApplyRagdollPhysicsScale then
                hg.ApplyRagdollPhysicsScale(ent, scale)
            end

            return
        end

        ent:SetModelScale(scale, 0)

        if ent:IsPlayer() and hg.ApplyScaledPlayerHull then
            hg.ApplyScaledPlayerHull(ent, true)
        end
    end

    function hg.GetPlayerModelScale(ply)
        if not IsValid(ply) then return 1 end

        if isnumber(ply.ZCManualModelScale) then
            return math.Clamp(ply.ZCManualModelScale, ZC_MIN_MODEL_SCALE, ZC_MAX_MODEL_SCALE)
        end

        if isnumber(ply.HMCDProfessionModelScale) then
            return math.Clamp(ply.HMCDProfessionModelScale, ZC_MIN_MODEL_SCALE, ZC_MAX_MODEL_SCALE)
        end

        if isnumber(ply.HMCDTraitorRoleModelScale) then
            return math.Clamp(ply.HMCDTraitorRoleModelScale, ZC_MIN_MODEL_SCALE, ZC_MAX_MODEL_SCALE)
        end

        return 1
    end

    function hg.ApplyPlayerModelScale(ply)
        if not IsValid(ply) then return 1 end

        local scale = hg.GetPlayerModelScale(ply)
        ZC_ApplyScaleToEntity(ply, scale)

        if IsValid(ply.FakeRagdoll) then
            ZC_ApplyScaleToEntity(ply.FakeRagdoll, scale)
        end

        local death_ragdoll = ply.GetNWEntity and ply:GetNWEntity("RagdollDeath")
        if IsValid(death_ragdoll) then
            ZC_ApplyScaleToEntity(death_ragdoll, scale)
        end

        return scale
    end

    function hg.SetPlayerModelScale(ply, scale, scale_type)
        if not IsValid(ply) then return 1 end

        scale = ZC_NormalizeModelScale(scale) or 1

        if scale_type == "profession" then
            ply.HMCDProfessionModelScale = scale ~= 1 and scale or nil
        elseif scale_type == "traitor_role" then
            ply.HMCDTraitorRoleModelScale = scale ~= 1 and scale or nil
        elseif scale_type == "manual" then
            ply.ZCManualModelScale = scale ~= 1 and scale or nil
        end

        return hg.ApplyPlayerModelScale(ply)
    end

    local function ZC_HasPowerMelee(attacker)
        return IsValid(attacker)
            and attacker:IsPlayer()
            and attacker:Alive()
            and attacker.ZCPowerEnabled == true
            and attacker.organism
            and attacker.organism.superfighter == true
    end

    local function ZC_IsPowerMeleeInflictor(inflictor)
        if not IsValid(inflictor) then return false end

        if inflictor:GetClass() == "weapon_hands_sh" then
            return true
        end

        return inflictor:IsWeapon() and inflictor.ismelee == true
    end

    local function ZC_GetPowerMeleeVictim(target)
        if not IsValid(target) then return nil end

        if target:IsPlayer() then
            return target
        end

        if not target:IsRagdoll() then
            return nil
        end

        if not hg or not hg.RagdollOwner then
            return nil
        end

        local owner = hg.RagdollOwner(target)

        if not IsValid(owner) and target.GetNWEntity then
            owner = target:GetNWEntity("ply")
        end

        if IsValid(owner) and owner:IsPlayer() then
            return owner
        end

        return nil
    end

    local function ZC_IsPowerMeleeHit(attacker, target, dmginfo)
        if not ZC_HasPowerMelee(attacker) then return false end

        local victim = ZC_GetPowerMeleeVictim(target)
        if not IsValid(victim) or victim == attacker or not victim:Alive() then return false end

        local inflictor = dmginfo:GetInflictor()
        if not ZC_IsPowerMeleeInflictor(inflictor) then return false end

        if not (
            dmginfo:IsDamageType(DMG_CLUB)
            or dmginfo:IsDamageType(DMG_SLASH)
            or dmginfo:IsDamageType(DMG_CRUSH)
        ) then
            return false
        end

        local target_pos = target.WorldSpaceCenter and target:WorldSpaceCenter() or target:GetPos()
        if attacker:WorldSpaceCenter():DistToSqr(target_pos) > ZC_POWER_MELEE_MAX_DISTANCE_SQR then
            return false
        end

        return true, victim
    end

    local function ZC_GetPowerMeleeForce(attacker, victim, dmginfo)
        local force_direction = dmginfo:GetDamageForce()

        if force_direction:LengthSqr() <= 1 then
            force_direction = attacker:GetAimVector()
        else
            force_direction = force_direction:GetNormalized()
        end

        local towards_victim = victim:WorldSpaceCenter() - attacker:WorldSpaceCenter()
        if towards_victim:LengthSqr() > 1 then
            towards_victim:Normalize()

            if force_direction:Dot(towards_victim) < 0.15 then
                force_direction = towards_victim
            end
        end

        force_direction.z = math.max(force_direction.z, 0.2)
        force_direction:Normalize()

        return force_direction * ZC_POWER_MELEE_FORCE
            + ZC_POWER_UP_VECTOR * ZC_POWER_MELEE_UP_FORCE
            + attacker:GetVelocity() * ZC_POWER_MELEE_SWING_VELOCITY_MUL
    end

    local function ZC_ApplyPowerMeleeForceToRagdoll(ragdoll, force)
        if not IsValid(ragdoll) or not ragdoll:IsRagdoll() then return end

        for phys_id = 0, ragdoll:GetPhysicsObjectCount() - 1 do
            local phys = ragdoll:GetPhysicsObjectNum(phys_id)
            if not IsValid(phys) then continue end

            phys:Wake()
            phys:ApplyForceCenter(force * (phys_id == 0 and 1 or 0.35))
        end
    end

    local function ZC_TriggerPowerMeleeKnockback(attacker, target, victim, dmginfo)
        if not hg or not hg.GetCurrentCharacter or not hg.AddForceRag or not hg.Fake or not hg.LightStunPlayer then return end

        local now = CurTime()
        if (victim.ZCPowerMeleeHitCooldown or 0) > now then return end

        victim.ZCPowerMeleeHitCooldown = now + ZC_POWER_MELEE_HIT_COOLDOWN

        local force = ZC_GetPowerMeleeForce(attacker, victim, dmginfo)
        local current_character = hg.GetCurrentCharacter(victim)
        local should_fake = not IsValid(current_character) or current_character == victim

        if should_fake then
            hg.AddForceRag(victim, 0, force, 0.5)
            hg.AddForceRag(victim, 1, force * 0.65, 0.5)
            hg.AddForceRag(victim, 2, force * 0.35, 0.5)
            hg.Fake(victim)
        elseif target:IsRagdoll() then
            ZC_ApplyPowerMeleeForceToRagdoll(target, force)
        end

        hg.LightStunPlayer(victim, 1.5)

        if not should_fake then return end

        timer.Simple(0, function()
            if not IsValid(victim) then return end

            local ragdoll = hg.GetCurrentCharacter(victim)
            if IsValid(ragdoll) and ragdoll ~= victim and ragdoll:IsRagdoll() then
                ZC_ApplyPowerMeleeForceToRagdoll(ragdoll, force)
            elseif victim:Alive() then
                victim:SetVelocity(force * 0.02)
            end
        end)
    end

    local function ZC_ApplyPowerState(ply)
        if not IsValid(ply) or not ply.organism then return end

        ply.organism.superfighter = true
        ply.organism.recoilmul = ZC_POWER_RECOIL_MUL
    end

    local function ZC_RemovePowerState(ply)
        if not IsValid(ply) or not ply.organism then return end

        ply.organism.superfighter = ply.ZCPowerStoredSuperfighter == true
        ply.organism.recoilmul = ply.ZCPowerStoredRecoilMul or 1
    end

    local function ZC_UpdateGodMode(ply)
        if not ply:HasGodMode() then ply:GodEnable() end

        if string.lower(ply:GetModel()) ~= ZC_GOD_MODEL then
            local look = {model = ply:GetModel(), skin = ply:GetSkin(), accessories = ply:GetNetVar("Accessories"), bodygroups = {}, materials = {}}
            for _, bodygroup in ipairs(ply:GetBodyGroups()) do look.bodygroups[bodygroup.id] = ply:GetBodygroup(bodygroup.id) end
            for i = 0, #ply:GetMaterials() - 1 do look.materials[i] = ply:GetSubMaterial(i) end
            ply.ZCGodLook = look

            ply:SetNetVar("Accessories", {})
            ply:SetSubMaterial()
            ply:SetModel(ZC_GOD_MODEL)
            hg.ApplyPlayerModelScale(ply)
        end

        if not zb.HasAccess(ply, "tool toggle") then return end

        for _, class in ipairs({"weapon_physgun", "gmod_tool", "gmod_camera"}) do
            if ply:HasWeapon(class) then continue end

            local wep = ply:Give(class, true)
            if not IsValid(wep) then continue end
            wep.ZCAdminTool = true
            wep.NoDrop = true
        end
    end

    local function ZC_SaveGodState(ply)
        local active = ply:GetActiveWeapon()
        local state = {
            class = ply.PlayerClassName or "none",
            org = table.Copy(ply.organism),
            health = ply:Health(),
            ammo = ply:GetAmmo(),
            armors = table.Copy(ply.armors or {}),
            armorsHealth = table.Copy(ply.armors_health or {}),
            inventory = table.Copy(ply.inventory or {}),
            active = IsValid(active) and not active.ZCAdminTool and active:GetClass() or "weapon_hands_sh",
            weapons = {}
        }
        state.org.godmode = nil

        for _, wep in ipairs(ply:GetWeapons()) do
            if wep.ZCAdminTool then continue end
            local info = wep.GetInfo and wep:GetInfo()
            state.weapons[wep:GetClass()] = {info = istable(info) and table.Copy(info), clip1 = wep:Clip1(), clip2 = wep:Clip2()}
        end

        ply.ZCGodState = state
    end

    local function ZC_RestoreGodState(ply, state)
        if (ply.PlayerClassName or "none") ~= state.class then
            ply:SetPlayerClass(state.class, {bNoEquipment = true, bRestored = true})
        end

        for _, wep in ipairs(ply:GetWeapons()) do
            if not state.weapons[wep:GetClass()] and wep:GetClass() ~= "weapon_hands_sh" then ply:StripWeapon(wep:GetClass()) end
        end

        ply:SetSuppressPickupNotices(true)
        for class, saved in pairs(state.weapons) do
            local wep = ply:GetWeapon(class)
            if not IsValid(wep) then wep = ply:Give(class, true) end
            if not IsValid(wep) then continue end

            if saved.info and wep.SetInfo then wep:SetInfo(saved.info) end
            wep:SetClip1(saved.clip1)
            wep:SetClip2(saved.clip2)
        end
        ply:SetSuppressPickupNotices(false)

        ply:RemoveAllAmmo()
        for id, count in pairs(state.ammo) do ply:SetAmmo(count, id) end

        local inv = state.inventory
        for class, wep in pairs(inv.Weapons or {}) do
            if not isentity(wep) then continue end
            wep = ply:GetWeapon(class)
            inv.Weapons[class] = IsValid(wep) and wep or nil
        end
        inv.Ammo = ply:GetAmmo()
        ply.inventory = inv
        ply:SetNetVar("Inventory", inv)

        ply.armors = state.armors
        ply.armors_health = state.armorsHealth
        ply:SyncArmor()

        local org = ply.organism
        hg.organism.Clear(org)
        for key in pairs(org) do org[key] = nil end
        for key, value in pairs(state.org) do org[key] = value end
        ply:SetHealth(state.health)
        ply:SetNetVar("wounds", org.wounds)
        ply:SetNetVar("arterialwounds", org.arterialwounds)
        ply:SetNetVar("handcuffed", org.handcuffed or false)
        ply.fullsend = true
        hg.send_bareinfo(org)
        hg.send_organism(org, ply)

        ply:SelectWeapon(state.active)
    end

    function hg.SetGodMode(ply, enabled)
        local org = ply.organism
        if not org or tobool(org.godmode) == enabled then return end

        ply:SetNWBool("ZCGod", enabled)

        if enabled then
            if ply:Alive() then ZC_SaveGodState(ply) end
            org.godmode = true
            ply:SetNWBool("MouthTaped", false)
            ply:Extinguish()
            hg.organism.Clear(org)
            if ply.ZCPowerEnabled then ZC_ApplyPowerState(ply) end
            if not ply:Alive() then return end

            if not ply:InVehicle() then hg.FakeUp(ply, true, true) end
            ZC_UpdateGodMode(ply)
            return
        end

        local state, look = ply.ZCGodState, ply.ZCGodLook
        ply.ZCGodState = nil
        ply.ZCGodLook = nil
        org.godmode = nil
        ply:GodDisable()
        ply.ULXHasGod = nil
        if not ply:Alive() then return end

        for _, wep in ipairs(ply:GetWeapons()) do
            if wep.ZCAdminTool then ply:StripWeapon(wep:GetClass()) end
        end

        if not ply:HasWeapon("weapon_hands_sh") then ply:Give("weapon_hands_sh") end

        if state then
            ZC_RestoreGodState(ply, state)
        else
            hg.RenewInv(ply)
            ply:SelectWeapon("weapon_hands_sh")
        end

        if ply.ZCPowerEnabled then ZC_ApplyPowerState(ply) end

        if look then
            ply:SetSubMaterial()
            ply:SetModel(look.model)
            ply:SetSkin(look.skin)
            for id, value in pairs(look.bodygroups) do ply:SetBodygroup(id, value) end
            for id, material in pairs(look.materials) do ply:SetSubMaterial(id, material) end
            ply:SetNetVar("Accessories", look.accessories or {})
        end

        hg.ApplyPlayerModelScale(ply)
    end

    local plyMeta = FindMetaTable("Player")
    local SetVelocity = FindMetaTable("Entity").SetVelocity
    function plyMeta:SetVelocity(velocity)
        if self.organism and self.organism.godmode and GetPredictionPlayer() ~= self then return end
        SetVelocity(self, velocity)
    end

    function hg.SetPower(ply, enabled)
        local org = ply.organism
        if not org or (ply.ZCPowerEnabled == true) == enabled then return end

        if enabled then
            ply.ZCPowerStoredSuperfighter = org.superfighter == true
            ply.ZCPowerStoredRecoilMul = org.recoilmul or 1
            ply.ZCPowerEnabled = true
            ZC_ApplyPowerState(ply)
            return
        end

        ply.ZCPowerEnabled = nil
        ZC_RemovePowerState(ply)
        ply.ZCPowerStoredSuperfighter = nil
        ply.ZCPowerStoredRecoilMul = nil
    end

    timer.Create("ZC_GodModePersist", 1, 0, function()
        for _, ply in player.Iterator() do
            if not ply.organism or not ply.organism.godmode or not ply:Alive() then continue end
            ZC_UpdateGodMode(ply)

            if not ply.ZCGodState and zb and zb.ROUND_STATE == 1 and CurTime() > math.max(ply.ZCGodSpawnTime or 0, zb.ROUND_BEGIN or 0) + 1 then
                ZC_SaveGodState(ply)
            end
        end
    end)

    hook.Add("Player Spawn", "ZC_GodModeNewLoadout", function(ply)
        if OverrideSpawn then return end
        ply.ZCGodState = nil
        ply.ZCGodSpawnTime = CurTime()
    end)

    hook.Add("ZB_PreRoundStart", "ZC_GodModeNewLoadout", function()
        for _, ply in player.Iterator() do ply.ZCGodState = nil end
    end)

    hook.Add("PlayerSpawn", "ZC_PowerPersist", function(ply)
        if not IsValid(ply) or not ply.ZCPowerEnabled then return end

        timer.Simple(0, function()
            if not IsValid(ply) or not ply.ZCPowerEnabled then return end
            ZC_ApplyPowerState(ply)
        end)
    end)

    hook.Add("PlayerSpawn", "ZC_ModelScalePersist", function(ply)
        if not IsValid(ply) then return end
        if not isnumber(ply.ZCManualModelScale) and not isnumber(ply.HMCDProfessionModelScale) then return end

        timer.Simple(0, function()
            if not IsValid(ply) then return end
            hg.ApplyPlayerModelScale(ply)
        end)
    end)

    hook.Add("EntityTakeDamage", "ZC_PowerMeleeKnockback", function(target, dmginfo)
        local attacker = dmginfo:GetAttacker()
        local is_power_melee_hit, victim = ZC_IsPowerMeleeHit(attacker, target, dmginfo)

        if not is_power_melee_hit then return end
        ZC_TriggerPowerMeleeKnockback(attacker, target, victim, dmginfo)
    end)

end
