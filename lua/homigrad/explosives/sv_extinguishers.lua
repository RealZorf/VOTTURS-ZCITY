-- Based on "Explosive Fire Extinguishers" by neznakomii
util.AddNetworkString("hg_extinguisher_explode")
util.AddNetworkString("hg_extinguisher_leak")
util.AddNetworkString("hg_extinguisher_hit")

resource.AddFile("sound/zcitysnd/extinguisher_foam.wav")

local enabled = CreateConVar("hg_extinguisher_explode", "1", FCVAR_ARCHIVE, "Damaged fire extinguishers leak, fly around and explode", 0, 1)
local radiusVar = CreateConVar("hg_extinguisher_radius", "220", FCVAR_ARCHIVE, "Blast radius in units", 50, 800)
local damageVar = CreateConVar("hg_extinguisher_damage", "20", FCVAR_ARCHIVE, "Damage at the center of the blast", 0, 200)
local healthVar = CreateConVar("hg_extinguisher_health", "10", FCVAR_ARCHIVE, "How much damage punctures the tank", 1, 250)
local instantVar = CreateConVar("hg_extinguisher_instant_damage", "80", FCVAR_ARCHIVE, "Damage taken at once that skips the leak and explodes the tank", 1, 1000)
local leakTime = CreateConVar("hg_extinguisher_leak_time", "3", FCVAR_ARCHIVE, "How long a punctured tank leaks before it explodes", 0.5, 4)
local fireTime = CreateConVar("hg_extinguisher_fire_time", "5", FCVAR_ARCHIVE, "How long a tank can be in a fire before it explodes", 0.5, 60)
local smokeTime = CreateConVar("hg_extinguisher_smoke_time", "7.5", FCVAR_ARCHIVE, "How long the powder cloud stays", 1, 20)
local inHands = CreateConVar("hg_extinguisher_in_hands", "1", FCVAR_ARCHIVE, "Extinguishers can be punctured while someone is holding them", 0, 1)
local putOutFires = CreateConVar("hg_extinguisher_put_out_fires", "1", FCVAR_ARCHIVE, "The blast puts out fires", 0, 1)

-- Props and dropped extinguishers, not ones someone is carrying
local function isExtinguisher(ent)
	local class = ent:GetClass()
	if class == "weapon_hg_extinguisher" then return not IsValid(ent:GetOwner()) end

	return string.StartsWith(class, "prop_") and string.find(string.lower(ent:GetModel() or ""), "extinguish", 1, true) ~= nil
end

local function getTankPos(ent)
	local holder = ent:GetOwner()
	if not ent:IsWeapon() or not IsValid(holder) then return ent:WorldSpaceCenter() end

	local char = hg.GetCurrentCharacter(holder)
	local bone = char:LookupBone("ValveBiped.Bip01_R_Hand")
	if not bone then return holder:WorldSpaceCenter() end

	local pos, ang = char:GetBonePosition(bone)
	return pos + ang:Forward() * 3 - ang:Up() * 5
end

local leak

local function blast(ent, attacker)
	local pos, radius = getTankPos(ent), radiusVar:GetFloat()
	local holder = ent:IsWeapon() and ent:GetOwner()
	if not IsValid(attacker) then attacker = game.GetWorld() end

	sound.Play("weapons/explode" .. math.random(3, 5) .. ".wav", pos, 110)

	net.Start("hg_extinguisher_explode")
		net.WriteVector(pos)
		net.WriteFloat(radius)
		net.WriteFloat(smokeTime:GetFloat())
	net.SendPVS(pos)

	-- same as a baseball bat
	ent.Penetration = 3
	ent.MaxPenLen = 2

	for _, enta in ipairs(ents.FindInSphere(pos, radius)) do
		if not IsValid(enta) or enta == ent or enta.HasExploded then continue end

		if putOutFires:GetBool() then
			if enta:GetClass() == "vfire" or enta:GetClass() == "vfire_ball" then
				enta:Remove()
				continue
			end
			if enta:IsOnFire() then enta:Extinguish() end
		end

		local isPlayer, org = enta:IsPlayer(), enta.organism
		if isPlayer and (not enta:Alive() or IsValid(enta.FakeRagdoll)) then continue end -- their ragdoll gets hit instead
		if not isPlayer and not org and not IsValid(enta:GetPhysicsObject()) then continue end

		local entPos = enta:WorldSpaceCenter()
		local tr = util.TraceLine({start = pos, endpos = entPos, mask = MASK_SOLID_BRUSHONLY})
		if tr.Hit and not tr.StartSolid and tr.Entity ~= enta then continue end

		local dir = entPos - pos
		local dist = dir:Length()
		local frac = math.max(1 - dist / radius, 0.05)
		dir:Normalize()

		if isPlayer then
			enta:SetVelocity(dir * frac * 260 + Vector(0, 0, frac * 110))
		else
			hg.BlastPush(enta, dir * frac * 18000 + Vector(0, 0, frac * 6500))
		end

		if isExtinguisher(enta) then
			if frac > 0.28 then leak(enta, attacker) end
			continue
		end

		-- Blast damage tears people apart up close, so anything with a body gets blunt damage
		local dmg = DamageInfo()
		dmg:SetDamage(damageVar:GetFloat() * frac)
		dmg:SetDamageType(org and DMG_CLUB or DMG_BLAST)
		dmg:SetAttacker(attacker)
		dmg:SetInflictor(ent)
		dmg:SetDamageForce(dir * frac * 1000)
		dmg:SetDamagePosition(entPos - dir * math.min(dist, 30))
		enta:TakeDamageInfo(dmg)

		local ply = org and org.owner
		if not IsValid(ply) or not ply:IsPlayer() then continue end

		hg.ExplosionDisorientation(enta, 4.5 * frac, 5.5 * frac)
		if ply == holder then hg.RunZManipAnim(ply, "shieldexplosion") end

		if not org.holdingbreath then
			org.o2[1] = math.max(0, org.o2[1] - 12 * frac)
			org.is_sprayed_at = true
		end
	end

	if IsValid(holder) and holder:IsPlayer() and holder:Alive() and holder:GetActiveWeapon() == ent then holder:SelectWeapon("weapon_hands_sh") end
	if not ent.removed then SafeRemoveEntity(ent) end -- an IED inside removes it once it's done
end

local function explode(ent, attacker)
	if not IsValid(ent) or ent.HasExploded then return end
	ent.HasExploded = true

	-- next tick, this can be called in the middle of a damage hook
	timer.Simple(0, function()
		if IsValid(ent) then blast(ent, attacker) end
	end)
end

function leak(ent, attacker)
	if ent.TankLeaking or ent.HasExploded then return end
	ent.TankLeaking = true

	-- The gas shoots out of one end, so the tank flies along its longest side
	local size = ent:OBBMaxs() - ent:OBBMins()
	local axis = size.x > size.y and size.x > size.z and Vector(1, 0, 0) or size.y > size.z and Vector(0, 1, 0) or Vector(0, 0, 1)
	local time = leakTime:GetFloat()

	net.Start("hg_extinguisher_leak")
		net.WriteEntity(ent)
		net.WriteFloat(time)
		net.WriteVector(axis)
	net.SendPAS(getTankPos(ent))

	timer.Create("ExtinguisherLeak" .. ent:EntIndex(), 0.05, math.ceil(time / 0.05), function()
		local phys = IsValid(ent) and ent:GetPhysicsObject()
		if not IsValid(phys) or ent:GetMoveType() ~= MOVETYPE_VPHYSICS then return end -- in someone's hands or fixed in place

		phys:EnableMotion(true)
		phys:Wake()
		phys:AddAngleVelocity(VectorRand() * 90)

		-- Mostly sideways, pushing it up would cancel gravity and make it float
		local vel = phys:GetVelocity()
		local push = vel:Length() < 450 and (ent:LocalToWorld(axis) - ent:GetPos()) * 60 or Vector()
		push.z = push.z * 0.3 - 10
		if vel.z < 100 and util.QuickTrace(ent:WorldSpaceCenter(), Vector(0, 0, -20), ent).Hit then push.z = math.Rand(180, 320) end
		phys:AddVelocity(push)
	end)

	timer.Simple(time, function() explode(ent, attacker) end)
end

local function damageTank(ent, damage, attacker, isBlast)
	-- all pellets of a shotgun blast land at the same time
	local time = CurTime()
	ent.TankHitDamage = (ent.TankHitTime == time and ent.TankHitDamage or 0) + damage
	ent.TankHitTime = time
	ent.TankDamage = (ent.TankDamage or 0) + damage

	local health = healthVar:GetFloat()
	if isBlast and damage >= health or ent.TankHitDamage >= instantVar:GetFloat() then
		explode(ent, attacker)
	elseif ent.TankDamage >= health then
		leak(ent, attacker)
	end
end

local function hitEffect(pos, dir)
	net.Start("hg_extinguisher_hit", true)
		net.WriteVector(pos)
		net.WriteNormal(dir)
	net.SendPVS(pos)
end

hook.Add("EntityTakeDamage", "ExtinguisherDamage", function(ent, dmgInfo)
	-- bullets are counted in PostEntityFireBullets and fire in the ExtinguisherFire timer
	if dmgInfo:IsDamageType(DMG_CRUSH + DMG_BULLET + DMG_BUCKSHOT + DMG_BURN + DMG_SLOWBURN) or not isExtinguisher(ent) or not enabled:GetBool() then return end

	damageTank(ent, dmgInfo:GetDamage(), dmgInfo:GetAttacker(), dmgInfo:IsExplosionDamage())
end)

-- Blasts that hurt whoever is holding an extinguisher, called from homigrad-damage
function hg.DamageHeldExtinguisher(holder, dmgInfo)
	if not dmgInfo:IsExplosionDamage() then return end

	local wep = IsValid(holder) and holder:IsPlayer() and holder:GetActiveWeapon()
	if IsValid(wep) and wep:GetClass() == "weapon_hg_extinguisher" and enabled:GetBool() and inHands:GetBool() then
		damageTank(wep, dmgInfo:GetDamage(), dmgInfo:GetAttacker(), true)
	end
end

local extinguishers = {}

hook.Add("OnEntityCreated", "ExtinguisherTrack", function(ent)
	local isWeapon = ent:GetClass() == "weapon_hg_extinguisher"
	if not isWeapon and not string.StartsWith(ent:GetClass(), "prop_") then return end

	-- props don't have a model yet
	timer.Simple(0, function()
		if not IsValid(ent) or not isWeapon and not isExtinguisher(ent) then return end

		extinguishers[ent] = true
		if isWeapon then ent:SetSaveValue("m_takedamage", 1) end -- weapons ignore blasts otherwise
	end)
end)

hook.Add("EntityRemoved", "ExtinguisherTrack", function(ent)
	extinguishers[ent] = nil
end)

-- Lying around or in someone's hands, but not put away
local function isExposed(ent)
	local holder = ent:IsWeapon() and ent:GetOwner()
	return not IsValid(holder) or inHands:GetBool() and holder:GetActiveWeapon() == ent
end

local function findFire(pos, fires)
	for _, fire in ipairs(fires) do
		local firePos = fire:GetPos() + fire:GetForward() * 5
		if firePos:Distance(pos) > math.max((vFireBaseRadius(fire:GetFireState()) or 0) * 0.4, 32) then continue end
		if not util.TraceLine({start = pos, endpos = firePos, mask = MASK_SOLID_BRUSHONLY}).Hit then return fire end
	end
end

timer.Create("ExtinguisherFire", 0.5, 0, function()
	if not next(extinguishers) or not enabled:GetBool() then return end

	local fires = ents.FindByClass("vfire")
	for ent in pairs(extinguishers) do
		local fire = fires[1] and isExposed(ent) and findFire(getTankPos(ent), fires)
		ent.TankFireTime = math.max((ent.TankFireTime or 0) + (fire and 0.5 or -0.5), 0) -- cools down again outside of the fire
		if fire and ent.TankFireTime >= fireTime:GetFloat() then explode(ent, fire:GetOwner()) end
	end
end)

-- Bullets can miss dropped weapons or hit the body instead of the tank, so check their path
hook.Add("PostEntityFireBullets", "ExtinguisherDamage", function(ent, bullet)
	if not next(extinguishers) or not enabled:GetBool() then return end

	-- plain numbers, this runs for every pellet and piece of shrapnel
	local trace = bullet.Trace
	local sx, sy, sz = trace.StartPos:Unpack()
	local px, py, pz = trace.HitPos:Unpack()
	px, py, pz = px - sx, py - sy, pz - sz
	local lenSqr = math.max(px * px + py * py + pz * pz, 1)
	local attacker = IsValid(bullet.Attacker) and bullet.Attacker or ent

	for tank in pairs(extinguishers) do
		if tank.HasExploded or not isExposed(tank) or tank:GetOwner() == attacker then continue end

		local x, y, z = getTankPos(tank):Unpack()
		x, y, z = x - sx, y - sy, z - sz
		local frac = math.min((x * px + y * py + z * pz) / lenSqr, 1)
		if frac <= 0 or frac == 1 and trace.HitWorld then continue end -- it's behind the bullet or behind a wall

		x, y, z = x - px * frac, y - py * frac, z - pz * frac
		if x * x + y * y + z * z > 144 and trace.Entity ~= tank then continue end

		local pos = LerpVector(frac, trace.StartPos, trace.HitPos)
		if not IsValid(tank:GetOwner()) then pos = tank:NearestPoint(pos) end
		hitEffect(pos, -trace.Normal)
		damageTank(tank, math.max(bullet.Damage or 0, 10), attacker)
	end
end)
