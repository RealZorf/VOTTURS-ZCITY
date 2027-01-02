
local vecZero = Vector(0, 0, 0)
local angZero = Angle(0, 0, 0)
local shadowparams = {}

local function manipulateFingerChainSafe(ragdoll, side, ang)
	if not IsValid(ragdoll) then return end

	for i = 1, 4 do
		local bone = ragdoll:LookupBone("ValveBiped.Bip01_" .. side .. "_Finger" .. tostring(i) .. "1")
		if bone then
			ragdoll:ManipulateBoneAngles(bone, ang)
		end
	end
end

--[[
local ply = Entity(1)
local tbl = {}
for i = 0,ply:GetBoneCount()-1 do
	local physbone = ply:TranslateBoneToPhysBone(i)
	if physbone != -1 and not tbl[physbone] then
		tbl[physbone] = ply:GetBoneName(i)
	end
end
for i,bon in ipairs(tbl) do
	print("["..i.."] = "..'"'..bon..'"'..",")
end
]]

local defaultBones = {
	[0] = "ValveBiped.Bip01_Pelvis",
	[1] = "ValveBiped.Bip01_Spine2",
	[2] = "ValveBiped.Bip01_R_UpperArm",
	[3] = "ValveBiped.Bip01_L_UpperArm",
	[4] = "ValveBiped.Bip01_L_Forearm",
	[5] = "ValveBiped.Bip01_L_Hand",
	[6] = "ValveBiped.Bip01_R_Forearm",
	[7] = "ValveBiped.Bip01_R_Hand",
	[8] = "ValveBiped.Bip01_R_Thigh",
	[9] = "ValveBiped.Bip01_R_Calf",
	[10] = "ValveBiped.Bip01_Head1",
	[11] = "ValveBiped.Bip01_L_Thigh",
	[12] = "ValveBiped.Bip01_L_Calf",
	[13] = "ValveBiped.Bip01_L_Foot",
	[14] = "ValveBiped.Bip01_R_Foot",
}

local right_arm = {
	["ValveBiped.Bip01_R_UpperArm"] = true,
	["ValveBiped.Bip01_R_Forearm"] = true,
	["ValveBiped.Bip01_R_Hand"] = true,
}

local left_arm = {
	["ValveBiped.Bip01_L_UpperArm"] = true,
	["ValveBiped.Bip01_L_Forearm"] = true,
	["ValveBiped.Bip01_L_Hand"] = true,
}

local dislocationPhysicsBones = {
	["ValveBiped.Bip01_L_UpperArm"] = "larm",
	["ValveBiped.Bip01_L_Forearm"] = "larm",
	["ValveBiped.Bip01_L_Hand"] = "larm",
	["ValveBiped.Bip01_R_UpperArm"] = "rarm",
	["ValveBiped.Bip01_R_Forearm"] = "rarm",
	["ValveBiped.Bip01_R_Hand"] = "rarm",
	["ValveBiped.Bip01_L_Thigh"] = "lleg",
	["ValveBiped.Bip01_L_Calf"] = "lleg",
	["ValveBiped.Bip01_L_Foot"] = "lleg",
	["ValveBiped.Bip01_R_Thigh"] = "rleg",
	["ValveBiped.Bip01_R_Calf"] = "rleg",
	["ValveBiped.Bip01_R_Foot"] = "rleg"
}

local function isDislocatedPhysicsBone(ragdoll, physNumber, org)
	if not org then return false end

	local bone = ragdoll:TranslatePhysBoneToBone(physNumber)
	if not bone or bone < 0 then return false end

	local key = dislocationPhysicsBones[ragdoll:GetBoneName(bone)]
	return key and org[key .. "dislocation"] or false
end

local function isClimbSurface(ent, choking, hitWorld)
	if IsValid(choking) then return false end
	if hitWorld or ent == game.GetWorld() then return true end
	if not IsValid(ent) then return false end
	if ent:IsPlayer() or ent:IsNPC() or ent:IsVehicle() or ent:IsRagdoll() then return false end
	return true
end

hg.cachedmodels = hg.cachedmodels or {}

local function realPhysNum(ragdoll, physNumber)
	local bone = defaultBones[physNumber]
	local model = ragdoll:GetModel()
	
	if hg.cachedmodels[model] and hg.cachedmodels[model][bone] then
		return hg.cachedmodels[model][bone]
	else
		hg.cacheModel(ragdoll)
		
		return hg.cachedmodels[model] and hg.cachedmodels[model][bone] or 0
	end
end


hg.realPhysNum = realPhysNum

local function getRagdollControlPhysics(ragdoll)
	local torsoRoot = ragdoll.HGTorsoUpperRootPhys
	if torsoRoot ~= nil then
		local phys = ragdoll:GetPhysicsObjectNum(torsoRoot)
		if IsValid(phys) then return phys end
	end
	return ragdoll:GetPhysicsObject()
end
local oldtime
function hg.ShadowControl(ragdoll, physNumber, ss, ang, maxang, maxangdamp, pos, maxspeed, maxspeeddamp)
	if not IsValid(ragdoll) then return end
	physNumber = realPhysNum(ragdoll, physNumber) or 0
	if ragdoll.HGTorsoHiddenPhysLookup and ragdoll.HGTorsoHiddenPhysLookup[physNumber] then return end
	local phys = ragdoll:GetPhysicsObjectNum(physNumber)
	if not IsValid(phys) then return end
	local owner = ragdoll.ply
	if IsValid(owner) and isDislocatedPhysicsBone(ragdoll, physNumber, owner.organism) then return end

	shadowparams.secondstoarrive = ss
	shadowparams.angle = ang
	shadowparams.maxangular = maxang and maxang * (ragdoll.power or 1)-- * (hg.IdealMassPlayer[physNumber] and hg.IdealMassPlayer[physNumber] / phys:GetMass() or 0)
	shadowparams.maxangulardamp = maxangdamp
	shadowparams.pos = pos
	shadowparams.maxspeed = maxspeed and maxspeed * (ragdoll.power or 1)
	shadowparams.maxspeeddamp = maxspeeddamp
	shadowparams.dampfactor = 0.9

	phys:Wake()
	phys:ComputeShadowControl(shadowparams)
end

local shadowControl = hg.ShadowControl

local CacheFakeRagdollData = hg.CacheFakeRagdollData

local function ensureFakeRagdollCache(ragdoll)
	if not IsValid(ragdoll) then return end
	if ragdoll.ZCPhysicsObjectCount ~= nil then return end
	if CacheFakeRagdollData then
		CacheFakeRagdollData(ragdoll)
	end
end

local function cachedLookupBone(ragdoll, bonename)
	if not IsValid(ragdoll) then return nil end

	ensureFakeRagdollCache(ragdoll)

	local cache = ragdoll.ZCBoneLookup
	if cache and cache[bonename] ~= nil then
		return cache[bonename] or nil
	end

	local bone = ragdoll:LookupBone(bonename)
	ragdoll.ZCBoneLookup = cache or {}
	ragdoll.ZCBoneLookup[bonename] = bone or false

	return bone
end

local function cachedLookupAttachment(ragdoll, attachmentName)
	if not IsValid(ragdoll) then return nil end

	ensureFakeRagdollCache(ragdoll)

	local cache = ragdoll.ZCAttachmentLookup
	if cache and cache[attachmentName] ~= nil then
		return cache[attachmentName] or nil
	end

	local attachment = ragdoll:LookupAttachment(attachmentName)
	ragdoll.ZCAttachmentLookup = cache or {}
	ragdoll.ZCAttachmentLookup[attachmentName] = attachment or false

	return attachment
end

local function getCachedHeadPhys(ragdoll)
	if not IsValid(ragdoll) then return nil end

	ensureFakeRagdollCache(ragdoll)

	local physBone = ragdoll.ZCHeadPhysBone
	if physBone == nil then
		local headBone = cachedLookupBone(ragdoll, "ValveBiped.Bip01_Head1")
		physBone = headBone and ragdoll:TranslateBoneToPhysBone(headBone) or -1
		ragdoll.ZCHeadPhysBone = physBone
	end

	if physBone < 0 then return nil end

	return ragdoll:GetPhysicsObjectNum(physBone)
end

local physicalDislocationPoses = {
	larm = {
		root = "ValveBiped.Bip01_L_UpperArm",
		bones = {"ValveBiped.Bip01_L_UpperArm", "ValveBiped.Bip01_L_Forearm", "ValveBiped.Bip01_L_Hand"},
		angle = Angle(14, -17, -46)
	},
	rarm = {
		root = "ValveBiped.Bip01_R_UpperArm",
		bones = {"ValveBiped.Bip01_R_UpperArm", "ValveBiped.Bip01_R_Forearm", "ValveBiped.Bip01_R_Hand"},
		angle = Angle(14, 17, 46)
	},
	lleg = {
		root = "ValveBiped.Bip01_L_Thigh",
		bones = {"ValveBiped.Bip01_L_Thigh", "ValveBiped.Bip01_L_Calf", "ValveBiped.Bip01_L_Foot"},
		angle = Angle(-4, -10, -22)
	},
	rleg = {
		root = "ValveBiped.Bip01_R_Thigh",
		bones = {"ValveBiped.Bip01_R_Thigh", "ValveBiped.Bip01_R_Calf", "ValveBiped.Bip01_R_Foot"},
		angle = Angle(-4, 10, 22)
	}
}

local dislocationTraceMins = Vector(-2, -2, -2)
local dislocationTraceMaxs = Vector(2, 2, 2)

function hg.ApplyPhysicalRagdollDislocation(ragdoll, key, force)
	if not IsValid(ragdoll) or not ragdoll:IsRagdoll() then return false end

	local pose = physicalDislocationPoses[key]
	if not pose then return false end

	ragdoll.ZCPhysicalDislocations = ragdoll.ZCPhysicalDislocations or {}
	if ragdoll.ZCPhysicalDislocations[key] and not force then return true end

	local rootBone = cachedLookupBone(ragdoll, pose.root)
	if not rootBone then return false end
	local pivot, rootAngles = ragdoll:GetBonePosition(rootBone)
	if not pivot or not rootAngles then return false end
	local _, displacedAngles = LocalToWorld(vector_origin, pose.angle, pivot, rootAngles)

	for _, boneName in ipairs(pose.bones) do
		local bone = cachedLookupBone(ragdoll, boneName)
		local physBone = bone and ragdoll:TranslateBoneToPhysBone(bone) or -1
		local phys = physBone >= 0 and ragdoll:GetPhysicsObjectNum(physBone) or nil
		if not IsValid(phys) then continue end

		local oldPos = phys:GetPos()
		local localPos, localAngles = WorldToLocal(oldPos, phys:GetAngles(), pivot, rootAngles)
		local worldPos, worldAngles = LocalToWorld(localPos, localAngles, pivot, displacedAngles)
		if key == "lleg" or key == "rleg" then
			local tr = util.TraceHull({
				start = oldPos,
				endpos = worldPos,
				mins = dislocationTraceMins,
				maxs = dislocationTraceMaxs,
				filter = ragdoll,
				mask = MASK_SOLID_BRUSHONLY
			})

			if tr.StartSolid then
				worldPos = oldPos
			elseif tr.Hit then
				worldPos = tr.HitPos + tr.HitNormal * 2
			end
		end
		phys:SetPos(worldPos)
		phys:SetAngles(worldAngles)
		phys:Wake()
	end

	ragdoll.ZCPhysicalDislocations[key] = true
	ragdoll:SetNWBool("ZCPhysicalDislocation_" .. key, true)
	return true
end

function hg.ApplyPhysicalDislocationForOwner(owner, key)
	if not IsValid(owner) then return end

	local ragdoll = owner:IsRagdoll() and owner or owner.FakeRagdoll
	if not IsValid(ragdoll) and owner.GetNWEntity then
		ragdoll = owner:GetNWEntity("FakeRagdoll")
	end
	if not IsValid(ragdoll) then return end

	timer.Simple(0, function()
		if IsValid(ragdoll) then hg.ApplyPhysicalRagdollDislocation(ragdoll, key, true) end
	end)
end

hook.Add("Ragdoll_Create", "VisiblePhysicalDislocations", function(ply, ragdoll)
	timer.Simple(0, function()
		if not IsValid(ply) or not IsValid(ragdoll) or not ply.organism then return end

		for key in pairs(physicalDislocationPoses) do
			if ply.organism[key .. "dislocation"] then
				hg.ApplyPhysicalRagdollDislocation(ragdoll, key)
			end
		end
	end)
end)

concommand.Add("hg_debug_dislocation_physics", function(ply, _, args)
	if IsValid(ply) and not zb.HasAccess(ply, "staff debug") then return end

	local command = string.lower(args[1] or "all")
	local target
	if IsValid(ply) then
		target = string.lower(args[2] or "look") == "self" and ply or hg.eyeTrace(ply).Entity
		if not IsValid(target) then target = ply end
	else
		print("hg_debug_dislocation_physics must be run by a player so a target can be selected.")
		return
	end

	local owner = target:IsRagdoll() and (hg.RagdollOwner(target) or target:GetNWEntity("ply")) or target
	local org = IsValid(owner) and owner.organism or target.organism
	local ragdoll = target:IsRagdoll() and target or (IsValid(owner) and owner.FakeRagdoll)
	if not org then
		ply:ChatPrint("No organism found on that target.")
		return
	end

	local keys = {"larm", "rarm", "lleg", "rleg", "jaw"}
	if command == "clear" then
		for _, key in ipairs(keys) do
			org[key .. "dislocation"] = false
			if IsValid(ragdoll) then
				ragdoll:SetNWBool("ZCPhysicalDislocation_" .. key, false)
				if ragdoll.ZCPhysicalDislocations then ragdoll.ZCPhysicalDislocations[key] = nil end
			end
		end
	elseif command == "all" then
		for _, key in ipairs(keys) do
			org[key .. "dislocation"] = true
			if IsValid(ragdoll) then hg.ApplyPhysicalRagdollDislocation(ragdoll, key) end
		end
	elseif physicalDislocationPoses[command] or command == "jaw" then
		local state = not org[command .. "dislocation"]
		org[command .. "dislocation"] = state
		if IsValid(ragdoll) and physicalDislocationPoses[command] then
			if state then
				hg.ApplyPhysicalRagdollDislocation(ragdoll, command)
			else
				ragdoll:SetNWBool("ZCPhysicalDislocation_" .. command, false)
				if ragdoll.ZCPhysicalDislocations then ragdoll.ZCPhysicalDislocations[command] = nil end
			end
		end
	else
		ply:ChatPrint("Usage: hg_debug_dislocation_physics <larm|rarm|lleg|rleg|jaw|all|clear> [look|self]")
		return
	end

	if IsValid(org.owner) then org.owner.fullsend = true end
	ply:ChatPrint("Physical dislocation test applied to " .. tostring(IsValid(owner) and owner or target) .. ".")
end)

hook.Add("Fake", "Contorl", function(ply, ragdoll)
	ragdoll.cooldownLH = 0
	ragdoll.cooldownRH = 0
end)

local att, trace, ent

local tr = {
	filter = {}
}

local hg_fake_stamina = CreateConVar("hg_fake_stamina", "1", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Enables stamina when ragdolled", 0, 1)

local util_TraceLine, util_TraceHull = util.TraceLine, util.TraceHull
local game_GetWorld = game.GetWorld
local ang, ang2, ang3 = Angle(0, 0, 0), Angle(0, 0, 0),  Angle(0, 0, 0)
local time

local height = Vector(0, 0, 72) --28 eye level if crouched
local util_PointContents, bit_band, hook_Run = util.PointContents, bit.band, hook.Run
local forceArm = 600
local forceArm_dump = 450

local models_female = {
	["models/player/group01/female_01.mdl"] = true,
	["models/player/group01/female_02.mdl"] = true,
	["models/player/group01/female_03.mdl"] = true,
	["models/player/group01/female_04.mdl"] = true,
	["models/player/group01/female_05.mdl"] = true,
	["models/player/group01/female_06.mdl"] = true,
	["models/player/group03/female_01.mdl"] = true,
	["models/player/group03/female_02.mdl"] = true,
	["models/player/group03/female_03.mdl"] = true,
	["models/player/group03/female_04.mdl"] = true,
	["models/player/group03/female_05.mdl"] = true,
	["models/player/group03/police_fem.mdl"] = true
}

local vector_zero = Vector(0,0,0)
local vector_usehull = Vector(6, 6, 6)

local hg_shitty_fake = CreateConVar("hg_shitty_fake", "1", FCVAR_ARCHIVE + FCVAR_NOTIFY, "enable shitty fake", 0, 1)

local speedupbones = {
	["ValveBiped.Bip01_L_Foot"] = true,
	["ValveBiped.Bip01_R_Foot"] = true,
}

local vecfive = Vector(5,5,5)

local player_GetHumans = player.GetHumans

-- holding a wound with E + SPACE, ported from remorseism
local wound_offsets = { -- arteries sit a bit away from where the wound is saved
	["arteria"] = Vector(2, 2.85, 0),
	["spineartery"] = Vector(1.5, 0, 4),
	["larmartery"] = Vector(0.5, 0, 1.5),
	["rarmartery"] = Vector(0.5, 0, 1.5),
	["llegartery"] = Vector(1, 0, 2.5),
	["rlegartery"] = Vector(1, 0, 2.5),
	["ValveBiped.Bip01_L_Forearmartery"] = Vector(2, 0, 2.5),
	["ValveBiped.Bip01_R_Forearmartery"] = Vector(2, 0, 2.5),
	["ValveBiped.Bip01_L_Calfartery"] = Vector(2.5, 0, 4),
	["ValveBiped.Bip01_R_Calfartery"] = Vector(2.5, 0, 4)
}

local hold_arms = { -- physbone, distance from the wound, speed, damping
	left = {{3, 14, 18, 12}, {4, 8, 55, 14}, {5, 4, 55, 14}},
	right = {{2, 14, 18, 12}, {6, 8, 55, 14}, {7, 4, 55, 14}}
}

local function findHeldWound(org, ragdoll, wounds, left, right)
	local best

	for _, wound in ipairs(wounds) do
		-- an arm can't reach its own wounds
		if not (left and not left_arm[wound[4]] or right and not right_arm[wound[4]]) or not cachedLookupBone(ragdoll, wound[4]) then continue end
		if wound == org.heldWound then return wound end -- don't jump between wounds
		if not best or wound[1] > best[1] then best = wound end
	end

	return best
end

-- picks the wound and which hands go on it: 1 left, 2 right, 3 both
local function pickHeldWound(ply, org, ragdoll, wep)
	local left = not org.larmamputated and not org.larmdislocation and not IsValid(ragdoll.ConsLH)
	local right = not org.rarmamputated and not org.rarmdislocation and not IsValid(ragdoll.ConsRH)
	local wound = findHeldWound(org, ragdoll, org.arterialwounds, left, right) or findHeldWound(org, ragdoll, org.wounds, left, right)
	if not wound then return end

	local start = ragdoll:GetPos()
	if not util_TraceLine({start = start, endpos = start - vector_up * 60, filter = {ply, ragdoll}}).Hit then return end

	left = left and not left_arm[wound[4]]
	right = right and not right_arm[wound[4]]
	if left and IsValid(wep) and wep:GetClass() ~= "weapon_hands_sh" then right = false end -- keeps the gun in the other hand

	return wound, (left and 1 or 0) + (right and 2 or 0)
end

local function setHeldWound(ply, org, wound, hands)
	if org.heldWoundHands ~= hands then ply:SetNWInt("HoldingWound", hands) end
	org.heldWound = wound
	org.heldWoundHands = hands
end

local function moveArmToWound(ragdoll, arm, pos)
	for _, part in ipairs(arm) do
		local phys = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, part[1]))
		if not IsValid(phys) then continue end

		local target = phys:GetPos()
		target:Sub(pos)
		target:Normalize()
		target:Mul(part[2])
		target:Add(pos)
		shadowControl(ragdoll, part[1], 0.03, nil, nil, nil, target, part[3], part[4])
	end
end

-- returns which hands are busy
local function holdWound(ply, org, ragdoll, wep, ragdollcombat)
	if not ply:KeyDown(IN_JUMP) or not ply:KeyDown(IN_USE) or not org.canmove or ragdollcombat or ply:InVehicle() then
		setHeldWound(ply, org, nil, 0)
		return
	end

	local time = CurTime()
	if (org.heldWoundPick or 0) < time then
		org.heldWoundPick = time + 0.1

		local wound, hands = pickHeldWound(ply, org, ragdoll, wep)
		setHeldWound(ply, org, wound, hands or 0)
	end

	local wound, hands = org.heldWound, org.heldWoundHands
	if not wound then return end

	org.heldWoundTime = time

	local offset = wound_offsets[wound[7]]
	local pos = LocalToWorld(offset and wound[2] + offset or wound[2], wound[3], ragdoll:GetBonePosition(cachedLookupBone(ragdoll, wound[4])))
	local left, right = hands ~= 2, hands ~= 1

	if left then moveArmToWound(ragdoll, hold_arms.left, pos) end
	if right then moveArmToWound(ragdoll, hold_arms.right, pos) end

	return left, right
end

hook.Add("Think", "Fake", function()
	hg.humans_cached = player_GetHumans()

	for ply, ragdoll in pairs(hg.ragdollFake) do
		if not IsValid(ply) or not IsValid(ragdoll) then
			hg.ragdollFake[ply] = nil
			continue
		end
		ensureFakeRagdollCache(ragdoll)

		local torso = ragdoll.ZCSpine2Bone
		if torso then
			local torsopos, ang = ragdoll:GetBonePosition(torso)

			if IsValid(ragdoll.bull) and (ragdoll.bull.lastposset or 0) < CurTime() then
				ragdoll.bull.lastposset = CurTime() + 0.5
				
				ragdoll.bull:SetPos(torsopos + vector_up * 5)
				--ragdoll.bull:Remove()
				--if ply.FakeRagdoll == ragdoll then ply:SetPos(ragdoll:GetPos()) end
			end
		end

		if hook_Run("CanControlFake", ply, ragdoll) ~= nil then
			if ply.organism then setHeldWound(ply, ply.organism, nil, 0) end
			ply.lastFake = 0
			--ply:SetNetVar("lastFake",0)
			if ply:Alive() and ply.FakeRagdoll == ragdoll and !ply:InVehicle() then
				if !hg.RagdollCombatInUse(ply) then hg.SetFreemove(ply, false) end

				local headMatrix = ragdoll.ZCHeadBone and ragdoll:GetBoneMatrix(ragdoll.ZCHeadBone)
				ply:SetPos(headMatrix and headMatrix:GetTranslation() or ragdoll:GetPos())
			end
			continue
		end

		ragdoll.dtime = (SysTime() - (ragdoll.lastCallTime or SysTime())) * game.GetTimeScale()
		ragdoll.lastCallTime = SysTime()
		-- capped so a server hitch doesn't turn into one huge pull that rips the grip off the wall
		local pullTime = math.min(ragdoll.dtime, engine.TickInterval() * 2)

		local velocityPhys = getRagdollControlPhysics(ragdoll)
		local ragdollVelocity = IsValid(velocityPhys) and velocityPhys:GetVelocity() or vector_zero
		local vellen = ragdollVelocity:Length()

		local org = ply.organism
		local wep = ply:GetActiveWeapon()

		local power = org.pain and ((org.pain > 50 or org.blood < 2900 or org.o2[1] < 5) and 0.3) or ((org.pain > 20 or org.blood < 4200 or org.o2[1] < 10) and 0.5) or 1
		power = power * org.consciousness
		local model_scale = ragdoll.GetNWFloat and math.Clamp(ragdoll:GetNWFloat("ZCModelScale", 1), 0.1, 10) or 1
		local torsoControlScale = ragdoll.HGTorsoSeparated and (ragdoll.HGTorsoControlScale or 0.5) or 1
		ragdoll.power = power * math.Clamp(model_scale, 0.35, 2) * torsoControlScale

		local inmove = false
		
		local ragdollcombat = hg.RagdollCombatInUse(ply)
		if !ragdollcombat and ragdoll == ply.FakeRagdoll then
			hg.SetFreemove(ply, false)
		end

		if (org.lightstun < CurTime()) and org.spine1 < hg.organism.fake_spine1 and org.canmove and !ply.jumpedfake and (ply.FakeRagdoll ~= ragdoll or (ply.lastFake and ply.lastFake > CurTime() and util_TraceLine({
			start = ply:GetPos(),
			endpos = ply:GetPos() - vector_up * 10,
			filter = {ply, ragdoll}
		}).Hit)) then
			inmove = true

			local forceMul = ragdollcombat and 1 or 0.25
			local dampMul = ragdollcombat and 1 or 0.75
			local jumping = ragdollcombat and ply:KeyDown(IN_JUMP)
			local p = {secondstoarrive = 0.01, teleportdistance = 0}
			
			local ragbonecount = ragdoll.ZCPhysicsObjectCount or ragdoll:GetPhysicsObjectCount()
			for i = 0, ragbonecount - 1 do
				if ragdoll.HGTorsoHiddenPhysLookup and ragdoll.HGTorsoHiddenPhysLookup[i] then continue end
				local bone = ragdoll:TranslatePhysBoneToBone(i)
				local bonepos, boneang = ply:GetBonePosition(bone)
				if bonepos and boneang then
					local physobj = ragdoll:GetPhysicsObjectNum(i)

					if IsValid(physobj) then
						physobj:Wake()
						if isDislocatedPhysicsBone(ragdoll, i, org) then continue end

						local mass = physobj:GetMass() / 5
						p.pos = bonepos
						p.angle = boneang
						p.maxangular = 250 * forceMul * mass
						p.maxangulardamp = 100 * dampMul * mass
						p.maxspeed = 250 * forceMul * mass
						p.maxspeeddamp = 100 * dampMul * mass
						
						if jumping then
							if !ply.jumpedfake then
								ply.jumpedfake = true

								physobj:ApplyForceCenter(vector_up * 15000)
							end
						else
							ply.jumpedfake = nil
							physobj:ComputeShadowControl(p)
						end
					end
				end
			end

			if ply.FakeRagdoll ~= ragdoll then continue end
		elseif ply:Alive() then
			local headMatrix = ragdoll.ZCHeadBone and ragdoll:GetBoneMatrix(ragdoll.ZCHeadBone)
			local pos = headMatrix and headMatrix:GetTranslation() or ragdoll:GetPos()
			
			if !ply:KeyDown(IN_JUMP) then
				ply.jumpedfake = nil
			end

			if ragdollcombat then
				hg.SetFreemove(ply, true)
			end

			if ply:InVehicle() then
				ply:SetPos(vector_origin)
			else
				ply:SetPos(pos)
				--ply:SetVelocity(vector_origin)
			end
		end

		local angles = ply:EyeAngles()
		local eyesAttachment = ragdoll.ZCEyesAttachment or cachedLookupAttachment(ragdoll, "eyes")
		if eyesAttachment then
			local att = ragdoll:GetAttachment(eyesAttachment)
			if att then
				local _, LocalAng = WorldToLocal(vector_origin, angles, att.Pos, att.Ang)
				local eyeLimit = ply:InVehicle() and 0 or 30
				LocalAng[1] = math.Clamp(LocalAng[1], -eyeLimit, eyeLimit)
				LocalAng[2] = math.Clamp(LocalAng[2], -eyeLimit, eyeLimit)
				
				if ragdoll.organism and not ragdoll.organism.otrub then
					ragdoll.LastAng = LocalAng
				else
					LocalAng = ragdoll.LastAng or LocalAng
				end

				ragdoll:SetEyeTarget(LocalAng:Forward() * 10000)
			end
		end

		ang:Set(angles)

		local seatedTorso = ply:InVehicle() and !ishgweapon(wep) and ragdoll.seatedTorso and IsValid(ragdoll:GetParent()) and ragdoll:GetParent():LocalToWorldAngles(ragdoll.seatedTorso)
		if seatedTorso then
			ang:Set(hg.CapVehicleLook(ply, seatedTorso, angles:Forward(), 20))
		end
		
		if ishgweapon(wep) and !wep:IsPistolHoldType() then
			ang:RotateAroundAxis(ang:Up(), 30)
		end

		if (!ply:InVehicle() && (ply:KeyDown(IN_USE) || ((ishgweapon(wep)) && (ply:KeyDown(IN_ATTACK2) || (wep.IsResting and wep:IsResting()))) || (wep.ismelee && (ply:KeyDown(IN_ATTACK2) || ply:KeyDown(IN_ATTACK))))) || (ply:InVehicle() && not ply:KeyDown(IN_USE)) or ragdollcombat then
			if org.canmove and (!((ply:KeyDown(IN_MOVELEFT) or ply:KeyDown(IN_MOVERIGHT)) and ragdoll:IsOnFire()) or ply:InVehicle()) then
				local angl = angZero
				angl:Set(ang)
				if ply:KeyDown(IN_DUCK) then
					angl:RotateAroundAxis(angl:Right(), ishgweapon(wep) and 30 or 30)
				end
				--angl:RotateAroundAxis(angl:Right(), -90)
				angl:RotateAroundAxis(angl:Forward(), 90)
				angl:RotateAroundAxis(angl:Up(), 90)
				angl:RotateAroundAxis(angl:Forward(), ishgweapon(wep) and not wep:IsPistolHoldType() and 120 or 180)
				angl:RotateAroundAxis(angl:Up(), ishgweapon(wep) and wep:IsResting() and 50 - ply:EyeAngles().p or 0)
				shadowControl(ragdoll, 1, 0.1, seatedTorso or angl, 180, 20)
			end

			if org.canmovehead then
				--ang2 = Angle(-90,ang[2] - 90,0)
				local angl = angZero
				angl:Set(ang)
				if ply:KeyDown(IN_DUCK) then
					angl:RotateAroundAxis(angl:Right(), -90)
				end
				angl:RotateAroundAxis(angl:Forward(), 90)
				angl:RotateAroundAxis(angl:Up(), 90)
				shadowControl(ragdoll, 10, 0.1, angl, 100, 60) --,Vector(0,0,0),1000,1000)	
			end
		end

		local spine = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, 1))
		if not IsValid(spine) then continue end
		local rhand = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, 7))
		local lhand = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, 5))

		local angles2 = -(-angles)
		angles2:RotateAroundAxis(angles2:Right(),30)

		local forward = ply:KeyDown(IN_FORWARD)
		local back = ply:KeyDown(IN_BACK)
		time = CurTime()

		local holdLeft, holdRight = holdWound(ply, org, ragdoll, wep, ragdollcombat)
		
		if not holdLeft and not holdRight and ply.organism and ply.organism.wounds and not table.IsEmpty(ply.organism.wounds) and org.canmove and (ply.fakecd and (ply.fakecd + 1) > CurTime()) then
			local tr = {}
			tr.start = ragdoll:GetPos()
			tr.endpos = ragdoll:GetPos() - vector_up * 60
			tr.filter = {ply,ragdoll}
			local tracehuy = util.TraceLine(tr)

			if tracehuy.Hit then
				local wounds = ply.organism.wounds
				local wound = wounds[table.maxn(wounds) - 1] or wounds[table.maxn(wounds)]

				local woundBone = cachedLookupBone(ragdoll, wound[4])
				if woundBone then
					local pos, ang = LocalToWorld(wound[2], wound[3], ragdoll:GetBonePosition(woundBone))
					
					if not ply:KeyDown(IN_ATTACK) and !left_arm[wound[4]] and IsValid(lhand) then
						shadowControl(ragdoll, 3, 0.001, nil, nil, nil, spine:GetPos() + spine:GetAngles():Right() * -50, 25, 10)
						shadowControl(ragdoll, 5, 0.001, nil, nil, nil, pos - (pos - lhand:GetPos()):GetNormalized() * 2, 100, 10)
					end

					if not ply:KeyDown(IN_ATTACK2) and !right_arm[wound[4]] and IsValid(rhand) then
						shadowControl(ragdoll, 2, 0.001, nil, nil, nil,spine:GetPos() + spine:GetAngles():Right() * -50, 25, 10)
						shadowControl(ragdoll, 7, 0.001, nil, nil, nil, pos - (pos - rhand:GetPos()):GetNormalized() * 2, 100, 10)
					end

					if not ply:KeyDown(IN_USE) then
						local thigh = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, 8))
						if IsValid(thigh) then
							local target = thigh:GetPos()
							shadowControl(ragdoll, 10, 0.001, nil, nil, nil, target, 40, 10)
							shadowControl(ragdoll, 1, 0.001, nil, nil, nil, target, 0, 10)
							shadowControl(ragdoll, 2, 0.001, nil, nil, nil, target, 0, 10)
							shadowControl(ragdoll, 3, 0.001, nil, nil, nil, target, 20, 10)
						end
						shadowControl(ragdoll, 11, 0.001, nil, nil, nil, spine:GetPos() + spine:GetAngles():Forward() * 50, 30, 10)
						shadowControl(ragdoll, 8, 0.001, nil, nil, nil, spine:GetPos() + spine:GetAngles():Forward() * 50, 30, 10)
					end
				end
			end
		end
		
		if not wep.RagdollFunc then
			local force = math.max(1 - org.larm / 1.3, 0)
			if !holdLeft and (!IsValid(ragdoll.ConsLH) and (ply:KeyDown(IN_ATTACK) and !ishgweapon(wep)) or (((ishgweapon(wep) and (!wep:IsResting() or ply:KeyDown(IN_FORWARD) or ply:KeyDown(IN_BACK))) or wep.ismelee2) and (ply:KeyDown(IN_USE) or ply:KeyDown(IN_ATTACK2)))) then-- || ply:InVehicle() then
				if org.canmove and IsValid(lhand) then
					--if !ply:InVehicle() then
						ang2:Set(angles)
						local lower = (ishgweapon(wep) and (ply:KeyDown(IN_USE) or ply:KeyDown(IN_ATTACK2)))
						ang2:RotateAroundAxis(angles:Right(), lower and -20 or 0)
						ang2:RotateAroundAxis(angles:Up(), lower and 20 or 10)
						ang2:RotateAroundAxis(angles:Forward(), -45)
						

						shadowControl(ragdoll, 3, 0.002, ang2, forceArm * force, forceArm_dump)
						shadowControl(ragdoll, 4, 0.002, ang2, forceArm * force, forceArm_dump)
						ang2:RotateAroundAxis(ang2:Forward(), 135)
						ang2:RotateAroundAxis(ang2:Up(), 20)
						shadowControl(ragdoll, 5, 0.001, ang2, forceArm * 2, forceArm_dump, lhand:GetPos() + ang2:Forward() * 15 + ((vellen > 150 and ragdollVelocity / 224) or vector_zero), 500, 50)
						if ply:WaterLevel() == 1 then shadowControl(ragdoll, 1, 0.001, nil, nil, nil, lhand:GetPos(), 5, 0) end
					/*else
						ang2:Set(angles)
						ang2:RotateAroundAxis(angles:Up(), 0)
						ang2:RotateAroundAxis(angles:Right(), 0)
						ang2:RotateAroundAxis(angles:Forward(), -0)
						shadowControl(ragdoll, 5, 0.001, ang2, forceArm * 2, forceArm_dump * 2, ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_L_Hand")):GetTranslation() + ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetAngles():Up() * 4 + ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetAngles():Forward() * -3 + ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetAngles():Right() * 5 + ragdoll:GetVelocity() / 20, 5550, 1550)
					end*/
				end
			end

			local on_ground = (IsValid(ragdoll.ConsLH) or IsValid(ragdoll.ConsRH)) and util_TraceLine({
					start = spine:GetPos(),
					endpos = spine:GetPos() - vector_up * 58,
					filter = {ply, ragdoll},
					mask = MASK_SOLID,
				}).Hit
			ragdoll.ZCUnsupportedGrip = not on_ground and hg_fake_stamina:GetBool()
			
			local rightGrip, leftGrip
			if forward or back then
				local rh, lh = ragdoll.ConsRH, ragdoll.ConsLH
				rightGrip = IsValid(rh) and rh.Bone1 and ragdoll:GetPhysicsObjectNum(rh.Bone1)
				leftGrip = IsValid(lh) and lh.Bone1 and ragdoll:GetPhysicsObjectNum(lh.Bone1)
			end

			if forward then
				if IsValid(rightGrip) then
					local hand, torso = rightGrip, spine

					local force = angles2:Forward()
					force:Normalize()
					local climbPullMul = ragdoll.ConsRH.ZCClimbGrip and (ply.ClimbPullMul or 1) or 1
					force = force * 2000 * math.max((hand:GetPos() - torso:GetPos()):GetNormalized():Dot(angles2:Forward()) + 0.1, 0) * pullTime / 0.015 * ragdoll.power * climbPullMul
					
					force = force * 1 / math.max(torso:GetVelocity():Dot(angles2:Forward()) / 25, 1)

					hand:ApplyForceCenter(-force)
					torso:ApplyForceCenter(force)

					if org.rarm == 1 or org.rarmdislocation then
						org.painadd = org.painadd + ragdoll.dtime * 5
					end

					if hg_fake_stamina:GetBool() then
						org.stamina.subadd = org.stamina.subadd + 0.05 * (ragdoll.staminaRightModifyer or 0.5) * (on_ground and 0.25 or 1)
					end
				end

				if IsValid(leftGrip) then
					local hand, torso = leftGrip, spine

					local force = angles2:Forward()
					force:Normalize()
					local climbPullMul = ragdoll.ConsLH.ZCClimbGrip and (ply.ClimbPullMul or 1) or 1
					force = force * 2000 * math.max((hand:GetPos() - torso:GetPos()):GetNormalized():Dot(angles2:Forward()) + 0.1, 0) * pullTime / 0.015 * ragdoll.power * climbPullMul
					
					force = force * 1 / math.max(torso:GetVelocity():Dot(angles2:Forward()) / 25, 1)

					hand:ApplyForceCenter(-force)
					torso:ApplyForceCenter(force)

					if org.larm == 1 or org.larmdislocation then
						org.painadd = org.painadd + ragdoll.dtime * 5
					end

					if hg_fake_stamina:GetBool() then
						org.stamina.subadd = org.stamina.subadd + 0.05 * (ragdoll.staminaLeftModifyer or 0.5) * (on_ground and 0.25 or 1)
					end
				end
			end

			if back then
				if IsValid(rightGrip) then
					local hand, torso = rightGrip, spine

					local force = angles2:Forward()
					force:Normalize()
					force = -force * 1200 * math.min(10 / (hand:GetPos() - torso:GetPos()):Length(), 1) * pullTime / 0.015 * ragdoll.power

					hand:ApplyForceCenter(-force)
					torso:ApplyForceCenter(force)

					if org.rarm == 1 or org.rarmdislocation then
						org.painadd = org.painadd + ragdoll.dtime * 5
					end
				end

				if IsValid(leftGrip) then
					local hand, torso = leftGrip, spine

					local force = angles2:Forward()
					force:Normalize()
					force = -force * 1200 * math.min(10 / (hand:GetPos() - torso:GetPos()):Length(), 1) * pullTime / 0.015 * ragdoll.power
					
					hand:ApplyForceCenter(-force)
					torso:ApplyForceCenter(force)

					if org.larm == 1 or org.larmdislocation then
						org.painadd = org.painadd + ragdoll.dtime * 5
					end
				end
			end

			local force = math.max(1 - org.rarm / 1.3, 0)

			if !holdRight and (!IsValid(ragdoll.ConsRH) and ply:KeyDown(IN_ATTACK2) or ((ishgweapon(wep) or wep.ismelee2) and ply:KeyDown(IN_USE))) then-- || ply:InVehicle() then
				if org.canmove and IsValid(rhand) then
					--if org.shock > 1 and not ply:KeyDown(IN_ATTACK2) then angles = spine:GetAngles() end
					--if !ply:InVehicle() then
						ang2:Set(angles)
						ang2:RotateAroundAxis(angles:Up(), ishgweapon(wep) and -10 or 0)
						ang2:RotateAroundAxis(angles:Right(), ishgweapon(wep) and 10 or 0)
						ang2:RotateAroundAxis(angles:Forward(), -90)

						--if !ishgweapon(wep) then
							shadowControl(ragdoll, 2, 0.001, ang2, forceArm * force, forceArm_dump)
							shadowControl(ragdoll, 6, 0.001, ang2, forceArm * force, forceArm_dump)
						--end

						ang2:RotateAroundAxis(ang2:Forward(), 135)
						ang2:RotateAroundAxis(ang2:Up(), ishgweapon(wep) and 1 or 20)
						ang2:RotateAroundAxis(ang2:Forward(), ishgweapon(wep) and 120 or 0)
						shadowControl(ragdoll, 7, 0.001, ang2, forceArm * 2, forceArm_dump, rhand:GetPos() + ang2:Forward() * 15 + ((vellen > 150 and ragdollVelocity / 224) or vector_zero), ishgweapon(wep) and 500 or 500, ishgweapon(wep) and 50 or 50)
						if ply:WaterLevel() == 1 then shadowControl(ragdoll, 1, 0.001, nil, nil, nil, rhand:GetPos(), 5, 0) end
					/*else
						ang2:Set(angles)
						ang2:RotateAroundAxis(angles:Up(), 0)
						ang2:RotateAroundAxis(angles:Right(), 0)
						ang2:RotateAroundAxis(angles:Forward(), 180)
						shadowControl(ragdoll, 7, 0.001, ang2, forceArm * 2, forceArm_dump * 2, ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetTranslation() + ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetAngles():Up() * 5 + ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetAngles():Forward() * -1 + ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_R_Hand")):GetAngles():Right() * 2 + ragdoll:GetVelocity() / 20, 5550, 1550)
					end*/
				end
			end
			
			local choking = (IsValid(ragdoll.ConsRH) and IsValid(ragdoll.ConsRH.choking) and ragdoll.ConsRH.choking) or (IsValid(ragdoll.ConsLH) and IsValid(ragdoll.ConsLH.choking) and ragdoll.ConsLH.choking)
			local chokinghead = false
			local tr = {}

			if ply:KeyDown(IN_SPEED) and ply:KeyDown(IN_WALK) and IsValid(lhand) and IsValid(rhand) then
				local trace
				tr.start = lhand:GetPos() + lhand:GetAngles():Forward() * 5
				tr.endpos = rhand:GetPos() + lhand:GetAngles():Forward() * 5
				tr.filter = ragdoll
				trace = util_TraceLine(tr)
	
				ent = trace.Entity
				
				local head = IsValid(ent) and ent:IsRagdoll() and trace.PhysicsBone == realPhysNum(ent, 10) and ent:GetPhysicsObjectNum(trace.PhysicsBone)
				if IsValid(head) then
					choking = ent
					chokinghead = head

					if IsValid(ragdoll.ConsRH) and not IsValid(ragdoll.ConsRH.choking) then
						rhand:SetPos(head:GetPos())
						ragdoll.cooldownLH = nil
						ragdoll.ConsRH:Remove()
						ragdoll.ConsRH = nil
					end
	
					if IsValid(ragdoll.ConsLH) and not IsValid(ragdoll.ConsLH.choking) then
						lhand:SetPos(head:GetPos())
						ragdoll.cooldownRH = nil
						ragdoll.ConsLH:Remove()
						ragdoll.ConsLH = nil
					end
				end
			end

			if org.stamina[1] < 2 then
				ply.HandsStun = CurTime() + 2
				--ply:Notify(math.random(1,2) == 1 and "SHIT!" or "OH NOO!", 2, "ragdoll_fall", 0, nil, Color(255, 0, 0))
			end

			if org.stamina[1] < 50 and (IsValid(ragdoll.ConsRH) or IsValid(ragdoll.ConsLH)) then
				ply:Notify( math.random(1,2) == 1 and "I'm at my limits here!" or "I can't hold on much longer...", 25, "ragdoll_almostfall", 0, nil, Color(200, 55, 55))
			end

			if (ply:KeyDown(IN_SPEED) or ply.ZCSearch and IsValid(ragdoll.ConsLH)) and org.canmove and !org.larmamputated and (!ply.HandsStun or ply.HandsStun < CurTime()) then
				if IsValid(ragdoll.ConsLH) then
					if hg_fake_stamina:GetBool() then
						org.stamina.subadd = org.stamina.subadd + 0.06 * (ragdoll.staminaLeftModifyer or 0.5) * ( IsValid(ragdoll.ConsRH) and 0.35 or 1.25) * (on_ground and 0.25 or 1)
					end
					
					local ent2 = ragdoll.ConsLH.Ent2
					local ply2 = hg.RagdollOwner(ent2) or ent2

					if ply.PlayerClassName == "furry" and ply2.PlayerClassName != "furry" and IsValid(ent2) and ent2.organism then
						ent2.organism.assimilated = math.Approach(ent2.organism.assimilated, 1, ragdoll.dtime / 6)
						ent2.organism.lightstun = CurTime() + 1
					end
				end

				local wepinreload = wep and wep.reload
				local phys = lhand
				if IsValid(phys) and (ragdoll.cooldownLH or 0) < time and not IsValid(ragdoll.ConsLH) and not wepinreload then

					--\\ Find Use Entity in ragdoll
						local usetrace = util_TraceHull({
							start = phys:GetPos(),
							endpos = phys:GetPos(),
							maxs = vector_usehull,
							mins = -vector_usehull,
							filter = {ragdoll, game.GetWorld()},
							mask = MASK_SOLID
						})

						local useent = (IsValid(usetrace.Entity) and usetrace.Entity) or false
						if useent and not useent:IsVehicle() and hook.Run("PlayerUse", ply, useent) then useent:Use(ply) end
						local wep = useent and useent:IsWeapon() and useent or false
						ply.force_pickup = true
						if IsValid(wep) and hook.Run("PlayerCanPickupWeapon", ply, wep) then ply:PickupWeapon(wep) end
						ply.force_pickup = nil
					--

					local trace
					for i = 1,3 do
						if trace and trace.Hit and not trace.HitSky then continue end
						tr.start = phys:GetPos()
						tr.endpos = phys:GetPos() + phys:GetAngles():Right() * 6 + phys:GetAngles():Up() * (i - 2) * 3
						tr.filter = ragdoll
						tr.mask = MASK_SOLID
						trace = util_TraceLine(tr)
					end

					if IsValid(choking) or (trace.Hit and not trace.HitSky) then
						ent = IsValid(choking) and choking or trace.Entity
						ragdoll.staminaLeftModifyer = 1.5 - trace.HitNormal.z

						if IsValid(choking) and chokinghead then
							lhand:SetPos(chokinghead:GetPos(), true)
						end

						local cons = constraint.Weld(ragdoll, ent, realPhysNum(ragdoll, 5), IsValid(choking) and realPhysNum(choking, 10) or trace.PhysicsBone, ent:IsWorld() and 10000 or 0, false, false)
						if IsValid(cons) then
							ragdoll.cooldownLH = time + 0.5
							ragdoll.ConsLH = cons
							cons.ZCClimbGrip = isClimbSurface(ent, choking, trace.HitWorld)

							cons:CallOnRemove("fingersback", function()
								manipulateFingerChainSafe(ragdoll, "L", Angle(0, 0, 0))
							end)

							cons.choking = choking

							ragdoll:EmitSound("physics/body/body_medium_impact_soft" .. math.random(1, 7) .. ".wav", 50, math.random(95, 105))
							
							manipulateFingerChainSafe(ragdoll, "L", Angle(0, -45, 0))
						end
					end
				end
			else
				if IsValid(ragdoll.ConsLH) then
					ragdoll.ConsLH:Remove()
					ragdoll.ConsLH = nil
					manipulateFingerChainSafe(ragdoll, "L", Angle(0, 0, 0))
				end
			end

			if (ply:KeyDown(IN_WALK) or ply.ZCSearch and IsValid(ragdoll.ConsRH)) and org.canmove and !(ishgweapon(wep) or wep.ismelee2) and !org.rarmamputated and (!ply.HandsStun or ply.HandsStun < CurTime()) then
				if IsValid(ragdoll.ConsRH) then
					if hg_fake_stamina:GetBool() then
						org.stamina.subadd = org.stamina.subadd + 0.06 * (ragdoll.staminaRightModifyer or 1) * ( IsValid(ragdoll.ConsLH) and 0.35 or 1.25) * (on_ground and 0.25 or 1)
					end
					
					local ent2 = ragdoll.ConsRH.Ent2
					local ply2 = hg.RagdollOwner(ent2) or ent2

					if ply.PlayerClassName == "furry" and ply2.PlayerClassName != "furry" and IsValid(ent2) and ent2.organism then
						ent2.organism.assimilated = math.Approach(ent2.organism.assimilated, 1, ragdoll.dtime / 6)
						ent2.organism.lightstun = CurTime() + 1
					end
				end

				local phys = rhand
				if IsValid(phys) and (ragdoll.cooldownRH or 0) < time and not IsValid(ragdoll.ConsRH) then
					
					--\\ Find Use Entity in ragdoll
						local usetrace = util_TraceHull({
							start = phys:GetPos(),
							endpos = phys:GetPos(),
							maxs = vector_usehull,
							mins = -vector_usehull,
							filter = {ragdoll, game.GetWorld()},
							mask = MASK_SOLID
						})

						local useent = (IsValid(usetrace.Entity) and usetrace.Entity) or false
						if useent and not useent:IsVehicle() and hook.Run("PlayerUse", ply, useent) then useent:Use(ply) end
						local wep = useent and useent:IsWeapon() and useent or false
						ply.force_pickup = true
						if IsValid(wep) and hook.Run("PlayerCanPickupWeapon", ply, wep) then ply:PickupWeapon(wep) end
						ply.force_pickup = nil
					--

					local trace
					for i = 1,3 do
						if trace and trace.Hit and not trace.HitSky then continue end
						tr.start = phys:GetPos()
						tr.endpos = phys:GetPos() + phys:GetAngles():Right() * 6 + phys:GetAngles():Up() * (i - 2) * 3
						tr.filter = ragdoll
						trace = util_TraceLine(tr)
					end
					
					if IsValid(choking) or (trace.Hit and not trace.HitSky) then
						ent = trace.Entity
						ragdoll.staminaRightModifyer = 1.5 - trace.HitNormal.z
						
						if IsValid(choking) and chokinghead then
							rhand:SetPos(chokinghead:GetPos(), true)
						end
						
						local cons = constraint.Weld(ragdoll, ent, realPhysNum(ragdoll, 7), IsValid(choking) and realPhysNum(choking, 10) or trace.PhysicsBone, ent:IsWorld() and 10000 or 0, false, false)
						if IsValid(cons) then
							ragdoll.cooldownRH = time + 0.5
							ragdoll.ConsRH = cons
							cons.ZCClimbGrip = isClimbSurface(ent, choking, trace.HitWorld)

							cons:CallOnRemove("fingersback", function()
								manipulateFingerChainSafe(ragdoll, "R", Angle(0, 0, 0))
							end)

							cons.choking = choking

							ragdoll:EmitSound("physics/body/body_medium_impact_soft" .. math.random(1, 7) .. ".wav", 55, math.random(95, 105))
							
							manipulateFingerChainSafe(ragdoll, "R", Angle(0, -45, 0))
						end
					end
				end
			else
				if IsValid(ragdoll.ConsRH) then
					ragdoll.ConsRH:Remove()
					ragdoll.ConsRH = nil
					manipulateFingerChainSafe(ragdoll, "R", Angle(0, 0, 0))
				end
			end
		else
			if ply:KeyDown(IN_ATTACK2) and org.canmove then
				if wep.RagdollFunc and IsValid(rhand) then
					wep:RagdollFunc(rhand:GetPos() + angles:Forward() * 15 + ((vellen > 150 and ragdollVelocity / 224) or vector_zero), angles, ragdoll)
				end
			end
		end
		-- Zavtra yje
		if IsValid(ragdoll.ConsLH) and IsValid(ragdoll.ConsRH) and IsValid(ragdoll.ConsLH.choking) and ragdoll.ConsLH.choking == ragdoll.ConsRH.choking then
			local choking1 = ragdoll.ConsLH.choking
			local head = choking1:GetPhysicsObjectNum(realPhysNum(choking1, 10))
			--lhand:SetPos(head:GetPos())
			--rhand:SetPos(head:GetPos())
			local org = choking1.organism
			if org then
				org.choking = true
				if zb then
					local dmgInfo = DamageInfo()
					dmgInfo:SetAttacker(ply)
					hook.Run("HomigradDamage", org.owner, dmgInfo, HITGROUP_RIGHTARM, hg.GetCurrentCharacter(org.owner), ragdoll.dtime * ((zb.MaximumHarm or 10) / 50) )
				end

				if org.otrub then
					ply:Notify("They seem unresponsive.", 60, "choked"..(org.owner:EntIndex()))
				end
			end
			--print("huy")
		end

		if ply:KeyDown(IN_MOVELEFT) and ragdoll:IsOnFire() and not inmove and !ply:InVehicle() then
			if org.canmove then
				local angle = spine:GetAngles()
				angle[3] = angle[3] - 20 * (ragdoll:IsOnFire() and 1.5 or 1)
				--ragdoll, physNumber, ss, ang, maxang, maxangdamp, pos, maxspeed, maxspeeddamp
				shadowControl(ragdoll, 1, 0.001, angle, 490, 90)
				local head = getCachedHeadPhys(ragdoll)

				if IsValid(head) and math.random(100) == 1 and ragdoll:IsOnFire() then
					local key, fire = next(ragdoll.fires)

					if ragdoll:IsOnFire() then
						shadowControl(ragdoll, 5, 0.001, angle, 0, 0, head:GetPos() - head:GetAngles():Right() * 10, 5050, 100)
						shadowControl(ragdoll, 7, 0.001, angle, 0, 0, head:GetPos() - head:GetAngles():Right() * 10, 5050, 100)
					end

					if key then 
						ragdoll.fires[key] = nil

						if IsValid(key) then
							key:Remove()
						end
					end
				end
			end
		end

		if ply:KeyDown(IN_MOVERIGHT) and ragdoll:IsOnFire() and not inmove and !ply:InVehicle() then
			if org.canmove and not org.otrub then
				local angle = spine:GetAngles()
				angle[3] = angle[3] + 20 * (ragdoll:IsOnFire() and 1.5 or 1)
				shadowControl(ragdoll, 1, 0.001, angle, 490, 90)
				local head = getCachedHeadPhys(ragdoll)

				if IsValid(head) and ragdoll:IsOnFire() then
					shadowControl(ragdoll, 5, 0.001, angle, 0, 0, head:GetPos() - head:GetAngles():Right() * 10, 5050, 100)
					shadowControl(ragdoll, 7, 0.001, angle, 0, 0, head:GetPos() - head:GetAngles():Right() * 10, 5050, 100)
				end

				if math.random(100) == 1 and ragdoll:IsOnFire() then
					local key, fire = next(ragdoll.fires)
					
					if key then 
						ragdoll.fires[key] = nil

						if IsValid(key) then
							key:Remove()
						end
					end
				end
			end
		end

		if ply:KeyDown(IN_DUCK) and !ply:InVehicle() then
			if org.canmove and org.spine1 < hg.organism.fake_spine1 then
				local head = getCachedHeadPhys(ragdoll)
				local angle = -(-angles2)
				angle:RotateAroundAxis(angle:Forward(), -90)

				if ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), -angle.p - 30)
				end

				if ply:KeyDown(IN_ATTACK2) and !ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), 30)
				end

				angle:RotateAroundAxis(angle:Right(), -15)
				shadowControl(ragdoll, 8, 0.001, angle, 120, 30)

				if ply:KeyDown(IN_ATTACK2) and !ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), -30)
				end

				if ply:KeyDown(IN_ATTACK) and !ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), 30)
				end

				angle:RotateAroundAxis(angle:Right(), 30)
				shadowControl(ragdoll, 11, 0.001, angle, 120, 30) -- ragdoll, physNumber, ss, ang, maxang, maxangdamp, pos, maxspeed, maxspeeddamp

				if ply:KeyDown(IN_ATTACK) and !ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), -30)
				end

				--if vellen < 200 then
				if !ply:KeyDown(IN_ATTACK2) or ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), 90)
				end
				shadowControl(ragdoll, 9, 0.001, angle, 120, 30)
				if !ply:KeyDown(IN_ATTACK2) or ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), -90)
				end
				if !ply:KeyDown(IN_ATTACK) or ishgweapon(wep) then
					angle:RotateAroundAxis(angle:Up(), 90)
				end
				shadowControl(ragdoll, 12, 0.001, angle, 120, 30)

				local rleg = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, 13))
				local lleg = ragdoll:GetPhysicsObjectNum(realPhysNum(ragdoll, 14))

				local force = angles2:Forward()
				force:Normalize()
				force = force * 100 * ragdoll.dtime / 0.015 * ragdoll.power

				if org.lleg >= 1 or org.rleg >= 1 then
					org.painadd = org.painadd + ragdoll.dtime * 2 * (org.lleg + org.rleg)
				end
				--rleg:ApplyForceCenter(force)
				--lleg:ApplyForceCenter(force)
			end
		end
		local vel = ragdoll:GetVelocity()
		local vellen = vel:Length()
		if org.canmove and vellen > 350 and !ply:InVehicle() then
			--[[
			
				local defaultBones = {
					[0] = "ValveBiped.Bip01_Pelvis",
					[1] = "ValveBiped.Bip01_Spine2",
					[2] = "ValveBiped.Bip01_R_UpperArm",
					[3] = "ValveBiped.Bip01_L_UpperArm",
					[4] = "ValveBiped.Bip01_L_Forearm",
					[5] = "ValveBiped.Bip01_L_Hand",
					[6] = "ValveBiped.Bip01_R_Forearm",
					[7] = "ValveBiped.Bip01_R_Hand",
					[8] = "ValveBiped.Bip01_R_Thigh",
					[9] = "ValveBiped.Bip01_R_Calf",
					[10] = "ValveBiped.Bip01_Head1",
					[11] = "ValveBiped.Bip01_L_Thigh",
					[12] = "ValveBiped.Bip01_L_Calf",
					[13] = "ValveBiped.Bip01_L_Foot",
					[14] = "ValveBiped.Bip01_R_Foot",
				}

				(ragdoll, physNumber, ss, ang, maxang, maxangdamp, pos, maxspeed, maxspeeddamp)
			--]]
			local mul = (vellen - 350) / 750
			local maxangdamp = 500 * mul
			local maxangspeed = 950 *  mul
			local rand = 360 * mul
			shadowControl(ragdoll, 2, 0.001, AngleRand(-rand,rand), maxangspeed, maxangdamp)
			shadowControl(ragdoll, 3, 0.001, AngleRand(-rand,rand), maxangspeed, maxangdamp)
			shadowControl(ragdoll, 4, 0.001, AngleRand(-rand,rand), maxangspeed * 2, maxangdamp)
			shadowControl(ragdoll, 5, 0.001, AngleRand(-rand,rand), maxangspeed * 2, maxangdamp)
			shadowControl(ragdoll, 6, 0.001, AngleRand(-rand,rand), maxangspeed * 2, maxangdamp)
			shadowControl(ragdoll, 7, 0.001, AngleRand(-rand,rand), maxangspeed * 2, maxangdamp)
			shadowControl(ragdoll, 8, 0.001, AngleRand(-rand,rand), maxangspeed, maxangdamp)
			shadowControl(ragdoll, 9, 0.001, AngleRand(-rand,rand), maxangspeed, maxangdamp)
			shadowControl(ragdoll, 10, 0.001, AngleRand(-rand,rand), maxangspeed / 4, maxangdamp)
			shadowControl(ragdoll, 11, 0.001, AngleRand(-rand,rand), maxangspeed, maxangdamp)
			shadowControl(ragdoll, 12, 0.001, AngleRand(-rand,rand), maxangspeed, maxangdamp)
		end

		/*if ply:KeyDown(IN_DUCK) and !ply:InVehicle() then
			if org.canmove then
				local head = ragdoll:GetPhysicsObject(ragdoll:TranslateBoneToPhysBone(ragdoll:LookupBone("ValveBiped.Bip01_Head1")))
				local angle = spine:GetAngles()

				--shadowControl(ragdoll, 13, 0.001, angle, 0, 0, spine:GetPos() + head:GetAngles():Forward() * 10, 5050, 100)
				--shadowControl(ragdoll, 14, 0.001, angle, 0, 0, spine:GetPos() + head:GetAngles():Forward() * 10, 5050, 100)

				local rleg = ragdoll:GetPhysicsObject(realPhysNum(ragdoll, 13))
				local lleg = ragdoll:GetPhysicsObject(realPhysNum(ragdoll, 14))

				local force = angles2:Forward()
				force:Normalize()
				force = force * 1200 * ragdoll.dtime / 0.015 * ragdoll.power

				rleg:ApplyForceCenter(force)
				lleg:ApplyForceCenter(force)
			end
		end*/
	end
end)

hook.Add("PlayerDeath", "homigrad-fake-control", function(ply)
	local ragdoll = ply.FakeRagdoll
	if not IsValid(ragdoll) then return end
	if IsValid(ragdoll.ConsLH) then
		ragdoll.ConsLH:Remove()
		ragdoll.ConsLH = nil
		manipulateFingerChainSafe(ragdoll, "L", Angle(0, 0, 0))
	end

	if IsValid(ragdoll.ConsRH) then
		ragdoll.ConsRH:Remove()
		ragdoll.ConsRH = nil
		manipulateFingerChainSafe(ragdoll, "R", Angle(0, 0, 0))
	end
end)
