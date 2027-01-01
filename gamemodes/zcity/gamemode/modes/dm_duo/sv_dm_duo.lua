local MODE = MODE

function MODE:CanLaunch()
	local count = 0
	for _, ply in player.Iterator() do
		if ply:Team() ~= TEAM_SPECTATOR then
			count = count + 1
			if count >= 3 then return true end
		end
	end
	return false
end

local offsets = {}
for i = 0, 7 do
	local angle = math.pi * i / 4
	offsets[i + 1] = Vector(math.cos(angle), math.sin(angle), 0) * 56
end

local up = Vector(0, 0, 1)
local step = up * 18
local drop = up * 96

local function ground(trace, pos, depth)
	trace.start, trace.endpos = pos + step, pos - depth
	local standing = trace.maxs
	trace.maxs = Vector(standing.x, standing.y, 4)
	local hit = util.TraceHull(trace)
	trace.maxs = standing
	if not hit.Hit or hit.StartSolid or hit.HitSky or hit.HitNormal.z < 0.7 then return end
	if IsValid(hit.Entity) and hit.Entity:IsPlayer() then return end
	local feet = hit.HitPos + up
	if not util.IsInWorld(feet) or bit.band(util.PointContents(feet), MASK_WATER) ~= 0 then return end
	trace.start, trace.endpos = feet, feet
	local space = util.TraceHull(trace)
	if space.StartSolid or space.Hit then return end
	return feet
end

local function tryPair(first, second, pos)
	if not pos then return false end
	local trace = {filter = {first, second}, mask = MASK_PLAYERSOLID}
	trace.mins, trace.maxs = first:GetHull()
	local anchor = ground(trace, pos, drop)
	if not anchor then return false end

	trace.mins, trace.maxs = second:GetHull()
	local start = math.random(#offsets)
	for i = 0, #offsets - 1 do
		local beside = ground(trace, anchor + offsets[(start + i - 1) % #offsets + 1], step)
		if beside then
			trace.start, trace.endpos = anchor, beside
			local path = util.TraceHull(trace)
			if not path.StartSolid and not path.Hit then
				first:SetPos(anchor)
				second:SetPos(beside)
				return true
			end
		end
	end
	return false
end

local function spawnPair(first, second)
	if tryPair(first, second, first:GetPos()) or tryPair(second, first, second:GetPos()) then return end
	for i = 1, 3 do
		if tryPair(first, second, zb:GetRandomSpawn()) then return end
	end
end

function MODE:ArrangeDeathmatchSpawns(fighters)
	for i = #fighters, 2, -1 do
		local j = math.random(i)
		fighters[i], fighters[j] = fighters[j], fighters[i]
	end

	self.saved.roundTeams = {}
	self.TeamNames = {}
	local size = #fighters >= 3 and 2 or 1
	for i = 1, #fighters, size do
		local first, second = fighters[i], size == 2 and fighters[i + 1] or nil
		local number = (i - 1) / size + 1
		local side = number + 3
		self.TeamNames[side] = second and ("Duo " .. number) or "Solo"
		self.saved.roundTeams[first] = side
		first:SetNWEntity("ZB_DuoPartner", second or NULL)
		if second then
			self.saved.roundTeams[second] = side
			second:SetNWEntity("ZB_DuoPartner", first)
			spawnPair(first, second)
		end
	end
end

local function livingTeams(self, excluded)
	local teams = {}
	for ply, side in pairs(self.saved.roundTeams or {}) do
		if ply ~= excluded and IsValid(ply) and ply:Alive() and ply:Team() ~= TEAM_SPECTATOR then
			teams[side] = true
		end
	end
	return table.Count(teams)
end

local function announceRemaining(self, count)
	local previous = self.saved.teamsRemaining
	self.saved.teamsRemaining = count
	if previous and count < previous then
		PrintMessage(HUD_PRINTTALK, count .. (count == 1 and " team remaining.." or " teams remaining.."))
	end
end

function MODE:RoundStart()
	zb.modes.dm.RoundStart(self)
	self.saved.teamsRemaining = livingTeams(self)
	for ply in pairs(self.saved.roundTeams or {}) do
		if IsValid(ply) and ply:Team() ~= TEAM_SPECTATOR then
			local mate = ply:GetNWEntity("ZB_DuoPartner")
			local paired = IsValid(mate) and mate:IsPlayer() and mate:Team() ~= TEAM_SPECTATOR and mate:GetNWEntity("ZB_DuoPartner") == ply
			ply:ChatPrint(paired and ("Your teammate is " .. mate:Nick() .. ".") or "You're fighting solo this round.")
		end
	end
end

function MODE:PlayerDeath(ply)
	zb.modes.dm.PlayerDeath(self, ply)
	if zb.ROUND_STATE == 1 then announceRemaining(self, livingTeams(self, ply)) end
end

function MODE:CheckAlivePlayers()
	local alive = {}
	for ply, side in pairs(self.saved.roundTeams or {}) do
		if zb:CanActivelyParticipate(ply) and ply:Team() ~= TEAM_SPECTATOR then
			alive[side] = alive[side] or {}
			table.insert(alive[side], ply)
		end
	end
	return alive
end

function MODE:ShouldRoundEnd()
	local alive = self:CheckAlivePlayers()
	local active = table.Count(alive)
	announceRemaining(self, active <= 1 and active or livingTeams(self))
	return active <= 1
end

function MODE:GetDeathmatchWinners()
	local alive = self:CheckAlivePlayers()
	local winner = next(alive)
	local winners = {}
	if winner and next(alive, winner) then winner = nil end
	for ply, side in pairs(self.saved.roundTeams or {}) do
		if IsValid(ply) then
			ply:SetNWEntity("ZB_DuoPartner", NULL)
			if side == winner and ply:Team() ~= TEAM_SPECTATOR then
				winners[#winners + 1] = ply
			end
		end
	end
	return winners
end
