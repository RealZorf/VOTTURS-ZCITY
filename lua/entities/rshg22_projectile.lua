if SERVER then AddCSLuaFile() end
ENT.Base = "rpg_projectile"
ENT.PrintName = "RShG-2 Rocket"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.Model = "models/weapons/arc9/darsu_eft/rshg2_rocket.mdl"
ENT.Speed = 600
ENT.TruhstTime = 0.2
ENT.Fragmentation = 500
ENT.BlastDamage = 210
ENT.BlastDis = 8
ENT.SafetyDistance = 8 * 52.49
ENT.LoopSound = false
ENT.TrailEffect = false
ENT.AmmoCount = 0

if SERVER then
	function ENT:Detonate()
		if self.Exploded or self.Removed then return end

		local pos = self:WorldSpaceCenter()
		local radius = self.BlastDis * 1.5 / 0.01905

		for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
			local owner = ent.organism and ent.organism.owner
			if not IsValid(owner) then continue end

			local tr = hg.ExplosionTrace(pos, ent:IsPlayer() and ent:WorldSpaceCenter() or ent:GetPos(), {self})
			if tr.Entity != ent and tr.MatType != MAT_GLASS and owner:IsPlayer() then
				local frac = math.Clamp(1 - ent:GetPos():Distance(pos) / radius, 0.1, 1)
				hg.ExplosionDisorientation(ent, 5 * frac, 6 * frac)
				hg.RunZManipAnim(owner, "shieldexplosion")
			end

			owner:TakeDamage(70)
		end

		baseclass.Get("rpg_projectile").Detonate(self)
	end
end
