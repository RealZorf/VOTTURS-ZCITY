if SERVER then
	util.AddNetworkString("hg_explosion_particle")
	hg.ParticleEffect = hg.ParticleEffect or ParticleEffect

	function ParticleEffect(name, pos, ang, ...)
		if ... or not string.find(name, "splode", 1, true) then return hg.ParticleEffect(name, pos, ang, ...) end

		net.Start("hg_explosion_particle")
			net.WriteString(name)
			net.WriteVector(pos)
			net.WriteAngle(ang)
		net.SendPAS(pos)
	end

	return
end

local lite = CreateClientConVar("hg_lite_particles", "0", true, false, "Use cheaper explosions, muzzle flashes, bullet hits, tracers and blood mist", 0, 1)
hg.ConVars.lite_particles = lite
hg.fullEffects = hg.fullEffects or {}

function hg.ExplosionParticle(name, pos, ang)
	if not lite:GetBool() then
		ParticleEffect(name, pos, ang)
		return
	end

	local boom = EffectData()
	boom:SetOrigin(pos)
	boom:SetMagnitude(1)
	boom:SetScale(1)
	boom:SetFlags(4)
	util.Effect("Explosion", boom)
end

net.Receive("hg_explosion_particle", function()
	hg.ExplosionParticle(net.ReadString(), net.ReadVector(), net.ReadAngle())
end)

local liteEffects = {
	eff_jack_genericboom = function(self, data)
		if self:WaterLevel() < 3 then
			hg.ExplosionParticle(nil, data:GetOrigin())
			return
		end

		local splash = EffectData()
		splash:SetOrigin(data:GetOrigin())
		splash:SetNormal(vector_up)
		splash:SetScale(100)
		util.Effect("WaterSplash", splash)
	end,

	eff_jack_hmcd_shrapnel = function(self, data)
		if self:WaterLevel() == 3 then return end

		local pos = data:GetOrigin()
		local sparks = EffectData()
		sparks:SetOrigin(pos)
		sparks:SetNormal(vector_up)
		sparks:SetMagnitude(1)
		sparks:SetScale(2)
		sparks:SetRadius(2)
		util.Effect("Sparks", sparks)

		for i = 1, 6 do
			local tr = util.QuickTrace(pos, VectorRand() * 400)
			if tr.Hit then util.Decal("ExplosiveGunshot", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal) end
		end
	end,

	eff_bulletdrop = function(_, data)
		local spark = EffectData()
		spark:SetOrigin(data:GetOrigin())
		spark:SetNormal(data:GetStart())
		util.Effect("MetalSpark", spark)
	end,

	eff_tracer = function(_, data)
		local tracer = EffectData()
		tracer:SetStart(data:GetStart())
		tracer:SetOrigin(data:GetOrigin())
		tracer:SetScale(10000)
		util.Effect("Tracer", tracer)
	end
}

for _, material in ipairs({"alienflesh", "antlion", "concrete", "dirt", "flesh", "glass", "grass", "metal", "sand", "snow", "wood"}) do
	liteEffects["zippy_impact_" .. material] = function() end
end

local function apply()
	local on = lite:GetBool()
	RunConsoleCommand("cl_new_impact_effects", on and "0" or "1")

	for name, init in pairs(liteEffects) do
		hg.fullEffects[name] = hg.fullEffects[name] or effects.Create(name)
		effects.Register(on and {Init = init, Think = function() return false end, Render = function() end} or hg.fullEffects[name], name)
	end
end

cvars.AddChangeCallback("hg_lite_particles", apply, "hg_lite_particles")
hook.Add("InitPostEntity", "hg_lite_particles", function()
	if lite:GetBool() then apply() end
end)
