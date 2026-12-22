if not CLIENT then return end

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle = Color(168, 172, 170)
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_text = Color(236, 238, 236)
local color_live = Color(CRT_R, CRT_G, CRT_B)
local color_danger = Color(225, 35, 35)
local color_gold = Color(220, 175, 55)

local BEZEL = 3
local SND_CLICK = "shitty/tap_depress.wav"
local SND_RELEASE = "shitty/tap_release.wav"
local SND_HOVER = "shitty/tap-resonant.wav"
local hiddenWeapons = {weapon_hands_sh = true, weapon_zombclaws = true}

local menu

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function CreateFonts()
	surface.CreateFont("ZC_ST_Header", {font = "Bahnschrift", size = math.max(14, S(18)), weight = 700, antialias = true, extended = true})
	surface.CreateFont("ZC_ST_Item", {font = "Bahnschrift", size = math.max(13, S(17)), weight = 600, antialias = true, extended = true})
	surface.CreateFont("ZC_ST_Tiny", {font = "Bahnschrift", size = math.max(11, S(13)), weight = 500, antialias = true, extended = true})
end
CreateFonts()
hook.Add("OnScreenSizeChanged", "ZC_Strip_Fonts", CreateFonts)

local function ClickSound(path)
	local ply = LocalPlayer()
	if IsValid(ply) then ply:EmitSound(path, 75, 100, 0.09) else surface.PlaySound(path) end
end

local function DrawCRTCorners(x, y, w, h, len, a)
	surface.SetDrawColor(CRT_R, CRT_G, CRT_B, a)
	surface.DrawRect(x, y, len, 2)
	surface.DrawRect(x, y, 2, len)
	surface.DrawRect(x + w - len, y, len, 2)
	surface.DrawRect(x + w - 2, y, 2, len)
	surface.DrawRect(x, y + h - 2, len, 2)
	surface.DrawRect(x, y + h - len, 2, len)
	surface.DrawRect(x + w - len, y + h - 2, len, 2)
	surface.DrawRect(x + w - 2, y + h - len, 2, len)
end

local function DrawCRTFrame(x, y, w, h, selected)
	surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 230)
	surface.DrawRect(x, y, w, h)
	local ix, iy, iw, ih = x + BEZEL, y + BEZEL, w - BEZEL * 2, h - BEZEL * 2
	surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, selected and 200 or 150)
	surface.DrawOutlinedRect(ix, iy, iw, ih, 1)
	DrawCRTCorners(ix, iy, iw, ih, 10, selected and 230 or 150)
	surface.SetDrawColor(20, 22, 21, 210)
	surface.DrawRect(ix + 1, iy + 1, iw - 2, ih - 2)
end

local function DrawHeaderStrip(x, y, w, h, title)
	surface.SetDrawColor(32, 34, 33, 210)
	surface.DrawRect(x, y, w, h)
	surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
	surface.DrawRect(x, y, w, h)
	draw.SimpleText(title, "ZC_ST_Header", x + w * 0.5, y + h * 0.5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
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
		draw.SimpleText(self.Label, "ZC_ST_Item", w * 0.5, h * 0.5, hover and color_text or (ac or color_idle), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	btn.OnCursorEntered = function() ClickSound(SND_HOVER) end
	btn.DoClick = function() ClickSound(SND_CLICK) end
	return btn
end

local function PaintEntry(self, w, h, placeholder)
	surface.SetDrawColor(color_bezel)
	surface.DrawRect(0, 0, w, h)
	surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, self:IsEditing() and 200 or 120)
	surface.DrawOutlinedRect(0, 0, w, h, 1)
	self:DrawTextEntryText(color_text, Color(CRT_R, CRT_G, CRT_B, 80), color_text)
	if self:GetText() == "" then
		draw.SimpleText(placeholder, "ZC_ST_Item", S(8), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
end

local function NiceName(text)
	text = tostring(text or "")
	local phrase = language.GetPhrase(text)
	if phrase and phrase ~= "" and phrase ~= text then return phrase end
	return text
end

local function SendStrip(target, op, a, b)
	if not IsValid(target) then return end
	net.Start("hg_staff_strip")
		net.WriteEntity(target)
		net.WriteUInt(op, 3)
		if a then net.WriteString(a) end
		if b then net.WriteString(b) end
	net.SendToServer()
end

local function CollectItems(ply)
	local items = {}
	local inv = ply:GetNetVar("Inventory") or {}

	for class, _ in pairs(inv.Weapons or {}) do
		if not hiddenWeapons[class] then
			local wep = weapons.Get(class)
			items[#items + 1] = {tab = "Weapons", key = class, kind = "Weapon", label = NiceName(wep and wep.PrintName or class)}
		end
	end

	for id, amt in pairs(inv.Ammo or {}) do
		amt = tonumber(amt) or 0
		if amt > 0 then
			local name = game.GetAmmoName(tonumber(id) or id) or tostring(id)
			items[#items + 1] = {tab = "Ammo", key = tostring(id), kind = "Ammo", label = NiceName(name) .. "  x" .. amt}
		end
	end

	for place, name in pairs(ply:GetNetVar("Armor") or {}) do
		if isstring(name) and name ~= "" then
			local shown = hg.armorNames and hg.armorNames[name] or name
			items[#items + 1] = {tab = "Armor", key = tostring(place), kind = "Armor", label = NiceName(shown)}
		end
	end

	for i, att in pairs(inv.Attachments or {}) do
		local name = isstring(att) and att or (istable(att) and (att[1] or att.name))
		if name and name ~= "" then
			local shown = hg.attachmentslaunguage and hg.attachmentslaunguage[name] or name
			items[#items + 1] = {tab = "Attachments", key = tostring(i), kind = "Attachment", label = NiceName(shown)}
		end
	end

	table.sort(items, function(a, b)
		if a.kind == b.kind then return a.label < b.label end
		return a.kind < b.kind
	end)
	return items
end

local function PlayerLabel(ply)
	if not IsValid(ply) then return "Player:  nobody", "" end
	return "Player:  " .. ply:Nick(), ply:SteamID()
end

function hg.OpenStripMenu(target)
	if IsValid(menu) then menu:Remove() end
	if not IsValid(target) or not target:IsPlayer() then return end

	local inset = BEZEL + S(4)
	local headerH = S(32)
	local frame = vgui.Create("ZFrame")
	menu = frame
	frame.Target = target
	frame.Picking = false
	frame:SetSize(math.Clamp(S(760), 640, math.min(900, ScrW() - S(40))), math.Clamp(S(620), 460, math.min(700, ScrH() - S(40))))
	frame:Center()
	frame:SetTitle("")
	frame:SetDraggable(true)
	frame:ShowCloseButton(false)
	frame:SetBorder(false)
	frame:SetColorBG(Color(8, 11, 10, 200))
	frame:MakePopup()
	frame:DockPadding(inset, inset, inset, inset)
	if IsValid(frame.lblTitle) then frame.lblTitle:SetVisible(false) end
	for _, key in ipairs({"btnClose", "btnMaxim", "btnMinim"}) do
		if IsValid(frame[key]) then frame[key]:SetVisible(false) end
	end
	frame.Paint = function(self, w, h)
		draw.RoundedBox(0, 0, 0, w, h, self.ColorBG)
		if hg.DrawBlur then hg.DrawBlur(self, 4) end
		DrawCRTFrame(0, 0, w, h, true)
	end
	frame.OnRemove = function()
		if menu == frame then menu = nil end
	end

	local header = vgui.Create("DPanel", frame)
	header:Dock(TOP)
	header:SetTall(headerH)
	header:DockMargin(0, 0, 0, S(8))
	header:SetPaintBackground(false)
	header.Paint = function(_, w, h) DrawHeaderStrip(0, 0, w, h, "STRIP") end

	local close = vgui.Create("DButton", header)
	close:SetSize(headerH, headerH)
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

	local playerBtn = vgui.Create("DButton", frame)
	playerBtn:Dock(TOP)
	playerBtn:SetTall(S(36))
	playerBtn:DockMargin(0, 0, 0, S(6))
	playerBtn:SetText("")
	playerBtn.Paint = function(self, w, h)
		local hover = self:IsHovered() or frame.Picking
		surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 230)
		surface.DrawRect(0, 0, w, h)
		if hover then
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 28)
			surface.DrawRect(1, 1, w - 2, h - 2)
		end
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, hover and 210 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		local name, sid = PlayerLabel(frame.Target)
		surface.SetFont("ZC_ST_Tiny")
		local sidW = surface.GetTextSize(sid) + S(24)
		surface.SetFont("ZC_ST_Item")
		local shown = name
		while shown ~= "" and surface.GetTextSize(shown) > w - sidW do
			shown = string.sub(shown, 1, -2)
		end
		if shown ~= name then shown = string.sub(shown, 1, math.max(#shown - 2, 1)) .. "..." end
		draw.SimpleText(shown, "ZC_ST_Item", S(10), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(sid, "ZC_ST_Tiny", w - S(10), h * 0.5, color_gold, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
	end
	playerBtn.OnCursorEntered = function() ClickSound(SND_HOVER) end

	local search = vgui.Create("DTextEntry", frame)
	search:Dock(TOP)
	search:SetTall(0)
	search:DockMargin(0, 0, 0, 0)
	search:SetFont("ZC_ST_Item")
	search:SetVisible(false)
	search:SetUpdateOnType(true)
	search.Paint = function(self, w, h) PaintEntry(self, w, h, "Search name or SteamID...") end

	local function AskBulk(text, op)
		Derma_Query(text, "Are you sure?", "Yes", function()
			SendStrip(frame.Target, op)
		end, "No")
	end

	local bulk = vgui.Create("DPanel", frame)
	bulk:Dock(BOTTOM)
	bulk:SetTall(S(34))
	bulk:SetPaintBackground(false)
	local fistsBtn = CRTButton(bulk, "FISTS ONLY", color_gold)
	local allBtn = CRTButton(bulk, "STRIP ALL", color_danger)
	fistsBtn.DoClick = function()
		ClickSound(SND_CLICK)
		AskBulk("The player will be stripped down to only their fists.", 3)
	end
	allBtn.DoClick = function()
		ClickSound(SND_CLICK)
		AskBulk("All weapons, including fists will be stripped.", 4)
	end
	bulk.PerformLayout = function(self, w, h)
		local gap = S(6)
		local half = math.floor((w - gap) / 2)
		fistsBtn:SetPos(0, 0)
		fistsBtn:SetSize(half, h)
		allBtn:SetPos(half + gap, 0)
		allBtn:SetSize(w - half - gap, h)
	end

	local canGive = zb and zb.HasAccess and zb.HasAccess(LocalPlayer(), "give weapon")
	local giveBar
	if canGive then
		giveBar = vgui.Create("DPanel", frame)
		giveBar:Dock(BOTTOM)
		giveBar:SetTall(S(32))
		giveBar:DockMargin(0, 0, 0, S(6))
		giveBar:SetPaintBackground(false)

		local giveBtn = CRTButton(giveBar, "GIVE", color_live)
		giveBtn:Dock(RIGHT)
		giveBtn:SetWide(S(110))
		giveBtn:DockMargin(S(6), 0, 0, 0)

		local giveEntry = vgui.Create("DTextEntry", giveBar)
		giveEntry:Dock(FILL)
		giveEntry:SetFont("ZC_ST_Item")
		giveEntry:SetUpdateOnType(true)
		giveEntry.Paint = function(self, w, h) PaintEntry(self, w, h, "weapon, armor, attachment or ammo...") end
		local function DoGive()
			local text = string.Trim(giveEntry:GetText() or "")
			if text == "" or not IsValid(frame.Target) then return end
			ClickSound(SND_CLICK)
			SendStrip(frame.Target, 2, text)
			giveEntry:SetText("")
		end
		giveBtn.DoClick = DoGive
		giveEntry.OnEnter = DoGive
	end

	local scroll = vgui.Create("DScrollPanel", frame)
	scroll:Dock(FILL)
	scroll:DockMargin(0, 0, 0, S(6))
	StyleScroll(scroll)

	local function SetPicking(open)
		frame.Picking = open
		search:SetVisible(open)
		search:SetTall(open and S(28) or 0)
		search:DockMargin(0, 0, 0, open and S(6) or 0)
		if open then
			search:RequestFocus()
		else
			search:SetText("")
		end
		frame:InvalidateLayout(true)
		frame:Refresh()
	end

	playerBtn.DoClick = function()
		ClickSound(SND_CLICK)
		SetPicking(not frame.Picking)
	end
	search.OnValueChange = function()
		if frame.Picking then frame:Refresh() end
	end

	function frame:Refresh()
		if not IsValid(self) then return end
		scroll:Clear()
		if not IsValid(self.Target) then return end

		if self.Picking then
			local query = string.lower(string.Trim(search:GetText() or ""))
			local players = player.GetAll()
			table.sort(players, function(a, b) return a:Nick() < b:Nick() end)
			local shown = 0
			for _, ply in ipairs(players) do
				local blob = string.lower(ply:Nick() .. " " .. ply:SteamID() .. " " .. (ply:SteamID64() or ""))
				if query ~= "" and not string.find(blob, query, 1, true) then continue end
				shown = shown + 1
				local row = vgui.Create("DButton", scroll)
				row:Dock(TOP)
				row:SetTall(S(36))
				row:DockMargin(0, 0, 0, S(4))
				row:SetText("")
				row.Paint = function(selfRow, w, h)
					local selected = ply == frame.Target
					local hover = selfRow:IsHovered()
					surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 200)
					surface.DrawRect(0, 0, w, h)
					if hover or selected then
						surface.SetDrawColor(CRT_R, CRT_G, CRT_B, selected and 36 or 18)
						surface.DrawRect(1, 1, w - 2, h - 2)
					end
					surface.SetDrawColor(selected and CRT_R or FRAME_R, selected and CRT_G or FRAME_G, selected and CRT_B or FRAME_B, hover and 200 or 120)
					surface.DrawOutlinedRect(0, 0, w, h, 1)
					draw.SimpleText(ply:Nick(), "ZC_ST_Item", S(10), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
					draw.SimpleText(ply:SteamID(), "ZC_ST_Tiny", w - S(10), h * 0.5, color_idle, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
				end
				row.OnCursorEntered = function() ClickSound(SND_HOVER) end
				row.DoClick = function()
					ClickSound(SND_CLICK)
					frame.Target = ply
					SetPicking(false)
				end
			end
			if shown == 0 then
				local empty = vgui.Create("DLabel", scroll)
				empty:Dock(TOP)
				empty:SetTall(S(28))
				empty:SetFont("ZC_ST_Item")
				empty:SetTextColor(color_idle_dim)
				empty:SetText("No players match.")
			end
			return
		end

		local items = CollectItems(self.Target)
		if #items == 0 then
			local empty = vgui.Create("DLabel", scroll)
			empty:Dock(TOP)
			empty:SetTall(S(28))
			empty:SetFont("ZC_ST_Item")
			empty:SetTextColor(color_idle_dim)
			empty:SetText("Inventory is empty.")
			return
		end

		for _, item in ipairs(items) do
			local row = vgui.Create("DPanel", scroll)
			row:Dock(TOP)
			row:SetTall(S(36))
			row:DockMargin(0, 0, 0, S(4))
			row:SetPaintBackground(false)
			row.Paint = function(_, w, h)
				surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 200)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 130)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				draw.SimpleText(item.label, "ZC_ST_Item", S(10), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end

			local kind = vgui.Create("DLabel", row)
			kind:SetFont("ZC_ST_Tiny")
			kind:SetTextColor(color_idle)
			kind:SetText(item.kind)
			kind:SizeToContents()

			local remove = CRTButton(row, "REMOVE", color_danger)
			remove:Dock(RIGHT)
			remove:SetWide(S(110))
			remove:DockMargin(S(6), S(4), S(4), S(4))
			remove.DoClick = function()
				ClickSound(SND_CLICK)
				SendStrip(frame.Target, 1, item.tab, item.key)
			end
			row.PerformLayout = function(selfRow, w, h)
				kind:SetPos(w - S(110) - S(16) - kind:GetWide(), (h - kind:GetTall()) * 0.5)
			end
		end
	end

	frame:Refresh()
end

hook.Add("OnNetVarSet", "ZC_StripMenu", function(index, key)
	if not IsValid(menu) or menu.Picking or not IsValid(menu.Target) then return end
	if menu.Target:EntIndex() ~= index then return end
	if key ~= "Inventory" and key ~= "Armor" then return end
	timer.Simple(0, function()
		if IsValid(menu) then menu:Refresh() end
	end)
end)
