if SERVER then
	AddCSLuaFile()
	resource.AddFile("models/w_nail.mdl")
	resource.AddFile("models/w_nail.vvd")
	resource.AddFile("models/w_nail.dx80.vtx")
	resource.AddFile("models/w_nail.dx90.vtx")
	resource.AddFile("models/w_nail.sw.vtx")
	resource.AddFile("materials/models/weapons/nail/nail.vtf")
	resource.AddFile("materials/models/weapons/nail/nail.vmt")
end
SWEP.Base = "weapon_melee"
SWEP.CanHeavyAttack = true
SWEP.HeavyAttackMaxChargeTime = 1.5
SWEP.HeavyAttackStamina = 22
SWEP.HeavyAttackDamageMul = 2
SWEP.HeavyAttackWaitTime = 1.4
SWEP.HeavyAttackAnimTimeBegin = 0.7
SWEP.HeavyAttackRads = 80
SWEP.HeavyAttackSwingAng = -65
SWEP.HeavyAttackTimeLength = 0.16
SWEP.HeavyAttackDelay = 0.15
SWEP.HeavyAttackAnimTimeEnd = 1.4
SWEP.PrintName = "Hammer"
SWEP.Instructions = "A regular household hammer, which has a blunt and a sharp side. Use it to block off paths or restrict someone from moving.\n\nLMB to attack.\nR + LMB to change attack mode.\nRMB to block.\nRMB + LMB to nail or throw.\nE+LMB to charge up a heavy attack."
SWEP.Category = "Weapons - Melee"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Ammo = "Nails"
if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/wep_jack_hmcd_hammer")
	SWEP.IconOverride = "entities/zcity/weapon_hammer.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.SuicidePos = Vector(-12, -4, -8)
SWEP.SuicideAng = Angle(-0, 30, -50)
SWEP.SuicideCutVec = Vector(-2, -6, 2)
SWEP.SuicideCutAng = Angle(10, 0, 0)
SWEP.SuicideTime = 0.5
SWEP.SuicideSound = "player/flesh/flesh_bullet_impact_03.wav"
SWEP.CanSuicide = true
SWEP.SuicideNoLH = true
SWEP.WorldModel = "models/weapons/w_jjife_t.mdl"
SWEP.WorldModelReal = "models/weapons/tfa_nmrih/v_me_hatchet.mdl"
SWEP.WorldModelExchange = "models/weapons/w_jjife_t.mdl"
SWEP.DontChangeDropped = false
SWEP.ViewModel = ""
SWEP.HoldType = "melee"
SWEP.HoldPos = Vector(-15, 2, -4)
SWEP.HoldAng = Angle(-15, 0, 0)
SWEP.AttackTime = 0.45
SWEP.AnimTime1 = 1.57
SWEP.WaitTime1 = 1.15
SWEP.AttackLen1 = 45
SWEP.ViewPunch1 = Angle(1, 1, 0)
SWEP.Attack2Time = 0.45
SWEP.AnimTime2 = 1.57
SWEP.WaitTime2 = 1.25
SWEP.AttackLen2 = 40
SWEP.basebone = 94
SWEP.weaponPos = Vector(-1.23, 3.84, -4.86)
SWEP.weaponAng = Angle(-33.1, -78.8, 10.5)
SWEP.AnimList = {
	["idle"] = "Idle",
	["deploy"] = "Draw",
	["attack"] = "Attack_Quick",
	["attack2"] = "Attack_Quick",
}

SWEP.setlh = false
SWEP.setrh = true
SWEP.TwoHanded = false
SWEP.AttackHit = "Concrete.ImpactHard"
SWEP.Attack2Hit = "Concrete.ImpactHard"
SWEP.AttackHitFlesh = "Flesh.ImpactHard"
SWEP.Attack2HitFlesh = "Flesh.ImpactHard"
SWEP.DeploySnd = "physics/metal/metal_solid_impact_soft1.wav"
SWEP.HitFleshExtra = {
    "shovelcrowbarshared/shovelhit1.ogg",
    "shovelcrowbarshared/shovelhit2.ogg",
}
SWEP.HitFleshExtraPitch = 125
SWEP.SwingSound = "baseballbat/swing.ogg"
SWEP.SwingSoundPitch = {145, 155}
SWEP.AttackTimeLength = 0.15
SWEP.Attack2TimeLength = 0.1
SWEP.AttackRads = 55
SWEP.AttackRads2 = 65
SWEP.SwingAng = -90
SWEP.SwingAng2 = 0
SWEP.UnNailables = {MAT_METAL, MAT_SAND, MAT_SLOSH, MAT_GLASS}
game.AddDecal("hmcd_jackanail", "decals/mat_jack_hmcd_nailhead")

local hammerDoorClasses = {
	["prop_door"] = true,
	["prop_door_rotating"] = true,
	["func_door"] = true,
	["func_door_rotating"] = true
}

local function IsHammerDoor(ent)
	return IsValid(ent) and hammerDoorClasses[ent:GetClass()] == true
end

function hgCheckBindObjects(ent1)
	if not ent1.Nails then return end
	return (ent1.Nails and ent1.Nails[0] and #ent1.Nails[0]) or 0
end

function SWEP:CanPrimaryAttack()
	return not hg.KeyDown(self:GetOwner(), IN_RELOAD)
end

SWEP.BlockTier = 2
SWEP.MeleeMaterial = "wood"
SWEP.BlockImpactSound = "physics/wood/wood_plank_impact_hard1.wav"

SWEP.DamageType = DMG_CLUB
SWEP.PenetrationPrimary = 2
SWEP.MaxPenLen = 1
SWEP.PainMultiplier = 1.65
SWEP.PenetrationSizePrimary = 1
SWEP.StaminaPrimary = 25
local facePos, faceAng = Vector(-1.23, 3.84, -4.86), Angle(-33.1, -78.8, 10.5)
local clawPos, clawAng = Vector(0.8, -3.86, -4.63), Angle(-29.4, 111, -8.2)
function SWEP:ThinkAdd()
	local ply = self:GetOwner()
	if SERVER and ply.suiciding and self:GetNetVar("AttackMode", 1) ~= 1 then
		self:SetNetVar("AttackMode", 1)
	end

	if self:GetNetVar("AttackMode", 1) == 1 then
		self.DamagePrimary = 13
		self.DamageType = DMG_CLUB
		self.weaponPos = facePos
		self.weaponAng = faceAng
		self.PenetrationPrimary = 2
		self.MaxPenLen = 1
		self.PainMultiplier = 1.15
		self.PenetrationSizePrimary = 1
		self.StaminaPrimary = 25
	else
		self.DamagePrimary = 11
		self.DamageType = DMG_SLASH
		self.weaponPos = clawPos
		self.weaponAng = clawAng
		self.PenetrationPrimary = 4
		self.PainMultiplier = 1
		self.MaxPenLen = 4
		self.PenetrationSizePrimary = 0.5
		self.StaminaPrimary = 25
	end

	if CLIENT then return end
	if IsValid(ply) then
		if hg.KeyDown(ply, IN_ATTACK) and hg.KeyDown(ply, IN_RELOAD) then
			if not self.setmode then
				local int = self:GetNetVar("AttackMode", 1)
				self:SetNetVar("AttackMode", int >= 2 and 1 or (int + 1))
				self.setmode = true
			end
		else
			self.setmode = false
		end
	end
end

local function UpdateNailNetworkState(ent)
	if not SERVER or not IsValid(ent) then return end

	local hasNails = ent.LockedDoorNail == true
	if not hasNails and ent.Nails then
		for _, entry in pairs(ent.Nails) do
			if istable(entry) and (entry[2] or 0) > 0 then
				hasNails = true
				break
			end
		end
	end

	ent:SetNWBool("HasHammerNails", hasNails)
end

local function CreateNailVisual(ent, pos, direction, physicsBone)
	if not SERVER or not IsValid(ent) then return end

	direction = direction:GetNormalized()
	local visualPos = pos + direction * 0.05
	local visualAng = direction:Angle()
	local visual = ents.Create("prop_dynamic")
	if not IsValid(visual) then return end

	visual:SetModel("models/w_nail.mdl")
	visual:SetPos(visualPos)
	visual:SetAngles(visualAng)
	visual:SetKeyValue("solid", "0")
	visual:Spawn()
	visual:SetMoveType(MOVETYPE_NONE)
	visual:SetSolid(SOLID_NONE)
	visual:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	visual:DrawShadow(false)

	local modelBone = ent:IsRagdoll() and ent:TranslatePhysBoneToBone(physicsBone or 0) or -1
	local boneMatrix = modelBone >= 0 and ent:GetBoneMatrix(modelBone)
	if boneMatrix then
		local localPos, localAng = WorldToLocal(visualPos, visualAng, boneMatrix:GetTranslation(), boneMatrix:GetAngles())
		visual:FollowBone(ent, modelBone)
		visual:SetLocalPos(localPos)
		visual:SetLocalAngles(localAng)
	else
		visual:SetParent(ent)
		visual:SetLocalPos(ent:WorldToLocal(visualPos))
		visual:SetLocalAngles(ent:WorldToLocalAngles(visualAng))
	end

	ent:DeleteOnRemove(visual)

	return visual
end

-- Every physical nail is one record, listed in the entry of both nailed sides.
-- entry = {constraint, count, paired constraint, records = {record, ...}}
local function RefreshNailEntry(entry)
	local latest = entry.records[#entry.records]
	entry[1] = latest.constraints[1]
	entry[3] = latest.constraints[2] or latest.constraints[1]
end

local function RemoveNailRecord(record)
	if record.removed then return end
	record.removed = true
	if IsValid(record.visual) then record.visual:Remove() end

	for _, side in ipairs(record.sides) do
		local ent = side.ent
		local nails = (IsValid(ent) or ent == game.GetWorld()) and ent.Nails
		local entry = nails and nails[side.bone]
		if entry and table.RemoveByValue(entry.records, record) then
			entry[2] = entry[2] - 1
			if #entry.records == 0 then
				nails[side.bone] = nil
			else
				RefreshNailEntry(entry)
			end
			UpdateNailNetworkState(ent)
		end
	end

	-- a constraint stays as long as another nail still uses it
	for _, const in ipairs(record.constraints) do
		if IsValid(const) and const.NailRecords then
			const.NailRecords[record] = nil
			if not next(const.NailRecords) then const:Remove() end
		end
	end
end

local function OnNailConstraintRemoved(const)
	for _, record in ipairs(table.GetKeys(const.NailRecords or {})) do
		table.RemoveByValue(record.constraints, const)
		if #record.constraints == 0 then
			RemoveNailRecord(record)
		else
			for _, side in ipairs(record.sides) do
				local ent = side.ent
				local entry = (IsValid(ent) or ent == game.GetWorld()) and ent.Nails and ent.Nails[side.bone]
				if entry then RefreshNailEntry(entry) end
			end
		end
	end
end

local function MakeNailSide(ent, bone, pos)
	local phys = ent:IsRagdoll() and ent:GetPhysicsObjectNum(bone)
	local localPos = pos
	if IsValid(phys) then
		localPos = phys:WorldToLocal(pos)
	elseif not ent:IsWorld() then
		localPos = ent:WorldToLocal(pos)
	end

	return {ent = ent, bone = bone, localPos = localPos}
end

local function NailSidePos(side)
	local ent = side.ent
	if ent == game.GetWorld() then return side.localPos end
	if not IsValid(ent) then return end

	local phys = ent:IsRagdoll() and ent:GetPhysicsObjectNum(side.bone)
	if IsValid(phys) then return phys:LocalToWorld(side.localPos) end

	return ent:LocalToWorld(side.localPos)
end

-- position and record of the nail in this entry which is closest to hitPos
local function ClosestNail(ent, entry, hitPos)
	local bestPos, bestRecord, bestDist
	for _, record in ipairs(entry.records or {}) do
		local pos
		if IsValid(record.visual) then
			pos = record.visual:GetPos()
		else
			for _, side in ipairs(record.sides) do
				if side.ent == ent then pos = NailSidePos(side) break end
			end
		end

		local dist = pos and pos:DistToSqr(hitPos)
		if dist and (not bestDist or dist < bestDist) then
			bestPos, bestRecord, bestDist = pos, record, dist
		end
	end

	return bestPos, bestRecord
end

local function FindPairRecord(entry, ent1, bone1, ent2, bone2)
	for _, record in ipairs(entry and entry.records or {}) do
		local a, b = record.sides[1], record.sides[2]
		if (a.ent == ent1 and a.bone == bone1 and b.ent == ent2 and b.bone == bone2)
			or (a.ent == ent2 and a.bone == bone2 and b.ent == ent1 and b.bone == bone1) then
			return record
		end
	end
end

local function MakeNailConstraint(ent1, ent2, bone1, bone2, localPos)
	return (
		not ent1:IsRagdoll() and not ent2:IsRagdoll()
		and constraint.Ballsocket(ent1, ent2, bone1, bone2, localPos, (500 + 1 * 100) * 5)
	)
	or constraint.Weld(ent1, ent2, bone1, bone2, (500 + 1 * 100) * 15, false, false)
end

local function BindObjects(ent1, pos1, ent2, pos2, bone1, bone2)
	ent1.Nails = ent1.Nails or {}
	ent2.Nails = ent2.Nails or {}

	local entry1, entry2 = ent1.Nails[bone1], ent2.Nails[bone2]
	local constraints = {}
	local function addConstraint(const)
		if IsValid(const) and not table.HasValue(constraints, const) then
			constraints[#constraints + 1] = const
		end
	end

	local existing = FindPairRecord(entry1, ent1, bone1, ent2, bone2)
	if existing then
		for _, const in ipairs(existing.constraints) do
			if IsValid(const) then
				local forceLimit = tonumber(const:GetInternalVariable("forcelimit")) or 3000
				const:SetKeyValue("forcelimit", tostring(forceLimit + 3000))
				addConstraint(const)
			end
		end
	end

	if #constraints == 0 then
		if not entry1 then
			addConstraint(MakeNailConstraint(ent1, ent2, bone1, bone2, ent1:WorldToLocal(pos1)))
		end
		if not entry2 or #constraints == 0 then
			addConstraint(MakeNailConstraint(ent1, ent2, bone1, bone2, ent2:WorldToLocal(pos2)))
		end
	end

	if #constraints == 0 then return end

	local record = {
		constraints = constraints,
		sides = {MakeNailSide(ent1, bone1, pos1), MakeNailSide(ent2, bone2, pos2)}
	}

	for _, const in ipairs(constraints) do
		if not const.NailRecords then
			const.NailRecords = {}
			const:CallOnRemove("removefromtbl", OnNailConstraintRemoved)
		end
		const.NailRecords[record] = true
	end

	local impactState = entry1 and entry1.ImpactState or entry2 and entry2.ImpactState or {}
	local function addToEntry(ent, bone, pos)
		local entry = ent.Nails[bone]
		if not entry then
			entry = {constraints[1], 0, records = {}}
			ent.Nails[bone] = entry
		end

		entry.records[#entry.records + 1] = record
		entry[2] = entry[2] + 1
		entry.NailPos = pos
		entry.ImpactState = impactState
		RefreshNailEntry(entry)
		UpdateNailNetworkState(ent)
	end

	addToEntry(ent1, bone1, pos1)
	addToEntry(ent2, bone2, pos2)

	local countEntry = ent1:IsWorld() and ent2.Nails[bone2] or ent1.Nails[bone1]
	return countEntry and math.ceil(countEntry[2]) or 1, record
end

local function GetNailImpactDamage(dmgInfo)
	local damage = math.max(dmgInfo:GetDamage(), 0)
	if damage < 3 then return 0 end

	if dmgInfo:IsDamageType(DMG_BLAST) then
		return math.min(damage * 1.25, 120)
	elseif dmgInfo:IsDamageType(DMG_CLUB) or dmgInfo:IsDamageType(DMG_SLASH) or dmgInfo:IsDamageType(DMG_CRUSH) or dmgInfo:IsDamageType(DMG_VEHICLE) then
		return math.min(damage, 80)
	elseif dmgInfo:IsBulletDamage() or dmgInfo:IsDamageType(DMG_BUCKSHOT) then
		return math.min(damage * 0.7, 80)
	end

	return 0
end

local function BreakNailEntry(ent, bone, entry)
	if not istable(entry) then return end

	local records = {}
	for i, record in ipairs(entry.records or {}) do
		records[i] = record
	end
	for _, record in ipairs(records) do
		RemoveNailRecord(record)
	end

	UpdateNailNetworkState(ent)
end

local function FindImpactNailEntry(ent, hitPos)
	if not ent.Nails then return end

	local closestBone, closestEntry, closestDistance
	for bone, entry in pairs(ent.Nails) do
		if not istable(entry) or (entry[2] or 0) <= 0 then continue end

		local nailPos = entry.NailPos
		local distance = isvector(hitPos) and isvector(nailPos) and hitPos:DistToSqr(nailPos) or 0
		if not closestEntry or distance < closestDistance then
			closestBone = bone
			closestEntry = entry
			closestDistance = distance
		end
	end

	return closestBone, closestEntry
end

if SERVER then
	hook.Add("PostEntityTakeDamage", "HammerNailsBreakFromDamage", function(ent, dmgInfo, tookDamage)
		if not IsValid(ent) then return end

		local impactDamage = GetNailImpactDamage(dmgInfo)
		if impactDamage <= 0 then return end
		local impactPos = dmgInfo:GetDamagePosition()
		if impactPos == vector_origin then impactPos = ent:WorldSpaceCenter() end

		if ent.LockedDoorNail then
			ent.HammerNailImpactDamage = (ent.HammerNailImpactDamage or 0) + impactDamage
			if ent.HammerNailImpactDamage >= 150 then
				ent.HammerNailImpactDamage = nil
				ent.LockedDoorNail = nil
				if IsValid(ent.LockedDoorNailVisual) then ent.LockedDoorNailVisual:Remove() end
				ent.LockedDoorNailVisual = nil
				if not ent.LockedDoor and not ent.LockedDoorMap then ent:Fire("unlock", "", 0) end
				UpdateNailNetworkState(ent)
				sound.Play("nail_pull.mp3", impactPos, 65, 90)
			end
		end

		local bone, entry = FindImpactNailEntry(ent, impactPos)
		if not entry then return end

		local impactState = entry.ImpactState or entry
		impactState.Damage = (impactState.Damage or 0) + impactDamage
		if impactState.Damage < math.max(entry[2] or 1, 1) * 55 then return end

		BreakNailEntry(ent, bone, entry)
		sound.Play("nail_pull.mp3", impactPos, 65, 90)
	end)
end

if SERVER then
	hook.Add("Should Fake Up", "NailTaped", function(ply)
		if ply and IsValid(ply.FakeRagdoll) then
			local Nails = ply.FakeRagdoll.Nails
			if Nails then
				for i, tbl in pairs(Nails) do
					if tbl[2] > 0 then
						tbl[2] = tbl[2] - 0.05
						if math.random(3) == 1 then
							local phys = ply.FakeRagdoll:GetPhysicsObjectNum(i)
							local dmginfo = DamageInfo()
							dmginfo:SetDamage(15)
							dmginfo:SetAttacker(ply)
							dmginfo:SetInflictor(ply)
							dmginfo:SetDamagePosition(IsValid(phys) and phys:GetPos() or ply.FakeRagdoll:GetPos())
							dmginfo:SetDamageType(DMG_SLASH)
							dmginfo:SetDamageForce(vector_up)
							ply.Penetration = 5
							ply.FakeRagdoll:TakeDamageInfo(dmginfo)
							ply.Penetration = nil
						end

						-- each full point of struggling pulls one nail out of both sides
						while Nails[i] == tbl and tbl[2] <= #tbl.records - 1 + 0.001 do
							RemoveNailRecord(tbl.records[#tbl.records])
							tbl[2] = tbl[2] + 1
						end
					end
				end

				if table.Count(Nails) > 0 then
					ply.fakecd = CurTime() + 1
					return false
				end

				UpdateNailNetworkState(ply.FakeRagdoll)
			end
		end
	end)
end

local vec1, vec2, vec3 = Vector(0, 0, .15), Vector(0, .15, 0), Vector(.15, 0, 0)
function SWEP:SprayDecals()
	local Owner = self:GetOwner()
	local Tr = util.QuickTrace(Owner:GetShootPos(), Owner:GetAimVector() * 70, {Owner})
	if IsValid(Tr.Entity) then
		return CreateNailVisual(Tr.Entity, Tr.HitPos, Tr.HitPos - Owner:EyePos(), Tr.PhysicsBone or 0)
	end

	util.Decal("hmcd_jackanail", Tr.HitPos + Tr.HitNormal, Tr.HitPos - Tr.HitNormal)
end

-- nails carried over by a thrown hammer while it is being picked up again
local thrownAmmoGive

function SWEP:InitAdd()
	if CLIENT then return end
	if thrownAmmoGive ~= nil then
		self.AmmoGive = thrownAmmoGive
		thrownAmmoGive = nil
		return
	end
	self.AmmoGive = self:GetOwner().Profession and self:GetOwner().Profession == "builder" and 4 or 3
end

function SWEP:OwnerChanged()
	if IsValid(self:GetOwner()) and SERVER then
		self:GetOwner():GiveAmmo(self.AmmoGive, self.Ammo, true)
		self.AmmoGive = 0
	end
end

function SWEP:CanNail(Tr)
	local Owner = self:GetOwner()
	return IsValid(Owner) and Tr and (Owner:GetAmmoCount(self.Ammo) > 0) and Tr.Hit and not Tr.HitSky and Tr.Entity and (IsValid(Tr.Entity) or Tr.Entity:IsWorld()) and not (Tr.Entity:IsPlayer() or Tr.Entity:IsNPC()) and not table.HasValue(self.UnNailables, Tr.MatType)
end

local nailHullMins = Vector(-2, -2, -2)
local nailHullMaxs = Vector(2, 2, 2)

function SWEP:GetNailTraces(Owner)
	local firstTrace = hg.eyeTrace(Owner)
	if not self:CanNail(firstTrace) then return firstTrace end

	local aimVector = Owner:GetAimVector()
	local secondTrace = util.TraceHull({
		start = firstTrace.HitPos + aimVector * 0.5,
		endpos = firstTrace.HitPos + aimVector * 28,
		mins = nailHullMins,
		maxs = nailHullMaxs,
		mask = MASK_SHOT,
		filter = {Owner, firstTrace.Entity}
	})

	if not self:CanNail(secondTrace) or secondTrace.Entity == firstTrace.Entity then
		return firstTrace
	end

	return firstTrace, secondTrace
end

local function FindNailEntry(Tr)
	local ent = Tr and Tr.Entity
	local nails = ent and ent.Nails
	if not nails then return end

	local physicsBone = Tr.PhysicsBone or 0
	if nails[physicsBone] then
		return nails[physicsBone], physicsBone
	end

	local closestEntry, closestBone, closestDistance
	for bone, entry in pairs(nails) do
		if not istable(entry) or (entry[2] or 0) <= 0 then continue end

		local nailPos = entry.NailPos
		if not isvector(nailPos) and IsValid(ent) then
			local phys = ent:GetPhysicsObjectNum(tonumber(bone) or 0)
			if IsValid(phys) then nailPos = phys:GetPos() end
		end

		local distance = isvector(nailPos) and nailPos:DistToSqr(Tr.HitPos) or 0
		if not closestDistance or distance < closestDistance then
			closestEntry = entry
			closestBone = bone
			closestDistance = distance
		end
	end

	return closestEntry, closestBone
end

function DoorIsOpen(door)
	return not door:GetInternalVariable("m_bLocked")
end

local vpang = Angle(3, 0, 0)
function SWEP:SecondaryAttack(override)
	if CLIENT then return end
	if self:GetLastAttack() + 3 > CurTime() then return end
	local Owner = self:GetOwner()
	local Tr = hg.eyeTrace(Owner)
	if self:GetNetVar("AttackMode", 1) == 2 then
		if self:CutDuct() then return end
		if not Tr or not Tr.Entity then return end

		local target = Tr.Entity
		local nailEntry, nailBone = FindNailEntry(Tr)
		local isDoorNailed = target.LockedDoorNail
		local aimedPos = nailEntry and ClosestNail(target, nailEntry, Tr.HitPos)
		if nailEntry and not isDoorNailed and (not isvector(aimedPos) or aimedPos:DistToSqr(Tr.HitPos) > 32 * 32) then
			nailEntry, nailBone = nil, nil
		end
		if not nailEntry and not isDoorNailed then
			local rag = IsValid(Owner.FakeRagdoll) and Owner.FakeRagdoll or Owner:GetNWEntity("FakeRagdoll", NULL)
			if IsValid(rag) and rag.Nails then
				local bestDist
				for bone, entry in pairs(rag.Nails) do
					local nailPos = istable(entry) and (entry[2] or 0) > 0 and ClosestNail(rag, entry, Tr.HitPos)
					local dist = isvector(nailPos) and nailPos:DistToSqr(Tr.HitPos)
					if dist and dist <= 32 * 32 and (not bestDist or dist < bestDist) then
						bestDist = dist
						target, nailEntry, nailBone = rag, entry, bone
					end
				end
			end
		end
		if (nailEntry or isDoorNailed) and not self.pulling then
			Owner:EmitSound("nail_pull.mp3", 65, 100, 1, CHAN_AUTO)
			self.pulling = true
			timer.Simple(2, function()
				if not IsValid(self) then return end
				self.pulling = false
				if not IsValid(Owner) or not Owner:Alive() or (Owner.organism and Owner.organism.otrub) then return end
				if Owner:GetActiveWeapon() ~= self then return end
				local trace = hg.eyeTrace(Owner)
				if not trace then return end

				if isDoorNailed and IsValid(target) and target.LockedDoorNail then
					if trace.Entity ~= target then return end
					if not target.LockedDoor and not target.LockedDoorMap then target:Fire("unlock", "", 0) end
					target.LockedDoorNail = nil
					target.HammerNailImpactDamage = nil
					if IsValid(target.LockedDoorNailVisual) then
						target.LockedDoorNailVisual:Remove()
					end
					target.LockedDoorNailVisual = nil
					UpdateNailNetworkState(target)
					Owner:SetAmmo(Owner:GetAmmoCount(self.Ammo) + (target.CadedByBuilder and 2 or 3), self.Ammo)
					return
				end

				if IsValid(target) and target.Nails and target.Nails[nailBone] == nailEntry then
					local nailPos, record = ClosestNail(target, nailEntry, trace.HitPos)
					-- some slack for moving ragdolls and for unnailing your own ragdoll
					if not record or nailPos:DistToSqr(trace.HitPos) > 48 * 48 then return end
					Owner:SetAmmo(Owner:GetAmmoCount(self.Ammo) + 1, self.Ammo)
					RemoveNailRecord(record)
				end
			end)
			return
		end
	else
		if Owner:KeyDown(IN_SPEED) then return end
		if Owner:GetAmmoCount(self.Ammo) > 0 then
			local AimVec = Owner:GetAimVector()
			local Tr, NewTr = self:GetNailTraces(Owner)
			if Tr and (NewTr or IsHammerDoor(Tr.Entity)) then
				local NewEnt = NewTr and NewTr.Entity
				if IsHammerDoor(Tr.Entity) or self:CanNail(NewTr) then
					if IsHammerDoor(Tr.Entity) or (NewEnt and (IsValid(NewEnt) or NewEnt:IsWorld()) and not (NewEnt:IsPlayer() or NewEnt:IsNPC() or (NewEnt == Tr.Entity))) then
						if IsHammerDoor(Tr.Entity) then
							if Owner:GetAmmoCount(self.Ammo) > (Owner.Profession and Owner.Profession == "builder" and 1 or 2) then
								if not DoorIsOpen(Tr.Entity) then
									if not Tr.Entity.LockedDoorNail then Tr.Entity.LockedDoorMap = true end
								else
									Tr.Entity.LockedDoorMap = false
								end

								Tr.Entity:Fire("lock", "", 0)
								Tr.Entity.LockedDoorNail = true
								Tr.Entity.HammerNailImpactDamage = nil
								Tr.Entity.CadedByBuilder = (Owner.Profession and Owner.Profession == "builder") and true or false
								UpdateNailNetworkState(Tr.Entity)
								Owner:SetAmmo(Owner:GetAmmoCount(self.Ammo) - (Owner.Profession and Owner.Profession == "builder" and 2 or 3), self.Ammo)
								sound.Play("snd_jack_hmcd_hammerhit.wav", Tr.HitPos, 65, math.random(90, 110))
								if IsValid(Tr.Entity.LockedDoorNailVisual) then
									Tr.Entity.LockedDoorNailVisual:Remove()
								end
								Tr.Entity.LockedDoorNailVisual = self:SprayDecals()
								Owner:PrintMessage(HUD_PRINTCENTER, "Door Sealed")
								Owner:ViewPunch(vpang)
								Owner:SetAnimation(PLAYER_ATTACK1)
								self:SetNextSecondaryFire(CurTime() + 2.5)
								self:SetNextPrimaryFire(CurTime() + 2.5)
							else
								Owner:PrintMessage(HUD_PRINTCENTER, "Need at least "..tostring((Owner.Profession and Owner.Profession == "builder") and 2 or 3).." nails to seal door.")
							end
						else
							if Tr.Entity:IsRagdoll() then
								local DmgInfo = DamageInfo()
								DmgInfo:SetDamage(15)
								DmgInfo:SetDamageType(DMG_SLASH)
								DmgInfo:SetDamageForce(AimVec * 5)
								DmgInfo:SetDamagePosition(Tr.HitPos)
								DmgInfo:SetInflictor(self)
								DmgInfo:SetAttacker(Owner)
								self.Penetration = 15
								Tr.Entity:TakeDamageInfo(DmgInfo)
								self.Penetration = nil
							end

							if NewEnt:IsRagdoll() then
								local DmgInfo = DamageInfo()
								DmgInfo:SetDamage(15)
								DmgInfo:SetDamageType(DMG_SLASH)
								DmgInfo:SetDamageForce(AimVec * 5)
								DmgInfo:SetDamagePosition(NewTr.HitPos)
								DmgInfo:SetInflictor(self)
								DmgInfo:SetAttacker(Owner)
								self.Penetration = 15
								NewEnt:TakeDamageInfo(DmgInfo)
								self.Penetration = nil
							end

							local Strength, record = BindObjects(Tr.Entity, Tr.HitPos, NewEnt, NewTr.HitPos, Tr.PhysicsBone or 0, NewTr.PhysicsBone or 0)
							if not record then return end

							Owner:SetAmmo(Owner:GetAmmoCount(self.Ammo) - 1, self.Ammo)
							sound.Play("snd_jack_hmcd_hammerhit.wav", Tr.HitPos, 65, math.random(90, 110))
							record.visual = CreateNailVisual(Tr.Entity, Tr.HitPos, Tr.HitPos - Owner:EyePos(), Tr.PhysicsBone or 0)
							Owner:ChatPrint("Bond strength: " .. tostring(Strength))
							Owner:ViewPunch(vpang)
							self:PlayAnim("attack", 0.6, false, nil, false, true)

							self:SetNextSecondaryFire(CurTime() + 2.5)
							self:SetNextPrimaryFire(CurTime() + 2.5)
							self:SetLastBlocked(CurTime())
						end
						return
					end
				end
			end
		end
	end

	self.BaseClass.SecondaryAttack(self, override)
end

function SWEP:CustomAttack2()
    local ent = ents.Create("ent_throwable")
    ent.WorldModel = self.WorldModelExchange or self.WorldModel

    local ply = self:GetOwner()

    ent:SetPos(select(1, hg.eye(ply,60,hg.GetCurrentCharacter(ply))) - ply:GetAimVector() * 2)
    ent:SetAngles(ply:EyeAngles())
    ent:SetOwner(self:GetOwner())
    ent:Spawn()

    ent.localshit = Vector(0,0,0)
    ent.wep = self:GetClass()
    ent.owner = ply
    ent.damage = 15
    ent.MaxSpeed = 700
    ent.DamageType = DMG_CLUB
    ent.AttackHit = self.AttackHit
    ent.AttackHitFlesh = self.AttackHitFlesh
    ent.HitFleshExtra = self.HitFleshExtra
    ent.HitFleshExtraPitch = self.HitFleshExtraPitch
    ent.noStuck = true

    ent.AmmoGive = self.AmmoGive
    local baseUse = ent.Use
    ent.Use = function(thrown, ...)
        thrownAmmoGive = thrown.AmmoGive
        baseUse(thrown, ...)
        thrownAmmoGive = nil
    end

    local phys = ent:GetPhysicsObject()

    if IsValid(phys) then
        phys:SetVelocity(ply:GetAimVector() * ent.MaxSpeed)
        phys:AddAngleVelocity(Vector(0,ent.MaxSpeed,0) )
    end

    ply:ViewPunch(Angle(0, 0, -8))
    ply:SelectWeapon("weapon_hands_sh")

    self:Remove()

    return true
end

if CLIENT then
	function SWEP:DrawHUD()
		if GetViewEntity() ~= LocalPlayer() then return end
		if LocalPlayer():InVehicle() then return end

		local Owner = self:GetOwner()
		if not IsValid(Owner) then return end

		if self:GetNetVar("AttackMode", 1) == 2 then
			local Tr = hg.eyeTrace(Owner)
			local pos, bestDist
			if Tr then
				for _, ent in ipairs(ents.FindInSphere(Tr.HitPos, 32)) do
					if ent:GetModel() == "models/w_nail.mdl" then
						local dist = ent:GetPos():DistToSqr(Tr.HitPos)
						if not bestDist or dist < bestDist then
							pos, bestDist = ent:GetPos(), dist
						end
					end
				end
			end
			if pos then
				local toScreen = pos:ToScreen()
				draw.SimpleText("RMB to Unnail", "HomigradFont", toScreen.x + 3, toScreen.y + 27, color_black, TEXT_ALIGN_CENTER)
				draw.SimpleText("RMB to Unnail", "HomigradFont", toScreen.x, toScreen.y + 25, color_white, TEXT_ALIGN_CENTER)
			end
			return
		end

		local Tr, NewTr = self:GetNailTraces(Owner)
		if Tr then
			if NewTr or IsHammerDoor(Tr.Entity) then
				local toScreen = Tr.HitPos:ToScreen()
				draw.SimpleText("RMB to Nail", "HomigradFont", toScreen.x + 3, toScreen.y + 27, color_black, TEXT_ALIGN_CENTER)
				draw.SimpleText("RMB to Nail", "HomigradFont", toScreen.x, toScreen.y + 25, color_white, TEXT_ALIGN_CENTER)
			end
		end
	end
end
