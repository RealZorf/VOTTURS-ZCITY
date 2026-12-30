util.AddNetworkString("ZB_RoundAlgorithm")

local algorithmFile = "zbattle/roundorder.json"

zb.RoundAlgorithm = nil
zb.RoundHistory = zb.RoundHistory or {}

local function cleanAlgorithm(cfg)
	if not istable(cfg) or not istable(cfg.entries) then return end

	local clean = {entries = {}}
	for i = 1, math.min(#cfg.entries, 64) do
		local entry = cfg.entries[i]
		if not istable(entry) or not istable(entry.modes) then continue end

		local modes, seen = {}, {}
		for _, item in ipairs(entry.modes) do
			if not istable(item) or not zb.validModeChances[item.mode] or seen[item.mode] then continue end
			seen[item.mode] = true
			modes[#modes + 1] = {mode = item.mode, chance = math.Clamp(math.Round(tonumber(item.chance) or 0), 0, 100), once = item.once and true or nil}
		end
		if #modes == 0 then continue end

		clean.entries[#clean.entries + 1] = {
			name = entry.name and string.sub(string.Trim(tostring(entry.name)), 1, 32) or #modes > 1 and "Group" or nil,
			times = math.Clamp(math.Round(tonumber(entry.times) or 1), 1, 50),
			modes = modes
		}
	end

	if #clean.entries > 0 then return clean end
end

function zb.DefaultRoundAlgorithm()
	local modes, total = {}, 0
	for name, chance in SortedPairs(zb.ModesChances) do
		local mode = zb:GetMode(name)
		if chance <= 0 or mode == "coop" or mode == "fear" then continue end
		modes[#modes + 1] = {mode = name, chance = chance}
		total = total + chance
	end
	for _, item in ipairs(modes) do item.chance = math.max(math.Round(item.chance / total * 100), 1) end

	return {entries = {{name = "Random mode", times = 15, modes = modes}}}
end

function zb.GetRoundAlgorithm()
	zb.RoundAlgorithm = zb.RoundAlgorithm or cleanAlgorithm(util.JSONToTable(file.Read(algorithmFile, "DATA") or "")) or zb.DefaultRoundAlgorithm()
	return zb.RoundAlgorithm
end

function zb.GetPlayableModes()
	local playable = {}
	for _, name in ipairs(zb.GetAvailableModes()) do playable[name] = true end
	return playable
end

function zb.RerollChances(resume)
	local keep = not resume and zb.nextround and (zb.ROUND_STATE == 0 or zb.forcemode ~= "random" or zb.RoundsLeft and zb.nextround == zb.CROUND)
	local history = zb.RoundHistory
	if keep and not (zb.RoundsLeft and zb.nextround == zb.CROUND and history[#history] == zb.nextround) then
		history = table.Copy(history)
		history[#history + 1] = zb.nextround
	end

	local cfg = zb.GetRoundAlgorithm()
	zb.RoundListIsAutomatic = true
	zb.RoundList = zb.GenerateRounds(zb.GetRoundSlots(cfg, zb.GetPlayableModes()), history, math.Clamp(zb.GetRoundLimit(cfg) - #history, 1, 20))

	if #zb.RoundList == 0 then
		print("The round order has no playable modes")
		return false
	end

	if not keep then zb.nextround = table.remove(zb.RoundList, 1) end
	return true
end

net.Receive("ZB_RoundAlgorithm", function(_, ply)
	if not ply:IsSuperAdmin() then return end

	local save = net.ReadBool()
	if save then
		local cfg = cleanAlgorithm(util.JSONToTable(util.Decompress(net.ReadData(net.ReadUInt(16)), 262144) or ""))
		if not cfg then return ply:ChatPrint("Add at least one mode to the round order first.") end

		zb.RoundAlgorithm = cfg
		file.CreateDir("zbattle")
		file.Write(algorithmFile, util.TableToJSON(cfg, true))
		if zb.RoundListIsAutomatic then zb.RerollChances() end

		local admins = zb.GetAllAdmins()
		net.Start("ZB_NotifyRoundListChange")
			net.WriteString(ply:Nick())
		net.Send(admins)
		for _, admin in ipairs(admins) do zb.SendRoundListToClient(admin) end
	end

	local modes, playable = {}, zb.GetPlayableModes()
	for name in pairs(zb.validModeChances) do
		local mode = zb.modes[zb:GetMode(name)]
		if mode then modes[#modes + 1] = {key = name, name = mode.PrintName or name, ready = playable[name]} end
	end

	local data = util.Compress(util.TableToJSON({config = zb.GetRoundAlgorithm(), default = zb.DefaultRoundAlgorithm(), modes = modes, done = save}))
	net.Start("ZB_RoundAlgorithm")
		net.WriteUInt(#data, 16)
		net.WriteData(data, #data)
	net.Send(ply)
end)
