if SERVER then AddCSLuaFile() end
ENT.Base = "ent_hg_smokenade"
ENT.Model = "models/weapons/comradebear/ww2/w_rdg1.mdl"
ENT.timeToBoom = 1.5
ENT.BurnTime = 60
ENT.BurnSound = "weapons/m18/m18_burn_loop.wav"

if SERVER then
	function ENT:Initialize()
		self.BaseClass.Initialize(self)
		self:GetPhysicsObject():SetBuoyancyRatio(14)
	end
end
