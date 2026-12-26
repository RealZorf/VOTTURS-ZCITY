--
hg.PointShop = hg.PointShop or {}

local blur = Material("pp/blurscreen")
local hg_potatopc
function hg.DrawBlur(panel, amount, passes, alpha)
	if is3d2d then return end
	amount = amount or 5
	hg_potatopc = hg_potatopc or hg.ConVars.potatopc

	if(hg_potatopc:GetBool())then
		surface.SetDrawColor(0, 0, 0, alpha or (amount * 20))
		surface.DrawRect(0, 0, panel:GetWide(), panel:GetTall())
	else
		surface.SetMaterial(blur)
		surface.SetDrawColor(0, 0, 0, alpha or 125)
		surface.DrawRect(0, 0, panel:GetWide(), panel:GetTall())

		local x, y = panel:LocalToScreen(0, 0)

		for i = -(passes or 0.2), 1, 0.2 do
			blur:SetFloat("$blur", i * amount)
			blur:Recompute()

			render.UpdateScreenEffectTexture()
			surface.DrawTexturedRect(x * -1, y * -1, ScrW(), ScrH())
		end
	end
end

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_panel = Color(20, 22, 21)
local color_text = Color(236, 238, 236)
local color_gold = Color(220, 175, 55)
local BEZEL = 3
local INSET = BEZEL + 4
local SND_CLICK = "shitty/tap_depress.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function ClickSound(path)
	local ply = LocalPlayer()
	if IsValid(ply) then ply:EmitSound(path, 75, 100, 0.09) else surface.PlaySound(path) end
end

local function Fit(text, font, maxW)
	surface.SetFont(font)
	if surface.GetTextSize(text) <= maxW then return text end
	while text ~= "" and surface.GetTextSize(text .. "...") > maxW do
		text = string.sub(text, 1, -2)
	end
	return text .. "..."
end

function hg.OpenPointshop(parent)
	if not IsValid(parent) then return end
	parent:Clear()
	hg.PointShop.LastNotice = nil

	local forSale = {}
	for _, item in pairs(hg.PointShop.Items) do
		if item.PRICE then forSale[#forSale + 1] = item end
	end
	table.sort(forSale, function(a, b) return a.PRICE < b.PRICE end)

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
		draw.SimpleText("POINTSHOP", "ZC_MM_Header", S(12), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local points = vgui.Create("DLabel", header)
	points:Dock(RIGHT)
	points:SetWide(S(140))
	points:DockMargin(0, 0, S(12), 0)
	points:SetFont("ZC_MM_Header")
	points:SetTextColor(color_text)
	points:SetContentAlignment(6)
	points:SetText("... points")

	local hint = vgui.Create("DPanel", parent)
	hint:Dock(TOP)
	hint:SetTall(S(22))
	hint:DockMargin(INSET + S(12), S(6), INSET, 0)
	hint:SetPaintBackground(false)
	hint.Paint = function(_, _, h)
		local notice = hg.PointShop.LastNotice
		draw.SimpleText(notice or "Buy an item here to wear it in Appearance.", "ZC_MM_Tiny", 0, h * 0.5, notice and color_text or color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local body = vgui.Create("DPanel", parent)
	body:Dock(FILL)
	body:DockMargin(INSET, S(8), INSET, INSET)
	body:SetPaintBackground(false)

	local model = vgui.Create("DPanel", body)
	model:Dock(LEFT)
	model:SetWide(math.max(S(200), math.floor(parent:GetWide() * 0.36)))
	model.Paint = function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 160)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
	end

	local preview
	local function ShowItem(item)
		if IsValid(preview) then preview:Remove() end
		if not item or not hg.Appearance or not hg.Appearance.CreatePreview then return end

		local look = {
			AModel = item.MODEL or "Male 01",
			AClothes = {main = "normal"},
			AName = "Shop",
			AColor = Color(90, 90, 90),
			AAttachments = {"none", "none", "none"},
			AFacemap = "Default",
			ABodygroups = {sheet = item.BODYGROUP},
		}
		if item.HANDS then look.ABodygroups.HANDS = item.HANDS end
		hg.Appearance.NormalizeAppearance(look)

		preview = hg.Appearance.CreatePreview(model, look, {
			pos = Vector(36, 30, 40),
			look = Vector(0, 0, 46),
			fov = 39,
			angle = 40,
		})
		preview:Dock(FILL)
		preview:DockMargin(S(8), S(8), S(8), S(8))
	end

	local list = vgui.Create("DScrollPanel", body)
	list:Dock(FILL)
	list:DockMargin(S(8), 0, 0, 0)
	local bar = list:GetVBar()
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

	local rows = {}
	local function ApplyData(data)
		if not IsValid(parent) then return end
		points:SetText((tonumber(data and data.points) or 0) .. " points")
		for i = 1, #rows do
			local buy = rows[i].Buy
			if not IsValid(buy) then continue end
			buy.Owned = LocalPlayer():PS_HasItem(rows[i].Item.ID)
			buy.Waiting = false
			buy:SetEnabled(not buy.Owned)
		end
	end

	for _, item in ipairs(forSale) do
		local row = vgui.Create("DButton", list)
		row:Dock(TOP)
		row:SetTall(S(72))
		row:DockMargin(0, 0, S(8), S(6))
		row:SetText("")
		row.Item = item
		row.OnCursorEntered = function() ClickSound(SND_HOVER) end
		function row:Paint(w, h)
			local buy = self.Buy
			local hover = self:IsHovered() or (IsValid(buy) and buy:IsHovered())
			local textW = w - S(108)
			surface.SetDrawColor(32, 34, 33, hover and 210 or 160)
			surface.DrawRect(0, 0, w, h)
			surface.SetDrawColor(self.Selected and CRT_R or FRAME_R, self.Selected and CRT_G or FRAME_G, self.Selected and CRT_B or FRAME_B, self.Selected and 180 or 70)
			surface.DrawOutlinedRect(0, 0, w, h, 1)
			if self.Selected then
				surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 200)
				surface.DrawRect(0, 0, 3, h)
			end
			draw.SimpleText(Fit(item.NAME, "ZC_MM_Header", textW), "ZC_MM_Header", S(16), S(8), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(item.PRICE .. " points", "ZC_MM_Tiny", S(16), S(30), color_gold, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(Fit(item.DESC or "", "ZC_MM_Tiny", textW), "ZC_MM_Tiny", S(16), S(48), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end
		function row:DoClick()
			ClickSound(SND_CLICK)
			for i = 1, #rows do rows[i].Selected = rows[i] == self end
			ShowItem(item)
		end

		local buy = vgui.Create("DButton", row)
		buy:Dock(RIGHT)
		buy:SetWide(S(72))
		buy:DockMargin(S(8), S(18), S(12), S(18))
		buy:SetText("")
		buy:SetEnabled(false)
		buy.OnCursorEntered = function() ClickSound(SND_HOVER) end
		function buy:Paint(w, h)
			local hover = self:IsHovered()
			surface.SetDrawColor(color_bezel)
			surface.DrawRect(0, 0, w, h)
			if self.Owned then
				surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 40)
				surface.DrawRect(1, 1, w - 2, h - 2)
			end
			surface.SetDrawColor(self.Owned and CRT_R or (hover and CRT_R or FRAME_R), self.Owned and CRT_G or (hover and CRT_G or FRAME_G), self.Owned and CRT_B or (hover and CRT_B or FRAME_B), (self.Owned or hover) and 210 or 140)
			surface.DrawOutlinedRect(0, 0, w, h, 1)
			local label = self.Waiting and "..." or (self.Owned and "OWNED" or "BUY")
			draw.SimpleText(label, "ZC_MM_Tiny", w * 0.5, h * 0.5, (self.Owned or hover) and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		function buy:DoClick()
			if self.Owned or self.Waiting then return end
			ClickSound(SND_CLICK)
			self.Waiting = true
			self:SetEnabled(false)
			hg.PointShop:SendNET("BuyItem", {item.ID}, ApplyData)
		end

		row.Buy = buy
		rows[#rows + 1] = row
		row.Selected = #rows == 1
	end

	if forSale[1] then ShowItem(forSale[1]) end
	hg.PointShop:SendNET("SendPointShopVars", nil, ApplyData)
end
