hg.bonetohitgroup = {
	["ValveBiped.Bip01_Head1"] = HITGROUP_HEAD,
	["ValveBiped.Bip01_L_UpperArm"] = HITGROUP_LEFTARM,
	["ValveBiped.Bip01_L_Forearm"] = HITGROUP_LEFTARM,
	["ValveBiped.Bip01_L_Hand"] = HITGROUP_LEFTARM,
	["ValveBiped.Bip01_R_UpperArm"] = HITGROUP_RIGHTARM,
	["ValveBiped.Bip01_R_Forearm"] = HITGROUP_RIGHTARM,
	["ValveBiped.Bip01_R_Hand"] = HITGROUP_RIGHTARM,
	["ValveBiped.Bip01_Pelvis"] = HITGROUP_CHEST,
	["ValveBiped.Bip01_Spine2"] = HITGROUP_CHEST,
	["ValveBiped.Bip01_Spine1"] = HITGROUP_STOMACH,
	["ValveBiped.Bip01_Spine4"] = HITGROUP_CHEST,
	["ValveBiped.Bip01_Spine"] = HITGROUP_STOMACH,
	["ValveBiped.Bip01_L_Thigh"] = HITGROUP_LEFTLEG,
	["ValveBiped.Bip01_L_Calf"] = HITGROUP_LEFTLEG,
	["ValveBiped.Bip01_L_Foot"] = HITGROUP_LEFTLEG,
	["ValveBiped.Bip01_R_Thigh"] = HITGROUP_RIGHTLEG,
	["ValveBiped.Bip01_R_Calf"] = HITGROUP_RIGHTLEG,
	["ValveBiped.Bip01_R_Foot"] = HITGROUP_RIGHTLEG
}

hg.amputeetable = {
	--["ValveBiped.Bip01_L_UpperArm"] = "larm",
	["ValveBiped.Bip01_L_Forearm"] = "larm",
	["ValveBiped.Bip01_L_Hand"] = "larm",
	--["ValveBiped.Bip01_R_UpperArm"] = "rarm",
	["ValveBiped.Bip01_R_Forearm"] = "rarm",
	["ValveBiped.Bip01_R_Hand"] = "rarm",
	--["ValveBiped.Bip01_L_Thigh"] = "lleg",
	["ValveBiped.Bip01_L_Calf"] = "lleg",
	["ValveBiped.Bip01_L_Foot"] = "lleg",
	--["ValveBiped.Bip01_R_Thigh"] = "rleg",
	["ValveBiped.Bip01_R_Calf"] = "rleg",
	["ValveBiped.Bip01_R_Foot"] = "rleg"
}

--[[hg.amputeetable = {
	[HITGROUP_LEFTLEG] = "lleg",
	[HITGROUP_RIGHTLEG] = "rleg",
	[HITGROUP_LEFTARM] = "larm",
	[HITGROUP_RIGHTARM] = "rarm",
	--[HITGROUP_HEAD] = 0.5
}--]]

hook.Add("ScalePlayerDamage", "remove-effects", function(ent, hitgroup, dmgInfo)
	if dmgInfo:IsDamageType(DMG_BUCKSHOT + DMG_BULLET + DMG_SLASH) then
		return true
	end
end)

local min = math.min
local pain_mat = Material("sprites/mat_jack_hmcd_narrow")
local maniacFurySelfBreathMultiplier = 0.18
local maniacFuryOtherBreathMultiplier = 0.025

local function getManiacFuryBreathVolumeMultiplier(ply)
	if not IsValid(ply) then return 1 end

	if not ply:GetNWBool("HMCD_ManiacFuryActive", false) then
		return 1
	end

	return ply == LocalPlayer() and maniacFurySelfBreathMultiplier or maniacFuryOtherBreathMultiplier
end

local tab = {
	["$pp_colour_addr"] = 0,
	["$pp_colour_addg"] = 0,
	["$pp_colour_addb"] = 0,
	["$pp_colour_brightness"] = 0,
	["$pp_colour_contrast"] = 1,
	["$pp_colour_colour"] = 1,
	["$pp_colour_mulr"] = 0,
	["$pp_colour_mulg"] = 0,
	["$pp_colour_mulb"] = 0,
}

local tabblood = {
	["$pp_colour_addr"] = 0,
	["$pp_colour_addg"] = 0,
	["$pp_colour_addb"] = 0,
	["$pp_colour_brightness"] = 0,
	["$pp_colour_contrast"] = 1,
	["$pp_colour_colour"] = 1,
	["$pp_colour_mulr"] = 0,
	["$pp_colour_mulg"] = 0,
	["$pp_colour_mulb"] = 0,
}

local k1, k2, k3

local upDir = Vector(0, 0, 1)

local function safeAddBloodPart(...)
	if hg.addBloodPart then
		return hg.addBloodPart(...)
	end
end

local function safeAddBloodPart2(...)
	if hg.addBloodPart2 then
		return hg.addBloodPart2(...)
	end
end
local fwdDir = Vector(0, 2.5, 0)
local rightDir = Vector(2.5, 0, 0)

local function plyCommand(ply,cmd)
	local time = CurTime()
	ply.cmdtimer = ply.cmdtimer or time

	if cmd == "soundfade 100 99999" then
		if IsValid(hg.chat) then
			hg.chat:SetRealAlpha(0)

			timer.Create("otrubhuy", 1, 1, function()
				if lply.organism and not lply.organism.otrub then lply:ConCommand("soundfade 0 1") end
				hg.chat:AnimateRealAlpha(255)
			end)
		end
	end

	if ply.cmdtimer < time then
		ply.cmdtimer = time + 0.1

		ply:ConCommand(cmd)
	end
end

local clr_black1 = Color( 0, 0, 0, 255)
local clr_black2 = Color( 0, 0, 0, 255)

local mat1 = Material("vgui/gradient-u")
local mat2 = Material("vgui/gradient-d")
local mat3 = Material("vgui/gradient-l")
local mat4 = Material("vgui/gradient-r")

local ang1 = Angle()
local ang2 = Angle()

hook.Add("HUDShouldDraw", "hg.HUDShouldDraw", function(id)
	local ply = LocalPlayer()
	if IsValid(ply) and not ply:Alive() then return end

	if (fakeTimer and fakeTimer - 2 > CurTime()) then
		return false
	end
end)

hook.Add("HG_OnOtrub", "adsadsadhuy!!", function(ply)	
	if ply == LocalPlayer() then
		lply:SetDSP(17)
		plyCommand(lply,"soundfade 100 99999")
	end
end)

hook.Add("Player_Death", "adsadsadhuy!!", function(ply)	
	if ply == LocalPlayer() then
		lply:SetDSP(17)
		plyCommand(lply,"soundfade 100 99999")
	end
end)

local alivestart = CurTime()
hg.screens = hg.screens or {}
local screens = hg.screens
local screened = 0
local curscreen = 1
local switch = false
local file_Delete = file.Delete
hg.alivecntr = hg.alivecntr or 0

local function remove_imgs()
	if file.Exists("dreams", "DATA") then
		local files, _ = file.Find("dreams/*", "DATA")

		for i, file in pairs(files) do
			file_Delete("dreams/"..file)
		end
	end
end

local disorientationLerp = 0
local perfusionVisualLerp = 0
local hallucinations = {}
local nextShockHallucination = 0

local shockHallucinationFootsteps = {
	"npc/footsteps/softshoe_generic6.wav",
	"player/footsteps/snow1.wav",
	"player/clothes_generic_foley_01.wav",
	"player/clothes_generic_foley_02.wav"
}

local shockHallucinationGunshots = {
	"Weapon_Pistol.Single",
	"Weapon_357.Single",
	"Weapon_SMG1.Single"
}

local function clearShockHallucinations()
	for i = #hallucinations, 1, -1 do
		local data = hallucinations[i]
		if IsValid(data.model) then data.model:Remove() end
		hallucinations[i] = nil
	end
end

hook.Add("Player Spawn", "screenshot_game", function(ply)
	if OverrideSpawn then return end

	if ply == lply then
		disorientationLerp = 0
		perfusionVisualLerp = 0
		nextShockHallucination = 0
		clearShockHallucinations()

		alivestart = CurTime()
		lply.tried_fixing_limb = nil

		hg.alivecntr = hg.alivecntr + 1

		for i, screen in ipairs(hg.screens) do
			hg.screens[i] = nil
		end

		remove_imgs()
	end
end)

hook.Add("InitPostEntity", "removeshits", function()
	remove_imgs()
end)

hook.Add("Player Disconnected", "removeshits", function()
	remove_imgs()
end)

hook.Add("ShutDown", "organism-shock-hallucinations-cleanup", function()
	clearShockHallucinations()
end)

local function getHallucinationStress(org)
	if not org then return 0 end

	local blood = tonumber(org.blood) or 5000
	local perfusion = math.Clamp(tonumber(org.perfusion) or math.Clamp(blood / 5000, 0, 1), 0, 1)
	local brainoxygen = math.Clamp(tonumber(org.brainoxygen) or perfusion, 0, 1)
	local shock = math.Clamp((tonumber(org.shock) or 0) / 100, 0, 1)
	local bloodStress = math.Clamp((3300 - blood) / 1200, 0, 1)
	local perfusionStress = math.Clamp((0.45 - perfusion) / 0.35, 0, 1)
	local oxygenStress = math.Clamp((0.45 - brainoxygen) / 0.35, 0, 1)

	return math.Clamp(math.max(bloodStress, perfusionStress, oxygenStress) + shock * 0.25, 0, 1)
end

local function randomHallucinationPos(ply, minDist, maxDist)
	local eyePos = ply:EyePos()
	local eyeAng = ply:EyeAngles()
	local yaw = math.Rand(-70, 70)
	local dir = (eyeAng:Forward() + eyeAng:Right() * math.sin(math.rad(yaw)) * 0.75):GetNormalized()
	local dist = math.Rand(minDist or 220, maxDist or 680)
	local hit = util.TraceLine({
		start = eyePos,
		endpos = eyePos + dir * dist,
		filter = ply,
		mask = MASK_SOLID
	})

	local pos = hit.Hit and (hit.HitPos - dir * 24) or (eyePos + dir * dist)
	local floor = util.TraceLine({
		start = pos + vector_up * 48,
		endpos = pos - vector_up * 128,
		filter = ply,
		mask = MASK_SOLID
	})

	if floor.Hit then pos = floor.HitPos end

	return pos, Angle(0, (eyePos - pos):Angle().y, 0)
end

local shockSilhouetteIdleSequences = {
	"idle_all_01",
	"idle_subtle",
	"idle_angry",
	"idle_unarmed",
	"idle"
}

local function setShockSilhouettePose(mdl, ply)
	if not IsValid(mdl) then return end

	local seq = -1
	if IsValid(ply) then
		local plySeq = ply:GetSequence()
		local plySeqName = plySeq and ply:GetSequenceName(plySeq)
		if plySeqName and plySeqName ~= "" then
			seq = mdl:LookupSequence(plySeqName)
		end
	end

	if seq < 0 then
		seq = mdl:SelectWeightedSequence(ACT_HL2MP_IDLE) or -1
	end

	if seq < 0 then
		seq = mdl:SelectWeightedSequence(ACT_IDLE) or -1
	end

	if seq < 0 then
		for i = 1, #shockSilhouetteIdleSequences do
			seq = mdl:LookupSequence(shockSilhouetteIdleSequences[i]) or -1
			if seq and seq >= 0 then break end
		end
	end

	if seq and seq >= 0 then
		mdl:ResetSequence(seq)
		mdl:SetCycle(math.Rand(0.05, 0.9))
		mdl:SetPlaybackRate(0)
		mdl:FrameAdvance(0)
	end
end

local function addShockSilhouette(ply, stress)
	if #hallucinations >= 2 then return end

	local modelPath = ply:GetModel()
	if not modelPath or modelPath == "" then return end

	local mdl = ClientsideModel(modelPath)
	if not IsValid(mdl) then return end

	local pos, ang = randomHallucinationPos(ply, 260, 620)
	local life = math.Rand(0.65, 1.25) + stress * 0.45

	mdl:SetNoDraw(true)
	mdl:SetRenderMode(RENDERMODE_TRANSALPHA)
	mdl:SetColor(Color(12, 18, 16, math.floor(24 + stress * 42)))
	mdl:SetModelScale(ply:GetModelScale() or 1, 0)
	mdl:SetPos(pos)
	mdl:SetAngles(ang)
	setShockSilhouettePose(mdl, ply)
	mdl:SetupBones()

	hallucinations[#hallucinations + 1] = {
		model = mdl,
		spawned = CurTime(),
		die = CurTime() + life,
		alpha = 24 + stress * 42
	}
end

local function playShockSound(ply, snd, pos, level, pitch, volume, forceLocal)
	EmitSound(snd, pos, 0, CHAN_AUTO, volume, level, 0, pitch)

	if forceLocal and IsValid(ply) then
		ply:EmitSound(snd, level, pitch, math.Clamp(volume * 1.35, 0, 1), CHAN_AUTO)
	end
end

local function playShockCue(ply, stress, forceLocal, cueType)
	local pos = randomHallucinationPos(ply, 160, 760)

	if cueType == "footstep" or (cueType ~= "gunshot" and math.random() < 0.62) then
		local snd = shockHallucinationFootsteps[math.random(#shockHallucinationFootsteps)]
		playShockSound(ply, snd, pos, 60 + stress * 8, math.random(88, 104), 0.34 + stress * 0.18, forceLocal)
	else
		local snd = shockHallucinationGunshots[math.random(#shockHallucinationGunshots)]
		playShockSound(ply, snd, pos, 74 + stress * 10, math.random(82, 96), 0.22 + stress * 0.16, forceLocal)
	end
end

local function playShockDebugSound(ply, stress)
	playShockCue(ply, stress, true, "footstep")

	timer.Simple(0.12, function()
		if not IsValid(ply) then return end
		playShockCue(ply, stress, true, "gunshot")
	end)
end

hook.Add("Think", "organism-shock-hallucinations", function()
	local ply = LocalPlayer()
	if not IsValid(ply) or not ply:Alive() then
		clearShockHallucinations()
		return
	end

	local org = ply.organism
	if not org or org.otrub then
		clearShockHallucinations()
		return
	end

	local time = CurTime()
	if time < nextShockHallucination then return end

	local stress = getHallucinationStress(org)
	if stress < 0.62 then
		nextShockHallucination = time + 3
		return
	end

	nextShockHallucination = time + math.Rand(16, 30) / math.Clamp(stress, 0.62, 1)
	if math.random() > math.Remap(stress, 0.62, 1, 0.28, 0.72) then return end

	playShockCue(ply, stress)
	if math.random() < math.Remap(stress, 0.62, 1, 0.18, 0.48) then
		addShockSilhouette(ply, stress)
	end
end)

hook.Add("PostDrawTranslucentRenderables", "organism-shock-hallucination-silhouettes", function()
	if #hallucinations == 0 then return end

	local time = CurTime()
	for i = #hallucinations, 1, -1 do
		local data = hallucinations[i]
		local mdl = data.model
		if not IsValid(mdl) or time >= data.die then
			if IsValid(mdl) then mdl:Remove() end
			table.remove(hallucinations, i)
			continue
		end

		local fade = math.Clamp((data.die - time) / math.max(data.die - data.spawned, 0.01), 0, 1)
		local pulse = 0.72 + math.sin(time * 16) * 0.12
		mdl:SetColor(Color(8, 14, 12, math.floor(data.alpha * fade * pulse)))
		mdl:FrameAdvance(0)
		mdl:DrawModel()
	end
end)

concommand.Add("hg_debug_hallucination", function(_, _, args)
	local ply = LocalPlayer()
	if not IsValid(ply) then return end

	local mode = string.lower(args[1] or "both")
	local stress = math.Clamp(tonumber(args[2]) or 1, 0.62, 1)

	if mode == "clear" then
		clearShockHallucinations()
		return
	end

	if mode == "sound" then
		playShockDebugSound(ply, stress)
	elseif mode == "both" or mode == "all" then
		playShockDebugSound(ply, stress)
	elseif mode == "footstep" or mode == "steps" then
		playShockCue(ply, stress, true, "footstep")
	elseif mode == "gunshot" or mode == "gun" then
		playShockCue(ply, stress, true, "gunshot")
	end

	if mode == "silhouette" or mode == "both" or mode == "all" then
		addShockSilhouette(ply, stress)
	end
end)

local dislocationPoses = {
	larm = {
		{"ValveBiped.Bip01_L_UpperArm", Angle(14, -17, -46), Vector(-2.6, 0.8, -3.8)},
		{"ValveBiped.Bip01_L_Forearm", Angle(3, -10, -22)}
	},
	rarm = {
		{"ValveBiped.Bip01_R_UpperArm", Angle(14, 17, 46), Vector(2.6, 0.8, -3.8)},
		{"ValveBiped.Bip01_R_Forearm", Angle(3, 10, 22)}
	},
	lleg = {
		{"ValveBiped.Bip01_L_Thigh", Angle(-12, -17, -34), Vector(-1.9, 0.5, -1.4)},
		{"ValveBiped.Bip01_L_Calf", Angle(22, -4, -12)},
		{"ValveBiped.Bip01_L_Foot", Angle(3, -30, -18)}
	},
	rleg = {
		{"ValveBiped.Bip01_R_Thigh", Angle(-12, 17, 34), Vector(1.9, 0.5, -1.4)},
		{"ValveBiped.Bip01_R_Calf", Angle(22, 4, 12)},
		{"ValveBiped.Bip01_R_Foot", Angle(3, 30, 18)}
	},
	jaw = {
		{"ValveBiped.Bip01_Jaw", Angle(14, 0, 0), Vector(0, 0.35, -0.7)},
		{"ValveBiped.Bip01_Jawbone", Angle(14, 0, 0), Vector(0, 0.35, -0.7)},
		{"Bip01_Jaw", Angle(14, 0, 0), Vector(0, 0.35, -0.7)}
	}
}

local dislocationOrder = {"larm", "rarm", "lleg", "rleg", "jaw"}
local standingDislocationScale = {
	larm = 0.55,
	rarm = 0.55,
	lleg = 0.38,
	rleg = 0.38,
	jaw = 0.8
}
local physicalRagdollDislocationScale = {
	larm = 0.28,
	rarm = 0.28,
	lleg = 0.32,
	rleg = 0.32,
	jaw = 1
}

local function getDislocationBoneCache(ent)
	local model = ent:GetModel() or ""
	if ent.ZCDislocationBoneModel == model and ent.ZCDislocationBones then
		return ent.ZCDislocationBones
	end

	local cache = {}
	for key, transforms in pairs(dislocationPoses) do
		cache[key] = {}
		local usedRoots = {}

		for _, transform in ipairs(transforms) do
			local bone = ent:LookupBone(transform[1])
			if bone and not usedRoots[bone] then
				cache[key][#cache[key] + 1] = {bone = bone, offset = transform[2], position = transform[3]}
				usedRoots[bone] = true

				-- Jaw aliases describe the same optional bone; only use the first match.
				if key == "jaw" then break end
			end
		end
	end

	cache.body = {
		pelvis = ent:LookupBone("ValveBiped.Bip01_Pelvis"),
		head = ent:LookupBone("ValveBiped.Bip01_Head1"),
		larm = ent:LookupBone("ValveBiped.Bip01_L_UpperArm"),
		rarm = ent:LookupBone("ValveBiped.Bip01_R_UpperArm")
	}

	ent.ZCDislocationBoneModel = model
	ent.ZCDislocationBones = cache
	return cache
end

local function getDislocationBodyFrame(ent, cache)
	local bones = cache.body or {}
	local pelvis = bones.pelvis and ent:GetBoneMatrix(bones.pelvis)
	local head = bones.head and ent:GetBoneMatrix(bones.head)
	local larm = bones.larm and ent:GetBoneMatrix(bones.larm)
	local rarm = bones.rarm and ent:GetBoneMatrix(bones.rarm)

	local up = pelvis and head and (head:GetTranslation() - pelvis:GetTranslation()) or ent:GetUp()
	local right = larm and rarm and (rarm:GetTranslation() - larm:GetTranslation()) or ent:GetRight()
	if up:LengthSqr() < 0.01 then up = ent:GetUp() end
	if right:LengthSqr() < 0.01 then right = ent:GetRight() end
	up = up:GetNormalized()
	right = right:GetNormalized()

	local forward = right:Cross(up)
	if forward:LengthSqr() < 0.01 then forward = ent:GetForward() end
	forward = forward:GetNormalized()

	return right, forward, up
end

local function rotateBoneBranch(ent, data, weight, bodyRight, bodyForward, bodyUp)
	if not hg.bone_apply_matrix then return end

	local rootMatrix = ent:GetBoneMatrix(data.bone)
	if not rootMatrix then return end

	local pivot = rootMatrix:GetTranslation()
	local rootAngles = rootMatrix:GetAngles()
	local offset = data.offset
	local _, displacedAngles = LocalToWorld(vector_origin, Angle(offset.p * weight, offset.y * weight, offset.r * weight), pivot, rootAngles)
	local position = data.position
	if position then
		rootMatrix:SetTranslation(pivot + (bodyRight * position.x + bodyForward * position.y + bodyUp * position.z) * weight)
	end
	rootMatrix:SetAngles(displacedAngles)
	hg.bone_apply_matrix(ent, data.bone, rootMatrix)
end

local function getDislocationState(ent, ply)
	local org = IsValid(ply) and (ply.new_organism or ply.organism) or nil
	if not org and IsValid(ent) then org = ent.new_organism or ent.organism end
	return org
end

local function applyDislocatedJawFlex(ent, ply, weight)
	if not ent.GetFlexIDByName or not ent.SetFlexWeight then return end

	local model = ent:GetModel() or ""
	if ent.ZCDislocationFlexModel ~= model then
		ent.ZCDislocationFlexModel = model
		ent.ZCDislocationJawFlex = ent:GetFlexIDByName("jaw_drop") or false
	end

	local flex = ent.ZCDislocationJawFlex
	if flex == false then return end

	local voiceWeight = 0
	if IsValid(ply) and ply:IsPlayer() and ply:IsSpeaking() then
		voiceWeight = math.Clamp(ply:VoiceVolume() * 5, 0, 2)
	end

	ent:SetFlexWeight(flex, math.max(voiceWeight, weight * 0.85))
end

function hg.ApplyVisibleDislocations(ent, ply)
	if not IsValid(ent) or not ent.GetBoneMatrix or not ent.SetBoneMatrix then return end

	local org = getDislocationState(ent, ply)
	if not org and not ent.ZCDislocationWeights then return end

	local frame = FrameNumber()
	local weights = ent.ZCDislocationWeights or {}
	ent.ZCDislocationWeights = weights
	local shouldAdvance = ent.ZCDislocationWeightFrame ~= frame
	ent.ZCDislocationWeightFrame = frame

	local cache = getDislocationBoneCache(ent)
	local bodyRight, bodyForward, bodyUp
	local ragdollPose = ent:IsRagdoll()
	local active = false
	for _, key in ipairs(dislocationOrder) do
		local amputated = org and org[key .. "amputated"]
		local wanted = not amputated and org and org[key .. "dislocation"] and 1 or 0
		local current = weights[key] or 0

		if shouldAdvance then
			local speed = wanted == 1 and 9 or 5
			current = math.Approach(current, wanted, FrameTime() * speed)
			weights[key] = current
		end

		if current > 0.001 then
			active = true
			if not bodyRight then bodyRight, bodyForward, bodyUp = getDislocationBodyFrame(ent, cache) end
			local physicalRagdollPose = ragdollPose and ent:GetNWBool("ZCPhysicalDislocation_" .. key, false)
			local visualScale = physicalRagdollPose and physicalRagdollDislocationScale[key] or (ragdollPose and 1 or standingDislocationScale[key])
			local visualWeight = current * visualScale
			for _, transform in ipairs(cache[key] or {}) do
				rotateBoneBranch(ent, transform, visualWeight, bodyRight, bodyForward, bodyUp)
			end
		end
	end

	applyDislocatedJawFlex(ent, ply, (weights.jaw or 0) * (ragdollPose and 1 or standingDislocationScale.jaw))

	if not active and not org then
		ent.ZCDislocationWeights = nil
	end
end

concommand.Add("hg_debug_dislocation", function(_, _, args)
	local ply = LocalPlayer()
	if not IsValid(ply) or not ply:IsAdmin() then
		print("hg_debug_dislocation is restricted to admins.")
		return
	end

	local command = string.lower(args[1] or "")
	local targetMode = string.lower(args[2] or "look")

	if not dislocationPoses[command] and command ~= "all" and command ~= "clear" then
		print("Usage: hg_debug_dislocation <larm|rarm|lleg|rleg|jaw|all|clear> [look|self]")
		return
	end

	RunConsoleCommand("hg_debug_dislocation_physics", command, targetMode)
end)

hook.Add("radialOptions", "DislocatedJoint", function()
    if !lply:Alive() or !lply.organism or lply.organism.otrub then return end
	if (lply.tried_fixing_limb or 0) > CurTime() then return end
	local org = lply.organism
	if org.pain > 60 then return end
    
    if org.llegdislocation or org.rlegdislocation then
        local tbl = {
            function()
				lply.tried_fixing_limb = CurTime() + 0.5
				RunConsoleCommand("hg_fixdislocation", 1, 0)
            end,
            "Fix dislocation (leg)"
        }
        hg.radialOptions[#hg.radialOptions + 1] = tbl
	else
		local ent = hg.eyeTrace(lply).Entity

		if ent.organism and (ent.organism.llegdislocation or ent.organism.rlegdislocation) then
			local tbl = {
				function()
					lply.tried_fixing_limb = CurTime() + 0.5
					RunConsoleCommand("hg_fixdislocation", 1, 1)
				end,
				"Fix "..ent:GetPlayerName().."'s dislocation (leg)"
			}
			hg.radialOptions[#hg.radialOptions + 1] = tbl
		end
    end
end)

hook.Add("radialOptions", "DislocatedJoint2", function()
    if !lply:Alive() or !lply.organism or lply.organism.otrub then return end
	if (lply.tried_fixing_limb or 0) > CurTime() then return end
	local org = lply.organism
	if org.pain > 60 then return end
	
    if org.larmdislocation or org.rarmdislocation then
        local tbl = {
            function()
				lply.tried_fixing_limb = CurTime() + 0.5
				RunConsoleCommand("hg_fixdislocation", 2, 0)
            end,
            "Fix dislocation (arm)"
        }
        hg.radialOptions[#hg.radialOptions + 1] = tbl
	else
		local ent = hg.eyeTrace(lply).Entity

		if ent.organism and (ent.organism.larmdislocation or ent.organism.rarmdislocation) then
			local tbl = {
				function()
					lply.tried_fixing_limb = CurTime() + 0.5
					RunConsoleCommand("hg_fixdislocation", 2, 1)
				end,
				"Fix "..ent:GetPlayerName().."'s dislocation (arm)"
			}
			hg.radialOptions[#hg.radialOptions + 1] = tbl
		end
    end
end)

hook.Add("radialOptions", "DislocatedJaw", function()
    if !lply:Alive() or !lply.organism or lply.organism.otrub then return end
	if (lply.tried_fixing_limb or 0) > CurTime() then return end
	local org = lply.organism
	if org.pain > 60 then return end
	
    if org.jawdislocation then
        local tbl = {
            function()
				lply.tried_fixing_limb = CurTime() + 0.5
				RunConsoleCommand("hg_fixdislocation", 3, 0)
            end,
            "Fix dislocation (jaw)"
        }
        hg.radialOptions[#hg.radialOptions + 1] = tbl
	else
		local ent = hg.eyeTrace(lply).Entity

		if ent.organism and ent.organism.jawdislocation then
			local tbl = {
				function()
					lply.tried_fixing_limb = CurTime() + 0.5
					RunConsoleCommand("hg_fixdislocation", 3, 1)
				end,
				"Fix "..ent:GetPlayerName().."'s dislocation (jaw)"
			}
			hg.radialOptions[#hg.radialOptions + 1] = tbl
		end
    end
end)

local dreamRT = GetRenderTarget("hg_dream_capture", 512, 256)
hook.Add("PostRender", "screenshot_think", function()
	local org = lply.organism
	
	if not org or not org.brain or org.otrub or !lply:Alive() then return end
	
	local part = CurTime() - alivestart
	--print(part)
	if part % 60 > 59 and (screened != math.Round(part / 60, 0)) then
		screened = math.Round(part / 60, 0)
		--gui.HideGameUI()

		if gui.IsGameUIVisible() or gui.IsConsoleVisible() or IsValid(vgui.GetHoveredPanel()) then return end

		render.UpdateScreenEffectTexture()
		render.PushRenderTarget(dreamRT)
			cam.Start2D()
				render.DrawTextureToScreen(render.GetScreenEffectTexture())
			cam.End2D()

			local data = render.Capture({format = "jpeg", x = 0, y = 0, w = 512, h = 256, quality = 40})
		render.PopRenderTarget()

		if not data then return end

		local name = "dreams/dream"..hg.alivecntr.."_"..(#screens + 1)..".jpeg"
		
		if not file.Exists("dreams", "DATA") then file.CreateDir("dreams") end
		file.Write(name, data)
		
		timer.Simple(1, function()
			screens[#screens + 1] = Material("data/"..name)
		end)
	end
end)

local braindeathstart = CurTime() + 20
local lerpedpart = 0
local lerpedbrain = 0

hook.Add("Post Post Pre Post Processing", "ShowScreens", function()
	local org = lply.organism
	
	if !lply:Alive() then return end
	if not org or not org.brain then return end

	local part = CurTime() - braindeathstart

	local show_multiki = org.brain > 0.1 and org.otrub

	if show_multiki then
		lerpedbrain = LerpFT(0.05, lerpedbrain, org.brain)
		local time = 40 - (lerpedbrain - 0.1) * 20
		if part % time > time / 3 and curscreen <= #screens and screens[curscreen] and !screens[curscreen]:IsError() then
			switch = true
			local part2 = math.ease.InOutSine(math.sin(((part % time) - time / 3) / (time / 3 * 2) * math.pi))
			lerpedpart = LerpFT(0.1, lerpedpart, part2)
			
			surface.SetDrawColor(255, 255, 255, math.Clamp(lerpedpart * 50, 0, 255))
			surface.SetMaterial(screens[curscreen])
			surface.DrawTexturedRect(0, 0, ScrW(), ScrH())
			
			DrawToyTown(4, ScrH())
		else
			if switch then
				curscreen = curscreen == #screens and 1 or curscreen + 1
				switch = false
			end
		end
	else
		braindeathstart = CurTime()
	end
end)

local blindoverlay = Material("zcity/neurotrauma/blindoverlay.png")

local hg_potatopc
local old = false
local tinnitusSoundFactor
local hg_gopro = ConVarExists("hg_gopro") and GetConVar("hg_gopro") or CreateClientConVar("hg_gopro", "0", true, false, "Toggle GoPro-like first-person camera view", 0, 1)

local function drawPerfusionVisuals(perfusionStress, brainOxygenStress, pulse)
	local target = math.Clamp(math.max(perfusionStress, brainOxygenStress * 0.9) - 0.12, 0, 1)
	perfusionVisualLerp = Lerp(FrameTime() * (target > perfusionVisualLerp and 8 or 3), perfusionVisualLerp, target)
	if perfusionVisualLerp <= 0.01 then return end

	local w, h = ScrW(), ScrH()
	local pulseRate = math.Clamp((pulse or 70) / 18, 2.4, 8)
	local wave = (math.sin(CurTime() * pulseRate) + 1) * 0.5
	local alpha = math.Clamp(perfusionVisualLerp ^ 1.35 * 190 + wave * perfusionVisualLerp * 35, 0, 225)
	local edgeH = h * math.Clamp(0.2 + perfusionVisualLerp * 0.24, 0.2, 0.44)
	local edgeW = w * math.Clamp(0.16 + perfusionVisualLerp * 0.18, 0.16, 0.34)

	surface.SetDrawColor(0, 0, 0, alpha)
	surface.SetMaterial(mat1)
	surface.DrawTexturedRect(0, 0, w, edgeH)
	surface.SetMaterial(mat2)
	surface.DrawTexturedRect(0, h - edgeH, w, edgeH)
	surface.SetMaterial(mat3)
	surface.DrawTexturedRect(0, 0, edgeW, h)
	surface.SetMaterial(mat4)
	surface.DrawTexturedRect(w - edgeW, 0, edgeW, h)

	if brainOxygenStress > 0.18 then
		surface.SetDrawColor(8, 14, 24, math.Clamp((brainOxygenStress - 0.18) * 80, 0, 45))
		surface.DrawRect(0, 0, w, h)
	end
end

hook.Add("Post Post Pre Post Processing", "organism-effects", function()
	local spect = IsValid(lply:GetNWEntity("spect")) and lply:GetNWEntity("spect")
	local organism = lply:Alive() and lply.organism or (viewmode == 1 and IsValid(spect) and spect.organism) or {}
	local new_organism = lply:Alive() and lply.new_organism or (viewmode == 1 and IsValid(spect) and spect.new_organism) or {}

	--hg.DrawAffliction(0, 0, 100, 100, 1, "pale")

	if organism.owner == LocalPlayer() then
		if new_organism.otrub and !old then
			hook.Run("HG_OnOtrub", new_organism.owner)
		end
		
		old = new_organism.otrub
	end

	--LerpVariables(FrameTime(),organism,new_organism)

	if not organism then return end
	local alive = lply:Alive() or (spect and spect:Alive())

	local health = (lply:Alive() and lply:Health()) or 100

	if not alive or follow then end

	local org = organism
	
	if not org.brain then return end
	
	local adrenaline = org.adrenaline or 0
	local pulse = org.pulse or 70
	local pain = org.pain or 0
	local hurt = org.hurt or 0
	local blood = org.blood or 5000
	local bleed = org.bleed or 0
	local o2 = org.o2 and org.o2[1] or 30
	local brain = org.brain or 0
	local otrub = lply:Alive() and org.otrub or false
	local analgesia = organism.analgesia or 0
	local health = health
	local disorientation = org.disorientation or 0
	local immobilization = org.immobilization or 0
	local incapacitated = org.incapacitated or false
	local critical = org.critical or false
	local perfusion = math.Clamp(org.perfusion or math.Clamp((blood or 5000) / 5000, 0, 1), 0, 1)
	local brainoxygen = math.Clamp(org.brainoxygen or perfusion, 0, 1)
	local perfusionStress = 1 - perfusion
	local brainOxygenStress = 1 - brainoxygen
	tinnitusSoundFactor = Lerp(FrameTime()*2.5,tinnitusSoundFactor or 0, math.min(math.max( lply.tinnitus and (lply.tinnitus - CurTime()) or 0, 0)*7.5,120))
	local tinnitusSoundFactor2 = tinnitusSoundFactor + (hook.Run("ModifyTinnitusFactor", tinnitusSoundFactor) or 0)

	--print(lply.tinnitus)
	local adrenK = math.min(math.max(1 + adrenaline, 1), 1.2)

	if org.otrub then
		--DrawMotionBlur(0.1, 1., 0.1)
		--lply:ScreenFade( SCREENFADE.IN, clr_black2, 2, 0.5 )
	end
	
	--maybe 56, 30?
	local normaldsp = hg_gopro:GetBool() and 55 or 0
	lply:SetDSP(normaldsp)

	if otrub or ((fakeTimer and fakeTimer - 2 > CurTime()) and GetConVar("hg_deathfadeout"):GetBool()) then
		--if otrub or (fakeTimer and fakeTimer - 2 > CurTime()) then
		clr_black1.a = math.Clamp(pain / 50 * 255, 250, 255)
		--lply:ScreenFade( SCREENFADE.IN, clr_black2, 2, 0.5 )
		--lply:ScreenFade( SCREENFADE.IN, Color(0,0,0,255), 2, 0.5 )
		
		if isnumber(zb.ROUND_STATE) and (zb.ROUND_STATE ~= 1) then
			lply:SetDSP(normaldsp)
			plyCommand(lply,"soundfade "..tinnitusSoundFactor2.." 25")
		elseif lply:Alive() then
			lply:SetDSP(17)
			plyCommand(lply,"soundfade 100 25")
		end
	else
		plyCommand(lply,"soundfade "..tinnitusSoundFactor2.." 25")

		if ((disorientation and disorientation > 3) or (brain and brain > 0.2) or lply.PlayerClassName == "headcrabzombie" or lply.PlayerClassName == "fastzombie" or lply.PlayerClassName == "poisonzombie" or lply:GetNetVar("headcrab")) and lply:Alive() then
			lply:SetDSP(130)
		else
			lply:SetDSP((lply.suiciding and lply:Alive()) and 130 or normaldsp)
		end
	end

	if not alive then
		return false
	end
	
	k1 = Lerp(FrameTime() * 15, k1 or 0, math.min(math.min(adrenaline / 1, 2),1.5))
	k2 = (30 - (o2 or 30)) / 30 + (1 - (consciousnessLerp or 1)) * 1 + brainOxygenStress * 0.75-- + brain * 2
	k3 = math.max(((5000 / math.max(blood, 1000)) - 1) * 1.5, perfusionStress * 1.15)

	if k1 > 0.01 then DrawSharpen(k1 * 2, k1) end
	local lowpulse = math.max((70 - pulse) / 70, 0) + math.max(3000 * ((math.cos(CurTime()/2) + 1) / 2 * 0.1 + 1) - (blood * adrenK - 300),0) / 400 + perfusionStress * 0.85

	if (lply.PlayerClassName == "headcrabzombie" or lply.PlayerClassName == "fastzombie" or lply.PlayerClassName == "poisonzombie" or lply:GetNetVar("headcrab")) and lply:Alive() then
		disorientation = disorientation + 100
	end

	disorientation = disorientation + amtflashed * 5

	local amount = 1 - math.Clamp(lowpulse + disorientation / 4 + k2 * 2,0,1)

	disorientationLerp = LerpFT(disorientation > disorientationLerp and 1 or 0.01, disorientationLerp, math.max(lply.suiciding and 1.5 or 0, disorientation))

	if (disorientationLerp > 1) and lply:Alive() or brain > 0 then
		local add2 = disorientationLerp - 1
		if not brain_motionblur and lply.PlayerClassName ~= "headcrabzombie" and lply.PlayerClassName ~= "fastzombie" and lply.PlayerClassName ~= "poisonzombie" then DrawMotionBlur(0.15 - math.Clamp(add2 / 1, 0, 0.1), add2 * 2, 0.001) end
		if disorientationLerp > 2 then
			local add = (disorientationLerp - 2) * 2
			local time = CurTime() * 3
			local mul = math.Clamp(add / 16, 0, 0.2)

			ang1[1] = math.cos(time) + math.sin(time * 0.5) + math.sin((time - 5) * 1.1)
			ang1[2] = math.sin(time) + math.cos(time * 0.5) + math.sin((time + 1) * 1.1)
			ViewPunch(ang1 * mul * 0.125)
			--ViewPunch2(ang1 * mul * 1 * 0.25)

			--local ang = lply:EyeAngles()
			--lply:SetEyeAngles(ang - ang1 * 0.01)

			ang2[3] = math.Rand(-15,15) * mul
			--SetViewPunchAngles(ang2)
			--ViewPunch(ang1 * mul * 1)
		end
	end


	--pain = math.abs(math.cos(CurTime())) * 40
	if (pain > 0) or (hurt > 0) or (immobilization > 0) or (brain > 0) then
		local k = ((hurt + immobilization / 15) / 2)
		--DrawToyTown(1, k * ScrH())
		local newpain = pain - 10
		if newpain > 0 then
			--surface.SetDrawColor(0, 0, 0, (newpain / 20) * 255 - math.ease.InOutCirc(math.abs(math.cos(CurTime()))) * 50)
			--surface.SetMaterial(pain_mat)
			--surface.DrawTexturedRect(-1, -1, ScrW()+1, ScrH()+1)
			local blur = math.max((newpain / 30 + brain * 10),0) / 30
			if blur > 0 then
				DrawMaterialOverlay( "sprites/mat_jack_hmcd_scope_aberration", blur )
			end
		end
	end
	hg_potatopc = hg_potatopc or hg.ConVars.potatopc
	local potato = hg_potatopc:GetBool()
	local blurHeight = (k3 * 3 + k2 + brain * 10) * ScrH() / 2
	if !potato and blurHeight >= 1 then DrawToyTown(2, blurHeight) end

	--DrawMaterialOverlay( "homigrad/vgui/bloodblur.png", 0)
	--RenderSuperDoF(view.origin,view.angles,0)
	if analgesia > 1 then
		DrawMaterialOverlay( "particle/warp4_warp_noz", -(analgesia - 0.5) * math.sin(CurTime()) * 5 / 150 )
	end

	/*

	local amt = (math.cos(addtime) + math.sin(addtime * 3) + math.sin(addtime * 2)) / 90
	local amt2 = (math.sin(addtime) + math.cos(addtime * 5) + math.sin(addtime * 6)) / 90
	surface.SetDrawColor(255,255,255,math.abs(amt * 255 * 30))
	surface.SetMaterial(blindoverlay)

	local mat = Matrix({
		{1 - amt, amt, 0, -amt2 / 2},
		{amt2, 1 - amt2, 0, -amt / 2},
		{0, 0, 1, 0},
		{0, 0, 0, 1},
	})
	blindoverlay:SetMatrix("$basetexturetransform", mat)
	surface.DrawTexturedRect(0, 0, ScrW(), ScrH())

	*/

	local perfusionColour = math.min(blood / 5000, perfusion)
	tabblood["$pp_colour_colour"] = Lerp(FrameTime() * 30, tabblood["$pp_colour_colour"], perfusionColour * (potato and perfusionColour or 1) + (math.max(org.analgesia - 1, 0) * math.sin(CurTime()) * 5))
	--tabblood["$pp_colour_contrast"] = Lerp(FrameTime() * 30, tabblood["$pp_colour_contrast"], health < 80 and math.max(1.5 * ( 1 - math.min(health / 50, 1) ), 1 ) or 1)
	tabblood["$pp_colour_brightness"] = Lerp(FrameTime() * 30, tabblood["$pp_colour_brightness"], (potato and (perfusionColour - 1) / 2 or 0) - perfusionStress * 0.06 )
	tabblood["$pp_colour_addb"] = !org.otrub and ((potato and k2 / 5 or 0)) or 0
	--tabblood["$pp_colour_addg"] = k2 / 15
	--tabblood["$pp_colour_addr"] = k2 / 15
	--tab["$pp_colour_brightness"] = k1 > 1 and -(k1 - 1) / 20 or 0
	--tab["$pp_colour_contrast"] = k1 > 1 and -(k1 - 1) / 10 + 1 or 1
	--DrawBloom( 0.80, 2, 9, 9, 1, 1, 1, 1, 1 )
	--DrawColorModify(tab)
	
	if math.abs(tabblood["$pp_colour_colour"] - 1) > 0.004 or math.abs(tabblood["$pp_colour_brightness"]) > 0.002 or math.abs(tabblood["$pp_colour_addb"]) > 0.002 then
		DrawColorModify(tabblood)
	end
	drawPerfusionVisuals(perfusionStress, brainOxygenStress, pulse)

	local ent = IsValid(lply.FakeRagdoll) and lply.FakeRagdoll or lply

	if otrub then
		--[[render.PushFilterMag( TEXFILTER.ANISOTROPIC )
		render.PushFilterMin( TEXFILTER.ANISOTROPIC )

		local textOtrub = "You are unconscious. "
		local textOtrub2 =  
			( critical and "You can't be saved." ) or 
			( incapacitated and "You will not get up without someone's help." ) or 
			( 
				"You will probably wake up in "
				..( 	
					( pain < 50 and "about a minute." ) or 
					( pain < 100 and "about two minutes." ) or 
					"a few minutes."
				) 
			)

		local parsed = markup.Parse( 
			"<font=HomigradFontMedium>"..
			( critical and "You're criticaly injured." or textOtrub )..
			"\n<colour=255,"..( critical and 25 or 255 )..","..( critical and 25 or 255 ) ..",255>"..
			( textOtrub2 ).."</colour></font>" 
		)
		--((critical and "You can not be saved.") or 
		--(incapacitated and "You will not get up without someone's help.") or 
		--( "You will probably wake up in " .. (pain < 50 and "about a minute.") ) or 
		--((pain < 100 and "about two minutes.") or "a few minutes.")) -- WTF???
		
		--surface.SetTextColor(255,255,255,255)
		--surface.SetFont("HomigradFontMedium")
		--local txtSizeX, txtSizeY = surface.GetTextSize(textOtrub)
		--surface.SetTextPos(ScrW()/2 - (txtSizeX/2),ScrH()/1.1 - (txtSizeY/2))
		--surface.DrawText(textOtrub)

		parsed:Draw( ScrW()/2, ScrH()/1.1, TEXT_ALIGN_CENTER, nil, nil, TEXT_ALIGN_CENTER )
		
		render.PopFilterMag()
		render.PopFilterMin()--]]
	end
	
	if IsValid(ent) and ent.Blinking and lply:Alive() then
		surface.SetDrawColor(0,0,0,255)
		if amtflashed and amtflashed > 0.1 and amtflashed < 0.8 and ent.Blinking > 0.1 then
			surface.DrawRect(-1, -1,ScrW() + 1,ScrH() + 1)
			--surface.DrawRect(-1,-1,ScrW()+1,ent.Blinking * ScrH())
			--surface.DrawRect(-1,ScrH() + 1,ScrW()+1,-ent.Blinking * ScrH())
		end
	end
end)

hook.Add("OnNetVarSet","wounds_netvar",function(index, key, var)
	if key == "wounds" then
		local ent = Entity(index)
		--local ent = hg.RagdollOwner(ent) or ent
		
		if IsValid(ent) then
			if ent.wounds then
				for i = 1, #ent.wounds do
					if !var or !var[i] then continue end
					var[i][5] = ent.wounds[i][5]
				end
			end

			ent.wounds = var
			--PrintTable(ent.wounds)
			local rag = IsValid(ent:GetNWEntity("FakeRagdoll")) and ent:GetNWEntity("FakeRagdoll")-- or IsValid(ent:GetNWEntity("RagdollDeath")) and ent:GetNWEntity("RagdollDeath")
			if IsValid(rag) then
				rag.wounds = rag:GetNetVar("wounds") or var
			end
		end
	end
end)

hook.Add("OnNetVarSet","wounds_netvar2",function(index, key, var)
	if key == "arterialwounds" then
		if not istable(var) then return end
		local ent = Entity(index)
		--local ent = hg.RagdollOwner(ent) or ent
		
		if IsValid(ent) then
			if ent.arterialwounds then
				for i = 1, #ent.arterialwounds do
					if not var[i] then continue end
					var[i][5] = ent.arterialwounds[i][5]
				end
			end

			ent.arterialwounds = var
			local rag = IsValid(ent:GetNWEntity("FakeRagdoll")) and ent:GetNWEntity("FakeRagdoll")-- or IsValid(ent:GetNWEntity("RagdollDeath")) and ent:GetNWEntity("RagdollDeath")
			
			if IsValid(rag) then
				rag.arterialwounds = rag:GetNetVar("arterialwounds") or var
			end
		end
	end
end)

hook.Add("Player Spawn", "removewounds", function(ply)
	if OverrideSpawn then return end

	ply.wounds = {}
	ply.arterialwounds = {}
end)

hook.Add("Fake", "huyhuyhuy235", function(ply,ragdoll)
	if not IsValid(ragdoll) then return end

	ragdoll.wounds = ply.wounds
	ragdoll.arterialwounds = ply.arterialwounds
end)

function hg.applyFountain(pos, ang, mul, mul2, forward, ent)
	if bit.band(util.PointContents(pos), CONTENTS_WATER) == CONTENTS_WATER then
		if math.random(2) == 1 then return end
				safeAddBloodPart2(pos, ang:Forward() * forward * 0.5 + VectorRand(-25,25) * mul2, nil, nil, nil, nil, true, nil, ent)
				safeAddBloodPart2(pos + VectorRand(-1,1), ang:Forward() * forward * 0.25 + VectorRand(-10,10) * mul2, nil, nil, nil, nil, true, nil, ent)
		--hg.addBloodPart2(pos + VectorRand(-1,1), ang:Forward() * forward * 0.25 + VectorRand(-10,10) * mul2, nil, nil, nil, nil, true, nil, ent)
	else
				safeAddBloodPart(pos, ang:Forward() * forward * 2 * math.abs(math.sin(CurTime() * 3) + math.cos(CurTime() * 5) + math.sin(CurTime() * 2) + 4) * 0.1 + ang:Right() * 15 * (math.sin(CurTime()) * 1) + ang:Right() * math.sin(CurTime() * 2) * 15 + VectorRand(-3, 3),nil,nil,nil,true)
				safeAddBloodPart(pos + VectorRand(-1,1), ang:Forward() * 55 + VectorRand(-25,25) * mul2,nil,nil,nil,nil, nil, ent)
		--hg.addBloodPart(pos + VectorRand(-1,1), ang:Forward() * 55 + VectorRand(-25,25) * mul2,nil,nil,nil,nil, nil, ent)
	end
end

local hg_old_blood = ConVarExists("hg_old_blood") and GetConVar("hg_old_blood") or CreateClientConVar("hg_old_blood", 0, true, false, "new decals, or old", 0, 1)
local vecTorso = Vector(1, 1, 1)
local checkpulsebones = {
	["ValveBiped.Bip01_Head1"] = true,
	["ValveBiped.Bip01_R_Hand"] = true,
	["ValveBiped.Bip01_L_Hand"] = true,
}
local hg_blood_fps = ConVarExists("hg_blood_fps") and GetConVar("hg_blood_fps") or CreateClientConVar("hg_blood_fps", 24, true, nil, "fps to draw blood", 12, 165)

local pitchAddClasses = {
	["furry"] = 20,
	["headcrabzombie"] = -60,
	["fastzombie"] = -60,
	["poisonzombie"] = -72
}
local muffedClasses = {
	["headcrabzombie"] = true,
	["fastzombie"] = true,
	["poisonzombie"] = true
}

local hg_heartbeat_volume = ConVarExists("hg_heartbeat_volume") and GetConVar("hg_heartbeat_volume") or CreateClientConVar("hg_heartbeat_volume", 1, true, nil, "heartbeat loudness", 0, 4)

local function cachedClientThinkBone(ent, boneName)
	local model = ent.GetModel and ent:GetModel() or ""
	if ent.ZCClientThinkBonesModel ~= model then
		ent.ZCClientThinkBonesModel = model
		ent.ZCClientThinkBones = {}
	end

	ent.ZCClientThinkBones = ent.ZCClientThinkBones or {}
	local bone = ent.ZCClientThinkBones[boneName]
	if bone == nil then
		bone = ent:LookupBone(boneName)
		ent.ZCClientThinkBones[boneName] = bone or false
	end

	return bone == false and nil or bone
end

local throatFlowDown = Vector(0, 0, -1)
local function emitThroatBloodFlow(ply, ent, org, wound, pos, boneAng, time)
	local throatActive = org.throatcut or (IsValid(ply) and ply:GetNWFloat("HG_ThroatCutUntil", 0) > time) or (IsValid(ent) and ent:GetNWFloat("HG_ThroatCutUntil", 0) > time)
	if wound[7] ~= "arteria" or not throatActive then return end
	if (wound.throatFlowNext or 0) > time then return end

	local lply = LocalPlayer()
	if IsValid(lply) and ent:GetPos():DistToSqr(lply:GetPos()) > 1300 * 1300 then
		wound.throatFlowNext = time + 0.35
		return
	end

	local pulseMul = math.Clamp((org.pulse or 70) / 70, 0.45, 1.4)
	local flowMul = math.Clamp((org.throatCutSeverity or 1), 0.65, 1.25)
	local flowCount = math.Clamp(math.floor(2 + flowMul * 2), 2, 4)
	local baseVel = IsValid(ent) and ent:GetVelocity() * 0.2 or vector_origin
	local forward = boneAng:Forward()
	local right = boneAng:Right()
	local spawnPos = pos + forward * math.Rand(0.5, 2.25) + right * math.Rand(-1.25, 1.25)

	for _ = 1, flowCount do
		local vel = baseVel
			+ throatFlowDown * math.Rand(55, 115) * flowMul
			+ forward * math.Rand(-10, 12)
			+ right * math.Rand(-8, 8)
			+ VectorRand(-3, 3) * pulseMul

		local size = math.Rand(1.2, 2.8) * flowMul
		safeAddBloodPart(spawnPos + VectorRand(-0.8, 0.8), vel, nil, size, size, true, nil, ent)
	end

	if math.random(2) == 1 then
		safeAddBloodPart(spawnPos + throatFlowDown * 2, baseVel + throatFlowDown * math.Rand(25, 55) + VectorRand(-5, 5), nil, math.Rand(2.2, 3.4), math.Rand(2.2, 3.4), false, nil, ent)
	end

	wound.throatFlowNext = time + math.Clamp(0.12 / math.max(flowMul, 0.65), 1 / math.max(hg_blood_fps:GetInt(), 12), 0.22)
end

local woundEmissionQueues = setmetatable({}, {__mode = "k"})

local function woundQueueEntryLess(left, right)
	if left.due == right.due then
		return left.index < right.index
	end

	return left.due < right.due
end

local function woundQueuePush(queue, entry)
	local heap = queue.heap
	local index = #heap + 1

	while index > 1 do
		local parentIndex = math.floor(index / 2)
		local parent = heap[parentIndex]
		if not woundQueueEntryLess(entry, parent) then break end

		heap[index] = parent
		index = parentIndex
	end

	heap[index] = entry
end

local function woundQueuePop(queue)
	local heap = queue.heap
	local count = #heap
	if count == 0 then return end

	local first = heap[1]
	local last = heap[count]
	heap[count] = nil
	count = count - 1

	if count > 0 then
		local index = 1

		while true do
			local leftIndex = index * 2
			if leftIndex > count then break end

			local rightIndex = leftIndex + 1
			local childIndex = leftIndex
			if rightIndex <= count and woundQueueEntryLess(heap[rightIndex], heap[leftIndex]) then
				childIndex = rightIndex
			end

			if not woundQueueEntryLess(heap[childIndex], last) then break end

			heap[index] = heap[childIndex]
			index = childIndex
		end

		heap[index] = last
	end

	return first
end

local function rebuildWoundEmissionQueue(queue, wounds)
	queue.source = wounds
	queue.count = istable(wounds) and #wounds or 0
	queue.heap = {}

	for index = 1, queue.count do
		local wound = wounds[index]
		if not istable(wound) then continue end

		woundQueuePush(queue, {
			wound = wound,
			index = index,
			due = tonumber(wound[5]) or 0
		})
	end
end

local function getWoundEmissionQueue(ply, kind, wounds)
	local queues = woundEmissionQueues[ply]
	if not queues then
		queues = {}
		woundEmissionQueues[ply] = queues
	end

	local queue = queues[kind]
	if not queue then
		queue = {}
		queues[kind] = queue
	end

	local count = istable(wounds) and #wounds or 0
	if queue.source ~= wounds or queue.count ~= count then
		rebuildWoundEmissionQueue(queue, wounds)
	end

	return queue
end

local function takeDueWoundEntries(queue, wounds, timeOffset, time)
	local dueEntries
	local first = queue.heap[1]

	while first and first.due + timeOffset < time do
		local entry = woundQueuePop(queue)
		if wounds[entry.index] == entry.wound then
			dueEntries = dueEntries or {}
			dueEntries[#dueEntries + 1] = entry
		else
			rebuildWoundEmissionQueue(queue, wounds)
			return
		end

		first = queue.heap[1]
	end

	return dueEntries
end

local function rescheduleWoundEntries(queue, wounds, entries)
	if not entries then return end

	for index = 1, #entries do
		local entry = entries[index]
		if wounds[entry.index] ~= entry.wound then continue end

		entry.due = tonumber(entry.wound[5]) or 0
		woundQueuePush(queue, entry)
	end
end

hook.Add("Player-Ragdoll think", "organism-think-client-blood", function(ply, ent, time)
	--local ent = IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or ply
	--print(ply,ent,ply.organism.owner,ply.new_organism.owner)
	local organism = ply.organism
	local new_organism = ply.new_organism
	
	local seen = ent.shouldTransmit-- and not ent.NotSeen
	local wounds = ply.wounds
	local arterialwounds = ply.arterialwounds

	local org = ent.organism

	if !org then return end

	if org and org.pulse and org.o2 and org.o2[1] then
		local pulse = org.heartbeat
		org.pulsethink = org.pulsethink or 0
		local speed = math.Clamp(org.heartbeat / 60, 1, 3.3) * 0.5 * (org.o2[1] < 8 and 0 or 1)
		org.pulsethink = org.pulsethink + (org.heartbeat > 1 and 1 or 0) * (org.holdingbreath and 0 or 1) * FrameTime() * 5.6 * (speed) * (org.lungsfunction and 1 or 0) * ((org.alive and !ent.headexploded) and 1 or 0)
		
		local torso = cachedClientThinkBone(ent, "ValveBiped.Bip01_Spine2")
		--local chest = ent:LookupBone("ValveBiped.Bip01_Spine1")
		
		if torso then
			if ent:GetPos():DistToSqr(lply:GetPos()) > 450 * 450 then return end
			local sin = (math.sin(org.pulsethink) + 1) * 0.5
			local amt = 0.05 * sin * math.max(org.pulse / 70, 0.5)
			
			local size = 1 + amt
			vecTorso[1] = size
			vecTorso[2] = size
			vecTorso[3] = size
			
			ent:ManipulateBoneScale(torso, vecTorso)
			--ent:ManipulateBoneAngles(torso, Angle(0, amt, 0))

			vecTorso[1] = 0
			vecTorso[2] = amt * 2
			vecTorso[3] = 0
			
			if sin < 0.1 and org.analgesia <= 1.5 and not org.breathed then
				org.lastbreathed = CurTime()
				org.breathed = true
				local heartbeat = org.heartbeat or 0
				local muffed
				local pitch = math.Clamp(heartbeat / 200 * 100, 100, 100) * math.Clamp((org.stamina and org.stamina[1] and (1 + (1 - org.stamina[1] / org.stamina.max) * 0.2) or 1), 1, 1.2)
				local vol = math.Remap(heartbeat, 70, 300, 0, 0.25) + (org.stamina and org.stamina[1] and 1 - org.stamina[1] / org.stamina.max or 0)

				if ent.armors then
					muffed = ent.armors["face"] == "mask2" or ent.PlayerClassName == "Combine"
				end

				if ply.PlayerClassName and muffedClasses[ply.PlayerClassName] then
					muffed = muffedClasses[ply.PlayerClassName]
				end

				local pitchadd = 0
				if ply.PlayerClassName and pitchAddClasses[ply.PlayerClassName] then
					pitchadd = pitchAddClasses[ply.PlayerClassName]
				end

				if vol > 1.5 and ply == lply then
					local amta = (vol - 1.5)
					local ang1 = Angle(amta * -0.5, 0, 0)
					local ang2 = Angle(amta * 5, 0, 0)

					--[[ViewPunch4(ang1)
					--ViewPunch(ang1)

					timer.Simple(speed, function()
						ViewPunch4(-ang1)
						--ViewPunch(-ang2)
					end)--]]

				end

				vol = vol * getManiacFuryBreathVolumeMultiplier(ply)

				if vol > 0.01 then
					ply:EmitSound("snds_jack_hmcd_breathing/" .. (ThatPlyIsFemale(ent) and "f" or "m") .. math.random(4) .. ".wav", min(heartbeat * 1.0 / ( muffed and 2.5 or 4), 45), pitch + pitchadd + math.Rand(-2, 2), vol, CHAN_AUTO, 0, muffed and 16 or 0)
				end
			elseif org.breathed and sin >= 0.1 then
				org.breathed = false
			end

			--ent:ManipulateBonePosition(torso, vecTorso)

			--local size = 1 - 0.02 * math.sin(org.pulsethink)
			--vecTorso[1] = size
			--vecTorso[2] = size
			--vecTorso[3] = size

			--ent:ManipulateBoneScale(chest, vecTorso)
		end
	end

	ply.pulse_breathe = ply.pulse_breathe or {}
	ent.pulse_breathe = ply.pulse_breathe
	
	hg.LerpVariables(FrameTime() * 10, organism, new_organism)
	
	local org = ent.organism or {}
	local owner = ent
	
	local beatsPerSecond = math.max(min(30 / math.max(org.pulse or 70,2), 4), 0.1) * (!hg_old_blood:GetBool() and 0.3 or 1)
	
	if org.pulse and org.heartbeat > 30 and (org.lastpulse or 0) + (1 / math.Clamp(org.heartbeat, 1, 600)) * 60 < CurTime() then
		org.lastpulse = CurTime()
		local pulse = org.heartbeat or 0
		local pain = org.pain or 0
		
		local dist = owner:GetPos():DistToSqr(lply:GetPos())
		local carryent = lply:GetNetVar("carryent")
		local carrybone = lply:GetNetVar("carrybone")
		local cantcheck = org.CantCheckPulse
		local checkingplayer = (IsValid(carryent) and carryent.organism == ply.organism and !cantcheck and checkpulsebones[carryent:GetBoneName(carryent:TranslateBoneToPhysBone(carrybone))])
		
		if dist < 64 * 64 and ((ply == lply and !checkingplayer) or checkingplayer) then
			local vol = checkingplayer and 2 or ((pain > 60 and ply == lply) and 1 or (pulse > 200 and ((200 - 95) / 50 + 0.12 - (pulse - 200) / 1000) or pulse > 95 and (pulse - 95) / 50 + 0.12 or 0.12))
			if not checkingplayer then
				vol = math.Clamp(vol, 0, 0.7) * hg_heartbeat_volume:GetFloat()
			end

			--ply:EmitSound("heartbeat/heartbeat_single.wav", 55, 60, vol)
			if ent:GetVelocity():LengthSqr() < 10 then
				sound.Play("heartbeat/heartbeat_single.wav", ply:EyePos(), 55, 60, vol * 1.5)
			else
				EmitSound("heartbeat/heartbeat_single.wav", ply:EyePos(), ply:EntIndex(), CHAN_AUTO, vol, 55, nil, 60)
			end
		end
	end

	--why? because
	if org.pulse and (ent.pulse_breathe.lastbreathe or 0) < CurTime() and org.lastbreathed and org.lastbreathed + 5 < CurTime() then
		local heartbeat = org.heartbeat or 0
		ent.pulse_breathe.lastbreathe = CurTime() + (1 / math.Clamp(org.heartbeat + (org.o2[1] - 30) * 1, 1, 120)) * 90 + ( org.o2[1] < 20 and 5 or 0)
		
		if org.analgesia <= 1.5 and org.heartbeat > 1 then
			if (ent:WaterLevel() < 3) then
				local muffed

				if ent.armors then
					muffed = ent.armors["face"] == "mask2" or ent.PlayerClassName == "Combine"
				end
				
				if org.timeValue and org.o2.curregen <= org.timeValue * 0.5 and org.o2[1] < 20 then
					ply:EmitSound("zcitysnd/real_sonar/"..(ThatPlyIsFemale(ent) and "fe" or "").."male_wheeze"..math.random(5)..".mp3", 40, nil, nil, nil, nil, 1)
				end
			else
				if org.o2[1] < 15 then
					ply:EmitSound("zcitysnd/real_sonar/"..(ThatPlyIsFemale(ent) and "fe" or "").."male_drown"..math.random(5)..".mp3", 60)
				end
			end
		end
	end

	local fountains = GetNetVar("fountains")
	if fountains and fountains[ent] then
		local tbl = fountains[ent]
		if (tbl.time or 0) < CurTime() and org.pulse then
			local mul = 1 / math.max(org.pulse / 40 * 25, 2) * 0.75
			local mul2 = math.max(org.pulse, 1) / 15
			local forward = mul2 * 150
			tbl.time = CurTime() + mul * 0.5
			
			if seen then
				local mat = ent:GetBoneMatrix(tbl.bone)

				if mat then
					local pos, ang = LocalToWorld(tbl.lpos, tbl.lang, mat:GetTranslation(), mat:GetAngles())
					
					hg.applyFountain(pos, ang, mul, mul2, forward, ent)
				end
			else
				local pos, ang = ent:GetPos(), angle_zero
				hg.applyFountain(pos, ang, mul, mul2, forward, ent)
			end
		end
	end
	
	if org and org.blood and org.blood > 10 and wounds and #wounds > 0 then
		if (owner:IsPlayer() and owner:Alive()) or not owner:IsPlayer() then
			local woundQueue = getWoundEmissionQueue(ply, "normal", wounds)
			local dueWounds = takeDueWoundEntries(woundQueue, wounds, beatsPerSecond, time)

			for dueIndex = 1, dueWounds and #dueWounds or 0 do
				local woundEntry = dueWounds[dueIndex]
				local wound = woundEntry.wound
				local size = math.random(0, 1) * math.max(math.min(wound[1], 1), 0.5)

				local woundBone = cachedClientThinkBone(ent, wound[4])
				if seen and woundBone then
					local bone = wound[4]
					local should = !(hg.amputatedlimbs2[bone] and org[hg.amputatedlimbs2[bone].."amputated"])

					if !should then continue end

					local mat = ent:GetBoneMatrix(woundBone)
					if not mat then continue end
					local bonePos, boneAng = mat:GetTranslation(), mat:GetAngles()
					if not wound[2] or not wound[3] or not bonePos or not boneAng then continue end
					local pos, ang = LocalToWorld(wound[2], wound[3], bonePos, boneAng)

					local water = bit.band(util.PointContents(pos), CONTENTS_WATER) == CONTENTS_WATER
					if water then
						if wound[5] + 1 < time then
							safeAddBloodPart2(pos, VectorRand(-5, 5), nil, nil, nil, nil, true, nil, ent)
						end
					else
						safeAddBloodPart(pos, VectorRand(-15, 15), nil, size, size, false, nil, ent)
					end

					wound[5] = time + (water and 2 or (math.Rand(0, 1) * (!hg_old_blood:GetBool() and 0.5 or 1) / wound[1] * 15))
				else
					local pos = ent:GetPos()

					local water = bit.band(util.PointContents(pos), CONTENTS_WATER) == CONTENTS_WATER
					if water then
						safeAddBloodPart2(pos, VectorRand(-5, 5), nil, nil, nil, nil, true, nil, ent)
					else
						safeAddBloodPart(pos, VectorRand(-15, 15), nil, size, size, false, nil, ent)
					end

					wound[5] = time + (water and 2 or (math.Rand(0, 1) * (!hg_old_blood:GetBool() and 0.5 or 1) / wound[1] * 15))
				end
			end

			rescheduleWoundEntries(woundQueue, wounds, dueWounds)
		end
	end
	
	if org and org.blood and org.blood > 10 and arterialwounds and #arterialwounds > 0 then
		local addtime = seen and 1 / math.Clamp(org.pulse or 70, 1,15) * 0.25 or 0.06
		local arterialQueue = getWoundEmissionQueue(ply, "arterial", arterialwounds)
		local dueWounds = takeDueWoundEntries(arterialQueue, arterialwounds, addtime, time)

		for dueIndex = 1, dueWounds and #dueWounds or 0 do
			local woundEntry = dueWounds[dueIndex]
			local i = woundEntry.index
			local wound = woundEntry.wound
			local woundBone = cachedClientThinkBone(ent, wound[4])
			if woundBone then
				local pos, ang = ent:GetBonePosition(woundBone)
				if (owner:IsPlayer() and owner:Alive()) or not owner:IsPlayer() then
					local size = math.random(1, 2) * math.max(math.min(wound[1], 1), 0.5)
					if seen then
						local bone = wound[4]

						local should = !(hg.amputatedlimbs2[bone] and org[hg.amputatedlimbs2[bone].."amputated"])

						if !should then continue end
						
						local mat = ent:GetBoneMatrix(woundBone)
						if not mat then continue end
						local bonePos, boneAng = mat:GetTranslation(), mat:GetAngles()
						if not wound[2] or not wound[3] or not bonePos or not boneAng then continue end
						local pos = LocalToWorld(wound[2], wound[3], bonePos, boneAng)

						local dir = wound[6]
						local len = dir:Length() * (org.pulse or 70) / 70
						local _, dir = LocalToWorld(vector_origin, dir:Angle(), vector_origin, ang)
						
						dir = -dir:Forward() * len

						local water = bit.band(util.PointContents(pos), CONTENTS_WATER) == CONTENTS_WATER
						if water then
						safeAddBloodPart2(pos, VectorRand(-5, 5), nil, nil, nil, nil, true, nil, ent)
					else
						safeAddBloodPart(pos, VectorRand(-1, 1) * (org.pulse or 70) / 70 + dir * 5 * (math.abs(math.sin(CurTime() * 2) + math.cos(CurTime() * (5 + i * 2)) + math.sin(CurTime() * (1 + i))) * 0.6 + math.sin(CurTime() * 2) + 4) * 0.1 + dir:Angle():Right() * 25 * math.sin(CurTime() * 2) * math.cos(CurTime() * 4) + ang:Up() * 25 * math.sin(CurTime() * 3) * math.cos(CurTime() * 1) + VectorRand(-1, 1) * (org.pulse or 70) / 70, nil, size, size, true, nil, ent)
						emitThroatBloodFlow(ply, ent, org, wound, pos, boneAng, time)
					end

						wound[5] = time + (water and 2 or (0.5 * 1 / hg_blood_fps:GetInt()))
					else
						local pos = ent:GetPos()
						
						local water = bit.band(util.PointContents(pos), CONTENTS_WATER) == CONTENTS_WATER
						if water then
						safeAddBloodPart2(pos, VectorRand(-5, 5), nil, nil, nil, nil, true, nil, ent)
					else
						safeAddBloodPart(pos, VectorRand(-15, 15), nil, size, size, true, nil, ent)
					end

						wound[5] = time + (water and 2 or 0)
					end
				end
			end
		end

		rescheduleWoundEntries(arterialQueue, arterialwounds, dueWounds)
	end
end)

local grub = Model("models/grub_nugget_small.mdl")
local neckStump = Model("models/zcity/neck_stump.mdl")
local neckstump_mdl
local vecalmostzero = Vector(0.01, 0.01, 0.01)

local modelPlacements = {
	[1] = {
		["ValveBiped.Bip01_L_Calf"] = {Vector(15.5, 0, 0), Angle(0, 90, 0)},
		["ValveBiped.Bip01_R_Calf"] = {Vector(15.5, 0, 0), Angle(0, 90, 0)},
		["ValveBiped.Bip01_R_Forearm"] = {Vector(11, 0.5, 0.5), Angle(0, 90, 0)},
		["ValveBiped.Bip01_L_Forearm"] = {Vector(11, 0.5, -0.5), Angle(0, 90, 0)},
	},
	[0] = {
		["ValveBiped.Bip01_L_Calf"] = {Vector(17.5, 0, 0), Angle(0, 90, 0)},
		["ValveBiped.Bip01_R_Calf"] = {Vector(17.5, 0, 0), Angle(0, 90, 0)},
		["ValveBiped.Bip01_R_Forearm"] = {Vector(11, 0.5, 0.5), Angle(0, 90, 0)},
		["ValveBiped.Bip01_L_Forearm"] = {Vector(11, 0, -1), Angle(0, 90, 0)},
	}
}

-- {offset from the head bone, scale}
local neckStumpPlacements = {
	[1] = {Vector(-2.87, -1.6, 0), 0.83},
	[0] = {Vector(-2.49, -1.85, 0), 1},
}

local limbs = {
	["lleg"] = "ValveBiped.Bip01_L_Calf",
	["rleg"] = "ValveBiped.Bip01_R_Calf",
	["larm"] = "ValveBiped.Bip01_L_Forearm",
	["rarm"] = "ValveBiped.Bip01_R_Forearm",
	["head"] = "ValveBiped.Bip01_Head1"
}

function hg.amputatedbone(ent, bone)
	if ent.organism and hg.amputatedlimbs2[bone] then
		if ent.organism[hg.amputatedlimbs2[bone].."amputated"] then
			return true
		end
	end
end

hg.amputatedlimbs = limbs

hg.amputatedlimbs2 = {}
for k, v in pairs(limbs) do
	hg.amputatedlimbs2[v] = k
end

local vecFull = Vector(1, 1, 1)

function hg.GoreCalc(ent, ply)
	local org = ent.new_organism or ent.organism
	if !org then return end
	local model = ent:GetModel()
	if ent.ZCGoreModel ~= model then
		ent.ZCGoreModel = model
		ent.ZCGoreFemale = ThatPlyIsFemale(ent) and 1 or 0
		ent.ZCGoreBones = {}
	end

	ent.ZCGoreBones = ent.ZCGoreBones or {}
	local boneCache = ent.ZCGoreBones
	local fem = ent.ZCGoreFemale or 0

	for bone, nam in pairs(limbs) do
		if org.torsoamputated and (bone == "lleg" or bone == "rleg") then continue end -- they went with the lower half
		local bon = boneCache[nam]
		if bon == nil then
			bon = ent:LookupBone(nam)
			boneCache[nam] = bon or false
		end
		bon = bon == false and nil or bon
		if not bon then continue end

		local amputated = org[bone.."amputated"] or (bone == "head" and ent:GetNWBool("HGDecapitated", false))
		if !amputated then
			if !ent:GetManipulateBoneScale(bon):IsEqualTol(vecFull, 0.01) then
				ent:ManipulateBoneScale(bon, vecFull)
			end

			continue
		end
		
		local mat = ent:GetBoneMatrix(bon)
		local parentBone = ent:GetBoneParent(bon)
		local mat2 = ent:GetBoneMatrix(parentBone and parentBone >= 0 and parentBone or bon - 1)
		if not mat or not mat2 then continue end
		mat:SetScale(vecalmostzero)

		local sliced = bone == "head" and ent:GetNWBool("HGDecapitated", false)
		local pos, ang, scale
		if sliced then
			local placement = neckStumpPlacements[fem]
			scale = placement[2]
			pos, ang = LocalToWorld(placement[1] + Vector(ent:BoneLength(bon), 0, 0), angle_zero, mat2:GetTranslation(), mat2:GetAngles())
			mat:SetTranslation(pos - ang:Forward() * 2.5 * scale) -- pulls the skin of the neck inside, below the stump
		end
		
		hg.bone_apply_matrix(ent, bon, mat)
		
		if IsValid(ply.OldFakeRagdoll) then
			hg.bone_apply_matrix(ply, bon, mat)
		end

		if sliced then
			if !IsValid(neckstump_mdl) then
				neckstump_mdl = ClientsideModel(neckStump)
				neckstump_mdl:SetNoDraw(true)
			end

			neckstump_mdl:SetModelScale(scale)
			neckstump_mdl:SetRenderOrigin(pos)
			neckstump_mdl:SetRenderAngles(ang)
			neckstump_mdl:SetupBones()
			neckstump_mdl:DrawModel()
			continue
		end
		if !modelPlacements[fem][nam] then continue end

		pos, ang = LocalToWorld(modelPlacements[fem][nam][1], modelPlacements[fem][nam][2], mat2:GetTranslation(), mat2:GetAngles())
		
		if !IsValid(headboom_mdl) then
			headboom_mdl = ClientsideModel(grub)
			headboom_mdl:SetNoDraw(true)
			headboom_mdl:SetSubMaterial(0, "models/flesh")
			headboom_mdl:SetModelScale(0.8)
		end
		
		headboom_mdl:SetRenderOrigin(pos)
		headboom_mdl:SetRenderAngles(ang)
		headboom_mdl:SetupBones()
		headboom_mdl:DrawModel()
	end
end

local prank = {}
local time_troll = 100

local DontCallMe = false
hook.Add("HG.InputMouseApply","zzzzzzzzzzzzbrain_death",function(tbl)
	 

	if lply:Alive() and lply.organism and (lply.organism.brain or 0) > 0.1 then
		if #prank < time_troll then table.insert(prank,1,{tbl.x,tbl.y}) end
		if #prank >= time_troll then table.remove(prank,#prank) end
		
		local amt = lply.organism.brain / 0.3

		local xa = Lerp(1 * amt,tbl.x,prank[#prank][1])-- + math.sin(CurTime() / 5) * amt * 10
		local ya = Lerp(1 * amt,tbl.y,prank[#prank][2])-- + math.cos(CurTime() / 5) * math.sin(CurTime() / 2) * amt * 10

		tbl.angle.pitch = math.Clamp(tbl.angle.pitch + tbl.y / 100 + ya / 100, -89, 89)
		tbl.angle.yaw = tbl.angle.yaw - tbl.x / 100 - xa / 100
		tbl.override_angle = true
	end

	--[[local actwep = LocalPlayer():GetActiveWeapon()
	if not actwep or not actwep.GetTrace then return end
	local hitpos,pos,ang = actwep:GetTrace()

	local ply = hg.GetCurrentCharacter(Entity(2))
	local dist = ply:EyePos():Distance(LocalPlayer():EyePos())
	ply:SetupBones()
	scr = ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_Head1")):GetTranslation():ToScreen()

	angle.pitch = math.Clamp(angle.pitch + (scr.y - (pos+ang:Forward() * dist):ToScreen().y) / 50, -89, 89)
	angle.yaw = angle.yaw - (scr.x - (pos+ang:Forward() * dist):ToScreen().x) / 50
	cmd:SetViewAngles(angle)

	return true--]]
end)
