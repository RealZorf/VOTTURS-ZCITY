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

		local damaged = {}

		for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
			local owner = ent.organism and ent.organism.owner
			if not IsValid(owner) then continue end

			local tr = hg.ExplosionTrace(pos, ent:WorldSpaceCenter(), {self})
			local visible = tr.Entity == ent or not tr.Hit or tr.MatType == MAT_GLASS
			if not visible then continue end

			if owner:IsPlayer() then
				local frac = math.Clamp(1 - ent:GetPos():Distance(pos) / radius, 0.1, 1)
				hg.ExplosionDisorientation(ent, 5 * frac, 6 * frac)
				hg.RunZManipAnim(owner, "shieldexplosion")
			end

			if damaged[owner] then continue end
			damaged[owner] = true

			local dmg = DamageInfo()
			dmg:SetDamage(70)
			dmg:SetDamageType(DMG_BLAST)
			dmg:SetAttacker(IsValid(self:GetOwner()) and self:GetOwner() or self)
			dmg:SetInflictor(self)
			dmg:SetDamagePosition(pos)
			owner:TakeDamageInfo(dmg)
		end

		baseclass.Get("rpg_projectile").Detonate(self)
	end
end
