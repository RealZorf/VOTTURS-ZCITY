local function IncluderFunc(fileName)
	if (fileName:find("sv_")) then
		if (SERVER) then
			include(fileName)
		end
	elseif (fileName:find("shared.lua") or fileName:find("sh_")) then
		if (SERVER) then
			AddCSLuaFile(fileName)
		end

		include(fileName)
	elseif (fileName:find("cl_")) then
		if (SERVER) then
			AddCSLuaFile(fileName)
		else
			include(fileName)
		end
	end
end

--please note that files inside folders are loaded first
local function LoadFromDir(directory)
	local files, folders = file.Find(directory .. "/*", "LUA")

	for _, v in ipairs(folders) do
		LoadFromDir(directory .. "/" .. v)
	end

	for _, v in ipairs(files) do
		IncluderFunc(directory .. "/" .. v)
	end
end

LoadFromDir("zcity/gamemode/libraries")

zb.modesHooks = {}
zb.modes = zb.modes or {}
zb.validModeChances = zb.validModeChances or {}

local function addModeHook( MODE, hookName, func )
	zb.modesHooks[MODE.name] = zb.modesHooks[MODE.name] or {}
	zb.modesHooks[MODE.name][hookName] = func

	hook.Add( hookName, "zb_modehook_" .. hookName, function( ... )
		local Current = zb.CROUND_MAIN or zb.CROUND or "tdm"

		local modeHooks = zb.modesHooks[Current]
		if modeHooks and modeHooks[hookName] then
			local ModeTable = zb.modes[Current]
			local a, b, c, d, e, f = modeHooks[hookName]( ModeTable, ... )

			if a ~= nil then
				return a, b, c, d, e, f
			end
		end
	end )
end

local function addModeHook( MODE, hookName, func )
	zb.modesHooks[MODE.name] = zb.modesHooks[MODE.name] or {}
	zb.modesHooks[MODE.name][hookName] = func

	hook.Add( hookName, "zb_modehook_" .. hookName, function( ... )
		local Current = zb.CROUND_MAIN or zb.CROUND or "tdm"

		local modeHooks = zb.modesHooks[Current]
		if modeHooks and modeHooks[hookName] then
			local ModeTable = zb.modes[Current]
			local a, b, c, d, e, f = modeHooks[hookName]( ModeTable, ... )

			if a ~= nil then
				return a, b, c, d, e, f
			end
		end
	end )
end

local function addModeHook( MODE, hookName, func )
	zb.modesHooks[MODE.name] = zb.modesHooks[MODE.name] or {}
	zb.modesHooks[MODE.name][hookName] = func

	hook.Add( hookName, "zb_modehook_" .. hookName, function( ... )
		local Current = zb.CROUND_MAIN or zb.CROUND or "tdm"

		local modeHooks = zb.modesHooks[Current]
		if modeHooks and modeHooks[hookName] then
			local ModeTable = zb.modes[Current]
			local a, b, c, d, e, f = modeHooks[hookName]( ModeTable, ... )

			if a ~= nil then
				return a, b, c, d, e, f
			end
		end
	end )
end

local modesChancesLoaded = false

local function InitMode()
	if table.IsEmpty(MODE) then return end

	local name = MODE.name
	local saved = zb.modes[name] and zb.modes[name].saved or {} -- saved table is used for saving data between hotloads

	if MODE.base then
		table.Inherit(MODE, zb.modes[MODE.base])

		for i, tbl in pairs(MODE) do
			if istable(MODE[i]) and istable(zb.modes[MODE.base][i]) then
				tbl2 = {}

				table.CopyFromTo(MODE[i], tbl2)

				MODE[i] = tbl2
			end
		end

		if MODE.AfterBaseInheritance then
			MODE:AfterBaseInheritance()
		end
	end

	zb.modes[name] = MODE
	zb.modes[name].saved = saved

	if SERVER then
		if MODE.SetupChances then
			local chances_before_setup = table.Copy(zb.ModesChances or {})
			if not modesChancesLoaded then
				MODE:SetupChances()
			end

			for chance_name in pairs(MODE.Types or {}) do
				zb.validModeChances[chance_name] = true
			end

			for chance_name in pairs(zb.ModesChances or {}) do
				if not chances_before_setup[chance_name] then
					zb.validModeChances[chance_name] = true
				end
			end
		else
			if not modesChancesLoaded and zb.ModesChances[name] == nil then
				zb.ModesChances[name] = MODE.Chance
			end
			zb.validModeChances[name] = true
		end
	end

	for k, v2 in pairs(MODE) do
		if isfunction(v2) then
			addModeHook(MODE, k, v2)
		end
	end
end

local chancesfile = "zbattle/modeschances.json"

if SERVER then
	hook.Add("ShutDown", "savechances", function()
		file.Write(chancesfile, util.TableToJSON(zb.ModesChances or {}, true))
	end)

	concommand.Add("zb_getmodeschances", function(ply)
		if IsValid(ply) and not ply:IsSuperAdmin() then return end

		local json = util.TableToJSON(zb.ModesChances, true)
		if IsValid(ply) then ply:zChatPrint(json) else print(json) end
	end)

	concommand.Add("zb_setmodechance", function(ply, cmd, args)
		if IsValid(ply) and not ply:IsSuperAdmin() then return end

		local mode = args[1]
		local chance = tonumber(args[2])
		if not mode or chance == nil or not zb.validModeChances[mode] then
			local msg = "zb_setmodechance <mode> <chance>"
			if IsValid(ply) then ply:zChatPrint(msg) else print(msg) end
			return
		end

		zb.ModesChances[mode] = chance

		local msg = mode .. " chance set to " .. chance
		if IsValid(ply) then ply:zChatPrint(msg) else print(msg) end
	end)

	concommand.Add("zb_savemodeschances", function(ply)
		if IsValid(ply) and not ply:IsSuperAdmin() then return end

		file.Write(chancesfile, util.TableToJSON(zb.ModesChances or {}, true))

		local msg = "Saved mode chances to data/" .. chancesfile
		if IsValid(ply) then ply:zChatPrint(msg) else print(msg) end
	end)
end

local function LoadModes()
	local directory = "zcity/gamemode/modes"
	local files, folders = file.Find(directory .. "/*", "LUA")
	local chancesChanged = false

	if SERVER then
		modesChancesLoaded = file.Exists(chancesfile, "DATA")
		zb.ModesChances = util.JSONToTable(file.Read(chancesfile, "DATA") or "") or {}
		zb.validModeChances = {}
	end

	for _, v in ipairs(files) do
		MODE = {}
		IncluderFunc(directory .. "/" .. v)
		InitMode()
		MODE = nil
	end

	for _, v in ipairs(folders) do
		MODE = {}
		LoadFromDir(directory .. "/" .. v)
		InitMode()
		MODE = nil
	end

	if SERVER then
		for modeName in pairs(zb.ModesChances) do
			if not zb.validModeChances[modeName] then
				zb.ModesChances[modeName] = nil
				chancesChanged = true
			end
		end
	end

	if SERVER and (chancesChanged or !file.Exists(chancesfile,  "DATA")) then
		file.Write(chancesfile, util.TableToJSON(zb.ModesChances, true))
	end
end

LoadModes()

print("Z-City modes loaded!")
