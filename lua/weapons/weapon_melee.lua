if SERVER then AddCSLuaFile() end
SWEP.PrintName = "Combat Knife"
SWEP.Instructions = "A military grade combat knife designed to neutralize the enemy during combat operations and special operations."
SWEP.Category = "Weapons - Melee"
SWEP.Instructions = "This is your trusty carbon-steel fixed-blade knife.\n\nLMB to attack.\nR + LMB to change attack mode.\nRMB to block."
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Slot = 1

SWEP.Weight = 0
SWEP.weight = 0.4
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"
SWEP.WorldModel = "models/weapons/combatknife/tactical_knife_iw7_wm.mdl"
SWEP.WorldModelReal = "models/weapons/combatknife/tactical_knife_iw7_vm.mdl"
SWEP.WorldModelExchange = false
SWEP.ViewModel = ""
SWEP.HoldType = "knife"

function SWEP:CanPrimaryAttack()
    if not self.StabModes then return true end
    if hg.KeyDown(self:GetOwner(), IN_RELOAD) then return false end
    if not self:GetNetVar("mode") then return true end

    self.allowsec = true
    self:SecondaryAttack(true)
    self.allowsec = nil
    return false
end

function SWEP:IsSprinting()
    local owner = self:GetOwner()
    if not IsValid(owner) then return false end
    if not owner.IsSprinting then return false end
    if owner:IsSprinting() and hg.GetCurrentCharacter(owner):IsPlayer() then return true end
end

function SWEP:CanSecondaryAttack()
	return not self.StabModes or self.allowsec
end

function SWEP:Reload()
    if CLIENT or not self.StabModes or not self:GetOwner():KeyPressed(IN_ATTACK) then return end
    self:SetNetVar("mode", not self:GetNetVar("mode"))
    self:GetOwner():ChatPrint("Changed mode to " .. (self:GetNetVar("mode") and "slash." or "stab."))
end

SWEP.ismelee = true
SWEP.ismelee2 = true

SWEP.AttackTime = 0.2
SWEP.DrawAnimTime = 1.25
SWEP.EquipTime = 1
SWEP.AnimTime1 = 0.7
SWEP.WaitTime1 = 0.5
SWEP.AttackLen1 = 55

SWEP.Attack2Time = 0.1
SWEP.AnimTime2 = 0.6
SWEP.WaitTime2 = 0.4
SWEP.AttackLen2 = 45

SWEP.DamageType = DMG_SLASH
SWEP.DamagePrimary = 15
SWEP.DamageSecondary = 8

SWEP.ChopPower = 0
SWEP.ThroatCutChance = 0

SWEP.PenetrationPrimary = 8
SWEP.PenetrationSecondary = 4

SWEP.MaxPenLen = 6

SWEP.NoReverse = false

SWEP.PenetrationSizePrimary = 0.75
SWEP.PenetrationSizeSecondary = 2.5

SWEP.StaminaPrimary = 10
SWEP.StaminaSecondary = 8.5

SWEP.BlockTier = 1
SWEP.MeleeMaterial = "metal"
SWEP.BlockImpactSound = "physics/metal/metal_solid_impact_bullet1.wav"
SWEP.ParryWindow = 0.35
SWEP.BlockPos = Vector(-4, 8, -2)
SWEP.BlockAng = Angle(0, 0, -30)

SWEP.ViewPunch1 = Angle(2,0,0)


SWEP.weaponPos = Vector(2,0.1,-0.8)
SWEP.weaponAng = Angle(180,90,90)

SWEP.AnimList = {
    ["idle"] = "vm_knifeonly_idle",
    ["deploy"] = "vm_knifeonly_raise",
    ["attack"] = "vm_knifeonly_stab",
    ["attack2"] = "vm_knifeonly_swipe",
}

SWEP.Attack_Charge_Begin = "Attack_Charge_Begin"
SWEP.Attack_Charge_Idle = "Attack_Charge_Idle"
SWEP.Attack_Charge_End = "Attack_Charge_End"

SWEP.HeavyAttackDamageMul = 2.0
SWEP.HeavyAttackWaitTime = 1.0
SWEP.HeavyAttackAnimTimeBegin = 1.0
SWEP.HeavyAttackAnimTimeIdle = 0.5
SWEP.HeavyAttackAnimTimeEnd = 1.5

SWEP.HeavyAttackStamina = 24
SWEP.HeavyAttackDelay = 0.35
SWEP.HeavyAttackTimeLength = 0.15
SWEP.HeavyAttackMaxChargeTime = 2.0
SWEP.HeavyAttackAfterGetupCooldown = 2.0

SWEP.HeavyAttackSwingAng = -90
SWEP.HeavyAttackRads = 65

SWEP.CanHeavyAttack = false
SWEP.ShakePos = Vector()
SWEP.ShakeAng = Angle()
local MELEE_GLOBAL_KNOCKBACK_MUL = 0.7
local MELEE_GLOBAL_ACCURACY_MUL = 0.75

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/hud/tfa_iw7_tactical_knife")
	SWEP.IconOverride = "entities/zcity/weapon_melee.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.AttackSwing = "weapons/slam/throw.wav"
SWEP.AttackHit = "snd_jack_hmcd_knifehit.wav"
SWEP.Attack2Hit = "snd_jack_hmcd_knifehit.wav"
SWEP.AttackHitFlesh = "snd_jack_hmcd_knifestab.wav"
SWEP.Attack2HitFlesh = "snd_jack_hmcd_slash.wav"
SWEP.DeploySnd = "snd_jack_hmcd_knifedraw.wav"

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false


SWEP.HoldPos = Vector(-10,3,-2)
SWEP.HoldAng = Angle(-10,5,0)
SWEP.HeavyChargeHoldPos = Vector(0,0,0)
SWEP.HeavyChargeHoldAng = Angle(0,0,0)
SWEP.HeavyBladePos = Vector(0,0,0)
SWEP.HeavyChargeStaminaDrainPerSecond = 8

SWEP.basebone = 1


SWEP.WorkWithFake = true

function SWEP:SetHold(value)
    self:SetWeaponHoldType(value)
    self:SetHoldType(value)
    self.holdtype = value
end

function SWEP:KeyDown(key)
	return hg.KeyDown(self:GetOwner(),key)
end

function SWEP:IsEquipLocked()
    return (self.EquipLockEnd or 0) > CurTime() or self:GetOwner().ZCSearch ~= nil
end

function SWEP:InUse()
	local ply = self:GetOwner()

    if !IsValid(ply) then return false end

    local ent = IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or ply
	local org = ply.organism

	local power = ply:GetNWFloat("power", 1)

	if power < 0.4 and ent != ply then
		return false
	end

	return ( ((not ply.InVehicle || !ply:InVehicle()) and !hg.RagdollCombatInUse(ply)) && self:KeyDown(IN_USE)) || ((ply.InVehicle && ply:InVehicle() or hg.RagdollCombatInUse(ply) or ent == ply) && not self:KeyDown(IN_USE)) || (IsValid(ply.OldRagdoll))
end

SWEP.modelscale = 1
SWEP.modelscale2 = 1
if CLIENT then
	function SWEP:GetWM()
        if IsValid(self.worldModel) then
            return self.worldModel
        else
            self.worldModel = ClientsideModel(self.WorldModel)
            self.worldModel:SetNoDraw(true)
            self.worldModel:SetupBones()
            local model = self.worldModel
            self:CallOnRemove("remove_worldmodel1",function()
                if IsValid(model) then
                    model:Remove()
                    model = nil
                end
            end)
        end
		return self.worldModel
	end

	local npcang = Angle(0, 0, 180)
    function SWEP:DrawWorldModel()
		local ent = self:GetOwner()
        if not IsValid(ent) then
            self:DrawWorldModel2()
        end

        if ent:IsNPC() then
			local RHand = ent:LookupBone("ValveBiped.Bip01_R_Hand")
			if not RHand then return end
			local matrixR = ent:GetBoneMatrix(RHand) or ent:GetBoneMatrix(ent:LookupBone("ValveBiped.Bip01_R_Forearm"))
			if not matrixR then

				return
			end

			matrixR:Rotate(npcang)

			if not IsValid(self.NPCworldModel) then
				self.NPCworldModel = ClientsideModel(self.WorldModelExchange and self.WorldModelExchange or self.WorldModel)
				self:CallOnRemove("remove_npcworldmodel1",function()
					if IsValid(self.NPCworldModel) then
						self.NPCworldModel:Remove()
						self.NPCworldModel = nil
					end
				end)
			end

			local WorldModel = self.NPCworldModel
			WorldModel:SetNoDraw(true)
			WorldModel:SetModelScale(self.modelscale2)
			WorldModel:SetRenderOrigin(matrixR:GetTranslation())
			WorldModel:SetRenderAngles(matrixR:GetAngles())
            WorldModel:SetPos(matrixR:GetTranslation())
            WorldModel:SetAngles(matrixR:GetAngles())
			WorldModel:SetupBones()
			WorldModel:DrawModel()
        end
    end

    
	function SWEP:DrawWorldModel2(poseOnly)
		local owner = self:GetOwner()

        if not IsValid(self.worldModel) then
            self.worldModel = self:GetWM()
        end

        self.worldModel:SetNoDraw(true)

        if IsValid(owner) and (not owner.shouldTransmit or owner.NotSeen) then return end
        if not IsValid(owner) and (not self.shouldTransmit or self.NotSeen) then return end

		local WorldModel = self.worldModel

        self.worldModel:SetModelScale(self.modelscale2)
        local ent = hg.GetCurrentCharacter(owner)

        local inuse = self:InUse()

        if IsValid(owner) then

            if not self.cycling then
                local dtime = SysTime() - (self.lasthuyhuy or SysTime())
                self.lasthuyhuy = SysTime()

                if self.stopanim and self.stopanim > 0 then
                    self.animtime = self.animtime + dtime * game.GetTimeScale()
                    self.stopanim = self.stopanim - dtime * game.GetTimeScale()
                else
                    self.stopanim = nil
                end

                local timing = (1 - math.Clamp((self.animtime - CurTime()) / self.animspeed, 0, 1))
                timing = self.reverseanim and (1 - timing) or timing
                WorldModel:SetCycle(timing)

                if self.callback and timing == ((not self.reverseanim) and 1 or 0) then
                    self.callback(self)
                    self.callback = nil
                end
            else
                local timing = ((CurTime() - (self.animtime - self.animspeed))%self.animspeed) / self.animspeed
                WorldModel:SetCycle(timing)
            end

            if WorldModel:GetModel() ~= self.WorldModelReal then WorldModel:SetModel(self.WorldModelReal) end

            local pos, ang = self:ModelAnim(WorldModel)

            self.ShakePos = LerpVector(FrameTime() * 15, self.ShakePos, vector_origin)
            self.ShakeAng = LerpAngle(FrameTime() * 15, self.ShakeAng, angle_zero)

            pos = pos + self.ShakePos
            ang = ang + self.ShakeAng

			WorldModel:SetRenderOrigin(pos)
			WorldModel:SetRenderAngles(ang)
            WorldModel:SetPos(pos)
            WorldModel:SetAngles(ang)
		else
            if WorldModel:GetModel() ~= self.WorldModel then WorldModel:SetModel(self.WorldModel) end
            WorldModel:SetSequence(0)

            WorldModel:SetRenderOrigin(self:GetPos())
			WorldModel:SetRenderAngles(self:GetAngles())
            WorldModel:SetPos(self:GetPos())
            WorldModel:SetAngles(self:GetAngles())
		end

        WorldModel:SetupBones()

        if IsValid(owner) and !inuse then
            local bon = ent:LookupBone("ValveBiped.Bip01_R_Hand")
            if not bon then return end
            local mat = ent:GetBoneMatrix(bon)
            if not mat then return end

            local pos, ang = mat:GetTranslation(), mat:GetAngles()

            WorldModel:SetRenderOrigin(pos)
			WorldModel:SetRenderAngles(ang)
            WorldModel:SetPos(pos)
            WorldModel:SetAngles(ang)

            local bon = WorldModel:LookupBone("ValveBiped.Bip01_R_Hand")
            if not bon then return end
            local matW = WorldModel:GetBoneMatrix(bon)

            if !matW then return end

            local invmat = mat * matW:GetInverse()

            for i = 0, WorldModel:GetBoneCount() - 1 do
                local mata = WorldModel:GetBoneMatrix(i)
                if !mata then continue end
                mata = invmat * mata
                WorldModel:SetBoneMatrix(i, mata)
            end
        end

        if poseOnly then return end

        if not self.WorldModelExchange then
            WorldModel:DrawModel()
        end

        if IsValid(self.worldModel) and self.WorldModelExchange then
            if not IsValid(self.worldModel2) then
                self.worldModel2 = ClientsideModel(self.WorldModelExchange)
                self.worldModel2:SetNoDraw(true)
                self.worldModel2:SetupBones()
                local model = self.worldModel2

                self:CallOnRemove("remove_worldmodel2",function()
                    if IsValid(model) then
                        model:Remove()
                        model = nil
                    end
                end)
            end

            self.worldModel2:SetNoDraw(true)

            local pos,ang = self.worldModel:GetPos(),self.worldModel:GetAngles()
            local huy = self.worldModel:GetModel() == self.WorldModelReal

            if (IsValid(self:GetOwner()) or self.DontChangeDropped) then
                local mat = self.worldModel:GetBoneMatrix(self.basebone or 1)
                pos,ang = LocalToWorld(self.weaponPos,self.weaponAng,huy and mat and mat:GetTranslation() or self.worldModel:GetPos(),huy and mat and mat:GetAngles() or self.worldModel:GetAngles())

                if self.HeavyBladeTurn then
                    self.BladeTurn = LerpFT(0.15, self.BladeTurn or 0, self:GetChargeState() > 0 and 1 or 0)
                    pos,ang = LocalToWorld(self.HeavyBladePos * self.BladeTurn,self.HeavyBladeTurn * self.BladeTurn,pos,ang)
                end
            end

            self.worldModel2:SetModelScale(self.modelscale)
            self.worldModel2:SetRenderOrigin(pos)
            self.worldModel2:SetRenderAngles(ang)
            self.worldModel2:SetPos(pos)
            self.worldModel2:SetAngles(ang)
            self.worldModel2:SetupBones()
            self.worldModel2:DrawModel()
        end

		if(self.DrawPostWorldModel)then
			self:DrawPostWorldModel()
		end

        if self:WaterLevel() > 0 then
            ClearDecalToEnt(IsValid(self.worldModel2) and self.worldModel2 or self.worldModel, self:EntIndex())
        end
	end
end

local addAng = Angle()
local addPos = Vector()


local addPosLerp = Vector()
local addAngLerp = Angle()

SWEP.BlockPushPos = Vector(0,0,0)
SWEP.BlockPushVel = Vector(0,0,0)
SWEP.BlockPushAng = Angle(0,0,0)
SWEP.BlockPushAngVel = Angle(0,0,0)

function SWEP:AddBlockPush(normal)

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local eyeAng = ply:EyeAngles()
    local localDir = WorldToLocal(ply:GetPos() + normal * 10, Angle(0,0,0), ply:GetPos(), eyeAng)
    localDir:Normalize()

    self.BlockPushEnd = CurTime() + 1.5
    self.BlockPushVel = self.BlockPushVel + localDir * 40

    self.BlockPushAngVel = self.BlockPushAngVel + Angle(math.Rand(-20,20), math.Rand(-10,10), math.Rand(-20,20))
end

function SWEP:UpdateBlockPush()
    local dt = FrameTime()

    local stiffness = 100
    local damping = 10

    local force = -self.BlockPushPos * stiffness
    self.BlockPushVel = self.BlockPushVel + force * dt
    self.BlockPushVel = self.BlockPushVel - self.BlockPushVel * damping * dt
    self.BlockPushPos = self.BlockPushPos + self.BlockPushVel * dt

    local torque = -self.BlockPushAng * stiffness
    self.BlockPushAngVel = self.BlockPushAngVel + torque * dt
    self.BlockPushAngVel = self.BlockPushAngVel - self.BlockPushAngVel * damping * dt
    self.BlockPushAng = self.BlockPushAng + self.BlockPushAngVel * dt
end

function SWEP:CustomBlockAnim(addPosLerp, addAngLerp)
    return false
end

SWEP.SuicidePos = Vector(5, -24, 5)
SWEP.SuicideAng = Angle(0, 90, 20)
SWEP.SuicideCutVec = Vector(2, -5, 6)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5

SWEP.CanSuicide = false

function SWEP:ModelAnim(model, pos, ang)
    local owner = self:GetOwner()

    if !IsValid(owner) or !owner:IsPlayer() then return end

    local ent = hg.GetCurrentCharacter(owner)
    local tr = hg.eyeTrace(owner, 20, ent)
    local eyeAng = owner:EyeAngles()

    local vel = ent:GetVelocity()
    local vellen = vel:Length()

    local vellenlerp = self.velocityAdd and self.velocityAdd:Length() or vellen

    if !tr then return end

    if CLIENT and (self.BlockPushEnd or 0) > CurTime() then
        self:UpdateBlockPush()
        addPos:Add(self.BlockPushPos)
        addAng:Add(self.BlockPushAng)
    end

    local dtime = SysTime() - (self.timetick2 or SysTime() + 0.015)

    self.walkLerped = LerpFT(0.1, self.walkLerped or 0, (owner:InVehicle()) and 0 or vellenlerp * 200)
	self.walkTime = self.walkTime or 0

	local walk = math.Clamp(self.walkLerped / 200, 0, 1)

	self.walkTime = self.walkTime + walk * dtime * 7 * game.GetTimeScale() * (owner:OnGround() and 1 or 0)

    self.velocityAdd = self.velocityAdd or Vector()
    self.velocityAddVel = self.velocityAddVel or Vector()

    self.velocityAddVel = LerpFT(0.9, self.velocityAddVel * 0.99, -vel * 0.01)
    self.velocityAddVel[3] = self.velocityAddVel[3]

    self.velocityAdd = LerpFT(0.03, self.velocityAdd, self.velocityAddVel)

	local huy = self.walkTime

	local x, y = math.cos(huy) * math.sin(huy) * walk + math.cos(CurTime() * 5) * walk * math.sin(CurTime() * 2) * 0.5, math.sin(huy) * walk * 1 + math.sin(CurTime() * 5) * walk * math.cos(CurTime() * 4) * 0.5

    addPos:Zero()
    addAng:Zero()
    addPosLerp:Zero()
    addAngLerp:Zero()

    addPosLerp.z = addPosLerp.z + ((hg.KeyDown(owner, IN_DUCK)) and -2 or 0)

    if self.CanHeavyAttack and self:IsCharging() then
        addPosLerp:Add(self.HeavyChargeHoldPos)
        addAngLerp:Add(self.HeavyChargeHoldAng)
    end

    if not self:CustomBlockAnim(addPosLerp, addAngLerp) and self:GetBlocking() then
        addPosLerp:Add(self.BlockPos)
        addAngLerp:Add(self.BlockAng)
    end

    if owner:GetNWFloat("InLegKick",0) > CurTime() + 0.1 then
       addAngLerp.p = addAngLerp.p - math.min(math.abs(math.max(eyeAng.p,0)),25)
    end

    addPosLerp.x = addPosLerp.x - 20 * math.max(0.5 - tr.Fraction,0)

    if self.CanSuicide and owner.suiciding then
        addPosLerp:Set(self.SuicidePos)
        addAngLerp:Set(self.SuicideAng)
    end

    self.lerpedAddPos = LerpFT(0.06, self.lerpedAddPos or Vector(), addPosLerp)
    self.lerpedAddAng = LerpFT(0.06, self.lerpedAddAng or Angle(), addAngLerp)

    if self:IsLocal() then
        addPos.z = x * 2 * vellenlerp * 0.3 - vellenlerp * 1
        addPos.y = y * 2 * vellenlerp * 0.3

        addAng.z = -x * 2
        addAng.y = -y * 2

        addPos.y = addPos.y - angle_difference.y * 2
        addAng.y = addAng.y + angle_difference.y * 4

        addPos.z = addPos.z + angle_difference.p * 2
        addAng.p = addAng.p + angle_difference.p * 4

        addAng.p = addAng.p + math.cos(CurTime() * 2) * 1

        addPos.x = addPos.x + eyeAng[1] * 0.05

        local veldot = self.velocityAdd:Dot(eyeAng:Right())

        addAng.r = addAng.r - veldot * 5 + math.cos(CurTime() * 5) * walk * 2 - angle_difference.y * 2

    end

    self.lastAddPos = addPos

    local hpos = self.HoldPos
    local hang = self.HoldAng

    if self.SuicideStart and self.SuicideStart + self.SuicideTime > CurTime() then
        local animpos = (1 - math.Clamp((self.SuicideStart + self.SuicideTime - CurTime()) / self.SuicideTime, 0, 1))
        animpos = math.ease.OutElastic(animpos)

        addPos:Add(self.SuicideCutVec * animpos)
        addAng:Add(self.SuicideCutAng * animpos)
    end

    if self.cutthroat then
        local animpos = math.Clamp((self.cutthroat - CurTime() + 1) / 1, 0, 1)
        animpos = math.ease.InOutCubic(animpos)
        addPos:Add(self.SuicideCutVec * animpos)
        addAng:Add(self.SuicideCutAng * animpos)
    end

    local pos, ang = LocalToWorld(hpos + addPos + self.lerpedAddPos, hang + addAng + self.lerpedAddAng, tr.StartPos + self.velocityAdd, eyeAng)

	self.timetick2 = SysTime()

    return pos, ang
end


SWEP.FakeViewBobBone = "ValveBiped.Bip01_R_Hand"
SWEP.FakeVPShouldUseHand = false
SWEP.FakeViewBobBaseBone = "ValveBiped.Bip01_R_Forearm"


function SWEP:Camera(eyePos, eyeAng, view, vellen)
    self:DrawWorldModel2(true)

    local WorldModel = self.worldModel

    if not IsValid(WorldModel) then return end

    local camBone = (WorldModel:LookupBone(self.FakeViewBobBone) or (self.FakeVPShouldUseHand and WorldModel:LookupBone("ValveBiped.Bip01_R_Hand") or WorldModel:LookupBone("Weapon"))) or WorldModel:LookupBone("ValveBiped.Bip01_R_Hand")

    if camBone then
        local matrix = WorldModel:GetBoneMatrix(camBone)

        if matrix then
            local gAngles = matrix:GetAngles()
            local _,gAngles = WorldToLocal(vector_origin, gAngles, eyePos, eyeAng)
            self.OldAngPunch = self.OldAngPunch or gAngles
            local punch = ( self.OldAngPunch - gAngles ) / (self.ViewPunchDiv or 120)

            self.punch = punch

            ViewPunch( punch )

            self.OldAngPunch = gAngles
        end
    end

    local owner = self:GetOwner()
    if not owner.InVehicle then return end

    view.origin = eyePos - (angle_difference_localvec * 150) - (position_difference * 0.5)
    view.angles = eyeAng

    local lpos = self.lastAddPos or vector_origin

    return view
end

local ang180, ang1 = Angle(0,180,0), Angle(-135,-90,0)
function SWEP:SetHandPos(noset)
	local ply = self:GetOwner()
	local owner = self:GetOwner()

    self.rhandik = false
	self.lhandik = false

    if not IsValid(ply) or not IsValid(self.worldModel) then return end
    if not ply.shouldTransmit or ply.NotSeen then return end

    local ent = hg.GetCurrentCharacter(ply)
    if not IsValid(ent) then return end

	local bones = hg.TPIKBonesLH

    local ply_spine_index = ent:LookupBone("ValveBiped.Bip01_Spine4")
    if !ply_spine_index then return end
    local ply_spine_matrix = ent:GetBoneMatrix(ply_spine_index)
    if !ply_spine_matrix then return end
    local wmpos = ply_spine_matrix:GetTranslation()

	local wm = self:GetWM()
	if !IsValid(wm) then return end

	self.rhandik = self.setrh and IsValid(owner)
	self.lhandik = self.setlh and IsValid(owner) and ((ply:GetTable().ChatGestureWeight or 0) < 0.1) and hg.CanUseLeftHand(ply) and !(owner.suiciding and self.SuicideNoLH)

    local rhmat, lhmat = ent:GetBoneMatrix(ent:LookupBone("ValveBiped.Bip01_R_Hand")), ent:GetBoneMatrix(ent:LookupBone("ValveBiped.Bip01_L_Hand"))

	ply.rhold = rhmat
	ply.lhold = lhmat

	if self.lhandik and self:InUse() then
		for _, bone in ipairs(bones) do
			local wm_boneindex = wm:LookupBone(bone)
			if !wm_boneindex then continue end
			local wm_bonematrix = wm:GetBoneMatrix(wm_boneindex)
			if !wm_bonematrix then continue end

			local ply_boneindex = ent:LookupBone(bone)
			if !ply_boneindex then continue end
			local ply_bonematrix = ent:GetBoneMatrix(ply_boneindex)
			if !ply_bonematrix then continue end

			local bonepos = wm_bonematrix:GetTranslation()
			local boneang = wm_bonematrix:GetAngles()

			bonepos.x = math.Clamp(bonepos.x, wmpos.x - 38, wmpos.x + 38)
			bonepos.y = math.Clamp(bonepos.y, wmpos.y - 38, wmpos.y + 38)
			bonepos.z = math.Clamp(bonepos.z, wmpos.z - 38, wmpos.z + 38)

			ply_bonematrix:SetTranslation(bonepos)
			ply_bonematrix:SetAngles(boneang)

			ent:SetBoneMatrix(ply_boneindex, ply_bonematrix)

		end
    else
        if ply == ent then
            local ply_spine_index = ply:LookupBone("ValveBiped.Bip01_Spine4")
            if !ply_spine_index then return end
            local ply_spine_matrix = ply:GetBoneMatrix(ply_spine_index)
            local wmpos = ply_spine_matrix:GetTranslation() - ply:EyeAngles():Right() * 5

            local tr = {}
            tr.start = wmpos
            tr.endpos = wmpos + ply:GetAimVector() * 30
            tr.filter = ply

            local trace = util.TraceLine(tr)

            if trace.Hit then
                hg.DragLeftHand(ply, self, trace.HitPos - ply:GetAimVector() * 5, ply:GetAimVector(), (trace.Entity:IsWorld() and Lerp(1, trace.HitNormal:Angle(), ply:EyeAngles() + ang180) or ply:EyeAngles() + ang180) + ang1 - ply:EyeAngles())
            end
        end
    end

	local bones = hg.TPIKBonesRH

	if self.rhandik and self:InUse() then
		for _, bone in ipairs(bones) do
			local wm_boneindex = wm:LookupBone(bone)
			if !wm_boneindex then continue end
			local wm_bonematrix = wm:GetBoneMatrix(wm_boneindex)
			if !wm_bonematrix then continue end

			local ply_boneindex = ent:LookupBone(bone)
			if !ply_boneindex then continue end
			local ply_bonematrix = ent:GetBoneMatrix(ply_boneindex)
			if !ply_bonematrix then continue end

			local bonepos = wm_bonematrix:GetTranslation()
			local boneang = wm_bonematrix:GetAngles()

			bonepos.x = math.Clamp(bonepos.x, wmpos.x - 38, wmpos.x + 38)
			bonepos.y = math.Clamp(bonepos.y, wmpos.y - 38, wmpos.y + 38)
			bonepos.z = math.Clamp(bonepos.z, wmpos.z - 38, wmpos.z + 38)

			ply_bonematrix:SetTranslation(bonepos)
			ply_bonematrix:SetAngles(boneang)

            ent:SetBoneMatrix(ply_boneindex, ply_bonematrix)

		end
	end

end

function SWEP:SetupDataTables()
	self:NetworkVar("Bool", 0, "Blocking")
	self:NetworkVar("Float", 1, "LastBlocked")
	self:NetworkVar("Float", 2, "StartedBlocking")
    self:NetworkVar("Float", 3, "AttackWait")
    self:NetworkVar("Float", 4, "LastAttack")
    self:NetworkVar("Int", 5, "AttackType")
	self:NetworkVar("Bool", 6, "InAttack")
    self:NetworkVar("Float", 7, "AttackLength")
    self:NetworkVar("Float", 8, "AttackTime")

    self:NetworkVar("Int", 6, "ChargeState")
    self:NetworkVar("Float", 9, "ChargeStartTime")
end

function SWEP:IsCharging()
    local state = self:GetChargeState()
    return state == 1 or state == 2
end

function SWEP:OwnerChanged()
    if IsValid(self:GetOwner()) and self:GetOwner():IsPlayer() then
        self.EquipLockEnd = CurTime() + math.max(self.EquipTime or 1, 0)
        self:PlayAnim("deploy", self.DrawAnimTime or 1.25, false, nil, false, true)
        self:SetHold(self.HoldType)
        timer.Simple(0,function() self.picked = true end)
    else
        self:SetInAttack(false)
        timer.Simple(0,function() self.picked = nil end)
    end
end

function SWEP:OnRemove()
    if IsValid(self.worldModel) then
        self.worldModel:Remove()
    end
end
SWEP.Initialzed = false
function SWEP:Deploy()
    if SERVER and self.Initialzed and not self:GetOwner().noSound then self:GetOwner():EmitSound(self.DeploySnd,65) end
    self.Initialzed = true
    self.EquipLockEnd = CurTime() + math.max(self.EquipTime or 1, 0)
    self:PlayAnim("deploy", self.DrawAnimTime or 1.25, false, nil, false, true)
    self:SetHold(self.HoldType)

	return true
end

function SWEP:Holster(wep)
    self:SetInAttack(false)
    if self.CanHeavyAttack then self:SetChargeState(0) end
    return true
end

function SWEP:OnDrop()
    self:SetInAttack(false)
    if self.CanHeavyAttack then self:SetChargeState(0) end
end

function SWEP:IsEntSoft(ent)
	return ent:IsNPC() or ent:IsPlayer() or hg.RagdollOwner(ent) or ent:IsRagdoll()
end

function SWEP:ThinkAdd()
end

function SWEP:Think()
    self:CustomThink()
end

if CLIENT then
    local sensitivity = 1

    function SWEP:AdjustMouseSensitivity()
        local owner = self:GetOwner()
        local ent = hg.GetCurrentCharacter(owner)

        local time = math.max(self:GetLastAttack() - CurTime(),0)

        local inattack1 = time / self.AttackTimeLength
        local inattack2 = time / self.Attack2TimeLength
        local mul = self:GetAttackType() == 1 and inattack1 or inattack2

        mul = math.max( (math.max(math.min(mul,self.MinSensivity or 0.35),0)) - (self.MinSensivity/10) ,0 )
        mul = 1-(mul)
		if self.GetBlocking and self:GetBlocking() then
			mul = math.Clamp(mul * 0.35, 0.2, 1)
		end

        sensitivity = math.min(sensitivity, mul)
        sensitivity = LerpFT(0.02, sensitivity, mul)

        return IsValid(ent) and ent:IsPlayer() and sensitivity
    end

end

function SWEP:MultiplyDMG(owner, ent, vellen, mul)
    if owner.organism and owner.organism.stamina and owner.organism.stamina[1] then
        mul = mul * 1 / math.Clamp((180 - owner.organism.stamina[1]) / 90,1,1.3)
    end
    mul = mul * math.Clamp(vellen / 250, 0.9, 1.25)
    mul = mul * (ent ~= owner and 0.75 or 1)
    mul = mul * (owner.MeleeDamageMul or 1)

    if owner.organism.superfighter then
        mul = mul * 5
    end

    if owner:IsBerserk() then
        mul = mul * (1 + owner.organism.berserk)
    end

    if self:GetAttackType() == 3 then
        mul = mul * (1 + (self.HeavyAttackDamageMul - 1) * (self.HeavyCharge or 0))
    end

    if SERVER and self.TraitorOwner == owner then
        mul = mul * 1.15
    end

    if self:GetInAttack() and self.MouseSwayAccumulator then
        local swayBonus = math.Clamp(self.MouseSwayAccumulator / 180, 0, 0.2)
        mul = mul * (1.0 + swayBonus)
    end

    return mul
end

function SWEP:Attack(owner, ent, vellen, attacktype, inattackLength)

    if not self.FirstAttackTick then
        if CLIENT then
            if owner == lply and self.viewpunch then
                ViewPunch(self.ViewPunch1 * (attacktype == 3 and 1.5 or 1))
                self.viewpunch = nil
            end
        else
            self.Penetration = (attacktype == 3 and self.PenetrationPrimary * 1.5) or (attacktype and self.PenetrationSecondary or self.PenetrationPrimary)
            self.PenetrationSize = (attacktype == 3 and self.PenetrationSizePrimary * 1.5) or (attacktype and self.PenetrationSizeSecondary or self.PenetrationSizePrimary)

            local pitch = self.SwingSoundPitch and (istable(self.SwingSoundPitch) and math.random(self.SwingSoundPitch[1], self.SwingSoundPitch[2]) or self.SwingSoundPitch) or math.random(95,105)
            if attacktype == 3 then pitch = pitch - 20 end
            owner:EmitSound(self.SwingSound or self.AttackSwing or "weapons/slam/throw.wav",50,pitch)

            if owner.organism and attacktype ~= 3 then
                owner.organism.stamina.subadd = owner.organism.stamina.subadd + (attacktype and self.StaminaSecondary or self.StaminaPrimary) * (self.TraitorOwner == owner and 0.4 or 0.5) * math.Clamp(vellen / 200, 1, 1.25)
            end

            if !attacktype then
                if self.CustomAttack and self:CustomAttack() then
                    self:SetInAttack(false)

                    return
                end
            elseif attacktype ~= 3 then
                if self.CustomAttack2 and self:CustomAttack2() then
                    if IsValid(self.bombowner) then
                        for _, item in ipairs(ents.FindByClass("ent_throwable")) do
                            if item.owner == owner and item.created == CurTime() then hg.MoveIED(self, item) end
                        end
                    end

                    self:SetInAttack(false)

                    return
                end
            end
        end
    end

    self.HitEnts = self.HitEnts or {owner, ent}

    local heavy = attacktype == 3
    local reach = self:GetAttackLength() + math.min(owner:GetVelocity():Length() * 0.05, 40)
    local eyetr = hg.eyeTrace(owner, reach, ent, owner:GetAimVector())
    if not eyetr then return end

    if self:IsEntSoft(eyetr.Entity) and not (heavy and table.HasValue(self.HitEnts, eyetr.Entity)) then return eyetr end

    local normal = eyetr.Normal:Angle()
    normal:RotateAroundAxis(normal:Forward(), heavy and self.HeavyAttackSwingAng or attacktype and self.SwingAng2 or self.SwingAng or -90)
    normal:RotateAroundAxis(normal:Up(), ((0.5 - inattackLength) * (heavy and self.HeavyAttackRads or attacktype and self.AttackRads2 or self.AttackRads or 65) - 3) * MELEE_GLOBAL_ACCURACY_MUL)

    local filter = hg.AddOwnCharacterEntitiesToFilter(self.MultiDmg1 and not heavy and {ent} or table.Copy(self.HitEnts), owner)
    local trace

    for i = 0, 6 do
        local endpos = eyetr.StartPos + normal:Forward() * reach
        trace = util.TraceLine({start = eyetr.StartPos, endpos = endpos, filter = filter})
        if SERVER then trace = hg.TraceScaledRagdolls(trace, eyetr.StartPos, endpos, MASK_SOLID, filter, owner) end

        if self:IsEntSoft(trace.Entity) then break end
        normal:RotateAroundAxis(normal:Up(), MELEE_GLOBAL_ACCURACY_MUL)
    end

    return trace
end

local bluntDecals, bluntDecalsRand = {}, 1
for i = 1, 4 do
	 local mat = "decals/zcity/blunt_impact" .. i
	 table.insert(bluntDecals, mat)
	 game.AddDecal("Impact.BluntAdd" .. i, mat)

	 list.Add("PaintMaterials", "Impact.BluntAdd" .. i)
	 bluntDecalsRand = i
end

function SWEP:PlayEffects(trace, attacktype)
    local owner = self:GetOwner()

    if self:IsEntSoft(trace.Entity) then
        owner:EmitSound("hitregister.ogg", 75, 115)
        local sound = (attacktype == 3 and self.AttackHitFlesh) or (attacktype and self.Attack2HitFlesh or self.AttackHitFlesh)
        owner:EmitSound(sound,75)

        if not attacktype or attacktype == 3 then
            if self.HitFleshExtra and #self.HitFleshExtra > 0 then
                local snd = table.Random(self.HitFleshExtra)
                owner:EmitSound(snd, 75, self.HitFleshExtraPitch and (istable(self.HitFleshExtraPitch) and math.random(self.HitFleshExtraPitch[1], self.HitFleshExtraPitch[2]) or self.HitFleshExtraPitch) or 100)
            end

            if self.HitFleshPlus then
                owner:EmitSound(self.HitFleshPlus, 75)
            end
        end

        if self.DamageType == DMG_SLASH then
            util.Decal( "Blood", trace.HitPos + trace.HitNormal * 15, trace.HitPos - trace.HitNormal * 15, owner )
            util.Decal( "Blood", trace.HitPos + trace.HitNormal * 2, owner:GetPos(), trace.Entity )
        end
    elseif not self.AttackHitPlayed then
        self.AttackHitPlayed = true

        owner:EmitSound("hitregister.ogg", 75, 115)
        owner:EmitSound(self.AttackHit, 75)

        if self.DamageType ~= DMG_SLASH and trace.MatType ~= MAT_GLASS then
            util.Decal("Impact.BluntAdd" .. math.random(bluntDecalsRand), trace.HitPos + trace.HitNormal, trace.HitPos - trace.HitNormal, owner)
        end
    end
end

local backstabCos = math.cos(math.rad(45))
function SWEP:BehindAttack(ent)
    local owner = self:GetOwner()
    if not IsValid(owner) or not IsValid(ent) or not ent:IsPlayer() then return false end
    if owner:GetAimVector():Dot(ent:GetAimVector()) <= backstabCos then return false end

    local toTarget = ent:GetPos() - owner:GetPos()
    toTarget.z = 0
    local facing = Angle(0, ent:EyeAngles().y, 0):Forward()
    return facing:Dot(toTarget) > toTarget:Length2D() * backstabCos
end

function SWEP:PunchPlayer(ent, attacktype, trnormal, dmg)
    if ent:IsPlayer() or ent:IsRagdoll() then
        local ply = hg.RagdollOwner(ent) or ent

        if ply:IsPlayer() then
            local normal = Angle(0,0,0)

            local ang = (attacktype == 3 and self.HeavyAttackSwingAng) or (attacktype and self.SwingAng2 or self.SwingAng) or -90
            local rads = ((attacktype == 3 and self.HeavyAttackRads) or (attacktype and self.AttackRads2 or self.AttackRads) or 65) * MELEE_GLOBAL_ACCURACY_MUL

            normal:RotateAroundAxis(normal:Forward(),-ang)
            normal:RotateAroundAxis(normal:Up(),-rads)

            local dot = ply:GetAimVector():Dot(trnormal)

            local angrand = AngleRand(-5, 5)

            ply:ViewPunch((normal * -dot) * dmg / 30)

           		ply:SetVelocity(((trnormal:Angle() + normal):Forward() * -5 * math.min(dmg, 30) + trnormal * math.min(dmg, 30) * 10) * MELEE_GLOBAL_KNOCKBACK_MUL)

        end
    end
end

SWEP.MinSensivity = 0.35

function SWEP:AlreadyHit(ent, trace, dmg)
    local ply = hg.RagdollOwner(ent)

    if IsValid(ply) and self.HitEnts[#self.HitEnts] == ply then
        return true
    else
        return false
    end
end

function SWEP:BlockingLogic(ent, mul, attacktype, trace)
    ent = hg.RagdollOwner(ent) or ent
    local owner = self:GetOwner()
    if not ent:IsPlayer() or IsValid(ent.FakeRagdoll) or istable(self.HitEnts) and table.HasValue(self.HitEnts, ent) then return 1 end

    local wep = ent:GetActiveWeapon()
    if not IsValid(wep) or not wep.GetBlocking or self.DamageType == DMG_SLASH and attacktype ~= 3 and wep:GetClass() ~= "weapon_ballistic_shield" then return 1 end

    local now = CurTime()
    local blocking = wep:GetBlocking()
    if not blocking and not (self.ismelee2 and wep.ismelee2 and self:GetInAttack() and wep:GetInAttack() and wep:GetAttackType() ~= 3 and wep.DamagePrimary > 0 and math.abs(wep:GetLastAttack() - self:GetLastAttack()) < 0.1) then return 1 end

    local incoming = owner:GetPos() - ent:GetPos()
    incoming.z = 0
    incoming:Normalize()
    if Angle(0, ent:EyeAngles().y, 0):Forward():Dot(incoming) < 0.5 then return 1 end

    local advantage = (self.BlockTier or 1) - (wep.BlockTier or 1)
    local broken = attacktype == 3 or advantage >= 2 or advantage >= 1 and self.TwoHanded and not wep.TwoHanded
    if broken and not blocking then return 1 end

    local parry = not broken and blocking and now - wep:GetStartedBlocking() < (wep.ParryWindow or 0.35)
    local passed = broken and 1 or parry and 0 or math.Clamp(advantage * 0.5, 0, 1)

    local stamina = ent.organism and ent.organism.stamina
    if stamina then
        stamina.subadd = stamina.subadd + math.Clamp((self.DamagePrimary or 15) * 0.6, 8, 25) * math.min(mul, 1.5) * (parry and 0.5 or 1)
    end

    if passed == 0 and zb and zb.RecordGuiltBlockedMelee then
        zb.RecordGuiltBlockedMelee(owner, ent, self)
    end

    ent:EmitSound(broken and "blockbreak.ogg" or parry and "parry.ogg" or wep.BlockImpactSound or "Flesh.ImpactHard", parry and 75 or 65)

    net.Start("MeleeBlockEffect")
    net.WriteVector(trace.HitPos)
    net.WriteString((wep.MeleeMaterial or "none") .. (broken and "_broken" or ""))
    net.SendPVS(trace.HitPos)

    net.Start("MeleeBlockPush")
    net.WriteVector(trace.Normal)
    net.Send(ent)

    if owner:IsPlayer() then
        net.Start("MeleeBlockPush")
        net.WriteVector(-trace.Normal)
        net.Send(owner)

        if self.PunchPlayer then
            self:PunchPlayer(owner, attacktype, -owner:GetAimVector(), parry and 12 or 4)
            self:PunchPlayer(ent, attacktype, owner:GetAimVector(), broken and 8 or 4)
        end

        if parry and self.SetAttackWait then self:SetAttackWait(self:GetAttackWait() + 0.6) end
    end

    if self.ShockThroughBlock and wep.MeleeMaterial == "metal" and stamina then
        stamina.subadd = stamina.subadd + 25
        ent.organism.painadd = ent.organism.painadd + 15
    end

    if broken then
        wep:SetBlocking(false)
        wep:SetStartedBlocking(now)
        wep:SetNextSecondaryFire(now + 1)
    end

    if not blocking and advantage == 0 then wep:SetInAttack(false) end

    return passed
end

SWEP.ShouldAttackOnce = true

function SWEP:AddDecal()
    net.Start("bloody_decal_1")
    net.WriteEntity(self)
    net.SendPVS(self:GetPos())
end

local hg_nomeleestop

if CLIENT then
    hg_nomeleestop = ConVarExists("hg_nomeleestop") and GetConVar("hg_nomeleestop") or CreateConVar("hg_nomeleestop", 0, FCVAR_ARCHIVE, "Toggle melee stop-on-hit animation feature", 0, 1)
end

hook.Add("HG_MovementCalc_2", "MeleeChargeSlow", function(mul, ply)
    local wep = ply:GetActiveWeapon()
    if IsValid(wep) and wep.CanHeavyAttack and wep:IsCharging() then mul[1] = mul[1] * 0.6 end
end)

function SWEP:CustomThink()
    local owner = self:GetOwner()
    if not IsValid(owner) then return end
    local actwep = owner.GetActiveWeapon and owner:GetActiveWeapon()

	if SERVER and not owner:IsNPC() and owner.organism and (not owner.organism.canmove or ((owner.organism.stun - CurTime()) > 0) or (owner.organism.larm == 1 and owner.organism.rarm == 1)) and IsValid(actwep) and self == actwep then
		hg.DisarmWeapon(owner, self)

		return
	end

    if self.CanSuicide and hg.KeyDown(owner, IN_ATTACK) and owner.suiciding and !self.SuicideStart then
        self.SuicideStart = CurTime()

        if SERVER then
            if self.SuicideFunc then
                self:SuicideFunc()
            else
                local dmgInfo = DamageInfo()
                dmgInfo:SetDamageType(DMG_SLASH)

                local org = owner.organism
                local ent = hg.GetCurrentCharacter(owner)

                local ang = ent:GetBoneMatrix(ent:LookupBone("ValveBiped.Bip01_Neck1")):GetAngles()
                local _, ang = LocalToWorld(vector_origin, Angle(0, -60, 0), vector_origin, ang)

                if hg.organism.CutThroat then
                    hg.organism.CutThroat(owner, dmgInfo, nil, -ang:Forward(), 1)
                else
                    hg.organism.input_list["arteria"](org, 0, 5, dmgInfo, nil, -ang:Forward())
                end

                for i = 1, 5 do
                    hg.organism.AddWoundManual(owner, 50, VectorRand(-2, 2), ang, "ValveBiped.Bip01_Neck1", CurTime() + math.Rand(0, 2))
                end

                owner:AddNaturalAdrenaline(math.max(2 - org.adrenaline, 0))
                org.fear = math.max(org.fear, 1)

                hook.Run("HomigradDamage", owner, dmgInfo, HITGROUP_HEAD, hg.GetCurrentCharacter(org.owner), 15)
                owner:EmitSound(self.SuicideSound or self.Attack2HitFlesh, 50)

            end
        end
    end

    if self.SuicideStart and self.SuicideStart + self.SuicideTime < CurTime() then
        owner.suiciding = false
        self.cutthroat = CurTime()
        self.SuicideStart = nil
    end

    self:SetHold(owner.suiciding and self.SuicideHoldType or self.HoldType)

    if SERVER and owner.organism and owner.organism.rarmamputated then
        hg.DisarmWeapon(owner, self)

        return
    end

    if owner.organism and owner.organism.larmamputated and self.TwoHanded then return end

    self:ThinkAdd()

    local now = CurTime()
    local org = owner.organism
    local stamina = org and org.stamina and org.stamina[1] or 180

    local attackDown = hg.KeyDown(owner, IN_ATTACK)
    local useDown = hg.KeyDown(owner, IN_USE)
    local door = self.PryDoors and attackDown and useDown and owner:GetEyeTrace().Entity
    door = IsValid(door) and string.find(door:GetClass(), "door") and owner:GetPos():DistToSqr(door:GetPos()) <= 6400 and door

    if SERVER and self.PryDoors then
        if door and door:GetInternalVariable("m_bLocked") then
            self.PryEnd = self.PryEnd or now + math.random(15, 20)

            if (self.NextPrySound or 0) < now then
                self.NextPrySound = now + math.Rand(1, 2)
                door:EmitSound("physics/wood/wood_crate_break2.wav")
            end

            if self.PryEnd < now then
                door:Fire("Unlock")
                door:Fire("Open")
                self.PryEnd = nil
            end
        else
            self.PryEnd = nil
        end
    end

    if self.CanHeavyAttack then
        local start = self:GetChargeStartTime()
        local progress = math.Clamp((now - start) / self.HeavyAttackMaxChargeTime, 0, 1)

        if not attackDown then self.HeavyNeedsRelease = nil end

        if owner.fake or IsValid(owner.FakeRagdoll) or not owner:Alive() or org and org.otrub then
            self.HeavyReadyAt = now + self.HeavyAttackAfterGetupCooldown

            if self:GetChargeState() ~= 0 then
                self:SetChargeState(0)
                self:PlayAnim("idle", 10, true, nil, false, true)
            end
        elseif self:IsCharging() then
            if CLIENT then
                self.ShakePos = self.ShakePos + VectorRand() * progress * 0.02
                self.ShakeAng = self.ShakeAng + AngleRand() * progress * 0.01

                if progress == 1 and not self.HeavyFull and self:IsLocal() then
                    self.HeavyFull = true
                    owner:EmitSound("pwb2/weapons/matebahomeprotection/mateba_cloth.wav", 50, 130)
                    ViewPunch(Angle(-1, 0, 0))
                end
            elseif org and org.stamina then
                org.stamina.subadd = org.stamina.subadd + self.HeavyChargeStaminaDrainPerSecond * FrameTime()
            end

            if hg.KeyDown(owner, IN_ATTACK2) then
                self:PlayAnim(self.Attack_Charge_Begin, math.Clamp(now - start, 0.05, self.HeavyAttackAnimTimeBegin), false, nil, true, true)
                self:SetChargeState(0)
                self:SetLastAttack(now)
                self:SetAttackWait(0.5)
                self.HeavyFeintEnd = now + 0.5
                self.HeavyNeedsRelease = true
            elseif now >= start + self.HeavyAttackAnimTimeBegin then
                if not attackDown or stamina < 30 then
                    local mul = 1 / math.Clamp((180 - stamina) / 90, 1, 2) * (owner.MeleeSpeedMul or 1)

                    self.HeavyCharge = progress
                    self.HeavyNeedsRelease = attackDown or nil
                    self.HitEnts = nil
                    self.FirstAttackTick = false
                    self.AttackHitPlayed = false
                    self.HitWorld = false
                    self.viewpunch = true

                    self:SetChargeState(3)
                    self:PlayAnim(self.Attack_Charge_End, self.HeavyAttackAnimTimeEnd / mul, false, nil, false, true)
                    self:SetAttackType(3)
                    self:SetLastAttack(now + self.HeavyAttackDelay / mul)
                    self:SetAttackTime(now + (self.HeavyAttackDelay + self.HeavyAttackTimeLength) / mul)
                    self:SetAttackLength(self.AttackLen1)
                    self:SetAttackWait(self.HeavyAttackWaitTime / mul)
                    self:SetInAttack(true)

                    if SERVER and org and org.stamina then
                        org.stamina.subadd = org.stamina.subadd + self.HeavyAttackStamina * (self.TwoHanded and 2 or 1.5) * (self.TraitorOwner == owner and 0.8 or 1) * math.min(org.stamina.range / 240, 1)
                    end

                    if CLIENT and not self:IsLocal() and owner.AnimRestartGesture then
                        owner:AnimRestartGesture(GESTURE_SLOT_ATTACK_AND_RELOAD, ACT_HL2MP_GESTURE_RANGE_ATTACK_SLAM, true)
                    end
                elseif self:GetChargeState() == 1 then
                    self:SetChargeState(2)
                    self:PlayAnim(self.Attack_Charge_Idle, self.HeavyAttackAnimTimeIdle, true, nil, false, true)
                end
            end
        elseif self:GetChargeState() == 3 then
            if not self:GetInAttack() then self:SetChargeState(0) end
        elseif attackDown and useDown and not door and not self.HeavyNeedsRelease and stamina >= 80
            and (self.HeavyReadyAt or 0) < now and self:GetLastAttack() + self:GetAttackWait() < now
            and not self:GetInAttack() and not self:GetBlocking() and not self:IsEquipLocked() then
            self.HeavyFull = nil
            self:SetChargeState(1)
            self:SetChargeStartTime(now)
            self:PlayAnim(self.Attack_Charge_Begin, self.HeavyAttackAnimTimeBegin, false, nil, false, true)
            owner:EmitSound("pwb2/weapons/mac11/draw.wav", 55, 100)
        end
    end

    if CLIENT and owner ~= lply then return end

    local wasBlocking = self:GetBlocking()
    local blocking = hg.KeyDown(owner, IN_ATTACK2) and (wasBlocking or now - self:GetStartedBlocking() > 1) and stamina > (wasBlocking and 60 or 90) and not self:GetInAttack() and self:GetAttackTime() < now and self:CanBlock()
    self:SetBlocking(blocking)

    if SERVER and blocking and org and org.stamina then
        org.stamina.subadd = org.stamina.subadd + 12 * FrameTime()
    end

    if blocking ~= wasBlocking then
        if blocking then self:SetStartedBlocking(now) end
        sound.Play(blocking and "pwb2/weapons/matebahomeprotection/mateba_cloth.wav" or "pwb2/weapons/mac11/draw.wav", self:GetPos(), blocking and 65 or 55)
    end

    if not self:GetInAttack() then
        self.attackedOnce = nil
        self.LastEyeAngles = nil
        self.MouseSwayAccumulator = 0
        return
    end

    local eyeAngles = owner:EyeAngles()
    if self.LastEyeAngles then
        local diff = eyeAngles - self.LastEyeAngles
        diff:Normalize()
        self.MouseSwayAccumulator = (self.MouseSwayAccumulator or 0) + math.abs(diff.y) + math.abs(diff.p)
    end
    self.LastEyeAngles = eyeAngles

    if self:GetLastAttack() > now then return end

    local attackType = self:GetAttackType()
    local heavy = attackType == 3
    local second = attackType == 2
    local mode = heavy and 3 or second
    local firstTick = not self.FirstAttackTick
    local left = math.Clamp((self:GetAttackTime() - now) / math.max(self:GetAttackTime() - self:GetLastAttack(), 0.01), 0, 1)
    local char = hg.GetCurrentCharacter(owner)
    local vellen = char:GetVelocity():Length()

    owner:LagCompensation(true)
    local trace = self:Attack(owner, char, vellen, mode, left)
    owner:LagCompensation(false)

    if SERVER and not second and (firstTick or not heavy) and (owner:OnGround() or org and org.superfighter) then
        local push = owner:GetAimVector() * (heavy and math.min(self.DamagePrimary * 3, 120) or math.min(self.DamagePrimary * 0.5, 20))
        push[3] = 0
        owner:SetVelocity(push)
    end

    if not trace then return end

    local ent = trace.Entity
    local soft = self:IsEntSoft(ent)
    local newHit = self.HitEnts[#self.HitEnts] ~= ent
    local hit = (IsValid(ent) or ent:IsWorld()) and not hg.IsOwnCharacterEntity(owner, ent)

    if hit and CLIENT and not second and IsFirstTimePredicted() and (self.weight or 0) > 0.4 and (not self.stopanim or not soft and not self.HitWorld) and not hg_nomeleestop:GetBool() then
        util.ScreenShake(self:GetPos(), heavy and 25 or 15, 5, soft and 0.1 or 0.2, 100)

        self.HitWorld = self.HitWorld or not soft or self.AnimAlwaysBack

        if self.HitWorld and not heavy then
            if not self.NoReverse then
                self.animspeed = self.animspeed * 3
                self.animtime = now - (self.animtime - now) * 3 + self.animspeed - 0.1
                self.stopanim = 0.15
                self.reverseanim = true

                timer.Simple(0.15, function()
                    if not IsValid(self) then return end
                    local timing = 1 - math.Clamp((self.animtime - CurTime()) / self.animspeed, 0, 1)
                    self.animspeed = self.animspeed * 0.5
                    self.animtime = CurTime() + (1 - timing) * self.animspeed
                end)
            end
        else
            local pause = heavy and 0.09 or 0.05
            local timing = 1 - math.Clamp((self.animtime - now) / self.animspeed, 0, 1)
            self.animspeed = self.animspeed * 2
            self.animtime = now + (1 - timing) * self.animspeed
            self.stopanim = pause

            timer.Simple(pause, function()
                if not IsValid(self) then return end
                local timing = 1 - math.Clamp((self.animtime - CurTime()) / self.animspeed, 0, 1)
                self.animspeed = self.animspeed * 0.5
                self.animtime = CurTime() + (1 - timing) * self.animspeed
            end)
        end
    end

    local blockMul = 1

    if hit and SERVER and not self:AlreadyHit(ent) then
        local base = second and self.DamageSecondary or self.DamagePrimary
        local mul = self:MultiplyDMG(owner, char, vellen, 1) * (self:BehindAttack(ent) and 2 or 1)

        blockMul = self:BlockingLogic(ent, mul, mode, trace)

        if blockMul > 0 then
            local multi = not heavy and (second and self.MultiDmg2 or not second and self.MultiDmg1)
            local dmg = math.random(base - 3, base + 3) * mul * blockMul

            if newHit then
                self:PlayEffects(trace, mode)
                if soft and (not second or self.DamageType == DMG_SLASH) then self:AddDecal() end

                if soft and (heavy or second) then
                    local push = trace.Normal * math.min(base * (heavy and 1 or 0.5), heavy and 30 or 20) * MELEE_GLOBAL_KNOCKBACK_MUL
                    push[3] = 0
                    ent:SetVelocity(push)
                end
            end

            if multi or newHit then
                if not soft then ent:PrecacheGibs() end

                if multi or not soft then
                    local full = dmg
                    dmg = heavy and dmg * 1.5 * engine.TickInterval() / self.HeavyAttackTimeLength
                        or second and dmg / math.max(1, self.AttackRads2 * self.Attack2TimeLength)
                        or dmg / math.max(0.1, math.abs(self.AttackRads * self.AttackTimeLength))

                    if not soft and not heavy and not self.BreaksProps then
                        dmg = math.min(dmg, full * engine.TickInterval() / (self:GetAttackTime() - self:GetLastAttack()))
                    end
                elseif not second then
                    dmg = dmg / 1.5
                end

                if self.ImpaleBonus and soft and ent:GetVelocity():Dot(trace.Normal) < -100 then dmg = dmg * self.ImpaleBonus end

                local dmgType = ent:GetClass() == "func_breakable_surf" and DMG_SLASH or heavy and self.HeavyAttackDamageType or self.DamageType
                local force = trace.Normal * math.min(dmg, 25) * 400 * MELEE_GLOBAL_KNOCKBACK_MUL
                local dmginfo = DamageInfo()
                dmginfo:SetAttacker(owner)
                dmginfo:SetInflictor(self)
                dmginfo:SetDamage(dmg)
                dmginfo:SetDamageForce(trace.Normal * dmg * MELEE_GLOBAL_KNOCKBACK_MUL)
                dmginfo:SetDamageType(dmgType)
                dmginfo:SetDamagePosition(trace.HitPos)

                hg.AddForceRag(ent, trace.PhysicsBone or 0, force, 0.5)
                self:PunchPlayer(ent, mode, trace.Normal, dmg)

                local phys = ent:GetPhysicsObjectNum(trace.PhysicsBone or 0)
                if IsValid(phys) then
                    phys:ApplyForceCenter(force * 0.8)
                    phys:ApplyForceOffset(force * 0.2, trace.HitPos)
                end

                self.slash = multi
                ent:TakeDamageInfo(dmginfo)

                if soft and blockMul == 1 and IsValid(ent) then
                    if self.NeckBreakChance and (heavy or second == (self.DamageSecondary > self.DamagePrimary)) then
                        local bone = trace.HitGroup ~= HITGROUP_HEAD and ent:IsRagdoll() and ent:GetBoneName(ent:TranslatePhysBoneToBone(trace.PhysicsBone or 0))
                        if (trace.HitGroup == HITGROUP_HEAD or bone == "ValveBiped.Bip01_Head1") and not ent:IsNPC() and math.random() <= self.NeckBreakChance * (heavy and 2 or 1) then
                            hg.BreakNeck(ent)
                        end
                    end

                    if heavy and self.HeavyCharge == 1 and dmgType == DMG_CLUB and self.TwoHanded and ent:IsPlayer() and ent:Alive() then
                        hg.LightStunPlayer(ent, 1.5)
                    end
                end

                self.attackedOnce = true
                self.slash = nil

                if IsValid(self) then
                    if second then self:SecondaryAttackAdd(ent, trace) else self:PrimaryAttackAdd(ent, trace) end
                end
            end
        end
    end

    if not IsValid(self) then return end

    if hit and soft then self.HitEnts[#self.HitEnts + 1] = ent end
    self.FirstAttackTick = true

    if left == 0 or blockMul < 1 then
        self:SetInAttack(false)
        self.HitEnts = nil
        self.FirstAttackTick = false
        self.AttackHitPlayed = false
    end
end

function SWEP:PrimaryAttackAdd(ent)
end

function SWEP:SecondaryAttackAdd(ent)
end

SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1

SWEP.AttackRads = 45
SWEP.AttackRads2 = 65

SWEP.SwingAng = -90
SWEP.SwingAng2 = 0

function SWEP:PrimaryAttack()
    if not game.SinglePlayer() and not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if self:IsEquipLocked() then return end

    if self.cutthroat and self.cutthroat + 1 > CurTime() then return end
    if self.CanSuicide and ply.suiciding then return end

    if (self.CanHeavyAttack or self.PryDoors) and (hg.KeyDown(ply, IN_USE) or self:GetChargeState() > 0) and not (ply.fake or (ply.organism and (ply.organism.fake or ply.organism.otrub)) or IsValid(ply.FakeRagdoll)) then return end

    if ply.organism and ply.organism.larmamputated and self.TwoHanded then return end
    if !hg.KeyDown(self:GetOwner(), IN_ATTACK2) and not self:CanPrimaryAttack() then return end

    if self:GetBlocking() then
        self:SecondaryAttack(true)

        return
    end

    local ply = self:GetOwner()
    local ent = hg.GetCurrentCharacter(ply)

    if !self:InUse() then return end
    if (self:GetLastAttack() + self:GetAttackWait()) > CurTime() then return end
    if self.lastattack and (self.lastattack + self.attackwait) > CurTime() then return end

    local mul = 1
    if ply.organism and ply.organism.stamina and ply.organism.stamina[1] then
        if ply.organism.stamina[1] < 20 then return end
        mul = 1 / math.Clamp((180 - ply.organism.stamina[1]) / 90, 1, 2)
    end
	mul = mul * (ply.MeleeSpeedMul or 1)

    self.HitEnts = nil
    self.FirstAttackTick = false
    self.AttackHitPlayed = false
    self.HitWorld = false
    self:PlayAnim("attack", self.AnimTime1 / mul,false,nil,false,false)
    self:SetAttackType(1)
    self:SetLastAttack(CurTime() + self.AttackTime / mul)
    self:SetAttackTime(self:GetLastAttack() + (self.AttackTimeLength / mul))
    self:SetAttackLength(self.AttackLen1)
    self:SetAttackWait(self.WaitTime1 / mul)
    self:SetInAttack(true)
    self.lastattack = CurTime() + self.Attack2Time / mul
    self.attackwait = self.WaitTime2 / mul

    if CLIENT and not self:IsLocal() and ply.AnimRestartGesture then
        self:GetOwner():AnimRestartGesture(GESTURE_SLOT_ATTACK_AND_RELOAD, ACT_HL2MP_GESTURE_RANGE_ATTACK_SLAM, true)
    end

    self.viewpunch = true
end

function SWEP:CutDuct()
    if self.DamageType ~= DMG_SLASH or CLIENT then return end

    local tr = hg.eyeTrace(self:GetOwner())
    if not tr then return end
    local ent = tr.Entity

    if IsValid(ent) then
        if hg.MouthTapeCut(self:GetOwner(), ent, tr.HitPos) then return true end

        if hgIsDoor(ent) and ent.LockedDoor then
            ent.LockedDoor = ent.LockedDoor - FrameTime() * 10

            if (ent.SoundTime or 0) < CurTime() then
                ent.SoundTime = CurTime() + 5

                self:GetOwner():EmitSound("tapetear.mp3",65)
                self:PlayAnim("duct_cut",5)
            end

            if ent.LockedDoor <= 0 then
                if !ent.LockedDoorNail and !ent.LockedDoorMap then ent:Fire("unlock", "", 0) end
                ent.LockedDoor = nil
            end

            return true
        end

        if ent.DuctTape and next(ent.DuctTape) then
            if (ent.SoundTime or 0) < CurTime() then
                ent.SoundTime = CurTime() + 5

                self:GetOwner():EmitSound("tapetear.mp3",65)
                self:PlayAnim("duct_cut",5)
            end

            local key = next(ent.DuctTape)
            local duct = ent.DuctTape[key]

            duct[2] = duct[2] - FrameTime()

            if duct[2] <= 0 then
                if IsValid(duct[1]) then
                    duct[1]:Remove()
                    duct[1] = nil
                end

                ent.DuctTape[key] = nil
            end

            return true
        end
    end
end

function SWEP:CanBlock()
    return not self.CanHeavyAttack or self:GetChargeState() == 0 and (self.HeavyFeintEnd or 0) < CurTime()
end

function SWEP:SecondaryAttack(override)
    local ply = self:GetOwner()
    if self:IsEquipLocked() then return end
    if ply.organism and ply.organism.larmamputated and self.TwoHanded then return end

    if self.CanHeavyAttack and (hg.KeyDown(ply, IN_USE) or self:GetChargeState() > 0) then return end

    if self:CutDuct() then
        return
    end

    if self:CanBlock() and not override then
        return
    end

    if not self:CanSecondaryAttack() then

        return
    end

    if not game.SinglePlayer() and not IsFirstTimePredicted() then return end

    local ent = hg.GetCurrentCharacter(ply)

    if !self:InUse() then return end
    if (hg.KeyDown(ply, IN_USE) and not IsValid(ply.FakeRagdoll)) then return end
    if (self:GetLastAttack() + self:GetAttackWait()) > CurTime() then return end
    if self.lastattack and (self.lastattack + self.attackwait) > CurTime() then return end

    local mul = 1
    if ply.organism and ply.organism.stamina and ply.organism.stamina[1] then
        if ply.organism.stamina[1] < 20 then return end
        mul = 1 / math.Clamp((180 - ply.organism.stamina[1]) / 90, 1, 2)
    end
	mul = mul * (ply.MeleeSpeedMul or 1)

    self.HitEnts = nil
    self.FirstAttackTick = false
    self.AttackHitPlayed = false
    self.HitWorld = false
    self:PlayAnim("attack2",self.AnimTime2 / mul,false,nil,false,false)
    self:SetAttackType(2)
    self:SetLastAttack(CurTime() + self.Attack2Time / mul)
    self:SetAttackTime(self:GetLastAttack() + (self.Attack2TimeLength / mul))
    self:SetAttackLength(self.AttackLen2)
    self:SetAttackWait(self.WaitTime2 / mul)
    self:SetInAttack(true)
    self.lastattack = CurTime() + self.Attack2Time / mul
    self.attackwait = self.WaitTime2 / mul

    if CLIENT and not self:IsLocal() and ply.AnimRestartGesture then
        ply:AnimRestartGesture(GESTURE_SLOT_ATTACK_AND_RELOAD, ACT_HL2MP_GESTURE_RANGE_ATTACK_SLAM, true)
    end

    self.viewpunch = true
end

function SWEP:InitAdd()
end

if CLIENT then
	SWEP.HowToUseInstructions = "<font=ZCity_Tiny>"..string.upper( (input.LookupBinding("+use") or "BIND YOUR +USE KEY PLEASE. WRITE \"bind e +use\" IN CONSOLE FOR THE LOVE OF GOD") ).." to pickup</font>"
end

local util = util
function SWEP:Initialize()
    self.attackanim = 0
    self.sprintanim = 0
    self.animtime = 0
    self.animspeed = 1
    self.reverseanim = false
    self:PlayAnim("idle",10,true)

	if CLIENT then
		self.HudHintMarkup = markup.Parse("<font=ZCity_Tiny>".. self.PrintName .."</font>\n<font=ZCity_SuperTiny><colour=125,125,125>".. self.HowToUseInstructions .."</colour></font>",450)
	end

    if self:GetClass() == "weapon_melee" then
        self.ImmobilizationMul = 2
        self.BreakBoneMul = 0.5
        self.ShockMultiplier = 0.5
        self.PainMultiplier = 2
        self.CanSuicide = true
        self.StabModes = true
        self.ThroatCutChance = 0.35
        self.BlockPos = Vector(2, -18, 5)
        self.BlockAng = Angle(0, 60, 20)
    end

    self:SetAttackLength(60)
    self:SetAttackWait(0)
    if self.modelscale then
        self:SetModelScale(self.modelscale)
        self:Activate()
    end
    self:SetHold(self.HoldType)

    if self.SwingSound then util.PrecacheSound(self.SwingSound) end
    util.PrecacheSound(self.AttackSwing)
    util.PrecacheSound(self.AttackHit)
    util.PrecacheSound(self.Attack2Hit)
    util.PrecacheSound(self.AttackHitFlesh)
    if self.HitFleshExtra then
        for _, sound in ipairs(self.HitFleshExtra) do
            util.PrecacheSound(sound)
        end
    end
    if self.HitFleshPlus then
        util.PrecacheSound(self.HitFleshPlus)
    end
    util.PrecacheSound(self.Attack2HitFlesh)
    util.PrecacheSound(self.DeploySnd)

    self:InitAdd()
end

function SWEP:IsLocal()
	if SERVER then return end
	return not ((self:GetOwner() ~= lply) or (lply ~= GetViewEntity()))
end

SWEP.tries = 10

if SERVER then
    util.AddNetworkString("melee_attack")
    util.AddNetworkString("MeleeBlockEffect")
    util.AddNetworkString("MeleeBlockPush")
elseif CLIENT then
    net.Receive("MeleeBlockPush", function()
        local normal = net.ReadVector()
        local ply = LocalPlayer()
        local wep = ply:GetActiveWeapon()

        if IsValid(wep) and wep.AddBlockPush then
            wep:AddBlockPush(normal)
        end
    end)

    local blockEffects = {
        wood = {
            {mat = "effects/fleck_wood", mats = 2, num = 5, vel = 50, up = 50, die = 3, alpha = 255, size = 1.5, gravity = -200, collide = true},
            {mat = "particle/smokesprites_000", mats = 9, num = 1, vel = 10, die = 1, alpha = 50, size = 5, endsize = 10}
        },
        wood_broken = {
            {mat = "effects/fleck_wood", mats = 2, num = 30, vel = 250, up = 120, die = 3.5, alpha = 255, size = 2, gravity = -350, collide = true, bounce = 0.4},
            {mat = "particle/smokesprites_000", mats = 9, num = 5, vel = 28, die = 3, alpha = 110, size = 10, endsize = 20, color = Color(100, 90, 70)}
        },
        metal = {
            {mat = "effects/spark", num = 10, vel = 100, die = 0.5, alpha = 255, size = 2, gravity = -200, collide = true, bounce = 0.5},
            {mat = "effects/yellowflare", num = 1, vel = 0, die = 0.1, alpha = 255, size = 20}
        },
        metal_broken = {
            {mat = "effects/spark", num = 35, vel = 260, die = 1.2, alpha = 255, size = 1.8, gravity = -350, collide = true, bounce = 0.45},
            {mat = "effects/yellowflare", num = 1, vel = 0, die = 0.16, alpha = 255, size = 45},
            {mat = "particle/smokesprites_000", mats = 9, num = 3, vel = 24, die = 1.7, alpha = 120, size = 10, endsize = 22, color = Color(100, 100, 100)}
        }
    }

    net.Receive("MeleeBlockEffect", function()
        local pos = net.ReadVector()
        local effects = blockEffects[net.ReadString()]
        if not effects then return end

        local emitter = ParticleEmitter(pos)
        for _, fx in ipairs(effects) do
            for i = 1, fx.num do
                local part = emitter:Add(fx.mat .. (fx.mats and math.random(fx.mats) or ""), pos)
                if not part then continue end
                part:SetVelocity(VectorRand() * fx.vel + Vector(0, 0, fx.up or 0))
                part:SetDieTime(fx.die)
                part:SetStartAlpha(fx.alpha)
                part:SetEndAlpha(0)
                part:SetStartSize(fx.size)
                part:SetEndSize(fx.endsize or 0)
                part:SetRoll(math.Rand(0, 360))
                part:SetGravity(Vector(0, 0, fx.gravity or 0))
                part:SetCollide(fx.collide or false)
                part:SetBounce(fx.bounce or 0)
                if fx.color then part:SetColor(fx.color.r, fx.color.g, fx.color.b) end
            end
        end
        emitter:Finish()
    end)

    net.Receive("melee_attack", function()
        local ent = net.ReadEntity()
        local anim, time = net.ReadString(), net.ReadFloat()
        local cycling, reverse, sendtoclient = net.ReadBool(), net.ReadBool(), net.ReadBool()

        if not IsValid(ent) or not ent.IsLocal or ent:IsLocal() and not sendtoclient then return end
        ent:PlayAnim(anim, time, cycling, nil, reverse)

        local owner = ent:GetOwner()
        if (anim == "attack" or anim == "attack2") and IsValid(owner) and owner.AnimRestartGesture then
            owner:AnimRestartGesture(GESTURE_SLOT_ATTACK_AND_RELOAD, ACT_HL2MP_GESTURE_RANGE_ATTACK_SLAM, true)
        end
    end)
end

function SWEP:PlayAnim(anim, time, cycling, callback, reverse, sendtoclient)
    if SERVER then
        net.Start("melee_attack")
        net.WriteEntity(self)
        net.WriteString(anim)
        net.WriteFloat(time)
        net.WriteBool(cycling or false)
        net.WriteBool(reverse or false)
        net.WriteBool(sendtoclient or false)
        net.SendPVS(self:GetPos())
    return end
    if not IsValid(self:GetWM()) or not IsValid(self:GetOwner()) or self:GetOwner():GetActiveWeapon() ~= self then
		self.tries = self.tries - 1
		if self.tries > 0 then
			timer.Simple(0.01,function()
                if not IsValid(self) then return end
				self:PlayAnim(anim,time,cycling,callback,reverse)
			end)
		end
		return
	end
    self.tries = 10

    if self:GetWM():GetModel() ~= self.WorldModelReal then self:GetWM():SetModel(self.WorldModelReal) end

    self:GetWM():SetSequence(self.AnimList[anim] or anim)
    self.animtime = CurTime() + time
    self.animspeed = time
    self.cycling = cycling
    self.reverseanim = reverse
    if callback then
        self.callback = callback
    end
end

function SWEP:NPCThink()
    local npc = self:GetOwner()
    local holdType = npc:GetClass() == "npc_metropolice" and "smg" or "melee"
    if self.NPCHoldType ~= holdType then
        self.NPCHoldType = holdType
        self:SetWeaponHoldType(holdType)
    end

    local enemy = npc:GetEnemy()
    if not enemy then return end

    local dist = enemy:GetPos():Distance(npc:GetPos())

    if dist < 85 and (self.LastNPCAttack or 0) < CurTime() then
		local timerId = (self:EntIndex() .. "_NPCAttack")
		if timer.Exists(timerId) then return end

        local dmg = math.random(self.DamagePrimary - 3, self.DamagePrimary + 3)

        local tr = {}
        tr.start = npc:EyePos()
        tr.endpos = enemy.EyePos and enemy:EyePos() or enemy:GetPos()
        tr.filter = npc

        local trace = util.TraceLine(tr)

        local trEnt = IsValid(trace.Entity) and trace.Entity
		if IsValid(trEnt) then
			self.LastNPCAttack = CurTime() + (self.AnimTime1 or 1)
			npc:EmitSound(self.SwingSound or self.AttackSwing or "weapons/slam/throw.wav", 70, self.SwingSoundPitch and (istable(self.SwingSoundPitch) and math.random(self.SwingSoundPitch[1], self.SwingSoundPitch[2]) or self.SwingSoundPitch) or math.random(95,110))

            npc:SetSchedule(SCHED_MELEE_ATTACK1)
			timer.Create(timerId, (self.AttackTime + 0.1) or 0.4, 1, function()
				if IsValid(self) and IsValid(npc) and npc:Alive() and IsValid(trEnt) then
					local mul = 1
					mul = mul * (self:BehindAttack(trEnt) and 2 or 1)
					mul = mul * self:BlockingLogic(trEnt, mul, false, trace)
					trEnt:PrecacheGibs()

					dmg = dmg * mul
					local dmginfo = DamageInfo()
					dmginfo:SetAttacker(npc)
					dmginfo:SetInflictor(self)
					dmginfo:SetDamage(dmg)
					dmginfo:SetDamageForce(trace.Normal * dmg * MELEE_GLOBAL_KNOCKBACK_MUL)
					dmginfo:SetDamageType(self.DamageType)
					dmginfo:SetDamagePosition(trace.HitPos)
					trEnt:TakeDamageInfo(dmginfo)
					npc:EmitSound("hitregister.ogg", 75, 115)
					npc:EmitSound(self.AttackHitFlesh, 75)
					if self.HitFleshExtra and #self.HitFleshExtra > 0 then
						local snd = table.Random(self.HitFleshExtra)
						npc:EmitSound(snd, 75, self.HitFleshExtraPitch and (istable(self.HitFleshExtraPitch) and math.random(self.HitFleshExtraPitch[1], self.HitFleshExtraPitch[2]) or self.HitFleshExtraPitch) or 100)
					end

					if self.HitFleshPlus then
						npc:EmitSound(self.HitFleshPlus, 75)
					end

					if trEnt:IsPlayer() then
						hg.AddForceRag(trEnt, trace.PhysicsBone or 0, trace.Normal * math.min(dmg, 25) * 400 * MELEE_GLOBAL_KNOCKBACK_MUL, 0.5)

						self:PunchPlayer(trEnt, false, trace.Normal, dmg)

						local phys = trEnt:GetPhysicsObjectNum(trace.PhysicsBone or 0)

						if IsValid(phys) then
							local forceMultiplier = math.min(dmg, 25) * 400 * MELEE_GLOBAL_KNOCKBACK_MUL
							phys:ApplyForceCenter(trace.Normal * forceMultiplier * 0.8)
							phys:ApplyForceOffset(trace.Normal * forceMultiplier * 0.2, trace.HitPos)
						end
					end
				end
				if timer.Exists(timerId) then timer.Remove(timerId) end
			end)
        end
    end
end

function SWEP:GetNPCRestTimes()
	return self.AnimTime1, self.AnimTime1
end

function SWEP:GetCapabilities()
    if (self.NPCThinktime or 0) < CurTime() then self.NPCThinktime = CurTime() + 0.01 self:NPCThink() end
    return bit.bor( CAP_WEAPON_MELEE_ATTACK1, CAP_MOVE_GROUND )
end

local aiIdle, aiWalk, aiRun = ACT_HL2MP_IDLE_KNIFE, ACT_HL2MP_WALK_KNIFE, ACT_HL2MP_RUN_KNIFE
local aiSwing = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE
local aiBase = {
    [ACT_IDLE] = aiIdle, [ACT_IDLE_ANGRY] = aiIdle, [ACT_IDLE_RELAXED] = aiIdle, [ACT_IDLE_STIMULATED] = aiIdle, [ACT_IDLE_AGITATED] = aiIdle,
    [ACT_WALK] = aiWalk, [ACT_WALK_AIM] = aiWalk, [ACT_WALK_AIM_RELAXED] = aiWalk, [ACT_WALK_AIM_STIMULATED] = aiWalk, [ACT_WALK_AIM_AGITATED] = aiWalk,
    [ACT_WALK_RELAXED] = aiWalk, [ACT_WALK_STIMULATED] = aiWalk, [ACT_WALK_AGITATED] = aiWalk,
    [ACT_RUN] = aiRun, [ACT_RUN_RELAXED] = aiRun, [ACT_RUN_STIMULATED] = aiRun, [ACT_RUN_AGITATED] = aiRun, [ACT_RUN_CROUCH] = aiRun, [ACT_RUN_CROUCH_AIM] = aiRun,
    [ACT_RUN_AIM] = aiRun, [ACT_RUN_AIM_RELAXED] = aiRun, [ACT_RUN_AIM_STIMULATED] = aiRun, [ACT_RUN_AIM_AGITATED] = aiRun, [ACT_MP_RUN] = aiRun
}
local aiAim = {
    [ACT_IDLE_AIM_RELAXED] = aiIdle, [ACT_IDLE_AIM_STIMULATED] = aiIdle, [ACT_IDLE_AIM_AGITATED] = aiIdle,
    [ACT_RANGE_ATTACK1] = aiSwing, [ACT_RANGE_ATTACK1_LOW] = aiSwing, [ACT_MELEE_ATTACK1] = aiSwing, [ACT_MELEE_ATTACK2] = aiSwing, [ACT_SPECIAL_ATTACK1] = aiSwing,
    [ACT_RANGE_AIM_LOW] = aiIdle, [ACT_COVER_LOW] = aiIdle,
    [ACT_SMALL_FLINCH] = ACT_RANGE_ATTACK_PISTOL, [ACT_BIG_FLINCH] = ACT_RANGE_ATTACK_PISTOL
}
local aiTypes = {
    melee = aiAim,
    shotgun = aiAim,
    pistol = {
        [ACT_IDLE_AIM_RELAXED] = aiIdle, [ACT_IDLE_AIM_STIMULATED] = aiIdle, [ACT_IDLE_AIM_AGITATED] = aiIdle,
        [ACT_RANGE_ATTACK1] = aiSwing, [ACT_RANGE_ATTACK1_LOW] = aiSwing, [ACT_MELEE_ATTACK1] = aiSwing, [ACT_MELEE_ATTACK2] = aiSwing, [ACT_SPECIAL_ATTACK1] = aiSwing,
        [ACT_RANGE_AIM_LOW] = ACT_IDLE_SHOTGUN, [ACT_COVER_LOW] = ACT_IDLE_SHOTGUN
    },
    smg = {
        [ACT_MELEE_ATTACK1] = ACT_MELEE_ATTACK_SWING, [ACT_RANGE_ATTACK1] = ACT_MELEE_ATTACK_SWING, [ACT_SPECIAL_ATTACK1] = ACT_RANGE_ATTACK_THROW,
        [ACT_SMALL_FLINCH] = ACT_RANGE_ATTACK_PISTOL, [ACT_BIG_FLINCH] = ACT_RANGE_ATTACK_PISTOL
    }
}

function SWEP:SetupWeaponHoldTypeForAI(t)
    self.ActivityTranslateAI = {}
    if not aiTypes[t] then return end

    table.Merge(self.ActivityTranslateAI, aiBase)
    table.Merge(self.ActivityTranslateAI, aiTypes[t])
end

function SWEP:CanBePickedUpByNPCs()
	return true
end
