local function addSmoke(emitter, pos, velocity, drag, gravity, time, alpha, startSize, endSize)
	local p = emitter:Add(string.format("particle/smokesprites_%04d", math.random(12)), pos)
	if not p then return end

	p:SetVelocity(velocity)
	p:SetAirResistance(drag)
	p:SetGravity(Vector(0, 0, gravity))
	p:SetDieTime(time)
	p:SetStartAlpha(alpha)
	p:SetEndAlpha(0)
	p:SetStartSize(startSize)
	p:SetEndSize(endSize)
	p:SetRoll(math.Rand(0, 360))
	p:SetRollDelta(math.Rand(-1, 1))
	p:SetCollide(true)
	p:SetBounce(0.2)
end

local function addFoam(tr)
	if tr.Hit then util.Decal("Splash.Large", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal) end
end

net.Receive("hg_extinguisher_explode", function()
	local pos, radius, duration = net.ReadVector(), net.ReadFloat(), net.ReadFloat()
	local lite = hg.ConVars.lite_particles:GetBool()

	util.ScreenShake(pos, 7, 85, 0.55, radius * 2.2)

	local dlight = DynamicLight(math.random(10000, 99999))
	if dlight then
		dlight.pos = pos
		dlight.r = 225
		dlight.g = 238
		dlight.b = 255
		dlight.brightness = 4
		dlight.decay = 3400
		dlight.size = radius * 1.4
		dlight.dietime = CurTime() + 0.14
	end

	-- powder on the floor, walls and everything else around
	for i = 1, lite and 20 or 32 do
		local dir = VectorRand()
		if i % 3 == 0 then
			dir.z = -1
		elseif i % 3 == 1 then
			dir.z = dir.z * 0.35
		end
		dir:Normalize()

		local start = pos + Vector(0, 0, 8)
		addFoam(util.TraceLine({start = start, endpos = start + dir * radius, mask = MASK_SOLID_BRUSHONLY}))
	end

	local emitter = ParticleEmitter(pos)
	if not emitter then return end

	for i = 1, lite and 10 or 18 do
		-- fast burst of powder, then a cloud that hangs in the air
		local dir = VectorRand()
		dir.z = math.abs(dir.z) * 0.65
		dir:Normalize()
		addSmoke(emitter, pos, dir * math.Rand(240, 430) * (radius / 220), 215, -18, math.Rand(1.6, 2.8), math.random(190, 235), math.Rand(12, 20), math.Rand(62, 96))

		dir = VectorRand() * math.Rand(50, 120)
		dir.z = math.abs(dir.z) + 40
		addSmoke(emitter, pos + VectorRand() * 14, dir, 78, -7, duration * math.Rand(0.7, 1.12), math.random(165, 210), math.Rand(24, 38), math.Rand(105, 168))
	end

	emitter:Finish()
end)

net.Receive("hg_extinguisher_leak", function()
	local ent, duration, axis = net.ReadEntity(), net.ReadFloat(), net.ReadVector()
	if not IsValid(ent) then return end

	-- Played here because the server doesn't send sounds caused by your own shots back to you
	local snd = CreateSound(ent, "zcitysnd/extinguisher_foam.wav")
	snd:SetSoundLevel(95)
	snd:Play()

	local emitter = ParticleEmitter(ent:GetPos())
	local nextSmoke, smokeDelay = 0, hg.ConVars.lite_particles:GetBool() and 0.2 or 0.1
	local name = "ExtinguisherLeak" .. ent:EntIndex()
	local stopTime = CurTime() + duration
	timer.Create(name, 0.02, 0, function()
		if not IsValid(ent) or CurTime() > stopTime then
			snd:Stop()
			if emitter then emitter:Finish() end
			timer.Remove(name)
			return
		end

		if ent:IsDormant() then return end -- out of sight, its position is outdated

		local pos = ent:WorldSpaceCenter()
		local dir = ent:GetPos() - ent:LocalToWorld(axis) -- out of the back, it flies the other way
		local owner = ent:IsWeapon() and ent:GetOwner()
		if IsValid(owner) then
			local char = hg.GetCurrentCharacter(owner)
			local bone = char:LookupBone("ValveBiped.Bip01_R_Hand")
			pos = bone and char:GetBonePosition(bone) or owner:WorldSpaceCenter()
			dir = Vector(0, 0, 1)
		end

		-- foam on whatever it sprays at
		dir = (dir + VectorRand() * 0.2):GetNormalized()
		addFoam(util.TraceLine({start = pos, endpos = pos + dir * 170, mask = MASK_SOLID_BRUSHONLY}))

		-- powder that hangs in the air and slowly fills the room
		if not emitter or nextSmoke > CurTime() then return end
		nextSmoke = CurTime() + smokeDelay
		emitter:SetPos(pos)
		addSmoke(emitter, pos, dir * math.Rand(60, 140), 78, -3, math.Rand(5, 8), math.random(90, 130), math.Rand(14, 24), math.Rand(95, 150))
	end)
end)

-- Sparks and a puff of powder out of the bullet hole
net.Receive("hg_extinguisher_hit", function()
	local pos, dir = net.ReadVector(), net.ReadNormal()

	local spark = EffectData()
	spark:SetOrigin(pos)
	spark:SetNormal(dir)
	util.Effect("MetalSpark", spark)

	local emitter = ParticleEmitter(pos)
	if not emitter then return end

	for i = 1, hg.ConVars.lite_particles:GetBool() and 3 or 6 do
		local velocity = (dir + VectorRand() * 0.25):GetNormalized() * math.Rand(40, 170)
		addSmoke(emitter, pos, velocity, 220, -30, math.Rand(0.35, 0.8), 190, math.Rand(1, 3), math.Rand(8, 16))
	end

	emitter:Finish()
end)
