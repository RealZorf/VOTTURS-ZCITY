zb = zb or {}
zb.Experience = zb.Experience or {}

local EXP = zb.Experience
EXP.PlayerInstances = EXP.PlayerInstances or {}
EXP.Boards = EXP.Boards or {}

util.AddNetworkString("zb_account")
util.AddNetworkString("zb_leaderboard")
util.AddNetworkString("zb_levelup")

local keepHighest = {best_kills = true, best_damage = true, longest_kill = true, last_seen = true}

local statColumns = {
	"rounds", "wins", "survived", "traitor_rounds", "traitor_wins", "time_alive", "kills", "deaths", "headshot_kills",
	"shots", "bullet_hits", "hits", "headshots", "hits_taken", "damage_dealt", "damage_taken", "damage_npcs", "npc_kills",
	"knockouts", "amputations", "throats", "heals", "heals_others", "compressions", "revives", "best_kills", "best_damage", "longest_kill"
}
local weaponColumns = {"kills", "headshot_kills", "shots", "hits", "headshots", "damage"}
local modeColumns = {"rounds", "wins", "kills"}
local traitorColumns = {"traitor_kills", "traitor_wins", "traitors_killed"}

local boards = {
	level = {"zb_experience", "experience"},
	kills = {"zb_experience", "kills"},
	skill = {"zb_experience", "skill"},
	wins = {"zb_player_stats", "wins"},
	headshots = {"zb_player_stats", "headshot_kills"},
	damage = {"zb_player_stats", "damage_dealt"},
	revives = {"zb_player_stats", "revives"},
	longest = {"zb_player_stats", "longest_kill"},
	time = {"zb_player_stats", "time_alive"},
	points = {"hg_pointshop", "points"},
	traitorkills = {"zb_traitor_stats", "traitor_kills"},
	traitorwins = {"zb_traitor_stats", "traitor_wins"},
	traitorskilled = {"zb_traitor_stats", "traitors_killed"},
}

local function save(tableName, keys, columns, rows)
	if #rows == 0 then return end

	local sqlite = mysql.module == "sqlite"
	local function change(column, value)
		if keepHighest[column] then
			return string.format("%s = CASE WHEN %s > %s THEN %s ELSE %s END", column, value, column, value, column)
		elseif column == "first_seen" then
			return string.format("first_seen = CASE WHEN first_seen = 0 THEN %s ELSE first_seen END", value)
		end
		return string.format("%s = %s + %s", column, column, value)
	end

	local lines = {}
	for i, row in ipairs(rows) do
		local values, where, changes = {}, {}, {}
		for _, key in ipairs(keys) do
			values[#values + 1] = "'" .. mysql:Escape(row[key]) .. "'"
			where[#where + 1] = key .. " = " .. values[#values]
		end

		if sqlite then
			lines[#lines + 1] = string.format("INSERT OR IGNORE INTO %s (%s) VALUES (%s)", tableName, table.concat(keys, ", "), table.concat(values, ", "))
		end

		for _, column in ipairs(columns) do
			values[#values + 1] = string.format("%.2f", row[column] or 0)
			changes[#changes + 1] = sqlite and change(column, values[#values]) or nil
		end

		lines[#lines + 1] = sqlite
			and string.format("UPDATE %s SET %s WHERE %s", tableName, table.concat(changes, ", "), table.concat(where, " AND "))
			or "(" .. table.concat(values, ", ") .. ")"
	end

	if sqlite then
		sql.Begin()
		for _, line in ipairs(lines) do mysql:RawQuery(line) end
		sql.Commit()
		return
	end

	local changes = {}
	for i, column in ipairs(columns) do changes[i] = change(column, "VALUES(" .. column .. ")") end

	mysql:RawQuery(string.format("INSERT INTO %s (%s, %s) VALUES %s ON DUPLICATE KEY UPDATE %s",
		tableName, table.concat(keys, ", "), table.concat(columns, ", "), table.concat(lines, ", "), table.concat(changes, ", ")))
end

local function loadPlayer(ply)
	if not EXP.Active or ply:IsBot() then return end

	local steamID64 = ply:SteamID64()
	local query = mysql:Select("zb_experience")
		query:Select("skill")
		query:Select("experience")
		query:Select("deaths")
		query:Select("kills")
		query:Select("suicides")
		query:Where("steamid", steamID64)
		query:Callback(function(result)
			if not IsValid(ply) then return end

			local row = istable(result) and result[1]
			if row then
				local update = mysql:Update("zb_experience")
					update:Update("steam_name", ply:Name())
					update:Where("steamid", steamID64)
				update:Execute()
			else
				local insert = mysql:Insert("zb_experience")
					insert:Insert("steamid", steamID64)
					insert:Insert("steam_name", ply:Name())
					insert:Insert("skill", 0)
					insert:Insert("experience", 0)
					insert:Insert("deaths", 0)
					insert:Insert("kills", 0)
					insert:Insert("suicides", 0)
				insert:Execute()
				row = {}
			end

			EXP.PlayerInstances[steamID64] = {
				skill = tonumber(row.skill) or 0,
				experience = tonumber(row.experience) or 0,
				deaths = tonumber(row.deaths) or 0,
				kills = tonumber(row.kills) or 0,
				suicides = tonumber(row.suicides) or 0,
			}
		end)
	query:Execute()

	save("zb_player_stats", {"steamid"}, {"first_seen", "last_seen"}, {{steamid = steamID64, first_seen = os.time(), last_seen = os.time()}})
end

hook.Add("DatabaseConnected", "ExperienceCreateData", function()
	local query = mysql:Create("zb_experience")
		query:Create("steamid", "VARCHAR(20) NOT NULL")
		query:Create("steam_name", "VARCHAR(32) NOT NULL")
		query:Create("skill", "FLOAT NOT NULL")
		query:Create("experience", "INT NOT NULL")
		query:Create("deaths", "INT NOT NULL")
		query:Create("kills", "INT NOT NULL")
		query:Create("suicides", "INT NOT NULL")
		query:PrimaryKey("steamid")
	query:Execute()

	local number = " DOUBLE NOT NULL DEFAULT 0, "
	mysql:RawQuery("CREATE TABLE IF NOT EXISTS zb_player_stats (steamid VARCHAR(20) NOT NULL, first_seen" .. number .. "last_seen" .. number
		.. table.concat(statColumns, number) .. number .. "PRIMARY KEY (steamid))")
	mysql:RawQuery("CREATE TABLE IF NOT EXISTS zb_weapon_stats (steamid VARCHAR(20) NOT NULL, weapon VARCHAR(64) NOT NULL, "
		.. table.concat(weaponColumns, number) .. number .. "PRIMARY KEY (steamid, weapon))")
	mysql:RawQuery("CREATE TABLE IF NOT EXISTS zb_mode_stats (steamid VARCHAR(20) NOT NULL, mode VARCHAR(64) NOT NULL, "
		.. table.concat(modeColumns, number) .. number .. "PRIMARY KEY (steamid, mode))")
	mysql:RawQuery("CREATE TABLE IF NOT EXISTS zb_traitor_stats (steamid VARCHAR(20) NOT NULL, "
		.. table.concat(traitorColumns, number) .. number .. "PRIMARY KEY (steamid))")

	local old = not ZC_TRAITOR_WEEKLY and util.JSONToTable(file.Read("zc_traitor_weekly/alltime.json", "DATA") or "")
	if old and file.Rename("zc_traitor_weekly/alltime.json", "zc_traitor_weekly/alltime_imported.json") then
		local rows = {}
		for id, entry in pairs(old.players or {}) do
			local steamID64 = string.match(id, "^steamid64:(7656%d+)$")
			if steamID64 then
				rows[#rows + 1] = {steamid = steamID64, traitor_kills = entry.traitorKills, traitor_wins = entry.traitorWins, traitors_killed = entry.traitorsKilled}
			end
		end
		save("zb_traitor_stats", {"steamid"}, traitorColumns, rows)
	end

	EXP.Active = true
	for _, ply in player.Iterator() do loadPlayer(ply) end
end)

hook.Add("PlayerInitialSpawn", "ZB_Exp_OnInitSpawn", loadPlayer)

local plyMeta = FindMetaTable("Player")

for name, column in pairs({Exp = "experience", Skill = "skill", Deaths = "deaths", Kills = "kills", Suicides = "suicides"}) do
	plyMeta["Get" .. name] = function(self)
		local data = EXP.PlayerInstances[self:SteamID64()]
		return data and data[column] or 0
	end

	plyMeta["Give" .. name] = function(self, amount)
		local steamID64 = self:SteamID64()
		local data = EXP.PlayerInstances[steamID64]
		if not data then return end

		data[column] = math.max(data[column] + amount, 0)
		if column == "experience" then data[column] = math.Round(data[column]) end

		local update = mysql:Update("zb_experience")
			update:Update(column, data[column])
			update:Where("steamid", steamID64)
		update:Execute()
	end
end

local giveExp = plyMeta.GiveExp
function plyMeta:GiveExp(amount)
	local oldLevel = EXP.GetLevel(self:GetExp())
	giveExp(self, amount)

	local level = EXP.GetLevel(self:GetExp())
	if level > oldLevel then
		net.Start("zb_levelup")
			net.WriteUInt(level, 16)
		net.Send(self)
	end

	local points = math.min(amount / 5, 10) * (1 + (self.EA_HasAccess and self:EA_HasAccess() and 2 or 0))
	self:PS_AddPoints(math.Round(points * math.min(player.GetCount() / 10, 1)))
end

hook.Add("PlayerSpawn", "ZB_ResetKillCredit", function(ply)
	-- getting up from a ragdoll also calls Spawn, which is not a new life
	if OverrideSpawn then return end
	if zb.LifeHarm then zb.LifeHarm[ply] = nil end
end)

hook.Add("PlayerDeath", "ZB_GiveKills", function(ply)
	-- keep this life's table, in case the player respawns before the timer runs
	zb.LifeHarm[ply] = zb.LifeHarm[ply] or {}
	local harmed = zb.LifeHarm[ply]

	timer.Simple(0.1, function()
		if not IsValid(ply) then return end

		local mostHarm, killer = 0, nil
		for attacker, harm in pairs(harmed) do
			if IsValid(attacker) and harm > mostHarm then
				mostHarm, killer = harm, attacker
			end
		end

		ply:GiveDeaths(1)
		if not IsValid(killer) then return end
		if killer == ply then ply:GiveSuicides(1) else killer:GiveKills(1) end
	end)
end)

function EXP.SaveRound(payload)
	local round = payload.round
	if not EXP.Active or round.mode == "sandbox" or round.human_count < 2 then return end

	local winner, alive = round.winner.side, 0
	local byId, players, weapons, modes, traitors = {}, {}, {}, {}, {}

	for _, p in ipairs(payload.players) do
		traitors[p.steamid64] = p.was_traitor
		if p.alive_at_end and not p.incapacitated_at_end then alive = alive + 1 end
	end

	local freeForAll = zb.modes[round.mode] and zb.modes[round.mode].randomSpawns
	for _, p in ipairs(payload.players) do
		if p.bot then continue end

		local won
		if p.disconnected then
			won = false
		elseif round.homicide and round.has_traitors then
			won = (winner == 0 or winner == 1) and (winner == 1) == p.was_traitor
		elseif round.team_based then
			won = winner ~= nil and winner == p.team_end
		else
			won = freeForAll and alive == 1 and p.alive_at_end and not p.incapacitated_at_end
		end
		won = won and 1 or 0

		local traitor = round.homicide and p.was_traitor and 1 or 0
		local row = {
			steamid = p.steamid64, rounds = 1, wins = won, survived = p.alive_at_end and 1 or 0,
			traitor_rounds = traitor, traitor_wins = traitor * won, time_alive = p.time_alive_s,
			kills = 0, deaths = 0, headshot_kills = 0, shots = p.shots_fired, bullet_hits = p.bullet_hits, hits = p.hits,
			headshots = p.headshots, hits_taken = p.hits_taken, damage_dealt = p.damage_dealt, damage_taken = p.damage_taken,
			damage_npcs = p.damage_npcs, npc_kills = 0, knockouts = 0, amputations = 0, throats = 0, heals = 0, heals_others = 0,
			compressions = 0, revives = 0, best_kills = 0, best_damage = p.damage_dealt, longest_kill = 0, weapons = {},
			traitor_kills = 0, traitors_killed = 0,
		}
		byId[p.steamid64] = row
		players[#players + 1] = row

		for _, wep in ipairs(p.weapons) do
			local wepRow = {steamid = p.steamid64, weapon = wep.weapon, kills = 0, headshot_kills = 0, shots = wep.shots, hits = wep.hits, headshots = wep.headshots, damage = wep.damage}
			row.weapons[wep.weapon] = wepRow
			weapons[#weapons + 1] = wepRow
		end
	end

	for _, death in ipairs(payload.deaths) do
		local victim, killer = byId[death.victim], byId[death.killer or ""]
		if victim then victim.deaths = victim.deaths + 1 end
		if not killer then continue end

		killer.kills = killer.kills + 1
		killer.best_kills = killer.kills
		if round.homicide and not traitors[death.killer] ~= not traitors[death.victim] then
			local column = traitors[death.killer] and "traitor_kills" or "traitors_killed"
			killer[column] = killer[column] + 1
		end

		for _, attacker in ipairs(death.attackers) do
			if attacker.id ~= death.killer then continue end

			local head = attacker.hitgroup == "head" and 1 or 0
			killer.headshot_kills = killer.headshot_kills + head
			killer.longest_kill = math.max(killer.longest_kill, attacker.distance_m or 0)

			local wep = killer.weapons[attacker.weapon or ""]
			if wep then
				wep.kills = wep.kills + 1
				wep.headshot_kills = wep.headshot_kills + head
			end
			break
		end
	end

	local eventColumns = {knockout = "knockouts", amputation = "amputations", throat_cut = "throats", npc_kill = "npc_kills"}
	for _, event in ipairs(payload.events) do
		local row, column = byId[event.by or ""], eventColumns[event.type]
		if row and column and event.by ~= event.player then row[column] = row[column] + 1 end
	end

	for _, heal in ipairs(payload.heals) do
		local row = byId[heal.healer]
		if not row then continue end
		row.heals = row.heals + heal.applications
		if heal.healer ~= heal.patient then row.heals_others = row.heals_others + heal.applications end
	end

	for _, cpr in ipairs(payload.cpr) do
		local row = byId[cpr.medic]
		if not row then continue end
		row.compressions = row.compressions + cpr.compressions
		row.revives = row.revives + cpr.hearts_restarted
	end

	for i, row in ipairs(players) do
		modes[i] = {steamid = row.steamid, mode = round.mode_name or round.mode, rounds = 1, wins = row.wins, kills = row.kills}
	end

	save("zb_player_stats", {"steamid"}, statColumns, players)
	if round.homicide then save("zb_traitor_stats", {"steamid"}, traitorColumns, players) end
	save("zb_weapon_stats", {"steamid", "weapon"}, weaponColumns, weapons)
	save("zb_mode_stats", {"steamid", "mode"}, modeColumns, modes)
end

local function throttled(ply)
	local now = CurTime()
	ply.zbStatsNext = math.max(ply.zbStatsNext or 0, now) + 0.25
	return ply.zbStatsNext > now + 3
end

net.Receive("zb_account", function(_, ply)
	local steamID64 = net.ReadString()
	if not EXP.Active or #steamID64 ~= 17 or string.find(steamID64, "%D") or throttled(ply) then return end

	local where = " WHERE steamid = '" .. steamID64 .. "'"
	local data = {achievements = {}, achievementCount = 0, progress = {}}
	local saved

	mysql:RawQuery("SELECT e.steam_name, e.skill, e.experience, e.kills, e.deaths, e.suicides"
		.. ", (SELECT steam_name FROM hg_pointshop" .. where .. " LIMIT 1) AS shop_name"
		.. ", (SELECT steam_name FROM zb_guilt" .. where .. " LIMIT 1) AS guilt_name"
		.. ", (SELECT value FROM zb_guilt" .. where .. " LIMIT 1) AS karma"
		.. ", (SELECT points FROM hg_pointshop" .. where .. " LIMIT 1) AS points"
		.. ", (SELECT donpoints FROM hg_pointshop" .. where .. " LIMIT 1) AS donpoints"
		.. ", (SELECT items FROM hg_pointshop" .. where .. " LIMIT 1) AS items"
		.. ", (SELECT achievements FROM hg_achievements" .. where .. " LIMIT 1) AS achievements"
		.. (ZCStore and ZCStore.SqlActive and ", (SELECT data FROM zc_store_players" .. where .. " LIMIT 1) AS store" or "")
		.. ", (SELECT COUNT(*) FROM zb_experience WHERE experience > COALESCE(e.experience, 0) AND steamid LIKE '7656%') AS above"
		.. ", (SELECT COUNT(*) FROM zb_experience WHERE steamid LIKE '7656%') AS players"
		.. " FROM (SELECT 1 AS one) o LEFT JOIN zb_experience e ON e.steamid = '" .. steamID64 .. "' LIMIT 1", function(rows)
		local row = istable(rows) and rows[1]
		if not row then return end

		data.name = "Unknown"
		for _, column in ipairs({"steam_name", "shop_name", "guilt_name"}) do
			if row[column] and row[column] ~= "" and row[column] ~= "NULL" then
				data.name = row[column]
				break
			end
		end
		for _, column in ipairs({"skill", "experience", "kills", "deaths", "suicides", "karma", "points", "donpoints", "above", "players"}) do
			data[column] = tonumber(row[column])
		end
		data.items = table.Count(util.JSONToTable(row.items or "") or {})

		saved = util.JSONToTable(row.achievements or "")

		local store = util.JSONToTable(row.store or "")
		if store then
			data.tokens, data.playtime = tonumber(store.tokens), tonumber(store.playtime_total)
			data.tokensSpent, data.tokensEarned = tonumber(store.spent_store), tonumber(store.earned_playtime)
		end
	end)

	mysql:RawQuery("SELECT * FROM zb_player_stats" .. where, function(rows)
		data.stats = {}
		for column, value in pairs(istable(rows) and rows[1] or {}) do
			if column ~= "steamid" then data.stats[column] = tonumber(value) end
		end
	end)

	mysql:RawQuery("SELECT * FROM zb_traitor_stats" .. where, function(rows)
		local row = istable(rows) and rows[1] or {}
		data.traitorKills, data.traitorWins, data.traitorsKilled = tonumber(row.traitor_kills) or 0, tonumber(row.traitor_wins) or 0, tonumber(row.traitors_killed) or 0
	end)

	local function readList(rows, name)
		local list = {}
		for i, row in ipairs(rows or {}) do
			list[i] = {name = row[name]}
			for column, value in pairs(row) do
				if column ~= "steamid" and column ~= name then list[i][column] = tonumber(value) end
			end
		end
		return list
	end

	mysql:RawQuery("SELECT * FROM zb_weapon_stats" .. where .. " ORDER BY kills DESC, damage DESC LIMIT 15", function(rows)
		data.weapons = readList(rows, "weapon")
	end)

	mysql:RawQuery("SELECT * FROM zb_mode_stats" .. where .. " ORDER BY rounds DESC LIMIT 15", function(rows)
		data.modes = readList(rows, "mode")
		if not IsValid(ply) then return end

		local target = player.GetBySteamID64(steamID64)
		if IsValid(target) then
			data.online = true
			data.name = target:Nick()
			data.character = target.GetPlayerName and target:GetPlayerName() or nil
			if ply == target or not zb.HasAccess(target, "staff hide rank") or target:GetNWBool("ZB_SB_ShowRole", false) then
				data.group = target:GetUserGroup()
			end
			data.session = target:TimeConnected()
			data.karma = tonumber(target.Karma) or data.karma
			saved = target.hgAchievements or saved
			local store = target.ZCStoreData
			if store then
				data.tokens, data.playtime = tonumber(store.tokens), target:GetNWInt("ZCStore_TotalPlaytime")
				data.tokensSpent, data.tokensEarned = tonumber(store.spent_store), tonumber(store.earned_playtime)
			end
		end

		local steamID = util.SteamIDFrom64(steamID64)
		data.traitorWins = math.max(data.traitorWins, tonumber(util.GetPData(steamID, "zb_hmcd_t_wins", 0)) or 0)
		data.traitorsKilled = math.max(data.traitorsKilled, tonumber(util.GetPData(steamID, "zb_hmcd_ino_t_kills", 0)) or 0)

		for key, ach in pairs(hg.achievements.GetAchievements()) do
			data.achievementCount = data.achievementCount + 1

			local value = saved and saved[key]
			if istable(value) then value = value.value end
			value = tonumber(value) or 0
			if ach.save_progress then
				data.progress[key] = string.Comma(value) .. (value >= ach.needed_value and "+" or "")
			end
			if value >= ach.needed_value then
				data.achievements[#data.achievements + 1] = {name = ach.name, img = ach.img, description = ach.unlocked_description or ach.description}
			end
		end
		table.sort(data.achievements, function(a, b) return a.name < b.name end)

		net.Start("zb_account")
			net.WriteString(steamID64)
			net.WriteTable(data)
		net.Send(ply)
	end)
end)

net.Receive("zb_leaderboard", function(_, ply)
	local id, page = net.ReadString(), net.ReadUInt(8)
	local board = boards[id]
	if not EXP.Active or not board or throttled(ply) then return end

	local key = id .. page
	local function send()
		if not IsValid(ply) then return end
		local rows = EXP.Boards[key].rows
		net.Start("zb_leaderboard")
			net.WriteString(id)
			net.WriteUInt(page, 8)
			net.WriteUInt(#rows, 8)
			for _, row in ipairs(rows) do
				net.WriteUInt64(row.id)
				net.WriteString(row.name)
				net.WriteDouble(row.value)
				net.WriteUInt(row.xp, 32)
			end
		net.Send(ply)
	end

	if EXP.Boards[key] and EXP.Boards[key].time > CurTime() then
		send()
		return
	end

	mysql:RawQuery("SELECT CAST(steamid AS CHAR) AS id, MAX(" .. board[2] .. ") AS value FROM " .. board[1] .. " WHERE steamid LIKE '7656%' AND " .. board[2]
		.. " > 0 GROUP BY steamid ORDER BY value DESC, steamid LIMIT 200 OFFSET " .. page * 200, function(rows)
		local list, ids, byId = {}, {}, {}
		for i, row in ipairs(rows or {}) do
			list[i] = {id = row.id, value = tonumber(row.value), name = "", xp = 0}
			ids[i] = "'" .. row.id .. "'"
			byId[row.id] = list[i]
		end

		if #list == 0 then
			EXP.Boards[key] = {rows = list, time = CurTime() + 60}
			send()
			return
		end

		for i, source in ipairs({"zb_experience", "hg_pointshop", "zb_guilt", "hg_achievements"}) do
			mysql:RawQuery("SELECT CAST(steamid AS CHAR) AS id, steam_name" .. (i == 1 and ", experience" or "") .. " FROM " .. source
				.. " WHERE steamid IN (" .. table.concat(ids, ", ") .. ")", function(names)
				for _, row in ipairs(names or {}) do
					local entry = byId[row.id]
					if entry.name == "" then entry.name = row.steam_name end
					entry.xp = tonumber(row.experience) or entry.xp
				end

				if i < 4 then return end
				EXP.Boards[key] = {rows = list, time = CurTime() + 60}
				send()
			end)
		end
	end)
end)
