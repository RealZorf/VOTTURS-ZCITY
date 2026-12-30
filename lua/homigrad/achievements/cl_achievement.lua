hg.achievements = hg.achievements or {}
hg.achievements.achievements_data = hg.achievements.achievements_data or {}
hg.achievements.achievements_data.player_achievements = hg.achievements.achievements_data.player_achievements or {}
hg.achievements.achievements_data.created_achevements = hg.achievements.achievements_data.created_achevements or {}
hg.achievements.MenuPanel = hg.achievements.MenuPanel or nil

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_panel = Color(20, 22, 21)
local color_text = Color(236, 238, 236)
local color_live = Color(CRT_R, CRT_G, CRT_B)
local BEZEL = 3
local INSET = BEZEL + 4
local SND_CLICK = "shitty/tap_depress.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function CreateFonts()
	surface.CreateFont("ZC_MM_Header", {font = "Bahnschrift", size = math.max(18, S(22)), weight = 700, antialias = true, extended = true})
	surface.CreateFont("ZC_MM_Tiny", {font = "Bahnschrift", size = math.max(12, S(15)), weight = 500, antialias = true, extended = true})
end
CreateFonts()

local function ClickSound(path)
	local ply = LocalPlayer()
	if IsValid(ply) then ply:EmitSound(path, 75, 100, 0.09) else surface.PlaySound(path) end
end

local matCache = {}
local function AchMaterial(img)
	if not isstring(img) or img == "" then return end
	local mat = matCache[img]
	if not mat then
		mat = Material(img, "smooth mips")
		matCache[img] = mat
	end
	if mat:IsError() then return end
	return mat
end

function hg.achievements.GetLocalAchievements()
	local ply = LocalPlayer()
	if not IsValid(ply) then return {} end
	local saved = hg.achievements.achievements_data.player_achievements
	local id = ply:SteamID()
	saved[id] = saved[id] or {}
	return saved[id]
end

local function AchState(ach)
	local data = hg.achievements.GetLocalAchievements()[ach.key]
	local val = tonumber(data and data.value) or tonumber(ach.start_value) or 0
	local need = tonumber(ach.needed_value) or 1
	if need <= 0 then need = 1 end
	local frac = math.Clamp(val / need, 0, 1)
	return val, need, frac, frac >= 1
end

function hg.DrawAchievmentsMenu(parent)
	if not IsValid(parent) then return end
	parent:Clear()
	hg.achievements.MenuPanel = parent
	hg.achievements.LoadAchievements()

	parent.Paint = function(_, w, h)
		surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 230)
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

	local header = vgui.Create("DPanel", parent)
	header:Dock(TOP)
	header:SetTall(S(36))
	header:DockMargin(INSET, INSET, INSET, 0)
	header:SetPaintBackground(false)
	header.Paint = function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 210)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
		surface.DrawRect(0, 0, w, h)
		draw.SimpleText("ACHIEVEMENTS", "ZC_MM_Header", S(12), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		local done, total = 0, 0
		for _, ach in pairs(hg.achievements.achievements_data.created_achevements) do
			if istable(ach) and ach.key then
				total = total + 1
				if select(4, AchState(ach)) then done = done + 1 end
			end
		end
		draw.SimpleText(done .. " / " .. total, "ZC_MM_Header", w - S(12), h * 0.5, color_text, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
	end

	local search = vgui.Create("DPanel", parent)
	search:Dock(TOP)
	search:SetTall(S(32))
	search:DockMargin(INSET, S(8), INSET, 0)
	search:SetPaintBackground(false)

	local scroll = vgui.Create("DScrollPanel", parent)
	scroll:Dock(FILL)
	scroll:DockMargin(INSET, S(8), INSET, INSET)
	scroll:SetPaintBackground(false)
	local bar = scroll:GetVBar()
	bar:SetWide(S(8))
	bar:SetHideButtons(true)
	bar.Paint = function(_, w, h)
		surface.SetDrawColor(0, 0, 0, 70)
		surface.DrawRect(1, 0, w - 2, h)
	end
	bar.btnGrip.Paint = function(self, w, h)
		local hover = self:IsHovered()
		surface.SetDrawColor(hover and CRT_R or FRAME_R, hover and CRT_G or FRAME_G, hover and CRT_B or FRAME_B, hover and 180 or 130)
		surface.DrawRect(1, 0, w - 2, h)
	end

	local rows, empty = {}, nil
	local filter = "all"
	local entry

	local function Apply(resetScroll)
		local words = {}
		for word in string.gmatch(string.lower(string.Trim(entry:GetText() or "")), "%S+") do
			words[#words + 1] = word
		end
		local any = false
		for i = 1, #rows do
			local row = rows[i]
			local ok = filter == "all" or (filter == "done") == select(4, AchState(row.Ach))
			if ok then
				for j = 1, #words do
					if not string.find(row.Hay, words[j], 1, true) then
						ok = false
						break
					end
				end
			end
			row:SetVisible(ok)
			if ok then any = true end
		end
		if IsValid(empty) then empty:SetVisible(not any) end
		scroll:GetCanvas():InvalidateLayout(true)
		if resetScroll then bar:SetScroll(0) end
	end

	local function Chip(id, label, wide)
		local btn = vgui.Create("DButton", search)
		btn:SetText("")
		btn:Dock(RIGHT)
		btn:SetWide(wide)
		btn:DockMargin(S(6), 0, 0, 0)
		btn.OnCursorEntered = function() ClickSound(SND_HOVER) end
		btn.DoClick = function()
			if filter == id then return end
			filter = id
			ClickSound(SND_CLICK)
			Apply(true)
		end
		btn.Paint = function(self, w, h)
			local on = filter == id
			local hover = self:IsHovered()
			surface.SetDrawColor(color_bezel)
			surface.DrawRect(0, 0, w, h)
			if on or hover then
				surface.SetDrawColor(CRT_R, CRT_G, CRT_B, on and 36 or 16)
				surface.DrawRect(1, 1, w - 2, h - 2)
			end
			surface.SetDrawColor(on and CRT_R or FRAME_R, on and CRT_G or FRAME_G, on and CRT_B or FRAME_B, (on or hover) and 200 or 140)
			surface.DrawOutlinedRect(0, 0, w, h, 1)
			draw.SimpleText(label, "ZC_MM_Tiny", w * 0.5, h * 0.5, (on or hover) and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end
	Chip("open", "OPEN", S(64))
	Chip("done", "DONE", S(68))
	Chip("all", "ALL", S(56))

	local clear = vgui.Create("DButton", search)
	clear:SetText("")
	clear:Dock(RIGHT)
	clear:SetWide(0)
	clear:DockMargin(0, 0, 0, 0)
	clear:SetPaintBackground(false)
	clear.Paint = function(self, w, h)
		if w < 2 then return end
		local hover = self:IsHovered()
		surface.SetDrawColor(color_bezel)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(hover and CRT_R or FRAME_R, hover and CRT_G or FRAME_G, hover and CRT_B or FRAME_B, hover and 200 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText("X", "ZC_MM_Tiny", w * 0.5, h * 0.5, hover and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	clear.OnCursorEntered = function(self)
		if self:GetWide() > 2 then ClickSound(SND_HOVER) end
	end
	clear.DoClick = function()
		ClickSound(SND_CLICK)
		entry:SetText("")
		entry:RequestFocus()
		entry:OnValueChange("")
	end

	entry = vgui.Create("DTextEntry", search)
	entry:Dock(FILL)
	entry:SetFont("ZC_MM_Tiny")
	entry:SetUpdateOnType(true)
	entry:SetTextInset(S(10), 0)
	entry:SetPaintBackground(false)
	entry.Paint = function(self, w, h)
		local focus = self:HasFocus()
		surface.SetDrawColor(color_bezel)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(focus and CRT_R or FRAME_R, focus and CRT_G or FRAME_G, focus and CRT_B or FRAME_B, focus and 200 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		self:DrawTextEntryText(color_text, Color(CRT_R, CRT_G, CRT_B, 80), color_text)
		if self:GetText() == "" and not focus then
			draw.SimpleText("Search achievements", "ZC_MM_Tiny", S(10), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end
	entry.OnValueChange = function(_, val)
		local has = val ~= ""
		local wide = has and S(32) or 0
		if clear:GetWide() ~= wide then
			clear:SetWide(wide)
			clear:DockMargin(has and S(6) or 0, 0, 0, 0)
		end
		Apply(true)
	end

	function parent:Refresh()
		local pos = bar:GetScroll()
		scroll:Clear()
		rows = {}

		local list = {}
		for _, ach in pairs(hg.achievements.achievements_data.created_achevements) do
			if istable(ach) and ach.key then list[#list + 1] = ach end
		end
		table.sort(list, function(a, b)
			return string.lower(a.name or a.key) < string.lower(b.name or b.key)
		end)

		empty = vgui.Create("DPanel", scroll)
		empty:Dock(TOP)
		empty:SetTall(S(40))
		empty:SetVisible(false)
		empty:SetPaintBackground(false)
		empty.Paint = function(_, _, h)
			local msg = hg.achievements.Loaded and "No matching achievements" or "Loading achievements"
			draw.SimpleText(msg, "ZC_MM_Tiny", S(12), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		surface.SetFont("ZC_MM_Header")
		local _, nameH = surface.GetTextSize("Ag")
		surface.SetFont("ZC_MM_Tiny")
		local _, tinyH = surface.GetTextSize("Ag")
		local rowH = S(8) + nameH + S(3) + tinyH * 2 + S(14)
		local function clip(text, maxW)
			if text == "" or surface.GetTextSize(text) <= maxW then return text end
			while text ~= "" and surface.GetTextSize(text .. "...") > maxW do
				text = string.sub(text, 1, -2)
			end
			return text .. "..."
		end

		for i = 1, #list do
			local ach = list[i]
			local row = vgui.Create("DPanel", scroll)
			row:Dock(TOP)
			row:SetTall(rowH)
			row:DockMargin(0, 0, S(8), S(6))
			row:SetPaintBackground(false)
			row.Ach = ach
			row.Hay = string.lower(ach.name .. " " .. (select(4, AchState(ach)) and ach.unlocked_description or ach.description))
			row.Paint = function(self, w, h)
				local val, need, frac, done = AchState(ach)
				local hover = self:IsHovered()
				surface.SetDrawColor(32, 34, 33, hover and 210 or 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(done and CRT_R or FRAME_R, done and CRT_G or FRAME_G, done and CRT_B or FRAME_B, done and 160 or 70)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				if done then
					surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 220)
					surface.DrawRect(0, 0, 3, h)
				end

				local icon = h - S(10)
				local ix, iy = S(10), S(5)
				surface.SetDrawColor(color_bezel)
				surface.DrawRect(ix, iy, icon, icon)
				local mat = AchMaterial(ach.img)
				if mat then
					surface.SetDrawColor(255, 255, 255, done and 255 or 120)
					surface.SetMaterial(mat)
					surface.DrawTexturedRect(ix + S(2), iy + S(2), icon - S(4), icon - S(4))
				end

				local textX = ix + icon + S(12)
				local right = w - S(12)
				local maxW = math.max(right - textX, S(40))
				local status, statusCol = "", color_text
				if done then
					status, statusCol = "DONE", color_live
				elseif need > 1 and (ach.save_progress or not ach.unlocked_description) then
					status = math.floor(val) .. " / " .. math.floor(need)
				end
				surface.SetFont("ZC_MM_Tiny")
				local statusW = surface.GetTextSize(status)
				local nameMax = math.max(maxW - statusW - S(10), S(40))
				surface.SetFont("ZC_MM_Header")
				local name = clip(ach.name or ach.key, nameMax)
				local nameY = S(8)
				draw.SimpleText(name, "ZC_MM_Header", textX, nameY, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
				if status ~= "" then
					draw.SimpleText(status, "ZC_MM_Tiny", right, nameY + nameH * 0.5, statusCol, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
				end

				local desc = done and ach.unlocked_description or ach.description
				local percent = (ach.percent or 0) .. "% of players"
				local descY = nameY + nameH + S(3)
				surface.SetFont("ZC_MM_Tiny")
				local descW = maxW - surface.GetTextSize(percent) - S(10)
				draw.SimpleText(percent, "ZC_MM_Tiny", right, descY, color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
				local line, rest = desc, ""
				if surface.GetTextSize(desc) > descW then
					line = ""
					for word in string.gmatch(desc, "%S+") do
						local trial = line == "" and word or (line .. " " .. word)
						if line ~= "" and surface.GetTextSize(trial) > descW then break end
						line = trial
					end
					rest = string.Trim(string.sub(desc, #line + 1))
				end
				line, rest = clip(line, descW), clip(rest, descW)
				draw.SimpleText(line, "ZC_MM_Tiny", textX, descY, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
				if rest ~= "" then
					draw.SimpleText(rest, "ZC_MM_Tiny", textX, descY + tinyH, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
				end

				local barY = h - S(8)
				surface.SetDrawColor(0, 0, 0, 180)
				surface.DrawRect(textX, barY, maxW, S(3))
				surface.SetDrawColor(done and CRT_R or FRAME_R, done and CRT_G or FRAME_G, done and CRT_B or FRAME_B, done and 230 or 170)
				surface.DrawRect(textX, barY, maxW * frac, S(3))
			end
			rows[#rows + 1] = row
		end

		Apply(false)
		bar:SetScroll(pos)
	end

	parent:Refresh()
end

local time_wait = 0
function hg.achievements.LoadAchievements()
	if time_wait > CurTime() then return end
	time_wait = CurTime() + 2
	net.Start("req_ach")
	net.SendToServer()
end

net.Receive("req_ach", function()
	hg.achievements.achievements_data.created_achevements = net.ReadTable()
	local ply = LocalPlayer()
	hg.achievements.achievements_data.player_achievements[IsValid(ply) and ply:SteamID() or ""] = net.ReadTable()
	hg.achievements.Loaded = true
	local panel = hg.achievements.MenuPanel
	if IsValid(panel) and panel.Refresh then panel:Refresh() end
end)

hg.achievements.NewAchievements = hg.achievements.NewAchievements or {}
local AchTable = hg.achievements.NewAchievements
net.Receive("hg_NewAchievement", function()
	table.insert(AchTable, 1, {time = CurTime() + 7.5, name = net.ReadString(), img = net.ReadString()})
	surface.PlaySound("homigrad/vgui/achievement_earned.wav")
end)

hook.Add("HUDPaint", "hg_NewAchievement", function()
	local i = 1
	while i <= #AchTable do
		local ach = AchTable[i]
		if not ach or ach.time <= CurTime() then
			table.remove(AchTable, i)
		else
			ach.Lerp = Lerp(FrameTime() * 8, ach.Lerp or 0, math.Clamp(ach.time - CurTime(), 0, 1))
			local name = ach.name or ""
			surface.SetFont("ZC_MM_Header")
			local nameW = surface.GetTextSize(name)
			surface.SetFont("ZC_MM_Tiny")
			local label = ach.label or "ACHIEVEMENT"
			local labelW = surface.GetTextSize(label)
			local pad, icon = S(10), S(40)
			local w, h = pad + icon + pad + math.max(nameW, labelW) + pad, S(56)
			local x = S(16)
			local y = ScrH() - S(16) - (h + S(8)) * i + (1 - ach.Lerp) * (h + S(24))

			surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 235)
			surface.DrawRect(x, y, w, h)
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 220)
			surface.DrawOutlinedRect(x, y, w, h, 1)
			surface.DrawRect(x, y, 3, h)

			local mat = ach.badge or AchMaterial(ach.img)
			if mat then
				surface.SetDrawColor(255, 255, 255)
				surface.SetMaterial(mat)
				if ach.badge then render.PushFilterMag(TEXFILTER.POINT) end
				surface.DrawTexturedRect(x + pad, y + (h - icon) * 0.5, icon, icon)
				if ach.badge then render.PopFilterMag() end
			end
			local tx = x + pad + icon + pad
			draw.SimpleText(label, "ZC_MM_Tiny", tx, y + S(8), color_live, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(name, "ZC_MM_Header", tx, y + S(26), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			i = i + 1
		end
	end
end)

hook.Add("OnScreenSizeChanged", "ZC_Achievements_Fonts", function()
	CreateFonts()
	local panel = hg.achievements.MenuPanel
	if IsValid(panel) and panel.Refresh then panel:Refresh() end
end)
