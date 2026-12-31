SWEP.Base = "homigrad_base"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.PrintName = "Flare Gun"
SWEP.Author = "Pat"
SWEP.Instructions = "Single-shot flare pistol. Direct hits burn and knock the target down, with a small chance to set them on fire. Shots into the sky burst into a bright flare."
SWEP.Category = "ZCity Other"
SWEP.Slot = 2
SWEP.SlotPos = 11
SWEP.ViewModel = ""
SWEP.WorldModel = "models/weapons/w_sinabackstabber.mdl"
SWEP.WorldModelFake = "models/weapons/c_sinabackstabber.mdl"

SWEP.FakePos = Vector(-21.5, 3.2, 5.2)
SWEP.FakeAng = Angle(0, 0, 0)
SWEP.DropPos = Vector(27.1, -4.9, 4.8)
SWEP.DropAng = Angle(0, 180, 0)
SWEP.AttachmentPos = Vector(0, 0, 0)
SWEP.AttachmentAng = Angle(0, 0, 0)
SWEP.FakeAttachment = "muzzle"
SWEP.UseCustomWorldModel = true
SWEP.WorldPos = Vector(0, 0, 0)
SWEP.WorldAng = Angle(0, 0, 0)

SWEP.WepSelectIcon2 = Material("vgui/flaregun_homigrad.png")
SWEP.IconOverride = "entities/zcity/flaregun_homigrad.png"

SWEP.AnimList = {
	["idle"] = "idle01",
}

SWEP.ScrappersSlot = "Secondary"
SWEP.weaponInvCategory = 4
SWEP.weight = 1
SWEP.NoMuzzleEffects = true
SWEP.NoWINCHESTERFIRE = true
SWEP.shouldntDrawHolstered = true
SWEP.holsteredBone = "ValveBiped.Bip01_R_Thigh"
SWEP.holsteredPos = Vector(0, 0, 0)
SWEP.holsteredAng = Angle(-5, -5, 90)

SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Primary.Damage = 7
SWEP.Primary.Force = 4
SWEP.Primary.Wait = 1
SWEP.Primary.Sound = {"weapons/flaregunbackstabber.wav", 75, 100, 100}
SWEP.Primary.SoundFP = SWEP.Primary.Sound
SWEP.Penetration = 2

SWEP.DeploySnd = {"homigrad/weapons/draw_pistol.mp3", 55, 100, 110}
SWEP.HolsterSnd = {"homigrad/weapons/holster_pistol.mp3", 55, 100, 110}
SWEP.HoldType = "revolver"
SWEP.ZoomPos = Vector(2, -3.55, 2)
SWEP.RHandPos = Vector(-5, -1.5, 2)
SWEP.LHandPos = false
SWEP.RHPos = Vector(12, -5, 4.5)
SWEP.LHPos = false
SWEP.LocalMuzzlePos = Vector(8, 4.7, 3)
SWEP.LocalMuzzleAng = Angle(0, 18, -90)
SWEP.AnimShootMul = 0.5
SWEP.addSprayMul = 0.5

function SWEP:PlaySndDist() end
function SWEP:Reload() end

function SWEP:ShouldDropOnDie()
	return self:Clip1() > 0
end

function SWEP:CanBePickedUpByNPCs()
	return false
end

function SWEP:PrimaryShoot()
	self:EmitShoot()
	self:PrimarySpread()
	self:TakePrimaryAmmo(1)
	self:PlayAnim("fire", 1, false, nil, false, true)

	if CLIENT then return end

	self:SetNWInt("Clip1", 0)

	local owner = self:GetOwner()

	timer.Simple(0.15, function()
		if not IsValid(self) then return end

		if IsValid(owner) and owner:GetActiveWeapon() == self then
			owner:SelectWeapon("weapon_hands_sh")
		end

		self:Remove()
	end)

	local aim = owner:GetAimVector()
	local start = owner:GetShootPos() + aim:Angle():Right() * 2 + aim * 10
	local trace = {
		start = start,
		mins = Vector(-3, -3, -3),
		maxs = Vector(3, 3, 3),
		filter = hg.AddOwnCharacterEntitiesToFilter({self, owner:InVehicle() and owner:GetVehicle() or nil}, owner),
		mask = MASK_SHOT
	}
	local flight = 0
	local tr

	owner:LagCompensation(true)
	repeat
		flight = flight + 0.025
		trace.endpos = start + aim * 2200 * flight - Vector(0, 0, 350 * flight * flight)
		tr = util.TraceHull(trace)
		trace.start = tr.HitPos
	until tr.Hit or flight >= 6
	owner:LagCompensation(false)

	flight = math.max(flight - 0.025 * (1 - tr.Fraction), 0.05)

	local effect = EffectData()
	effect:SetStart(start)
	effect:SetOrigin(tr.HitPos)
	effect:SetScale(flight)
	util.Effect("pat_flare_tracer", effect, true, true)

	if not tr.Hit then return end

	timer.Simple(flight, function()
		local effect = EffectData()
		effect:SetOrigin(tr.HitPos)
		effect:SetNormal(tr.HitNormal)
		util.Effect(tr.HitSky and "pat_flare_airburst" or "pat_flare_impact", effect, true, true)
	end)

	for _, path in ipairs(hg.gasolinePath) do
		if path[2] ~= false or path[1]:DistToSqr(tr.HitPos) > 900 then continue end
		path[2] = CurTime()
		path[3] = owner
	end

	local ent = tr.Entity
	if not IsValid(ent) then return end

	if ent.OnMatches then ent:OnMatches() end

	local drum = hg.drums[ent:EntIndex()]
	if drum then
		for _, point in ipairs(drum.high_point) do
			if ent:LocalToWorld(point[1]):DistToSqr(tr.HitPos) >= 25 then continue end

			local explosive = hg.expItems[ent:GetModel()]
			ent.owner = owner
			hg.PropExplosion(ent, explosive.ExpType, (ent.Volume or explosive.Force) * 2, ent:GetPhysicsObject():GetMass())
			return
		end
	end

	local ply = ent:IsPlayer() and ent or hg.RagdollOwner(ent)

	local dmginfo = DamageInfo()
	dmginfo:SetAttacker(owner)
	dmginfo:SetInflictor(self)
	dmginfo:SetDamage(ply and 24 or self.Primary.Damage)
	dmginfo:SetDamageType(DMG_BURN + DMG_DIRECT)
	dmginfo:SetDamagePosition(tr.HitPos)
	dmginfo:SetDamageForce(aim * 160)
	ent:TakeDamageInfo(dmginfo)

	if not ply or not ply:Alive() then return end

	ply:SetLocalVelocity(Vector(0, 0, ply:GetVelocity().z))
	hg.LightStunPlayer(ply, 1.5)

	if math.random(100) > 15 then return end

	timer.Simple(0.1, function()
		if not IsValid(ply) or not ply:Alive() then return end

		local fire = CreateVFire(hg.GetCurrentCharacter(ply), tr.HitPos, tr.HitNormal, 50, owner)
		if IsValid(fire) then fire:SetOwner(owner) end
	end)
end
