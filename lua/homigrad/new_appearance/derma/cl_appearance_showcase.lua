local APmodule = hg.Appearance

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local TRAITOR_R, TRAITOR_G, TRAITOR_B = 225, 35, 35
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_panel = Color(20, 22, 21)
local color_text = Color(236, 238, 236)
local color_danger = Color(TRAITOR_R, TRAITOR_G, TRAITOR_B)
local BEZEL = 3
local INSET = BEZEL + 4
local SND_CLICK = "shitty/tap_depress.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local cams = {
	Outfit = {pos = Vector(88, 0, 36), look = Vector(0, 0, 36), fov = 54, angle = 0},
	MaleFace = {pos = Vector(29, 5, 60), look = Vector(0, 2, 65), fov = 36, angle = 0},
	FemaleFace = {pos = Vector(29, 5, 60), look = Vector(0, 2, 65), fov = 36, angle = 0},
	Bodygroups = {pos = Vector(180, -45, 60), look = Vector(0, 0, 32), fov = 24, angle = 0},
}

local scrollPositions = {}

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function ClickSound(path)
	local ply = LocalPlayer()
	if IsValid(ply) then ply:EmitSound(path, 75, 100, 0.09) else surface.PlaySound(path) end
end

local function Fit(text, font, maxW)
	text = text or ""
	surface.SetFont(font)
	if surface.GetTextSize(text) <= maxW then return text end
	while text ~= "" and surface.GetTextSize(text .. "...") > maxW do
		text = string.sub(text, 1, -2)
	end
	return text == "" and "" or (text .. "...")
end

local function PaintFrame(w, h)
	surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 245)
	surface.DrawRect(0, 0, w, h)
	local ix, iy, iw, ih = BEZEL, BEZEL, w - BEZEL * 2, h - BEZEL * 2
	surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 200)
	surface.DrawOutlinedRect(ix, iy, iw, ih, 1)
	surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 230)
	surface.DrawRect(ix, iy, 10, 2)
	surface.DrawRect(ix, iy, 2, 10)
	surface.DrawRect(ix + iw - 10, iy, 10, 2)
	surface.DrawRect(ix + iw - 2, iy, 2, 10)
	surface.DrawRect(ix, iy + ih - 2, 10, 2)
	surface.DrawRect(ix, iy + ih - 10, 2, 10)
	surface.DrawRect(ix + iw - 10, iy + ih - 2, 10, 2)
	surface.DrawRect(ix + iw - 2, iy + ih - 10, 2, 10)
	local px, py, pw, ph = ix + 1, iy + 1, iw - 2, ih - 2
	surface.SetDrawColor(color_panel.r, color_panel.g, color_panel.b, 245)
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

local function StyleScroll(scroll)
	local bar = scroll:GetVBar()
	bar:SetWide(S(8))
	bar:SetHideButtons(true)
	bar.Paint = function(_, w, h)
		surface.SetDrawColor(0, 0, 0, 70)
		surface.DrawRect(1, 0, w - 2, h)
	end
	bar.btnGrip.Paint = function(panel, w, h)
		local hover = panel:IsHovered()
		surface.SetDrawColor(hover and CRT_R or FRAME_R, hover and CRT_G or FRAME_G, hover and CRT_B or FRAME_B, hover and 180 or 130)
		surface.DrawRect(1, 0, w - 2, h)
	end
end

local function OpenOverlay(main, title, id)
	if IsValid(main.Overlay) then main.Overlay:Close() end

	local frame = vgui.Create("DFrame")
	main.Overlay = frame
	frame:SetSize(math.min(ScrW() - S(48), S(1280)), math.min(ScrH() - S(48), S(820)))
	frame:Center()
	frame:SetTitle("")
	frame:SetDraggable(false)
	frame:ShowCloseButton(false)
	frame:SetBackgroundBlur(false)
	frame:DockPadding(0, 0, 0, 0)
	frame:MakePopup()
	frame.Items = {}
	frame.Layouts = {}
	for _, key in ipairs({"btnClose", "btnMaxim", "btnMinim", "lblTitle"}) do
		if IsValid(frame[key]) then frame[key]:SetVisible(false) end
	end

	function frame:Paint(w, h)
		PaintFrame(w, h)
	end

	function frame:OnKeyCodePressed(key)
		if key == KEY_ESCAPE then self:Close() end
	end

	local function remember()
		if frame.Remembered then return end
		frame.Remembered = true
		if IsValid(frame.Scroll) then scrollPositions[id] = frame.Scroll:GetVBar():GetScroll() end
		if IsValid(main) and main.Overlay == frame then main.Overlay = nil end
	end
	function frame:Close()
		remember()
		self:Remove()
	end
	frame.OnRemove = remember

	local header = vgui.Create("DPanel", frame)
	header:Dock(TOP)
	header:SetTall(S(36))
	header:DockMargin(INSET, INSET, INSET, 0)
	header:SetPaintBackground(false)
	header.Paint = function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 210)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
		surface.DrawRect(0, 0, w, h)
		draw.SimpleText(title, "ZC_MM_Header", S(12), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local close = vgui.Create("DButton", header)
	close:SetText("")
	close:Dock(RIGHT)
	close:SetWide(S(32))
	close:DockMargin(S(6), S(4), S(6), S(4))
	close.OnCursorEntered = function() ClickSound(SND_HOVER) end
	close.DoClick = function()
		ClickSound(SND_CLICK)
		frame:Close()
	end
	close.Paint = function(panel, w, h)
		local hover = panel:IsHovered()
		surface.SetDrawColor(color_bezel)
		surface.DrawRect(0, 0, w, h)
		if hover then
			surface.SetDrawColor(TRAITOR_R, TRAITOR_G, TRAITOR_B, 28)
			surface.DrawRect(1, 1, w - 2, h - 2)
		end
		surface.SetDrawColor(TRAITOR_R, TRAITOR_G, TRAITOR_B, hover and 210 or 150)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText("X", "ZC_MM_Tiny", w * 0.5, h * 0.5, hover and color_text or color_danger, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local body = vgui.Create("DPanel", frame)
	body:Dock(FILL)
	body:DockMargin(INSET, S(8), INSET, INSET)
	body:SetPaintBackground(false)
	frame.Body = body

	timer.Simple(0.1, function()
		if IsValid(frame) and IsValid(frame.Scroll) then frame.Scroll:GetVBar():SetScroll(scrollPositions[id] or 0) end
	end)

	return frame
end

local function PaintEntry(self, w, h)
	local focus = self:HasFocus()
	surface.SetDrawColor(color_bezel)
	surface.DrawRect(0, 0, w, h)
	surface.SetDrawColor(focus and CRT_R or FRAME_R, focus and CRT_G or FRAME_G, focus and CRT_B or FRAME_B, focus and 200 or 140)
	surface.DrawOutlinedRect(0, 0, w, h, 1)
	self:DrawTextEntryText(color_text, Color(CRT_R, CRT_G, CRT_B, 80), color_text)
	if self:GetText() == "" and not focus then
		draw.SimpleText("Search", "ZC_MM_Tiny", S(10), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
end

local function AddSearch(frame)
	local row = vgui.Create("DPanel", frame.Body)
	row:Dock(TOP)
	row:SetTall(S(32))
	row:DockMargin(0, 0, 0, S(8))
	row:SetPaintBackground(false)

	local clear = vgui.Create("DButton", row)
	clear:SetText("")
	clear:Dock(RIGHT)
	clear:SetWide(0)
	clear:SetPaintBackground(false)
	clear.Paint = function(panel, w, h)
		if w < 2 then return end
		local hover = panel:IsHovered()
		surface.SetDrawColor(color_bezel)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(hover and CRT_R or FRAME_R, hover and CRT_G or FRAME_G, hover and CRT_B or FRAME_B, hover and 200 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText("X", "ZC_MM_Tiny", w * 0.5, h * 0.5, hover and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	clear.OnCursorEntered = function(panel)
		if panel:GetWide() > 2 then ClickSound(SND_HOVER) end
	end

	local entry = vgui.Create("DTextEntry", row)
	entry:Dock(FILL)
	entry:SetFont("ZC_MM_Tiny")
	entry:SetTextInset(S(10), 0)
	entry:SetPaintBackground(false)
	entry:SetUpdateOnType(true)
	entry.Paint = PaintEntry
	frame.Search = entry

	local function apply()
		local words = {}
		for word in string.gmatch(string.lower(entry:GetText() or ""), "%S+") do
			words[#words + 1] = word
		end
		for i = 1, #frame.Items do
			local item = frame.Items[i]
			local ok = true
			for j = 1, #words do
				if not string.find(item.Hay, words[j], 1, true) then
					ok = false
					break
				end
			end
			item:SetVisible(ok)
		end
		for i = 1, #frame.Layouts do
			local layout = frame.Layouts[i]
			if IsValid(layout) then
				local any = false
				for _, child in ipairs(layout:GetChildren()) do
					if child:IsVisible() then any = true break end
				end
				layout:SetVisible(any)
				if IsValid(layout.Header) then layout.Header:SetVisible(any) end
				layout:Layout()
			end
		end
	end

	entry.OnValueChange = function(_, val)
		local has = val ~= ""
		local wide = has and S(32) or 0
		if clear:GetWide() ~= wide then
			clear:SetWide(wide)
			clear:DockMargin(has and S(6) or 0, 0, 0, 0)
		end
		apply()
	end
	clear.DoClick = function()
		ClickSound(SND_CLICK)
		entry:SetText("")
		entry:RequestFocus()
	end
end

local function AddScroll(frame)
	local scroll = vgui.Create("DScrollPanel", frame.Body)
	scroll:Dock(FILL)
	scroll:SetPaintBackground(false)
	StyleScroll(scroll)
	frame.Scroll = scroll
	return scroll
end

local function Grid(frame, scroll, title)
	local header
	if title then
		header = vgui.Create("DLabel", scroll)
		header:Dock(TOP)
		header:SetTall(S(22))
		header:DockMargin(0, S(2), 0, S(2))
		header:SetFont("ZC_MM_Tiny")
		header:SetTextInset(S(4), 0)
		header:SetTextColor(color_idle_dim)
		header:SetText(string.upper(title))
		header:SetContentAlignment(4)
	end
	local layout = vgui.Create("DIconLayout", scroll)
	layout:Dock(TOP)
	layout:DockMargin(0, 0, S(8), S(8))
	layout:SetSpaceX(S(6))
	layout:SetSpaceY(S(6))
	layout.Header = header
	layout.Aspect = 1
	function layout:PerformLayout()
		if self.Fitting then return DIconLayout.PerformLayout(self) end
		local w = self:GetWide()
		if w < 40 then return end
		local gap = self:GetSpaceX()
		local tileW = math.max(1, math.floor((w - gap * 3) / 4))
		local tileH = math.max(1, math.floor(tileW * self.Aspect))
		self.Fitting = true
		for _, child in ipairs(self:GetChildren()) do
			if child:GetWide() ~= tileW or child:GetTall() ~= tileH then child:SetSize(tileW, tileH) end
		end
		self.Fitting = false
		DIconLayout.PerformLayout(self)
	end
	frame.Layouts[#frame.Layouts + 1] = layout
	return layout
end

-- Clicking wears the change and closes. The model is built when the tile scrolls into view.
local function AddItem(frame, main, layout, name, hay, cam, w, h, change)
	local item = vgui.Create("DButton", layout)
	item:SetText("")
	item:SetSize(w, h)
	item:SetCursor("hand")
	item.Hay = string.lower(hay or name)
	frame.Items[#frame.Items + 1] = item
	item.OnCursorEntered = function() ClickSound(SND_HOVER) end

	function item:Paint(pw, ph)
		local hover = self:IsHovered()
		local shade = hover and 52 or 30
		surface.SetDrawColor(shade, shade + 2, shade, 230)
		surface.DrawRect(0, 0, pw, ph)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, hover and 180 or 130)
		surface.DrawOutlinedRect(0, 0, pw, ph, 1)
	end

	function item:PaintOver(pw, ph)
		local strip = S(18)
		surface.SetDrawColor(12, 13, 13, 220)
		surface.DrawRect(0, ph - strip, pw, strip)
		draw.SimpleText(Fit(name, "ZC_MM_Tiny", pw - S(8)), "ZC_MM_Tiny", pw * 0.5, ph - strip * 0.5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	function item:DoClick()
		ClickSound(SND_CLICK)
		change(main.AppearanceTable)
		main:SetAppearance(main.AppearanceTable)
		main:Apply(true)
		if IsValid(frame) then frame:Close() end
	end

	APmodule.SetLazyPreview(item, function()
		local look = table.Copy(main.AppearanceTable)
		change(look)
		APmodule.NormalizeAppearance(look)
		look.AColor = Color(255, 255, 255)
		local preview = APmodule.CreatePreview(item, look, cam)
		preview:Dock(FILL)
		preview:DockMargin(1, 1, 1, S(18))
		return preview
	end)
end

function APmodule.OpenShowcaseMenu(main)
	local frame = OpenOverlay(main, "OUTFITS", "outfits")
	AddSearch(frame)
	local scroll = AddScroll(frame)
	local layout = Grid(frame, scroll)
	layout.Aspect = 1.7
	local sex = APmodule.GetModelData(main.AppearanceTable.AModel).sex and 2 or 1
	for id in SortedPairs(APmodule.Clothes[sex]) do
		local desc, other = APmodule.ClothesDesc[id] or {}, APmodule.OtherClothesDesc[id] or {}
		local name = desc.name or other[1] or string.NiceName(id)
		AddItem(frame, main, layout, name, id .. " " .. name, cams.Outfit, S(160), S(272), function(look)
			look.AClothes = {main = id, pants = id, boots = id}
		end)
	end
end

function APmodule.OpenAllFacemapsMenu(main)
	local frame = OpenOverlay(main, "ALL FACES", "faces")
	AddSearch(frame)
	local scroll = AddScroll(frame)
	for iSex = 1, 2 do
		for strModel, tMdl in SortedPairs(APmodule.PlayerModels[iSex]) do
			local layout = Grid(frame, scroll, strModel)
			layout.Aspect = 1.2
			local cam = tMdl.sex and cams.FemaleFace or cams.MaleFace
			for strFace in SortedPairs(APmodule.GetFaces(tMdl)) do
				AddItem(frame, main, layout, strFace, strModel .. " " .. strFace, cam, S(136), S(168), function(look)
					look.AModel, look.AFacemap = strModel, strFace
				end)
			end
		end
	end
end

function APmodule.OpenBodygroupsMenu(main)
	local tbl = main.AppearanceTable
	local frame = OpenOverlay(main, "BODYGROUPS", "parts")
	local preview = APmodule.CreatePreview(frame.Body, tbl, cams.Bodygroups)
	preview:Dock(LEFT)
	preview:DockMargin(0, 0, S(8), 0)
	preview:SetWide(math.floor(frame:GetWide() * 0.48))

	local scroll = vgui.Create("DScrollPanel", frame.Body)
	scroll:Dock(FILL)
	scroll:SetPaintBackground(false)
	StyleScroll(scroll)
	frame.Scroll = scroll

	if not IsValid(preview.Entity) then return end
	for _, group in ipairs(preview.Entity:GetBodyGroups()) do
		local names = table.GetKeys(APmodule.GetBodygroupOptions(preview.Entity, group.name, APmodule.GetModelData(tbl.AModel).sex))
		if #names < 2 then continue end
		table.sort(names)

		local row = vgui.Create("DPanel", scroll)
		row:Dock(TOP)
		row:SetTall(S(52))
		row:DockMargin(0, 0, S(8), S(6))
		row.Paint = function(panel, w, h)
			local slider = panel.Slider
			local hover = panel:IsHovered() or (IsValid(slider) and (slider:IsHovered() or slider.Dragging or (IsValid(slider.Knob) and slider.Knob:IsHovered())))
			surface.SetDrawColor(32, 34, 33, hover and 210 or 160)
			surface.DrawRect(0, 0, w, h)
			surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
			surface.DrawOutlinedRect(0, 0, w, h, 1)
			draw.SimpleText(string.upper(string.NiceName(group.name)), "ZC_MM_Tiny", S(12), S(8), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(tbl.ABodygroups[group.name] or "Default", "ZC_MM_Header", w - S(12), S(6), color_text, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
		end

		local slider = vgui.Create("DSlider", row)
		row.Slider = slider
		slider:Dock(BOTTOM)
		slider:SetTall(S(16))
		slider:DockMargin(S(12), 0, S(12), S(8))
		slider:SetLockY(0.5)
		slider:SetTrapInside(true)
		local idx = table.KeyFromValue(names, tbl.ABodygroups[group.name]) or 1
		slider:SetSlideX((idx - 1) / math.max(#names - 1, 1))
		local knob = math.max(8, S(10))
		slider.Knob:SetSize(knob, knob)
		slider.Knob.Paint = function(panel, w, h)
			local active = panel:IsHovered() or panel:IsDown() or slider.Dragging
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, active and 255 or 230)
			surface.DrawRect(0, 0, w, h)
			surface.SetDrawColor(12, 14, 12, 220)
			surface.DrawOutlinedRect(0, 0, w, h, 1)
		end
		slider.Paint = function(panel, w, h)
			local frac = math.Clamp(panel:GetSlideX(), 0, 1)
			local y = math.floor((h - 3) * 0.5)
			surface.SetDrawColor(0, 0, 0, 210)
			surface.DrawRect(0, y, w, 3)
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 230)
			surface.DrawRect(0, y, w * frac, 3)
		end
		function slider:OnValueChanged(x)
			local picked = names[math.Clamp(math.Round(1 + math.Clamp(x, 0, 1) * (#names - 1)), 1, #names)]
			if tbl.ABodygroups[group.name] == picked then return end
			tbl.ABodygroups[group.name] = picked
			main:Refresh()
			preview.Dressed = nil
			timer.Create("ZC_AppearanceSave", 0.25, 1, function()
				if IsValid(main) then main:Apply(true) end
			end)
		end
	end
end
