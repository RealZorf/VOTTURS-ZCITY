local Dynamic = {}
zb.DynamicSpawns = Dynamic

local PLAYER_HULL_MINS = Vector(-16, -16, 0)
local PLAYER_HULL_MAXS = Vector(16, 16, 72)
local SPAWN_MASK = bit.bor(MASK_PLAYERSOLID, CONTENTS_PLAYERCLIP)
local WATER_MASK = bit.bor(CONTENTS_WATER, CONTENTS_SLIME)
local UP = Vector(0, 0, 2)
local STEP = Vector(0, 0, 18)
local DOWN = Vector(0, 0, 80)
local EYES = Vector(0, 0, 64)
local MAX_LINK_SQR = 1536 * 1536
local MAX_LINK_TESTS = 2400
local sliceEnd
local function checkpoint()
	if sliceEnd and SysTime() >= sliceEnd then coroutine.yield() end
end

local PLAYER_STARTS = {
	"info_player_deathmatch", "info_player_combine", "info_player_rebel",
	"info_player_counterterrorist", "info_player_terrorist", "info_player_teamspawn",
	"info_player_red", "info_player_blue", "gmod_player_start"
}

local function shuffle(tbl)
	for i = #tbl, 2, -1 do
		local j = math.random(i)
		tbl[i], tbl[j] = tbl[j], tbl[i]
	end
end

local function vectorKey(vec)
	return string.format("%.2f:%.2f:%.2f", vec.x, vec.y, vec.z)
end

local function extractSpawnPoint(point)
	if isvector(point) then return point end
	if istable(point) and isvector(point.pos) then
		return point.pos
	end
end

local function clearPath(a, b, filter)
	checkpoint()
	local tr = util.TraceHull({
		start = a, endpos = b, mins = PLAYER_HULL_MINS, maxs = PLAYER_HULL_MAXS,
		mask = SPAWN_MASK, filter = filter
	})
	return not tr.StartSolid and not tr.AllSolid and not tr.Hit
end

local function groundAt(pos, filter, depth)
	checkpoint()
	local tr = util.TraceLine({
		start = pos + STEP, endpos = pos - depth, mask = SPAWN_MASK, filter = filter
	})
	if not tr.Hit or tr.StartSolid or tr.AllSolid or tr.HitSky or tr.HitNoDraw then return end
	if tr.HitTexture == "**empty**" or tr.HitNormal.z < 0.7 then return end
	if IsValid(tr.Entity) and not tr.Entity:IsWorld() then return end
	if bit.band(tr.Contents or 0, CONTENTS_PLAYERCLIP) ~= 0 then return end

	local floor = tr.HitPos + UP
	if bit.band(util.PointContents(floor), WATER_MASK) ~= 0 then return end
	return floor
end

local function safePoint(pos, filter)
	if not isvector(pos) or not util.IsInWorld(pos) then return end
	local floor = groundAt(pos, filter, DOWN)
	if not floor or not util.IsInWorld(floor + EYES) then return end
	if clearPath(floor, floor, filter) then return floor end
end

local function canWalk(a, b, filter)
	local distance = a:Distance(b)
	if math.abs(a.z - b.z) > distance * 0.65 then return false end
	if not clearPath(a, b, filter) then return false end
	local steps = math.ceil(distance / 64)
	for i = 1, steps - 1 do
		local pos = a + (b - a) * (i / steps)
		if not groundAt(pos, filter, STEP) then return false end
	end
	return true
end

local function collectReachable(filter, randomOnly)
	local points, pending, seen = {}, {}, {}
	local function add(list, raw)
		local pos = safePoint(extractSpawnPoint(raw), filter)
		if not pos then return end
		local key = vectorKey(pos)
		if seen[key] then return end
		seen[key] = true
		list[#list + 1] = pos
	end

	for _, name in ipairs({"Spawnpoint", "HMCD_TDM_T", "HMCD_TDM_CT"}) do
		for _, point in ipairs(zb.GetMapPoints(name) or {}) do add(points, point) end
		if name == "Spawnpoint" and #points > 0 then break end
	end
	if #points == 0 then
		for _, class in ipairs(PLAYER_STARTS) do
			for _, ent in ipairs(ents.FindByClass(class)) do add(points, ent:GetPos()) end
		end
	end
	if #points == 0 then
		for _, ent in ipairs(ents.FindByClass("info_player_start")) do add(points, ent:GetPos()) end
	end
	if #points == 0 then add(points, zb:GetRandomSpawn()) end
	if #points == 0 then return points end

	local generated = zb.GetMapPoints("RandomSpawns", true) or {}
	shuffle(generated)
	for i = 1, math.min(#generated, 500) do add(pending, generated[i]) end
	shuffle(points)
	local mapSpawns = #points

	local tests = 0
	local index = 1
	while index <= #points and #pending > 0 and tests < MAX_LINK_TESTS do
		checkpoint()
		local origin = points[index]
		for i = #pending, 1, -1 do
			local pos = pending[i]
			if origin:DistToSqr(pos) <= MAX_LINK_SQR then
				tests = tests + 1
				if canWalk(origin, pos, filter) then
					points[#points + 1] = pos
					pending[i] = pending[#pending]
					pending[#pending] = nil
				end
				if tests >= MAX_LINK_TESTS then break end
			end
		end
		index = index + 1
	end

	if #points < 12 then
		local count = #points
		for _, radius in ipairs({1200, 600, 256, 128}) do
			for i = 1, count do
				local origin = points[i]
				for j = 1, 8 do
					local angle = j * math.pi / 4
					local pos = safePoint(origin + Vector(math.cos(angle), math.sin(angle), 0) * radius, filter)
					if pos and not seen[vectorKey(pos)] and canWalk(origin, pos, filter) then
						seen[vectorKey(pos)] = true
						points[#points + 1] = pos
					end
				end
			end
			if #points >= 12 then break end
		end
	end
	if randomOnly and #points - mapSpawns >= 12 then return {unpack(points, mapSpawns + 1)} end
	return points
end

local function buildFormation(anchor, size, filter, offsets)
	local slots = {anchor}
	for _, cell in ipairs(offsets) do
		if #slots >= size then break end
		local pos = safePoint(anchor + Vector(cell[1] * 48, cell[2] * 48, 0), filter)
		if pos and canWalk(anchor, pos, filter) then slots[#slots + 1] = pos end
	end
	return slots
end

local function available(pos, reserved)
	for _, other in ipairs(reserved) do
		if math.abs(pos.x - other.x) < 36 and math.abs(pos.y - other.y) < 36 and math.abs(pos.z - other.z) < 74 then
			return false
		end
	end
	return true
end

local function sightCost(pair)
	if not pair.checked then
		checkpoint()
		local tr = util.TraceLine({start = pair.a + EYES, endpos = pair.b + EYES, mask = MASK_SOLID_BRUSHONLY})
		if not tr.Hit then pair.cost = pair.cost + 650 end
		pair.checked = true
	end
	return pair.cost
end

local function chooseTeams(formations, count)
	if #formations <= count then return formations end
	if count == 1 then return {formations[math.random(#formations)]} end
	local pairsByIndex = {}
	local best, bestCost = nil, math.huge
	for i, slots in ipairs(formations) do
		checkpoint()
		pairsByIndex[i] = {}
		for j = i + 1, #formations do
			local a, b = slots[1], formations[j][1]
			local dist = a:Distance(b)
			local penalty = math.max(1200 - dist, 0) * 4 + math.max(dist - 3500, 0)
			local pair = {dist = dist, cost = penalty, a = a, b = b}
			pairsByIndex[i][j] = pair
			if count == 2 then
				local bonus = math.min(dist, 3500) * 0.3
				if penalty - bonus < bestCost and sightCost(pair) - bonus < bestCost then
					bestCost = pair.cost - bonus
					best = {slots, formations[j]}
				end
			end
		end
	end

	if count == 2 then return best end
	for i = 1, #formations - 2 do
		for j = i + 1, #formations - 1 do
			checkpoint()
			local ab = pairsByIndex[i][j]
			for k = j + 1, #formations do
				local ac, bc = pairsByIndex[i][k], pairsByIndex[j][k]
				local nearest = math.min(ab.dist, ac.dist, bc.dist)
				local spread = math.max(ab.dist, ac.dist, bc.dist) - nearest
				local bonus = math.min(nearest, 3500) * 0.3
				if ab.cost + ac.cost + bc.cost + spread - bonus < bestCost then
					local cost = sightCost(ab) + sightCost(ac) + sightCost(bc) + spread - bonus
					if cost < bestCost then
						bestCost = cost
						best = {formations[i], formations[j], formations[k]}
					end
				end
			end
		end
	end
	return best
end

local function planOpening(players, points)
	local members, order, teamIndex = {}, {}, {}
	local size = 0
	for _, ply in ipairs(players) do
		local id = ply:Team()
		if not members[id] then
			members[id] = {}
			order[#order + 1] = id
			teamIndex[id] = #order
		end
		local group = members[id]
		group[#group + 1] = ply
		size = math.max(size, #group)
	end

	shuffle(points)
	local offsets = hg.spiralGrid(4)
	local full, partial = {}, {}
	for i = 1, math.min(#points, 40) do
		local slots = buildFormation(points[i], #points < #order and #players or size, players, offsets)
		local list = #slots >= size and full or partial
		list[#list + 1] = slots
	end

	table.sort(partial, function(a, b) return #a > #b end)
	local choices = {}
	for _, slots in ipairs(full) do choices[#choices + 1] = slots end
	for _, slots in ipairs(partial) do
		if #choices >= #order then break end
		choices[#choices + 1] = slots
	end
	local teams = chooseTeams(choices, #order)
	shuffle(teams)

	local reserved, placements = {}, {}
	local function reserve(ply, slots)
		for _, pos in ipairs(slots) do
			if available(pos, reserved) then
				reserved[#reserved + 1] = pos
				placements[ply] = pos
				return true
			end
		end
	end

	for slot = 1, size do
		for index, teamID in ipairs(order) do
			local ply = members[teamID][slot]
			if ply and teams[index] then reserve(ply, teams[index]) end
		end
	end

	local backup
	for _, ply in ipairs(players) do
		checkpoint()
		if not placements[ply] then
			if not backup then
				backup = {}
				for _, pos in ipairs(points) do
					if available(pos, reserved) then backup[#backup + 1] = pos end
				end
				for _, teamSlots in ipairs(teams) do
					for _, pos in ipairs(buildFormation(teamSlots[1], #players, players, offsets)) do
						if available(pos, reserved) then backup[#backup + 1] = pos end
					end
				end
			end
			local origin = teams[teamIndex[ply:Team()]]
			if origin then
				table.sort(backup, function(a, b) return origin[1]:DistToSqr(a) < origin[1]:DistToSqr(b) end)
			end
			reserve(ply, backup)
		end
	end
	if #reserved == #players then return placements end

	local compact = {}
	for _, seed in ipairs(points) do
		if available(seed, compact) then
			compact[#compact + 1] = seed
			local index = #compact
			while index <= #compact and #compact < #players do
				local center = compact[index]
				index = index + 1
				for i = 1, 8 do
					local cell = offsets[i]
					local pos = safePoint(center + Vector(cell[1] * 38, cell[2] * 38, 0), players)
					if pos and available(pos, compact) and canWalk(center, pos, players) then
						compact[#compact + 1] = pos
						if #compact == #players then break end
					end
				end
			end
		end
		if #compact == #players then break end
	end
	if #compact < #players then return nil end

	reserved = {}
	for index, teamID in ipairs(order) do
		local origin = teams[index]
		if origin then
			table.sort(compact, function(a, b) return origin[1]:DistToSqr(a) < origin[1]:DistToSqr(b) end)
		end
		for _, ply in ipairs(members[teamID]) do reserve(ply, compact) end
	end
	return placements
end

function Dynamic.FindMapPoint(points, ply)
	if not points or #points == 0 then return end
	shuffle(points)
	local origin = ply:GetPos()
	local players = player.GetAll()
	for _, point in ipairs(points) do
		local pos = safePoint(extractSpawnPoint(point), ply)
		if pos and canWalk(origin, pos, players) then return pos end
	end
end

local function waveScore(slots, enemies, minDistance)
	local closest, exposed = 3000, 3000
	for _, eye in ipairs(enemies) do
		for _, pos in ipairs(slots) do
			closest = math.min(closest, eye:Distance(pos))
		end
	end

	for _, eye in ipairs(enemies) do
		for _, pos in ipairs(slots) do
			local distance = eye:Distance(pos)
			if distance < exposed then
				local tr = util.TraceLine({start = eye, endpos = pos + EYES, mask = MASK_SOLID_BRUSHONLY})
				if not tr.Hit or tr.StartSolid then
					exposed = distance
				end
			end
		end
	end

	return math.min(closest, 1800) + exposed - math.max(minDistance - closest, 0) * 5 + math.Rand(0, 180)
end

local function settings(mode, id)
	if not mode.UseDynamicSpawning or not mode.DynamicSpawnTeams then return end
	local config = mode.DynamicSpawnTeams[id]
	if config == true then return {} end
	if istable(config) and config.enabled ~= false then return config end
end

function Dynamic.Enabled(mode, id)
	return settings(mode, id) ~= nil
end

function Dynamic.Place(ply, id, pos)
	if not pos then
		ply:SetupTeam(id)
		return
	end
	ply:SetTeam(id)
	hg.CreateInv(ply)
	ply:SetPos(pos)
end

local pending, readyAt
local function cancelOpening()
	hook.Remove("Tick", "zb.DynamicOpening")
	pending, readyAt = nil, nil
end

hook.Add("ZB_PreRoundStart", "zb.DynamicOpening", cancelOpening)
hook.Add("ZB_EndRound", "zb.DynamicOpening", cancelOpening)

function Dynamic.Pending(mode)
	return pending == mode or (readyAt and CurTime() < readyAt)
end

function Dynamic.Start(mode, players, finish)
	cancelOpening()
	mode.DynamicSpawnPoints = nil
	local active, ids = {}, {}
	for _, ply in ipairs(players) do
		if settings(mode, ply:Team()) then
			active[#active + 1] = ply
			ids[ply] = ply:Team()
		else
			ply:SetupTeam(ply:Team())
		end
	end
	if not mode.UseDynamicSpawning then return finish(true) end

	local function plan()
		local points = collectReachable(#active > 0 and active or player.GetAll(), mode.randomSpawns)
		local placements = #active == 0 and {} or planOpening(active, points)
		return placements, points
	end

	pending = mode
	local worker = coroutine.create(plan)
	hook.Add("Tick", "zb.DynamicOpening", function()
		if zb.ROUND_STATE ~= 0 or CurrentRound() ~= mode then
			cancelOpening()
			return
		end
		for i = #active, 1, -1 do
			local ply = active[i]
			if not IsValid(ply) or ply:Team() ~= ids[ply] then
				table.remove(active, i)
				worker = coroutine.create(plan)
			end
		end

		sliceEnd = SysTime() + 0.002
		local ok, placements, points = coroutine.resume(worker)
		sliceEnd = nil
		if ok and coroutine.status(worker) ~= "dead" then return end
		cancelOpening()
		if not ok then
			ErrorNoHalt("[DynamicSpawns] " .. tostring(placements) .. "\n")
			placements = nil
		end
		mode.DynamicSpawnPoints = points
		if placements then
			for _, ply in ipairs(active) do
				local pos = placements[ply]
				if not pos or not clearPath(pos, pos, active) then
					placements = nil
					break
				end
			end
		end
		if placements then
			for _, ply in ipairs(active) do Dynamic.Place(ply, ids[ply], placements[ply]) end
		end
		readyAt = CurTime() + 0.6
		finish(placements ~= nil, active)
		mode:GiveEquipment()
	end)
end

local function planWave(mode, id, count)
	local config = settings(mode, id)
	if count == 0 or not config then return {} end
	local points = mode.DynamicSpawnPoints
	if not points or #points == 0 then points = collectReachable(player.GetAll()) end
	local enemyTeam = config.enemyTeam
	local minDistance = config.minDistance or 900
	local enemies = {}
	for _, ply in ipairs(enemyTeam and team.GetPlayers(enemyTeam) or player.GetAll()) do
		if ply:Alive() and ply:Team() ~= id and ply:Team() ~= TEAM_SPECTATOR then
			local rag = ply.FakeRagdoll
			enemies[#enemies + 1] = IsValid(rag) and rag:WorldSpaceCenter() or ply:EyePos()
		end
	end

	local ranked, seen = {}, {}
	local function rank(point)
		local key = vectorKey(point)
		if seen[key] then return end
		seen[key] = true
		local nearest = 3000
		for _, eye in ipairs(enemies) do
			nearest = math.min(nearest, eye:Distance(point))
		end
		ranked[#ranked + 1] = {point = point, priority = math.min(nearest, minDistance + 300) + math.Rand(0, 300)}
	end
	for _, point in ipairs(points) do rank(point) end
	if config.pointGroup then
		local filter = player.GetAll()
		for _, raw in ipairs(zb.GetMapPoints(config.pointGroup) or {}) do
			local pos = safePoint(extractSpawnPoint(raw))
			if pos and not seen[vectorKey(pos)] then
				for _, origin in ipairs(points) do
					if origin:DistToSqr(pos) <= MAX_LINK_SQR and canWalk(origin, pos, filter) then
						rank(pos)
						break
					end
				end
			end
		end
	end
	table.sort(ranked, function(a, b) return a.priority > b.priority end)

	local offsets = hg.spiralGrid(4)
	local options, best, bestScore = {}, nil, -math.huge
	for _, candidate in ipairs(ranked) do
		local anchor = candidate.point
		if clearPath(anchor, anchor) and groundAt(anchor, nil, STEP) then
			local slots = buildFormation(anchor, count, nil, offsets)
			local score = waveScore(slots, enemies, minDistance)
			options[#options + 1] = {slots = slots, score = score}
			if #slots == count and score > bestScore then
				best, bestScore = slots, score
			end
			if #options >= 24 and best then break end
			if #options >= 40 then break end
		end
	end
	if best and bestScore >= 0 then return best end

	table.sort(options, function(a, b) return a.score > b.score end)
	local result = {}
	for _, option in ipairs(options) do
		for _, pos in ipairs(option.slots) do
			if available(pos, result) then result[#result + 1] = pos end
			if #result == count then
				if best and waveScore(result, enemies, minDistance) <= bestScore then return best end
				return result
			end
		end
	end
	return result
end

function Dynamic.SpawnWave(mode, id, players, func)
	local saved, name = mode.saved, "zb.DynamicWave" .. id
	local worker = coroutine.create(planWave)
	zb.SpawnsDoneAt = CurTime() + 5

	hook.Add("Tick", name, function()
		if zb.ROUND_STATE ~= 1 or CurrentRound() ~= mode or mode.saved ~= saved then
			hook.Remove("Tick", name)
			return
		end

		sliceEnd = SysTime() + 0.002
		local ok, slots = coroutine.resume(worker, mode, id, #players)
		sliceEnd = nil
		if ok and coroutine.status(worker) ~= "dead" then return end

		hook.Remove("Tick", name)
		if not ok then
			ErrorNoHalt("[DynamicSpawns] " .. tostring(slots) .. "\n")
			slots = {}
		end

		zb.StaggerPlayers(players, function(ply, i) func(ply, slots[i]) end)
	end)
end
