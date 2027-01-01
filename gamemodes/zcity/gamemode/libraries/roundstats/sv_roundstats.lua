--[[
	Round stats: sends one JSON report per round to the stats collector.

	The module only records what happens. Kill credit is the game's own (the XP system's rule:
	the player with the most harm in zb.HarmDone). The collector applies every other rule.

	server.cfg:  zb_stats_key "<key>"   (required, nothing is sent without it)
	Optional:    zb_stats_url, zb_stats_server_id, zb_stats_min_humans, zb_stats_enabled
	Console:     zb_stats_test

	Damage is Z-City harm scaled so that zb.MaximumHarm = 100. Distances are metres. Times are seconds.
	Every hook runs in pcall and returns nothing, so it cannot change gameplay.
]]

if not SERVER then return end

zb = zb or {}
hg = hg or {}
zb.RoundStats = zb.RoundStats or {}
local RS = zb.RoundStats
RS.SCHEMA = 2

local cvEnabled = CreateConVar("zb_stats_enabled", "1", FCVAR_NONE, "Send round statistics at round end.", 0, 1)
local cvURL = CreateConVar("zb_stats_url", "https://gm.flatgrass.xyz/roundstats/api/rounds", FCVAR_PROTECTED, "Stats collector URL.")
local cvKey = CreateConVar("zb_stats_key", "", FCVAR_PROTECTED, "Stats collector key. Nothing is sent until this is set.")
local cvServerId = CreateConVar("zb_stats_server_id", "main", FCVAR_NONE, "Server name in stats reports.")
local cvMinHumans = CreateConVar("zb_stats_min_humans", "2", FCVAR_NONE, "Skip rounds with fewer human players.", 0, 128)

local UNIT_TO_M = 0.01905
local HEAL_GAP_SECONDS = 2 -- heal ticks closer than this are one application
local MED_BASES = { "weapon_bandage_sh", "weapon_hg_medicine_base" }

local function words(s) local t = {} for w in string.gmatch(s, "%S+") do t[#t + 1] = w end return t end

-- Per-player numbers, sent under these names.
local COUNTS = words("lives hits hits_taken headshots shots_fired bullet_hits")
local AMOUNTS = words("damage_dealt damage_taken damage_self damage_npcs damage_from_npcs damage_from_world time_alive_s")

---------------------------------------------------------------------------
-- helpers
---------------------------------------------------------------------------

local function log(msg) MsgC(Color(120, 200, 255), "[RoundStats] ", color_white, tostring(msg), "\n") end

local lastError = 0
local function safe(where, fn)
	return function(...)
		local ok, err = pcall(fn, ...)
		if not ok and SysTime() - lastError > 5 then
			lastError = SysTime()
			ErrorNoHalt("[RoundStats] " .. where .. ": " .. tostring(err) .. "\n")
		end
	end
end

local function num(x)
	x = tonumber(x) or 0
	if x ~= x or x == math.huge or x == -math.huge then return 0 end
	return x
end
local function r2(x) return math.Round(num(x), 2) end
local function vecArr(v) return isvector(v) and { math.Round(v.x), math.Round(v.y), math.Round(v.z) } or nil end
local function count(set) local n = 0 for _ in pairs(set) do n = n + 1 end return n end
local function add(t, k, v) t[k] = (t[k] or 0) + v end
local function rounded(t) local o = {} for k, v in pairs(t) do o[k] = r2(v) end return o end

local HITGROUPS = {}
for name, id in pairs({ generic = HITGROUP_GENERIC, head = HITGROUP_HEAD, chest = HITGROUP_CHEST, stomach = HITGROUP_STOMACH,
	left_arm = HITGROUP_LEFTARM, right_arm = HITGROUP_RIGHTARM, left_leg = HITGROUP_LEFTLEG, right_leg = HITGROUP_RIGHTLEG,
	gear = HITGROUP_GEAR }) do
	HITGROUPS[id] = name
end

local DAMAGE_TYPES = {
	{ DMG_BULLET, "bullet" }, { DMG_BUCKSHOT, "buckshot" }, { DMG_BLAST, "explosion" }, { DMG_BURN, "fire" },
	{ DMG_SLOWBURN, "fire" }, { DMG_SLASH, "slash" }, { DMG_CLUB, "blunt" }, { DMG_FALL, "fall" }, { DMG_VEHICLE, "vehicle" },
	{ DMG_CRUSH, "crush" }, { DMG_POISON, "poison" }, { DMG_NERVEGAS, "poison" }, { DMG_PARALYZE, "poison" },
	{ DMG_SHOCK, "shock" }, { DMG_DROWN, "drown" }, { DMG_ACID, "acid" }, { DMG_RADIATION, "radiation" },
	{ DMG_DISSOLVE, "dissolve" }, { DMG_SONIC, "sonic" }, { DMG_ENERGYBEAM, "energy" }, { DMG_PLASMA, "plasma" },
}
local function damageType(dt)
	if not isnumber(dt) or dt == 0 then return "generic" end
	for _, p in ipairs(DAMAGE_TYPES) do
		if p[1] and bit.band(dt, p[1]) ~= 0 then return p[2] end
	end
	return "other"
end

local function sid(ply)
	if not IsValid(ply) or not ply:IsPlayer() then return nil end
	if ply:IsBot() then return "BOT_" .. ply:Nick() end
	return ply:SteamID64() or ("UID_" .. ply:UserID())
end

local function character(ply)
	local ent = hg.GetCurrentCharacter and hg.GetCurrentCharacter(ply)
	return IsValid(ent) and ent or ply
end

-- The player behind a body: the player, their fake ragdoll, or an entity with their organism.
local function victimOf(ent)
	if not IsValid(ent) then return nil end
	if ent:IsPlayer() then return ent end
	local owner = hg.RagdollOwner and hg.RagdollOwner(ent)
	if IsValid(owner) and owner:IsPlayer() then return owner end
	owner = ent.organism and ent.organism.owner
	if IsValid(owner) and owner:IsPlayer() then return owner end
end

-- The player responsible for damage: also follows owners of thrown and fired entities.
local function attackerOf(ent)
	local ply = victimOf(ent)
	if ply or not IsValid(ent) then return ply end
	for _, candidate in ipairs({ zb.ResolveGuiltPlayer and zb.ResolveGuiltPlayer(ent) or false, ent.GetOwner and ent:GetOwner() or false,
		ent.GetPhysicsAttacker and ent:GetPhysicsAttacker(5) or false }) do
		if IsValid(candidate) and candidate:IsPlayer() then return candidate end
	end
end

local function sourceLabel(ent)
	if not IsValid(ent) or ent:IsWorld() then return "world" end
	return ((ent:IsNPC() or ent:IsNextBot()) and "npc:" or "env:") .. ent:GetClass()
end

local function weaponOf(dmgInfo, attacker)
	local source = zb.GetGuiltDamageSource and zb.GetGuiltDamageSource(attacker, dmgInfo)
	if isstring(source) and source ~= "damage" then return source end -- kick, jumpkick, taser, fentanyl
	local inflictor = dmgInfo:GetInflictor()
	if IsValid(inflictor) and not inflictor:IsPlayer() and not inflictor:IsRagdoll() then return inflictor:GetClass() end
	local wep = IsValid(attacker) and attacker:GetActiveWeapon()
	return IsValid(wep) and wep:GetClass() or "unknown"
end

-- The game's own credit (same rule as the XP system): the player with the most harm in zb.HarmDone.
local function mostHarm(victim, skipSelf)
	local best, most = nil, 0
	for ent, harm in pairs(zb.HarmDone and zb.HarmDone[victim] or {}) do
		if IsValid(ent) and not (skipSelf and ent == victim) and num(harm) > most then best, most = ent, num(harm) end
	end
	return best
end

local function roundSide(ply)
	local mode = CurrentRound and CurrentRound()
	local sides = istable(mode) and mode.saved and mode.saved.roundTeams
	if sides and sides[ply] and ply:Team() ~= TEAM_SPECTATOR then
		return sides[ply], mode.TeamNames and mode.TeamNames[sides[ply]]
	end
	return ply:Team()
end

local function roleOf(ply)
	local profession = ply.Profession
	local side, name = roundSide(ply)
	return {
		team = side, team_name = name or team.GetName(side),
		traitor = zb.IsTraitorLike and zb.IsTraitorLike(ply) == true or ply.isTraitor == true,
		main_traitor = ply.MainTraitor == true or nil, gunner = ply.isGunner == true or nil, police = ply.isPolice == true or nil,
		subrole = isstring(ply.SubRole) and ply.SubRole or nil,
		profession = (isstring(profession) or isnumber(profession)) and tostring(profession) or nil,
		class = isstring(ply.PlayerClassName) and ply.PlayerClassName or nil,
	}
end

-- Modes clear roles on death and at round end, so fill gaps from an earlier snapshot.
local function mergeRole(newer, older)
	for k, v in pairs(older or {}) do
		if newer[k] == nil then newer[k] = v end
	end
	return newer
end

local function roleCompact(r)
	return r and { team = r.team, traitor = r.traitor, subrole = r.subrole, profession = r.profession, class = r.class,
		police = r.police, gunner = r.gunner } or nil
end

---------------------------------------------------------------------------
-- round state
---------------------------------------------------------------------------

local function getRec(cur, ply)
	local id = sid(ply)
	if not id then return nil end
	local rec = cur.players[id]
	if not rec then
		local role = roleOf(ply)
		rec = {
			id = id, steamid = ply:IsBot() and "BOT" or ply:SteamID(), bot = ply:IsBot(), usergroup = ply:GetUserGroup(),
			joined_late = cur.ready == true, role_start = role, was_traitor = role.traitor, karma_start = tonumber(ply.Karma),
			hitgroups_dealt = {}, hitgroups_taken = {}, dmgtypes_dealt = {}, dmgtypes_taken = {}, weapons = {},
		}
		for _, k in ipairs(COUNTS) do rec[k] = 0 end
		for _, k in ipairs(AMOUNTS) do rec[k] = 0 end
		cur.players[id] = rec
	end
	rec.name = ply:Nick()
	return rec
end

local function startLife(cur, rec)
	rec.life_start, rec.lives = CurTime(), rec.lives + 1
	cur.life[rec.id] = { attackers = {} }
end

local function endLife(rec, now)
	if not rec.life_start then return end
	rec.time_alive_s = rec.time_alive_s + math.max(0, now - rec.life_start)
	rec.life_start = nil
end

local function entryOf(t, key, fields)
	t[key] = t[key] or fields
	return t[key]
end

local function event(cur, kind, ply, by, extra)
	local e = { t = r2(CurTime() - cur.start_ct), type = kind, player = sid(ply), by = sid(by) }
	for k, v in pairs(extra or {}) do e[k] = v end
	cur.events[#cur.events + 1] = e
	if IsValid(ply) then getRec(cur, ply) end
end

local function activeRound() return zb.ROUND_STATE == 1 and RS.cur or nil end

function RS.StartRound()
	RS.WrapEndRound()
	local mode = CurrentRound and CurrentRound()
	local cur = {
		id = string.format("%s-%d-%06x", os.date("!%Y%m%dT%H%M%S"), (zb.Roundscount or 0) + 1, math.random(0, 0xFFFFFF)),
		started = os.time(), start_ct = CurTime(), map = game.GetMap(), mode_type = zb.CROUND,
		mode = istable(mode) and mode.name or tostring(zb.CROUND), mode_name = istable(mode) and mode.PrintName or nil,
		submode = istable(mode) and isstring(mode.Type) and mode.Type or nil, round_on_map = (zb.Roundscount or 0) + 1,
		time_limit = istable(mode) and tonumber(mode.ROUND_TIME) or tonumber(zb.ROUND_TIME),
		homicide = istable(mode) and (mode.name == "hmcd" or mode.name == "fear" or mode.base == "hmcd") or false,
		players = {}, life = {}, pairs = {}, heals = {}, cpr = {}, deaths = {}, events = {}, pending = {}, npc_damage = {},
	}
	local teams = {}
	for _, ply in ipairs(player.GetAll()) do
		if ply:Team() ~= TEAM_SPECTATOR then
			local rec = getRec(cur, ply)
			if ply:Alive() then startLife(cur, rec) end
			teams[rec.role_start.team] = true
			cur.has_traitors = cur.has_traitors or rec.was_traitor
		end
	end
	cur.multi_team = count(teams) > 1
	cur.ready = true
	RS.cur = cur
end

---------------------------------------------------------------------------
-- damage and shots
---------------------------------------------------------------------------

function RS.OnDamage(victimEnt, dmgInfo, hitgroup, ent, harm)
	local cur = activeRound()
	harm = num(harm)
	if not cur or not dmgInfo or not dmgInfo.GetAttacker or harm <= 0 then return end

	local maxHarm = num(zb.MaximumHarm) > 0 and num(zb.MaximumHarm) or 10
	local amount, now = harm / maxHarm * 100, CurTime()
	local attackerEnt = dmgInfo:GetAttacker()
	local attacker = attackerOf(attackerEnt)
	local body = IsValid(victimEnt) and victimEnt or ent
	local victim = victimOf(body)
	-- Only the player or their current fake ragdoll counts; an old corpse can point at a player who respawned.
	if victim and body ~= victim and body ~= character(victim) then victim = nil end
	local dtype, group = damageType(dmgInfo:GetDamageType()), HITGROUPS[hitgroup] or "generic"
	local head, bullet = group == "head", dtype == "bullet" or dtype == "buckshot"

	if victim and victim:Alive() then
		local vrec = getRec(cur, victim)
		local life = entryOf(cur.life, vrec.id, { attackers = {} })
		vrec.damage_taken = vrec.damage_taken + amount
		vrec.hits_taken = vrec.hits_taken + 1
		add(vrec.hitgroups_taken, group, amount)
		add(vrec.dmgtypes_taken, dtype, amount)

		local key = attacker and sid(attacker) or sourceLabel(attackerEnt)
		local entry = entryOf(life.attackers, key, { damage = 0, hits = 0, player = attacker ~= nil })
		entry.damage, entry.hits, entry.last_t = entry.damage + amount, entry.hits + 1, now
		entry.hitgroup, entry.dtype = group, dtype

		if not attacker then
			if string.sub(key, 1, 4) == "npc:" then
				vrec.damage_from_npcs = vrec.damage_from_npcs + amount
			else
				vrec.damage_from_world = vrec.damage_from_world + amount
			end
			return
		end
		local arec = getRec(cur, attacker)
		if attacker == victim then
			arec.damage_self = arec.damage_self + amount
			return
		end

		local weapon = weaponOf(dmgInfo, attacker)
		entry.weapon, entry.role, entry.pos = weapon, roleOf(attacker), character(attacker):GetPos()
		entry.dist = character(attacker):WorldSpaceCenter():Distance(character(victim):WorldSpaceCenter()) * UNIT_TO_M

		arec.damage_dealt = arec.damage_dealt + amount
		arec.hits = arec.hits + 1
		if head then arec.headshots = arec.headshots + 1 end
		if bullet then arec.bullet_hits = arec.bullet_hits + 1 end
		add(arec.hitgroups_dealt, group, amount)
		add(arec.dmgtypes_dealt, dtype, amount)
		cur.pairs[arec.id] = cur.pairs[arec.id] or {}
		for _, t in ipairs({ entryOf(arec.weapons, weapon, { shots = 0, hits = 0, damage = 0, headshots = 0 }),
			entryOf(cur.pairs[arec.id], vrec.id, { hits = 0, damage = 0, headshots = 0 }) }) do
			t.hits, t.damage = t.hits + 1, t.damage + amount
			if head then t.headshots = t.headshots + 1 end
		end
		return
	end

	-- Damage to NPCs and nextbots (coop, zombie and defense modes).
	if not attacker or not IsValid(body) or not (body:IsNPC() or body:IsNextBot()) then return end
	local arec = getRec(cur, attacker)
	arec.damage_npcs = arec.damage_npcs + amount
	if bullet then arec.bullet_hits = arec.bullet_hits + 1 end
	local w = entryOf(arec.weapons, weaponOf(dmgInfo, attacker), { shots = 0, hits = 0, damage = 0, headshots = 0 })
	w.hits, w.damage = w.hits + 1, w.damage + amount
	add(entryOf(cur.npc_damage, body, {}), arec.id, amount)
end

function RS.OnShot(ent, data)
	local cur = activeRound()
	local shooter = cur and ((istable(data) and attackerOf(data.Attacker)) or attackerOf(ent))
	if not shooter then return end
	local rec = getRec(cur, shooter)
	rec.shots_fired = rec.shots_fired + 1
	local wep = (IsValid(ent) and ent:IsWeapon()) and ent or shooter:GetActiveWeapon()
	if IsValid(wep) then
		local w = entryOf(rec.weapons, wep:GetClass(), { shots = 0, hits = 0, damage = 0, headshots = 0 })
		w.shots = w.shots + 1
	end
end

---------------------------------------------------------------------------
-- deaths
---------------------------------------------------------------------------

function RS.ResolveDeath(entry)
	if entry.resolved then return end
	entry.resolved = true
	local cur = entry.cur
	local vrec = cur.players[entry.victim]
	if not vrec then return end

	local attackers = {}
	for id, a in pairs(entry.life and entry.life.attackers or {}) do
		attackers[#attackers + 1] = {
			id = id, player = a.player, damage = r2(a.damage), hits = a.hits, seconds_ago = r2(entry.time - a.last_t),
			hitgroup = a.hitgroup, damage_type = a.dtype, weapon = a.weapon, role = roleCompact(a.role), pos = vecArr(a.pos),
			distance_m = a.dist and r2(a.dist),
		}
	end
	table.sort(attackers, function(x, y) return x.damage > y.damage end)

	local killer = mostHarm(entry.ply)
	cur.deaths[#cur.deaths + 1] = {
		t = r2(entry.time - cur.start_ct), victim = vrec.id, victim_name = vrec.name, victim_role = roleCompact(entry.victim_role),
		victim_pos = entry.victim_pos, attackers = attackers, engine_attacker = entry.engine_attacker, engine_source = entry.engine_source,
		disconnected = (vrec.disconnected_at and math.abs(vrec.disconnected_at - entry.time) < 1) or nil,
		killer = (IsValid(killer) and killer ~= entry.ply) and sid(killer) or nil,
		killer_name = (IsValid(killer) and killer ~= entry.ply) and killer:Nick() or nil,
		suicide = (IsValid(killer) and killer == entry.ply) or nil,
	}
end

function RS.OnPlayerDeath(victim, inflictor, attacker)
	local cur = activeRound()
	local vrec = cur and IsValid(victim) and getRec(cur, victim)
	if not vrec then return end
	local now = CurTime()
	vrec.role_end = mergeRole(roleOf(victim), vrec.role_start)
	vrec.was_traitor = vrec.was_traitor or vrec.role_end.traitor
	endLife(vrec, now)

	local engineAttacker = attackerOf(attacker)
	local entry = {
		cur = cur, ply = victim, victim = vrec.id, time = now, life = cur.life[vrec.id], victim_role = vrec.role_end,
		victim_pos = vecArr(character(victim):GetPos()), engine_attacker = engineAttacker and sid(engineAttacker) or nil,
		engine_source = (not engineAttacker) and sourceLabel(attacker) or nil,
	}
	cur.life[vrec.id] = nil
	cur.pending[#cur.pending + 1] = entry
	-- The game decides kill credit 0.1 s after death (experience library); look at the same moment.
	timer.Simple(0.1, safe("ResolveDeath", function() RS.ResolveDeath(entry) end))
end

function RS.OnPlayerSpawn(ply)
	-- Z-City calls Spawn() with OverrideSpawn set when a player gets up from their ragdoll; that is not a new life.
	local cur = activeRound()
	if OverrideSpawn or not cur or ply:Team() == TEAM_SPECTATOR then return end
	local rec = getRec(cur, ply)
	endLife(rec, CurTime())
	startLife(cur, rec)
end

function RS.OnDisconnect(ply)
	local cur = activeRound()
	local rec = cur and cur.players[sid(ply)]
	if not rec then return end
	rec.disconnected, rec.disconnected_at = true, CurTime()
	endLife(rec, CurTime())
end

function RS.OnNPCKilled(npc, attacker)
	local cur = activeRound()
	if not cur then return end
	local top, most = nil, 0
	for id, dmg in pairs(cur.npc_damage[npc] or {}) do
		if dmg > most then top, most = id, dmg end
	end
	cur.npc_damage[npc] = nil
	event(cur, "npc_kill", nil, attackerOf(attacker), { npc = IsValid(npc) and npc:GetClass() or nil, top_damage = top })
end

---------------------------------------------------------------------------
-- injuries
---------------------------------------------------------------------------

function RS.OnAmputate(org, ent, limb, attacker)
	local cur = activeRound()
	local victim = cur and (victimOf(ent) or (org and IsValid(org.owner) and org.owner:IsPlayer() and org.owner))
	if victim and victim:Alive() then event(cur, "amputation", victim, attackerOf(attacker), { limb = tostring(limb) }) end
end

function RS.OnThroatCut(owner, org, dmgInfo)
	local cur = activeRound()
	local victim = cur and victimOf(owner)
	if victim then event(cur, "throat_cut", victim, dmgInfo and dmgInfo.GetAttacker and attackerOf(dmgInfo:GetAttacker())) end
end

function RS.OnKnockout(owner)
	local cur = activeRound()
	if cur and IsValid(owner) and owner:IsPlayer() then event(cur, "knockout", owner, mostHarm(owner, true)) end
end

function RS.OnWake(owner)
	local cur = activeRound()
	if cur and IsValid(owner) and owner:IsPlayer() then event(cur, "wake", owner) end
end

---------------------------------------------------------------------------
-- healing
---------------------------------------------------------------------------

-- Supplies used, in items' worth (1.0 = one full item), from the drop in the weapon's modeValues.
local function suppliesUsed(wep, before)
	local after = istable(wep.modeValues) and wep.modeValues or {}
	local defs = istable(wep.modeValuesdef) and wep.modeValuesdef or {}
	local used = 0
	for k, b in pairs(before) do
		local a = tonumber(after[k]) or 0
		if b > a then
			local cap = istable(defs[k]) and tonumber(defs[k][1]) or nil
			used = used + (b - a) / ((cap and cap > 0) and cap or b)
		end
	end
	return used
end

function RS.RecordHeal(wep, healer, target, before, result)
	local cur = activeRound()
	if not cur or not IsValid(wep) or not IsValid(healer) or not healer:IsPlayer() then return end
	local used = suppliesUsed(wep, before)
	local patient = (used > 0 or result == true) and victimOf(target)
	if not patient then return end
	local hrec, prec, now = getRec(cur, healer), getRec(cur, patient), CurTime()
	local h = entryOf(cur.heals, hrec.id .. "|" .. prec.id .. "|" .. wep:GetClass(), { healer = hrec.id, patient = prec.id,
		item = wep:GetClass(), applications = 0, supplies = 0, first_t = now - cur.start_ct })
	if not h.last_ct or now - h.last_ct > HEAL_GAP_SECONDS then h.applications = h.applications + 1 end
	h.last_ct, h.supplies = now, h.supplies + used
end

-- Every medical item derives from a base with SWEP:Heal; wrap Heal on each instance. The original always runs.
local medicalClasses = {}
local function isMedical(class)
	if medicalClasses[class] == nil then
		medicalClasses[class] = false
		for _, base in ipairs(MED_BASES) do
			if class == base or (weapons.IsBasedOn and weapons.IsBasedOn(class, base)) then medicalClasses[class] = true end
		end
	end
	return medicalClasses[class]
end

local function wrapMedical(wep)
	if not IsValid(wep) or wep.ZBStatsHealWrapped or not isfunction(wep.Heal) then return end
	local original = wep.Heal
	wep.ZBStatsHealWrapped = true
	wep.Heal = function(self, target, ...)
		local before = RS.cur and {} or nil
		for k, v in pairs(before and istable(self.modeValues) and self.modeValues or {}) do
			if isnumber(v) then before[k] = v end
		end
		local healer = self:GetOwner()
		local a, b, c, d = original(self, target, ...)
		if before then safe("RecordHeal", RS.RecordHeal)(self, healer, target, before, a) end
		return a, b, c, d
	end
end

function RS.OnEntityCreated(ent)
	if IsValid(ent) and isMedical(ent:GetClass()) then timer.Simple(0, safe("wrapMedical", function() wrapMedical(ent) end)) end
end

-- Fired from weapon_hands_sh for each CPR compression.
function RS.OnCPR(medic, patientEnt, heartRestarted)
	local cur = activeRound()
	local patient = cur and IsValid(medic) and medic:IsPlayer() and victimOf(patientEnt)
	if not patient or patient == medic then return end
	local mrec, prec = getRec(cur, medic), getRec(cur, patient)
	local c = entryOf(cur.cpr, mrec.id .. "|" .. prec.id, { medic = mrec.id, patient = prec.id, compressions = 0,
		hearts_restarted = 0, first_t = r2(CurTime() - cur.start_ct) })
	c.compressions = c.compressions + 1
	if heartRestarted then c.hearts_restarted = c.hearts_restarted + 1 end
end

---------------------------------------------------------------------------
-- round end
---------------------------------------------------------------------------

-- Runs right before the mode's EndRound, while roles and teams are still assigned.
function RS.SnapshotEnd(cur)
	if cur.end_snapshot then return end
	cur.end_snapshot, cur.end_ct, cur.ended = true, CurTime(), os.time()
	for _, entry in ipairs(cur.pending) do safe("ResolveDeath", RS.ResolveDeath)(entry) end

	local mode = CurrentRound and CurrentRound()
	cur.mode_table = mode
	if istable(mode) and isfunction(mode.CheckAlivePlayers) and isfunction(zb.CheckWinner) then
		local ok, alive = pcall(mode.CheckAlivePlayers, mode)
		if ok and istable(alive) then
			cur.alive_by_side = {}
			for side, list in pairs(alive) do
				if istable(list) then cur.alive_by_side[tostring(side)] = table.Count(list) end
			end
			local ok2, _, winner = pcall(zb.CheckWinner, zb, alive)
			if ok2 then cur.winner = winner end
		end
	end

	for _, ply in ipairs(player.GetAll()) do
		local rec = cur.players[sid(ply)]
		if rec then
			rec.alive_at_end, rec.team_end, rec.karma_end = ply:Alive(), roundSide(ply), tonumber(ply.Karma)
			if ply:Alive() then
				rec.incapacitated_at_end = zb.CanActivelyParticipate and not zb:CanActivelyParticipate(ply) or nil
				rec.role_end = mergeRole(roleOf(ply), rec.role_start)
				rec.was_traitor = rec.was_traitor or rec.role_end.traitor
			end
		end
	end
end

function RS.WrapEndRound()
	if not isfunction(zb.EndRound) or zb.EndRound == RS.WrappedEndRound then return end
	local original = zb.EndRound
	RS.WrappedEndRound = function(self, ...)
		if RS.cur and zb.ROUND_STATE == 1 then safe("SnapshotEnd", RS.SnapshotEnd)(RS.cur) end
		return original(self, ...)
	end
	zb.EndRound = RS.WrappedEndRound
end

-- The winner as the mode names it.
local function winnerLabel(cur, mode, winner)
	if winner == nil then return nil end
	if winner == false then return "draw" end
	if winner == 3 then return "nobody" end
	if cur.homicide and cur.has_traitors then return winner == 1 and "traitors" or "innocents" end
	local name = istable(mode) and istable(mode.TeamNames) and mode.TeamNames[winner]
	if istable(name) then name = name.name end
	if isstring(name) then return name end
	name = team.GetName(winner)
	return (isstring(name) and name ~= "") and name or ("team " .. tostring(winner))
end

local function list(t, fn)
	local out = {}
	for k, v in pairs(t) do out[#out + 1] = fn(k, v) end
	return out
end

local function buildPayload(cur)
	local humans, teamsSeen = 0, {}
	local players = list(cur.players, function(_, rec)
		if not rec.bot then humans = humans + 1 end
		local roleEnd = rec.role_end or rec.role_start
		teamsSeen[rec.role_start.team], teamsSeen[roleEnd.team] = rec.role_start.team_name, roleEnd.team_name
		local p = {
			steamid64 = rec.id, steamid = rec.steamid, name = rec.name, bot = rec.bot, usergroup = rec.usergroup,
			joined_late = rec.joined_late, disconnected = rec.disconnected or false, team_start = rec.role_start.team,
			team_end = rec.team_end, role_start = rec.role_start, role_end = roleEnd, was_traitor = rec.was_traitor,
			alive_at_end = rec.alive_at_end or false, incapacitated_at_end = rec.incapacitated_at_end or false,
			karma_start = rec.karma_start and r2(rec.karma_start), karma_end = rec.karma_end and r2(rec.karma_end),
			damage_by_hitgroup_dealt = rounded(rec.hitgroups_dealt), damage_by_hitgroup_taken = rounded(rec.hitgroups_taken),
			damage_by_type_dealt = rounded(rec.dmgtypes_dealt), damage_by_type_taken = rounded(rec.dmgtypes_taken),
			weapons = list(rec.weapons, function(class, w)
				return { weapon = class, shots = w.shots, hits = w.hits, damage = r2(w.damage), headshots = w.headshots }
			end),
		}
		for _, k in ipairs(COUNTS) do p[k] = rec[k] end
		for _, k in ipairs(AMOUNTS) do p[k] = r2(rec[k]) end
		return p
	end)

	local pairsOut = {}
	for a, row in pairs(cur.pairs) do
		for v, p in pairs(row) do
			pairsOut[#pairsOut + 1] = { attacker = a, victim = v, damage = r2(p.damage), hits = p.hits, headshots = p.headshots }
		end
	end
	local teams = {}
	for id, name in pairs(teamsSeen) do
		if isnumber(id) then teams[tostring(id)] = name end
	end

	return {
		schema = RS.SCHEMA, type = "round",
		server = { id = cvServerId:GetString(), hostname = GetHostName(), max_players = game.MaxPlayers(), version = hg.Version },
		round = {
			id = cur.id, started_at = cur.started, ended_at = cur.ended or os.time(),
			duration_s = r2(math.max(0, (cur.end_ct or CurTime()) - cur.start_ct)), time_limit_s = cur.time_limit,
			map = cur.map, mode = cur.mode, mode_name = cur.mode_name, mode_type = cur.mode_type, submode = cur.submode,
			round_on_map = cur.round_on_map, homicide = cur.homicide, has_traitors = cur.has_traitors or false,
			team_based = cur.multi_team or false, alive_by_side = cur.alive_by_side, teams = teams,
			winner = { side = isnumber(cur.winner) and cur.winner or nil, label = winnerLabel(cur, cur.mode_table, cur.winner) },
			player_count = #players, human_count = humans, max_harm = num(zb.MaximumHarm) > 0 and num(zb.MaximumHarm) or 10,
		},
		players = players, deaths = cur.deaths, events = cur.events, pairs = pairsOut,
		heals = list(cur.heals, function(_, h)
			return { healer = h.healer, patient = h.patient, item = h.item, applications = h.applications, supplies = r2(h.supplies),
				first_t = r2(h.first_t) }
		end),
		cpr = list(cur.cpr, function(_, c) return c end),
	}, humans
end

---------------------------------------------------------------------------
-- sending
---------------------------------------------------------------------------

-- callback(ok, info) runs once: on a response, a failure, or a 45 s timeout.
function RS.Post(json, callback)
	local url, key = string.Trim(cvURL:GetString()), cvKey:GetString()
	if url == "" or key == "" then return callback(false, "zb_stats_url or zb_stats_key is not set") end
	local done = false
	local function finish(ok, info)
		if done then return end
		done = true
		callback(ok, info)
	end
	local sent = HTTP({
		url = url, method = "POST", type = "application/json", body = json, timeout = 20,
		headers = { Authorization = "Bearer " .. key, ["X-ZStats-Schema"] = tostring(RS.SCHEMA) },
		success = function(code, body)
			finish(code >= 200 and code < 300, "HTTP " .. code .. (code >= 300 and (": " .. string.sub(tostring(body or ""), 1, 200)) or ""))
		end,
		failed = function(reason) finish(false, tostring(reason)) end,
	})
	if sent == false then finish(false, "HTTP() refused the request") end
	timer.Simple(45, function() finish(false, "no response after 45s") end)
end

function RS.Send(json, id, isRetry)
	if not cvEnabled:GetBool() or cvKey:GetString() == "" or string.Trim(cvURL:GetString()) == "" then return end
	RS.Post(json, function(ok, info)
		if ok then return end
		log("couldn't send round " .. id .. " (" .. info .. ")" .. (isRetry and "" or ", trying again in 60s"))
		if not isRetry then timer.Simple(60, function() RS.Send(json, id, true) end) end
	end)
end

function RS.EndRound()
	local cur = RS.cur
	if not cur then return end
	RS.cur = nil
	RS.SnapshotEnd(cur)
	for _, entry in ipairs(cur.pending) do safe("ResolveDeath", RS.ResolveDeath)(entry) end
	for _, rec in pairs(cur.players) do endLife(rec, cur.end_ct) end
	-- Other ZB_EndRound hooks still change karma (round-survival bonus); build the report on the next tick.
	timer.Simple(0, safe("Finish", function() RS.Finish(cur) end))
end

function RS.Finish(cur)
	for _, ply in ipairs(player.GetAll()) do
		local rec = cur.players[sid(ply)]
		if rec and tonumber(ply.Karma) then rec.karma_end = tonumber(ply.Karma) end
	end
	local payload, humans = buildPayload(cur)
	zb.Experience.SaveRound(payload)
	local json = humans >= cvMinHumans:GetInt() and util.TableToJSON(payload)
	if json then RS.Send(json, cur.id) end
end

---------------------------------------------------------------------------
-- hooks and commands
---------------------------------------------------------------------------

for name, fn in pairs({
	ZB_StartRound = RS.StartRound, ZB_EndRound = RS.EndRound, HomigradDamage = RS.OnDamage, EntityFireBullets = RS.OnShot,
	PlayerDeath = RS.OnPlayerDeath, PlayerSpawn = RS.OnPlayerSpawn, PlayerDisconnected = RS.OnDisconnect,
	OnNPCKilled = RS.OnNPCKilled, OnAmputateLimb = RS.OnAmputate, HG_ThroatCut = RS.OnThroatCut, HG_OnOtrub = RS.OnKnockout,
	HG_OnWakeOtrub = RS.OnWake, ZB_PlayerCPR = RS.OnCPR, OnEntityCreated = RS.OnEntityCreated,
	Initialize = RS.WrapEndRound, InitPostEntity = RS.WrapEndRound,
}) do
	hook.Add(name, "ZB_RoundStats", safe(name, function(...) fn(...) end))
end

-- Lua refresh: pick up the round system and medical items that already exist.
RS.WrapEndRound()
for _, ent in ipairs(ents.GetAll()) do
	if IsValid(ent) and ent:IsWeapon() and isMedical(ent:GetClass()) then safe("wrapMedical", wrapMedical)(ent) end
end

concommand.Add("zb_stats_test", function(ply)
	if IsValid(ply) and not zb.HasAccess(ply, "staff server config") then return end
	local function reply(msg)
		if IsValid(ply) then ply:ChatPrint("[RoundStats] " .. msg) else log(msg) end
	end
	local ping = { schema = RS.SCHEMA, type = "ping", server = { id = cvServerId:GetString(), hostname = GetHostName() }, time = os.time() }
	RS.Post(util.TableToJSON(ping), function(ok, info) reply(ok and ("collector answered: " .. info) or ("test failed: " .. info)) end)
end)
