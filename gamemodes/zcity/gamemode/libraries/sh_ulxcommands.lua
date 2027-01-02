if not ulx then return end

local modeNames = {}
hook.Add("Initialize", "ZC_CommandModes", function()
	for name, mode in pairs(zb.modes) do
		modeNames[#modeNames + 1] = name
		for typeName in pairs(mode.Types or {}) do modeNames[#modeNames + 1] = typeName end
	end
	table.sort(modeNames)
	table.insert(modeNames, 1, "random")
end)

local function register(category, name, say, help, ...)
	local cmd = ulx.command(category, "ulx " .. name, ulx[name], say)
	for _, param in ipairs({...}) do cmd:addParam(param) end
	cmd:help(help)
	if SERVER and not ULib.ucl.accessCategories["ulx " .. name] then ULib.ucl.registerAccess("ulx " .. name, nil, help, "Command") end
	return cmd
end

function ulx.god(calling_ply, target_plys, should_revoke)
	for _, ply in ipairs(target_plys) do hg.SetGodMode(ply, not should_revoke) end
	ulx.fancyLogAdmin(calling_ply, true, should_revoke and "#A revoked god mode from #T" or "#A granted god mode upon #T", target_plys)
end

local god = register("Z-City", "god", "!god", "Makes players immortal.", {type = ULib.cmds.PlayersArg, ULib.cmds.optional}, {type = ULib.cmds.BoolArg, invisible = true})
god:setOpposite("ulx ungod", {nil, nil, true}, "!ungod")

function ulx.cloak(calling_ply, target_plys, should_uncloak)
	for _, ply in ipairs(target_plys) do
		ply.cloak = not should_uncloak
		ply:SetMaterial(ply.cloak and "NULL" or nil)
		ply:DrawShadow(not ply.cloak)
		hg.SafeSetCollisionGroup(ply, ply.cloak and COLLISION_GROUP_DEBRIS or COLLISION_GROUP_PLAYER)
		ply:RemoveAllDecals()
	end
	ulx.fancyLogAdmin(calling_ply, true, should_uncloak and "#A uncloaked #T" or "#A cloaked #T", target_plys)
end

local cloak = register("Z-City", "cloak", "!cloak", "Makes players invisible.", {type = ULib.cmds.PlayersArg, ULib.cmds.optional}, {type = ULib.cmds.BoolArg, invisible = true})
cloak:setOpposite("ulx uncloak", {nil, nil, true}, "!uncloak")

function ulx.power(calling_ply, target_plys)
	for _, ply in ipairs(target_plys) do
		hg.SetPower(ply, not ply.ZCPowerEnabled)
		ulx.fancyLogAdmin(calling_ply, true, ply.ZCPowerEnabled and "#A enabled super power for #T" or "#A disabled super power for #T", ply)
	end
end

register("Z-City", "power", "!power", "Toggles super power for players.", {type = ULib.cmds.PlayersArg, ULib.cmds.optional})

function ulx.respawn(calling_ply, target_plys)
	for _, ply in ipairs(target_plys) do
		ply:Spawn()
		ApplyAppearance(ply)
		ply:SelectWeapon(ply:Give("weapon_hands_sh"))
	end
	ulx.fancyLogAdmin(calling_ply, true, "#A respawned #T", target_plys)
end

register("Z-City", "respawn", {"!respawn", "!sendtospawn"}, "Respawns players at a spawn point. Also allows respawning people into bodies from the context menu.", {type = ULib.cmds.PlayersArg, ULib.cmds.optional})

function ulx.give(calling_ply, target_plys, class)
	local affected = {}
	for _, ply in ipairs(target_plys) do
		local ent = ply:Alive() and ply:Give(class)
		if not IsValid(ent) then continue end
		ent:Use(ply)
		affected[#affected + 1] = ply
	end

	if #affected == 0 then
		ULib.tsayError(calling_ply, "Couldn't give '" .. class .. "' to anyone.", true)
		return
	end
	ulx.fancyLogAdmin(calling_ply, true, "#A gave #s to #T", class, affected)
end

register("Z-City", "give", "!give", "Gives players a weapon or item by class name.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.StringArg, hint = "class"})

function ulx.size(calling_ply, target_plys, scale)
	for _, ply in ipairs(target_plys) do hg.SetPlayerModelScale(ply, scale, "manual") end
	ulx.fancyLogAdmin(calling_ply, true, "#A set the size of #T to #s", target_plys, tostring(scale))
end

register("Z-City", "size", {"!size", "!scale", "!setsize", "!setscale", "!modelscale", "!setmodelscale"}, "Changes how big players are. 1 is normal.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.NumArg, min = 0.1, max = 10, default = 1, hint = "size"})

function ulx.setmodel(calling_ply, target_plys, model)
	local affected = {}
	for _, ply in ipairs(target_plys) do
		if not ply:Alive() then continue end
		local appearance = ply.CurAppearance or hg.Appearance.GetRandomAppearance()
		appearance.AColthes = ""
		ply:SetNetVar("Accessories", "")
		ply:SetModel(model)
		ply:SetSubMaterial()
		ply:SetPlayerColor(ply:GetNWVector("PlayerColor", vector_origin))
		affected[#affected + 1] = ply
	end
	if #affected > 0 then ulx.fancyLogAdmin(calling_ply, true, "#A set the model of #T to #s", affected, model) end
end

register("Z-City", "setmodel", {"!setmodel", "!model", "!playermodel", "!setplayermodel"}, "Changes the model of players until they respawn.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.StringArg, hint = "model path"})

function ulx.playerclass(calling_ply, target_plys, class)
	if not player.classList[class] then
		ULib.tsayError(calling_ply, "Unknown class. Available: " .. table.concat(table.GetKeys(player.classList), ", "), true)
		return
	end
	for _, ply in ipairs(target_plys) do ply:SetPlayerClass(class) end
	ulx.fancyLogAdmin(calling_ply, true, "#A set the class of #T to #s", target_plys, class)
end

register("Z-City", "playerclass", "!playerclass", "Changes the player class of players.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.StringArg, hint = "class", ULib.cmds.takeRestOfLine})

function ulx.notify(calling_ply, target_plys, message)
	for _, ply in ipairs(target_plys) do ply:Notify(message, 0) end
	ulx.fancyLogAdmin(calling_ply, true, "#A sent #T the notification #s", target_plys, message)
end

register("Z-City", "notify", "!notify", "Shows players a message on their screen.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.StringArg, hint = "message", ULib.cmds.takeRestOfLine})

function ulx.punish(calling_ply, target_ply)
	local character = hg.GetCurrentCharacter(target_ply)
	for _, name in ipairs({"AnotherLightningEffect", "PunishLightningEffect"}) do
		net.Start(name)
			net.WriteEntity(character)
		net.Broadcast()
	end
	character:EmitSound("snd_jack_hmcd_lightning.wav")

	local attacker = IsValid(calling_ply) and calling_ply or character
	local dmg = DamageInfo()
	dmg:SetDamage(1000)
	dmg:SetAttacker(attacker)
	dmg:SetInflictor(attacker)
	dmg:SetDamageType(DMG_SHOCK)
	character:TakeDamageInfo(dmg)
	ulx.fancyLogAdmin(calling_ply, true, "#A struck #T with lightning", target_ply)
end

register("Z-City", "punish", "!punish", "Kills a player with a lightning strike.", {type = ULib.cmds.PlayerArg})

function ulx.pluv(calling_ply)
	if not IsValid(calling_ply) then return end
	net.Start("PluvCommand")
	net.Send(calling_ply)
end

register("Z-City", "pluv", "!pluv", "Pluv.")

function ulx.permamodel(calling_ply)
	if not IsValid(calling_ply) then return end

	if not hg or not hg.Appearance or not hg.Appearance.TogglePermamodel then
		ULib.tsayError(calling_ply, "Permamodel is not available right now.", true)
		return
	end

	local enabled = hg.Appearance.TogglePermamodel(calling_ply)
	calling_ply:ChatPrint(enabled and "Permamodel on: you spawn with your selected player model." or "Permamodel off: you spawn with your appearance again.")
	ulx.fancyLogAdmin(calling_ply, enabled and "#A enabled permamodel" or "#A disabled permamodel")
end

register("Z-City", "permamodel", "!permamodel", "Toggles always spawning with your selected player model.")

function ulx.addpoints(calling_ply, target_plys, amount)
	local affected = {}
	for _, ply in ipairs(target_plys) do
		local vars = hg.PointShop.PlayerInstances[ply:SteamID64()]
		if not vars then
			ULib.tsayError(calling_ply, ply:Nick() .. "'s points are still loading. Try again in a moment.", true)
			continue
		end
		ply:PS_SetPoints(vars.points + amount)
		affected[#affected + 1] = ply
	end

	if #affected > 0 then ulx.fancyLogAdmin(calling_ply, "#A added #i pointshop points to #T", amount, affected) end
end

register("Z-City", "addpoints", "!addpoints", "Gives players pointshop points.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.NumArg, min = 1, hint = "points", ULib.cmds.round})

function ulx.removepoints(calling_ply, target_plys, amount)
	local affected = {}
	for _, ply in ipairs(target_plys) do
		local vars = hg.PointShop.PlayerInstances[ply:SteamID64()]
		if not vars then
			ULib.tsayError(calling_ply, ply:Nick() .. "'s points are still loading. Try again in a moment.", true)
			continue
		end
		ply:PS_SetPoints(math.max(vars.points - amount, 0))
		affected[#affected + 1] = ply
	end

	if #affected > 0 then ulx.fancyLogAdmin(calling_ply, "#A removed #i pointshop points from #T", amount, affected) end
end

register("Z-City", "removepoints", "!removepoints", "Takes pointshop points from players. Stops at 0.", {type = ULib.cmds.PlayersArg}, {type = ULib.cmds.NumArg, min = 1, hint = "points", ULib.cmds.round})

function ulx.guiltadmin(calling_ply)
	if not IsValid(calling_ply) then return end

	net.Start("zcity_guilt_admin_openmenu")
	net.Send(calling_ply)
	ulx.fancyLogAdmin(calling_ply, "#A opened the guilt admin menu")
end

register("Z-City", "guiltadmin", "!guiltadmin", "Opens the guilt admin menu.")

function ulx.innoclass(calling_ply, target_ply, class_name)
	target_ply = IsValid(target_ply) and target_ply or calling_ply
	local homicide_mode = zb and zb.modes and zb.modes.hmcd
	if not homicide_mode or not homicide_mode.NormalizeProfessionId or not homicide_mode.ApplyProfessionSelection then
		ULib.tsayError(calling_ply, "The Homicide class system is not available right now.", true)
		return
	end

	local profession_id = homicide_mode.NormalizeProfessionId(class_name or "")
	local mode = CurrentRound()
	local round_type = mode and mode.name == "hmcd" and mode.Type or nil
	local available_classes = homicide_mode.GetAvailableProfessionList and homicide_mode.GetAvailableProfessionList(round_type) or ""

	if not profession_id then
		ULib.tsayError(calling_ply, "Unknown innocent class '" .. string.Trim(class_name or "") .. "'. Available classes: " .. available_classes, true)
		return
	end

	if round_type and homicide_mode.RoleChooseRoundTypes[round_type] and not homicide_mode.RoleChooseRoundTypes[round_type].Professions[profession_id] then
		ULib.tsayError(calling_ply, "The class '" .. profession_id .. "' is not available in this Homicide type. Available classes: " .. available_classes, true)
		return
	end

	homicide_mode.ApplyProfessionSelection(calling_ply, target_ply, profession_id)
	ulx.fancyLogAdmin(calling_ply, "#A set #T's innocent class to #s", target_ply, (homicide_mode.Professions[profession_id] and homicide_mode.Professions[profession_id].Name) or profession_id)
end

register("Z-City Rounds", "innoclass", nil, "Sets a player's preferred Homicide innocent class.", {type = ULib.cmds.PlayerArg, default = "^", ULib.cmds.optional}, {type = ULib.cmds.StringArg, hint = "class", completes = {"builder", "cook", "engineer", "huntsman", "lucky guy", "medic", "thug"}, ULib.cmds.takeRestOfLine})

function ulx.hmcdtraitor(calling_ply, target_ply)
	local mode = CurrentRound()
	target_ply = IsValid(target_ply) and target_ply or calling_ply

	if not mode or mode.name ~= "hmcd" then
		ULib.tsayError(calling_ply, "This only works in Homicide.", true)
		return
	end

	if zb.ROUND_STATE ~= 1 then
		ULib.tsayError(calling_ply, "This only works while a Homicide round is running.", true)
		return
	end

	if not IsValid(target_ply) or target_ply:Team() == TEAM_SPECTATOR then
		ULib.tsayError(calling_ply, "Spectators cannot be set as the main traitor.", true)
		return
	end

	for _, ply in player.Iterator() do
		if ply ~= target_ply and ply.MainTraitor then
			ply.MainTraitor = false
		end
	end

	target_ply.Profession = nil
	target_ply.isTraitor = true
	target_ply.isGunner = false
	target_ply.MainTraitor = true
	target_ply.SubRole = nil

	ApplyAppearance(target_ply, nil, nil, nil, true)
	target_ply:Spawn()
	target_ply:GetRandomSpawn()

	if not target_ply:Alive() then
		ULib.tsayError(calling_ply, "The traitor role could not be applied.", true)
		return
	end

	target_ply:SetSuppressPickupNotices(true)
	target_ply.noSound = true

	if mode.Type == "supermario" and mode.Types.supermario and mode.Types.supermario.CustomJump then
		mode.Types.supermario.CustomJump(target_ply)
	end

	local role_round = mode.RoleChooseRoundTypes and mode.RoleChooseRoundTypes[mode.Type]
	if role_round then
		local default_role = role_round.TraitorDefaultRole or (mode.Type == "soe" and "traitor_default_soe" or "traitor_default")
		local convar_name = mode.Type == "soe" and mode.ConVarName_SubRole_Traitor_SOE or mode.ConVarName_SubRole_Traitor
		local sub_role = (convar_name and target_ply:GetInfo(convar_name)) or default_role
		local role_info = mode.SubRoles[sub_role]

		if not role_info or not role_round.Traitor[sub_role] then
			sub_role = default_role
			role_info = mode.SubRoles[sub_role]
		end

		if role_info and role_info.SpawnFunction then
			target_ply.SubRole = sub_role
			role_info.SpawnFunction(target_ply)
		end
	elseif mode.Types[mode.Type] and mode.Types[mode.Type].TraitorLoot then
		mode.Types[mode.Type].TraitorLoot(target_ply)
	end

	if mode.Type == "soe" then
		local walkie_talkie = target_ply:Give("weapon_walkie_talkie")
		if IsValid(walkie_talkie) and walkie_talkie.Frequencies then
			mode.TraitorFrequency = mode.TraitorFrequency or math.random(1, #walkie_talkie.Frequencies)
			walkie_talkie.Frequency = mode.TraitorFrequency
			target_ply:ChatPrint("Walkie-Talkie Frequency = " .. walkie_talkie.Frequencies[mode.TraitorFrequency])
		end
	end

	local hands = target_ply:Give("weapon_hands_sh")
	if IsValid(hands) then
		target_ply:SetActiveWeapon(hands)
	end

	target_ply:SetNetVar("flashlight", false)
	timer.Simple(0.1, function()
		if not IsValid(target_ply) then return end
		target_ply.noSound = false
		target_ply:SetSuppressPickupNotices(false)
	end)

	local traitor_amt = 0
	local assistants = {}
	for _, other_ply in player.Iterator() do
		if not other_ply.isTraitor then continue end
		traitor_amt = traitor_amt + 1

		local appearance = other_ply.CurAppearance or {}
		local color = appearance.AColor or (other_ply.GetPlayerColor and other_ply:GetPlayerColor():ToColor()) or color_white
		assistants[#assistants + 1] = {
			IsColor(color) and color or Color(color.r, color.g, color.b),
			appearance.AName or (other_ply.GetPlayerName and other_ply:GetPlayerName()) or other_ply:Nick() or "error"
		}
	end

	net.Start("HMCD_RoundStart")
		net.WriteBool(true)
		net.WriteBool(false)
		net.WriteString(mode.Type or "standard")
		net.WriteBool(true)
		net.WriteString(target_ply.SubRole or "")
		net.WriteBool(true)
		net.WriteString(mode.TraitorWord or "")
		net.WriteString(mode.TraitorWordSecond or "")
		net.WriteUInt(traitor_amt, mode.TraitorExpectedAmtBits)
		for _, info in ipairs(assistants) do
			net.WriteColor(info[1], false)
			net.WriteString(info[2])
		end
		net.WriteString(target_ply.Profession or "")
	net.Send(target_ply)

	timer.Simple(0.5, function()
		if IsValid(target_ply) and target_ply.isTraitor and target_ply.MainTraitor then
			mode:SendTraitorAssistants(target_ply)
		end
	end)

	local role = mode.Roles[mode.Type] and mode.Roles[mode.Type].traitor
	if role then
		zb.GiveRole(target_ply, role.name, role.color)
	end

	mode:BroadcastTraitorAssistants()

	if target_ply == calling_ply then
		ulx.fancyLogAdmin(calling_ply, "#A made themselves the main traitor in Homicide")
	else
		ulx.fancyLogAdmin(calling_ply, "#A made #T the main traitor in Homicide", target_ply)
	end
end

register("Z-City Rounds", "hmcdtraitor", "!hmcdtraitor", "Makes a player the main traitor in the current Homicide round.", {type = ULib.cmds.PlayerArg, default = "^", ULib.cmds.optional})

local function announce(str)
	ULib.tsay(_, str)
	ulx.logString(str)
	Msg(str .. "\n")
end

local function voteModeDone(t)
	local winner, winnernum
	for id, numvotes in pairs(t.results) do
		if not winner or numvotes > winnernum then
			winner = id
			winnernum = numvotes
		end
	end

	local modeName = winner and t.options[winner]
	local mode = modeName and zb.modes[modeName]
	if mode and mode.CanLaunch and mode:CanLaunch() then
		announce("Vote results: Mode '" .. modeName .. "' won. (" .. winnernum .. "/" .. t.voters .. ")")
		NextRound(modeName)
	elseif modeName then
		announce("Vote results: Mode '" .. modeName .. "' cannot be launched.")
	else
		announce("Vote results: No mode won because no one voted!")
	end
end

function ulx.votemode(calling_ply, ...)
	if (calling_ply.CoolDownVote or 0) > CurTime() then
		ULib.tsayError(calling_ply, "Wait " .. math.Round(calling_ply.CoolDownVote - CurTime(), 1) .. " before create a new vote", true)
		return
	end
	calling_ply.CoolDownVote = CurTime() + 180

	if ulx.voteInProgress then
		ULib.tsayError(calling_ply, "There is already a vote in progress. Please wait for the current one to end.", true)
		return
	end

	local argv = {...}
	local seen = {}
	for _, modeName in ipairs(argv) do
		if seen[modeName] then
			ULib.tsayError(calling_ply, "Mode " .. modeName .. " was listed twice. Please try again")
			return
		end
		seen[modeName] = true

		local mode = zb.modes[modeName]
		if not (mode and mode.CanLaunch and mode:CanLaunch()) then
			ULib.tsayError(calling_ply, "Mode '" .. modeName .. "' cannot be launched.")
			return
		end
	end

	if #argv > 1 then
		ulx.doVote("Change mode to..", argv, voteModeDone)
		ulx.fancyLogAdmin(calling_ply, "#A started a votemode with options" .. string.rep(" #s", #argv), ...)
	elseif #argv == 1 then
		ulx.doVote("Change mode to " .. argv[1] .. "?", {"Yes", "No"}, function(t)
			if (t.results[1] or 0) > (t.results[2] or 0) then
				voteModeDone({results = {[1] = t.results[1]}, options = argv, voters = t.voters})
			else
				announce("Vote results: Mode change to '" .. argv[1] .. "' was rejected.")
			end
		end)
		ulx.fancyLogAdmin(calling_ply, "#A started a votemode for #s", argv[1])
	else
		ULib.tsayError(calling_ply, "You must provide at least one option for the vote.", true)
	end
end

register("Z-City Rounds", "votemode", "!votemode", "Starts a public mode vote.", {type = ULib.cmds.StringArg, completes = {"tdm", "gwars", "riot", "criresp", "defense", "hl2dm", "hl3", "assassinsgreed", "dm", "dmduo", "cstrike", "ww2", "lastmanstanding", "sandbox", "tdmmelee"}, hint = "mode", ULib.cmds.restrictToCompletes, ULib.cmds.takeRestOfLine, repeat_min = 1, repeat_max = 10})

function ulx.forcemode(calling_ply, mode)
	if mode == "random" then zb.RerollChances() else NextRound(mode) end
	ulx.fancyLogAdmin(calling_ply, true, "#A set the next mode to #s", mode)
end

register("Z-City Rounds", "forcemode", {"!forcemode", "!setmode"}, "Picks the mode of the next round. Also opens the F6 mode menu.", {type = ULib.cmds.StringArg, completes = modeNames, hint = "mode", ULib.cmds.restrictToCompletes})

function ulx.lockmode(calling_ply, mode)
	zb.SetForceMode(mode)
	ulx.fancyLogAdmin(calling_ply, true, mode == "random" and "#A unlocked the mode" or "#A locked every round to #s", mode ~= "random" and mode or nil)
end

register("Z-City Rounds", "lockmode", {"!lockmode", "!setforcemode"}, "Plays the same mode every round until you set it to random.", {type = ULib.cmds.StringArg, completes = modeNames, hint = "mode", ULib.cmds.restrictToCompletes})

function ulx.endround(calling_ply)
	if zb.ROUND_STATE ~= 1 then
		ULib.tsayError(calling_ply, "There is no round running.", true)
		return
	end
	zb:EndRound()
	ulx.fancyLogAdmin(calling_ply, true, "#A ended the round")
end

register("Z-City Rounds", "endround", "!endround", "Ends the current round.")

function ulx.csround(calling_ply, kind)
	zb.nextcsround = kind
	PrintMessage(HUD_PRINTTALK, "Next CS round: " .. kind)
	ulx.fancyLogAdmin(calling_ply, true, "#A set the next CS round to #s", kind)
end

register("Z-City Rounds", "csround", {"!csround", "!nextcsround"}, "Picks the next CS round type. Also allows changing the amount of TDM rounds.", {type = ULib.cmds.StringArg, completes = {"bomb", "hostage"}, hint = "type", ULib.cmds.restrictToCompletes})

function ulx.point(calling_ply, action, group, number)
	if not IsValid(calling_ply) then return end
	if not zb.Points[group] then
		ULib.tsayError(calling_ply, "Unknown point group. Available: " .. table.concat(table.GetKeys(zb.Points), ", "), true)
		return
	end

	number = number == "*" and number or tonumber(number)
	if action ~= "new" and not number or action == "move" and number == "*" then
		ULib.tsayError(calling_ply, "Give the point number" .. (action == "remove" and ", or * for all." or "."), true)
		return
	end

	local pointData = {pos = calling_ply:GetPos(), ang = Angle(0, calling_ply:EyeAngles().y, 0)}
	if action == "new" then
		zb.CreateMapPoint(group, pointData)
	elseif action == "move" then
		zb.SetMapPoint(group, number, pointData, true)
	else
		zb.RemoveMapPoint(group, number ~= "*" and number, true, number == "*")
	end

	zb.SendPointsToPly(calling_ply)
	ulx.fancyLogAdmin(calling_ply, true, "#A edited the map point group #s", group)
end

register("Z-City Map", "point", "!point", "Adds, moves or removes map points at your position. Also allows the Point Editor tool.", {type = ULib.cmds.StringArg, completes = {"new", "move", "remove"}, hint = "action", ULib.cmds.restrictToCompletes}, {type = ULib.cmds.StringArg, hint = "group"}, {type = ULib.cmds.StringArg, default = "", hint = "number", ULib.cmds.optional})

function ulx.clearmaps(calling_ply)
	hg.ClearMapsTable()
	ulx.fancyLogAdmin(calling_ply, true, "#A cleared the completed co-op maps")
end

register("Z-City Map", "clearmaps", "!clearmaps", "Forgets which co-op maps were completed.")

function ulx.forcertv(calling_ply)
	if SolidMapVote.isOpen then
		ULib.tsayError(calling_ply, "A map vote is already open.", true)
		return
	end
	SolidMapVote.start()
	SolidMapVote.sendMessage({Color(0, 177, 106), IsValid(calling_ply) and calling_ply:Nick() or "Server Console", color_white, " has forced the mapvote!"}, true)
	ulx.fancyLogAdmin(calling_ply, true, "#A forced the map vote")
end

register("Z-City Map", "forcertv", {"!forcertv", "/forcertv", ".forcertv"}, "Starts the map vote right now.")
