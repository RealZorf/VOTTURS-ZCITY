hg.underberserk = hg.underberserk or false
hg.underberserk2 = hg.underberserk2 or false
hg.berserkStartTime = hg.berserkStartTime or 0
hg.berserkStartTime2 = hg.berserkStartTime2 or 0
hg.berserkStation = hg.berserkStation or nil

local tab = {
	[ "$pp_colour_addr" ] = 0,
	[ "$pp_colour_addg" ] = 0,
	[ "$pp_colour_addb" ] = 0,
	[ "$pp_colour_brightness" ] = 0,
	[ "$pp_colour_contrast" ] = 1,
	[ "$pp_colour_colour" ] = 1,
	[ "$pp_colour_mulr" ] = 0,
	[ "$pp_colour_mulg" ] = 0,
	[ "$pp_colour_mulb" ] = 0
}

local tab2 = {
	[ "$pp_colour_addr" ] = 0,
	[ "$pp_colour_addg" ] = 0,
	[ "$pp_colour_addb" ] = 0,
	[ "$pp_colour_brightness" ] = 0,
	[ "$pp_colour_contrast" ] = 1,
	[ "$pp_colour_colour" ] = 1,
	[ "$pp_colour_mulr" ] = 0,
	[ "$pp_colour_mulg" ] = 0,
	[ "$pp_colour_mulb" ] = 0
}

local cc = Material( "effects/shaders/merc_chromaticaberration" )
local fullCannibalFury = CreateClientConVar("hg_cannibal_full_fury", "0", true, false, "Use full Fury-13 effects at maximum Cannibal stacks", 0, 1)

local function reducedCannibalFury(ply)
	return ply:GetNWBool("HMCD_CannibalFury", false) and not fullCannibalFury:GetBool()
end

local cannibalTint = {
	["$pp_colour_addr"] = 0.035, ["$pp_colour_addg"] = 0, ["$pp_colour_addb"] = 0,
	["$pp_colour_brightness"] = -0.015, ["$pp_colour_contrast"] = 1.10,
	["$pp_colour_colour"] = 0.68, ["$pp_colour_mulr"] = 0,
	["$pp_colour_mulg"] = 0, ["$pp_colour_mulb"] = 0
}
local cannibalVisualStrength = 0
local cannibalVignetteMaterial = CreateMaterial("HMCD_CannibalVignette", "UnlitGeneric", {
	["$basetexture"] = "color/white", ["$model"] = 1,
	["$vertexcolor"] = 1, ["$vertexalpha"] = 1,
	["$translucent"] = 1, ["$ignorez"] = 1, ["$nocull"] = 1
})
local vignetteWidth, vignetteHeight = 0, 0
local function BuildCannibalVignette(w, h)
	if hg.cannibalVignetteMesh then hg.cannibalVignetteMesh:Destroy() end
	hg.cannibalVignetteMesh = Mesh()
	vignetteWidth, vignetteHeight = w, h
	local segments, rings = 128, 16
	local function vertex(index, ring)
		local angle = index / segments * math.pi * 2
		local t = ring / rings
		local irregularity = math.sin(angle * 3 + 0.8) * 0.018 + math.sin(angle * 7 - 1.3) * 0.008
		local radius = 0.76 + irregularity + t * 0.76
		local opacity = t * t * (3 - 2 * t)
		mesh.Position(Vector(w * (0.5 + math.cos(angle) * radius * 0.5), h * (0.5 + math.sin(angle) * radius * 0.5), 0))
		mesh.TexCoord(0, 0.5, 0.5)
		mesh.Color(65 - t * 48, 2, 6, math.floor(opacity * 215))
		mesh.AdvanceVertex()
	end
	mesh.Begin(hg.cannibalVignetteMesh, MATERIAL_TRIANGLES, segments * rings * 2)
	for ring = 0, rings - 1 do
		for index = 0, segments - 1 do
			vertex(index, ring)
			vertex(index + 1, ring)
			vertex(index + 1, ring + 1)
			vertex(index, ring)
			vertex(index + 1, ring + 1)
			vertex(index, ring + 1)
		end
	end
	mesh.End()
end

hook.Add("Post Post Pre Post Processing", "CannibalFuryVisuals", function()
	local ply = LocalPlayer()
	if not IsValid(ply) or not ply:Alive() or fullCannibalFury:GetBool() then cannibalVisualStrength = 0 return end
	local org = ply.organism
	local active = org and ply:GetNWBool("HMCD_CannibalFury", false)
		and (org.berserk or 0) > 0.0001 and (org.consciousness or 1) > 0.4
	cannibalVisualStrength = math.Approach(cannibalVisualStrength, active and 1 or 0, FrameTime() * 1.5)
	if cannibalVisualStrength <= 0 then return end
	local strength = cannibalVisualStrength
	cannibalTint["$pp_colour_addr"] = 0.018 * strength
	cannibalTint["$pp_colour_brightness"] = -0.008 * strength
	cannibalTint["$pp_colour_contrast"] = 1 + 0.08 * strength
	cannibalTint["$pp_colour_colour"] = 1 - 0.20 * strength
	DrawColorModify(cannibalTint)
	local w, h = ScrW(), ScrH()
	if vignetteWidth ~= w or vignetteHeight ~= h then BuildCannibalVignette(w, h) end
	local pulse = 0.94 + math.sin(CurTime() * 1.7) * 0.06
	cam.Start2D()
		cannibalVignetteMaterial:SetFloat("$alpha", strength * pulse)
		render.SetMaterial(cannibalVignetteMaterial)
		hg.cannibalVignetteMesh:Draw()
	cam.End2D()
end)

local offset = CreateClientConVar("berserk_offset", "0.85", true, false, "Set berserk music offset from start", 0, 5)
local bpm = CreateClientConVar("berserk_bpm", "70", true, false, "Set berserk effect bpm", 1, 280)
local path = CreateClientConVar("berserk_path", "sound/zbattle/pharmacia.mp3", true, false, "Set berserk effect music path")

local activeRun
local function stopIntro(run)
	if run and IsValid(run.particle) then run.particle:StopEmission(false, true, false) end
	if run then run.particle = nil end
end

hook.Add("RenderScreenspaceEffects", "berserkEffect", function()
	local ply = LocalPlayer()
	local organism = IsValid(ply) and ply:Alive() and ply.organism
	local berserk = organism and organism.berserk or 0
	if berserk <= 0.0001 or reducedCannibalFury(ply) then
		stopIntro(activeRun)
		activeRun = nil
		hg.underberserk = false
		hg.underberserk2 = false
		hg.berserkIntensity = 0
		hg.berserkClamped = 0
		hg.notificationFont = "HuyFont"
		if IsValid(hg.berserkStation) then hg.berserkStation:Stop() hg.berserkStation = nil end
		return
	end
	local berserkClamped = math.Clamp(berserk, 0, 3) * (organism.consciousness or 1)

	if not hg.underberserk and not hg.underberserk2 then
		hg.underberserk = true
		surface.PlaySound("zbattle/deathsample.ogg")

		hg.berserkStartTime = SysTime()

		local run = {particle = CreateParticleSystem(ply, "[2]sparkle1", PATTACH_POINT_FOLLOW, 1)}
		activeRun = run
		local function stillActive()
			return activeRun == run and IsValid(ply) and ply:Alive() and ply.organism
				and (ply.organism.berserk or 0) > 0.0001 and not reducedCannibalFury(ply)
		end

		hg.currentNotification = nil
		hg.notifications = {}
		hg.CreateNotificationBerserk("I feel...")

		timer.Simple(3.95, function()
			stopIntro(run)
			if not stillActive() then return end

			for i = 1, 120 do
				timer.Simple(i/90,function()
					if not stillActive() then return end
					ViewPunch(AngleRand(-1.5,1.5))
				end)
			end

			hg.underberserk = false
			hg.underberserk2 = true
			sound.PlayFile(path:GetString(), "noblock", function(channel)
				if not IsValid(channel) then return end
				if not stillActive() then channel:Stop() return end
				hg.berserkStation = channel
				channel:EnableLooping(true)
				-- atlaschat.font:SetString("BerserkChatFont")
			end)

			hg.currentNotification = nil
			hg.notifications = {}
			hg.CreateNotificationBerserk("GREAT.")

			hg.berserkStartTime2 = SysTime()
		end)
	end

	if hg.underberserk then
		local intensity = (SysTime() - hg.berserkStartTime)
		tab[ "$pp_colour_contrast" ] = intensity / 2
		tab[ "$pp_colour_addr" ] = intensity / 10
		tab[ "$pp_colour_brightness" ] = intensity / 10
		DrawColorModify(tab)
		DrawBloom( 0.65, intensity * 4, 9, 9, 1, 1, intensity / 16, 0.2, 0.2 )

		render.UpdateScreenEffectTexture()
			cc:SetFloat("$c0_x", 3.5 - intensity)
			cc:SetInt("$c0_y", 1)
			render.SetMaterial(cc)
		render.DrawScreenQuad()
	end

	if hg.underberserk2 and IsValid(hg.berserkStation) then
		--local intensity = ((hg.berserkStartTime2 + SysTime()) / 60) * 70 % 1
		--intensity = math.abs(math.cos(1 - (intensity * 2))) * berserkClamped
		local intensity = 1 - ((hg.berserkStation:GetTime() - offset:GetFloat()) / 60 * bpm:GetInt())
		intensity = (intensity - math.Round(intensity)) % 1
		--intensity = math.sqrt(math.sqrt(intensity))
		intensity = math.Clamp((intensity * 0.25 + 0.75), 0, 1)
		intensity = math.ease.InExpo(intensity) * berserkClamped * 2--math.abs(math.cos(1 - (intensity * 2))) * berserkClamped

		tab2[ "$pp_colour_mulr" ] = (1.5 * math.min(1, berserk * 4)) + (intensity / 5)
		tab2[ "$pp_colour_addr" ] = (0.1 * math.min(1, berserk * 4)) + intensity / 64
		-- tab[ "$pp_colour_contrast" ] = 1 + intensity / 8

		tab2[ "$pp_colour_colour" ] = 1 - math.Clamp(intensity, 0, 0.9)
		tab2[ "$pp_colour_mulg" ] = 0
		tab2[ "$pp_colour_mulb" ] = 0

		DrawColorModify(tab2)
		DrawBloom( 0.65, intensity, 9, 9, 1, 1, intensity / 16, 0.2, 0.2 )

		hg.notificationFont = "BerserkFont"

		hg.berserkIntensity = intensity
		hg.berserkClamped = berserkClamped
	end

	if IsValid(hg.berserkStation) then
		hg.berserkStation:SetVolume(math.min(1, (organism.otrub and 0) or berserkClamped))
	end
end)

local grainMat = CreateMaterial("grain2berserk","screenspace_general",{
	["$pixshader"] = "zb_grain2_ps20b",
	["$basetexture"] = "_rt_FullFrameFB",
	["$texture1"] = "stickers/steamhappy",
	["$texture2"] = "",
	["$texture3"] = "",
	["$ignorez"] = 1,
	["$vertexcolor"] = 1,
	["$vertextransform"] = 1,
	["$copyalpha"] = 1,
	["$alpha_blend_color_overlay"] = 0,
	["$alpha_blend"] = 1,
	["$linearwrite"] = 1,
	["$linearread_basetexture"] = 1,
	["$linearread_texture1"] = 1,
	["$linearread_texture2"] = 1,
	["$linearread_texture3"] = 1,
})

hook.Add("Post Post Processing", "berserkEffect", function()
	if hg.underberserk2 and hg.berserkClamped then
		render.UpdateScreenEffectTexture()
		render.UpdateFullScreenDepthTexture()
		
		grainMat:SetFloat("$c0_x", CurTime()) -- time
		grainMat:SetFloat("$c0_y", 0.5) -- gate
		grainMat:SetFloat("$c0_z", 2) -- Pixelize
		grainMat:SetFloat("$c1_x", 0.2 * hg.berserkClamped) -- lerp
		grainMat:SetFloat("$c1_y", 1.5) -- vignette intensity
		grainMat:SetFloat("$c1_z", 0.2) -- BlurIntensity
		grainMat:SetFloat("$c2_x", 6) -- r
		grainMat:SetFloat("$c2_y", 0) -- g
		grainMat:SetFloat("$c2_z", 0) -- b
		grainMat:SetFloat("$c3_x", 0) -- ImageIntensity
	
		render.SetMaterial(grainMat)
		render.DrawScreenQuad()
	end
end)

hook.Add("HG_CalcView","InsaneRollCam",function(ply, origin, angles, fova)
	if ply:Alive() and hg.underberserk2 and IsValid(hg.berserkStation) and hg.berserkClamped then
		local intensity = 1 - ((hg.berserkStation:GetTime() - offset:GetFloat()) / 60 * bpm:GetInt())
		angles[1] = angles[1] - hg.berserkIntensity * 0.2
		angles[3] = math.cos(CurTime() * 0.3) * hg.berserkClamped + hg.berserkIntensity * 2 * (intensity % 2 > 1 and 1 or -1)
		--print(fova)
		fova[1] = fova[1] + hg.berserkIntensity * -2
	end
end)

local META = FindMetaTable("Player")
function META:IsBerserk()
	if !IsValid(self) then return false end
	if self:IsPlayer() and not self:Alive() then return false end

	local org = self.organism
	return org and org.berserkActive2 or false
end

local META2 = FindMetaTable("Entity")
function META2:IsBerserk()
	return false
end

local HM_sky_material = CreateMaterial("g_sky_HMFrf", "g_Sky", {
	["$topcolor"]      = "[1 0 0.5]",
	["$bottomcolor"]   = "[0 0 1]",
	["$fadebias"]      = "1.0",
	["$hdrscale"]      = "0.25",
	
	["$duskcolor"]     = "[1 0.3 0.25]",
	["$duskscale"]     = "0.5",
	["$duskintensity"] = "5.0",
	
	["$sunnormal"]     = "[0 1 1]",
	["$suncolor"]      = "[0 1 1]",
	["$sunsize"]       = "5",
	
	["$startexture"]   = "skybox/starfield",
	["$starfade"]      = "0",
	["$starscale"]     = "1",
	["$starpos"]       = "1",
	["$starlayers"]    = "4",
})

local maxs = Vector(64, 64, 64)
local mins = -maxs
--local alphacolor = Color(255,255,255,255)

local matGlow = Material("Sprites/light_glow02_add_noz")
local red = Color(255, 58, 84)
local blue = Color(47, 0, 255)

hook.Add("PostDrawTranslucentRenderables", "berserkSky", function(depth, drawsky, sky3d)
	if !hg.underberserk2 then return end

	if !drawsky then
		cam.Start3D()
			for _, ply in player.Iterator() do
				if ply == LocalPlayer() then continue end
				local distance = ply:GetPos():DistToSqr(EyePos())

				local pos = (IsValid(ply.FakeRagdoll) and ply.FakeRagdoll:WorldSpaceCenter()) or ply:WorldSpaceCenter()
				render.SetMaterial(matGlow)
				local size = 20 * hg.berserkIntensity * (distance / 3000000)
				if size > 1 then
					render.DrawSprite(pos, size * 3, size, red)
					render.DrawSprite(pos, size, size * 3, red)
				end
			end
		cam.End3D()
	end

	if (drawsky or sky3d) then
		local sun_info = util.GetSunInfo()
		if sun_info != nil then HM_sky_material:SetVector("$sunnormal", sun_info.direction) end
		--alphacolor.a = hg.berserkIntensity
		HM_sky_material:SetFloat("$duskscale",math.abs(math.sin(CurTime()*1.5))*1)
		HM_sky_material:SetFloat("$duskintensity",0.2*hg.berserkIntensity/(hg.berserkIntensity/3))

		--print(hg.berserkIntensity)
		cam.Start3D(vector_origin, EyeAngles())
			render.SetMaterial(HM_sky_material)
			cam.IgnoreZ(true)
				--render.DrawBox(vector_origin, angle_zero, maxs, mins, color_white)
			cam.IgnoreZ(false)
		cam.End3D()
	end
end)

