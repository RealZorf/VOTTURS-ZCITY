hg = hg or {}
hg.Keybinds = hg.Keybinds or {}

local Keybinds = hg.Keybinds
local STORAGE_DIRECTORY = "zcity"
local STORAGE_PATH = STORAGE_DIRECTORY .. "/keybinds.json"
local PROFILE_STORAGE_PATH = STORAGE_DIRECTORY .. "/keybind_profiles.json"
local LEGACY_PATH = "zcity_keybinds.txt"
local MAX_BIND_SLOTS = 2
local MAX_SAVED_PROFILES = 12
local MAX_PROFILE_NAME_LENGTH = 28

local function IsPlayerFake(ply)
	return IsValid(ply.FakeRagdoll) or IsValid(ply:GetNWEntity("FakeRagdoll", NULL))
end

local COLOR = {
	accent = Color(35, 255, 110),
	text = Color(232, 242, 235),
	textDim = Color(132, 161, 143),
}

local ACTIONS = {
	{
		id = "kick",
		group = "COMBAT",
		title = "Kick",
		description = "Perform a standing or jumping kick.",
		command = "hg_kick",
		mode = "press",
		context = "standing",
		default = KEY_F,
	},
	{
		id = "laser",
		group = "COMBAT",
		title = "Toggle Weapon Laser",
		description = "Toggle the active weapon's laser attachment.",
		command = "hmcd_togglelaser",
		mode = "press",
		default = KEY_V,
	},
	{
		id = "breath",
		group = "COMBAT",
		title = "Hold Breath",
		description = "Steady breathing while the key remains held.",
		command = "+hmcd_holdbreath",
		release = "-hmcd_holdbreath",
		mode = "hold",
		default = MOUSE_5,
	},
	{
		id = "fake",
		group = "RAGDOLL",
		title = "Ragdoll / Stand Up",
		description = "Enter fake or attempt to stand back up.",
		command = "fake",
		mode = "press",
		default = KEY_G,
	},
	{
		id = "control_head",
		group = "RAGDOLL",
		title = "Crawl",
		description = "Lift and turn your body while ragdolled.",
		mode = "hold",
		toggle = "hg_crawl_toggle",
		context = "fake",
		inputBits = IN_USE,
		default = KEY_F,
	},
	{
		id = "left_arm_reach",
		group = "RAGDOLL",
		title = "Reach Left Arm",
		description = "Extend and steer your left arm while ragdolled.",
		mode = "hold",
		context = "fake",
		inputBits = IN_ATTACK,
		default = MOUSE_LEFT,
	},
	{
		id = "right_arm_reach",
		group = "RAGDOLL",
		title = "Reach Right Arm",
		description = "Extend and steer your right arm while ragdolled.",
		mode = "hold",
		context = "fake",
		inputBits = IN_ATTACK2,
		default = MOUSE_RIGHT,
	},
	{
		id = "left_hand",
		group = "RAGDOLL",
		title = "Left Hand Grab",
		description = "Close and grip with your left hand while ragdolled.",
		mode = "hold",
		context = "fake",
		inputBits = IN_SPEED,
		default = KEY_LSHIFT,
	},
	{
		id = "right_hand",
		group = "RAGDOLL",
		title = "Right Hand Grab",
		description = "Close and grip with your right hand while ragdolled.",
		mode = "hold",
		context = "fake",
		inputBits = IN_WALK,
		default = KEY_LALT,
	},
	{
		id = "search_loot",
		bindKey = "search_loot",
		group = "INTERACTION",
		title = "Search / Loot",
		description = "Search the body or container you are holding.",
		command = "zc_search_loot",
		mode = "press",
		context = "standing",
		default = {KEY_E, MOUSE_RIGHT},
	},
	{
		id = "special_interaction",
		group = "INTERACTION",
		title = "Special Interaction",
		description = "Use role abilities and contextual special interactions.",
		mode = "hold",
		inputBits = bit.bor(IN_WALK, IN_USE),
		default = {KEY_LALT, KEY_E},
	},
	{
		id = "weapon_butt",
		group = "INTERACTION",
		title = "Gun Butt / Heavy Attack",
		description = "Hit with your gun, or hold to charge a heavy melee attack.",
		mode = "hold",
		context = "standing",
		inputBits = bit.bor(IN_USE, IN_ATTACK),
		default = {KEY_E, MOUSE_LEFT},
	},
	{
		id = "ragdoll_use",
		group = "RAGDOLL",
		title = "Pick Up / Search",
		description = "Pick up or use what you look at, or search the body or container you are gripping.",
		command = "zc_ragdoll_use",
		mode = "press",
		context = "fake",
		shared = true,
		default = KEY_E,
	},
	{
		id = "suicide",
		group = "CHARACTER",
		title = "Suicide / Cancel",
		description = "Prepare or cancel suicide with a supported weapon.",
		command = "suicide",
		mode = "press",
		default = KEY_NONE,
	},
	{
		id = "gesture",
		group = "CHARACTER",
		title = "Random Gesture",
		description = "Perform a random available hand gesture.",
		command = "hg_randomgesture",
		mode = "press",
		default = KEY_NONE,
	},
	{
		id = "flashlight",
		bindKey = "flashlight",
		group = "EQUIPMENT",
		title = "Flashlight",
		description = "Turn your flashlight on or off.",
		command = "impulse 100",
		mode = "press",
		default = KEY_T,
	},
	{
		id = "drop_weapon",
		group = "EQUIPMENT",
		title = "Drop Weapon",
		description = "Drop the weapon currently held in your hands.",
		command = "drop",
		mode = "press",
		default = KEY_NONE,
	},
	{
		id = "inspect_weapon",
		group = "EQUIPMENT",
		title = "Inspect Weapon",
		description = "Inspect the active weapon when it supports inspection.",
		command = "hg_inspect",
		mode = "press",
		default = KEY_NONE,
	},
	{
		id = "lean",
		group = "MOVEMENT AND VIEW",
		title = "Lean",
		description = "Turn leaning on, then use the Lean Left and Lean Right keys.",
		command = "+hg_lean",
		release = "-hg_lean",
		mode = "hold",
		toggle = "hg_lean_toggle",
		context = "standing",
		default = KEY_B,
	},
	{
		id = "lean_left",
		group = "MOVEMENT AND VIEW",
		title = "Lean Left",
		description = "Lean left while leaning is on.",
		mode = "hold",
		context = "standing",
		direction = true,
		default = KEY_Q,
	},
	{
		id = "lean_right",
		group = "MOVEMENT AND VIEW",
		title = "Lean Right",
		description = "Lean right while leaning is on.",
		mode = "hold",
		context = "standing",
		direction = true,
		default = KEY_E,
	},
	{
		id = "quick_lean_left",
		bindKey = "+alt1",
		group = "MOVEMENT AND VIEW",
		title = "Quick Lean Left",
		description = "Lean left while held, without turning leaning on first.",
		mode = "hold",
		context = "standing",
		inputBits = IN_ALT1,
		default = KEY_NONE,
	},
	{
		id = "quick_lean_right",
		bindKey = "+alt2",
		group = "MOVEMENT AND VIEW",
		title = "Quick Lean Right",
		description = "Lean right while held, without turning leaning on first.",
		mode = "hold",
		context = "standing",
		inputBits = IN_ALT2,
		default = KEY_NONE,
	},
	{
		id = "free_look",
		group = "MOVEMENT AND VIEW",
		title = "Look Around",
		description = "Move your view independently while held.",
		command = "+altlook",
		release = "-altlook",
		mode = "hold",
		context = "standing",
		default = KEY_LALT,
	},
	{
		id = "zoom",
		group = "MOVEMENT AND VIEW",
		title = "Camera Zoom",
		description = "Use the focused camera zoom while held.",
		command = "+hg_zoom",
		release = "-hg_zoom",
		mode = "hold",
		context = "standing",
		default = MOUSE_4,
	},
}

local GROUPS = {
	"MOVEMENT AND VIEW",
	"COMBAT",
	"INTERACTION",
	"RAGDOLL",
	"CHARACTER",
	"EQUIPMENT",
}

local GAME_KEYS = {
	{"Aim", "Aim the gun you are holding.", "+attack2", "hg_aim_toggle"},
	{"Use", "Pick up items, open doors and the container you are holding.", "+use"},
	{"Radial Menu", "Gestures, phrases, dropping items and more.", "+menu"},
	{"Crouch", "Crouch down.", "+duck"},
	{"Voice Chat", "Talk to players near you.", "+voicerecord"},
}

local actionByKey = {}
local actionByID = {}
for _, action in ipairs(ACTIONS) do
	action.bindKey = action.bindKey or action.command or action.id
	actionByKey[action.bindKey] = action
	actionByID[action.id] = action
end

local FRIENDLY_KEYS = {
	[MOUSE_LEFT] = "LMB",
	[MOUSE_RIGHT] = "RMB",
	[MOUSE_MIDDLE] = "MMB",
	[KEY_LSHIFT] = "LSHIFT",
	[KEY_RSHIFT] = "RSHIFT",
	[KEY_LALT] = "LALT",
	[KEY_RALT] = "RALT",
	[KEY_LCONTROL] = "LCTRL",
	[KEY_RCONTROL] = "RCTRL",
	[KEY_SPACE] = "SPACE",
}

local function IsValidKey(key)
	key = tonumber(key)
	if not key or key <= KEY_NONE or key ~= math.floor(key) or key >= KEY_CAPSLOCKTOGGLE and key <= KEY_SCROLLLOCKTOGGLE then return false end
	return input.GetKeyName(key) ~= nil
end

local function NormaliseChord(source)
	if isnumber(source) then source = {source} end
	if not istable(source) then return {} end

	local chord = {}
	local used = {}
	for _, rawKey in ipairs(source) do
		local key = tonumber(rawKey)
		if IsValidKey(key) then
			key = math.floor(key)
			if not used[key] then
				used[key] = true
				chord[#chord + 1] = key
			end
		end
	end

	return chord
end

local function DefaultSlots(action)
	local chord = NormaliseChord(action.default)
	return {chord, {}}
end

local function FreshDefaults()
	local binds = {}
	for _, action in ipairs(ACTIONS) do
		binds[action.bindKey] = DefaultSlots(action)
	end
	return binds
end

local function SanitiseBinds(source)
	local binds = FreshDefaults()
	if not istable(source) then return binds end

	for _, action in ipairs(ACTIONS) do
		local saved = source[action.bindKey]
		if saved == nil and action.command then saved = source[action.command] end
		if saved == nil then continue end

		local slots = {{}, {}}
		if isnumber(saved) or (istable(saved) and isnumber(saved[1])) then
			slots[1] = NormaliseChord(saved)
		elseif istable(saved) then
			for slot = 1, MAX_BIND_SLOTS do
				slots[slot] = NormaliseChord(saved[slot])
			end
		end
		binds[action.bindKey] = slots
	end

	return binds
end

local OLD_DEFAULTS = {
	hg_kick = {{KEY_H}},
	fake = {{KEY_V}},
	control_head = {{KEY_E}},
	zc_ragdoll_use = {{KEY_F}},
	search_loot = {{KEY_F}},
	weapon_butt = {{KEY_V}},
	hmcd_togglelaser = {{}, {KEY_N}, {KEY_G}},
	["+hmcd_holdbreath"] = {{}},
	["+altlook"] = {{}, {KEY_Z}},
	["+hg_zoom"] = {{KEY_LALT, MOUSE_RIGHT}},
}

local function MigrateOldDefaults(binds)
	local changed = false
	for bindKey, defaults in pairs(OLD_DEFAULTS) do
		local slots = binds[bindKey]
		if #slots[2] > 0 then continue end

		local saved = table.concat(slots[1], ",")
		for _, old in ipairs(defaults) do
			if saved == table.concat(old, ",") then
				binds[bindKey] = DefaultSlots(actionByKey[bindKey])
				changed = true
				break
			end
		end
	end
	return changed
end

local function SanitiseProfileName(value)
	local name = string.Trim(tostring(value or ""))
	name = string.gsub(name, "[%c]", "")
	name = string.gsub(name, "%s+", " ")

	return string.sub(name, 1, MAX_PROFILE_NAME_LENGTH)
end

local function SortProfiles(profiles)
	table.sort(profiles, function(a, b)
		if a.savedAt == b.savedAt then return string.lower(a.name) < string.lower(b.name) end
		return a.savedAt > b.savedAt
	end)
end

local function ReadSavedProfiles()
	local raw = file.Read(PROFILE_STORAGE_PATH, "DATA")
	if not raw then return {}, false end

	local decoded = util.JSONToTable(raw)
	local source = istable(decoded) and (decoded.profiles or decoded) or nil
	if not istable(source) then return {}, false end

	local profiles = {}
	local usedNames = {}
	for _, saved in ipairs(source) do
		if not istable(saved) then continue end

		local name = SanitiseProfileName(saved.name)
		local nameKey = string.lower(name)
		if name == "" or usedNames[nameKey] then continue end

		usedNames[nameKey] = true
		local binds = SanitiseBinds(saved.binds)
		if decoded.version ~= 8 then MigrateOldDefaults(binds) end
		profiles[#profiles + 1] = {
			name = name,
			binds = binds,
			savedAt = math.max(0, tonumber(saved.savedAt) or 0),
		}

		if #profiles >= MAX_SAVED_PROFILES then break end
	end

	SortProfiles(profiles)

	return profiles, decoded.version ~= 8
end

local function ReadSavedBinds()
	local raw = file.Read(STORAGE_PATH, "DATA")
	local migrated = false

	if not raw and file.Exists(LEGACY_PATH, "DATA") then
		raw = file.Read(LEGACY_PATH, "DATA")
		migrated = raw ~= nil
	end

	if not raw then return FreshDefaults(), false end

	local decoded = util.JSONToTable(raw)
	if not istable(decoded) then return FreshDefaults(), false end
	local source = decoded.binds or decoded
	local binds = SanitiseBinds(source)
	local previous = decoded.previous and SanitiseBinds(decoded.previous)
	if decoded.version ~= 9 then
		migrated = true
		if MigrateOldDefaults(binds) then previous = SanitiseBinds(source) end
	end

	return binds, migrated, previous
end

Keybinds.RefreshView = Keybinds.RefreshView or function() end
Keybinds.Binds, Keybinds.MigratedLegacy, Keybinds.Previous = ReadSavedBinds()
Keybinds.Profiles, Keybinds.MigratedProfiles = ReadSavedProfiles()

function Keybinds.Save()
	file.CreateDir(STORAGE_DIRECTORY)
	file.Write(STORAGE_PATH, util.TableToJSON({version = 9, binds = Keybinds.Binds, previous = Keybinds.Previous}, true))
end

local function SaveProfiles()
	file.CreateDir(STORAGE_DIRECTORY)
	file.Write(PROFILE_STORAGE_PATH, util.TableToJSON({version = 8, profiles = Keybinds.Profiles}, true))
end

local actionStates = {}

function Keybinds.ReleaseHeld()
	if IsValid(Keybinds.ActiveCapture) then Keybinds.ActiveCapture:CancelCapture() end
	for action in pairs(actionStates) do
		if action.release then RunConsoleCommand(action.release) end
	end
	table.Empty(actionStates)
end

function Keybinds.IsActive(id)
	return actionStates[actionByID[id]]
end

function Keybinds.UsesKey(key)
	local fake = IsPlayerFake(LocalPlayer())
	for _, action in ipairs(ACTIONS) do
		if action.context == "fake" and not fake or action.context == "standing" and fake or action.direction and not hg.leaning then continue end
		for _, chord in ipairs(Keybinds.Binds[action.bindKey]) do
			if #chord == 1 and chord[1] == key then return true end
		end
	end
end

function Keybinds.Assign(bindKey, slot, chord)
	local action = actionByKey[bindKey]
	if not action or slot < 1 or slot > MAX_BIND_SLOTS then return false end
	chord = NormaliseChord(chord)
	Keybinds.ReleaseHeld()
	Keybinds.Binds[bindKey] = Keybinds.Binds[bindKey] or {{}, {}}
	Keybinds.Binds[bindKey][slot] = chord
	Keybinds.Save()
	Keybinds.RefreshView()

	return true
end

function Keybinds.Replace(binds)
	Keybinds.ReleaseHeld()

	local used, custom = false, false
	for _, action in ipairs(ACTIONS) do
		local default = DefaultSlots(action)
		for slot = 1, MAX_BIND_SLOTS do
			local chord = Keybinds.Binds[action.bindKey][slot]
			used = used or #chord > 0
			custom = custom or table.concat(chord, ",") ~= table.concat(default[slot], ",")
		end
	end
	if used and custom then Keybinds.Previous = Keybinds.Binds end

	Keybinds.Binds = binds
	Keybinds.Save()
	Keybinds.RefreshView()
end

function Keybinds.Reset()
	Keybinds.Replace(FreshDefaults())
end

function Keybinds.Clear()
	local binds = {}
	for _, action in ipairs(ACTIONS) do
		binds[action.bindKey] = {{}, {}}
	end
	Keybinds.Replace(binds)
end

function Keybinds.Revert()
	local previous = Keybinds.Previous
	if not previous then return end
	Keybinds.Previous = nil
	Keybinds.Replace(previous)
end

function Keybinds.SaveProfile(name)
	name = SanitiseProfileName(name)
	if name == "" then return false, "Enter a profile name first." end

	local profile
	local nameKey = string.lower(name)
	for _, saved in ipairs(Keybinds.Profiles) do
		if string.lower(saved.name) == nameKey then
			profile = saved
			break
		end
	end

	if not profile then
		if #Keybinds.Profiles >= MAX_SAVED_PROFILES then
			return false, "Profile limit reached. Delete one first."
		end

		profile = {}
		Keybinds.Profiles[#Keybinds.Profiles + 1] = profile
	end

	profile.name = name
	profile.binds = SanitiseBinds(Keybinds.Binds)
	profile.savedAt = os.time()
	SortProfiles(Keybinds.Profiles)
	SaveProfiles()

	return true, "Saved " .. name .. "."
end

function Keybinds.LoadProfile(name)
	local nameKey = string.lower(SanitiseProfileName(name))
	for _, profile in ipairs(Keybinds.Profiles) do
		if string.lower(profile.name) ~= nameKey then continue end

		Keybinds.Replace(SanitiseBinds(profile.binds))

		return true, "Loaded " .. profile.name .. "."
	end

	return false, "Select a saved profile first."
end

function Keybinds.DeleteProfile(name)
	local nameKey = string.lower(SanitiseProfileName(name))
	for index, profile in ipairs(Keybinds.Profiles) do
		if string.lower(profile.name) ~= nameKey then continue end

		table.remove(Keybinds.Profiles, index)
		SaveProfiles()
		return true, "Deleted " .. profile.name .. "."
	end

	return false, "Select a saved profile first."
end

local function InputIsBlocked()
	return gui.IsGameUIVisible() or vgui.CursorVisible() or IsValid(vgui.GetKeyboardFocus())
end

local FAKE_HAND_INPUT_BITS = bit.bor(IN_ATTACK, IN_ATTACK2, IN_SPEED, IN_WALK)

local leanTarget, sentLean, nextLeanSend = 0, 0, 0
local leanToggle = CreateClientConVar("hg_lean_toggle", "1", true, false, "Press the lean key to start and stop leaning instead of holding it", 0, 1)

concommand.Add("+hg_lean", function()
	hg.leaning = not leanToggle:GetBool() or not hg.leaning
end)

concommand.Add("-hg_lean", function()
	if not leanToggle:GetBool() then hg.leaning = false end
end)

hook.Add("Think", "ZC_Lean", function()
	local ply = LocalPlayer()
	if not IsValid(ply) then return end

	local target = (ply:KeyDown(IN_ALT2) and 1.3 or 0) - (ply:KeyDown(IN_ALT1) and 1.3 or 0)
	if (hg.leaning or target ~= 0) and (not ply:Alive() or ply:InVehicle() or IsPlayerFake(ply)) then
		hg.leaning = false
		target = 0
	end

	if hg.leaning and target == 0 then
		target = math.Clamp(leanTarget + ((Keybinds.IsActive("lean_right") and 1 or 0) - (Keybinds.IsActive("lean_left") and 1 or 0)) * FrameTime() * 5, -1.3, 1.3)
	end

	if target ~= leanTarget then
		leanTarget = target
		ply.leanTarget = target
	end

	if leanTarget == sentLean or nextLeanSend > RealTime() then return end
	sentLean = leanTarget
	nextLeanSend = RealTime() + 0.05
	net.Start("hg_lean")
		net.WriteInt(math.Round(leanTarget * 90), 8)
	net.SendToServer()
end)

local crawlToggle = CreateClientConVar("hg_crawl_toggle", "1", true, false, "Press the crawl key once to keep crawling while ragdolled instead of holding it", 0, 1)
local crawling, crawlHeld = false, false

hook.Add("CreateMove", "ZC_Keybinds_Runtime", function(cmd)
	local ply = LocalPlayer()
	if not IsValid(ply) or InputIsBlocked() then
		if next(actionStates) then Keybinds.ReleaseHeld() end
		return
	end

	local fake = IsPlayerFake(ply)
	local matches
	for _, action in ipairs(ACTIONS) do
		if action.context == "fake" and not fake or action.context == "standing" and fake or action.direction and not hg.leaning then continue end

		local best
		for _, chord in ipairs(Keybinds.Binds[action.bindKey]) do
			local down = #chord > (best and #best or 0)
			for i = 1, #chord do
				if not input.IsButtonDown(chord[i]) then down = false break end
			end
			if down then best = chord end
		end

		if not best then continue end
		if action.command == "zc_search_loot" and input.IsButtonDown(MOUSE_LEFT) and not table.HasValue(best, MOUSE_LEFT) then continue end
		if action.command == "+altlook" and input.IsButtonDown(MOUSE_RIGHT) and not table.HasValue(best, MOUSE_RIGHT) then continue end
		matches = matches or {}
		matches[action] = best
	end

	if not fake then crawling, crawlHeld = false, false end
	if not matches and not fake and not hg.leaning and not next(actionStates) then return end

	local buttons = cmd:GetButtons()
	if matches and (matches[actionByID.lean_left] or matches[actionByID.lean_right]) then buttons = bit.band(buttons, bit.bnot(IN_USE)) end
	if fake then
		buttons = bit.band(buttons, bit.bnot(FAKE_HAND_INPUT_BITS))

		local pressed = matches and matches[actionByID.control_head] ~= nil or false
		if pressed then matches[actionByID.control_head] = nil end

		if not ply:InVehicle() then
			if not crawlToggle:GetBool() then
				crawling = pressed
			elseif pressed and not crawlHeld then
				crawling = not crawling
			end
			buttons = crawling and bit.bor(buttons, IN_USE) or bit.band(buttons, bit.bnot(IN_USE))
		end
		crawlHeld = pressed
	end

	for _, action in ipairs(ACTIONS) do
		local active = matches and matches[action]
		if active and not action.shared then
			for other, chord in pairs(matches) do
				if other.direction and not action.direction and action.id ~= "lean" and table.HasValue(active, chord[1]) then active = nil break end
				if other.shared or #chord <= #active then continue end
				local inside = true
				for i = 1, #active do
					if not table.HasValue(chord, active[i]) then inside = false break end
				end
				if inside then active = nil break end
			end
		end

		if active then
			if action.inputBits then buttons = bit.bor(buttons, action.inputBits) end
			if action.command and not actionStates[action] then RunConsoleCommand(unpack(string.Explode(" ", action.command))) end
			actionStates[action] = true
		elseif actionStates[action] then
			if action.release then RunConsoleCommand(action.release) end
			actionStates[action] = nil
		end
	end
	cmd:SetButtons(buttons)
end)

local aimToggle = CreateClientConVar("hg_aim_toggle", "0", true, false, "Press the aim key to start and stop aiming instead of holding it", 0, 1)
local aimWeapon, aimHeld

hook.Add("CreateMove", "ZC_AimToggle", function(cmd)
	local down = cmd:KeyDown(IN_ATTACK2)
	if not aimToggle:GetBool() or not down and not aimWeapon then aimWeapon, aimHeld = nil, down return end

	local ply = LocalPlayer()
	local wep = ply:GetActiveWeapon()
	if not ply:Alive() or not ishgweapon(wep) or IsPlayerFake(ply) or ply:InVehicle() or vgui.CursorVisible() or hg.WeaponSelector.Show > CurTime() then
		aimWeapon, aimHeld = nil, down
		return
	end

	if down and not aimHeld then
		aimWeapon = aimWeapon ~= wep and not cmd:KeyDown(IN_USE) and wep or nil
	elseif aimWeapon ~= wep or cmd:KeyDown(IN_SPEED) and not ply:KeyDown(IN_SPEED) then
		aimWeapon = nil
	end
	aimHeld = down

	if aimWeapon then cmd:AddKey(IN_ATTACK2) else cmd:RemoveKey(IN_ATTACK2) end
end)

hook.Add("PlayerBindPress", "ZC_Keybinds_Override", function(ply, bind, _, code)
	local noclip = bind == "noclip"
	if not noclip and bind ~= "impulse 100" and bind ~= "impulse 201" then return end
	noclip = noclip and zb.HasAccess(ply, "staff noclip")

	for _, action in ipairs(ACTIONS) do
		for _, chord in ipairs(Keybinds.Binds[action.bindKey]) do
			if #chord ~= 1 or chord[1] ~= code then continue end
			if not noclip then return true end
			actionStates[action] = true
		end
	end
end)

local function FormatChord(chord)
	if not chord or #chord == 0 then return "NOT SET" end
	local names = {}
	for _, key in ipairs(chord) do
		names[#names + 1] = FRIENDLY_KEYS[key] or string.upper(input.GetKeyName(key) or "?")
	end
	return table.concat(names, " + ")
end

hook.Add("ShutDown", "ZC_Keybinds_Release", Keybinds.ReleaseHeld)
hook.Add("OnPauseMenuShow", "ZC_Keybinds_Release", Keybinds.ReleaseHeld)
hook.Add("OnSpawnMenuOpen", "ZC_Keybinds_Release", Keybinds.ReleaseHeld)
hook.Add("OnContextMenuOpen", "ZC_Keybinds_Release", Keybinds.ReleaseHeld)

if Keybinds.MigratedLegacy then Keybinds.Save() end
if Keybinds.MigratedProfiles then SaveProfiles() end

concommand.Add("zc_keybinds_reset", function()
	Keybinds.Reset()
	chat.AddText(COLOR.accent, "[Keybinds] ", COLOR.text, "Default controls restored. Use zc_keybinds_revert to get your old keys back.")
end)

concommand.Add("zc_keybinds_revert", Keybinds.Revert)

concommand.Add("zc_keybinds_clear", function()
	Keybinds.Clear()
	chat.AddText(COLOR.accent, "[Keybinds] ", COLOR.text, "Custom controls cleared.")
end)

function Keybinds.GetDisplayBinding(actionID, fallback)
	local action = actionByID[actionID]
	if not action then return fallback or "NOT SET" end

	local slots = Keybinds.Binds and Keybinds.Binds[action.bindKey]
	if not slots then slots = DefaultSlots(action) end

	local labels = {}
	for slot = 1, MAX_BIND_SLOTS do
		local chord = slots[slot]
		if chord and #chord > 0 then
			labels[#labels + 1] = FormatChord(chord)
		end
	end

	return #labels > 0 and table.concat(labels, " / ") or "NOT SET"
end

function Keybinds.ResolveDisplayText(value)
	if not isstring(value) then return value end

	local text = value
	local special = Keybinds.GetDisplayBinding("special_interaction", "LALT + E")
	local search = Keybinds.GetDisplayBinding("search_loot", "E + RMB")
	local weaponButt = Keybinds.GetDisplayBinding("weapon_butt", "E + LMB")

	text = string.gsub(text, "%f[%a]ALT%s*%+%s*E%f[^%a]", function() return special end)
	text = string.gsub(text, "%f[%a]RMB%s*%+%s*E%f[^%a]", function() return search end)
	text = string.gsub(text, "%f[%a]E%s*%+%s*LMB%f[^%a]", function() return weaponButt end)

	return text
end

hg.GetKeybindDisplay = Keybinds.GetDisplayBinding
hg.ResolveKeybindText = Keybinds.ResolveDisplayText

concommand.Add("zc_keybinds_dump", function()
	MsgC(COLOR.accent, "[Z-City Keybinds]\n")
	for _, action in ipairs(ACTIONS) do
		MsgC(COLOR.text, action.title, COLOR.textDim, " -> ", COLOR.accent, Keybinds.GetDisplayBinding(action.id), COLOR.textDim, " (", action.bindKey, ")\n")
	end
end)

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local TRAITOR_R, TRAITOR_G, TRAITOR_B = 225, 35, 35
local GOLD_R, GOLD_G, GOLD_B = 220, 175, 55
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_text = Color(236, 238, 236)
local color_highlight = Color(CRT_R, CRT_G, CRT_B, 80)
local INSET = 7
local CAPTURE_BUTTON_LAST = MOUSE_LAST or MOUSE_WHEEL_DOWN or 113

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function ClickSound(path)
	LocalPlayer():EmitSound(path, 75, 100, 0.09)
end

local function PaintBox(w, h, r, g, b, fill, outline)
	surface.SetDrawColor(color_bezel)
	surface.DrawRect(0, 0, w, h)
	if fill then
		surface.SetDrawColor(r, g, b, fill)
		surface.DrawRect(1, 1, w - 2, h - 2)
	end
	surface.SetDrawColor(r, g, b, outline)
	surface.DrawOutlinedRect(0, 0, w, h, 1)
end

local function CreateButton(parent, label, wide, danger, onClick)
	local button = vgui.Create("DButton", parent)
	button:SetText("")
	button:Dock(RIGHT)
	button:SetWide(wide)
	button.Label = label
	button.Paint = function(self, w, h)
		local hover = self:IsHovered()
		PaintBox(w, h, danger and TRAITOR_R or FRAME_R, danger and TRAITOR_G or FRAME_G, danger and TRAITOR_B or FRAME_B, hover and 28 or nil, hover and 210 or 140)
		draw.SimpleText(self.Label, "ZC_MM_Tiny", w * 0.5, h * 0.5, hover and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	button.OnCursorEntered = function() ClickSound("shitty/tap-resonant.wav") end
	button.DoClick = function()
		ClickSound("shitty/tap_depress.wav")
		onClick()
	end
	return button
end

local function CreateEntry(parent, placeholder)
	local entry = vgui.Create("DTextEntry", parent)
	entry:SetFont("ZC_MM_Tiny")
	entry:SetTextInset(S(10), 0)
	entry.Paint = function(self, w, h)
		local focus = self:HasFocus()
		PaintBox(w, h, focus and CRT_R or FRAME_R, focus and CRT_G or FRAME_G, focus and CRT_B or FRAME_B, nil, focus and 200 or 140)
		self:DrawTextEntryText(color_text, color_highlight, color_text)
		if self:GetText() == "" and not focus then
			draw.SimpleText(placeholder, "ZC_MM_Tiny", S(10), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end
	return entry
end

local function CreateRow(parent, title, help)
	local row = vgui.Create("DPanel", parent)
	row:Dock(TOP)
	row:SetTall(S(64))
	row:DockMargin(0, 0, 0, S(8))
	row:DockPadding(0, S(14), S(10), S(14))
	row.Help = help
	row.hay = string.lower(title .. " " .. help)
	row.Paint = function(self, w, h)
		surface.SetDrawColor(32, 34, 33, self:IsHovered() and 210 or 160)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText(title, "ZC_MM_Header", S(16), h * 0.5 - S(8), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(self.Help, "ZC_MM_Tiny", S(16), h * 0.5 + S(12), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
	return row
end

local function CaptureThink(self)
	if not self.CaptureArmed then
		if input.IsButtonDown(MOUSE_LEFT) then return end
		self.CaptureArmed = true
	end

	for key = 1, CAPTURE_BUTTON_LAST do
		local down = input.IsButtonDown(key)

		if down and not self.CaptureDown[key] then
			if key == KEY_ESCAPE then
				self:CancelCapture()
				return
			end

			if key == KEY_BACKSPACE or key == KEY_DELETE then
				self:FinishCapture({})
				return
			end

			if IsValidKey(key) and #self.Captured < 3 and not table.HasValue(self.Captured, key) then
				self.Captured[#self.Captured + 1] = key
			end
		end

		self.CaptureDown[key] = down or nil
	end

	if #self.Captured == 0 then return end
	for _, key in ipairs(self.Captured) do
		if input.IsButtonDown(key) then return end
	end

	self:FinishCapture(self.Captured)
end

local function CreateCaptureButton(parent, action, slot)
	local button = vgui.Create("DButton", parent)
	button:SetText("")
	button:Dock(RIGHT)
	button:SetWide(S(150))
	button:DockMargin(S(6), 0, 0, 0)
	button:SetTooltip("Click, hold a key combination, then release. Right-click to clear this slot.")
	button.Captured = {}
	button.CaptureDown = {}

	function button:CancelCapture()
		self.Capturing = false
		self.CaptureArmed = false
		self.Think = nil
		table.Empty(self.Captured)
		table.Empty(self.CaptureDown)
		if Keybinds.ActiveCapture == self then Keybinds.ActiveCapture = nil end
	end

	function button:FinishCapture(chord)
		local captured = table.Copy(chord)
		self:CancelCapture()
		Keybinds.Assign(action.bindKey, slot, captured)
	end

	button.OnCursorEntered = function() ClickSound("shitty/tap-resonant.wav") end

	button.DoClick = function(self)
		if self.Capturing then return end
		if IsValid(Keybinds.ActiveCapture) then Keybinds.ActiveCapture:CancelCapture() end

		ClickSound("shitty/tap_depress.wav")
		Keybinds.ActiveCapture = self
		self.Capturing = true
		self.Think = CaptureThink
	end

	button.DoRightClick = function(self)
		if not self.Capturing then Keybinds.Assign(action.bindKey, slot, {}) end
	end

	button.Paint = function(self, w, h)
		local capturing, hover = self.Capturing, self:IsHovered()
		local r, g, b = FRAME_R, FRAME_G, FRAME_B
		if capturing then
			r, g, b = GOLD_R, GOLD_G, GOLD_B
		elseif self.Assigned then
			r, g, b = CRT_R, CRT_G, CRT_B
		end
		PaintBox(w, h, r, g, b, capturing and 36 or hover and 20 or nil, (capturing or hover) and 210 or 140)
		local label = self.Label
		if capturing then label = #self.Captured > 0 and FormatChord(self.Captured) or "..." end
		draw.SimpleText(label, "ZC_MM_Tiny", w * 0.5, h * 0.5, (capturing or self.Assigned) and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	button.OnRemove = button.CancelCapture

	return button
end

function hg.DrawKeybinds(parent)
	if not IsValid(parent) then return end

	Keybinds.ReleaseHeld()
	parent.Paint = function(_, w, h)
		hg.DrawCRTFrame(0, 0, w, h)
	end

	local header = vgui.Create("DPanel", parent)
	header:Dock(TOP)
	header:SetTall(S(36))
	header:DockMargin(INSET, INSET, INSET, 0)
	header.Paint = function(_, w, h)
		hg.DrawHeaderStrip(0, 0, w, h, "KEYBINDS")
	end

	local bar = vgui.Create("DPanel", parent)
	bar:Dock(TOP)
	bar:SetTall(S(32))
	bar:DockMargin(INSET, S(8), INSET, 0)
	bar:SetPaintBackground(false)

	CreateButton(bar, "CLEAR ALL", S(108), true, Keybinds.Clear):DockMargin(S(6), 0, 0, 0)
	CreateButton(bar, "USE DEFAULT KEYS", S(150), false, Keybinds.Reset):DockMargin(S(6), 0, 0, 0)
	local revert = CreateButton(bar, "USE OLD KEYS", S(128), false, Keybinds.Revert)
	revert:DockMargin(S(6), 0, 0, 0)
	local search = CreateEntry(bar, "Search keybinds")
	search:Dock(FILL)
	search:SetUpdateOnType(true)

	local scroll = vgui.Create("DScrollPanel", parent)
	scroll:Dock(FILL)
	scroll:DockMargin(INSET, S(8), INSET, INSET)
	local vbar = scroll:GetVBar()
	vbar:SetWide(S(8))
	vbar:SetHideButtons(true)
	vbar.Paint = function(_, w, h)
		surface.SetDrawColor(0, 0, 0, 70)
		surface.DrawRect(1, 0, w - 2, h)
	end
	vbar.btnGrip.Paint = function(self, w, h)
		local hover = self:IsHovered()
		surface.SetDrawColor(hover and CRT_R or FRAME_R, hover and CRT_G or FRAME_G, hover and CRT_B or FRAME_B, hover and 180 or 130)
		surface.DrawRect(1, 0, w - 2, h)
	end

	local blocks = {}
	local function AddBlock(title)
		local heading = vgui.Create("DPanel", scroll)
		heading:Dock(TOP)
		heading:SetTall(S(32))
		heading.Paint = function()
			draw.SimpleText(title, "ZC_MM_Header", S(12), S(4), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end
		local block = {heading = heading, rows = {}}
		blocks[#blocks + 1] = block
		return block.rows
	end

	local function AddModeButton(row, convar)
		local toggle = GetConVar(convar)
		local mode
		mode = CreateButton(row, toggle:GetBool() and "TOGGLE" or "HOLD", S(84), false, function()
			hg.leaning = false
			toggle:SetBool(not toggle:GetBool())
			mode.Label = toggle:GetBool() and "TOGGLE" or "HOLD"
		end)
	end

	local refresh = {}
	for _, group in ipairs(GROUPS) do
		local rows = AddBlock(group)
		for _, action in ipairs(ACTIONS) do
			if action.group ~= group then continue end

			local row = CreateRow(scroll, action.title, action.description)
			rows[#rows + 1] = row

			local second = CreateCaptureButton(row, action, 2)
			local first = CreateCaptureButton(row, action, 1)
			if action.toggle then AddModeButton(row, action.toggle) end
			local reset = CreateButton(row, "RESET", S(72), true, function()
				Keybinds.ReleaseHeld()
				Keybinds.Binds[action.bindKey] = DefaultSlots(action)
				Keybinds.Save()
				Keybinds.RefreshView()
			end)

			refresh[#refresh + 1] = function()
				local slots, default = Keybinds.Binds[action.bindKey], DefaultSlots(action)
				first.Label, second.Label = FormatChord(slots[1]), FormatChord(slots[2])
				first.Assigned, second.Assigned = #slots[1] > 0, #slots[2] > 0
				reset:SetVisible(first.Label ~= FormatChord(default[1]) or second.Label ~= FormatChord(default[2]))
				row:InvalidateLayout()
			end
		end
	end

	local gameRows = AddBlock("GMOD KEYS")
	for _, info in ipairs(GAME_KEYS) do
		local row = CreateRow(scroll, info[1], info[2])
		gameRows[#gameRows + 1] = row

		local key = vgui.Create("DPanel", row)
		key:Dock(RIGHT)
		key:SetWide(S(150))
		key:DockMargin(S(6), 0, 0, 0)
		local label = string.upper(input.LookupBinding(info[3]) or "NOT SET")
		key.Paint = function(_, w, h)
			PaintBox(w, h, FRAME_R, FRAME_G, FRAME_B, nil, 90)
			draw.SimpleText(label, "ZC_MM_Tiny", w * 0.5, h * 0.5, color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		if info[4] then AddModeButton(row, info[4]) end
	end

	local profileRows = AddBlock("PROFILES")
	blocks[#blocks].heading:SetZPos(-32)
	local saveRow = CreateRow(scroll, "Save current keys", "Save your keys as a profile and switch between them. Stored on this computer")
	saveRow:SetZPos(-31)
	profileRows[1] = saveRow

	local function RebuildProfiles()
		for i = #profileRows, 2, -1 do
			profileRows[i]:Remove()
			profileRows[i] = nil
		end

		for _, profile in ipairs(Keybinds.Profiles) do
			local assigned = 0
			for _, slots in pairs(profile.binds) do
				if #slots[1] > 0 or #slots[2] > 0 then assigned = assigned + 1 end
			end

			local row = CreateRow(scroll, profile.name, assigned .. " keys set")
			row:SetZPos(#profileRows - 31)
			profileRows[#profileRows + 1] = row
			CreateButton(row, "DELETE", S(84), true, function()
				Keybinds.DeleteProfile(profile.name)
				RebuildProfiles()
			end):DockMargin(S(6), 0, 0, 0)
			CreateButton(row, "LOAD", S(84), false, function()
				local _, message = Keybinds.LoadProfile(profile.name)
				row.Help = message
			end)
		end
	end

	local name = CreateEntry(saveRow, "Profile name")
	local function SaveProfile()
		local ok, message = Keybinds.SaveProfile(name:GetText())
		saveRow.Help = message
		if not ok then return end
		name:SetText("")
		RebuildProfiles()
	end
	CreateButton(saveRow, "SAVE", S(84), false, SaveProfile):DockMargin(S(6), 0, 0, 0)
	name:Dock(RIGHT)
	name:SetWide(S(220))
	name.OnEnter = SaveProfile
	RebuildProfiles()

	search.OnValueChange = function(_, value)
		local words = string.Explode(" ", string.lower(string.Trim(value)))
		for _, block in ipairs(blocks) do
			local shown = false
			for _, row in ipairs(block.rows) do
				local match = true
				for _, word in ipairs(words) do
					if not string.find(row.hay, word, 1, true) then match = false break end
				end
				row:SetVisible(match)
				shown = shown or match
			end
			block.heading:SetVisible(shown)
		end
		scroll:GetCanvas():InvalidateLayout(true)
		vbar:SetScroll(0)
	end

	Keybinds.RefreshView = function()
		if not IsValid(scroll) then return end
		for _, update in ipairs(refresh) do update() end
		revert:SetVisible(Keybinds.Previous ~= nil)
		bar:InvalidateLayout()
	end
	Keybinds.RefreshView()
end
