local matBeam = Material("effects/laser_tracer")
local matGlow = Material("sprites/light_glow02_add")
local matFire = Material("particle/fire")
local flareColor = Color(255, 100, 28)
local coreColor = Color(255, 225, 160)

local function flarePos(self, time)
	local pos = self.Start + self.Velocity * time
	pos.z = pos.z - 350 * time * time

	return pos
end

function EFFECT:Init(data)
	local endPos = data:GetOrigin()

	self.Start = data:GetStart()
	self.Duration = data:GetScale()
	self.SpawnTime = CurTime()
	self.Velocity = (endPos - self.Start) / self.Duration
	self.Velocity.z = self.Velocity.z + 350 * self.Duration

	local mins, maxs = Vector(self.Start), Vector(endPos)
	OrderVectors(mins, maxs)
	maxs.z = math.max(maxs.z, self.Start.z + math.max(self.Velocity.z, 0) ^ 2 / 1400)
	self:SetRenderBoundsWS(mins, maxs, Vector(160, 160, 160))
end

function EFFECT:Think()
	local lived = CurTime() - self.SpawnTime
	if lived >= self.Duration then return false end

	if not hg.ConVars.potatopc:GetBool() then
		local dlight = DynamicLight(self:EntIndex())
		if dlight then
			dlight.pos = flarePos(self, lived)
			dlight.r = 255
			dlight.g = 125
			dlight.b = 40
			dlight.brightness = 11.5
			dlight.Decay = 1700
			dlight.Size = 460
			dlight.DieTime = CurTime() + 0.06
		end
	end

	return true
end

function EFFECT:Render()
	local lived = math.min(CurTime() - self.SpawnTime, self.Duration)
	local pos

	render.SetMaterial(matBeam)
	render.StartBeam(10)
	for i = 1, 10 do
		pos = flarePos(self, math.max(lived - (10 - i) * 0.022, 0))
		render.AddBeam(pos, 25 + 5.5 * i, i / 10, flareColor)
	end
	render.EndBeam()

	local size = 235 - 75 * lived / self.Duration

	render.SetMaterial(matFire)
	render.DrawSprite(pos, size, size, flareColor)
	render.DrawSprite(pos + VectorRand() * 2, size * 0.45, size * 0.45, flareColor)

	render.SetMaterial(matGlow)
	render.DrawSprite(pos, size * 1.1, size * 1.1, flareColor)
	render.DrawSprite(pos, size * 0.42, size * 0.42, coreColor)
end
