hg = hg or {}
hg.organism = hg.organism or {}
hg.organism.fake_spine1 = 1
hg.organism.fake_spine2 = 1
hg.organism.fake_spine3 = 1
hg.organism.fake_legs = 1
hg.organism.input_list = hg.organism.input_list or {}

local vecZero, angZero = Vector(), Angle()
local hook_Run = hook.Run
local input_list = hg.organism.input_list
local function Trace_Bullet(box, hit, ricochet, org, organs, brainBefore, dmgInfo, dir)
	local dmg = dmgInfo:GetDamage() / 25
	local organ = box[6] and organs[box[6]] and organs[box[6]][box[7]]
	if not organ then return 0 end
	local name = organ[1]
	if not name then return 0 end
	if org.superfighter and not (string.find(name,"vest") or string.find(name,"helmet")) then return 0 end
	local bone = organ[2] or 0
	local func = input_list[name]
	local hook_info = {
		restricted = false,
		dmg = dmg,
	}
	
	hook_Run("PreTraceOrganBulletDamage", org, bone, dmg, dmgInfo, box, dir, hit, ricochet, organ, hook_info)
	
	dmg = hook_info.dmg
	
	if func and !hook_info.restricted then
		return func(org, bone, dmg, dmgInfo, box[6], dir, hit, ricochet, brainBefore)
	else
		return 0
	end
end

local function Trace_Blast(box, amt, org, organs, dmg, dmgInfo)
	dmg = dmgInfo:GetDamage() / 25
	local organ = box[6] and organs[box[6]] and organs[box[6]][box[7]]
	if not organ then return 0 end
	local name = organ[1]
	if not name then return 0 end
	if org.superfighter and not (string.find(name,"vest") or string.find(name,"helmet")) then return 0 end
	local bone = organ[2] or 0
	local func = input_list[name]

	local amount = amt * dmg
	
	if func then return func(org, 1, amount, dmgInfo, box[6], vector_origin, true, false) end
end

local dir = Vector(0, 0, 0)
local CurTime = CurTime
local angZero = Angle(0, 0, 0)

local RagdollDamageBoneMul = {
	[HITGROUP_LEFTLEG] = 0.25,
	[HITGROUP_RIGHTLEG] = 0.25,
	[HITGROUP_GENERIC] = 1,
	[HITGROUP_LEFTARM] = 0.25,
	[HITGROUP_RIGHTARM] = 0.25,
	[HITGROUP_CHEST] = 1,
	[HITGROUP_STOMACH] = 1,
	[HITGROUP_HEAD] = 2
}

local SLASH_ARM_SEVER_DAMAGE_THRESHOLD = 75
local SLASH_LEG_SEVER_DAMAGE_THRESHOLD = 110
local SLASH_LIMB_SEVER_WINDOW = 10
local SLASH_HEAD_SEVER_DAMAGE_THRESHOLD = 70
local SLASH_HEAD_SEVER_SINGLE_HIT_THRESHOLD = 90
local SLASH_HEAD_SEVER_MIN_HITS = 2
local SLASH_HEAD_SEVER_WINDOW = 4
local function meleeChopPower(inf)
	if not IsValid(inf) then return 0 end
	return tonumber(inf.ChopPower or isstring(inf.wep) and weapons.GetStored(inf.wep) and weapons.GetStored(inf.wep).ChopPower) or 0
end
local FIREARM_LIMB_SEVER_THRESHOLD = 130
local FIREARM_HEAD_GIB_THRESHOLD = 250
local SHOTGUN_LIMB_SEVER_PELLETS = 2.5
local SHOTGUN_HEAD_GIB_PELLETS = 3.5
local SLUG_SEVER_THRESHOLD = 75
local SHOTGUN_SHOT_TORSO_SEVER_THRESHOLD = 100
local SLASH_TORSO_SEVER_DAMAGE_THRESHOLD = 150
local SLASH_TORSO_SEVER_SINGLE_HIT_THRESHOLD = 95
local SLASH_TORSO_SEVER_MIN_HITS = 3
local SLASH_TORSO_SEVER_WINDOW = 6
local TORSO_SEVER_CONTACT_RADIUS = 18
local SHOTGUN_TORSO_SEVER_DAMAGE_THRESHOLD = 200
local SHOTGUN_TORSO_SEVER_SINGLE_HIT_THRESHOLD = 150
local SHOTGUN_TORSO_SEVER_MIN_PELLETS = 6
local SHOTGUN_TORSO_SEVER_WINDOW = 1.5
local SHOTGUN_TORSO_SEVER_CONTACT_RADIUS = 24
local BLAST_LIMB_SEVER_DAMAGE_PER_UNIT = 1
local BLAST_TORSO_SEVER_DAMAGE_PER_UNIT = 1.5

local RagdollForceBoneMul = {
	[HITGROUP_LEFTLEG] = 0.5,
	[HITGROUP_RIGHTLEG] = 0.5,
	[HITGROUP_GENERIC] = 1,
	[HITGROUP_LEFTARM] = 0.5,
	[HITGROUP_RIGHTARM] = 0.5,
	[HITGROUP_CHEST] = 1,
	[HITGROUP_STOMACH] = 1,
	[HITGROUP_HEAD] = 0.5
}

local bonetohitgroup = {
	["ValveBiped.Bip01_Head1"] = HITGROUP_HEAD,
	["ValveBiped.Bip01_L_UpperArm"] = HITGROUP_LEFTARM,
	["ValveBiped.Bip01_L_Forearm"] = HITGROUP_LEFTARM,
	["ValveBiped.Bip01_L_Hand"] = HITGROUP_LEFTARM,
	["ValveBiped.Bip01_R_UpperArm"] = HITGROUP_RIGHTARM,
	["ValveBiped.Bip01_R_Forearm"] = HITGROUP_RIGHTARM,
	["ValveBiped.Bip01_R_Hand"] = HITGROUP_RIGHTARM,
	["ValveBiped.Bip01_Pelvis"] = HITGROUP_CHEST,
	["ValveBiped.Bip01_Spine2"] = HITGROUP_CHEST,
	["ValveBiped.Bip01_Spine1"] = HITGROUP_STOMACH,
	["ValveBiped.Bip01_Spine4"] = HITGROUP_CHEST,
	["ValveBiped.Bip01_Spine"] = HITGROUP_STOMACH,
	["ValveBiped.Bip01_L_Thigh"] = HITGROUP_LEFTLEG,
	["ValveBiped.Bip01_L_Calf"] = HITGROUP_LEFTLEG,
	["ValveBiped.Bip01_L_Foot"] = HITGROUP_LEFTLEG,
	["ValveBiped.Bip01_R_Thigh"] = HITGROUP_RIGHTLEG,
	["ValveBiped.Bip01_R_Calf"] = HITGROUP_RIGHTLEG,
	["ValveBiped.Bip01_R_Foot"] = HITGROUP_RIGHTLEG
}

local hitgrouptolimb = {
	[HITGROUP_LEFTLEG] = "lleg",
	[HITGROUP_RIGHTLEG] = "rleg",
	[HITGROUP_LEFTARM] = "larm",
	[HITGROUP_RIGHTARM] = "rarm",
}

hg.bonetohitgroup = bonetohitgroup

hg.amputeetable = {
	--["ValveBiped.Bip01_L_UpperArm"] = "larm",
	["ValveBiped.Bip01_L_Forearm"] = "larm",
	["ValveBiped.Bip01_L_Hand"] = "larm",
	--["ValveBiped.Bip01_R_UpperArm"] = "rarm",
	["ValveBiped.Bip01_R_Forearm"] = "rarm",
	["ValveBiped.Bip01_R_Hand"] = "rarm",
	--["ValveBiped.Bip01_L_Thigh"] = "lleg",
	["ValveBiped.Bip01_L_Calf"] = "lleg",
	["ValveBiped.Bip01_L_Foot"] = "lleg",
	--["ValveBiped.Bip01_R_Thigh"] = "rleg",
	["ValveBiped.Bip01_R_Calf"] = "rleg",
	["ValveBiped.Bip01_R_Foot"] = "rleg"
}

local hitgrouptobone = {}
for bon,hitgroup in pairs(bonetohitgroup) do
	hitgrouptobone[hitgroup] = hitgrouptobone[hitgroup] or {}
	table.insert(hitgrouptobone[hitgroup],bon)
end

hg.DeathCam = false

function hg.organism.GasDamage(org, dmg, dmgInfo)
	hg.organism.input_list.lungsR(org, 1, dmg / 10, dmgInfo)
	hg.organism.input_list.lungsL(org, 1, dmg / 10, dmgInfo)
	hg.organism.input_list.trachea(org, 1, dmg / 10, dmgInfo)

end

function hg.organism.RadDamage(org, dmg, dmgInfo)
	hg.organism.GasDamage(org, dmg, dmgInfo)

	hg.organism.input_list.liver(org,nil,dmg / 20,dmgInfo)
	hg.organism.input_list.stomach(org,nil,dmg / 20,dmgInfo)
	hg.organism.input_list.intestines(org,nil,dmg / 20,dmgInfo)
end

local limbs = {
	["lleg"] = "ValveBiped.Bip01_L_Calf",
	["rleg"] = "ValveBiped.Bip01_R_Calf",
	["larm"] = "ValveBiped.Bip01_L_Forearm",
	["rarm"] = "ValveBiped.Bip01_R_Forearm",
}

local sounds = {
	Sound("player/zombie_head_explode_01.wav"),
	Sound("player/zombie_head_explode_02.wav"),
	Sound("player/zombie_head_explode_03.wav"),
	Sound("player/zombie_head_explode_04.wav"),
	Sound("player/zombie_head_explode_05.wav"),
	Sound("player/zombie_head_explode_06.wav")
}

local ents_Create = ents.Create
function hg.organism.AmputateLimb(org, limb, attacker, damageContext)
	if org.godmode or CurrentRound and CurrentRound() and CurrentRound().DisableDismemberment then return end
	if org[limb.."amputated"] == nil or org[limb.."amputated"] then return end
	if org.torsoamputated and (limb == "lleg" or limb == "rleg") then return end -- they went with the lower half
	if istable(damageContext) then
		local damageType = tonumber(damageContext.damageType) or 0
		if bit.band(damageType, DMG_CLUB + DMG_CRUSH) ~= 0 and bit.band(damageType, DMG_SLASH + DMG_BLAST + DMG_BULLET + DMG_BUCKSHOT + DMG_SNIPER) == 0 then return end
	end
	local recentContext = org.HGRecentAmputationDamage
	if not istable(damageContext) and istable(recentContext) and (recentContext.time or 0) + 0.25 >= CurTime() then
		damageContext = recentContext
	end
	if not IsValid(attacker) and istable(damageContext) and IsValid(damageContext.attacker) then
		attacker = damageContext.attacker
	end

	local bone = limbs[limb]
	if !IsValid(org.owner) then return end
	local ownerBone = org.owner:LookupBone(bone)
	if not ownerBone then return end
	local ent = hg.GetCurrentCharacter(org.owner)
	if not IsValid(ent) then return end
	local entBone = ent:LookupBone(bone)
	if not entBone then return end
	local len = org.owner:BoneLength(ownerBone) or 12
	local vec = Vector(len, 0, 0)
	local ang = Angle()
	local ownerParentBone = org.owner:GetBoneParent(ownerBone)
	local boneup = org.owner:GetBoneName(ownerParentBone and ownerParentBone >= 0 and ownerParentBone or ownerBone - 1)
	
	local wnds = {}

	for i, tbl in pairs(org.arterialwounds) do
		if tbl[7] != limb.."artery" then
			table.insert(wnds, tbl)
		end
	end
	table.insert(wnds, {10, vec, ang, boneup, CurTime(), Vector(-100, 0, 0), bone.."artery"})
	
	org.arterialwounds = wnds
	org.owner:SetNetVar("arterialwounds", wnds)

	org[limb.."amputated"] = true

	for i = 1, 5 do
		hg.organism.AddWoundManual(org.owner, 50, vec + VectorRand(-2, 2), ang, boneup, CurTime() + math.Rand(0, 2))
	end

	local dmgInfo = DamageInfo()
	hg.organism.input_list[limb.."up"](org, 0, 5, dmgInfo)

	local soundName = sounds[math.random(#sounds)]
	local soundPitch = math.random(95, 105)
	if not hg.EmitOccludedSound or not hg.EmitOccludedSound(ent, soundName, 58, soundPitch, 0.75) then
		org.owner:EmitSound(soundName, 58, soundPitch, 0.75)
	end

	local severedLimb = hg.SpawnSeveredLimb and hg.SpawnSeveredLimb(ent, limb, damageContext)
	if not IsValid(severedLimb) then
		local force = istable(damageContext) and damageContext.force or vector_origin
		SpawnMeatGore(ent, select(1, ent:GetBonePosition(entBone)), 4, force)
	end

	hook.Run("OnAmputateLimb", org, ent, limb, attacker)

	if org.owner:IsNPC() then
		org.shock = 100
	end

	local rf = RecipientFilter()
	if IsValid(org.owner) then
		rf:AddPVS(org.owner:GetPos())
		if org.owner:IsPlayer() then
			rf:AddPlayer(org.owner)
		end
	else
		rf:AddAllPlayers()
	end

	net.Start("organism_send", true)
	local tbl = {}
	tbl[limb.."amputated"] = true
	tbl.owner = org.owner
	net.WriteTable(tbl)
	net.WriteBool(true)
	net.WriteBool(false)
	net.WriteBool(false)
	net.WriteBool(true) --this little bitch is responsible for making it just blink and that’s it
	net.Send(rf)
end

--hg.organism.AmputateLimb(Entity(2).organism, "rarm")

function hg.organism.AddWound(ent, tr, bone, dmgInfo, dmgPos, dmgBlood, inputHole, outputHole)
	local org = ent.organism
	if org.superfighter then return end
	
	local physBone = bone != -1 and bone or math.random(0, ent:GetPhysicsObjectCount() - 1)
	local bone = ent:TranslatePhysBoneToBone(physBone)
	dmgPos = ent:GetBonePosition(bone)
	
	if bone and dmgBlood > 0 then
		for i = 1, 2 do
			local bonePos, boneAng = ent:GetBonePosition(bone)
			
			if not bonePos then return end

			dmgPos = (i == 1 and inputHole[1] or outputHole[1]) or dmgPos
			
			if i == 2 and not outputHole[1] then continue end
			if i == 1 and not outputHole[1] then dmgBlood = dmgBlood * 2 end

			if dmgInfo:IsDamageType(DMG_BLAST) or dmgInfo:GetAttacker():IsNPC() or (ent:IsPlayer() and ent:InVehicle()) then dmgPos = bonePos end

			local localPos, localAng = WorldToLocal(dmgPos + ((i == 1 and 1 or -1) * tr.HitNormal), (i == 1 and -1 or 1) * tr.Normal:Angle(), bonePos, boneAng)
			if #org.wounds < 30 then
				table.insert(org.wounds,{dmgBlood / 2, localPos, localAng, ent:GetBoneName(bone), CurTime()})
			else
				if org.wounds[1] then org.wounds[1][1] = org.wounds[1][1] + dmgBlood / 2 end
			end
			
			table.sort(org.wounds, function(a, b) return a[1] > b[1] end)
			
			if #org.wounds <= 30 then
				local wounds = org.wounds
				timer.Create("WoundsSend"..ent:EntIndex(),0.1,1,function()
					local ent = org.owner
					if IsValid(ent) then
						ent:SetNetVar("wounds", wounds)
						if IsValid(ent.RagdollDeath) then ent.RagdollDeath:SetNetVar("wounds", wounds) end
					end
				end)
			end
		end
	end
end

function hg.organism.AddWoundManual(ent,dmgBlood,localPos,localAng,bone,time)
	local org = ent.organism
	if org.superfighter then return end
	
	if isnumber(bone) then bone = ent:GetBoneName(bone) end

	if #org.wounds < 30 then
		table.insert(org.wounds,{dmgBlood / 2, localPos, localAng, bone, time})
	else
		if org.wounds[1] then org.wounds[1][1] = org.wounds[1][1] + dmgBlood / 2 end
	end
	
	table.sort(org.wounds, function(a, b) return a[1] > b[1] end)

	if #org.wounds <= 30 then
		local wounds = org.wounds
		timer.Create("WoundsSend"..ent:EntIndex(),0.1,1,function()
			local ent = org.owner
			if IsValid(ent) then
				ent:SetNetVar("wounds",wounds)
				if IsValid(ent.RagdollDeath) then ent.RagdollDeath:SetNetVar("wounds", wounds) end
			end
		end)
	end
end

local NOSEBLEED_MIN_HARM = 18
local NOSEBLEED_COOLDOWN = 12
local nosebleedLocalPos = Vector(3.5, 0, -3.5)
local nosebleedLocalAng = Angle(90, 0, 0)

local function isBluntMeleeInflictor(dmgInfo)
	local inflictor = dmgInfo and dmgInfo.GetInflictor and dmgInfo:GetInflictor() or nil
	if not IsValid(inflictor) or not inflictor:IsWeapon() then return false end

	local class = inflictor:GetClass()
	if class == "weapon_hands_sh" or class == "weapon_hg_coolhands" then return true end

	local stored = weapons.GetStored(class)
	return inflictor.Base == "weapon_melee" or (stored and stored.Base == "weapon_melee")
end

local function isBluntFaceHit(dmgInfo, hitgroup, harm)
	if hitgroup ~= HITGROUP_HEAD then return false end
	if not isnumber(harm) or harm < NOSEBLEED_MIN_HARM then return false end
	if not dmgInfo or not dmgInfo.IsDamageType then return false end
	if not isBluntMeleeInflictor(dmgInfo) then return false end

	return dmgInfo:IsDamageType(DMG_CLUB) or dmgInfo:IsDamageType(DMG_CRUSH)
end

local function applyNosebleed(ent, harm, ignoreCooldown)
	local ply = hg and hg.RagdollOwner and hg.RagdollOwner(ent) or ent
	if not IsValid(ply) or not ply:IsPlayer() or not ply:Alive() then return end

	local org = ply.organism
	if not org or not org.alive or org.superfighter then return end

	local time = CurTime()
	if not ignoreCooldown and (org.nextNosebleed or 0) > time then return end

	local character = hg and hg.GetCurrentCharacter and hg.GetCurrentCharacter(ply) or ply
	if not IsValid(character) or not character.organism then character = ply end
	if not IsValid(character) or not character.LookupBone then return end

	local headBone = character:LookupBone("ValveBiped.Bip01_Head1")
	if not headBone then return end

	org.nextNosebleed = time + NOSEBLEED_COOLDOWN

	local woundPower = math.Clamp(harm * 0.55, 10, 28)
	hg.organism.AddWoundManual(character, woundPower, nosebleedLocalPos, nosebleedLocalAng, headBone, time)
	ply:SetNWFloat("ZCity_NosebleedUntil", math.max(ply:GetNWFloat("ZCity_NosebleedUntil", 0), time + math.Clamp(harm * 2.2, 28, 75)))

	if ply.Notify then
		ply:Notify("My nose is bleeding.", 8, "nosebleed", 0)
	end

	return true
end

hook.Add("HomigradDamage", "ZCity_BluntFaceNosebleed", function(ent, dmgInfo, hitgroup, attackerEnt, harm)
	if not isBluntFaceHit(dmgInfo, hitgroup, harm) then return end

	applyNosebleed(ent, harm)
end)

local THROAT_CUT_MIN_DAMAGE = 6
local THROAT_CUT_NECK_DIST_SQR = 9 * 9

local function isSharpMeleeInflictor(dmgInfo)
	local inflictor = dmgInfo and dmgInfo.GetInflictor and dmgInfo:GetInflictor() or nil
	if not IsValid(inflictor) or not inflictor:IsWeapon() then return false end

	if inflictor.ThroatCutCapable == false then return false end
	if inflictor.DamageType == DMG_SLASH then return true end

	local stored = weapons.GetStored(inflictor:GetClass())
	return stored and stored.DamageType == DMG_SLASH
end

local function isNeckSlash(ent, dmgInfo, hitgroup)
	if hitgroup ~= HITGROUP_HEAD and hitgroup ~= HITGROUP_GENERIC and hitgroup ~= 0 then return false end
	if not dmgInfo or not dmgInfo.IsDamageType or not dmgInfo:IsDamageType(DMG_SLASH) then return false end
	if dmgInfo:GetDamage() < THROAT_CUT_MIN_DAMAGE then return false end
	if not isSharpMeleeInflictor(dmgInfo) then return false end

	local owner = hg.RagdollOwner and hg.RagdollOwner(ent) or ent
	if not IsValid(owner) or not owner.organism or owner.organism.throatcut then return false end

	local character = hg.GetCurrentCharacter and hg.GetCurrentCharacter(owner) or ent
	if not IsValid(character) then character = ent end
	if not IsValid(character) or not character.LookupBone then return false end

	local neckBone = character:LookupBone("ValveBiped.Bip01_Neck1")
	if not neckBone then return false end

	local neckPos = character:GetBonePosition(neckBone)
	local hitPos = dmgInfo:GetDamagePosition()
	if not isvector(neckPos) or not isvector(hitPos) then return false end

	return hitPos:DistToSqr(neckPos) <= THROAT_CUT_NECK_DIST_SQR
end

function hg.organism.RollThroatCut(org, dmgInfo)
	local inflictor = dmgInfo:GetInflictor()
	local wep = IsValid(inflictor) and (isstring(inflictor.wep) and weapons.Get(inflictor.wep) or inflictor)
	local now = CurTime()
	local roll = org.HGThroatRoll
	if not roll or roll.expires < now then
		local chance = wep and tonumber(wep.ThroatCutChance) or 1
		if wep and wep == inflictor and wep.ismelee2 then
			chance = chance * ((org.otrub or wep:BehindAttack(org.owner)) and 2 or 1) * (wep.StabModes and wep:GetAttackType() == 1 and 0.5 or 1) * (wep.TraitorOwner == wep:GetOwner() and 1.25 or 1)
		end
		roll = {expires = now + 0.4, success = math.random() < chance}
		org.HGThroatRoll = roll
	end

	return roll.success
end

hook.Remove("HomigradDamage", "ZCity_SlashThroatCut")
local function applySlashThroatCut(ent, dmgInfo, hitgroup, harm)
	if not isNeckSlash(ent, dmgInfo, hitgroup) then return end

	local owner = hg.RagdollOwner and hg.RagdollOwner(ent) or ent
	if not hg.organism.RollThroatCut(owner.organism, dmgInfo) then return end

	local force = dmgInfo:GetDamageForce()
	local dir = isvector(force) and force:LengthSqr() > 1 and force:GetNormalized() or nil
	local severity = math.Clamp((dmgInfo:GetDamage() + (tonumber(harm) or 0) * 0.18) / 18, 0.6, 1.15)
	hg.organism.CutThroat(ent, dmgInfo, dmgInfo:GetDamagePosition(), dir, severity)
end

concommand.Add("zc_debug_nosebleed", function(ply)
	if IsValid(ply) and not zb.HasAccess(ply, "staff debug") then return end

	local enabled = not GetGlobalBool("ZCity_DebugNosebleed", false)
	SetGlobalBool("ZCity_DebugNosebleed", enabled)

	if IsValid(ply) then
		ply:ChatPrint("Nosebleed debug " .. (enabled and "enabled" or "disabled") .. ".")
	else
		print("Nosebleed debug " .. (enabled and "enabled" or "disabled") .. ".")
	end
end)

hook.Add("HomigradDamage", "ZCity_BluntFaceNosebleedDebug", function(ent, dmgInfo, hitgroup, attackerEnt, harm)
	if not GetGlobalBool("ZCity_DebugNosebleed", false) then return end
	if hitgroup ~= HITGROUP_HEAD then return end

	local attacker = dmgInfo and dmgInfo.GetAttacker and dmgInfo:GetAttacker() or nil
	local inflictor = dmgInfo and dmgInfo.GetInflictor and dmgInfo:GetInflictor() or nil
	if not IsValid(attacker) or not attacker:IsPlayer() then return end

	local msg = string.format(
		"[NosebleedDebug] victim=%s harm=%.2f dmgClub=%s dmgCrush=%s inflictor=%s base=%s melee=%s",
		IsValid(ent) and tostring(ent) or "NULL",
		isnumber(harm) and harm or -1,
		tostring(dmgInfo and dmgInfo.IsDamageType and dmgInfo:IsDamageType(DMG_CLUB) or false),
		tostring(dmgInfo and dmgInfo.IsDamageType and dmgInfo:IsDamageType(DMG_CRUSH) or false),
		IsValid(inflictor) and inflictor:GetClass() or "NULL",
		IsValid(inflictor) and tostring(inflictor.Base) or "nil",
		tostring(isBluntMeleeInflictor(dmgInfo))
	)

	attacker:ChatPrint(msg)
	print(msg)
end)

concommand.Add("zc_test_nosebleed", function(ply, cmd, args)
	if IsValid(ply) and not zb.HasAccess(ply, "staff debug") then return end

	local target = ply
	if IsValid(ply) then
		local tr = ply:GetEyeTrace()
		if tr and IsValid(tr.Entity) then
			target = hg and hg.RagdollOwner and hg.RagdollOwner(tr.Entity) or tr.Entity
		end
	elseif args and args[1] then
		target = Entity(tonumber(args[1]) or 0)
	end

	if not IsValid(target) or not target:IsPlayer() then
		if IsValid(ply) then ply:ChatPrint("Look at a player/fake ragdoll or run zc_test_nosebleed on yourself.") end
		return
	end

	local harm = tonumber(args and args[1]) or 30
	if applyNosebleed(target, harm, true) and IsValid(ply) then
		ply:ChatPrint("Forced nosebleed on " .. target:Name() .. " with harm " .. tostring(harm) .. ".")
	end
end)

--[[hook.Add( "PlayerDeath", "GlobalDeathMessage", function( victim, inflictor, attacker )
	if victim:IsAdmin() or victim:IsSuperAdmin() then return end
    victim:Kick("uh... you died")
end )
PrintMessage(HUD_PRINTCENTER,"SYNC ON")]]--
--

local headcrabs = {
	["npc_headcrab"] = true,
	["npc_headcrab_fast"] = true,
	["npc_headcrab_black"] = true,
}

local headcrabsmodels = {
	["npc_headcrab"] = "models/nova/w_headcrab.mdl",
	["npc_headcrab_fast"] = "models/headcrab.mdl",
	["npc_headcrab_black"] = "models/headcrabblack.mdl",
}

local function getBonePositionSafe(ent, boneName)
	if not IsValid(ent) then return end
	local bone = ent:LookupBone(boneName)
	if not bone then return end
	local matrix = ent:GetBoneMatrix(bone)
	if matrix then return matrix:GetTranslation() end
	local position = ent:GetBonePosition(bone)
	return isvector(position) and position or nil
end

local function getWaistPosition(ent)
	local lower = getBonePositionSafe(ent, "ValveBiped.Bip01_Spine1")
	local upper = getBonePositionSafe(ent, "ValveBiped.Bip01_Spine2")
	if lower and upper then return LerpVector(0.2, lower, upper) end
	return lower or upper
end

local headcrabZombieClasses = {
	["npc_headcrab"] = "headcrabzombie",
	["npc_headcrab_fast"] = "fastzombie",
	["npc_headcrab_black"] = "poisonzombie",
}

local hg_norespawn = ConVarExists("hg_norespawn") and GetConVar("hg_norespawn") or CreateConVar("hg_norespawn",0,FCVAR_SERVER_CAN_EXECUTE,"Disable respawns in any gamemode (useful for hg_sync)",0,1)

hook.Add("PlayerDeathThink","stoprespawning",function()
	if hg_norespawn:GetBool() then return true end
end)

--util.AddNetworkString("tracePosesSend")
--util.AddNetworkString("wound_debug")
util.AddNetworkString("hg_bloodimpact")
--util.AddNetworkString("blood particle explode")
util.AddNetworkString("bloodsquirt")

local hg_developer = ConVarExists("hg_developer") and GetConVar("hg_developer") or CreateConVar("hg_developer",0,FCVAR_SERVER_CAN_EXECUTE,"Toggle developer mode (enables damage traces)",0,1)

local npcDmg = {
	npc_combine_s = {
		["ValveBiped.Bip01_Head1"] = 0.5,
		["ValveBiped.Bip01_L_UpperArm"] = 0.5,
		["ValveBiped.Bip01_L_Forearm"] = 0.5,
		["ValveBiped.Bip01_L_Hand"] = 1,
		["ValveBiped.Bip01_R_UpperArm"] = 0.5,
		["ValveBiped.Bip01_R_Forearm"] = 0.5,
		["ValveBiped.Bip01_R_Hand"] = 1,
		["ValveBiped.Bip01_Pelvis"] = {0.1,{"MetalSpark"}},
		["ValveBiped.Bip01_Spine2"] = {0.1,{"MetalSpark"}},
		["ValveBiped.Bip01_L_Thigh"] = 0.5,
		["ValveBiped.Bip01_L_Calf"] = 1,
		["ValveBiped.Bip01_L_Foot"] = 1,
		["ValveBiped.Bip01_R_Thigh"] = 0.5,
		["ValveBiped.Bip01_R_Calf"] = 1,
		["ValveBiped.Bip01_R_Foot"] = 1,
	},
	npc_hunter = 1,
	npc_metropolice = {
		["ValveBiped.Bip01_Head1"] = 1,
		["ValveBiped.Bip01_L_UpperArm"] = 1,
		["ValveBiped.Bip01_L_Forearm"] = 1,
		["ValveBiped.Bip01_L_Hand"] = 1,
		["ValveBiped.Bip01_R_UpperArm"] = 1,
		["ValveBiped.Bip01_R_Forearm"] = 1,
		["ValveBiped.Bip01_R_Hand"] = 1,
		["ValveBiped.Bip01_Pelvis"] = {0.25,{"Impact",77}},
		["ValveBiped.Bip01_Spine2"] = {0.25,{"Impact",77}},
		["ValveBiped.Bip01_L_Thigh"] = 1,
		["ValveBiped.Bip01_L_Calf"] = 1,
		["ValveBiped.Bip01_L_Foot"] = 1,
		["ValveBiped.Bip01_R_Thigh"] = 1,
		["ValveBiped.Bip01_R_Calf"] = 1,
		["ValveBiped.Bip01_R_Foot"] = 1,
	},
	npc_zombie = 1,
	npc_zombie_torso = 1,
	npc_zombine = 1,
	npc_poisonzombie = 1,
	npc_fastzombie = 1,
}

function hg.NPCDamage(ent,dmgInfo,npcdmg)
	local tr = hg.GetTraceDamage(ent, dmgInfo:GetDamagePosition(), dmgInfo:GetDamageForce())
	local bone = ent:GetBoneName(ent:TranslatePhysBoneToBone(tr.PhysicsBone))
	
	if istable(npcdmg) then
		if npcdmg[bone] then
			local val = istable(npcdmg[bone]) and npcdmg[bone][1] or npcdmg[bone]
			dmgInfo:ScaleDamage(val)
			if istable(npcdmg[bone]) and npcdmg[bone][2] then
				hg.ArmorEffectEx(ent,dmgInfo,unpack(npcdmg[bone][2]))
			end
		end
	else
		dmgInfo:ScaleDamage(npcdmg)
	end
end

function hg.AddHarmToAttacker(dmgInfo, harm, reason)
	local ply = dmgInfo:GetAttacker()

	if IsValid(ply) and ply:IsPlayer() then
		hg.AddHarm(ply, harm, reason)
	end
end

function hg.AddHarm(ply, harm, reason)
	if hg_developer:GetBool() and isstring(reason) then
		--ply:ChatPrint(reason..": harm count is "..math.Round(harm,2))
	end

	ply.harm = ply.harm + harm
end

function hg.ExplodeHead(ent, gibForce)
	if !IsValid(ent) or ent.organism and ent.organism.godmode then return end
	if ent.headexploded or ent.IsSeveredPart or ent:GetNWBool("IsSeveredPart", false) then return end

	local ply = ent:IsRagdoll() and hg.RagdollOwner(ent) or ent
	if CurrentRound and CurrentRound() and CurrentRound().DisableDismemberment then
		if IsValid(ply) and ply:IsPlayer() and ply:Alive() then ply:Kill() end
		if ent:IsNPC() and ent.organism then ent.organism.shock = 100 end
		return
	end
	if ply:IsPlayer() and ply:Alive() then ply:Kill() end
	if ent:IsNPC() and ent.organism then ent.organism.shock = 100 end
	local target = ent

	timer.Simple(0, function()
		if not IsValid(target) then return end

		local ent = target:IsRagdoll() and target or target:GetNWEntity("RagdollDeath")
		if not IsValid(ent) then return end
		--[[if not isbool(ent) then
			hook.Run("OnHeadExplode", ply, ent)
		end]]

		Gib_Input(ent, ent:LookupBone("ValveBiped.Bip01_Head1"), nil, gibForce)
		
		ent.organism.headamputated = true
		ent.headexploded = true

		ent.organism.owner.fullsend = true
		hg.send_bareinfo(ent.organism)
	end)
end

local hg_bloodimpacts = ConVarExists("hg_bloodimpacts") and GetConVar("hg_bloodimpacts") or CreateConVar("hg_bloodimpacts", 0, FCVAR_ARCHIVE + FCVAR_REPLICATED, "Enable custom blood impact effects spray cool kill death", 0, 1)

local net, math, hg, IsValid = net, math, hg, IsValid
local takeRagdollDamage
hook.Add("EntityTakeDamage", "homigrad-damage", function(ent, dmgInfo)
    -- Reject infected friendly fire before organ injuries, regardless of hook iteration order.
    local mode = CurrentRound and CurrentRound()
    if mode and mode.BlockZombieFriendlyDamage and mode:BlockZombieFriendlyDamage(ent, dmgInfo) then return true end
	if not IsValid(ent) or ent.IsSeveredPart or ent.IsSeveredLimb then return end
	if ent.organism and ent.organism.godmode then return true end
	if dmgInfo:IsDamageType(DMG_DISSOLVE) then return end

	local attacker = dmgInfo:GetAttacker()
	
	local org = ent.organism

	-- Glass damage to ragdoll...
	if IsValid(ent) and string.find(ent:GetClass(),"break") and 
		ent:GetBrushSurfaces() and ent:GetBrushSurfaces()[1] and string.find(ent:GetBrushSurfaces()[1]:GetMaterial():GetName(),"glass") and 
		IsValid(dmgInfo:GetInflictor()) and dmgInfo:GetInflictor() == dmgInfo:GetAttacker() and dmgInfo:GetInflictor().organism then
			--hg.organism.AddWoundManual(dmgInfo:GetInflictor(),math.random(15,25),vector_origin,angle_zero,math.random(0,ent:GetBoneCount()),CurTime()) 
	end
	
	if ent:GetClass() == "npc_bullseye" then
		local rag = IsValid(ent.rag) and ent.rag or IsValid(ent.ply) and ent.ply
	
		if IsValid(rag) then
			rag:TakeDamageInfo(dmgInfo)
		end
		
		return true
	end

	if not org then return end

	if dmgInfo:GetAttacker():GetClass() == "npc_zombie" then
		--if not org then return end 
		dmgInfo:SetDamageType( org and org.immobilization > 50 and DMG_BLAST or DMG_SLASH )
		attacker.ImmobilizationMul = 2
		attacker.PainMultiplier = 0.5
		attacker.BleedMultiplier = 5
		attacker.Penetration = 5
		dmgInfo:ScaleDamage(1.2)
		--dmgInfo:SetDamagePosition(ent:GetPos())
	end

	--[[if hgIsDoor(ent) and ent.LockedDoor and dmgInfo:IsDamageType(DMG_SLASH) then
		ent.LockedDoor = ent.LockedDoor - dmgInfo:GetDamage()
		if ent.LockedDoor <= 0 then
			ent:Fire("unlock","",0)
		end
	end

	if dmgInfo:IsDamageType(DMG_SLASH) and ent.DuctTape and next(ent.DuctTape) then
		local key = next(ent.DuctTape)
		local duct = ent.DuctTape[key]
		
		duct[2] = duct[2] - dmgInfo:GetDamage()
		if duct[2] <= 0 then
			if IsValid(duct[1]) then
				duct[1]:Remove()
				duct[1] = nil
			end
			ent.DuctTape[key] = nil
		end
	end--]]
	
	--if ent:IsNPC() and npcDmg[ent:GetClass()] then hg.NPCDamage(ent,dmgInfo,npcDmg[ent:GetClass()]) return end
	if ent:IsPlayer() and IsValid(ent.FakeRagdoll) then ent.FakeRagdoll:TakeDamageInfo(dmgInfo) return true end
	
	if dmgInfo:IsDamageType(DMG_CRUSH) then
		return true
		--if ent:GetVelocity():Length() < 500 - math.min( ((IsValid(dmgInfo:GetAttacker():GetPhysicsObject()) and dmgInfo:GetAttacker():GetClass() == "prop_physics") and dmgInfo:GetAttacker():GetPhysicsObject():GetMass() + dmgInfo:GetAttacker():GetVelocity():Length()/2) or 0, 300) then return end
	end

	local dmgtype = dmgInfo:GetDamageType()
	
	local org = ent.organism
	if not org then return end
	
	local ply = (ent:IsPlayer() and ent) or hg.RagdollOwner(ent)
	if IsValid(ply) and dmgInfo:IsDamageType(DMG_FALL) then
		dmgInfo:ScaleDamage(tonumber(ply.FallDamageMul) or 1)
	end

	org.isPly = IsValid(ply)
	
	if ent == ply and IsValid(ply.FakeRagdoll) and dmgInfo:IsDamageType(DMG_BURN) then
		return true
	end

	local time = CurTime()

	local inf = IsValid(dmgInfo:GetInflictor()) and not dmgInfo:GetInflictor():IsPlayer() and dmgInfo:GetInflictor() or (dmgInfo:GetAttacker():IsPlayer() and dmgInfo:GetAttacker():GetActiveWeapon()) or dmgInfo:GetAttacker()
	inf = IsValid(inf.weapon) and inf.weapon or inf
	if IsValid(inf) then dmgInfo:SetInflictor(inf) end
	
	local dmg = dmgInfo:GetDamage()

	local bullet = inf.bullet
	
	local pen = 	( bullet ~= nil and bullet.Penetration ) or 
					( IsValid(inf) and inf.Penetration ) or dmg / 2

	pen = pen * (dmgInfo:IsDamageType(DMG_CLUB+DMG_GENERIC) and 1 or 1)
	--pen = pen * ( IsValid(inf) and inf.PenetrationMultiplier or 1 )
	
	local size = 	( bullet ~= nil and bullet.Diameter ) or 
					( IsValid(inf) and inf.PenetrationSize ) or pen / 50

	local maxpen = 	( bullet ~= nil and bullet.MaxPenLen ) or 
					( IsValid(inf) and inf.MaxPenLen ) or 0
	
	if PenetrationGlobal then
		pen = PenetrationGlobal
		
		PenetrationGlobal = nil
	end

	if MaxPenLenGlobal then
		maxpen = MaxPenLenGlobal

		MaxPenLenGlobal = nil
	end

	local shockMul = 	( bullet ~= nil and bullet.ShockMultiplier ) or
						( IsValid(inf) and inf.ShockMultiplier ) or 1

	local bleedMul = 	( bullet ~= nil and bullet.BleedMultiplier ) or
						( IsValid(inf) and inf.BleedMultiplier ) or 1

	local painMul = 	( bullet ~= nil and bullet.PainMultiplier ) or 
						( IsValid(inf) and inf.PainMultiplier ) or 1

	local immobilizationMul = 	( bullet ~= nil and bullet.ImmobilizationMul) or 
								( IsValid(inf) and inf.ImmobilizationMul ) or 1

	local hurtMul = 	( bullet ~= nil and bullet.HurtMultiplier) or 
						( IsValid(inf) and inf.HurtMultiplier ) or 1

	if bullet and bullet.dmgtype then
		dmgInfo:SetDamageType( bullet.dmgtype )
	end

	if org.superfighter then
		dmgInfo:ScaleDamage(1)
	end

	if dmgInfo:IsDamageType(DMG_BURN) then
		painMul = 0.1
		shockMul = 0.1
	end

	if !dmgInfo:IsDamageType(DMG_BURN) and IsValid(org.owner) and org.owner.Alive and org.owner:Alive() then
		timer.Create("send_info_org"..org.owner:EntIndex(),0.01,1,function()
			if !IsValid(org.owner) or not org.owner:Alive() then return end

			org.owner.fullsend = true
			hg.send_bareinfo(org)
			hg.send_organism(org, org.owner)
		end)
	end

	dir:Set(dmgInfo:GetDamageForce())
	dir:Normalize()
	dir:Mul(pen)
	--print(bullet.Penetration, pen, bullet ~= nil)
	--print(dmgInfo:GetDamageType() == DMG_BULLET)

	ent.armors = ent.armors or {}
	
	if dmgInfo:GetInflictor().poisoned2 and dmgInfo:IsDamageType(DMG_SLASH) then
		org.poison4 = CurTime()

		dmgInfo:GetInflictor().poisoned2 = nil
	end
	
	local ownerDead = IsValid(ply) and ply:IsPlayer() and not ply:Alive()
	local ragdollShot = ent:IsRagdoll() and dmgInfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT)
	local organs, boxs, pos, sphere
	if not ownerDead then
		organs = hg.organism.GetHitBoxOrgans(ent:GetModel(), ent)
		boxs, pos, sphere = hg.organism.ShootMatrix(ent, organs, ragdollShot)
	end
	local dmgPos = dmgInfo:GetDamagePosition()
	local tr
	if ragdollShot then
		local along = dir:GetNormalized() * 4
		tr = util.TraceLine({
			start = dmgPos - along,
			endpos = dmgPos + along,
			mask = MASK_SHOT,
			ignoreworld = true,
			filter = function(target) return target == ent end
		})
	else
		tr = util.QuickTrace(dmgPos, dir:GetNormalized() * 100)
		if tr.Hit and tr.Entity == ent then
			dmgPos = tr.HitPos
		else
			tr = util.QuickTrace(dmgPos, -(dmgPos - (ent:GetPos() + ent:OBBCenter())))
			if tr.Hit and tr.Entity == ent then
				dir = tr.Normal * pen
				dmgPos = tr.HitPos
			end
		end
	end

	attacker.harm = dmgInfo:GetDamage() / 100
	
	if ply or org.fakePlayer then
		hook_Run("PreHomigradDamage", org.fakePlayer and ent or ply, dmgInfo, hitgroup, ent, attacker.harm, hitBoxs, inputHole)
	end
	
	local dmg_before = dmgInfo:GetDamage()
	org.HGRecentAmputationDamage = {
		time = time,
		damage = dmg_before,
		damageType = dmgtype,
		position = Vector(dmgPos.x, dmgPos.y, dmgPos.z),
		force = Vector(dmgInfo:GetDamageForce().x, dmgInfo:GetDamageForce().y, dmgInfo:GetDamageForce().z),
		attacker = dmgInfo:GetAttacker(),
		inflictor = dmgInfo:GetInflictor()
	}

	local lastPos, hitBoxs, inputHole, outputHole, outputDir, distance, tracePoses = nil,{},{},{},{},nil,nil
	if not ownerDead and boxs then
		if dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT+DMG_SLASH+DMG_CLUB+DMG_GENERIC) then
			lastPos, hitBoxs, inputHole, outputHole, outputDir, distance, tracePoses = hg.organism.Trace(dmgPos, dir, size, maxpen, boxs, pos, sphere, organs, dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT), Trace_Bullet, ent.organism, organs, org.brain or 0, dmgInfo, dir)
		elseif dmgInfo:IsDamageType(DMG_BLAST) then
			hg.organism.BlastTrace(dmgInfo:GetDamagePosition(), (ent:GetPos() - dmgInfo:GetDamagePosition()):Length() / 200, dmg * 2, boxs, organs, Trace_Blast, ent.organism, organs, dmg / 300, dmgInfo)
			hg.organism.AddWoundManual(ent,dmg,vector_origin,angle_zero,math.random(0,ent:GetBoneCount()),CurTime())
		end
	end

	if attacker:IsPlayer() and not (zb and zb.IsKarmaExemptDamage and zb.IsKarmaExemptDamage(dmgInfo)) then
		ent:SetPhysicsAttacker(attacker, 15)
	end

	--\\ rp dopolneniye
	if !inf.ShouldAttackOnce or !inf.attackedOnce then
		if dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT) then
			org.bulletwounds = org.bulletwounds + 1
		end

		if dmgInfo:IsDamageType(DMG_SLASH) then
			if dmgInfo:GetInflictor().slash then
				org.slashwounds = org.slashwounds + 1
			else
				org.stabwounds = org.stabwounds + 1
			end
		end

		if dmgInfo:IsDamageType(DMG_CLUB+DMG_GENERIC) then
			org.bruises = org.bruises + 1
		end

		if dmgInfo:IsDamageType(DMG_BURN) then
			org.burns = org.burns + 1
		end

		if dmgInfo:IsDamageType(DMG_BLAST) then
			org.explosionwounds = org.explosionwounds + 1
		end
	end
	--

	local att = dmgInfo:GetAttacker()
	if true and outputHole and #outputHole > 0 and dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT) then
		local bullet = inf.bullet
		ent.bloodamt = ent.bloodamt or 0
		ent.bloodamt = ent.bloodamt + 1
		
		timer.Simple(0, function()
			if !IsValid(ent) then return end

			/*if IsValid(ent) then
				timer.Create("Blood_burst"..ent:EntIndex(),0.02,1,function()
					if IsValid(ent) and ent.bloodamt then
						net.Start("hg_bloodimpact")
						net.WriteVector(outputHole[#outputHole])
						net.WriteVector(-outputDir)
						net.WriteFloat(dmg)
						net.WriteInt(ent.bloodamt,8)
						net.Broadcast()
						ent.bloodamt = 0
					end
				end)
			end*/
			
			if bullet and true then
				local mul = distance / pen
				bullet.Src = outputHole[#outputHole]
				bullet.Dir = dir:GetNormalized()--outputDir:GetNormalized()
				bullet.Force = bullet.Force * mul
				bullet.Damage = bullet.Damage * mul
				bullet.Num = 1
				bullet.Attacker = att
				bullet.Tracer = 0
				bullet.TracerName = "nil"
				bullet.IgnoreEntity = ent
				bullet.Filter = {ent, ply and ply:InVehicle() and ply:GetVehicle() or nil}
				bullet.penetrated = bullet.penetrated or 0
				bullet.limit_ricochet = bullet.limit_ricochet or 0
				bullet.penetrated = bullet.penetrated + 1
				bullet.limit_ricochet = bullet.limit_ricochet + 1
				bullet.Penetration = distance
				inf:FireLuaBullets(bullet, true)

				local tr = util.QuickTrace(outputHole[#outputHole], -outputDir:GetNormalized() * 10, ent)
				local effectdata1 = EffectData()
				effectdata1:SetOrigin(outputHole[#outputHole])
				effectdata1:SetStart(tr.HitPos)
				effectdata1:SetEntity(inf)
				effectdata1:SetMagnitude(2)
				util.Effect("eff_tracer", effectdata1)
			end

			--[[local ent = ents.Create("prop_physics")
			ent:SetModel("models/props_c17/lampShade001a.mdl")
			ent:SetPos(outputHole[#outputHole])
			ent:Spawn()
			ent:SetSolidFlags(FSOLID_NOT_SOLID)
			ent:GetPhysicsObject():EnableMotion(false)--]]
		end)

	end
	
	local bone = tr.Entity == ent and tr.PhysicsBone
	if not bone then
		local dir = -(dmgPos - (ent:GetPos() + ent:OBBCenter())):GetNormalized()
		local tr = util.QuickTrace(dmgPos, dir * 100)
		bone = tr.PhysicsBone
	end

	-- if tracePoses then
	-- 	local mat = ent:GetBoneMatrix(ent:TranslatePhysBoneToBone(bone))

	-- 	table.insert(tracePoses,1,dmgPos - dir * 100)
	-- 	table.insert(tracePoses,1,dmgPos - dir * 200)

	-- 	local rf = RecipientFilter()
	-- 	if org.owner:IsPlayer() then rf:AddPlayer(org.owner) end
	-- 	if dmgInfo:GetAttacker():IsPlayer() then rf:AddPlayer(dmgInfo:GetAttacker()) end
		
	-- 	local name = dmgInfo:GetAttacker():IsPlayer() and dmgInfo:GetAttacker():Name() or dmgInfo:GetAttacker():GetClass()
	-- 	net.Start("tracePosesSend")
	-- 	net.WriteTable(tracePoses)
	-- 	net.WriteEntity(ent)
	-- 	net.WriteTable(hitBoxs)
	-- 	net.WriteFloat(pen)
	-- 	net.WriteFloat(size)
	-- 	net.WriteInt(ent:TranslatePhysBoneToBone(bone) or 0,32)
	-- 	net.WriteVector(mat:GetTranslation())
	-- 	net.WriteAngle(mat:GetAngles())
	-- 	net.WriteString(ent:GetModel())
	-- 	net.WriteMatrix(ent:GetBoneMatrix(0))
	-- 	net.WriteString(tostring(inf.PrintName or "Unknown"))
	-- 	net.WriteString(tostring(name))
	-- 	net.Send(rf)
	-- end
	
	local dmgPos = dmgInfo:GetDamagePosition()
	local dirCool = dmgInfo:GetDamageForce():GetNormalized()
	local tr = util.QuickTrace(dmgPos, dirCool * 100)
	local len = math.abs(dmgInfo:GetDamageForce():Length())

	local bonename = ent:GetBoneName(ent:TranslatePhysBoneToBone(bone))
	local hitgroup = bonetohitgroup[bonename] or 0
	org.HGRecentAmputationDamage.hitgroup = hitgroup
	--print(dmg_before, 1)
	--if ent:IsRagdoll() then
		if RagdollForceBoneMul[hitgroup] then len = len * RagdollForceBoneMul[hitgroup] end
		if dmgInfo:IsDamageType(DMG_BULLET) and RagdollDamageBoneMul[hitgroup] then
			dmgInfo:ScaleDamage(RagdollDamageBoneMul[hitgroup])
			dmg_before = dmg_before * RagdollDamageBoneMul[hitgroup]
			--I don’t even know, maybe I should remove this again? ^
			--It’s been wrong for us for so long that it’s probably
			--everyone is already used to it
		end
	--end

	if inputHole and #inputHole > 0 and dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT) then
		ent.bloodamt2 = ent.bloodamt2 or 0
		ent.bloodamt2 = ent.bloodamt2 + 1

		timer.Simple(0, function()
			timer.Create("Blood_burst_input"..ent:EntIndex(), 0.02, 1, function()
				if not IsValid(ent) then return end
				net.Start("hg_bloodimpact", true)
				net.WriteVector(inputHole[1])
				net.WriteVector(dir / 2)
				net.WriteFloat(dmg)
				net.WriteInt(ent.bloodamt2, 8)
				net.SendPVS(inputHole[1])
				ent.bloodamt2 = 0
			end)
		end)
	end

	--print(dmg_before, 2)
	local dmgBlood, dmgHurt, instaPain, immobilization = 0, 0, 0, 0
	if not ownerDead then
		dmgBlood, dmgHurt, instaPain, immobilization = hg.organism.DamageTypeAffliction(dmg_before / 12, dmgInfo, ent, org)
	end
	
	local hitbody = #inputHole > 0 or not dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT)
	
	--if hitbody then
	if not ownerDead and not org.superfighter then
		dmgBlood = dmgBlood * 1.5
		local bleed_add = dmgBlood * bleedMul-- / (RagdollDamageBoneMul[hitgroup] or 1)
		--org.bleed = org.bleed + bleed_add
		attacker.harm = attacker.harm + bleed_add / 50
		local hurt_add = dmgHurt * 0.5 * hurtMul
		org.hurtadd = org.hurtadd + hurt_add
		local painadd = dmgHurt * painMul * 1.5
		local instantPainMul = 0.2
		local instant_pain = (instantPainMul or 0) * painadd
		local slow_pain = (1 - (instantPainMul or 0)) * painadd
		
		local instant_pain = instantPainMul * painadd
		local slow_pain = (1 - instantPainMul) * painadd
		org.painadd = org.painadd + slow_pain
		--org.avgpain = org.avgpain + instant_pain
		org.shock = math.min(org.shock + instaPain * shockMul * 4.5 * math.Clamp(pen / 5,1,2), 70)
		org.immobilization = math.min(org.immobilization + immobilization * immobilizationMul, 30)
		org.lasthit = CurTime()
		
		local adrenalineMul = math.min(math.max(1 + org.adrenaline, 1), 1.2)
		local adrenaline = org.adrenaline
		local analgesiaMul = (org.analgesia * 4 + 1)
		local painkillerMul = (org.painkiller * 0.5 + 1)
	
		org.shock_turn = 10 * (!org.otrub and 1 or 0.1)
	
		if org.shock > org.shock_turn * 1.5 * analgesiaMul * painkillerMul then
			local owner = org.owner
			timer.Simple(0, function()
				if not IsValid(owner) then return end
				hg.Fake(owner)
			end)
		end

		if bullet and hg.ammotypeshuy[bullet.AmmoType] and hg.ammotypeshuy[bullet.AmmoType].BulletSettings.tranquilizer
			and org.owner:GetNWFloat("HMCD_ChemicalResistanceUntil", 0) <= CurTime() then
			org.tranquilizer = org.tranquilizer + dmgInfo:GetDamage()
		end

		if dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT+DMG_SLASH+DMG_BURN) then
			org.fearadd = org.fearadd + 0.3
			if IsValid(att) and att.organism and att.organism.fearadd then
				--att.organism.fearadd = att.organism.fearadd + 0.05
			end
		end

		org.fearadd = org.fearadd + hurt_add * 0.5

		if dmgInfo:IsDamageType(DMG_BURN) then
			local bigRand = math.Rand(0.0005,0.0008)
			local smallRand = math.Rand(0.0001,0.0002)
			--org.lungsL[2] = math.min(org.lungsL[2] + bigRand,1)
			--org.lungsR[2] = math.min(org.lungsR[2] + bigRand,1)
			org.lungsL[1] = math.min(org.lungsL[1] + bigRand, 1)
			org.lungsR[1] = math.min(org.lungsR[1] + bigRand, 1)
			hg.organism.input_list.liver(org, nil, smallRand, dmgInfo)
			hg.organism.input_list.stomach(org, nil,smallRand, dmgInfo)
			hg.organism.input_list.intestines(org, nil, smallRand, dmgInfo)
			hg.AddHarmToAttacker(dmgInfo, bigRand, "Burns harm")
			--org.liver = math.min(org.liver + math.Rand(0.0005,0.0008),1) 
			--org.stomach = math.min(org.stomach + math.Rand(0.0005,0.0008),1) 
			--org.trachea = math.min(org.trachea + smallRand, 1)
		end
	elseif not ownerDead then
		local sfd = org.fakePlayer and ent or ply
		if not IsValid(sfd) then return true end
		if sfd:Health() < 0 then
			sfd:Kill() 
			return true --coding is easy :fumo_bounce:
		else
			sfd:SetHealth(sfd:Health()-dmg_before * .15)
		end
	end
	--end
	
	if not ownerDead and not org.otrub and org.adrenalineAdd >= 0 then-- and dmgInfo:IsDamageType(DMG_BULLET + DMG_BLAST + DMG_BUCKSHOT + DMG_SLASH + DMG_CLUB + DMG_BURN) then
		org.owner:AddNaturalAdrenaline(instaPain * 0.75 * (dmgInfo:IsDamageType(DMG_BLAST) and 4 or 1) * (dmgInfo:IsDamageType(DMG_BULLET+DMG_BUCKSHOT) and 4 or 1))
	end
	
	if not ownerDead and (dmgInfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT + DMG_BLAST + DMG_SLASH) or (dmgInfo:IsDamageType(DMG_GENERIC + DMG_VEHICLE + DMG_FALL + DMG_CLUB))) then
		local hook_info = {
			bleed = dmgBlood,
			input_hole = inputHole,
			output_hole = outputHole,
			bone = bone,
			restricted = false,
		}
		
		hook_Run("PreHomigradDamageBulletBleedAdd", org.fakePlayer and ent or ply, org, dmgInfo, hitgroup, attacker.harm, hitBoxs, inputHole, hook_info)
		
		if(!hook_info.restricted)then
			hg.organism.AddWound(ent, tr, bone, dmgInfo, dmgPos, hook_info.bleed, inputHole, outputHole)
		end
	end
	
	if not ownerDead and (ply or org.fakePlayer) then
		applySlashThroatCut(org.fakePlayer and ent or ply, dmgInfo, bonetohitgroup[bonename], attacker.harm)
		hook_Run("HomigradDamage", org.fakePlayer and ent or ply, dmgInfo, bonetohitgroup[bonename], ent, attacker.harm, hitBoxs, inputHole)
	end
	
	attacker.harm = 0

	if dmgInfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT + DMG_BLAST + DMG_SLASH + DMG_CLUB + DMG_GENERIC) then
		local force = dirCool * len
		--print("HIT")
		if ply and ply:Alive() then
			--if ply.lastFake then ply.lastFake = ply.lastFake - len end
			ply.HitBones = ply.HitBones or {}

			if hitgrouptobone[hitgroup] then
				for i,bon in ipairs(hitgrouptobone[hitgroup]) do
					if hitgroup == HITGROUP_STOMACH or hitgroup == HITGROUP_CHEST then dmg = dmg / 2 end
					ply.HitBones[bon] = CurTime() + dmg
				end
			end
			
			hg.AddForceRag(ply, bone, force * 0.5, 0.5)

			if ply.AddForceRag[bone][2] and ply.AddForceRag[bone][2]:Length() > 4500 then --In my opinion, some big values, no?
				if ply.AddForceRag[bone][2]:Length() > 7000 then
					hg.StunPlayer(ply, 0.5)
					hg.LightStunPlayer(ply, 2)
				else
					hg.LightStunPlayer(ply, 2)
				end
			end
		end
		
		if ent:IsRagdoll() then
			local phys = ent:GetPhysicsObjectNum(bone or 0)
			if IsValid(phys) then phys:ApplyForceCenter(dirCool * math.min(ownerDead and len * 0.35 or len, 1500 * phys:GetMass())) end
		end
	end

	if dmgInfo:IsDamageType(DMG_BLAST) then
		hitgroup = table.Random({
			HITGROUP_LEFTARM,
			HITGROUP_RIGHTARM,
			HITGROUP_RIGHTLEG,
			HITGROUP_LEFTLEG,
			HITGROUP_HEAD
		})
	end

	local lend = math.max(0.1, (ent:GetPos() - dmgInfo:GetDamagePosition()):Length())
	local firearmDamage = bit.band(dmgtype, DMG_BULLET + DMG_BUCKSHOT + DMG_SNIPER) > 0
	local blastDamage = bit.band(dmgtype, DMG_BLAST) > 0
	local damageStack = dmg_before / (dmgInfo:IsDamageType(DMG_BULLET) and RagdollDamageBoneMul[hitgroup] or 1)
	damageStack = damageStack * (blastDamage and 200 / lend or 1) * (dmgInfo:IsDamageType(DMG_SLASH+DMG_BULLET+DMG_BLAST+DMG_SNIPER) and 1 or 0) * (ent:IsNPC() and 3 or 1)
	
	org.dmgstack = org.dmgstack or {}
	org.dmgstack[hitgroup] = org.dmgstack[hitgroup] or {}
	local mul = (org.dmgstack[hitgroup][3] or 0) + 1
	org.dmgstack[hitgroup][1] = ((org.dmgstack[hitgroup][2] and (ent.organism.dmgstack[hitgroup][2] + 0.05 * mul) > CurTime()) and ent.organism.dmgstack[hitgroup][1] * ((ent.organism.dmgstack[hitgroup][2] + 0.05 * mul) - CurTime()) / (0.05 * mul) or 0) + damageStack * mul
	org.dmgstack[hitgroup][2] = CurTime()
	org.dmgstack[hitgroup][3] = (org.dmgstack[hitgroup][3] or 0) + damageStack / 500

	local mat = ent:GetBoneMatrix(ent:TranslatePhysBoneToBone(bone))
	local ammoName = istable(bullet) and bullet.AmmoType or IsValid(inf) and istable(inf.Primary) and inf.Primary.Ammo
	local ammoDefinition = ammoName and hg.ammotypeshuy and hg.ammotypeshuy[ammoName]
	local ammoSettings = istable(ammoDefinition) and ammoDefinition.BulletSettings
	local pelletCount = istable(ammoSettings) and tonumber(ammoSettings.NumBullet) or 1
	local shotgunDamage = bit.band(dmgtype, DMG_BUCKSHOT) > 0 or firearmDamage and pelletCount > 1
	local shotgunShot = shotgunDamage and ishgweapon(inf)
	local slashDamage = bit.band(dmgtype, DMG_SLASH) > 0 and bit.band(dmgInfo:GetDamageType(), DMG_SLASH) > 0 and not firearmDamage and not blastDamage
	local slashHeadHit = slashDamage and hitgroup == HITGROUP_HEAD
	local slashLimbHit = slashDamage and hitgrouptolimb[hitgroup] ~= nil
	local headSeverReady = false
	if slashHeadHit then
		local now = CurTime()
		if (org.HGHeadSeverUntil or 0) < now then
			org.HGHeadSeverDamage = 0
			org.HGHeadSeverHits = 0
		end

		local severDamage = math.max(damageStack, 0) * meleeChopPower(inf)
		org.HGHeadSeverDamage = (org.HGHeadSeverDamage or 0) + severDamage
		org.HGHeadSeverHits = (org.HGHeadSeverHits or 0) + 1
		org.HGHeadSeverUntil = now + SLASH_HEAD_SEVER_WINDOW
		headSeverReady = severDamage > 0 and (severDamage >= SLASH_HEAD_SEVER_SINGLE_HIT_THRESHOLD
			or org.HGHeadSeverHits >= SLASH_HEAD_SEVER_MIN_HITS and org.HGHeadSeverDamage >= SLASH_HEAD_SEVER_DAMAGE_THRESHOLD)

		if istable(org.HGRecentAmputationDamage) then
			org.HGRecentAmputationDamage.headSeverReady = headSeverReady
		end
	end

	local limbSeverReady = false
	local chopPower = slashLimbHit and meleeChopPower(inf) or 0
	if chopPower > 0 then
		local threshold = (hitgroup == HITGROUP_LEFTLEG or hitgroup == HITGROUP_RIGHTLEG) and SLASH_LEG_SEVER_DAMAGE_THRESHOLD or SLASH_ARM_SEVER_DAMAGE_THRESHOLD
		local chop = damageStack * chopPower * (inf.slash and 1 or 2)
		if chopPower < 2 and not inf.slash and not (inf.GetAttackType and inf:GetAttackType() == 3) then chop = math.min(chop, threshold * 0.6) end

		org.HGLimbCuts = org.HGLimbCuts or {}
		local cut = org.HGLimbCuts[hitgroup]
		local damage = (cut and cut.expires > CurTime() and cut.damage or 0) + chop
		org.HGLimbCuts[hitgroup] = {damage = damage, expires = CurTime() + SLASH_LIMB_SEVER_WINDOW}
		limbSeverReady = damage >= threshold
	end

	local blastLimbs = {}
	if blastDamage then
		for limb, boneName in pairs(limbs) do
			local limbBone = ent:LookupBone(boneName)
			if limbBone and dmg_before >= ent:GetBonePosition(limbBone):Distance(dmgPos) * BLAST_LIMB_SEVER_DAMAGE_PER_UNIT then
				blastLimbs[#blastLimbs + 1] = limb
			end
		end
	end

	local waistPosition = getWaistPosition(ent)
	local torsoSeverReady = false
	local torsoSlashHit = false
	local torsoShotgunHit = false
	local postArmorBlastDamage = 0
	if not org.torsoamputated and isvector(waistPosition) then
		local modelScale = IsValid(ply) and hg.GetPlayerModelScale and hg.GetPlayerModelScale(ply) or ent:GetNWFloat("ZCModelScale", ent:GetModelScale())
		modelScale = math.Clamp(tonumber(modelScale) or 1, 0.1, 10)
		local contactRadius = TORSO_SEVER_CONTACT_RADIUS * modelScale
		local shotgunContactRadius = SHOTGUN_TORSO_SEVER_CONTACT_RADIUS * modelScale
		torsoSlashHit = slashDamage
			and (hitgroup == HITGROUP_STOMACH or hitgroup == HITGROUP_CHEST)
			and dmgPos:DistToSqr(waistPosition) <= contactRadius * contactRadius
		torsoShotgunHit = shotgunDamage
			and (hitgroup == HITGROUP_STOMACH or hitgroup == HITGROUP_CHEST)
			and dmgPos:DistToSqr(waistPosition) <= shotgunContactRadius * shotgunContactRadius

		if torsoSlashHit then
			local now = CurTime()
			if (org.HGTorsoSeverUntil or 0) < now then
				org.HGTorsoSeverDamage = 0
				org.HGTorsoSeverHits = 0
			end
			local severDamage = math.max(dmg_before, 0)
			org.HGTorsoSeverDamage = (org.HGTorsoSeverDamage or 0) + severDamage
			org.HGTorsoSeverHits = (org.HGTorsoSeverHits or 0) + 1
			org.HGTorsoSeverUntil = now + SLASH_TORSO_SEVER_WINDOW
			torsoSeverReady = (severDamage >= SLASH_TORSO_SEVER_SINGLE_HIT_THRESHOLD
				or org.HGTorsoSeverHits >= SLASH_TORSO_SEVER_MIN_HITS and org.HGTorsoSeverDamage >= SLASH_TORSO_SEVER_DAMAGE_THRESHOLD)
				and meleeChopPower(inf) > 0
		elseif torsoShotgunHit then
			local now = CurTime()
			local shotgunAttacker = dmgInfo:GetAttacker()
			if (org.HGShotgunTorsoSeverUntil or 0) < now or org.HGShotgunTorsoAttacker ~= shotgunAttacker then
				org.HGShotgunTorsoSeverDamage = 0
				org.HGShotgunTorsoSeverHits = 0
			end
			local severDamage = math.max(dmg_before, 0)
			org.HGShotgunTorsoSeverDamage = (org.HGShotgunTorsoSeverDamage or 0) + severDamage
			org.HGShotgunTorsoSeverHits = (org.HGShotgunTorsoSeverHits or 0) + 1
			org.HGShotgunTorsoSeverUntil = now + SHOTGUN_TORSO_SEVER_WINDOW
			org.HGShotgunTorsoAttacker = shotgunAttacker
			torsoSeverReady = severDamage >= SHOTGUN_TORSO_SEVER_SINGLE_HIT_THRESHOLD
				or org.HGShotgunTorsoSeverHits >= SHOTGUN_TORSO_SEVER_MIN_PELLETS and org.HGShotgunTorsoSeverDamage >= (shotgunShot and SHOTGUN_SHOT_TORSO_SEVER_THRESHOLD or SHOTGUN_TORSO_SEVER_DAMAGE_THRESHOLD)
		elseif blastDamage and (not IsValid(inf) or not inf:IsNPC()) then
			postArmorBlastDamage = math.max(dmg_before, 0)
			torsoSeverReady = postArmorBlastDamage >= dmgPos:Distance(waistPosition) * BLAST_TORSO_SEVER_DAMAGE_PER_UNIT
		end
	end

	local hitgroup_max = firearmDamage and (hitgroup == HITGROUP_HEAD and FIREARM_HEAD_GIB_THRESHOLD or FIREARM_LIMB_SEVER_THRESHOLD) or 100
	if shotgunShot and pelletCount > 1 then
		hitgroup_max = math.min(hitgroup_max, ammoSettings.Damage * (hitgroup == HITGROUP_HEAD and SHOTGUN_HEAD_GIB_PELLETS or SHOTGUN_LIMB_SEVER_PELLETS))
	elseif firearmDamage and ammoName and string.find(ammoName, "Slug", 1, true) then
		hitgroup_max = SLUG_SEVER_THRESHOLD
	end
	local amputationAttacker = dmgInfo:GetAttacker()
	local amputationContext = {
		damage = dmg_before,
		damageType = dmgtype,
		hitgroup = hitgroup,
		position = Vector(dmgPos.x, dmgPos.y, dmgPos.z),
		force = Vector(dmgInfo:GetDamageForce().x, dmgInfo:GetDamageForce().y, dmgInfo:GetDamageForce().z),
		attacker = amputationAttacker,
		inflictor = dmgInfo:GetInflictor(),
		headSeverReady = headSeverReady,
		torsoSeverReady = torsoSeverReady,
		torsoPosition = isvector(waistPosition) and Vector(waistPosition.x, waistPosition.y, waistPosition.z) or nil,
		postArmorBlastDamage = postArmorBlastDamage
	}
	local gibForce = hg.GetGibForce(dmgInfo)
	local instant = blastDamage or limbSeverReady or torsoSeverReady or headSeverReady or org.dmgstack[hitgroup][1] >= hitgroup_max
	if torsoSeverReady then
		dmgInfo:SetDamage(math.min(dmgInfo:GetDamage(), 1))
	end

	timer.Create("dmgstack"..org.entindex..(blastDamage and "_blast" or (slashLimbHit or instant) and "_"..hitgroup or ""), instant and 0 or 1, 1, function()
		timer.Simple(0.01, function()
			-- Looked up here, because dying moves the organism to the corpse and resets the player's
			local rag = IsValid(ply) and (IsValid(ply:GetNWEntity("RagdollDeath", ply.FakeRagdoll)) and ply:GetNWEntity("RagdollDeath", ply.FakeRagdoll)) or IsValid(ent) and (ent:IsRagdoll() or ent:IsNPC()) and ent
			local org = rag and rag.organism or ent.organism
			if not org then return end

			for _, limb in ipairs(blastLimbs) do
				hg.organism.AmputateLimb(org, limb, amputationAttacker, amputationContext)
			end

			if torsoSeverReady and hg.organism.SeparateTorso and hg.organism.SeparateTorso(org, amputationAttacker, amputationContext) then
				org.HGTorsoSeverDamage = nil
				org.HGTorsoSeverHits = nil
				org.HGTorsoSeverUntil = nil
				org.HGShotgunTorsoSeverDamage = nil
				org.HGShotgunTorsoSeverHits = nil
				org.HGShotgunTorsoSeverUntil = nil
				org.HGShotgunTorsoAttacker = nil
				return
			end

			if not org.dmgstack or not org.dmgstack[hitgroup] or not org.dmgstack[hitgroup][1] then return end
			if limbSeverReady or firearmDamage and hitgrouptolimb[hitgroup] and org.dmgstack[hitgroup][1] >= hitgroup_max then
				hg.organism.AmputateLimb(org, hitgrouptolimb[hitgroup], amputationAttacker, amputationContext)
			end

			local headAlreadySevered = org.headamputated or (IsValid(org.owner) and org.owner.HGDecapitated)
			local shouldDecapitate = headSeverReady and slashHeadHit and not headAlreadySevered
			if shouldDecapitate and hg.organism.Decapitate and hg.organism.Decapitate(org, amputationAttacker, amputationContext) then
				org.HGHeadSeverDamage = nil
				org.HGHeadSeverHits = nil
				org.HGHeadSeverUntil = nil
				org.dmgstack[hitgroup] = nil -- already empty if the player just died from this
				return
			end

			if !IsValid(rag) then
				org.dmgstack[hitgroup][1] = nil
				org.dmgstack[hitgroup][2] = nil

				return
			end

			if IsValid(ply) and ply:Alive() then
				org.dmgstack[hitgroup][1] = nil
				org.dmgstack[hitgroup][2] = nil

				return
			end

			if org.dmgstack[hitgroup][1] >= hitgroup_max and hitgroup == HITGROUP_HEAD and not headAlreadySevered then
				hg.ExplodeHead(ent, gibForce)

				org.dmgstack[hitgroup][1] = nil
				org.dmgstack[hitgroup][2] = nil
			end
			
			if IsValid(rag) then
				if !rag.bloodsquirted and !rag.headexploded and (hitgroup == HITGROUP_HEAD) and (bit.band(dmgtype, DMG_BULLET + DMG_BUCKSHOT) > 0) and math.random(4) == 1 and org.pulse > 30 then
					rag.bloodsquirted = true

					net.Start("bloodsquirt", true)
					net.WriteEntity(rag)
					net.WriteString(bonename)
					net.WriteMatrix(mat)
					net.WriteVector(dmgPos + dirCool * 2)
					net.WriteVector(-dirCool * 2)
					net.SendPVS(dmgPos)

					if outputHole and #outputHole > 0 then
						net.Start("bloodsquirt", true)
						net.WriteEntity(rag)
						net.WriteString(bonename)
						net.WriteMatrix(mat)
						net.WriteVector(outputHole[1] - dirCool * 2)
						net.WriteVector(dirCool * 2)
						net.SendPVS(outputHole[1])
					end
				end
			end

			org.dmgstack[hitgroup][1] = nil
			org.dmgstack[hitgroup][2] = nil

			if IsValid(org.owner) and org.owner.Alive and org.owner:Alive() then
				org.owner.fullsend = true
				hg.send_bareinfo(org)
			end
		end)
	end)

	--[[if !org.llegamputated and dmgInfo:IsDamageType(DMG_BLAST) then
		hg.organism.AmputateLimb(org, "lleg")
	end

	if !org.rlegamputated and dmgInfo:IsDamageType(DMG_BLAST) then
		hg.organism.AmputateLimb(org, "rleg")
	end

	if !org.larmamputated and dmgInfo:IsDamageType(DMG_BLAST) then
		hg.organism.AmputateLimb(org, "larm")
	end

	if !org.rarmamputated and dmgInfo:IsDamageType(DMG_BLAST) then
		hg.organism.AmputateLimb(org, "rarm")
	end--]]

	dmgInfo:ScaleDamage(dmgInfo:IsDamageType(DMG_BURN) and 0.015 or 0.15)
	
	takeRagdollDamage(ent, dmgInfo)

	if org.isPly then
		hook.Run("Org Think Call", ply, org)
		
		if (not ply:Alive() or not org.alive) and (math.Round(ply:GetInfoNum("hg_deathfadeout", 1)) == 1) then-- or org.otrub or hg.organism.paincheck(org) or (ply:Health() <= 0) then
			if org.skull == 1 then
				--ent:SetNWString("PlayerName", "Unidentifiable person")
			end
			
			ply:ScreenFade(0, color_black, 1, 1)
			ply:ConCommand("soundfade 100 99999")
		end
	end

	-- EFFECT
	if dmgInfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT) then
		if dmgBlood > 1 and #inputHole > 0 then
			net.Start("hg_bloodimpact", true)
			net.WriteVector(dmgPos)
			net.WriteVector(dirCool / 15)
			net.WriteFloat(dmg / 10)
			net.WriteInt(1, 8)
			net.SendPVS(dmgPos)

			--[[if (hitgroup ~= HITGROUP_HEAD) then
				if dmgInfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT) then
					local effdata = EffectData()
					effdata:SetOrigin( dmgPos )
					effdata:SetRadius(0)
					effdata:SetMagnitude(0)
					effdata:SetScale(0)
					util.Effect("BloodImpact",effdata)
				end
			end	]]
		end
	end
	
	if ply and !ply:GetNetVar("headcrab") and (ply.PlayerClassName != "Gordon" or ply.armors.head != "gordon_helmet") and ply.PlayerClassName ~= "headcrabzombie" and ply.PlayerClassName ~= "fastzombie" and ply.PlayerClassName ~= "poisonzombie" then
		local class = dmgInfo:GetAttacker():GetClass()

		if dmgInfo:GetAttacker():IsNPC() and headcrabs[class] then
			local armors = ply:GetNetVar("Armor",{})
			local isHelm = armors["head"] and !hg.armor["head"][armors["head"]].nodrop
			local isMask = armors["face"] and !hg.armor["face"][armors["face"]].nodrop

			if isHelm or isMask then
				hg.DropArmorForce(ply, isHelm and armors["head"] or armors["face"])
				ply.ArmorCD = CurTime() + 5

				return
			end

			ply.PreZombClass = ply.PlayerClassName

			ply:AddHeadcrab(headcrabsmodels[class], headcrabZombieClasses[class])
			
			dmgInfo:GetAttacker():Remove()
		end
	end
	
	return !ent:IsNPC()
end)

hook.Add("CanEquipArmor", "HeadcrabArmorCD", function(ply, armor_name)
	if IsValid(ply) and ((ply.ArmorCD or 0) > CurTime() or ply:GetNetVar("headcrab")) then
		return false
	end
end)

local paintable = {
	[HITGROUP_STOMACH] = function(ply,ent)
		local snd = (ply.painCD and CurTime() < ply.painCD + 10 ) and "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/pain0"..math.random(1,9)..".wav" or "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/mygut02.wav"
		ent:EmitSound(snd,75,ply.VoicePitch)
		ply.painCD = CurTime() + SoundDuration(snd)
		ply.lastPhr = snd
	end,
	[HITGROUP_CHEST] = function(ply,ent)
		local snd = "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/pain0"..math.random(1,9)..".wav"
		ent:EmitSound(snd,75,ply.VoicePitch)
		ply.painCD = CurTime() + SoundDuration(snd)
		ply.lastPhr = snd
	end,
	[HITGROUP_LEFTARM] = function(ply,ent)
		local snd = (ply.painCD and CurTime() < ply.painCD + 10 ) and "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/pain0"..math.random(1,9)..".wav" or "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/myarm0"..math.random(1,2)..".wav"
		ent:EmitSound(snd,75,ply.VoicePitch)
		ply.painCD = CurTime() + SoundDuration(snd)
		ply.lastPhr = snd
	end,
	[HITGROUP_RIGHTARM] = function(ply,ent)
		local snd = (ply.painCD and CurTime() < ply.painCD + 10 ) and "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/pain0"..math.random(1,9)..".wav" or "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/myarm0"..math.random(1,2)..".wav"
		ent:EmitSound(snd,75,ply.VoicePitch)
		ply.painCD = CurTime() + SoundDuration(snd)
		ply.lastPhr = snd
	end,
	[HITGROUP_RIGHTLEG] = function(ply,ent)
		local snd = (ply.painCD and CurTime() < ply.painCD + 10 ) and "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/pain0"..math.random(1,9)..".wav" or "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/myleg0"..math.random(1,2)..".wav"
		ent:EmitSound(snd,75,ply.VoicePitch)
		ply.painCD = CurTime() + SoundDuration(snd)
		ply.lastPhr = snd
	end,
	[HITGROUP_LEFTLEG] = function(ply,ent)
		local snd = (ply.painCD and CurTime() < ply.painCD + 10 ) and "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/pain0"..math.random(1,9)..".wav" or "vo/npc/"..(ThatPlyIsFemale(ply) and "female" or "male").."01/myleg0"..math.random(1,2)..".wav"
		ent:EmitSound(snd,75,ply.VoicePitch)
		ply.painCD = CurTime() + SoundDuration(snd)
		ply.lastPhr = snd
	end,
}

--[[hook.Add("HomigradDamage", "painsounds",function(ply, dmgInfo, hitgroup, ent) -- Example HomigradDamage usage
	--ply.painCD = ply.painCD or 0
	--if paintable[hitgroup] and ply.painCD and ply.painCD < CurTime() and ply.organism and !ply.organism.otrub and ply:Alive() and !ply.organism.holdingbreath then 
	--	paintable[hitgroup](ply,ent)
	--end
end)--	]]

function hg.organism.DamageTypeAffliction(dmg, dmgInfo, ply, org)
	local dmgBlood, dmgHurt, instaPain, immobilization = dmg, dmg, dmg, 0
	
	if dmgInfo:IsDamageType(DMG_VEHICLE + DMG_SHOCK) then
		dmgBlood = (math.random(15) == 1) and dmg / 4 or 0
		dmgHurt = dmg * 1
		instaPain = dmg * 1
	end

	if dmgInfo:IsDamageType(DMG_CRUSH + DMG_FALL) then
		dmgBlood = 0
		dmgHurt = 0
		instaPain = 0
	end

	if dmgInfo:IsDamageType(DMG_GENERIC+DMG_SHOCK+DMG_CRUSH) then
		if dmgInfo:GetInflictor():GetClass() == "trigger_hurt" then
			hg.organism.input_list.brain(org, 1, dmg / 50, dmgInfo)
		end
	end

	if dmgInfo:IsDamageType(DMG_GENERIC+DMG_CLUB) then
		dmgBlood = (math.random(15) == 1) and dmg / 4 or 0
		dmgHurt = dmg * 10
		instaPain = dmg * 6
		immobilization = dmg * 5
	end
	
	if dmgInfo:IsDamageType(DMG_BURN) then
		dmgBlood = 0
		dmgHurt = dmg * 3
		instaPain = dmg * 3
	end

	if dmgInfo:IsDamageType(DMG_BULLET) then
		dmgBlood = dmg * 8
		dmgHurt = dmg * 5
		instaPain = dmg * 5
		immobilization = dmg * 5
	end
	
	if dmgInfo:IsDamageType(DMG_SLASH) then
		dmgBlood = dmg * 12
		dmgHurt = dmg * 8
		instaPain = dmg * 9
		immobilization = dmg * 6
	end
	
	if dmgInfo:IsDamageType(DMG_BUCKSHOT) then
		dmgBlood = dmg * 3
		dmgHurt = dmg * 5
		instaPain = dmg * 3
		immobilization = dmg * 5
	end

	if dmgInfo:IsDamageType(DMG_BLAST) then
		dmgBlood = dmg * 5
		dmgHurt = dmg * 4
		instaPain = dmg * 3
	end
	
	if dmgInfo:IsDamageType(DMG_NERVEGAS) then
		if ply.armors.face == "mask2" or ply.PlayerClassName == "Combine" then
			dmgInfo:ScaleDamage(0)
			dmgBlood = 0
			dmgHurt = 0
			instaPain = 0
		else
			hg.organism.GasDamage(org, dmg, dmgInfo)
			dmgBlood = 0
			dmgHurt = dmg * 5
			instaPain = 0
		end
	end

	if dmgInfo:IsDamageType(DMG_ACID + DMG_POISON) then
		if not (ply.armors.face == "mask2" or ply.PlayerClassName == "Combine") then
			hg.organism.GasDamage(org, dmg, dmgInfo)
		end
		dmgBlood = dmg * 2
		dmgHurt = dmg * 5
		instaPain = dmg * 5
		immobilization = dmg * 5
	end

	if dmgInfo:IsDamageType(DMG_RADIATION) then
		dmg = dmg * 2
		hg.organism.RadDamage(org, dmg, dmgInfo)
	end

	return dmgBlood * 2, dmgHurt, instaPain / 20, immobilization
end

local util_TraceLine = util.TraceLine
local endpos = Vector(0, 0, 0)
local dir, start
local filterEnt
local tr = {
	ignoreworld = true,
	mins = Vector(-3,-3,-3),
	maxs = Vector(3,3,3),
}
local util_TraceHull = util.TraceHull

local function GetTraceDamage(ent, start, dir)
	dir = -(-dir)
	dir:Normalize()
	dir:Mul(512)
	start = -(-start)
	tr.start = start
	endpos:Set(start)
	endpos:Add(dir) --most likely x3
	tr.endpos = endpos
	--tr.filter = ent --gunius
	local traceResult = util_TraceLine(tr)
	if not traceResult.Hit then
		endpos:Set(start)
		endpos:Sub(dir)
		traceResult = util_TraceHull(tr)
	end
	return traceResult
end

hg.GetTraceDamage = GetTraceDamage

--local Organism = hg.organism
local abs = math.abs
takeRagdollDamage = function(ent, dmgInfo)
	if not ent:IsRagdoll() or ent.IsSeveredPart then return end
	local ply = hg.RagdollOwner(ent)
	if not IsValid(ply) or not ply:Alive() then return end
	if ply.organism and ply.organism.godmode then return end
	local traceResult = GetTraceDamage(ent, dmgInfo:GetDamagePosition(), dmgInfo:GetDamageForce())

	if traceResult.Hit then
		local bone = traceResult.PhysicsBone
		local hitgroup
		local bonename = ent:GetBoneName(ent:TranslatePhysBoneToBone(bone))
		if bonetohitgroup[bonename] ~= nil then hitgroup = bonetohitgroup[bonename] end
		--if RagdollDamageBoneMul[hitgroup] then dmgInfo:ScaleDamage(RagdollDamageBoneMul[hitgroup]) end
		if RagdollForceBoneMul[hitgroup] then dmgInfo:SetDamageForce(dmgInfo:GetDamageForce() * RagdollForceBoneMul[hitgroup]) end
		
		local org = ply.organism
		if dmgInfo:GetInflictor():IsWeapon() and not dmgInfo:IsDamageType(DMG_CRUSH) then
			if hitgroup == HITGROUP_LEFTARM then
				if IsValid(ent.ConsLH) then
					ent.ConsLH:Remove()
					ent.ConsLH = nil
				end
			end

			if hitgroup == HITGROUP_RIGHTARM then
				if IsValid(ent.ConsRH) then
					ent.ConsRH:Remove()
					ent.ConsRH = nil
				end
			end
		end
	end
	
	--if not dmgInfo:IsDamageType(DMG_CRUSH) then
	--	ply:SetHealth(ply:Health() - dmgInfo:GetDamage())
	--	if ply:Health() <= 0 and ply:Alive() then timer.Simple(0,function() if ply:Alive() then ply:Kill() end end) end
	--end
end

hg.takeRagdollDamage = takeRagdollDamage

local bleedSurfaces = { -- https://developer.valvesoftware.com/wiki/Material_surface_properties
	["boulder"] = true,
	["gravel"] = true,
	["rock"] = true,
	["concrete"] = true,
	["chain"] = true,
	["chainlink"] = true,
	["metalgrate"] = true,
	["glass"] = true,
	["glassbottle"] = true,
	["pottery"] = true,
	["combine_Metal"] = true,
	["cavern_rock"] = true,
	["glassfloor"] = true,
	["asphalt"] = true,
	["clay"] = true,
	["brokenglass"] = true,
	["boncretegrit"] = true,
	["glass_breakable"] = true
}

local function velocityDamage(ent, data)
	local speed = (data.OurOldVelocity - data.TheirOldVelocity):Length()
	if speed < 350 then return end
	if data.HitEntity.Throwable then return end
	
	if !data.HitEntity:IsWorld() and data.HitEntity.lasttouched and data.HitEntity.lasttouched[ent] then
		if data.HitEntity.lasttouched[ent] + 0.5 > CurTime() then
			return
		end
	end

	data.HitEntity.lasttouched = data.HitEntity.lasttouched or {}
	data.HitEntity.lasttouched[ent] = CurTime()

	--print(data.HitObject:GetEntity():IsWorld())
	local dmg = speed / 5350 * data.DeltaTime * ((IsValid(data.HitObject) && !data.HitObject:GetEntity():IsWorld()) && math.min(data.HitObject:GetMass() / 20, 1) || 1)
	dmg = dmg * math.abs(data.OurOldVelocity:GetNormalized():Dot(data.HitNormal))
	if !data.HitObject:GetEntity():IsWorld() && !data.HitObject:GetEntity():IsRagdoll() then
		--dmg = dmg * math.max(data.HitObject:GetMass()*(speed/50000),5)
	end
	
	if !ent.organism then return end
	if dmg * 20 < 0.1 then return end
	dmg = dmg * 1.5

	dmg = math.min(dmg, 5)

	local bone
	for i = 0, ent:GetPhysicsObjectCount() do
		local phys = ent:GetPhysicsObjectNum(i)
		if phys == data.PhysObject then
			bone = i
		end
	end

	local dmgInfo = DamageInfo()
	dmgInfo:SetDamage(dmg * 20)
	local surfaceType = util.GetSurfacePropName(data["TheirSurfaceProps"])
	--[[if surfaceType and surfaceType ~= nil and bleedSurfaces[surfaceType] then
		--print(surfaceType)
		--print(bleedSurfaces[surfaceType])
		dmgInfo:SetDamageType(DMG_SLASH)
	else]]
		dmgInfo:SetDamageType(DMG_CRUSH)
	--end
	local att = data.HitObject:GetEntity():GetPhysicsAttacker(15)
	att = IsValid(att) and att or ent:GetPhysicsAttacker(15)
	dmgInfo:SetAttacker(IsValid(att) and att or IsValid(dmgInfo:GetAttacker()) and dmgInfo:GetAttacker() or game.GetWorld())
	-- att is NULL when nobody caused the impact, e.g. a plain fall
	local harm = dmgInfo:GetDamage() / 15
	if IsValid(att) then att.harm = harm end
	-- 100 is kil
	
	local ply = hg.RagdollOwner(ent)

	local traceResult = GetTraceDamage(ent, data.HitPos, -(data.OurOldVelocity - data.TheirOldVelocity))
	
	if not bone then
		bone = tr.PhysicsBone
	end

	if IsValid(att) and att:IsPlayer() and att.organism and att.organism.fear and att.organism.fear < 0 then
		att.organism.fear = 0
	end


	local hitgroup
	local bonename = ent:GetBoneName(ent:TranslatePhysBoneToBone(bone or 0))
	
	if bonetohitgroup[bonename] ~= nil then hitgroup = bonetohitgroup[bonename] end
	if RagdollDamageBoneMul[hitgroup] then dmgInfo:ScaleDamage(RagdollDamageBoneMul[hitgroup]) end

	local org = ent.organism
	if org.godmode then return end
	org.fearadd = org.fearadd + dmg * 0.5

	if not org.superfighter then
		if hitgroup == HITGROUP_LEFTLEG and (dmg * 3 > 0.25) then hg.organism.input_list.llegup(org, bone, dmg * 1 * math.Rand(1, 2), dmgInfo) end--org.lleg = math.min(org.lleg + dmg, 1) end
		if hitgroup == HITGROUP_RIGHTLEG and (dmg * 3 > 0.25) then hg.organism.input_list.rlegup(org, bone, dmg * 1 * math.Rand(1, 2), dmgInfo) end
		if hitgroup == HITGROUP_LEFTARM and (dmg * 2 > 0.2) then hg.organism.input_list.larmup(org, bone, dmg * 1 * math.Rand(1, 2), dmgInfo) end
		if hitgroup == HITGROUP_RIGHTARM and (dmg * 2 > 0.2) then hg.organism.input_list.rarmup(org, bone, dmg * 1 * math.Rand(1, 2), dmgInfo) end
		if hitgroup == HITGROUP_CHEST and (dmg * 3 > 0.25) then hg.organism.input_list.chest(org, bone, dmg * 3, dmgInfo) end
		if hitgroup == HITGROUP_STOMACH and (dmg * 3 > 0.25) then hg.organism.input_list.pelvis(org, bone, dmg * 3, dmgInfo) end
		local physAng = data.PhysObject:GetAngles()
		
		if hitgroup == HITGROUP_STOMACH and physAng:Forward():Dot(data.HitNormal) > 0.6 then hg.organism.input_list.spine1(org, bone, dmg * (math.random(3) > 1 and 1 or 0) * 3, dmgInfo) end --| AND WHY IS OUR BACK BROKEN FROM FALLING ON THE CHEST OR Stomach...
		if hitgroup == HITGROUP_CHEST and physAng:Forward():Dot(data.HitNormal) > 0.6 then hg.organism.input_list.spine2(org, bone, dmg * (math.random(3) > 1 and 1 or 0) * 3, dmgInfo) end


		--print(dmg * 3, dmg * 80)
		if surfaceType and surfaceType ~= nil and bleedSurfaces[surfaceType] and (dmg * 3 > 0.17) and math.random(2) == 2 then
			hg.organism.AddWoundManual(ent,dmg*5,vector_origin,angle_zero,bone,CurTime() + (dmg * 250))
			--PrintTable(org.wounds)
		end
		--print(dmg)
		if dmg > 0.2 then
			org.internalBleed = org.internalBleed + (dmg * 2.5) 
		end

		org.owner:AddNaturalAdrenaline( math.min( dmg * 0.5, 4) )

		if hitgroup == HITGROUP_HEAD then
			local hadhelmet = org.owner.armors and org.owner.armors["head"] != nil
			
			hg.organism.input_list.skull(org, bone, dmg * 6 * (hadhelmet and 0.2 or 1), dmgInfo)
			
			org.consciousness = math.Approach(org.consciousness, 0, dmg * 20 * (hadhelmet and 0.2 or 1))
			
			local neckIntact = org.spine3 < hg.organism.fake_spine3
			if neckIntact and math.random(4) == 1 then
				hg.organism.input_list.spine3(org, bone, dmg * 3 * (hadhelmet and 0.5 or 1), dmgInfo)
			end
			if dmg * 10 > 0.5 and !hadhelmet then
				org.otrub = true
				org.shock = org.shock + 10
			end

			if neckIntact and org.spine3 >= hg.organism.fake_spine3 and IsValid(ply) and ply:IsPlayer() and ply:Alive() then
				hg.BreakNeck(ent)
			end
		end
	else
		local sfd = org.fakePlayer and ent or ply
		if not IsValid(sfd) then return end
		if sfd:Health() > 0 then
			sfd:SetHealth(sfd:Health()-dmg * 1)
		else
			sfd:Kill() 
			return
		end
	end

	hook_Run("HomigradDamage", ent, dmgInfo, hitgroup, ent, harm, {}, {})
	
	if org.isPly and ply then
		hook.Run("Org Think Call", ply, org)
		
		if (not ply:Alive() or not org.alive) and (math.Round(ply:GetInfoNum("hg_deathfadeout", 1)) == 1) then-- or org.otrub or hg.organism.paincheck(org) or (ply:Health() <= 0) then
			if org.skull == 1 then
				--ent:SetNWString("PlayerName", "Unidentifiable person")
			end
			
			ply:ScreenFade(0, color_black, 1, 1)
			ply:ConCommand("soundfade 100 99999")
		end
	end

	timer.Create("send_info_org"..ent:EntIndex(),0.01,1,function()
		if !IsValid(ent) then return end

		hg.send_bareinfo(org)

		if IsValid(ply) and ply.Alive and ply:Alive() then
			ply.fullsend = true
			hg.send_organism(org, ply)
		end
	end)

	if IsValid(att) then att.harm = 0 end

	local dmghuy = dmg * 20

	if not org.superfighter then
		org.painadd = org.painadd + dmghuy
		org.shock = org.shock + dmghuy
	else
		dmghuy = dmghuy * 0.5
	end

	--if dmghuy >= 1 then
	--	ply:SetHealth(ply:Health() - dmghuy)
	--	if ply:Health() <= 0 and ply:Alive() then ply:Kill() end
	--end
end

function hg.BreakNeck(ent)
	if !IsValid(ent) or ent.organism and ent.organism.godmode then return end

	local ply = ent:IsRagdoll() and hg.RagdollOwner(ent) or ent
	ent.organism.spine3 = 1
	if ply:IsPlayer() and ply:Alive() then ply:Kill() end

	ent:EmitSound("neck_snap_01.wav", 60, 100, 1, CHAN_AUTO)
	local target = ent
	
	timer.Simple(0.1, function()
		if not IsValid(target) then return end

		local ent = target:IsRagdoll() and target or target:GetNWEntity("RagdollDeath")

		if IsValid(ent) then
			ent:RemoveInternalConstraint(ent:TranslateBoneToPhysBone(ent:LookupBone("ValveBiped.Bip01_Head1")))

			local spine = ent:TranslateBoneToPhysBone(ent:LookupBone("ValveBiped.Bip01_Spine2"))
			local head = ent:TranslateBoneToPhysBone(ent:LookupBone("ValveBiped.Bip01_Head1"))

			local pspine = ent:GetPhysicsObjectNum(spine)
			local phead = ent:GetPhysicsObjectNum(head)

			local lpos, lang = WorldToLocal(phead:GetPos() + phead:GetAngles():Forward() * -2 + phead:GetAngles():Up() * -1.5, angle_zero, pspine:GetPos(), pspine:GetAngles())
			
			phead:SetPos(pspine:GetPos() + pspine:GetAngles():Forward() * 12.9 + pspine:GetAngles():Right() * -1)

			local cons = constraint.AdvBallsocket(ent, ent, spine, head, lpos, nil, 0, 0, -55, -90, -50, 55, 35, 50, 0, 0, 0, 0, 0)
		end
	end)
end

hook.Add("OnAmputateLimb", "amputate_cuffs", function(org, ent, limb)
	if (limb == "larm" or limb == "rarm") and (org.handcuffed and ent:GetNetVar("handcuffed", false)) then
		if ent.handcuffs then
			if IsValid(ent.handcuffs[1]) then ent.handcuffs[1]:Remove() end
			if IsValid(ent.handcuffs[2]) then ent.handcuffs[2]:Remove() end
			ent.handcuffed = false
		end

		local ply = hg.RagdollOwner(ent)
		org.handcuffed = false
		ent:SetNetVar("handcuffed", false)
		if ply then ply:SetNetVar("handcuffed", false) end

		local cuffs = ents_Create("weapon_handcuffs")
		cuffs:SetPos(ent:GetPos())
		cuffs.IsSpawned = true
		cuffs.init = true
		cuffs:Spawn()
	end
end)

hook.Add("OnAmputateLimb", "amputate_flashlight", function(org, ent, limb)
	local inv = ent:GetNetVar("Inventory", {})
	if limb == "larm" and inv["Weapons"] and inv["Weapons"]["hg_flashlight"] and ent:GetNetVar("flashlight", false) then
		local flashlight = ents.Create("hg_flashlight")
		flashlight:SetPos(ent:EyePos())
		flashlight:SetAngles(ent:EyeAngles())
		flashlight:Spawn()
		flashlight:SetNetVar("enabled", ent:GetNetVar("flashlight",false))
		local phys = ent:GetPhysicsObject()
		if IsValid(phys) then
			phys:ApplyForceCenter(ent:GetAimVector() * 150 * phys:GetMass())
		end
		ent:SetNetVar("flashlight",false)
		inv["Weapons"]["hg_flashlight"] = nil
		ent:SetNetVar("Inventory", inv)
	end
end)

hg.velocityDamage = velocityDamage

hook.Add("Ragdoll Collide", "organism", function(ragdoll, data)
	if ragdoll == data.HitEntity then return end
	if data.DeltaTime < 0.25 then return end
	if not ragdoll:IsRagdoll() then return end
	if data.HitEntity:IsPlayerHolding() then return end
	velocityDamage(ragdoll, data)
	--if data.Speed < 250 then return end
	--if data.HitEntity:IsPlayer() then hg.Fake(data.HitEntity) end
end)

hook.Add("Player Spawn", "huyhuyhuy22", function(ply)
	if OverrideSpawn then return end

	--local wnds = table.Copy(ply.wounds)
	--local artwnds = table.Copy(ply.arterialwounds)
	ply.HitBones = {}
	ply.AddForceRag = {}

	ply.wounds = nil
	ply.arterialwounds = nil

	ply.wounds = {}
	ply.arterialwounds = {}
end)

hook.Add("Player Getup", "huyhhgss", function(ply)
	if ply.callback_physics then ply:RemoveCallback("PhysicsCollide",ply.callback_physics) ply.callback_physics = nil end
	
	ply.callback_physics = ply:AddCallback("PhysicsCollide",function(ply,data)
		if data.HitEntity:IsPlayerHolding() then return end
		if ply:GetGroundEntity() == data.HitEntity then return end
		if data.TheirOldVelocity:Length() < 50 then return end
		--if data.DeltaTime < 0.25 then return end
		local vel = data.TheirOldVelocity
		
		local needed = (data.HitEntity:IsRagdoll() and 200 or 4000)
		local force = vel:Length() * (data.HitObject:GetEntity():GetPhysicsObject():GetMass() / 24)
		if (force) > needed then 
			if ply:IsBerserk() then -- unstoppable
				return
			end
			local ent = data.HitObject:GetEntity()
			if ent:IsRagdoll() and hg.RagdollOwner(ent) then
				local attacker = hg.RagdollOwner(ent)
				hook.Run("ZC_SomeoneGetFallBy",attacker,ply)
				--attacker.Guilt = attacker.Guilt or 0
				--attacker.Guilt = attacker.Guilt < 4 and 5 or attacker.Guilt 
				--print(attacker.Guilt)
			end
			timer.Simple(0, function()
				hg.LightStunPlayer(ply,math.min(force / needed,4)) 
			end)
		end
	end)
end)

--local PLAYER = FindMetaTable("PLAYER")
--function PLAYER:ApplyPain(number)
	--self.organism.painadd = self.organism.painadd + number
--end

function hg.VehicleHitFunc(ent, tr, bullet, details)
	local maxdmg = 0
	local stopDist

	for i, detail in pairs(details) do
		local lpos, lang, mins, maxs = detail.lpos, detail.lang, detail.mins, detail.maxs

		if detail.boxcalc then
			lpos, lang, mins, maxs = detail.boxcalc(ent)
		end
		
		if !lpos then continue end

		local pos, ang = LocalToWorld(lpos, lang, ent:GetPos(), ent:GetAngles())

		local hitpos, hitnormal, frac = util.IntersectRayWithOBB(tr.HitPos, tr.Normal * 1000, pos, ang, mins, maxs)
		
		debugoverlay.BoxAngles(pos, mins, maxs, ang, 1, color_white)
		debugoverlay.Line(tr.HitPos, tr.HitPos + tr.Normal * 1000, 1, color_white, true)
		
		if hitpos then
			maxdmg = math.max(maxdmg, detail.dmgmul)
			if detail.penetration >= (bullet.Penetration or 5) then
				stopDist = math.min(stopDist or math.huge, tr.HitPos:Distance(hitpos))
			end

			-- maybe some other effects
		end
	end
	
	return stopDist, maxdmg
end

local defaultEngineMins = Vector(-25, -35, -8)
local defaultEngineMaxs = Vector(35, 35, 35)
local defaultEngineOffset = Vector(65, 0, 0)
hg.vehicledetails = {
	["prop_vehicle_prisoner_pod"] = {},
	["default"] = {
		{
			name = "engine",
			dmgmul = 1, -- how much to damage the vehicle
			penetration = 20, -- will be penetrated with calibers higher than this (damage will still apply)
			boxcalc = function(ent)
				-- we need to calculate the approximate position of the engine
				-- it is usually between 2 front wheels, so let's search for them

				local engineoffset = lpos
				if ent.IsGlideVehicle then
					if ent.wheelCount >= 2 then
						local w1 = ent.wheels[1]
						local w2 = ent.wheels[2]

						local middle = (w2:GetPos() - w1:GetPos()) * 0.5 + w1:GetPos()

						local lpos, _ = WorldToLocal(middle, angle_zero, ent:GetPos(), ent:GetAngles())
					
						engineoffset = lpos
					end
				end

				-- not a glide vehicle, skip to defaults
				return engineoffset, angZero, defaultEngineMins, defaultEngineMaxs
			end
		},
	},
	["gtav_infernus"] = {
		{
			name = "engine",
			dmgmul = 1,
			penetration = 20,
			lpos = Vector(-65, 0, 5),
			lang = Angle(0, 0, 0),
			mins = Vector(-25, -35, -12),
			maxs = Vector(35, 35, 10)
		},
	},
	["gtav_dukes"] = {
		{
			name = "engine",
			dmgmul = 1,
			penetration = 20,
			lpos = Vector(65, 0, 0),
			lang = Angle(0, 0, 0),
			mins = Vector(-25, -35, -12),
			maxs = Vector(35, 35, 10)
		},
	},
}

hook.Add("Think", "jajaja", function()
	if hg_developer:GetBool() then
		for i, ent in pairs(ents.GetAll()) do
			if !ent:IsVehicle() then continue end
			
			local details = hg.GetVehicleDetails(ent)

			if details then
				for i, detail in pairs(details) do
					local lpos, lang, mins, maxs = detail.lpos, detail.lang, detail.mins, detail.maxs
					
					if detail.boxcalc then
						lpos, lang, mins, maxs = detail.boxcalc(ent)
					end

					if !lpos then continue end

					local pos, ang = LocalToWorld(lpos, lang, ent:GetPos(), ent:GetAngles())
										
					debugoverlay.BoxAngles(pos, mins, maxs, ang, 0.1, color_white)
				end
			end
		end
	end
end)

function hg.GetVehicleDetails(ent)
	return hg.vehicledetails[ent:GetClass()] or hg.vehicledetails["default"]
end

function hg.VehiclePenetration(ent, tr, bullet)
	local details = hg.GetVehicleDetails(ent)
	
	return hg.VehicleHitFunc(ent, tr, bullet, details)
end
