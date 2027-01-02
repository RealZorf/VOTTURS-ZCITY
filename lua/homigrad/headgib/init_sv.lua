local net, hg, pairs, Vector, ents, IsValid, util = net, hg, pairs, Vector, ents, IsValid, util

local vecZero = Vector(0,0,0)
local vecInf = Vector(0,0,0) / 0

local function removeBone(rag, bone, phys_bone, nohuys)
	if !nohuys then rag:ManipulateBoneScale(bone, vecZero) end
	--rag:ManipulateBonePosition(bone,vecInf) -- Thanks Rama (only works on certain graphics cards!)

	if rag.gibRemove[phys_bone] then return end

	local phys_obj = rag:GetPhysicsObjectNum(phys_bone)
	phys_obj:EnableCollisions(false)
	phys_obj:SetMass(0.1)
	--rag:RemoveInternalConstraint(phys_bone)

	constraint.RemoveAll(phys_obj)
	rag.gibRemove[phys_bone] = phys_obj
end

local function recursive_bone(rag, bone, list)
	for i,bone in pairs(rag:GetChildBones(bone)) do
		if bone == 0 then continue end

		list[#list + 1] = bone

		recursive_bone(rag, bone, list)
	end
end

function Gib_RemoveBone(rag, bone, phys_bone, nohuys)
	if CurrentRound and CurrentRound() and CurrentRound().DisableDismemberment then return end
	rag.gibRemove = rag.gibRemove or {}

	removeBone(rag, bone, phys_bone, nohuys)

	local list = {}
	recursive_bone(rag, bone, list)
	for i, bone in pairs(list) do
		removeBone(rag, bone, rag:TranslateBoneToPhysBone(bone), nohuys)
	end
end

gib_ragdols = gib_ragdols or {}
local gib_ragdols = gib_ragdols

local VectorRand, ents_Create = VectorRand, ents.Create
local CurTime = CurTime
local hg_gib_limit = ConVarExists("hg_gib_limit") and GetConVar("hg_gib_limit") or CreateConVar("hg_gib_limit", "80", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Maximum number of active Homigrad meat gibs.", 0, 512)
local hg_gib_lifetime = ConVarExists("hg_gib_lifetime") and GetConVar("hg_gib_lifetime") or CreateConVar("hg_gib_lifetime", "25", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Lifetime of Homigrad meat gibs in seconds. 0 disables timed cleanup.", 0, 300)
local hg_gib_freeze_delay = ConVarExists("hg_gib_freeze_delay") and GetConVar("hg_gib_freeze_delay") or CreateConVar("hg_gib_freeze_delay", "4", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Delay before settled Homigrad meat gibs are frozen.", 0, 60)
hg.meatGibs = hg.meatGibs or {}
local trackedMeatGibs = hg.meatGibs

local function TrimTrackedMeatGibs()
	for i = #trackedMeatGibs, 1, -1 do
		if not IsValid(trackedMeatGibs[i]) then
			table.remove(trackedMeatGibs, i)
		end
	end

	local maxGibs = math.max(hg_gib_limit:GetInt(), 0)
	local overflow = #trackedMeatGibs - maxGibs

	if overflow <= 0 then return end

	table.sort(trackedMeatGibs, function(a, b)
		return (a.hg_meat_gib_spawn or 0) < (b.hg_meat_gib_spawn or 0)
	end)

	local removeQueue = {}
	for i = 1, overflow do
		removeQueue[i] = trackedMeatGibs[i]
	end

	for i = 1, #removeQueue do
		local ent = removeQueue[i]
		if IsValid(ent) then ent:Remove() end
	end
end

local function FreezeTrackedMeatGib(ent)
	if not IsValid(ent) or ent.hg_meat_gib_sliding then return end

	local phys = ent:GetPhysicsObject()
	if not IsValid(phys) or phys:GetVelocity():LengthSqr() > 144 then return end

	ent:SetNotSolid(true)
	phys:EnableMotion(false)
	phys:Sleep()
end

local function TrackMeatGib(ent)
	ent.hg_meat_gib_spawn = CurTime()
	trackedMeatGibs[#trackedMeatGibs + 1] = ent

	ent:CallOnRemove("hg_meat_gib_cleanup", function()
		for i = #trackedMeatGibs, 1, -1 do
			if trackedMeatGibs[i] == ent then
				table.remove(trackedMeatGibs, i)
				break
			end
		end
	end)

	timer.Simple(hg_gib_freeze_delay:GetFloat(), function()
		FreezeTrackedMeatGib(ent)
	end)

	TrimTrackedMeatGibs()
end

local vector_up = Vector(0,0,1)

-- Sticks a chunk to a wall and lets it slide down until it reaches the floor or the wall ends
local function SlideDownWall(ent, pos, normal)
	local phys = IsValid(ent) and ent:GetPhysicsObject()
	if not IsValid(phys) or ent.hg_meat_gib_sliding then return end

	ent.hg_meat_gib_sliding = true
	phys:EnableMotion(false)
	ent:SetPos(pos + normal)
	phys:EnableCollisions(false)
	phys:EnableGravity(false)
	phys:EnableMotion(true)

	local velocity = -vector_up * math.Rand(3, 9)
	phys:SetVelocity(velocity)
	phys:AddAngleVelocity(-phys:GetAngleVelocity())

	local timerName = "hg_meat_gib_slide" .. ent:EntIndex()
	timer.Create(timerName, 0.2, 0, function()
		if not IsValid(ent) then timer.Remove(timerName) return end

		local pos = ent:GetPos()
		local tr = util.TraceLine({
			start = pos + normal * 2,
			endpos = pos - normal * 4,
			mask = MASK_SOLID,
			collisiongroup = COLLISION_GROUP_DEBRIS
		})

		if not tr.StartSolid and tr.Hit and not tr.HitSky then
			phys:Wake()
			phys:SetVelocity(velocity)
			if math.random(10) == 1 then util.Decal("Normal.Blood24", tr.HitPos + normal, tr.HitPos - normal, ent) end
			return
		end

		timer.Remove(timerName)
		ent.hg_meat_gib_sliding = nil
		if tr.StartSolid then -- floor
			phys:EnableMotion(false)
			return
		end

		ent:SetPos(pos + normal * 4)
		phys:EnableCollisions(true)
		phys:EnableGravity(true)
		phys:Wake()
		timer.Simple(hg_gib_freeze_delay:GetFloat(), function() FreezeTrackedMeatGib(ent) end)
	end)
end

local function PhysCallback( ent, data )
	--data.HitPos -- data.HitNormal
	if data.HitEntity:IsWorld() and math.abs(data.HitNormal.z) < 0.5 then
		local pos, normal = data.HitPos, -data.HitNormal
		timer.Simple(0, function() SlideDownWall(ent, pos, normal) end)
	end

	if data.DeltaTime < 0.2 then return end

	local now = CurTime()
	if (ent.hg_nextImpact or 0) > now then return end
	ent.hg_nextImpact = now + 0.15

	local soundGroup = ent.hg_meat_gib_sound_group
	if not soundGroup or (soundGroup.nextSound or 0) <= now then
		if soundGroup then soundGroup.nextSound = now + 0.1 end
		local soundName = "physics/flesh/flesh_squishy_impact_hard"..math.random(4)..".wav"
		local soundPitch = math.random(92, 108)
		local acousticSource = IsValid(ent.hg_meat_gib_sound_source) and ent.hg_meat_gib_sound_source or ent
		if not hg.EmitOccludedSound or not hg.EmitOccludedSound(acousticSource, soundName, 48, soundPitch, 0.3, CHAN_AUTO, ent:GetPos()) then
			ent:EmitSound(soundName, 48, soundPitch, 0.3)
		end
	end
	util.Decal("Normal.Blood24", data.HitPos - data.HitNormal * 1, data.HitPos + data.HitNormal * 1, ent)
end

local grub, mat, gamemod = Model("models/grub_nugget_small.mdl"), "models/flesh", engine.ActiveGamemode()
local meatModels = {
	Model("models/props_junk/watermelon01_chunk02a.mdl"),
}
local brainModels = {
	Model("models/zcity/brain_chunk1.mdl"),
	Model("models/zcity/brain_chunk2.mdl"),
	Model("models/zcity/brain_chunk3.mdl"),
	Model("models/zcity/brain_chunk4.mdl"),
}

-- How hard a hit throws chunks: direction of the shot, strength by the damage of the caliber with all of its pellets
function hg.GetGibForce(dmgInfo)
	local damage = dmgInfo:GetDamage()
	local inf = dmgInfo:GetInflictor()
	local bullet = dmgInfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT + DMG_SNIPER) and IsValid(inf) and inf.bullet
	if bullet then
		local ammo = hg.ammotypeshuy[bullet.AmmoType]
		damage = (bullet.Damage or damage) * (ammo and ammo.BulletSettings and ammo.BulletSettings.NumBullet or 1)
	end

	return dmgInfo:GetDamageForce():GetNormalized() * math.Clamp(1500 + damage * 30, 2500, 7000)
end

function SpawnMeatGore(mainent, pos, count, force, scale, brain)
	local models = brain and brainModels or meatModels
	force = force or Vector(0,0,0)
	local spread = 65 + force:Length() / 100
	local gibRemoveTime = brain and 10 or hg_gib_lifetime:GetFloat()
	local soundGroup = {nextSound = 0}
	for i = 1, (count or math.random(6, 8)) do
		local ent = ents_Create("prop_physics")
		ent:SetModel(models[math.random(#models)])
		if not brain then ent:SetSubMaterial(0, mat) end
		ent:SetPos(pos)
		ent:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
		ent:SetModelScale(math.Rand(0.8,1.1) * (scale or 1))
		ent:SetAngles(AngleRand(-180,180))
		ent:Activate()
		ent:Spawn()
		ent:DrawShadow(false)

		local phys = ent:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(mainent:GetVelocity() + VectorRand(-spread, spread) + force / 10 * math.Rand(0.4, 1))
			phys:AddAngleVelocity(VectorRand(-65,65))
		end

		if gibRemoveTime > 0 then
			timer.Simple(gibRemoveTime - 2, function()
				if IsValid(ent) then ent:SetModelScale(0, 2) end
			end)
			SafeRemoveEntityDelayed(ent, gibRemoveTime)
		end

		TrackMeatGib(ent)
		ent.hg_meat_gib_sound_group = soundGroup
		ent.hg_meat_gib_sound_source = mainent
		ent:AddCallback( "PhysicsCollide", PhysCallback )
	end
end

local headpos_male, headpos_female, headang = Vector(0,0,5), Vector(-2,0,4), Angle(0,0,-0)

util.AddNetworkString("addfountain")

hg.fountains = hg.fountains or {}
local headboom_mdl = Model("models/gleb/zcity/headboom.mdl")
local sounds = {
	Sound("player/zombie_head_explode_01.wav"),
	Sound("player/zombie_head_explode_02.wav"),
	Sound("player/zombie_head_explode_03.wav"),
	Sound("player/zombie_head_explode_04.wav"),
	Sound("player/zombie_head_explode_05.wav"),
	Sound("player/zombie_head_explode_06.wav")
}
util.PrecacheModel(headboom_mdl)
for _, snd in ipairs(sounds) do
	util.PrecacheSound(snd)
end
function Gib_Input(rag, bone, force, gibForce)
	if CurrentRound and CurrentRound() and CurrentRound().DisableDismemberment then return end
	if not IsValid(rag) then return end
	
	local gibRemove = rag.gibRemove

	if not gibRemove then
		rag.gibRemove = {}
		gibRemove = rag.gibRemove

		gib_ragdols[rag] = true
	end

	local phys_bone = rag:TranslateBoneToPhysBone(bone)
	local phys_obj = rag:GetPhysicsObjectNum(phys_bone)
	
	if (not gibRemove[phys_bone]) and (bone == rag:LookupBone("ValveBiped.Bip01_Head1")) then
		--sound.Emit(rag,"player/headshot" .. math.random(1, 2) .. ".wav")
		--sound.Emit(rag,"physics/flesh/flesh_squishy_impact_hard" .. math.random(2, 4) .. ".wav")
		--sound.Emit(rag,"physics/body/body_medium_break3.wav")
		--sound.Emit(rag,"physics/glass/glass_sheet_step" .. math.random(1,4) .. ".wav", 90, 50, 2)
		local soundName = sounds[math.random(#sounds)]
		local soundPitch = math.random(95, 105)
		if not hg.EmitOccludedSound or not hg.EmitOccludedSound(rag, soundName, 58, soundPitch, 0.75) then
			rag:EmitSound(soundName, 58, soundPitch, 0.75)
		end

		Gib_RemoveBone(rag, bone, phys_bone)
		
		--rag:ManipulateBoneScale(rag:LookupBone("ValveBiped.Bip01_Neck1"),vecZero)
		rag:ManipulateBonePosition(rag:LookupBone("ValveBiped.Bip01_Neck1"),Vector(-1,0,0))

		local ent = ents_Create("prop_dynamic")
		ent:SetModel(headboom_mdl)
		local att = rag:GetAttachment(3) or {Pos = rag:GetPos(), Ang = rag:GetAngles()}
		local pos, ang = LocalToWorld(ThatPlyIsFemale(rag) and headpos_female or headpos_male, headang, att.Pos, att.Ang)
		ent:SetPos(pos)
		ent:SetAngles(ang)
		--ent:AddEffects(EF_FOLLOWBONE)
		ent:SetParent(rag, 3)--rag:LookupBone("ValveBiped.Bip01_Head1"))
		ent:Spawn()

		SpawnMeatGore(ent, pos, gibForce and math.Round(gibForce:Length() / 375), gibForce or force, nil, true)

		local armors = rag:GetNetVar("Armor",{})

		if armors["head"] and !hg.armor["head"][armors["head"]].nodrop then
			local ent = hg.DropArmorForce(rag, armors["head"])
			ent:SetPos(phys_obj:GetPos())
		end
		
		if armors["face"] and !hg.armor["face"][armors["face"]].nodrop then
			local ent = hg.DropArmorForce(rag, armors["face"])
			ent:SetPos(phys_obj:GetPos())
		end

		rag.noHead = true
		rag:SetNWString("PlayerName", "Beheaded body")

		net.Start("addfountain")
		net.WriteEntity(rag)
		net.WriteVector(force or vector_origin)
		net.Broadcast()

		hg.fountains[rag] = {bone = rag:LookupBone("ValveBiped.Bip01_Neck1"), lpos = ThatPlyIsFemale(rag) and Vector(4,0,0) or Vector(5,0,0),lang = Angle(0,0,0)}

		rag:CallOnRemove("removefountain", function()
			hg.fountains[rag] = nil
			SetNetVar("fountains", hg.fountains)
		end)

		SetNetVar("fountains", hg.fountains)
	end
end
