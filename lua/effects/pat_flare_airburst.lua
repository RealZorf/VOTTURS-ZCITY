local matGlow = Material("sprites/light_glow02_add")
local matSpark = Material("effects/laser_tracer")
local matFire = Material("particle/fire")
local matSmoke = Material("particle/particle_smokegrenade")
local outerColor = Color(255, 62, 52)
local innerColor = Color(255, 98, 88)
local coreColor = Color(255, 238, 228)
local burstColor = Color(255, 82, 70)
local rayColor = Color(255, 112, 96)
local smokeColor = Color(122, 52, 46)
local emberColor = Color(255, 118, 104)
local emberCoreColor = Color(255, 232, 224)

function EFFECT:Init(data)
	self.Pos = data:GetOrigin()
	self.SpawnTime = CurTime()
	self.Rays = {}
	self.Smoke = {}
	self.Embers = {}

	for i = 1, 34 do
		local dir = VectorRand()
		if dir.z < 0 then dir.z = dir.z * -0.28 end
		dir:Normalize()
		self.Rays[i] = {dir * math.Rand(364, 840), math.Rand(11, 28), math.Rand(0.75, 1.2)}
	end

	for i = 1, 18 do
		local dir = VectorRand()
		dir.z = math.max(dir.z, math.Rand(0.15, 0.45))
		dir:Normalize()
		self.Smoke[i] = {dir * math.Rand(126, 364) + VectorRand() * math.Rand(4, 16), math.Rand(95, 240)}
	end

	for i = 1, 24 do
		self.Embers[i] = {
			self.Pos + VectorRand() * math.Rand(17, 95),
			Vector(math.Rand(-14, 14), math.Rand(-14, 14), math.Rand(-165, -95)),
			math.Rand(14, 34),
			math.Rand(0.15, 1.5),
			math.Rand(2.1, 4.6)
		}
	end

	self:SetRenderBoundsWS(self.Pos, self.Pos, Vector(1200, 1200, 1200))
end

function EFFECT:Think()
	local lived = CurTime() - self.SpawnTime
	if lived >= 7.2 then return false end

	if not hg.ConVars.potatopc:GetBool() then
		local dlight = DynamicLight(self:EntIndex())
		if dlight then
			local fade = math.min((7.2 - lived) / 2.4, 1)
			local flash = math.max(1 - lived / 0.9, 0)

			dlight.pos = self.Pos
			dlight.r = 255
			dlight.g = 80
			dlight.b = 60
			dlight.brightness = (4.4 + 8 * flash) * fade
			dlight.Decay = 1150
			dlight.Size = (1500 + 1800 * flash) * (0.35 + 0.65 * fade)
			dlight.DieTime = CurTime() + 0.08
		end
	end

	return true
end

function EFFECT:Render()
	local now = CurTime()
	local lived = now - self.SpawnTime
	local fade = math.Clamp((7.2 - lived) / 2.4, 0, 1)
	local flash = 1 - lived / 0.9
	local pos = self.Pos
	local outer = 936 * (0.92 + 0.08 * math.sin(now * 1.6))
	local inner = 411 * (0.97 + 0.03 * math.cos(now * 2.4))

	outerColor.a = 185 * fade * fade
	innerColor.a = 220 * fade * fade
	coreColor.a = 245 * fade * fade

	render.SetMaterial(matGlow)
	render.DrawSprite(pos, outer * 1.55, outer * 1.55, outerColor)
	render.DrawSprite(pos, outer, outer, innerColor)
	render.DrawSprite(pos, inner, inner, innerColor)
	render.DrawSprite(pos, 284, 284, coreColor)

	if flash > 0 then
		burstColor.a = 245 * flash
		render.DrawSprite(pos, 1600 + 690 * flash, 1600 + 690 * flash, burstColor)
	end

	render.SetMaterial(matFire)
	render.DrawSprite(pos, outer * 0.72, outer * 0.72, outerColor)
	render.DrawSprite(pos, inner * 0.82, inner * 0.82, innerColor)
	render.DrawSprite(pos, 135, 135, coreColor)

	if flash > 0 then
		render.DrawSprite(pos, 740 + 370 * flash, 740 + 370 * flash, burstColor)

		rayColor.a = 160 * flash

		render.SetMaterial(matSpark)
		for _, ray in ipairs(self.Rays) do
			render.DrawBeam(pos, pos + ray[1] * (0.12 + math.min(1.35 - 1.35 * flash, 1) * ray[3]), ray[2] * (0.5 + flash * 0.8), 0, 1, rayColor)
		end
	end

	if lived < 5.7 then
		local spread = math.min(lived / 5, 1)
		smokeColor.a = (95 - lived * 7.5) * math.min((5.7 - lived) / 1.65, 1)

		render.SetMaterial(matSmoke)
		for _, puff in ipairs(self.Smoke) do
			local size = puff[2] * (0.8 + spread * 1.9)
			render.DrawSprite(pos + puff[1] * spread, size, size, smokeColor)
		end
	end

	render.SetMaterial(matGlow)
	for _, ember in ipairs(self.Embers) do
		local frac = (lived - ember[4]) / ember[5]
		if frac <= 0 or frac >= 1 then continue end

		local emberPos = ember[1] + ember[2] * frac
		emberPos.z = emberPos.z - 45 * frac * frac

		local size = ember[3] * (1.2 - frac * 0.45)
		emberColor.a = 240 * (1 - frac) * fade
		emberCoreColor.a = emberColor.a * 0.85
		render.DrawSprite(emberPos, size * 2.2, size * 2.2, emberColor)
		render.DrawSprite(emberPos, size, size, emberCoreColor)
	end
end
