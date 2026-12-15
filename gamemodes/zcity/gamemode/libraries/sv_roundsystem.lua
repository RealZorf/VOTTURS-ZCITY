local player_GetAll = player.GetAll
zb.modes = zb.modes or {}

local firstRoundWait = CreateConVar("zb_first_round_wait", "35", FCVAR_ARCHIVE,
	"Seconds to wait for reconnecting players before the first round of each map. 0 disables.", 0, 600)
zb.MapJoinWindow = zb.MapJoinWindow or {complete = zb.ROUND_STATE == 1 or (zb.Roundscount or 0) > 1}

local function publishMapJoinDeadline(deadline)
	if GetGlobalFloat("ZB_FirstRoundWaitUntil", 0) ~= deadline then
		SetGlobalFloat("ZB_FirstRoundWaitUntil", deadline)
	end
end

local function resetMapJoinWindow()
	zb.MapJoinWindow.startedAt = nil
	zb.MapJoinWindow.prepared = nil
	zb.START_TIME = nil
	publishMapJoinDeadline(0)
end

function zb:GetMapJoinWaitUntil()
	local window = self.MapJoinWindow
	if window.complete or firstRoundWait:GetInt() <= 0 then
		publishMapJoinDeadline(0)
		return 0
	end
	if #player.GetHumans() == 0 then
		resetMapJoinWindow()
		return math.huge
	end
	window.startedAt = window.startedAt or CurTime()
	local deadline = window.startedAt + firstRoundWait:GetInt()
	publishMapJoinDeadline(deadline > CurTime() and deadline or 0)
	return deadline
end

hook.Add("PlayerInitialSpawn", "ZB_FirstRoundJoinWindow", function(ply)
	if not ply:IsBot() then zb:GetMapJoinWaitUntil() end
end)

hook.Add("PlayerDisconnected", "ZB_FirstRoundJoinWindow", function(ply)
	if zb.MapJoinWindow.complete then return end
	for _, human in ipairs(player.GetHumans()) do
		if human ~= ply then return end
	end
	resetMapJoinWindow()
end)

util.AddNetworkString("FadeScreen")

function zb.AddFade()
	net.Start("FadeScreen")
	net.Broadcast()
end

local hasChangeLevel

local function CacheChangeLevel()
	hasChangeLevel = IsValid(ents.FindByClass("trigger_changelevel")[1])
end

local function HasChangeLevel()
	if hasChangeLevel == nil then
		CacheChangeLevel()
	end

	return hasChangeLevel
end

hook.Add("InitPostEntity", "ZB_CacheChangeLevel", CacheChangeLevel)
hook.Add("PostCleanupMap", "ZB_CacheChangeLevel", CacheChangeLevel)

local forcemodeconvar = CreateConVar("zb_forcemode", "random", nil, "Set force mode (set to 'random' to disable)")
forcemodeconvar:SetString("random")
function zb:GetMode(round)
	if zb.modes[round] then return round end

	for name, mode in pairs(zb.modes) do
		if mode.Types and mode.Types[round] then
			return name
		end
	end
end

function CurrentRound()
	if HasChangeLevel() then
		zb.nextround = "coop"
		zb.CROUND = zb.CROUND or "coop"
		return zb.modes["coop"]
	end

	zb.CROUND = zb.CROUND or "hmcd"
	if not zb.CROUND_MAIN or (zb.LASTCROUND != zb.CROUND) then
		zb.CROUND_MAIN = zb:GetMode(zb.CROUND)
		zb.LASTCROUND = zb.CROUND
	end

	local round = zb.CROUND_MAIN
	
	return zb.modes[round], zb.CROUND
end

function NextRound(round)
	if HasChangeLevel() then
		zb.nextround = "coop"
	else
		zb.nextround = round
	end
end

function zb:PreRound()
	local joinDeadline = self:GetMapJoinWaitUntil()
	if ((((zb.Roundscount or 0) > 15) and !GetConVar("zb_dev"):GetBool()) or ( (player.GetCount() > 1) and zb.ROUND_STATE == 0 and zb.CheckRTVVotes() )) and !(zb.RoundsLeft and (zb.CROUND == "cstrike" or zb.CROUND == "ww2")) then
		zb.StartRTV(20)
		zb.ROUND_STATE = 0
		return
	end

	if zb.ROUND_STATE == 0 and #player_GetAll() > 1 then
		zb.END_TIME = nil
		if not self.MapJoinWindow.complete and not self.MapJoinWindow.prepared
			and joinDeadline ~= math.huge then
			self:EndRound()
			return
		end
		if CurTime() < joinDeadline then
			zb.START_TIME = nil
			return
		end

		zb.START_TIME = zb.START_TIME or CurTime() + (CurrentRound().start_time or 5)
		if zb.START_TIME < CurTime() then zb:RoundStart() end
	end
end

function zb:RoundThink()
	if zb.ROUND_STATE == 1 then
		local round = CurrentRound()
		if round.RoundThink then round:RoundThink(round) end
	end
end

hook.Add("CanListenOthers","RoundStartChat",function(output, input, isChat, teamonly, text)
	if zb.ROUND_STATE == 0 or zb.ROUND_STATE == 3 then return true, false end
end)

function zb:EndRound()
	zb.ROUND_STATE = 3
	zb.Roundscount = (zb.Roundscount or 0) + 1

	local mode, round = CurrentRound()

	net.Start("RoundInfo")
		net.WriteString(mode.name or "hmcd")
		net.WriteInt(zb.ROUND_STATE, 4)
	net.Broadcast()

	--PrintMessage(HUD_PRINTTALK, "Round over.")
	CurrentRound():EndRound()
	hook.Run("ZB_EndRound")
	zb.AddFade()

	hg.achievements.SavePlayerAchievements()
end

function zb:CheckWinner(tbl)
	local playerTable = table.Copy(tbl)
	for i, players in pairs(playerTable) do
		if table.Count(players) == 0 then
			playerTable[i] = nil
			continue
		end

		playerTable[i] = i
	end

	local winner = (table.Count(playerTable) == 1 and table.Random(playerTable)) or (table.Count(playerTable) == 0 and 3) or false
	local shouldendround = winner and true or nil
	return shouldendround, winner
end

zb.ROUND_TIME = zb.ROUND_TIME or 300

function zb:ShouldRoundEnd()
	local mode = CurrentRound()
	local time = (mode and mode.ROUND_TIME) or zb.ROUND_TIME or 300
	local shouldroundend = mode and mode:ShouldRoundEnd()
	local boringround = (zb.ROUND_START + time) < CurTime()

	if boringround and mode and mode.BoringRoundFunction then
		PrintMessage(HUD_PRINTTALK, "Stopping round because it was TOO boring.")

		mode:BoringRoundFunction()
	end

	if shouldroundend == false then
		return boringround or false
	end

	return (shouldroundend and true) or boringround
end

function zb:EndRoundThink()
	if zb.ROUND_STATE == 1 and zb:ShouldRoundEnd() then zb:EndRound() end
	if zb.ROUND_STATE == 3 then
		if !zb.END_TIME then
			zb.END_TIME = (CurTime() + (CurrentRound().end_time or 5))
			if zb.nextround == "coop" and GetGlobalVar("coop_first_round_timer", 0) == 0 then

				zb.END_TIME = (CurTime() + (GetConVar("zb_dev") and 5 or 60))
				SetGlobalVar("coop_first_round_timer", zb.END_TIME)
			end
		end
		-- Role selection, team setup and equipment happen in Intermission, so
		-- hold that preparation too; delaying only RoundStart would be too late.
		if CurTime() < self:GetMapJoinWaitUntil() then return end
		
		zb.SHOULD_FADE = zb.SHOULD_FADE != nil and zb.SHOULD_FADE or true

		if zb.SHOULD_FADE and (zb.END_TIME < CurTime() + 1.5) then
			zb.SHOULD_FADE = false

			for _, ply in player.Iterator() do
				ply:ScreenFade(SCREENFADE.OUT, Color(0, 0, 0), 1, 7)
			end
		end

		if zb.END_TIME < CurTime() then
			zb.ROUND_STATE = 0

			zb.SHOULD_FADE = true

			hook.Run("ZB_PreRoundStart")
			hook.Run("TTTPrepareRound") -- stormfox2 random_round_weather

			zb.CROUND = zb.nextround or "hmcd"
			if CurrentRound().shouldfreeze then zb:Freeze() end

			--PrintMessage(HUD_PRINTTALK, "Gamemode: " .. CurrentRound().PrintName or "None")

			local mode, round = CurrentRound()
			net.Start("RoundInfo")
				net.WriteString(mode.name or "hmcd")
				net.WriteInt(zb.ROUND_STATE, 4)
			net.Broadcast()

			hg.UpdateRoundTime(CurrentRound().ROUND_TIME, CurTime(), CurTime() + (CurrentRound().start_time or 5))

			self:KillPlayers()
			self:AutoBalance()

			if hg.PluvTown.Active then
				for _, ply in player.Iterator() do
					ply:SetNetVar("CurPluv", "pluv")
				end
			end

			CurrentRound().saved = {}

			CurrentRound():Intermission()
			CurrentRound():GiveEquipment()
			self.MapJoinWindow.prepared = true
		end
	end
end

hook.Add("PlayerInitialSpawn", "zb_SendRoundInfo", function(ply)
	if zb.CROUND then
		local mode,round = CurrentRound()
		net.Start("RoundInfo")
			net.WriteString(mode.name or "hmcd")
			net.WriteInt(zb.ROUND_STATE, 4)
		net.Send(ply)
	end

	if ply.SyncVars then ply:SyncVars() end
end)

util.AddNetworkString("RoundInfo")
function zb:Think(time)
	if (zb.thinkTime or CurTime()) > time then return end
	zb.thinkTime = time + 1
	zb:PreRound()
	zb:RoundThink()
	zb:EndRoundThink()
end

hook.Add("Think", "zb-think", function() zb:Think(CurTime()) end)

function zb:KillPlayers()
	local mode = CurrentRound()
	for i, ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then
			if ply.PlayerClassName ~= "none" then
				ply:SetPlayerClass()
			end

			continue
		end

		ply:GiveExp(math.random(4,15))

		if ply:Alive() and mode.DontKillPlayer and mode:DontKillPlayer(ply) then
			hg.organism.Clear(ply.organism)
			hg.FakeUp(ply,true,true)

			continue
		end
		
		if ply:FlashlightIsOn() then ply:Flashlight(false) end

		ply:KillSilent()
		if ply.PlayerClassName ~= "none" then
			ply:SetPlayerClass()
		end
		ply:Spawn()
	end
end

zb.forcemode = zb.forcemode or "random"

function zb.GetModes()
	local newtbl = {}
	for name,tbl in pairs(zb.modes) do
		table.insert(newtbl,name)
	end
	return newtbl
end

-- Keep these modes registered for manual use, but exclude them from rotation.
local EXCLUDED_POOL_MODES = {
	riot = true,
	hl3 = true,
	defense = true
}

function zb.GetAvailableModes()
	zb.tdm_checkpoints()

	local newtbl = {}

	for i, name in pairs(zb.GetModes()) do
		local tbl = zb.modes[name]

		if not EXCLUDED_POOL_MODES[name] and tbl.CanLaunch and tbl:CanLaunch() then
			if tbl.SubModes then
				for _, name2 in pairs(tbl:SubModes()) do
					table.insert(newtbl, name2)
				end
			else
				table.insert(newtbl, name)
			end
		end
	end

	return newtbl
end

zb.ModesPlaytime = zb.ModesPlaytime or {}

function zb.GetModesPlaytime()
	local tbl = zb.GetAvailableModes()
	local newtbl = {}
	local count = 0

	for i, name in ipairs(tbl) do
		local amt = zb.ModesPlaytime[name] or 0
		newtbl[name] = amt
		count = count + amt
	end

	return newtbl, count
end

function zb.GetModePlaytime(name)
	return zb.ModesPlaytime[name] or 0
end

function zb.SetModePlaytime(name, set)
	zb.ModesPlaytime[name] = set
end

function zb.AddModePlaytime(name, add)
	zb.ModesPlaytime[name] = (zb.ModesPlaytime[name] or 0) + add
end

local ONCE_PER_MAP_MODES = {
	zombiesurvival = true,
	assassinsgreed = true,
	ww2 = true,
	cstrike = true
}

local mapName = game.GetMap()

if zb.OncePerMapModesMap ~= mapName then
	zb.OncePerMapModesMap = mapName
	zb.OncePerMapModesPlayed = {}
else
	zb.OncePerMapModesPlayed = zb.OncePerMapModesPlayed or {}
end

function zb.IsOncePerMapMode(name)
	return ONCE_PER_MAP_MODES[name] == true
end

function zb.HasPlayedOncePerMapMode(name)
	return zb.OncePerMapModesPlayed[name] == true
end

function zb.SanitizeOncePerMapRoundList()
	if not zb.RoundListIsAutomatic then return end

	local seen = {}
	if zb.IsOncePerMapMode(zb.nextround) then
		seen[zb.nextround] = true
	end

	local index = 1
	while index <= #(zb.RoundList or {}) do
		local name = zb.RoundList[index]
		if zb.IsOncePerMapMode(name) and (zb.HasPlayedOncePerMapMode(name) or seen[name]) then
			table.remove(zb.RoundList, index)
		elseif zb.IsOncePerMapMode(name) then
			seen[name] = true
			index = index + 1
		else
			index = index + 1
		end
	end
end

function zb.MarkOncePerMapModePlayed(name)
	if not zb.IsOncePerMapMode(name) then return end

	zb.OncePerMapModesPlayed[name] = true
	zb.SanitizeOncePerMapRoundList()
end

function zb.AddCurrentModePlayed()
	if not CurrentRound() then return end
	local mode = CurrentRound()
	local name = mode.name

	if mode.SubModes then
		name = mode.Type or "hmcd"
	end

	zb.AddModePlaytime(name, 1)
	zb.MarkOncePerMapModePlayed(name)
end

function zb.GetChance(name, addtbl)
	local saved = zb.ModesChances[name]
	if saved == nil then return 0 end

	local mode = zb:GetMode(name)
	local tbl = mode and zb.modes[mode]
	local newtbl = tbl and (tbl.Types and tbl.Types[name] or tbl)

	if newtbl and newtbl.ChanceFunction then
		local chance = newtbl:ChanceFunction(addtbl or {})
		if chance ~= nil then return chance end
	end

	return saved
end

function zb.GetModesChances()
	local newtbl = {}

	for _, name in pairs(zb.GetAvailableModes()) do
		if zb.ModesChances[name] ~= nil then
			newtbl[name] = zb.GetChance(name)
		end
	end

	return newtbl
end

function zb.WeightedChanceMode(modes_chances)
	local totalWeight = 0
	local adjustedChances = {}

	for name in pairs(modes_chances) do
		local newchance = zb.GetChance(name, {rounds = zb.RoundList})
		if newchance > 0 then
			adjustedChances[name] = newchance
			totalWeight = totalWeight + newchance
		end
	end

	if totalWeight <= 0 then return end

	local rnd = math.Rand(0, totalWeight)
	local cumulative = 0

	for name, chance in pairs(adjustedChances) do
		cumulative = cumulative + chance
		if rnd <= cumulative then return name end
	end
end

function zb.GetWorldSize()
	/*
	local world = game.GetWorld()
	local worldMin = world:GetInternalVariable("m_WorldMins")
	local worldMax = world:GetInternalVariable("m_WorldMaxs")
	local size = worldMin:Distance(worldMax)

	return size + (zb.BigMaps[ game.GetMap() ] and 5000 or 0)
	*/

	local dist = 0
	local pts = zb.GetMapPoints( "RandomSpawns" )

	for _, pnt in pairs(pts) do
		for _, pnt2 in pairs(pts) do
			dist = math.max(dist, pnt.pos:DistToSqr(pnt2.pos))
		end
	end

	return math.sqrt(dist)
end

function zb.GetRoundName(name)
	local mode = zb:GetMode(name)
	if not mode or not zb.modes[mode] then return end
	return zb.modes[mode].PrintName
end

zb.RoundList = zb.RoundList or {}
if zb.RoundListIsAutomatic == nil then zb.RoundListIsAutomatic = true end
zb.SanitizeOncePerMapRoundList()

function zb.CheckChances()
	if #zb.RoundList == 0 then
		zb.RerollChances()
	end
	zb.SanitizeOncePerMapRoundList()

	local nextrnd = zb.nextround or zb.RoundList[1]
	print("Next round is: "..zb.GetRoundName(nextrnd).." ("..nextrnd..")")

	for i = 1, #zb.RoundList do
		print("Round " .. (i + 1) .. " will be " .. zb.GetRoundName(zb.RoundList[i]) .. " (" .. zb.RoundList[i] .. ")")
	end
end

local STANDARD_MODES = {
	soe = true,
	standard = true,
	gunfreezone = true
}

function zb.RerollChances()
	zb.RoundList = {}
	zb.RoundListIsAutomatic = true

	local chances = zb.GetModesChances()
	local standardPool = {}
	local specialPool = {}

	for name, chance in pairs(chances) do
		if chance > 0 and (not zb.IsOncePerMapMode(name) or not zb.HasPlayedOncePerMapMode(name)) then
			if STANDARD_MODES[name] then
				standardPool[name] = chance
			else
				specialPool[name] = chance
			end
		end
	end

	local hasStandard = next(standardPool) ~= nil
	local last = zb.CROUND
	if hasStandard and STANDARD_MODES[last] then last = nil end

	for i = 1, 20 do
		local preferSpecial = hasStandard and i % 4 == 0
		local pool = (preferSpecial or not hasStandard) and specialPool or standardPool
		local exclude = (preferSpecial or not hasStandard) and last or nil
		local saved = exclude and pool[exclude]
		if saved ~= nil then pool[exclude] = nil end

		local round = zb.WeightedChanceMode(pool)
		if saved ~= nil then pool[exclude] = saved end
		if not round and saved ~= nil then round = zb.WeightedChanceMode(pool) end
		if not round and hasStandard then
			round = zb.WeightedChanceMode(preferSpecial and standardPool or specialPool)
		end
		if not round then break end

		zb.RoundList[i] = round
		if not hasStandard or not STANDARD_MODES[round] then last = round end

		if zb.IsOncePerMapMode(round) then
			standardPool[round] = nil
			specialPool[round] = nil
		end
	end

	local queued = zb.RoundList[1] ~= nil
	if queued then
		zb.nextround = table.remove(zb.RoundList, 1)
	else
		print("Modechances.json has no modes")
	end
	zb.SanitizeOncePerMapRoundList()
	return queued
end

function zb.GetModesInfo()
	local modesInfo = {}

	if zb.ModeVoteSelect and zb.ModeVoteSelect.GetSelectorKeys then
		for _, name in ipairs(zb.ModeVoteSelect.GetSelectorKeys()) do
			local mode = zb.modes[name]

			if mode then
				table.insert(modesInfo, {
					key = name,
					name = mode.PrintName or mode.name or name,
					description = mode.Description or "",
					canlaunch = (mode.CanLaunch and mode:CanLaunch() and 1 or 0)
				})
			end
		end

		if #modesInfo > 0 then return modesInfo end
	end

	for name, mode in pairs(zb.modes) do
		if mode.Types then
			for name2, mode2 in pairs(mode.Types) do
				table.insert(modesInfo, {
					key = name2,
					name = (mode.PrintName or mode.name or name).."/"..name2,
					description = mode.Description or "",
					canlaunch = (mode:CanLaunch() and 1 or 0)
				})
			end
		else
			table.insert(modesInfo, {
				key = name,
				name = mode.PrintName or mode.name or name,
				description = mode.Description or "",
				canlaunch = (mode:CanLaunch() and 1 or 0)
			})
		end
	end

	return modesInfo
end


function zb.SetRoundList(newList)
	local newLista = table.Copy(newList)
	if #newLista > 0 then
		zb.RoundListIsAutomatic = false
		zb.nextround = table.remove(newLista, 1)
		zb.RoundList = newLista
	else
		zb.RerollChances()
	end
end


util.AddNetworkString("ZB_SendModesInfo")
util.AddNetworkString("ZB_SendRoundList")
util.AddNetworkString("ZB_RequestRoundList")
util.AddNetworkString("ZB_UpdateRoundList")
util.AddNetworkString("ZB_NotifyRoundListChange")


function zb.SendModesInfoToClient(ply)
	net.Start("ZB_SendModesInfo")
		net.WriteTable(zb.GetModesInfo())
	net.Send(ply)
end


function zb.SendRoundListToClient(ply)
	zb.SanitizeOncePerMapRoundList()
	local force = forcemodeconvar:GetString()
	if force == "" then force = zb.forcemode or "random" end
	zb.forcemode = force
	net.Start("ZB_SendRoundList")
		net.WriteTable(zb.RoundList)
		net.WriteString(zb.nextround or "")
		net.WriteString(force)
	net.Send(ply)
end

function zb.SyncForceModeToAdmins()
	for _, admin in ipairs(zb.GetAllAdmins()) do
		zb.SendRoundListToClient(admin)
	end
end


hook.Add("PlayerInitialSpawn", "ZB_SendModesOnSpawn", function(ply)
	if ply:IsAdmin() then
		timer.Simple(2, function()
			if IsValid(ply) then
				zb.SendModesInfoToClient(ply)
				zb.SendRoundListToClient(ply)
			end
		end)
	end
end)


net.Receive("ZB_RequestRoundList", function(len, ply)
	if IsValid(ply) and ply:IsAdmin() then
		zb.SendModesInfoToClient(ply)
		zb.SendRoundListToClient(ply)
	end
end)

net.Receive("ZB_UpdateRoundList", function(len, ply)
	if not IsValid(ply) or not ply:IsAdmin() then return end

	local newList = net.ReadTable()
	net.ReadBool()

	zb.SetRoundList(newList)

	net.Start("ZB_NotifyRoundListChange")
		net.WriteString(ply:Nick())
	net.Send(zb.GetAllAdmins())

	for _, admin in ipairs(zb.GetAllAdmins()) do
		zb.SendRoundListToClient(admin)
	end
end)

function zb:RoundStart()
	if CurTime() < self:GetMapJoinWaitUntil() then return false end
	if not self.MapJoinWindow.complete and not self.MapJoinWindow.prepared then return false end
	self.MapJoinWindow.complete = true
	publishMapJoinDeadline(0)
	if CurrentRound().shouldfreeze then zb:Unfreeze() end

	zb.ROUND_STATE = 1
	zb.START_TIME = nil

	local mode = CurrentRound()

	VFIRE_DISABLED = (mode.name == "coop")

	zb.ROUND_BEGIN = CurTime()
	hg.UpdateRoundTime(mode.ROUND_TIME)

	net.Start("RoundInfo")
		net.WriteString(mode.name or "hmcd")
		net.WriteInt(zb.ROUND_STATE, 4)
	net.Broadcast()

	zb.forcemode = forcemodeconvar:GetString()
	if zb.forcemode == "" then zb.forcemode = "random" end

	zb.AddCurrentModePlayed()

	CurrentRound():RoundStart()

	local rerolled = #zb.RoundList == 0 and zb.RerollChances()
	zb.SanitizeOncePerMapRoundList()

	-- Reroll already moved the upcoming mode into nextround. Popping again skipped it.
	local nextMode = rerolled and zb.nextround or table.remove(zb.RoundList, 1)
	print("Next game mode is " .. tostring(nextMode))

	NextRound(zb.forcemode ~= "random" and zb.forcemode or (nextMode or "hmcd"))

	if CurrentRound().RoundStartPost then
		CurrentRound():RoundStartPost()
	end

	hook.Run("ZB_StartRound")

	--zb.GetAllPoints(true)

	for _, admin in ipairs(zb.GetAllAdmins()) do
		zb.SendRoundListToClient(admin)
	end
end

concommand.Add("zb_checkchances",function(ply) if ply:IsAdmin() then zb.CheckChances() end end)
concommand.Add("zb_rerollchances",function(ply) if ply:IsAdmin() then zb.RerollChances() zb.CheckChances() end end)

util.AddNetworkString("AdminSetGameMode")
util.AddNetworkString("AdminEndRound")

net.Receive("AdminSetGameMode", function(_, ply)
	if not IsValid(ply) or not ply:IsAdmin() then return end

	local command = net.ReadString()
	local modeKey = net.ReadString()
	net.ReadBool()

	if command == "setmode" then
		NextRound(modeKey)
		ply:ChatPrint("Game mode set to: " .. modeKey)
	elseif command == "setforcemode" then
		forcemodeconvar:SetString(modeKey)
		zb.forcemode = modeKey
		if modeKey == "random" then
			ply:ChatPrint("Force mode disabled")
		else
			NextRound(modeKey)
			ply:ChatPrint("Force mode set to: " .. modeKey)
		end
		zb.SyncForceModeToAdmins()
	end
end)

net.Receive("AdminEndRound", function(_, ply)
	if not IsValid(ply) or not ply:IsAdmin() then return end
	ply:ChatPrint("Round ended!")
	zb:EndRound()
end)

concommand.Add("AdminEndRound", function(ply)
	if IsValid(ply) and not ply:IsAdmin() then return end
	if IsValid(ply) then ply:ChatPrint("Round ended!") else print("Round ended!") end
	zb:EndRound()
end)

function zb:Unfreeze()
	for _, ply in player.Iterator() do
		if ply:Alive() then ply:Freeze(false) end
	end
end

function zb:Freeze()
	for _, ply in player.Iterator() do
		if ply:Alive() then ply:Freeze(true) end
	end
end

function zb.GetAllAdmins()
	local admins = {}
	for _, ply in player.Iterator() do
		if ply:IsAdmin() then
			admins[#admins + 1] = ply
		end
	end
	return admins
end

COMMANDS.setmode = {
	function(ply, args)
		if not ply:IsAdmin() then ply:ChatPrint("You don't have access") return end
		if not args[1] or (not zb:GetMode(args[1]) and args[1] ~= "random") then return end
		ply:ChatPrint(args[1])
		NextRound(args[1])
	end,
	0
}

COMMANDS.setforcemode = {
	function(ply, args)
		if not ply:IsAdmin() then ply:ChatPrint("You don't have access") return end
		if not args[1] or (not zb:GetMode(args[1]) and args[1] ~= "random") then return end
		forcemodeconvar:SetString(args[1])
		zb.forcemode = args[1]
		ply:ChatPrint(args[1])
		if args[1] ~= "random" then
			NextRound(args[1])
		end
		zb.SyncForceModeToAdmins()
	end, 0
}

COMMANDS.endround = {
	function(ply)
		if not ply:IsAdmin() then
			ply:ChatPrint("You don't have access")
			return
		end
		zb:EndRound()
	end, 0
}
