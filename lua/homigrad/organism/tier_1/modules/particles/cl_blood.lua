hg.bloodparticles1 = hg.bloodparticles1 or {}
bloodparticles_hook = bloodparticles_hook or {}

local result = {}
local tr = { output = result }

local vecDown = Vector(0, 0, -40)
local LerpVector = LerpVector
local math_random = math.random
local table_remove = table.remove
local util_Decal = util.Decal
local util_TraceLine = util.TraceLine
local render_SetMaterial = render.SetMaterial
local render_DrawSprite = render.DrawSprite
local render_DrawBeam = render.DrawBeam
local render_GetLightColor = render.GetLightColor
local render_ComputeLighting = render.ComputeLighting
local math_min = math.min
local math_max = math.max

local hg_blood_draw_distance = ConVarExists("hg_blood_draw_distance") and GetConVar("hg_blood_draw_distance") or CreateClientConVar("hg_blood_draw_distance", 1024, true, nil, "distance to draw blood", 0, 4096)
local BLOOD_POSITION_RESET_CAP = 2500
local BLOOD_DECALS_PER_POS = 3
local BLOOD_POOL_DECAL_THRESHOLD = 18
local BLOOD_LIGHT_UPDATE_INTERVAL = 0.5

hook.Add("PostCleanupMap","removeblooddroplets",function()
	hg.bloodpositions = {}
	hg.bloodcount = 0
end)

timer.Create("ZCity_NosebleedFaceRun", 0.1, 0, function()
	local maxDistance = math_min(hg_blood_draw_distance:GetInt(), 900)
	if maxDistance <= 0 then return end

	local now = CurTime()

	for _, ply in player.Iterator() do
		if (ply.nextNosebleedDrip or 0) > now then continue end

		local remaining = ply:GetNWFloat("ZCity_NosebleedUntil", 0) - now
		if remaining <= 0 then continue end

		local character = hg.GetCurrentCharacter(ply)
		if character:GetPos():DistToSqr(EyePos()) > maxDistance * maxDistance then continue end

		ply.nextNosebleedDrip = now + math.Rand(0.35, 0.9)
		if math.Rand(0, 1) > math.Clamp(remaining / 45 + 0.15, 0.25, 0.85) then continue end

		local bone = character:LookupBone("ValveBiped.Bip01_Head1")
		if not bone then continue end

		character:SetupBones()
		local matrix = character:GetBoneMatrix(bone)
		if not matrix then continue end

		local ang = matrix:GetAngles()
		local forward = ang:Forward()
		hg.addBloodPart(matrix:GetTranslation() + ang:Right() * 2.7 + forward * 3.4 - ang:Up() * 4.9, vector_up * -30 + forward * 2, nil, 1.8, 1.8, false, false, ply)
	end
end)

local mat_huy = Material("effects/blood_core")
local lightcolor = Color(0, 0, 0, 255)
bloodparticles_hook[1] = function(anim_pos, mul)
	local parts = hg.bloodparticles1
	if #parts == 0 then return end

	local lply = LocalPlayer()
	if not IsValid(lply) then return end

	local eyePos = lply:EyePos()
	local eyeForward = lply:EyeAngles():Forward()
	local eyeDot = eyePos:Dot(eyeForward)
	local dstsqr = hg_blood_draw_distance:GetInt() ^ 2
	local curTime = CurTime()
	for i = 1, #parts do
		local part = parts[i]
		local startPos = part[1]
		local endPos = part[2]
		if startPos:Dot(eyeForward) < eyeDot or endPos:DistToSqr(eyePos) > dstsqr then continue end

		local pos = LerpVector(anim_pos, endPos, startPos)

		if (part.nextLightSample or 0) <= curTime then
			part.cachedLightR = math_max((render_GetLightColor(pos)[1] + render_ComputeLighting(pos, vector_up)[1]) * 2, 0.05)
			part.nextLightSample = curTime + BLOOD_LIGHT_UPDATE_INTERVAL
		end

		lightcolor.r = math_min((part.artery and 45 or part.kishki and 10 or 20) * part.cachedLightR, 255)

		if part.kishki then
			render_SetMaterial(part[4])
			render_DrawSprite(pos, part[5], part[6], lightcolor)
		else
			local half = (endPos - startPos) / (mul * 48)
			render_SetMaterial(mat_huy)
			render_DrawBeam(pos - half, pos + half, 1, 0, 1, lightcolor)
		end
	end
end

local hg_old_blood = ConVarExists("hg_old_blood") and GetConVar("hg_old_blood") or CreateClientConVar("hg_old_blood", 0, true, false, "new decals, or old", 0, 1)

hg.bloodpositions = hg.bloodpositions or {}
hg.bloodcount = hg.bloodcount or 0

local arteryDrops, lastArteryDrop = {}, 1
for i = 1, 32 do
	local mat = Material("effects/droplets/artery_drop" .. i)
	if not mat:IsError() then arteryDrops[#arteryDrops + 1] = mat end
end

local oldDrop = Material("effects/droplets/drop12_1")
local arteryDropSize = arteryDrops[1] and oldDrop:Width() * (oldDrop:GetFloat("$decalscale") or 0.02) / arteryDrops[1]:Width() * 0.25

local nextDripSound = 0
local function decalBlood(pos, normal, tr, artery, owner)
	local time = CurTime()
	if nextDripSound <= time then
		nextDripSound = time + 0.05
		local metal = tr.MatType == MAT_METAL
		sound.Play("homigrad/blooddrip" .. math_random(1, 4) .. ".wav", pos, math_random(10, 60), metal and math_random(100, 120) or math_random(80, 120))
		if metal then sound.Play("zbattle/blood_drop_metal.mp3", pos, math_random(10, 40), math_random(100, 120)) end
	end

	if hg_old_blood:GetBool() then
		util_Decal(artery and "Arterial.Blood1" or "Normal.Blood1", pos + normal, pos - normal, owner)
		return
	end

	local cell = math.Round(pos[1] / 4) .. " " .. math.Round(pos[2] / 4) .. " " .. math.Round(pos[3] / 4)
	local count = (hg.bloodpositions[cell] or 0) + 1

	if count == 1 then
		hg.bloodcount = hg.bloodcount + 1

		if hg.bloodcount > BLOOD_POSITION_RESET_CAP then
			hg.bloodpositions = {}
			hg.bloodcount = 1
		end
	end

	hg.bloodpositions[cell] = count

	if count <= BLOOD_DECALS_PER_POS then
		if artery and tr.HitWorld and #arteryDrops > 1 then
			lastArteryDrop = (lastArteryDrop + math_random(0, #arteryDrops - 2)) % #arteryDrops + 1
			util.DecalEx(arteryDrops[lastArteryDrop], tr.Entity, pos + normal, normal, color_white, arteryDropSize, arteryDropSize)
			return
		end

		util_Decal(artery and "Arterial.Blood2" .. count or "Normal.Blood2" .. math_min(count + math_random(0, 2), 5), pos + normal, pos - normal, owner)
	elseif not artery and count == BLOOD_POOL_DECAL_THRESHOLD then
		util_Decal("Blood", pos + normal, pos - normal, owner)
	end
end
--fool, just look how much the entity costs in one place
local tr2 = { collisiongroup = COLLISION_GROUP_WORLD, output = {} }

function util.IsInWorld( pos )
	tr2.start = pos
	tr2.endpos = pos

	return not util.TraceLine( tr2 ).HitWorld
end

local gravity = GetConVar("sv_gravity")

local radius = 20000
local radiusSqr = radius * radius

hook.Add("InitPostEntity", "sizeget", function()
	radius = hg.GetWorldSize()
    radiusSqr = radius * radius
end)

bloodparticles_hook[2] = function(mul)
	local parts = hg.bloodparticles1
	if #parts == 0 then return end

	local grav = gravity:GetInt() / 10
	local time = CurTime()
	local gravvec = vecDown * (mul * math_max(grav, 0))
	local drag = 1 - 0.25 * mul
	for i = #parts, 1, -1 do
		local part = parts[i]
		if time - part[7] >= 30 then table_remove(parts, i) continue end

		local pos, posSet, vel = part[1], part[2], part[3]

		tr.start = posSet
		tr.endpos = posSet + vel * mul
		tr.collisiongroup = part.kishki and COLLISION_GROUP_WORLD or COLLISION_GROUP_NONE
		util_TraceLine(tr)

		local hitPos = result.HitPos

		if radiusSqr < hitPos:LengthSqr() then table_remove(parts, i) continue end

		if bit.band(util.PointContents(hitPos), CONTENTS_WATER) == CONTENTS_WATER then
			hg.addBloodPart2(hitPos, vel / 20 + VectorRand(-1, 1), nil, nil, nil, nil, true)
			table_remove(parts, i)
			continue
		end

		local ent = result.Entity
		local hit = result.Hit

		if hit and ent:IsWorld() then
			table_remove(parts, i)
			decalBlood(hitPos, result.HitNormal, result, part.artery, part.owner)
			continue
		end

		local bone = 0
		if hit and IsValid(ent) then
			bone = math_max(ent:TranslatePhysBoneToBone(result.PhysicsBone) or 0, 0)

			if ent.organism then
				local limb = hg.amputatedlimbs2[ent:GetBoneName(bone)]
				hit = not (limb and ent.organism[limb .. "amputated"])
			end
		end

		if hit then
			local normal = result.HitNormal
			local move = (result.Normal + normal):GetNormalized() * 5

			if (part.nextput or 0) < time then
				part.nextput = time + 1
				decalBlood(hitPos, normal, result, part.artery, part.owner)
			end

			if result.StartSolid and IsValid(ent) then
				if ent:IsVehicle() then table_remove(parts, i) continue end

				local matrix = ent:GetBoneMatrix(bone)
				if matrix then
					local len = ent:BoneLength(bone + 1)
					local center = matrix:GetTranslation()
					if len then center:Add(matrix:GetAngles():Forward() * (len * 0.5)) end
					move = (hitPos + vecDown - center):GetNormalized() * 5
				end
			end

			move:Add((vector_up * (grav / 600)):Cross(normal:Angle():Right()))
			move:Mul(mul * 2)

			if move:LengthSqr() < 0.1 * mul then
				decalBlood(hitPos, normal, result, part.artery, part.owner)
				table_remove(parts, i)
				continue
			end

			local drift = part.start_velocity * mul
			pos:Set(posSet + drift)
			posSet:Set(hitPos + move + drift)
			part.hashitsomething = true
		elseif part.hashitsomething then
			part.hashitsomething = nil
			vel:Set((posSet - pos) / mul)
			pos:Set(posSet)
		else
			local drift = part.start_velocity * mul
			pos:Set(posSet + drift)
			posSet:Add(vel * mul + drift)
		end

		vel:Mul(drag)
		if not hit then vel:Add(gravvec) end
	end
end
