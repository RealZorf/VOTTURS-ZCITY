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
local color_frame = Color(FRAME_R, FRAME_G, FRAME_B)
local color_select = Color(CRT_R, CRT_G, CRT_B, 80)

local BEZEL = 3
local SND_CLICK = "shitty/tap_depress.wav"
local SND_RELEASE = "shitty/tap_release.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local allowedModes = {
	overstimulated = true, assassinsgreed = true, coop = true, criresp = true,
	tdm = true, cstrike = true, ww2 = true, defense = true, dm = true, dmduo = true, event = true,
	fear = true, gwars = true, hmcd = true, hl2dm = true, hl3 = true, pathowogen = true,
	riot = true, tdmmelee = true, sandbox = true, scugarena = true,
	superfighters = true, zombiesurvival = true,
}

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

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
	local px, py, pw, ph = ix + 1, iy + 1, iw - 2, ih - 2
	surface.SetDrawColor(color_panel.r, color_panel.g, color_panel.b, 210)
	surface.DrawRect(px, py, pw, ph)
	local step = S(72)
	local ox = (CurTime() * 18) % step
	surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 8)
	for gx = 0, math.ceil(pw / step) do
		surface.DrawRect(px + gx * step - ox, py, 2, ph)
	end
	for gy = 0, math.ceil(ph / step) do
		surface.DrawRect(px, py + gy * step - ox + step, pw, 2)
	end
end

local function DrawHeaderStrip(x, y, w, h, title)
	surface.SetDrawColor(32, 34, 33, 210)
	surface.DrawRect(x, y, w, h)
	surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
	surface.DrawRect(x, y, w, h)
	draw.SimpleText(title, "ZC_MM_Header", x + S(12), y + h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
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
		if hover or self.On then
			surface.SetDrawColor(r, g, b, self.On and 40 or 28)
			surface.DrawRect(1, 1, w - 2, h - 2)
		end
		surface.SetDrawColor(r, g, b, (hover or self.On) and 210 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText(self.Label, self.Font or "ZC_MM_Tiny", w * 0.5, h * 0.5, (hover or self.On) and color_text or (ac or color_idle_dim), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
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
	header:SetTall(S(36))
	header:DockMargin(0, 0, 0, S(8))
	header.Paint = function(_, w, h) DrawHeaderStrip(0, 0, w, h, title) end
	header.OnMousePressed = function() frame:OnMousePressed() end
	return window, header
end

local function Box(parent)
	local box = vgui.Create("DPanel", parent)
	box:SetPaintBackground(false)
	return box
end

local function SectionHead(parent, title, hint)
	local head = vgui.Create("DPanel", parent)
	head:Dock(TOP)
	head:SetTall(S(hint and 52 or 32))
	head:DockMargin(0, 0, 0, S(6))
	head.Paint = function()
		draw.SimpleText(title, "ZC_MM_Header", S(12), S(16), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		if hint then draw.SimpleText(hint, "ZC_MM_Tiny", S(12), S(38), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
	end
	return head
end

local function PaintEntry(self, w, h)
	surface.SetDrawColor(color_bezel)
	surface.DrawRect(0, 0, w, h)
	local focus = self:HasFocus()
	surface.SetDrawColor(focus and CRT_R or FRAME_R, focus and CRT_G or FRAME_G, focus and CRT_B or FRAME_B, focus and 200 or 140)
	surface.DrawOutlinedRect(0, 0, w, h, 1)
	self:DrawTextEntryText(color_text, color_select, color_text)
end

local function SearchEntry(parent, onChange)
	local search = vgui.Create("DTextEntry", parent)
	search:Dock(TOP)
	search:SetTall(S(32))
	search:DockMargin(0, 0, 0, S(8))
	search:SetFont("ZC_MM_Tiny")
	search:SetTextInset(S(10), 0)
	search.Paint = function(self, w, h)
		PaintEntry(self, w, h)
		if self:GetText() == "" and not self:HasFocus() then
			draw.SimpleText("Search modes", "ZC_MM_Tiny", S(10), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end
	search.OnChange = function(self) onChange(self:GetText():lower()) end
end

local function ButtonBar(parent)
	local bar = vgui.Create("DPanel", parent)
	bar:Dock(BOTTOM)
	bar:SetTall(S(34))
	bar:DockMargin(0, S(8), 0, 0)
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

local function DrawDragged(self, text)
	local x, y = self:LocalCursorPos()
	surface.SetFont("ZC_MM_Tiny")
	local w = surface.GetTextSize(text) + S(24)
	surface.SetDrawColor(48, 52, 50, 240)
	surface.DrawRect(x + S(10), y - S(14), w, S(28))
	surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 200)
	surface.DrawOutlinedRect(x + S(10), y - S(14), w, S(28), 1)
	draw.SimpleText(text, "ZC_MM_Tiny", x + S(22), y, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
end

local function BuildSetup(parent, preview)
	local setup = vgui.Create("DPanel", parent)
	setup:Dock(FILL)
	setup:SetPaintBackground(false)
	setup:SetVisible(false)

	local left = Box(setup)
	left:Dock(LEFT)
	left:DockMargin(0, 0, S(12), 0)
	local right = Box(setup)
	right:Dock(FILL)
	setup.OnSizeChanged = function(_, w) left:SetWide(math.floor(w * 0.34)) end

	local lineH = S(24)
	local slots, rounds, odds = {}, {}, {}
	local function PreviewList(box, paint)
		local scroll = vgui.Create("DScrollPanel", box)
		scroll:Dock(FILL)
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
			draw.SimpleText(algorithm.names[line[1]] or line[1], "ZC_MM_Tiny", S(8), y, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(line[3], "ZC_MM_Tiny", w - S(8), y, color_idle, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
		end
	end)

	local roundBox = Box(preview)
	roundBox:Dock(FILL)
	roundBox:DockMargin(0, 0, 0, S(8))
	SectionHead(roundBox, "EXAMPLE ROUNDS", "Example of what the rounds could be")
	local reroll = CRTButton(ButtonBar(roundBox), "REROLL", color_live)
	local roundList = PreviewList(roundBox, function(w)
		for i, name in ipairs(rounds) do
			local y = (i - 0.5) * lineH
			if i % 2 == 0 then
				surface.SetDrawColor(255, 255, 255, 5)
				surface.DrawRect(0, (i - 1) * lineH, w, lineH)
			end
			local entry = algorithm.config.entries[slots[(i - 1) % #slots + 1].entry]
			draw.SimpleText(i, "ZC_MM_Tiny", S(8), y, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(algorithm.names[name] or name, "ZC_MM_Tiny", S(36), y, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(entry and entry.name or "", "ZC_MM_Tiny", w - S(8), y, color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
		end
		if #rounds == 0 then draw.SimpleText("Nothing can play yet", "ZC_MM_Tiny", S(8), lineH * 0.5, color_danger, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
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
	StyleScroll(modeScroll)

	function setup:RebuildModes()
		modeScroll:Clear()
		for _, mode in ipairs(algorithm.modes) do
			if filter ~= "" and not string.find(string.lower(mode.name .. " " .. mode.key), filter, 1, true) then continue end

			local row = vgui.Create("DPanel", modeScroll)
			row:Dock(TOP)
			row:SetTall(S(46))
			row:DockMargin(0, 0, S(4), S(5))
			if not mode.ready then row:SetTooltip("This map or player count can't run it right now, it gets skipped until it can") end
			row.Paint = function(self, w, h)
				surface.SetDrawColor(32, 34, 33, self:IsHovered() and 210 or 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				DrawGrip(h)
				draw.SimpleText(mode.name, "ZC_MM_Header", S(28), h * 0.5 - S(8), mode.ready and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(mode.ready and "READY" or "CAN'T START NOW", "ZC_MM_Tiny", S(28), h * 0.5 + S(11), mode.ready and color_live or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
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
	addBar:DockMargin(0, 0, 0, S(8))

	local steps = vgui.Create("DScrollPanel", right)
	steps:Dock(FILL)
	StyleScroll(steps)
	steps.Paint = function(_, w, h)
		if #panels == 0 then
			draw.SimpleText("Drag modes from the left and drop them here", "ZC_MM_Tiny", w * 0.5, h * 0.5, color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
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
				surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				if not group then return end

				draw.SimpleText(#entry.modes > 0 and "Picks 1 of these. Higher chance = picked more often" or "Drag modes in here", "ZC_MM_Tiny", S(28), S(50), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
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
				draw.SimpleText(label, "ZC_MM_Tiny", S(28), h * 0.5, color_live, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				if single then draw.SimpleText(algorithm.labels[single] or single, "ZC_MM_Header", S(128), h * 0.5, algorithm.ready[single] and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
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
					draw.SimpleText(entry.times == 1 and "1 round" or entry.times .. " rounds", "ZC_MM_Tiny", w * 0.5, h * 0.5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end

			if not group then continue end

			local duplicate = CRTButton(head, "DUPLICATE")
			duplicate:Dock(RIGHT)
			duplicate:SetWide(S(96))
			duplicate:DockMargin(0, S(7), S(12), S(7))
			duplicate.DoClick = function()
				table.insert(algorithm.config.entries, i + 1, table.Copy(entry))
				Changed()
			end

			local name = vgui.Create("DTextEntry", head)
			name:Dock(LEFT)
			name:SetWide(S(220))
			name:DockMargin(S(124), S(7), 0, S(7))
			name:SetFont("ZC_MM_Header")
			name:SetTextInset(S(8), 0)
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
					draw.SimpleText(algorithm.labels[item.mode] or item.mode, "ZC_MM_Tiny", S(28), h * 0.5, ready and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
					local percent = ready and panel.total > 0 and math.Round(item.chance / panel.total * 100) or 0
					draw.SimpleText(percent .. "%", "ZC_MM_Tiny", w - S(38), h * 0.5, percent > 0 and color_live or color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
				end
				Draggable(row, {entry = i, item = j, mode = item.mode})

				local delete = CRTButton(row, "X", color_danger)
				delete:Dock(RIGHT)
				delete:SetWide(S(24))
				delete:DockMargin(0, S(3), S(4), S(3))
				delete.DoClick = function()
					table.remove(entry.modes, j)
					Changed()
				end

				local chance = vgui.Create("DTextEntry", row)
				chance:Dock(RIGHT)
				chance:SetWide(S(44))
				chance:DockMargin(0, S(3), S(48), S(3))
				chance:SetFont("ZC_MM_Tiny")
				chance:SetTextInset(S(6), 0)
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
				caption:SetFont("ZC_MM_Tiny")
				caption:SetTextColor(color_idle)
				caption:SetText("Chance")
				caption:SizeToContentsX()

				local again = CRTButton(row, item.once and "NO REPEAT" or "CAN REPEAT", item.once and color_gold or nil)
				again:Dock(RIGHT)
				again:SetWide(S(100))
				again:DockMargin(0, S(3), S(14), S(3))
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
		DrawDragged(self, text)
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

	local rowH = S(52)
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

	local superAdmin = zb.HasAccess(LocalPlayer(), "staff server config")
	local preview
	if superAdmin then
		preview = Window(frame, "PREVIEW")
		preview:Dock(RIGHT)
		preview:SetWide(0)
	end

	local main, header = Window(frame, "MODE SELECT")
	main:Dock(FILL)

	local close = CRTButton(header, "X", color_danger)
	close:Dock(RIGHT)
	close:SetWide(S(32))
	close:DockMargin(0, S(2), S(2), S(2))
	close.Font = "ZC_MM_Button"
	close.DoClick = function()
		ClickSound(SND_RELEASE)
		frame:Close()
	end

	local body = vgui.Create("DPanel", main)
	body:Dock(FILL)
	body:SetPaintBackground(false)

	if superAdmin then
		frame.Setup = BuildSetup(main, preview)
		for i, label in ipairs({"ROUND SETUP", "QUEUE"}) do
			local tab = CRTButton(header, label)
			tab:Dock(RIGHT)
			tab:SetWide(S(i == 1 and 120 or 80))
			tab:DockMargin(0, S(5), S(8), S(5))
			tab.Think = function(self)
				self.On = frame.Setup:IsVisible() == (i == 1)
				self.Accent = self.On and color_live or nil
			end
			tab.DoClick = function()
				if not algorithm or frame.Setup:IsVisible() == (i == 1) then return end
				ClickSound(SND_CLICK)
				local wide = math.min(S(1560), ScrW() - S(40))
				frame.Setup:SetVisible(i == 1)
				body:SetVisible(i == 2)
				preview:SetWide(i == 1 and math.floor(wide * 0.26) or 0)
				preview:DockMargin(i == 1 and S(8) or 0, 0, 0, 0)
				frame:Stop()
				frame:SetAlpha(255)
				frame:SetSize(i == 1 and wide or queueW, i == 1 and math.min(S(900), ScrH() - S(40)) or queueH)
				frame:Center()
			end
		end
		net.Start("ZB_RoundAlgorithm")
		net.WriteBool(false)
		net.SendToServer()
	end

	local left = Box(body)
	left:Dock(LEFT)
	left:SetWide(math.floor(frame:GetWide() * 0.55) - S(12))
	left:DockMargin(0, 0, S(12), 0)

	SectionHead(left, "AVAILABLE MODES", "Drag a mode into the queue on the right or force it 24/7")
	local filter = ""
	SearchEntry(left, function(text)
		filter = text
		frame:RebuildModes()
	end)

	local modeScroll = vgui.Create("DScrollPanel", left)
	modeScroll:Dock(FILL)
	StyleScroll(modeScroll)

	local right = Box(body)
	right:Dock(FILL)

	SectionHead(right, "ROUND QUEUE", "What plays next, picked from Round Setup")
	local btnBar = ButtonBar(right)
	local applyBtn = CRTButton(btnBar, "APPLY")
	local resetBtn = CRTButton(btnBar, "RESET")
	resetBtn:SetTooltip("Go back to the rounds from Round Setup")
	local endBtn = CRTButton(btnBar, "END ROUND", color_danger)

	local drag, target, pending
	local queue, rows = {}, {}

	local queueScroll = vgui.Create("DScrollPanel", right)
	queueScroll:Dock(FILL)
	StyleScroll(queueScroll)
	queueScroll.Paint = function()
		if #rows == 0 then draw.SimpleText("No rounds planned yet", "ZC_MM_Tiny", S(12), S(8), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP) end
	end

	local function RebuildQueue()
		local vbar = queueScroll:GetVBar()
		local scroll = vbar:GetScroll()
		for _, row in ipairs(rows) do
			row:SetVisible(false)
			row:Remove()
		end
		rows, pending = {}, false

		for i, entry in ipairs(queue) do
			pending = pending or entry.added
			local forced = ForceActive()
			local accent = (forced or entry.added) and color_gold or i == 1 and color_live
			local tag = forced and "FORCED" or entry.added and "NEW" or i == 1 and "NEXT" or "#" .. i

			local row = vgui.Create("DPanel", queueScroll)
			rows[i] = row
			row:Dock(TOP)
			row:SetTall(rowH)
			row:DockMargin(0, 0, S(4), S(6))
			row.Paint = function(_, w, h)
				local col = accent or color_frame
				surface.SetDrawColor(32, 34, 33, 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(col.r, col.g, col.b, accent and 180 or 70)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				if accent then
					surface.SetDrawColor(col.r, col.g, col.b, 200)
					surface.DrawRect(0, 0, 3, h)
				end
				draw.SimpleText(tag, "ZC_MM_Tiny", S(14), h * 0.5, accent or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(ModeName(entry.mode), "ZC_MM_Header", S(76), h * 0.5 - (forced and S(8) or 0), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				if forced then draw.SimpleText("Every round until you turn it off", "ZC_MM_Tiny", S(76), h * 0.5 + S(12), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) end
			end
			if not entry.added then continue end

			local remove = CRTButton(row, "X", color_danger)
			remove:Dock(RIGHT)
			remove:SetWide(S(28))
			remove:DockMargin(0, S(12), S(12), S(12))
			remove.DoClick = function()
				ClickSound(SND_CLICK)
				table.remove(queue, i)
				RebuildQueue()
			end
		end

		queueScroll:GetCanvas():InvalidateLayout(true)
		queueScroll:InvalidateLayout(true)
		vbar:SetScroll(scroll)
	end

	body.Think = function()
		if not drag then return end
		local mx, my = gui.MousePos()
		if not drag.active and math.abs(mx - drag.x) + math.abs(my - drag.y) > S(6) then
			drag.active = true
			ClickSound(SND_CLICK)
		end

		target = nil
		local x, y = queueScroll:LocalToScreen(0, 0)
		if drag.active and mx >= x and mx < x + queueScroll:GetWide() and my >= y and my < y + queueScroll:GetTall() then
			if my < y + S(30) then queueScroll:GetVBar():AddScroll(FrameTime() * -20) elseif my > y + queueScroll:GetTall() - S(30) then queueScroll:GetVBar():AddScroll(FrameTime() * 20) end
			target = #rows + 1
			for i, row in ipairs(rows) do
				local _, rowY = row:LocalToScreen(0, 0)
				if my < rowY + rowH * 0.5 then target = i break end
			end
		end
		if input.IsMouseDown(MOUSE_LEFT) then return end

		if target then
			table.insert(queue, target, {mode = drag.mode, added = true})
			RebuildQueue()
			ClickSound(SND_CLICK)
		end
		drag, target = nil, nil
	end

	body.PaintOver = function(self)
		if not drag or not drag.active then return end
		if target then
			local x, y = self:ScreenToLocal(queueScroll:LocalToScreen(0, 0))
			local row = rows[math.min(target, #rows)]
			if row then
				local _, rowY = self:ScreenToLocal(row:LocalToScreen(0, 0))
				y = rowY + (target > #rows and rowH + S(2) or -S(4))
			end
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 200)
			surface.DrawRect(x, y, queueScroll:GetWide(), 2)
		end
		DrawDragged(self, ModeName(drag.mode))
	end

	function frame:RebuildModes()
		modeScroll:Clear()
		local ply = LocalPlayer()
		for _, mode in SortedPairsByMemberValue(zb.availableModes, "canlaunch", true) do
			if not zb.HasAccess(ply, "staff server config") and not allowedModes[mode.key] then continue end
			if filter ~= "" and not string.find(string.lower(mode.name or ""), filter, 1, true) then continue end

			local row = vgui.Create("DPanel", modeScroll)
			row:Dock(TOP)
			row:SetTall(rowH)
			row:DockMargin(0, 0, S(4), S(6))
			row:SetTooltip((mode.description and mode.description ~= "" and mode.description) or mode.key)
			row.Paint = function(self, w, h)
				local forced = zb.forcemode == mode.key
				surface.SetDrawColor(32, 34, 33, self:IsHovered() and 210 or 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(forced and GOLD_R or FRAME_R, forced and GOLD_G or FRAME_G, forced and GOLD_B or FRAME_B, forced and 180 or 70)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				if forced then
					surface.SetDrawColor(GOLD_R, GOLD_G, GOLD_B, 200)
					surface.DrawRect(0, 0, 3, h)
				end
				DrawGrip(h)
				local color, status = color_danger, "BLOCKED"
				if forced then
					color, status = color_gold, "FORCED"
				elseif mode.canlaunch == 1 then
					color, status = color_live, "READY"
				end
				draw.SimpleText("FORCE 24/7", "ZC_MM_Tiny", w - S(72), h * 0.5, forced and color_gold or color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
				draw.SimpleText(mode.name, "ZC_MM_Header", S(28), h * 0.5 - S(8), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(status, "ZC_MM_Tiny", S(28), h * 0.5 + S(12), color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end

			row:SetCursor("sizeall")
			row.OnMousePressed = function(_, code)
				if code ~= MOUSE_LEFT or ForceActive() then return end
				drag = {mode = mode.key}
				drag.x, drag.y = gui.MousePos()
			end

			local force = vgui.Create("DButton", row)
			force:SetText("")
			force:SetWide(S(52))
			force:Dock(RIGHT)
			force:DockMargin(S(6), S(14), S(12), S(14))
			force:SetTooltip("Play this mode every round, even after map changes and server restarts")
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
		end
	end

	function frame:QueueUpdate()
		local new, dropped = {}, 0
		for i, key in ipairs(ForceActive() and {zb.forcemode} or zb.RoundList) do new[i] = {mode = key} end
		for _, entry in ipairs(queue) do
			if entry.added then dropped = dropped + 1 end
		end
		local played = math.max(#queue - dropped - #new, 0)
		for i, entry in ipairs(queue) do
			if entry.added and not ForceActive() then table.insert(new, math.Clamp(i - played, 1, #new + 1), entry) end
		end
		queue = new
		RebuildQueue()
	end

	local function SendQueue(list)
		ClickSound(SND_CLICK)
		net.Start("ZB_UpdateRoundList")
		net.WriteTable(list)
		net.WriteBool(true)
		net.SendToServer()
	end

	applyBtn.Think = function(self) self.Accent = pending and color_gold or nil end
	applyBtn.DoClick = function()
		if not pending then return end
		local list = {}
		for i, entry in ipairs(queue) do
			list[i] = entry.mode
			entry.added = nil
		end
		SendQueue(list)
		RebuildQueue()
	end
	resetBtn.DoClick = function()
		queue = {}
		SendQueue(queue)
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
	if zb.HasAccess(LocalPlayer(), "ulx forcemode") then
		timer.Simple(2, function()
			net.Start("ZB_RequestRoundList")
			net.SendToServer()
		end)
	end
end)

hook.Add("PlayerButtonDown", "OpenAdminMenuF6", function(ply, key)
	if key ~= KEY_F6 or ply ~= LocalPlayer() or not zb.HasAccess(ply, "ulx forcemode") then return end
	if not IsFirstTimePredicted() then return end
	OpenModeSelect()
end)
