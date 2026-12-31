local matGlow = Material("sprites/light_glow02_add")
local matSpark = Material("effects/laser_tracer")
local matSmoke = Material("particle/particle_smokegrenade")
local matFire = Material("particle/fire")
local flashColor = Color(255, 80, 90)
local glowColor = Color(255, 42, 42)
local emberColor = Color(255, 185, 170)
local smokeColor = Color(120, 40, 40)

function EFFECT:Init(data)
	self.Pos = data:GetOrigin()
	self.Normal = data:GetNormal()
	self.SpawnTime = CurTime()
	self.Rays = {}
	self.Smoke = {}

	local basis = self.Normal:Angle()
	local right, up = basis:Right(), basis:Up()

	for i = 1, 18 do
		local dir = self.Normal * math.Rand(0.45, 1.15) + right * math.Rand(-1.35, 1.35) + up * math.Rand(-1.35, 1.35)
		dir:Normalize()
		self.Rays[i] = {dir * math.Rand(45, 138), math.Rand(5.6, 12)}
	end

	for i = 1, 6 do
		self.Smoke[i] = {
			self.Pos + VectorRand() * math.Rand(3.2, 12.8),
			VectorRand() * 5.4 + self.Normal * math.Rand(4.5, 11.7),
			math.Rand(29, 54)
		}
	end

	self:SetRenderBoundsWS(self.Pos, self.Pos, Vector(180, 180, 180))
end

function EFFECT:Think()
	return CurTime() - self.SpawnTime < 0.52
end

function EFFECT:Render()
	local frac = math.min((CurTime() - self.SpawnTime) / 0.52, 1)
	local inv = 1 - frac
	local size = 125 - 90 * frac
	local pos, normal = self.Pos, self.Normal

	flashColor.a = 220 * inv
	glowColor.a = 255 * inv
	emberColor.a = 200 * inv
	smokeColor.a = 80 * inv

	render.SetMaterial(matGlow)
	render.DrawSprite(pos, size * 1.15, size * 1.15, flashColor)
	render.DrawSprite(pos + normal * 1.5, size * 0.7, size * 0.7, glowColor)
	render.DrawSprite(pos, size * 0.3, size * 0.3, emberColor)

	render.SetMaterial(matFire)
	render.DrawSprite(pos + normal * 2, size * 0.78, size * 0.78, glowColor)
	render.DrawSprite(pos + normal * 4, size * 0.33, size * 0.33, emberColor)

	render.SetMaterial(matSpark)
	for _, ray in ipairs(self.Rays) do
		render.DrawBeam(pos, pos + ray[1] * (0.18 + frac * 1.1), ray[2] * inv, 0, 1, flashColor)
	end

	render.SetMaterial(matSmoke)
	for _, puff in ipairs(self.Smoke) do
		local puffSize = puff[3] * (0.8 + frac * 1.4)
		render.DrawSprite(puff[1] + puff[2] * frac, puffSize, puffSize, smokeColor)
	end
end
