if not ULib then return end

local spawnmenu, context, tools, staff = "Z-City - Spawn menu", "Z-City - Context menu", "Z-City - Tools", "Z-City - Staff"

for _, info in ipairs({
	{"spawnmenu open", spawnmenu, "Open the spawn menu. What they can spawn is set by the permissions below."},
	{"spawnmenu props", spawnmenu, "Spawn props: normal physics models like chairs, crates and barrels."},
	{"spawnmenu ragdolls", spawnmenu, "Spawn ragdolls: limp bodies."},
	{"spawnmenu effects", spawnmenu, "Spawn effects: models without physics, only for looks."},
	{"spawnmenu weapons", spawnmenu, "Spawn weapons and give them to yourself."},
	{"spawnmenu entities", spawnmenu, "Spawn entities: scripted items like ammo, armor and medkits."},
	{"spawnmenu npcs", spawnmenu, "Spawn NPCs."},
	{"spawnmenu vehicles", spawnmenu, "Spawn vehicles."},
	{"spawnmenu explosives", spawnmenu, "Spawn grenades, bombs and other explosives. Also needs the weapons or entities permission."},

	{"context open", context, "Open the context menu and copy SteamIDs."},
	{"context edit", context, "Change gravity, collisions, skin, keep upright and make puppets or statues."},
	{"context ignite", context, "Set things on fire."},
	{"context remove", context, "Remove things."},
	{"context drive", context, "Drive things."},
	{"context doors", context, "Open, lock and unlock doors."},
	{"context strip", context, "See and take the weapons, armor and items of players."},
	{"context heal", context, "Fully heal players by resetting their organism."},
	{"context stun", context, "Knock players down or make them get up."},
	{"context harm", context, "Hurt players: vomit, lobotomize, break limb, amputate limb and snatch."},

	{"tool gun", tools, "Use the toolgun and duplicator."},
	{"tool toggle", tools, "Get and hide the physgun, toolgun and camera."},
	{"tool permaall", tools, "Use the PermaAll tool and its commands."},
	{"tool killzone", tools, "Set, clear and view the map killzone."},
	{"tool vehicle saver", tools, "Save, list and delete vehicles that spawn with the map."},

	{"staff noclip", staff, "Use noclip."},
	{"staff esp", staff, "Use the admin ESP and admin mode."},
	{"staff esp all", staff, "Force the admin ESP on for everything."},
	{"staff voice panels", staff, "See who is talking across the map while spectating, and no blur behind the map vote."},
	{"staff events", staff, "Run event rounds: settings, loot and eventers."},
	{"staff guilt reports", staff, "Get the guilt reports in chat."},
	{"staff see karma", staff, "See the karma of players."},
	{"staff guilt immune", staff, "No guilt bans and no low karma seizures or vomiting."},
	{"staff no afk kick", staff, "Never kicked for being AFK or by death sync."},
	{"staff no limits", staff, "No Sandbox spawn limits and no NPC possession limit in co-op."},
	{"staff hide self", staff, "Hide yourself on other players' scoreboards."},
	{"staff hide rank", staff, "Hide your rank on the scoreboard unless you choose to show it."},
	{"staff store config", staff, "Edit the store in its admin menu."},
	{"staff debug", staff, "Use debug and test commands."},
	{"staff server config", staff, "Change server settings: mode chances, round order, vehicle blacklists, custom RTV."},
}) do
	ULib.ucl.registerAccess(info[1], nil, info[3], info[2])
end

local MARKER = "zc permissions 1"

local renamed = {
	["openspawnmenu"] = "spawnmenu open",
	["props"] = "spawnmenu props",
	["ragdolls"] = "spawnmenu ragdolls",
	["effects"] = "spawnmenu effects",
	["weapons"] = "spawnmenu weapons",
	["give weapons"] = "spawnmenu weapons",
	["entities"] = "spawnmenu entities",
	["npcs"] = "spawnmenu npcs",
	["vehicles"] = "spawnmenu vehicles",
	["objects"] = false,
	["opencontextmenu"] = "context open",
	["copy steamid"] = false,
	["gravity"] = "context edit",
	["puppet"] = "context edit",
	["skin"] = "context edit",
	["keepupright"] = "context edit",
	["collision"] = "context edit",
	["ignite"] = "context ignite",
	["remover"] = "context remove",
	["drive"] = "context drive",
	["toggle door"] = "context doors",
	["lock door"] = "context doors",
	["unlock door"] = "context doors",
	["strip"] = "context strip",
	["full strip"] = "context strip",
	["reset organism"] = "context heal",
	["stun toggle"] = "context stun",
	["vomit"] = "context harm",
	["lobotomize"] = "context harm",
	["break limb"] = "context harm",
	["amputate limb"] = "context harm",
	["snatch"] = "context harm",
	["notify"] = "ulx notify",
	["give weapon"] = "ulx give",
	["freeze"] = "ulx freeze",
	["silent kill"] = "ulx sslay",
	["kick"] = "ulx kick",
	["set player class"] = "ulx playerclass",
	["respawn player into body"] = "ulx respawn",
	["respawn self into body"] = "ulx respawn",
	["respawn body owner"] = "ulx respawn",
	["toolgun"] = "tool gun",
	["toggletools"] = "tool toggle",
	["permaall"] = "tool permaall",
	["zc_killzone"] = "tool killzone",
	["noclip"] = "staff noclip",
	["scoreboard hide"] = "staff hide self",
	["scoreboard role"] = "staff hide rank",
	["ulx guiltbanimmune"] = "staff guilt immune",
	["ulx getkarma"] = "staff see karma",
	["ulx zbstoretokens"] = "ulx settokens",
	["ulx zbstoreaddtokens"] = "ulx addtokens",
	["ulx zbstoreremovetokens"] = "ulx removetokens",
}

local admins = {"admin"}
local leads = {"staffmanager", "headdeveloper", "servermanager", "owner", "superadmin"}
local team = {"admin", "developer", "headadmin", "staffmanager", "headdeveloper", "servermanager", "owner", "superadmin"}
local supporters = {"supporter", "trialmod", "mod", "seniormod", "trialadmin", "admin", "senioradmin", "headadmin", "staffmanager", "headdeveloper", "servermanager", "owner"}

local defaults = {
	["ulx pluv"] = {"user"},
	["ulx resetkarma"] = supporters,
	["ulx god"] = team,
	["ulx ungod"] = team,
	["ulx cloak"] = team,
	["ulx uncloak"] = team,
	["ulx size"] = team,
	["ulx point"] = team,
	["ulx clearmaps"] = team,
	["ulx physgunplayer"] = team,
	["staff esp"] = team,
	["staff voice panels"] = {"mod", "admin", "developer", "headadmin", "staffmanager", "headdeveloper", "servermanager", "owner", "superadmin"},
	["spawnmenu explosives"] = {"mapper", "admin", "developer", "headadmin", "staffmanager", "headdeveloper", "servermanager", "owner", "superadmin"},
	["tool vehicle saver"] = {"trialadmin", "admin", "senioradmin", "headadmin", "staffmanager", "headdeveloper", "servermanager", "owner"},
	["ulx punish"] = leads,
	["ulx notify"] = leads,
	["staff esp all"] = {"superadmin"},
	["staff server config"] = {"superadmin"},
	["tool gun"] = admins,
	["ulx give"] = admins,
	["ulx respawn"] = admins,
	["ulx setmodel"] = admins,
	["ulx playerclass"] = admins,
	["ulx forcemode"] = admins,
	["ulx lockmode"] = admins,
	["ulx endround"] = admins,
	["ulx csround"] = admins,
	["ulx forcertv"] = admins,
	["ulx innoclass"] = admins,
	["ulx settokens"] = admins,
	["ulx addtokens"] = admins,
	["ulx removetokens"] = admins,
	["staff events"] = admins,
	["staff guilt reports"] = admins,
	["staff no afk kick"] = admins,
	["staff no limits"] = admins,
	["staff store config"] = admins,
	["staff debug"] = admins,
}

local function convert(list)
	local add, remove = {}, {}
	for key, value in pairs(list) do
		local old = isstring(key) and key or value
		local new = renamed[old]
		if new == nil then continue end
		remove[#remove + 1] = old
		if new then add[#add + 1] = new end
	end
	return add, remove
end

local function hasAccess(group, access, grants)
	while group do
		local allow = ULib.ucl.groups[group].allow
		if allow[access] or table.HasValue(allow, access) or grants and table.HasValue(grants[group] or {}, access) then return true end
		group = ULib.ucl.groupInheritsFrom(group)
	end
end

local function migrate()
	local ucl = ULib.ucl
	if not ucl.groups.superadmin or table.HasValue(ucl.groups.superadmin.allow, MARKER) then return end

	for name, group in pairs(ucl.groups) do
		local add, remove = convert(group.allow)
		if #remove == 0 then continue end
		ucl.groupAllow(name, add)
		ucl.groupAllow(name, remove, true)
		print("[Permissions] " .. name .. ": " .. table.concat(remove, ", ") .. " -> " .. table.concat(add, ", "))
	end

	for id, user in pairs(ucl.users) do
		for _, deny in ipairs({false, true}) do
			local add, remove = convert(deny and user.deny or user.allow)
			if #remove == 0 then continue end
			ucl.userAllow(id, add, false, deny)
			ucl.userAllow(id, remove, true, deny)
		end
	end

	local grants = {}
	for access, groups in pairs(defaults) do
		for _, name in ipairs(groups) do
			if not ucl.groups[name] or hasAccess(name, access) then continue end
			grants[name] = grants[name] or {}
			table.insert(grants[name], access)
		end
	end
	for name, wanted in pairs(grants) do
		local add, parent = {}, ucl.groupInheritsFrom(name)
		for _, access in ipairs(wanted) do
			if not hasAccess(parent, access, grants) then add[#add + 1] = access end
		end
		if #add == 0 then continue end
		ucl.groupAllow(name, add)
		print("[Permissions] " .. name .. " got: " .. table.concat(add, ", "))
	end

	ucl.groupAllow("superadmin", MARKER)
end

hook.Add("ULibSyncGroupsReady", "ZC_Permissions", migrate)
hook.Add("InitPostEntity", "ZC_Permissions", function()
	timer.Simple(ULibSync and ULibSync.syncGroupsOnInit and 60 or 5, migrate)
end)
