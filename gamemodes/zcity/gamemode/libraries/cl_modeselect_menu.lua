if not CLIENT then return end

zb.availableModes = zb.availableModes or {}
zb.RoundList = zb.RoundList or {}
zb.nextround = zb.nextround or nil
zb.forcemode = zb.forcemode or "random"

local menuFrame
local CRT_R, CRT_G, CRT_B = 35, 225, 110
local TRAITOR_R, TRAITOR_G, TRAITOR_B = 225, 35, 35
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local GOLD_R, GOLD_G, GOLD_B = 220, 175, 55
local color_idle = Color(168, 172, 170)
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_panel = Color(20, 22, 21)
local color_text = Color(236, 238, 236)
local color_gold = Color(GOLD_R, GOLD_G, GOLD_B)
local color_live = Color(CRT_R, CRT_G, CRT_B)
local color_danger = Color(TRAITOR_R, TRAITOR_G, TRAITOR_B)
local color_select = Color(CRT_R, CRT_G, CRT_B, 80)

local BEZEL = 3
local SND_CLICK = "shitty/tap_depress.wav"
local SND_RELEASE = "shitty/tap_release.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local allowedModes = {
	overstimulated = true, assassinsgreed = true, coop = true, criresp = true,
	tdm = true, cstrike = true, ww2 = true, defense = true, dm = true, event = true,
	fear = true, gwars = true, hmcd = true, hl2dm = true, hl3 = true, pathowogen = true,
	riot = true, tdmmelee = true, sandbox = true, scugarena = true,
	superfighters = true, zombiesurvival = true,
}

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function CreateFonts()
	surface.CreateFont("ZC_MS_Title", {font = "Bahnschrift", size = math.max(18, S(24)), weight = 700, antialias = true, extended = true})
	surface.CreateFont("ZC_MS_Header", {font = "Bahnschrift", size = math.max(14, S(18)), weight = 700, antialias = true, extended = true})
	surface.CreateFont("ZC_MS_Item", {font = "Bahnschrift", size = math.max(13, S(17)), weight = 600, antialias = true, extended = true})
	surface.CreateFont("ZC_MS_Tiny", {font = "Bahnschrift", size = math.max(11, S(13)), weight = 500, antialias = true, extended = true})
end
CreateFonts()
hook.Add("OnScreenSizeChanged", "ZC_ModeSelect_Fonts", CreateFonts)

local function ClickSound(path)
	local ply = LocalPlayer()
	if IsValid(ply) then ply:EmitSound(path, 75, 100, 0.09) else surface.PlaySound(path) end
end

local function ForceActive()
	return zb.forcemode and zb.forcemode ~= "random" and zb.forcemode ~= ""
end

local function ModeName(key)
	for _, mode in ipairs(zb.availableModes) do
		if mode.key == key then return mode.name end
	end
	return key
end

local function DrawCRTCorners(x, y, w, h, len, r, g, b, a)
	surface.SetDrawColor(r, g, b, a)
	surface.DrawRect(x, y, len, 2)
	surface.DrawRect(x, y, 2, len)
	surface.DrawRect(x + w - len, y, len, 2)
	surface.DrawRect(x + w - 2, y, 2, len)
	surface.DrawRect(x, y + h - 2, len, 2)
	surface.DrawRect(x, y + h - len, 2, len)
	surface.DrawRect(x + w - len, y + h - 2, len, 2)
	surface.DrawRect(x + w - 2, y + h - len, 2, len)
end

local function DrawCRTFrame(x, y, w, h)
	surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 230)
	surface.DrawRect(x, y, w, h)
	local ix, iy, iw, ih = x + BEZEL, y + BEZEL, w - BEZEL * 2, h - BEZEL * 2
	surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 200)
	surface.DrawOutlinedRect(ix, iy, iw, ih, 1)
	DrawCRTCorners(ix, iy, iw, ih, 10, CRT_R, CRT_G, CRT_B, 230)
	surface.SetDrawColor(color_panel.r, color_panel.g, color_panel.b, 210)
	surface.DrawRect(ix + 1, iy + 1, iw - 2, ih - 2)
end

local function DrawHeaderStrip(x, y, w, h, title)
	surface.SetDrawColor(32, 34, 33, 210)
	surface.DrawRect(x, y, w, h)
	surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
	surface.DrawRect(x, y, w, h)
	draw.SimpleText(title, "ZC_MS_Header", x + w * 0.5, y + h * 0.5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

local function StyleScroll(scroll)
	local bar = scroll:GetVBar()
	bar:SetWide(S(8))
	bar:SetHideButtons(true)
	bar.Paint = function(_, w, h)
		surface.SetDrawColor(0, 0, 0, 70)
		surface.DrawRect(1, 0, w - 2, h)
	end
	bar.btnGrip.Paint = function(self, w, h)
		surface.SetDrawColor(self:IsHovered() and CRT_R or FRAME_R, self:IsHovered() and CRT_G or FRAME_G, self:IsHovered() and CRT_B or FRAME_B, self:IsHovered() and 180 or 130)
		surface.DrawRect(1, 0, w - 2, h)
	end
end

local function CRTButton(parent, label, accent)
	local btn = vgui.Create("DButton", parent)
	btn:SetText("")
	btn.Label = label
	btn.Accent = accent
	btn.Paint = function(self, w, h)
		local hover = self:IsHovered()
		local ac = self.Accent
		local r, g, b = FRAME_R, FRAME_G, FRAME_B
		if ac then r, g, b = ac.r, ac.g, ac.b elseif hover then r, g, b = CRT_R, CRT_G, CRT_B end
		surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 230)
		surface.DrawRect(0, 0, w, h)
		if hover then
			surface.SetDrawColor(r, g, b, 28)
			surface.DrawRect(1, 1, w - 2, h - 2)
		end
		surface.SetDrawColor(r, g, b, hover and 210 or (ac and 150 or 130))
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText(self.Label, self.Font or "ZC_MS_Item", w * 0.5, h * 0.5, hover and color_text or (ac or color_idle), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	btn.OnCursorEntered = function() ClickSound(SND_HOVER) end
	return btn
end

local function Window(frame, title)
	local inset = BEZEL + S(4)
	local window = vgui.Create("DPanel", frame)
	window:DockPadding(inset, inset, inset, inset)
	window.Paint = function(_, w, h) DrawCRTFrame(0, 0, w, h) end

	local header = vgui.Create("DPanel", window)
	header:Dock(TOP)
	header:SetTall(S(32))
	header:DockMargin(0, 0, 0, S(8))
	header.Paint = function(_, w, h) DrawHeaderStrip(0, 0, w, h, title) end
	header.OnMousePressed = function() frame:OnMousePressed() end
	return window, header
end

local function Box(parent)
	local box = vgui.Create("DPanel", parent)
	box.Paint = function(_, w, h)
		surface.SetDrawColor(color_panel.r, color_panel.g, color_panel.b, 210)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 150)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
	end
	return box
end

local function SectionHead(parent, title, hint)
	local head = vgui.Create("DPanel", parent)
	head:Dock(TOP)
	head:SetTall(S(hint and 52 or 32))
	head:DockMargin(BEZEL + S(4), BEZEL + S(4), BEZEL + S(4), S(6))
	head.Paint = function()
		draw.SimpleText(title, "ZC_MS_Header", S(8), S(16), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		if hint then draw.SimpleText(hint, "ZC_MS_Tiny", S(8), S(38), color_live, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
	end
	return head
end

local function PaintEntry(self, w, h)
	surface.SetDrawColor(color_bezel)
	surface.DrawRect(0, 0, w, h)
	surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, self:IsEditing() and 200 or 120)
	surface.DrawOutlinedRect(0, 0, w, h, 1)
	self:DrawTextEntryText(color_text, color_select, color_text)
end

local function SearchEntry(parent, onChange)
	local search = vgui.Create("DTextEntry", parent)
	search:Dock(TOP)
	search:SetTall(S(28))
	search:DockMargin(BEZEL + S(4), 0, BEZEL + S(4), S(6))
	search:SetFont("ZC_MS_Item")
	search.Paint = function(self, w, h)
		PaintEntry(self, w, h)
		if self:GetText() == "" then
			draw.SimpleText("Search modes...", "ZC_MS_Item", S(8), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end
	search.OnChange = function(self) onChange(self:GetText():lower()) end
end

local function ButtonBar(parent)
	local bar = vgui.Create("DPanel", parent)
	bar:Dock(BOTTOM)
	bar:SetTall(S(34))
	bar:DockMargin(BEZEL + S(4), S(6), BEZEL + S(4), BEZEL + S(4))
	bar:SetPaintBackground(false)
	bar.PerformLayout = function(self, w, h)
		local buttons, gap = self:GetChildren(), S(6)
		local wide = math.floor((w - gap * (#buttons - 1)) / #buttons)
		for i, button in ipairs(buttons) do
			button:SetPos((i - 1) * (wide + gap), 0)
			button:SetSize(wide, h)
		end
	end
	return bar
end

net.Receive("ZB_SendModesInfo", function()
	zb.availableModes = net.ReadTable()
	if IsValid(menuFrame) then menuFrame:RebuildModes() end
end)

net.Receive("ZB_SendRoundList", function()
	zb.RoundList = net.ReadTable()
	zb.nextround = net.ReadString()
	zb.forcemode = net.ReadString()
	if zb.nextround ~= "" then
		table.insert(zb.RoundList, 1, zb.nextround)
	end
	zb.nextround = nil
	if IsValid(menuFrame) then menuFrame:QueueUpdate() end
end)

net.Receive("ZB_NotifyRoundListChange", function()
	chat.AddText(Color(180, 180, 255), net.ReadString(), color_text, " has modified the game mode queue")
	net.Start("ZB_RequestRoundList")
	net.SendToServer()
end)

local algorithm

local function SendAlgorithm()
	local data = util.Compress(util.TableToJSON(algorithm.config))
	net.Start("ZB_RoundAlgorithm")
	net.WriteBool(true)
	net.WriteUInt(#data, 16)
	net.WriteData(data, #data)
	net.SendToServer()
end

net.Receive("ZB_RoundAlgorithm", function()
	local data = util.JSONToTable(util.Decompress(net.ReadData(net.ReadUInt(16))))
	data.dirty = not data.done and algorithm and algorithm.dirty
	data.saved = data.config
	data.config = data.dirty and algorithm.config or table.Copy(data.config)
	data.names, data.ready, data.labels = {}, {}, {}

	for _, mode in ipairs(data.modes) do
		local typeName = zb.modes.hmcd and zb.modes.hmcd.TypeNames and zb.modes.hmcd.TypeNames[mode.key]
		mode.name = typeName and mode.name .. ": " .. typeName or zb.modes[mode.key] and mode.name or mode.name .. " (" .. mode.key .. ")"
		data.names[mode.key], data.ready[mode.key] = mode.name, mode.ready
		data.labels[mode.key] = mode.ready and mode.name or mode.name .. "  (can't start now)"
	end
	table.sort(data.modes, function(a, b)
		if a.ready ~= b.ready then return a.ready end
		return a.name < b.name
	end)

	algorithm = data
	if IsValid(menuFrame) and menuFrame.Setup then menuFrame.Setup:Refresh() end
end)

local function DrawGrip(h)
	surface.SetDrawColor(110, 110, 110)
	for y = 0, 2 do
		for x = 0, 1 do
			surface.DrawRect(S(10) + x * S(5), h * 0.5 - S(7) + y * S(6), S(3), S(3))
		end
	end
end

local function BuildSetup(parent, preview)
	local inset = BEZEL + S(4)
	local setup = vgui.Create("DPanel", parent)
	setup:Dock(FILL)
	setup:SetPaintBackground(false)
	setup:SetVisible(false)

	local left = Box(setup)
	left:Dock(LEFT)
	left:DockMargin(0, 0, S(8), 0)
	local right = Box(setup)
	right:Dock(FILL)
	setup.OnSizeChanged = function(_, w) left:SetWide(math.floor(w * 0.34)) end

	local lineH = S(24)
	local slots, rounds, odds = {}, {}, {}
	local function PreviewList(box, paint)
		local scroll = vgui.Create("DScrollPanel", box)
		scroll:Dock(FILL)
		scroll:DockMargin(inset, 0, inset, inset)
		StyleScroll(scroll)
		local list = vgui.Create("DPanel", scroll)
		list:Dock(TOP)
		list.Paint = function(_, w) paint(w) end
		return list
	end

	local oddsBox = Box(preview)
	oddsBox:Dock(BOTTOM)
	preview.OnSizeChanged = function(_, _, h) oddsBox:SetTall(math.floor(h * 0.42)) end
	SectionHead(oddsBox, "ODDS")
	local oddsList = PreviewList(oddsBox, function(w)
		for i, line in ipairs(odds) do
			local y = (i - 0.5) * lineH
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 26)
			surface.DrawRect(0, (i - 1) * lineH + 1, w * line[2] / odds[1][2], lineH - 2)
			draw.SimpleText(algorithm.names[line[1]] or line[1], "ZC_MS_Tiny", S(8), y, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(line[3], "ZC_MS_Tiny", w - S(8), y, color_idle, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
		end
	end)

	local roundBox = Box(preview)
	roundBox:Dock(FILL)
	roundBox:DockMargin(0, 0, 0, S(8))
	SectionHead(roundBox, "Example of what the rounds could be")
	local reroll = CRTButton(ButtonBar(roundBox), "REROLL", color_live)
	local roundList = PreviewList(roundBox, function(w)
		for i, name in ipairs(rounds) do
			local y = (i - 0.5) * lineH
			if i % 2 == 0 then
				surface.SetDrawColor(255, 255, 255, 5)
				surface.DrawRect(0, (i - 1) * lineH, w, lineH)
			end
			local entry = algorithm.config.entries[slots[(i - 1) % #slots + 1].entry]
			draw.SimpleText(i, "ZC_MS_Tiny", S(8), y, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(algorithm.names[name] or name, "ZC_MS_Tiny", S(36), y, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(entry and entry.name or "", "ZC_MS_Tiny", w - S(8), y, color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
		end
		if #rounds == 0 then draw.SimpleText("Nothing can play yet", "ZC_MS_Tiny", S(8), lineH * 0.5, color_danger, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
	end)

	local function Reroll()
		rounds = zb.GenerateRounds(slots, {}, zb.GetRoundLimit(algorithm.config))
		roundList:SetTall(math.max(#rounds, 1) * lineH)
	end
	reroll.DoClick = function()
		ClickSound(SND_CLICK)
		Reroll()
	end

	local function UpdatePreview()
		slots = zb.GetRoundSlots(algorithm.config, algorithm.ready)
		Reroll()

		local counts, total = {}, 0
		while #rounds > 0 and total < 5000 do
			for _, name in ipairs(zb.GenerateRounds(slots, {}, #rounds)) do
				counts[name] = (counts[name] or 0) + 1
				total = total + 1
			end
		end

		odds = {}
		for name, amount in SortedPairsByValue(counts, true) do
			local percent = amount / total * 100
			odds[#odds + 1] = {name, percent, percent < 1 and "<1%" or math.Round(percent) .. "%"}
		end
		oddsList:SetTall(#odds * lineH)
	end

	local drag, target
	local panels = {}

	local function Changed()
		algorithm.dirty = true
		setup:RebuildSteps()
		UpdatePreview()
		ClickSound(SND_CLICK)
	end

	local function Draggable(panel, info)
		panel:SetCursor("sizeall")
		panel.OnMousePressed = function(self, code)
			if code ~= MOUSE_LEFT then return end
			drag = table.Copy(info)
			drag.x, drag.y = gui.MousePos()
			self:MouseCapture(true)
		end
		panel.OnMouseReleased = function(self)
			self:MouseCapture(false)
			if not drag then return end
			local held, spot = drag, target
			drag, target = nil, nil
			if not held.active or not spot or spot.blocked then return end

			local entries = algorithm.config.entries
			local source, into, at, item = entries[held.entry], entries[spot.into], spot.at, {mode = held.mode}
			if held.item then
				item = table.remove(source.modes, held.item)
				if into == source and at > held.item then at = at - 1 end
			elseif source then
				table.remove(entries, held.entry)
				if not into and at and at > held.entry then at = at - 1 end
			end

			if into then
				into.name = into.name or "Group"
				if into ~= source then
					local total = 0
					for _, other in ipairs(into.modes) do total = total + other.chance end
					item.chance = #into.modes > 0 and math.Round(total / #into.modes) or 50
				end
				table.insert(into.modes, at, item)
			elseif at then
				item.chance = 50
				table.insert(entries, at, source and not held.item and source or {times = 1, modes = {item}})
			end
			Changed()
		end
	end

	SectionHead(left, "AVAILABLE MODES", "Drag a mode to the right")
	local filter = ""
	SearchEntry(left, function(text)
		filter = text
		setup:RebuildModes()
	end)

	local modeScroll = vgui.Create("DScrollPanel", left)
	modeScroll:Dock(FILL)
	modeScroll:DockMargin(inset, 0, inset, inset)
	StyleScroll(modeScroll)

	function setup:RebuildModes()
		modeScroll:Clear()
		for _, mode in ipairs(algorithm.modes) do
			if filter ~= "" and not string.find(string.lower(mode.name .. " " .. mode.key), filter, 1, true) then continue end

			local row = vgui.Create("DPanel", modeScroll)
			row:Dock(TOP)
			row:SetTall(S(36))
			row:DockMargin(0, 0, S(4), S(5))
			if not mode.ready then row:SetTooltip("This map or player count can't run it right now, it gets skipped until it can") end
			row.Paint = function(self, w, h)
				surface.SetDrawColor(32, 34, 33, self:IsHovered() and 230 or 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, self:IsHovered() and 200 or 120)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				DrawGrip(h)
				draw.SimpleText(algorithm.labels[mode.key], "ZC_MS_Item", S(28), h * 0.5, mode.ready and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end
			Draggable(row, {mode = mode.key})
		end
	end

	SectionHead(right, "ROUND ORDER", "Plays from top to bottom. Drop a mode onto another mode to make a group")

	local bar = ButtonBar(right)
	local save = CRTButton(bar, "")
	save.Think = function(self)
		self.Label = algorithm.dirty and "SAVE CHANGES" or "SAVED"
		self.Accent = algorithm.dirty and color_gold or color_live
	end
	save.DoClick = function()
		ClickSound(SND_CLICK)
		SendAlgorithm()
	end
	CRTButton(bar, "UNDO CHANGES").DoClick = function()
		algorithm.config = table.Copy(algorithm.saved)
		Changed()
		algorithm.dirty = nil
	end
	CRTButton(bar, "RESET TO DEFAULT", color_danger).DoClick = function()
		algorithm.config = table.Copy(algorithm.default)
		Changed()
	end

	local addBar = ButtonBar(right)
	addBar:Dock(TOP)
	addBar:DockMargin(inset, 0, inset, S(6))

	local steps = vgui.Create("DScrollPanel", right)
	steps:Dock(FILL)
	steps:DockMargin(inset, 0, inset, 0)
	StyleScroll(steps)
	steps.Paint = function(_, w, h)
		if #panels == 0 then
			draw.SimpleText("Drag modes from the left and drop them here", "ZC_MS_Item", w * 0.5, h * 0.5, color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end

	CRTButton(addBar, "+ NEW GROUP  (plays 1 random mode out of the group)", color_live).DoClick = function()
		table.insert(algorithm.config.entries, {name = "Group", times = 1, modes = {}})
		Changed()
		steps:GetVBar():SetScroll(steps:GetCanvas():GetTall())
	end

	function setup:RebuildSteps()
		local vbar = steps:GetVBar()
		local scroll = vbar:GetScroll()
		for _, child in ipairs(steps:GetCanvas():GetChildren()) do
			child:SetVisible(false)
			child:Remove()
		end
		panels = {}

		local number = 0
		for i, entry in ipairs(algorithm.config.entries) do
			local group, first = entry.name, number + 1
			local single = not group and entry.modes[1].mode
			if #entry.modes > 0 then number = number + entry.times end
			local label = #entry.modes == 0 and "EMPTY" or entry.times > 1 and "ROUND " .. first .. "-" .. number or "ROUND " .. first

			local panel = vgui.Create("DPanel", steps)
			panels[i] = panel
			panel.items = {}
			panel:Dock(TOP)
			panel:DockMargin(0, 0, S(4), S(6))
			panel:SetTall(S(40) + (group and S(24) + math.max(#entry.modes, 1) * S(32) or 0))
			panel.Paint = function(self, w, h)
				surface.SetDrawColor(32, 34, 33, 170)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 130)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				if not group then return end

				draw.SimpleText(#entry.modes > 0 and "Picks 1 of these. Higher chance = picked more often" or "Drag modes in here", "ZC_MS_Tiny", S(28), S(50), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				self.total = 0
				for _, item in ipairs(entry.modes) do
					if algorithm.ready[item.mode] then self.total = self.total + item.chance end
				end
			end

			local head = vgui.Create("DPanel", panel)
			head:Dock(TOP)
			head:SetTall(S(40))
			head:DockMargin(0, 0, 0, group and S(22) or 0)
			head.Paint = function(_, _, h)
				DrawGrip(h)
				draw.SimpleText(label, "ZC_MS_Tiny", S(28), h * 0.5, color_live, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				if single then draw.SimpleText(algorithm.labels[single] or single, "ZC_MS_Item", S(112), h * 0.5, algorithm.ready[single] and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
			end
			Draggable(head, {entry = i, mode = single, label = group})

			local remove = CRTButton(head, "X", color_danger)
			remove:Dock(RIGHT)
			remove:SetWide(S(28))
			remove:DockMargin(S(12), S(7), S(7), S(7))
			remove.DoClick = function()
				table.remove(algorithm.config.entries, i)
				Changed()
			end

			for _, step in ipairs({1, -1}) do
				local button = CRTButton(head, step == 1 and "+" or "-")
				button:Dock(RIGHT)
				button:SetWide(S(26))
				button:DockMargin(0, S(7), 0, S(7))
				button:SetTooltip("How many rounds in a row this plays")
				button.DoClick = function()
					entry.times = math.Clamp(entry.times + step, 1, 50)
					Changed()
				end
				if step == -1 then continue end

				local times = vgui.Create("DPanel", head)
				times:Dock(RIGHT)
				times:SetWide(S(72))
				times:SetMouseInputEnabled(false)
				times.Paint = function(_, w, h)
					draw.SimpleText(entry.times == 1 and "1 round" or entry.times .. " rounds", "ZC_MS_Tiny", w * 0.5, h * 0.5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end

			if not group then continue end

			local name = vgui.Create("DTextEntry", head)
			name:Dock(LEFT)
			name:SetWide(S(180))
			name:DockMargin(S(108), S(7), 0, S(7))
			name:SetFont("ZC_MS_Item")
			name:SetText(group)
			name:SetTooltip("Name of the group")
			name.Paint = PaintEntry
			name.OnChange = function(self)
				entry.name = string.sub(self:GetText(), 1, 32)
				algorithm.dirty = true
			end

			for j, item in ipairs(entry.modes) do
				local ready = algorithm.ready[item.mode]
				local row = vgui.Create("DPanel", panel)
				panel.items[j] = row
				row:Dock(TOP)
				row:SetTall(S(28))
				row:DockMargin(S(22), 0, S(7), S(4))
				row.Paint = function(self, w, h)
					surface.SetDrawColor(20, 22, 21, self:IsHovered() and 230 or 180)
					surface.DrawRect(0, 0, w, h)
					surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 80)
					surface.DrawOutlinedRect(0, 0, w, h, 1)
					DrawGrip(h)
					draw.SimpleText(algorithm.labels[item.mode] or item.mode, "ZC_MS_Tiny", S(28), h * 0.5, ready and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
					local percent = ready and panel.total > 0 and math.Round(item.chance / panel.total * 100) or 0
					draw.SimpleText(percent .. "%", "ZC_MS_Tiny", w - S(38), h * 0.5, percent > 0 and color_live or color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
				end
				Draggable(row, {entry = i, item = j, mode = item.mode})

				local delete = CRTButton(row, "X", color_danger)
				delete:Dock(RIGHT)
				delete:SetWide(S(24))
				delete:DockMargin(0, S(3), S(4), S(3))
				delete.Font = "ZC_MS_Tiny"
				delete.DoClick = function()
					table.remove(entry.modes, j)
					Changed()
				end

				local chance = vgui.Create("DTextEntry", row)
				chance:Dock(RIGHT)
				chance:SetWide(S(44))
				chance:DockMargin(0, S(3), S(48), S(3))
				chance:SetFont("ZC_MS_Tiny")
				chance:SetNumeric(true)
				chance:SetText(item.chance)
				chance:SetTooltip("0 to 100, 0 = never")
				chance.Paint = PaintEntry
				chance.OnChange = function(self)
					item.chance = math.Clamp(math.Round(tonumber(self:GetText()) or 0), 0, 100)
					algorithm.dirty = true
					UpdatePreview()
				end
				chance.OnLoseFocus = function(self)
					self:SetText(item.chance)
					DTextEntry.OnLoseFocus(self)
				end

				local caption = vgui.Create("DLabel", row)
				caption:Dock(RIGHT)
				caption:DockMargin(0, 0, S(6), 0)
				caption:SetFont("ZC_MS_Tiny")
				caption:SetTextColor(color_idle)
				caption:SetText("Chance")
				caption:SizeToContentsX()

				local again = CRTButton(row, item.once and "NO REPEAT" or "CAN REPEAT", item.once and color_gold or nil)
				again:Dock(RIGHT)
				again:SetWide(S(92))
				again:DockMargin(0, S(3), S(14), S(3))
				again.Font = "ZC_MS_Tiny"
				again:SetTooltip("CAN REPEAT: can be picked many times per map\nNO REPEAT: only plays once per map")
				again.DoClick = function()
					item.once = not item.once or nil
					Changed()
				end
			end
		end

		steps:GetCanvas():InvalidateLayout(true)
		steps:InvalidateLayout(true)
		vbar:SetScroll(scroll)
	end

	function setup:Refresh()
		self:RebuildModes()
		self:RebuildSteps()
		UpdatePreview()
	end

	local function FindTarget()
		local mx, my = gui.MousePos()
		local lx, ly = left:LocalToScreen(0, 0)
		if drag.entry and mx >= lx and mx < lx + left:GetWide() and my >= ly and my < ly + left:GetTall() then
			return {remove = true, x = lx, y = ly, w = left:GetWide(), h = left:GetTall()}
		end

		local sx, sy = steps:LocalToScreen(0, 0)
		if mx < sx or mx >= sx + steps:GetWide() or my < sy or my >= sy + steps:GetTall() then return end
		if my < sy + S(30) then steps:GetVBar():AddScroll(FrameTime() * -20) elseif my > sy + steps:GetTall() - S(30) then steps:GetVBar():AddScroll(FrameTime() * 20) end

		local y = sy
		for i, panel in ipairs(panels) do
			local entry = algorithm.config.entries[i]
			local _, top = panel:LocalToScreen(0, 0)
			local h, w = panel:GetTall(), panel:GetWide()
			y = top + h + S(1)
			if my >= y + S(5) then continue end

			local own = drag.entry == i
			local edge = entry.name and S(6) or h * 0.3
			if drag.mode and my > top + edge and my < top + h - edge and not (own and not drag.item) then
				local at = #entry.modes + 1
				for j, row in ipairs(panel.items) do
					local _, rowY = row:LocalToScreen(0, 0)
					if my < rowY + row:GetTall() * 0.5 then at = j break end
				end
				local blocked
				for _, item in ipairs(entry.modes) do blocked = blocked or item.mode == drag.mode and not own end
				local found = {into = i, at = at, blocked = blocked, x = sx, y = top, w = w, h = h}
				if #panel.items > 0 then
					local row = panel.items[math.min(at, #panel.items)]
					local _, rowY = row:LocalToScreen(0, 0)
					found.line = rowY + (at > #panel.items and row:GetTall() + S(1) or -S(3))
				end
				return found
			end

			if my < top + h * 0.5 then return {at = i, line = top - S(4), x = sx, w = w} end
			return {at = i + 1, line = y + S(1), x = sx, w = w}
		end

		return {at = #panels + 1, line = y + S(1), x = sx, w = steps:GetWide()}
	end

	setup.Think = function()
		if not drag then return end
		local mx, my = gui.MousePos()
		if not drag.active and math.abs(mx - drag.x) + math.abs(my - drag.y) > S(6) then
			drag.active = true
			ClickSound(SND_CLICK)
		end
		target = drag.active and FindTarget() or nil
	end

	setup.PaintOver = function(self)
		if not drag or not drag.active then return end
		if target then
			local col = (target.blocked or target.remove) and color_danger or color_live
			local x, y = self:ScreenToLocal(target.x, target.y or 0)
			surface.SetDrawColor(col.r, col.g, col.b, 200)
			if target.h then surface.DrawOutlinedRect(x, y, target.w, target.h, 2) end
			if target.line then
				local _, lineY = self:ScreenToLocal(0, target.line)
				surface.DrawRect(x + (target.h and S(22) or 0), lineY, target.w - (target.h and S(29) or 0), 2)
			end
		end

		local text = drag.label or algorithm.names[drag.mode] or drag.mode
		if target then
			text = target.blocked and "Already in this group" or target.remove and "Remove " .. text or target.into and "Add " .. text .. " to group" or text
		end
		local x, y = self:LocalCursorPos()
		surface.SetFont("ZC_MS_Item")
		local w = surface.GetTextSize(text) + S(24)
		surface.SetDrawColor(48, 52, 50, 240)
		surface.DrawRect(x + S(10), y - S(14), w, S(28))
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 200)
		surface.DrawOutlinedRect(x + S(10), y - S(14), w, S(28), 1)
		draw.SimpleText(text, "ZC_MS_Item", x + S(22), y, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	return setup
end

local function OpenModeSelect()
	if IsValid(menuFrame) then
		local open = menuFrame
		menuFrame = nil
		open:Close()
		return
	end

	local inset = BEZEL + S(4)
	local rowH, rowGap = S(44), S(6)
	local stride = rowH + rowGap
	local frame = vgui.Create("ZFrame")
	menuFrame = frame
	local queueW, queueH = math.Clamp(S(1100), 820, math.min(1280, ScrW() - S(40))), math.Clamp(S(720), 520, math.min(780, ScrH() - S(40)))
	frame:SetSize(queueW, queueH)
	frame:Center()
	frame:SetTitle("")
	frame:SetDraggable(true)
	frame:ShowCloseButton(false)
	frame:SetBorder(false)
	frame:MakePopup()
	frame:DockPadding(0, 0, 0, 0)
	if IsValid(frame.lblTitle) then frame.lblTitle:SetVisible(false) end
	for _, key in ipairs({"btnClose", "btnMaxim", "btnMinim"}) do
		if IsValid(frame[key]) then frame[key]:SetVisible(false) end
	end
	frame.Paint = function() end

	local superAdmin = LocalPlayer():IsSuperAdmin()
	local preview
	if superAdmin then
		preview = Window(frame, "PREVIEW")
		preview:Dock(RIGHT)
		preview:SetWide(0)
	end

	local main, header = Window(frame, "MODE SELECT")
	main:Dock(FILL)

	local close = vgui.Create("DButton", header)
	close:SetWide(S(32))
	close:Dock(RIGHT)
	close:SetText("")
	close.Paint = function(self, w, h)
		local col = self:IsHovered() and color_danger or color_text
		local m = S(10)
		surface.SetDrawColor(col)
		surface.DrawLine(m, m, w - m, h - m)
		surface.DrawLine(w - m, m, m, h - m)
	end
	close.OnCursorEntered = function() ClickSound(SND_HOVER) end
	close.DoClick = function()
		ClickSound(SND_RELEASE)
		frame:Close()
	end

	local body = vgui.Create("DPanel", main)
	body:Dock(FILL)
	body:SetPaintBackground(false)

	if superAdmin then
		frame.Setup = BuildSetup(main, preview)
		for i, label in ipairs({"QUEUE", "ROUND SETUP"}) do
			local tab = CRTButton(header, label)
			tab:Dock(LEFT)
			tab:SetWide(S(i == 1 and 90 or 120))
			tab:DockMargin(S(5), S(4), 0, S(4))
			tab.Font = "ZC_MS_Tiny"
			tab.Think = function(self) self.Accent = frame.Setup:IsVisible() == (i == 2) and color_live or nil end
			tab.DoClick = function()
				if not algorithm or frame.Setup:IsVisible() == (i == 2) then return end
				ClickSound(SND_CLICK)
				local wide = math.min(S(1560), ScrW() - S(40))
				frame.Setup:SetVisible(i == 2)
				body:SetVisible(i == 1)
				preview:SetWide(i == 2 and math.floor(wide * 0.26) or 0)
				preview:DockMargin(i == 2 and S(8) or 0, 0, 0, 0)
				frame:Stop()
				frame:SetAlpha(255)
				frame:SetSize(i == 2 and wide or queueW, i == 2 and math.min(S(900), ScrH() - S(40)) or queueH)
				frame:Center()
			end
		end
		net.Start("ZB_RoundAlgorithm")
		net.WriteBool(false)
		net.SendToServer()
	end

	local left = Box(body)
	left:Dock(LEFT)
	left:SetWide(math.floor(frame:GetWide() * 0.55) - S(8))
	left:DockMargin(0, 0, S(8), 0)

	SectionHead(left, "AVAILABLE MODES")
	local filter = ""
	SearchEntry(left, function(text)
		filter = text
		frame:RebuildModes()
	end)

	local modeScroll = vgui.Create("DScrollPanel", left)
	modeScroll:Dock(FILL)
	modeScroll:DockMargin(inset, 0, inset, inset)
	StyleScroll(modeScroll)

	local queue = Box(body)
	queue:Dock(FILL)

	SectionHead(queue, "ROUND QUEUE")
	local btnBar = ButtonBar(queue)
	local applyBtn = CRTButton(btnBar, "APPLY", color_live)
	local clearBtn = CRTButton(btnBar, "CLEAR", color_gold)
	local endBtn = CRTButton(btnBar, "END ROUND", color_danger)

	local queueList = vgui.Create("DPanel", queue)
	queueList:Dock(FILL)
	queueList:DockMargin(inset, 0, inset, 0)
	queueList:SetPaintBackground(false)
	queueList.rows = {}
	queueList.scroll, queueList.scrollTarget = 0, 0

	queueList.Paint = function(self, w, h)
		if #self.rows == 0 then
			draw.SimpleText("Queue empty — modes are picked at random.", "ZC_MS_Item", S(6), S(8), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end
	end
	queueList.PaintOver = function(self, w, h)
		local contentH = #self.rows * stride
		if contentH <= h + 2 then return end
		local barH = math.max(S(24), h * (h / contentH))
		local maxScroll = contentH - h
		local barY = maxScroll > 0 and (self.scroll / maxScroll) * (h - barH) or 0
		surface.SetDrawColor(0, 0, 0, 70)
		surface.DrawRect(w - S(5), 0, S(4), h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 160)
		surface.DrawRect(w - S(5), barY, S(4), barH)
	end
	queueList.OnMouseWheeled = function(self, delta)
		self.scrollTarget = self.scrollTarget - delta * stride
		return true
	end
	queueList.Think = function(self)
		local h, w = self:GetTall(), self:GetWide()
		local maxScroll = math.max(0, #self.rows * stride - h)
		if IsValid(self.dragging) then
			local _, my = self:LocalCursorPos()
			local desiredY = math.Clamp(my - self.grabDY, -rowH * 0.5, h - rowH * 0.5)
			self.dragging.animY = desiredY
			self.dragging:SetPos(0, desiredY)
			self.dragging:MoveToFront()
			local minIndex = ForceActive() and 2 or 1
			local newIndex = math.Clamp(math.Round((desiredY + self.scroll) / stride) + 1, minIndex, #self.rows)
			if newIndex ~= self.dragIndex then
				local row = table.remove(self.rows, self.dragIndex)
				table.insert(self.rows, newIndex, row)
				local key = table.remove(zb.RoundList, self.dragIndex)
				table.insert(zb.RoundList, newIndex, key)
				self.dragIndex = newIndex
				ClickSound(SND_HOVER)
			end
			if my < S(26) then self.scrollTarget = self.scrollTarget - 8 end
			if my > h - S(26) then self.scrollTarget = self.scrollTarget + 8 end
		end
		self.scrollTarget = math.Clamp(self.scrollTarget, 0, maxScroll)
		self.scroll = Lerp(FrameTime() * 12, self.scroll, self.scrollTarget)
		if math.abs(self.scroll - self.scrollTarget) < 0.4 then self.scroll = self.scrollTarget end
		for i, row in ipairs(self.rows) do
			if not IsValid(row) then continue end
			row.queueIndex = i
			if row:GetWide() ~= w then row:SetSize(w, rowH) end
			row:SetCursor((ForceActive() and i == 1) and "arrow" or "sizeall")
			if row ~= self.dragging then
				local targetY = (i - 1) * stride - self.scroll
				row.animY = Lerp(FrameTime() * 16, row.animY or targetY, targetY)
				if math.abs(row.animY - targetY) < 0.4 then row.animY = targetY end
				row:SetPos(0, row.animY)
			end
		end
	end

	local function MakeQueueRow(modeKey)
		local row = vgui.Create("DPanel", queueList)
		row:SetTall(rowH)
		row:SetCursor("sizeall")
		row.animY = 0
		row.Paint = function(self, w, h)
			local idx = self.queueIndex or 1
			local isNext, forced, dragging = idx == 1, idx == 1 and ForceActive(), queueList.dragging == self
			if dragging then
				surface.SetDrawColor(48, 52, 50, 250)
			elseif forced then
				surface.SetDrawColor(42, 36, 18, 235)
			elseif isNext then
				surface.SetDrawColor(18, 36, 26, 235)
			else
				surface.SetDrawColor(32, 34, 33, self:IsHovered() and 210 or 160)
			end
			surface.DrawRect(0, 0, w, h)
			local ar, ag, ab = FRAME_R, FRAME_G, FRAME_B
			if forced then ar, ag, ab = GOLD_R, GOLD_G, GOLD_B elseif isNext then ar, ag, ab = CRT_R, CRT_G, CRT_B end
			surface.SetDrawColor(ar, ag, ab, dragging and 210 or 140)
			surface.DrawOutlinedRect(0, 0, w, h, 1)
			if forced then
				surface.SetDrawColor(GOLD_R, GOLD_G, GOLD_B, 220)
				surface.DrawRect(S(10), h * 0.5 - S(4), S(10), S(8))
			else
				DrawGrip(h)
			end
			local tag = isNext and (forced and "FORCE" or "NEXT") or ("#" .. idx)
			draw.SimpleText(tag, "ZC_MS_Tiny", S(30), h * 0.5, forced and color_gold or (isNext and color_live or color_idle_dim), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(ModeName(modeKey), "ZC_MS_Item", S(84), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		row.OnMousePressed = function(self, code)
			if code ~= MOUSE_LEFT or (ForceActive() and (self.queueIndex or 1) == 1) then
				if code == MOUSE_LEFT then ClickSound(SND_RELEASE) end
				return
			end
			queueList.dragging, queueList.dragIndex = self, self.queueIndex
			local _, my = queueList:LocalCursorPos()
			queueList.grabDY = my - self.animY
			self:MouseCapture(true)
			ClickSound(SND_CLICK)
		end
		row.OnMouseReleased = function(self)
			if queueList.dragging == self then
				queueList.dragging, queueList.dragIndex = nil, nil
				self:MouseCapture(false)
				ClickSound(SND_RELEASE)
			end
		end
		local removeBtn = CRTButton(row, "X", color_danger)
		removeBtn:SetWide(S(28))
		removeBtn:Dock(RIGHT)
		removeBtn:DockMargin(S(4), S(8), S(8), S(8))
		removeBtn.Think = function(self)
			self:SetVisible(not (ForceActive() and (row.queueIndex or 1) == 1))
		end
		removeBtn.DoClick = function()
			if ForceActive() and (row.queueIndex or 1) == 1 then return end
			table.remove(zb.RoundList, row.queueIndex or 1)
			frame:QueueUpdate()
		end
		return row
	end

	function frame:RebuildModes()
		modeScroll:Clear()
		local ply = LocalPlayer()
		for _, mode in SortedPairsByMemberValue(zb.availableModes, "canlaunch", true) do
			if not ply:IsSuperAdmin() and not allowedModes[mode.key] then continue end
			if filter ~= "" and not string.find(string.lower(mode.name or ""), filter, 1, true) then continue end

			local row = vgui.Create("DPanel", modeScroll)
			row:Dock(TOP)
			row:SetTall(rowH)
			row:DockMargin(0, 0, 0, rowGap)
			row:SetTooltip((mode.description and mode.description ~= "" and mode.description) or mode.key)
			row.Paint = function(self, w, h)
				local forced = zb.forcemode == mode.key
				surface.SetDrawColor(32, 34, 33, self:IsHovered() and 210 or 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(forced and GOLD_R or FRAME_R, forced and GOLD_G or FRAME_G, forced and GOLD_B or FRAME_B, 120)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				local color, status = color_danger, "BLOCKED"
				if forced then
					color, status = color_gold, "FORCED"
				elseif mode.canlaunch == 1 then
					color, status = color_live, "READY"
				end
				surface.SetDrawColor(color.r, color.g, color.b, 220)
				surface.DrawRect(S(10), h * 0.5 - S(4), S(8), S(8))
				draw.SimpleText(mode.name, "ZC_MS_Item", S(28), h * 0.5 - S(6), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(status, "ZC_MS_Tiny", S(28), h * 0.5 + S(10), color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end

			local force = vgui.Create("DButton", row)
			force:SetText("")
			force:SetWide(S(52))
			force:Dock(RIGHT)
			force:DockMargin(S(6), S(10), S(10), S(10))
			force:SetTooltip("Force this mode every round")
			force.Paint = function(self, w, h)
				local on = zb.forcemode == mode.key
				local hover = self:IsHovered()
				surface.SetDrawColor(color_bezel)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(on and CRT_R or (hover and TRAITOR_R or FRAME_R), on and CRT_G or (hover and TRAITOR_G or FRAME_G), on and CRT_B or (hover and TRAITOR_B or FRAME_B), 180)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				local knob = h - S(8)
				surface.DrawRect(on and (w - knob - S(4)) or S(4), S(4), knob, knob)
			end
			force.OnCursorEntered = function() ClickSound(SND_HOVER) end
			force.DoClick = function()
				ClickSound(SND_CLICK)
				local target = zb.forcemode == mode.key and "random" or mode.key
				net.Start("AdminSetGameMode")
				net.WriteString("setforcemode")
				net.WriteString(target)
				net.WriteBool(false)
				net.SendToServer()
				zb.forcemode = target
				self:QueueUpdate()
			end

			local add = CRTButton(row, "+ QUEUE", color_live)
			add:SetWide(S(88))
			add:Dock(RIGHT)
			add:DockMargin(S(6), S(10), 0, S(10))
			add.DoClick = function()
				table.insert(zb.RoundList, mode.key)
				ClickSound(SND_CLICK)
				self:QueueUpdate()
			end
		end
	end

	function frame:QueueUpdate()
		for _, row in ipairs(queueList.rows) do
			if IsValid(row) then row:Remove() end
		end
		queueList.rows, queueList.dragging, queueList.dragIndex = {}, nil, nil
		local w = queueList:GetWide()
		for i, key in ipairs(zb.RoundList) do
			local row = MakeQueueRow(key)
			row.queueIndex = i
			row.animY = (i - 1) * stride - queueList.scroll
			row:SetSize(w, rowH)
			row:SetPos(0, row.animY)
			queueList.rows[i] = row
		end
		queueList.scrollTarget = math.Clamp(queueList.scrollTarget, 0, math.max(0, #zb.RoundList * stride - queueList:GetTall()))
	end

	applyBtn.DoClick = function()
		net.Start("ZB_UpdateRoundList")
		net.WriteTable(zb.RoundList)
		net.WriteBool(true)
		net.SendToServer()
		chat.AddText(color_live, "Game mode queue has been set.")
		ClickSound(SND_CLICK)
	end
	clearBtn.DoClick = function()
		zb.RoundList = {}
		frame:QueueUpdate()
		ClickSound(SND_CLICK)
		chat.AddText(color_gold, "Queue cleared locally. Press APPLY to save.")
	end
	endBtn.DoClick = function()
		ClickSound(SND_CLICK)
		net.Start("AdminEndRound")
		net.SendToServer()
		frame:Close()
	end

	frame.OnClose = function() menuFrame = nil end
	frame:RebuildModes()
	frame:QueueUpdate()
	net.Start("ZB_RequestRoundList")
	net.SendToServer()
end

hook.Add("InitPostEntity", "RequestModeData", function()
	if LocalPlayer():IsAdmin() then
		timer.Simple(2, function()
			net.Start("ZB_RequestRoundList")
			net.SendToServer()
		end)
	end
end)

hook.Add("PlayerButtonDown", "OpenAdminMenuF6", function(ply, key)
	if key ~= KEY_F6 or ply ~= LocalPlayer() or not ply:IsAdmin() then return end
	if not IsFirstTimePredicted() then return end
	OpenModeSelect()
end)
