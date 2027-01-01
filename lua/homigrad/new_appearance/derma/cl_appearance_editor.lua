hg.Appearance = hg.Appearance or {}
local APmodule = hg.Appearance

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local TRAITOR_R, TRAITOR_G, TRAITOR_B = 225, 35, 35
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_panel = Color(20, 22, 21)
local color_text = Color(236, 238, 236)
local color_gold = Color(220, 175, 55)
local color_danger = Color(TRAITOR_R, TRAITOR_G, TRAITOR_B)
local color_live = Color(CRT_R, CRT_G, CRT_B)
local color_select = Color(CRT_R, CRT_G, CRT_B, 80)
local BEZEL = 3
local INSET = BEZEL + 4
local SND_CLICK = "shitty/tap_depress.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local lockMat = Material("icon16/lock.png", "smooth")

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function ClickSound(path)
	local ply = LocalPlayer()
	if IsValid(ply) then ply:EmitSound(path, 75, 100, 0.09) else surface.PlaySound(path) end
end

local function Notify(text, bad)
	if bad then surface.PlaySound("buttons/button10.wav") end
	notification.AddLegacy(text, bad and NOTIFY_ERROR or NOTIFY_GENERIC, 4)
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

local function PaintChrome(w, h, on, hover, danger)
	local fill = (on or hover) and 48 or 28
	surface.SetDrawColor(fill, fill + 2, fill, 230)
	surface.DrawRect(0, 0, w, h)
	if danger then
		surface.SetDrawColor(TRAITOR_R, TRAITOR_G, TRAITOR_B, (on or hover) and 28 or 12)
		surface.DrawRect(1, 1, w - 2, h - 2)
		surface.SetDrawColor(TRAITOR_R, TRAITOR_G, TRAITOR_B, (on or hover) and 200 or 120)
	else
		if on or hover then
			surface.SetDrawColor(255, 255, 255, on and 16 or 10)
			surface.DrawRect(1, 1, w - 2, h - 2)
		end
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, (on or hover) and 160 or 90)
	end
	surface.DrawOutlinedRect(0, 0, w, h, 1)
end

-- The entry sits in a box with a margin, so the placeholder and the typed text have the same padding.
local function MakeEntry(parent, placeholder)
	local box = vgui.Create("DPanel", parent)
	box:Dock(FILL)
	local entry = vgui.Create("DTextEntry", box)
	entry:Dock(FILL)
	entry:DockMargin(S(8), 0, S(8), 0)
	entry:SetFont("ZC_MM_Tiny")
	entry:SetUpdateOnType(true)

	function box:Paint(w, h)
		local focus = entry:HasFocus()
		surface.SetDrawColor(color_bezel)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(focus and CRT_R or FRAME_R, focus and CRT_G or FRAME_G, focus and CRT_B or FRAME_B, focus and 200 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
	end

	function entry:Paint()
		local empty = self:GetText() == "" and not self:HasFocus()
		if empty then self:SetText(placeholder) end
		self:DrawTextEntryText(empty and color_idle_dim or color_text, color_select, color_text)
		if empty then self:SetText("") end
	end

	return entry, box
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

local function MakeButton(parent, label, onClick, danger)
	local btn = vgui.Create("DButton", parent)
	btn:SetText("")
	surface.SetFont("ZC_MM_Tiny")
	btn.Wide = surface.GetTextSize(label) + S(28)
	btn:SetWide(btn.Wide)
	btn.DoClick = function()
		ClickSound(SND_CLICK)
		onClick()
	end
	btn.OnCursorEntered = function() ClickSound(SND_HOVER) end
	btn.Paint = function(panel, w, h)
		local on = panel.IsOn and panel.IsOn()
		local hover = panel:IsHovered()
		PaintChrome(w, h, on, hover, danger)
		draw.SimpleText(label, "ZC_MM_Tiny", w * 0.5, h * 0.5, (on or hover) and color_text or danger and color_danger or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	return btn
end

local function MakeSlider(parent, x)
	local slider = vgui.Create("DSlider", parent)
	slider:SetTall(S(16))
	slider:SetLockY(0.5)
	slider:SetTrapInside(true)
	slider:SetSlideX(x)
	slider.Knob:SetSize(math.max(8, S(10)), math.max(8, S(10)))
	slider.Knob.Paint = function(_, w, h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 240)
		surface.DrawRect(0, 0, w, h)
	end
	slider.Paint = function(panel, w, h)
		local y = math.floor((h - 3) * 0.5)
		surface.SetDrawColor(0, 0, 0, 210)
		surface.DrawRect(0, y, w, 3)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 230)
		surface.DrawRect(0, y, w * panel:GetSlideX(), 3)
	end
	return slider
end

local function ShowButton(btn, show)
	btn:SetVisible(show)
	btn:SetWide(show and btn.Wide or 0)
	btn:DockMargin(show and S(6) or 0, 0, 0, 0)
end

local function LayoutButtons(self, w, h)
	if w < 20 then return end
	local gap, rowH = S(6), S(30)
	local rows, row = {}
	for _, btn in ipairs(self.Buttons) do
		if not btn:IsVisible() then continue end
		if not row or row.used + gap + btn.Wide > w then
			row = {used = -gap}
			rows[#rows + 1] = row
		end
		row[#row + 1] = btn
		row.used = row.used + gap + btn.Wide
	end

	for r, line in ipairs(rows) do
		local x, extra = 0, math.max(w - line.used, 0)
		for i, btn in ipairs(line) do
			btn:SetPos(x, (r - 1) * (rowH + gap))
			btn:SetSize(btn.Wide + math.floor(extra / #line) + (i <= extra % #line and 1 or 0), rowH)
			x = x + btn:GetWide() + gap
		end
	end

	local tall = #rows * (rowH + gap) - gap
	if h ~= tall then self:SetTall(tall) end
end

local function Same(a, b)
	if not istable(a) or not istable(b) then return a == b end
	for k, v in pairs(a) do
		if not Same(v, b[k]) then return false end
	end
	for k in pairs(b) do
		if a[k] == nil then return false end
	end
	return true
end

-- What the previews look like, one line for every button in the menu. Changing one doesn't touch the others.
--   pos = where the camera is, look = the point it looks at: Vector(distance in front, sideways, height)
--   fov = zoom, smaller is closer
--   angle = how far the model is turned, without it the model spins
--   standing = true, uses the other leg pose
local cams = {
	-- tabs
	["MODEL"]         = {pos = Vector(29, 5, 60),  look = Vector(0, 2, 65),   fov = 36, angle = 0},
	["FACE"]          = {pos = Vector(29, 5, 60),  look = Vector(0, 2, 65),   fov = 36, angle = 0},
	["TOP"]           = {pos = Vector(50, 5, 42),  look = Vector(0, 2, 47),   fov = 36, angle = 0},
	["PANTS"]         = {pos = Vector(45, 45, 15), look = Vector(7, 2, 19),   fov = 36, angle = 0},
	["BOOTS"]         = {pos = Vector(25, 6, 15),  look = Vector(0, 0, 0),    fov = 36, angle = 0, standing = true},
	["GLOVES"]        = {pos = Vector(14, 12, 27), look = Vector(0, -5, 37),  fov = 54, angle = 104},
	["EXTRAS"]        = {pos = Vector(29, 5, 60),  look = Vector(0, 2, 65),   fov = 36, angle = 0},
	["SAVED OUTFITS"] = {pos = Vector(125, 10, 50),  look = Vector(0, 0, 35),   fov = 36, angle = 0},

	-- the OPTIONS button in those tabs
	["TOP OPTIONS"]   = {pos = Vector(50, 5, 42),  look = Vector(0, 2, 47),   fov = 36, angle = 0},
	["PANTS OPTIONS"] = {pos = Vector(45, 45, 15), look = Vector(7, 2, 19),   fov = 36, angle = 0},
	["BOOTS OPTIONS"] = {pos = Vector(25, 6, 15),  look = Vector(0, 1, 0),    fov = 36, angle = 0, standing = true},

	-- buttons under the player model
	["OUTFITS"]       = {pos = Vector(45, 0, 38),  look = Vector(0, 0, 30),   fov = 54, angle = 0},
	["FACES MALE"]    = {pos = Vector(29, 5, 60),  look = Vector(0, 2, 65),   fov = 36, angle = 0},
	["FACES FEMALE"]  = {pos = Vector(29, 5, 60),  look = Vector(0, 2, 65),   fov = 36, angle = 0},

	-- tabs that show only the item: 0, 0, 0 is its middle and 1 is as far as the item is big
	["HAT"]           = {pos = Vector(1.5, 1, 0), look = Vector(0, 0, 0), fov = 42},
	["MASK"]          = {pos = Vector(2, 0.7, 0.25), look = Vector(0, 0, 0), fov = 42},
	["BODY"]          = {pos = Vector(1.5, 0.7, 0.25), look = Vector(0, 0, 0), fov = 42},
}

local Categories = {
	{id = "color", label = "COLORS", hint = "The outfit color tints clothes and gear that take color."},
	{id = "model", label = "MODEL", hint = "Character body."},
	{id = "face", label = "FACE", hint = "Face texture."},
	{id = "jacket", label = "TOP", slot = "main", group = "sheet", hint = "Shirt, jacket, or coat."},
	{id = "pants", label = "PANTS", slot = "pants", group = "pants", hint = "Pants."},
	{id = "boots", label = "BOOTS", slot = "boots", group = "shoes", hint = "Boots."},
	{id = "gloves", label = "GLOVES", hint = "Hands and gloves."},
	{id = "hat", label = "HAT", acc = 1, placements = {head = true, ears = true}, hint = "Hats and ear wear."},
	{id = "mask", label = "MASK", acc = 2, placements = {face = true}, hint = "Face accessories."},
	{id = "body", label = "BODY", acc = 3, placements = {torso = true, spine = true}, hint = "Body accessories."},
	{id = "extras", label = "EXTRAS", hint = "Glasses and hair."},
	{id = "presets", label = "SAVED OUTFITS", hint = "Saved on this computer. Click one to load it."},
	-- opened by the buttons under the player model
	{id = "outfits", label = "OUTFITS", under = true, hint = "Try a full outfit."},
	{id = "faces", label = "FACES", under = true, hint = "Every face on every model."},
	{id = "parts", label = "BODYGROUPS", under = true, hint = "Adjust every body part."},
}
local CategoryById = {}
for i = 1, #Categories do CategoryById[Categories[i].id] = Categories[i] end

local handNotes = {
	["Bare Arms"] = "Bare forearms. Picked for you with the T-shirt.",
	["Robotic Hands"] = "The only hands that fit the Robotic Arm.",
	["Torn Gloves"] = "Worn over bare hands. Takes your other gloves off.",
}
local presetsDir = "zcity/appearances/presets/"
local lastCreated = 0

local function UnownedText(key, name)
	local item = APmodule.PointshopItem(key)
	if not item or APmodule.PlayerOwnsItem(LocalPlayer(), key) then return end
	if not item.PRICE then return item.ACHIEVEMENT and "Unowned. Unlock \"" .. item.ACHIEVEMENT .. "\" to wear it." or "Unowned." end
	if item.NAME and name and item.NAME ~= name then return "Unowned. Buy the " .. item.NAME .. " in the Pointshop." end
	return "Unowned. Buy it in the Pointshop."
end

function APmodule.CreatePreview(parent, tbl, cam)
	local mdl = APmodule.GetModelData(tbl.AModel).mdl
	local preview = vgui.Create("DModelPanel", parent)
	preview:SetModel(mdl)
	preview:SetFOV(cam.fov)
	preview:SetCamPos(cam.pos)
	preview:SetLookAt(cam.look)

	function preview:LayoutEntity(ent)
		if self.Dressed ~= ent then
			self.Dressed = ent
			if not cam.standing then ent:SetSequence(ent:LookupSequence("idle_suitcase")) end
			APmodule.DressEntity(ent, tbl)
		end
		ent:SetNWVector("PlayerColor", Vector(tbl.AColor.r / 255, tbl.AColor.g / 255, tbl.AColor.b / 255))
		ent:SetAngles(Angle(0, cam.angle or RealTime() * 10 % 360, 0))
	end

	function preview:Think()
		if not IsValid(self.Entity) then self:SetModel(mdl) end
	end

	return preview
end

local function GetItemBounds(model, bodygroups)
	APmodule.AccessoryBounds = APmodule.AccessoryBounds or {}
	local mdl = string.lower(model:GetModel())
	local known = APmodule.AccessoryBounds[mdl]
	if known then return known[1], known[2], known[3] end

	local mn, mx = model:GetRenderBounds()
	local meshes, bones = util.GetModelMeshes(mdl, 0, bodygroups)
	if meshes and #meshes > 0 then
		model:SetupBones()
		local matrices = {}
		for bone = 0, #bones do
			local matrix = model:GetBoneMatrix(bone)
			matrices[bone] = matrix and matrix * bones[bone].matrix
		end

		mn, mx = Vector(math.huge, math.huge, math.huge), Vector(-math.huge, -math.huge, -math.huge)
		for _, part in ipairs(meshes) do
			for _, vertex in ipairs(part.verticies) do
				local bone = vertex.weights and vertex.weights[1] and vertex.weights[1].bone
				local pos = matrices[bone or 0] and matrices[bone or 0] * vertex.pos or vertex.pos
				mn.x, mn.y, mn.z = math.min(mn.x, pos.x), math.min(mn.y, pos.y), math.min(mn.z, pos.z)
				mx.x, mx.y, mx.z = math.max(mx.x, pos.x), math.max(mx.y, pos.y), math.max(mx.z, pos.z)
			end
		end
	end

	local center, size = (mn + mx) * 0.5, math.max(mx.x - mn.x, mx.y - mn.y, mx.z - mn.z, 1)
	APmodule.AccessoryBounds[mdl] = {center, size}
	return center, size
end

local function DrawWorn(ent, worn)
	for _, id in ipairs(worn) do
		DrawAccesories(ent, ent, id, hg.Accessories[id], false, true)
	end
	for id, model in pairs(ent.modelAccess or {}) do
		if table.HasValue(worn, id) then continue end
		if IsValid(model) then model:Remove() end
		ent.modelAccess[id] = nil
	end
	ent:SetupBones()
end

local function GetBodygroupOptions(ent, strGroup, female)
	local options, default = {}
	for _, group in ipairs(IsValid(ent) and ent:GetBodyGroups() or {}) do
		if group.name ~= strGroup or not APmodule.Bodygroups[strGroup] then continue end
		for strName, data in pairs(APmodule.Bodygroups[strGroup][female and 2 or 1]) do
			if table.HasValue(group.submodels, data[1]) then options[#options + 1] = strName end
			if group.submodels[0] == data[1] then default = strName end
		end
	end
	table.sort(options, function(a, b)
		if a == "None" or b == "None" then return a == "None" and b ~= "None" end
		return a < b
	end)
	return options, default
end

local PANEL = {}

function PANEL:Paint(w, h)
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

function PANEL:PerformLayout(w, h)
	self.Left:SetWide(math.Clamp(math.floor(w * 0.36), S(200), S(460)))
	self.BaseClass.PerformLayout(self, w, h)
end

function PANEL:Think()
	if self.PendingCategory then
		local id = self.PendingCategory
		self.PendingCategory = nil
		self:SelectCategory(id)
	end
	if self.ScrollTo then
		-- the list needs a few frames until it is long enough
		local bar = self.Scroll:GetVBar()
		bar:SetScroll(self.ScrollTo)
		if bar:GetScroll() == self.ScrollTo or RealTime() > self.ScrollUntil then self.ScrollTo = nil end
	end
	if self.NextLook and RealTime() > self.NextLookAt then
		self:ShowLook(self.NextLook)
		self.NextLook = nil
	end
	if self.Look ~= self.AppearanceTable then
		local hovered = vgui.GetHoveredPanel()
		while IsValid(hovered) and not hovered.IsLookTile do
			hovered = hovered:GetParent()
		end
		if not IsValid(hovered) then self:ShowLook(self.AppearanceTable) end
	end
end

function PANEL:ShowLook(look)
	local mdl = APmodule.GetModelData(look.AModel).mdl
	if self.Viewer:GetModel() ~= mdl then self.Viewer:SetModel(mdl) end
	if self.Look ~= look then self.Viewer.Dressed = nil end
	self.Look = look
end

-- Puts the current outfit on the player model and its name in the name box
function PANEL:Refresh()
	local tbl = self.AppearanceTable
	APmodule.NormalizeAppearance(tbl)
	self.Viewer.Dressed = nil
	self:ShowLook(tbl)
	if self.NameEntry:GetText() ~= tbl.AName then self.NameEntry:SetText(tbl.AName) end
end

function PANEL:SetAppearance(tbl)
	APmodule.ClearUnownedItems(LocalPlayer(), tbl)
	self.AppearanceTable = tbl
	self:Refresh()
	self:FillCategory()
end

function PANEL:SelectCategory(id)
	if self.CategoryId == id then return end
	self.CategoryId = id
	self.LastList = nil
	self.ScrollTo = nil
	self.Fit = self.Fit and CategoryById[id].group ~= nil
	self.Tag = ""
	self:FillCategory()
	self.Search:SetText("")
	self.Search:OnValueChange("")
	self.Scroll:GetVBar():SetScroll(0)
end

function PANEL:ApplyFilter()
	local words = {}
	for word in string.gmatch(string.lower(self.Search:GetText() .. " " .. self.Tag), "[^%s_%-%.]+") do
		words[#words + 1] = word
	end
	for _, layout in ipairs(self.Layouts) do
		local any = false
		for _, tile in ipairs(layout:GetChildren()) do
			local ok = true
			for _, word in ipairs(words) do
				if not string.find(tile.SearchName, word, 1, true) then
					ok = false
					break
				end
			end
			tile:SetVisible(ok)
			if not ok and IsValid(tile.Preview) then tile.Preview:Remove() end
			any = any or ok
		end
		layout:SetVisible(any)
		if layout.Header then layout.Header:SetVisible(any) end
		layout:Layout()
	end
end

-- opts.equipped(look) tells if an outfit has this piece. Green is what you wear, white is what you picked but didn't apply.
function PANEL:AddTile(layout, opts, change)
	local main = self
	local icon = vgui.Create("DButton", layout)
	icon:SetText("")
	icon:SetSize(S(192), S(192))
	icon:SetCursor(opts.unowned and "arrow" or "hand")
	icon.IsLookTile = true
	icon.SearchName = string.lower(opts.search or opts.name)

	local cam = cams[opts.cam or CategoryById[self.CategoryId].label .. (self.Fit and " OPTIONS" or "")]
	local strip = S(18)
	local lastSeen, lastFrame, shownAt, label = 0, 0, 0

	function icon:Paint(w, h)
		if FrameNumber() - lastFrame > 1 then shownAt = RealTime() end
		lastFrame, lastSeen = FrameNumber(), RealTime()
		local hover = self:IsHovered()
		local shade = hover and 52 or 30
		surface.SetDrawColor(shade, shade + 2, shade, 230)
		surface.DrawRect(0, 0, w, h)
		local thick = 2
		label = nil
		if opts.unowned then
			surface.SetDrawColor(TRAITOR_R, TRAITOR_G, TRAITOR_B, hover and 220 or 180)
		elseif main.Applied and opts.equipped(main.Applied) then
			surface.SetDrawColor(color_live)
			label = "EQUIPPED"
		elseif opts.equipped(main.AppearanceTable) then
			surface.SetDrawColor(color_text)
			label = "SELECTED"
		else
			surface.SetDrawColor(150, 154, 156, hover and 180 or 110)
			thick = 1
		end
		surface.DrawOutlinedRect(0, 0, w, h, thick)
	end

	function icon:PaintOver(w, h)
		if opts.unowned then
			surface.SetDrawColor(8, 10, 12, 150)
			surface.DrawRect(2, 2, w - 4, h - 4)
			surface.SetMaterial(lockMat)
			surface.SetDrawColor(color_gold)
			local size = S(16)
			surface.DrawTexturedRect((w - size) * 0.5, (h - size) * 0.5 - S(8), size, size)
		end
		if opts.name == "None" then
			local margin = S(28)
			local bottom = h - S(18)
			surface.SetDrawColor(TRAITOR_R, TRAITOR_G, TRAITOR_B, 180)
			surface.DrawLine(margin, margin, w - margin, bottom - margin)
			surface.DrawLine(w - margin, margin, margin, bottom - margin)
		end
		surface.SetDrawColor(12, 13, 13, 220)
		surface.DrawRect(2, h - strip - 2, w - 4, strip)
		if label then
			surface.SetFont("ZC_MM_Tiny")
			surface.DrawRect(2, 2, surface.GetTextSize(label) + S(8), strip)
			draw.SimpleText(label, "ZC_MM_Tiny", 2 + S(4), 2 + strip * 0.5, label == "EQUIPPED" and color_live or color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		draw.SimpleText(Fit(opts.name, "ZC_MM_Tiny", w - S(8)), "ZC_MM_Tiny", w * 0.5, h - strip * 0.5 - 2, opts.unowned and color_idle_dim or color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	-- The model is only there while the tile is on screen. New ones come with a pause in between, so loading them doesn't freeze the game.
	function icon:Think()
		local preview = self.Preview
		if IsValid(preview) then
			-- the map cleanup between rounds deletes the models
			if RealTime() - lastSeen > 1 or not IsValid(preview.Entity) then preview:Remove() end
		elseif opts.name ~= "None" and FrameNumber() - lastFrame < 2 and RealTime() - shownAt > 0.15 and FrameNumber() - lastCreated > 2 then
			lastCreated = FrameNumber()
			if opts.create then
				preview = opts.create(self)
			else
				local look = table.Copy(main.AppearanceTable)
				change(look)
				APmodule.NormalizeAppearance(look)
				preview = APmodule.CreatePreview(self, look, cam)
				if opts.accessories then
					function preview:PostDrawModel(ent) DrawWorn(ent, look.AAttachments) end
				end
			end
			self.Preview = preview
			preview:Dock(FILL)
			preview:DockMargin(2, 2, 2, strip + 2)
			preview:SetMouseInputEnabled(false)
		end
	end

	function icon:OnCursorEntered()
		ClickSound(SND_HOVER)
		local text = isfunction(opts.text) and opts.text() or opts.text or ""
		if opts.link then text = text .. " Right click to open the source." end
		main.DetailTitle = opts.name
		main.DetailText = string.Trim((string.gsub(text, "%s+", " ")))
		local look = table.Copy(main.AppearanceTable)
		change(look)
		APmodule.NormalizeAppearance(look)
		main.NextLook, main.NextLookAt = look, RealTime() + 0.1
	end

	function icon:OnCursorExited()
		main.NextLook = nil
	end

	function icon:DoClick()
		if opts.unowned then
			surface.PlaySound("buttons/button10.wav")
			return
		end
		ClickSound(SND_CLICK)
		change(main.AppearanceTable)
		main:Refresh()
	end

	if opts.link then
		function icon:DoRightClick()
			ClickSound(SND_CLICK)
			gui.OpenURL(opts.link)
		end
	end

	return icon
end

function PANEL:FillCategory()
	local def = CategoryById[self.CategoryId]
	self.DetailTitle = nil
	self.DetailText = nil

	self.SearchRow:SetVisible(def.id ~= "color" and def.id ~= "presets" and def.id ~= "parts")
	ShowButton(self.FitBtn, def.group ~= nil)
	for _, btn in ipairs(self.TagButtons) do ShowButton(btn, def.id == "jacket" and not self.Fit) end
	self.SearchRow:InvalidateLayout(true)

	local scroll = self.Scroll
	scroll:Clear()
	self.Layouts = {}

	local tbl = self.AppearanceTable
	local ent = self.Viewer.Entity
	local female = APmodule.GetModelData(tbl.AModel).sex

	local function addLabel(text)
		local label = vgui.Create("DLabel", scroll)
		label:Dock(TOP)
		label:SetTall(S(22))
		label:DockMargin(0, S(2), 0, S(2))
		label:SetFont("ZC_MM_Tiny")
		label:SetTextInset(S(4), 0)
		label:SetTextColor(color_idle_dim)
		label:SetText(text)
		label:SetContentAlignment(4)
		return label
	end

	local function addRow(tall)
		local row = vgui.Create("DPanel", scroll)
		row:Dock(TOP)
		row:SetTall(tall)
		row:DockMargin(0, 0, S(8), S(6))
		row:SetPaintBackground(false)
		return row
	end

	local function grid(title, aspect)
		local header = title and addLabel(title)
		local layout = vgui.Create("DIconLayout", scroll)
		layout:Dock(TOP)
		layout:DockMargin(0, 0, S(8), S(8))
		layout:SetSpaceX(S(6))
		layout:SetSpaceY(S(6))
		layout.Header = header
		function layout:PerformLayout(w)
			if w < 40 then return end
			local tile = math.floor((w - self:GetSpaceX() * 3) / 4)
			for _, child in ipairs(self:GetChildren()) do
				if child:GetWide() ~= tile then child:SetSize(tile, math.floor(tile * (aspect or 1))) end
			end
			DIconLayout.PerformLayout(self)
		end
		self.Layouts[#self.Layouts + 1] = layout
		return layout
	end

	local function addPart(layout, group, strName, default, change, text)
		local unowned = UnownedText(strName, strName)
		self:AddTile(layout, {
			name = strName,
			unowned = unowned,
			text = unowned or text,
			equipped = function(look)
				if group == "HANDS" and look.ABodygroups.gloves2 then return false end
				return (look.ABodygroups[group] or default) == strName
			end,
		}, change)
	end

	if def.id == "color" then
		for _, part in ipairs({{"OUTFIT COLOR", tbl.AColor}, {"NAME COLOR", tbl.ANameColor}}) do
			local clr = part[2]
			addLabel(part[1])
			local mixer = vgui.Create("DColorMixer", scroll)
			mixer:Dock(TOP)
			mixer:SetTall(S(220))
			mixer:DockMargin(0, 0, S(8), S(6))
			mixer:SetPalette(false)
			mixer:SetAlphaBar(false)
			mixer:SetColor(Color(clr.r, clr.g, clr.b))
			function mixer:ValueChanged(new) clr.r, clr.g, clr.b = new.r, new.g, new.b end
		end

		local sample = addRow(S(40))
		function sample:Paint(w, h)
			surface.SetDrawColor(32, 34, 33, 210)
			surface.DrawRect(0, 0, w, h)
			local clr = tbl.ANameColor
			local textW = draw.SimpleText(tbl.AName ~= "" and tbl.AName or "Name", "ZC_MM_Header", S(10), h * 0.5, Color(clr.r, clr.g, clr.b), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(": This is how your name looks.", "ZC_MM_Header", S(10) + textW, h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		return
	end

	if def.id == "parts" then
		for _, group in ipairs(IsValid(ent) and ent:GetBodyGroups() or {}) do
			local names = {}
			local options, default = GetBodygroupOptions(ent, group.name, female)
			for _, strName in ipairs(options) do
				if APmodule.PlayerOwnsItem(LocalPlayer(), strName) then names[#names + 1] = strName end
			end
			if #names < 2 then continue end

			local row = addRow(S(52))
			row.Paint = function(_, w, h)
				surface.SetDrawColor(32, 34, 33, 160)
				surface.DrawRect(0, 0, w, h)
				surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
				surface.DrawOutlinedRect(0, 0, w, h, 1)
				draw.SimpleText(string.upper(string.NiceName(group.name)), "ZC_MM_Tiny", S(12), S(8), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
				draw.SimpleText(tbl.ABodygroups[group.name] or default or "Default", "ZC_MM_Header", w - S(12), S(6), color_text, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
			end

			local slider = MakeSlider(row, ((table.KeyFromValue(names, tbl.ABodygroups[group.name] or default) or 1) - 1) / (#names - 1))
			slider:Dock(BOTTOM)
			slider:DockMargin(S(12), 0, S(12), S(8))
			slider.OnValueChanged = function(_, x)
				local picked = names[1 + math.Round(math.Clamp(x, 0, 1) * (#names - 1))]
				if tbl.ABodygroups[group.name] == picked then return end
				tbl.ABodygroups[group.name] = picked
				self:Refresh()
			end
		end
		return
	end

	if def.id == "presets" then
		local row = addRow(S(32))
		local entry
		local save = MakeButton(row, "SAVE", function()
			local name = string.Trim(string.gsub(entry:GetText(), "[^%w%s_-]", ""))
			if #name < 2 then return Notify("Enter an outfit name (min 2 chars)", true) end
			file.CreateDir(presetsDir)
			file.Write(presetsDir .. name .. ".json", util.TableToJSON(self.AppearanceTable, true))
			self:FillCategory()
			Notify("Outfit '" .. name .. "' saved.")
		end)
		save:Dock(RIGHT)
		save:DockMargin(S(6), 0, 0, 0)
		entry = MakeEntry(row, "Outfit name")

		local layout = grid()
		for _, fileName in ipairs(file.Find(presetsDir .. "*.json", "DATA")) do
			local name = string.StripExtension(fileName)
			local saved = util.JSONToTable(file.Read(presetsDir .. fileName, "DATA") or "")
			if not saved then continue end
			if not APmodule.GetModelData(saved.AModel) then saved.AModel = tbl.AModel end
			if not isstring(saved.AName) then saved.AName = tbl.AName end
			APmodule.ClearUnownedItems(LocalPlayer(), saved)
			APmodule.NormalizeAppearance(saved)

			local icon = self:AddTile(layout, {
				name = name,
				text = "Saved outfit. Click to load it.",
				accessories = true,
				equipped = function(look) return Same(look, saved) end,
			}, function(look)
				if look == self.AppearanceTable then entry:SetText(name) end
				for k, v in pairs(table.Copy(saved)) do look[k] = v end
			end)

			local del = MakeButton(icon, "X", function()
				file.Delete(presetsDir .. fileName)
				self:FillCategory()
				Notify("Outfit '" .. name .. "' deleted.")
			end, true)
			del:SetZPos(5)
			function icon:PerformLayout(w)
				del:SetSize(S(22), S(22))
				del:SetPos(w - S(26), S(4))
			end
		end
	elseif def.id == "model" then
		local layout = grid()
		for iSex = 1, 2 do
			for strModel in SortedPairs(APmodule.PlayerModels[iSex]) do
				self:AddTile(layout, {
					name = strModel,
					text = iSex == 2 and "Female player model." or "Male player model.",
					equipped = function(look) return look.AModel == strModel end,
				}, function(look) look.AModel, look.AFacemap = strModel, "Default" end)
			end
		end
	elseif def.id == "face" then
		local layout = grid()
		for strFace in SortedPairs(APmodule.GetFaces(APmodule.GetModelData(tbl.AModel))) do
			self:AddTile(layout, {
				name = strFace,
				text = "Facial appearance variant.",
				equipped = function(look) return look.AFacemap == strFace end,
			}, function(look) look.AFacemap = strFace end)
		end
	elseif def.id == "faces" then
		for iSex = 1, 2 do
			for strModel, tMdl in SortedPairs(APmodule.PlayerModels[iSex]) do
				local layout = grid(string.upper(strModel), 1.2)
				for strFace in SortedPairs(APmodule.GetFaces(tMdl)) do
					self:AddTile(layout, {
						name = strFace,
						search = strModel .. " " .. strFace,
						text = strModel,
						cam = tMdl.sex and "FACES FEMALE" or "FACES MALE",
						equipped = function(look) return look.AModel == strModel and look.AFacemap == strFace end,
					}, function(look) look.AModel, look.AFacemap = strModel, strFace end)
				end
			end
		end
	elseif def.id == "gloves" then
		for _, strGroup in ipairs({"HANDS", "gloves2"}) do
			local torn = strGroup == "gloves2"
			local layout = grid(torn and "TORN" or "GLOVES")
			local options, default = GetBodygroupOptions(ent, strGroup, female)
			for _, strName in ipairs(options) do
				if torn and (strName == "None" or tbl.ABodygroups.sheet == "Robotic Arm") then continue end
				if not torn and not APmodule.HandsAllowed(tbl.ABodygroups.sheet, strName) then continue end
				addPart(layout, strGroup, strName, default, function(look)
					look.ABodygroups.HANDS = not torn and strName or "None"
					look.ABodygroups.gloves2 = torn and strName or nil
				end, handNotes[strName] or "Hand covering.")
			end
		end
	elseif def.id == "extras" then
		for _, group in ipairs({"glasses", "hair"}) do
			local layout = grid(string.upper(group))
			local options, default = GetBodygroupOptions(ent, group, female)
			for _, strName in ipairs(options) do
				addPart(layout, group, strName, default, function(look) look.ABodygroups[group] = strName end, string.NiceName(group) .. ".")
			end
		end
	elseif def.acc then
		local layout = grid()
		local index, placements, cam = def.acc, def.placements, cams[def.label]
		local function addAccessory(id, name, create)
			local unowned = UnownedText(id, name)
			self:AddTile(layout, {
				name = name,
				search = id .. " " .. name,
				create = create,
				unowned = unowned,
				text = unowned,
				equipped = function(look) return look.AAttachments[index] == id end,
			}, function(look)
				for n, other in ipairs(look.AAttachments) do
					if placements[(hg.Accessories[other] or {}).placement] then look.AAttachments[n] = "none" end
				end
				look.AAttachments[index] = id
			end)
		end
		addAccessory("none", "None")
		for id, data in SortedPairs(hg.Accessories) do
			if id == "none" or not placements[data.placement] then continue end
			addAccessory(id, string.NiceName(data.name or id), function(parent)
				local preview = vgui.Create("DModelPanel", parent)
				preview:SetModel(data.model)
				local center, size, front
				function preview:LayoutEntity(model)
					if self.Dressed ~= model then
						self.Dressed = model
						model:SetSkin(isfunction(data.skin) and data.skin() or data.skin or 0)
						model:SetBodyGroups(data.bodygroups or "0000000")
						if data.SubMat then model:SetSubMaterial(0, data.SubMat) end
						center, size, front = GetItemBounds(model, data.bodygroups or "0000000")
						-- the camera can't get closer than this without cutting into the item, so small ones get zoomed in
						local dist = math.max(size, 8)
						self:SetFOV(cam.fov * size / dist)
						self:SetLookAt(cam.look * size)
						self:SetCamPos(cam.pos * dist)
					end

					-- turns around the middle of the item, flat ones keep facing the camera
					local ang = Angle(0, front and cam.pos:Angle().y - front or cam.angle or RealTime() * 10 % 360, 0)
					local offset = Vector(center)
					offset:Rotate(ang)
					model:SetAngles(ang)
					model:SetPos(-offset)
				end
				if data.bSetColor then
					function preview:PreDrawModel()
						local clr = data.vecColorOveride or Vector(tbl.AColor.r / 255, tbl.AColor.g / 255, tbl.AColor.b / 255)
						render.SetColorModulation(clr[1], clr[2], clr[3])
					end
					function preview:PostDrawModel()
						render.SetColorModulation(1, 1, 1)
					end
				end
				return preview
			end)
		end
	elseif self.Fit then
		local layout = grid()
		local options, default = GetBodygroupOptions(ent, def.group, female)
		for _, strName in ipairs(options) do
			addPart(layout, def.group, strName, default, function(look) look.ABodygroups[def.group] = strName end, "Fit.")
		end
	else
		-- one piece, or the whole outfit
		local slots = def.slot and {def.slot} or {"main", "pants", "boots"}
		local layout = grid(nil, not def.slot and 1.7)
		for id, strMat in SortedPairs(APmodule.Clothes[female and 2 or 1]) do
			local desc = APmodule.ClothesDesc[id] or {}
			local name = desc.name or string.NiceName(id)
			local unowned = UnownedText(id, name)
			self:AddTile(layout, {
				name = name,
				search = id .. " " .. name,
				link = desc.link,
				unowned = unowned,
				text = unowned or function()
					local tint = Material(strMat):GetInt("$blendtintbybasealpha") == 1
					return (desc.desc or "") .. (tint and " Takes your color." or " Fixed colors.")
				end,
				equipped = function(look)
					for _, slot in ipairs(slots) do
						if look.AClothes[slot] ~= id then return false end
					end
					return true
				end,
			}, function(look)
				for _, slot in ipairs(slots) do look.AClothes[slot] = id end
			end)
		end
	end

	local tiles = 0
	for _, layout in ipairs(self.Layouts) do tiles = tiles + #layout:GetChildren() end
	if tiles == 0 then addLabel(self.Fit and "No alternate fit for this piece." or "Nothing in this list.") end
	self:ApplyFilter()
end

-- Only some models have glasses and hair
function PANEL:UpdateExtras()
	local ent, female = self.Viewer.Entity, APmodule.GetModelData(self.AppearanceTable.AModel).sex
	local show = #GetBodygroupOptions(ent, "glasses", female) > 0 or #GetBodygroupOptions(ent, "hair", female) > 0
	if self.ExtrasBtn:IsVisible() ~= show then
		self.ExtrasBtn:SetVisible(show)
		self.Chips:InvalidateLayout()
	end
	if not show and self.CategoryId == "extras" then self.PendingCategory = "model" end
end

function PANEL:IsModified()
	return not Same(self.AppearanceTable, self.Baseline)
end

function PANEL:Apply()
	local tbl = self.AppearanceTable
	if string.Trim(tbl.AName) == "" then tbl.AName = APmodule.GenerateRandomName(APmodule.GetModelData(tbl.AModel).sex and 2 or 1) end
	local reason = APmodule.InvalidReason(tbl)
	if reason then return Notify("Can't apply: " .. reason, true) end

	APmodule.CreateAppearanceFile(APmodule.SelectedAppearance:GetString(), tbl)
	net.Start("OnlyGet_Appearance")
		net.WriteTable(tbl)
	net.SendToServer()
	self.Applied = table.Copy(tbl)
	self.Baseline = self.Applied
	Notify("Outfit applied. You wear it the next time you spawn.")
end

function PANEL:Randomize()
	local tbl = APmodule.GetRandomAppearance()
	tbl.AName = self.AppearanceTable.AName
	tbl.ANameColor = self.AppearanceTable.ANameColor
	local sex = APmodule.GetModelData(tbl.AModel).sex and 2 or 1
	for strGroup, sexes in pairs(APmodule.Bodygroups) do
		local data, strName = table.Random(sexes[sex])
		if data and APmodule.PlayerOwnsItem(LocalPlayer(), strName) then tbl.ABodygroups[strGroup] = strName end
	end
	for _, def in ipairs(Categories) do
		if not def.acc then continue end
		local choices = {}
		for id, data in pairs(hg.Accessories) do
			if id ~= "none" and def.placements[data.placement] and not data.disallowinappearance and APmodule.PlayerOwnsItem(LocalPlayer(), id) then
				choices[#choices + 1] = id
			end
		end
		tbl.AAttachments[def.acc] = #choices > 0 and math.random(2) == 1 and choices[math.random(#choices)] or "none"
	end
	self:SetAppearance(tbl)
end

function PANEL:CreateViewer(parent)
	local main = self

	local ident = vgui.Create("DPanel", parent)
	ident:Dock(BOTTOM)
	ident:SetTall(S(32))
	ident:DockMargin(S(8), 0, S(8), S(6))
	ident:SetPaintBackground(false)

	local apply = MakeButton(ident, "APPLY OUTFIT", function()
		main:Apply()
		main:Refresh()
	end)
	apply:Dock(RIGHT)
	apply:DockMargin(S(6), 0, 0, 0)
	apply.IsOn = function() return main:IsModified() end

	local entry, box = MakeEntry(ident, "Name")
	main.NameEntry = entry
	entry.OnChange = function() main.AppearanceTable.AName = entry:GetText() end
	function box:PaintOver(_, h)
		local clr = main.AppearanceTable.ANameColor
		surface.SetDrawColor(clr.r, clr.g, clr.b)
		surface.DrawRect(0, 0, S(4), h)
	end

	local viewer = vgui.Create("DModelPanel", parent)
	self.Viewer = viewer
	viewer:Dock(FILL)
	viewer:SetCursor("sizeall")
	viewer:SetFOV(46)
	viewer:SetDirectionalLight(BOX_RIGHT, Color(255, 0, 0))
	viewer:SetDirectionalLight(BOX_LEFT, Color(125, 155, 255))
	viewer:SetDirectionalLight(BOX_FRONT, Color(160, 160, 160))
	viewer:SetDirectionalLight(BOX_BACK, Color(0, 0, 0))
	viewer:SetDirectionalLight(BOX_TOP, Color(255, 255, 255))
	viewer:SetDirectionalLight(BOX_BOTTOM, Color(0, 0, 0))
	viewer:SetAmbientLight(Color(255, 0, 0, 255))

	local random = MakeButton(viewer, "RANDOM", function() main:Randomize() end)
	random:SetTooltip("Random appearance from items you own")
	function viewer:PerformLayout(w)
		random:SetSize(random.Wide, S(26))
		random:SetPos(w - random.Wide - S(8), S(6))
	end

	-- Dragging turns the model and tilts the camera, the wheel zooms to the height of the cursor
	local farthest, middle = 60, 40
	local yaw, pitch, dist, height = 0, 15, farthest, middle
	local lastX, lastY = 0, 0

	function viewer:Think()
		if not IsValid(self.Entity) then self:SetModel(APmodule.GetModelData(main.Look.AModel).mdl) end

		local x, y = gui.MousePos()
		if self:IsDown() then
			yaw = yaw + (x - lastX) * 0.5
			pitch = math.Clamp(pitch + (y - lastY) * 0.5, -89, 89)
		end
		lastX, lastY = x, y

		local ang = Angle(pitch, 180, 0)
		self:SetLookAng(ang)
		self:SetCamPos(Vector(0, 2, height) - ang:Forward() * dist)
	end

	function viewer:OnMouseWheeled(delta)
		local old = dist
		dist = math.Clamp(dist - delta * 6, 20, farthest)
		local _, y = self:ScreenToLocal(gui.MousePos())
		height = height + (self:GetTall() * 0.5 - y) * (old - dist) * 2 * math.tan(math.rad(self:GetFOV() * 0.5)) / self:GetWide()
		local reach = (farthest - dist) * 0.8
		height = math.Clamp(height, middle - reach, middle + reach)
		return true
	end

	function viewer:LayoutEntity(ent)
		local tbl = main.Look
		if self.Dressed ~= ent then
			self.Dressed = ent
			ent:SetSequence(ent:LookupSequence("idle_suitcase"))
			APmodule.DressEntity(ent, tbl)
			ent:SetNWString("Colthesmain", tbl.AClothes.main)
			if tbl == main.AppearanceTable then main:UpdateExtras() end
		end

		ent:SetAngles(Angle(0, yaw, 0))
		ent:SetNWVector("PlayerColor", Vector(tbl.AColor.r / 255, tbl.AColor.g / 255, tbl.AColor.b / 255))
	end

	function viewer:PostDrawModel(ent)
		DrawWorn(ent, main.Look.AAttachments)
	end
end

function PANEL:Init()
	self:SetPaintBackground(false)
	self.CategoryId = "model"
	self.Fit = false
	self.Tag = ""
	self.Layouts = {}

	local header = vgui.Create("DPanel", self)
	header:Dock(TOP)
	header:SetTall(S(36))
	header:DockMargin(INSET, INSET, INSET, 0)
	header.Paint = function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 210)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
		surface.DrawRect(0, 0, w, h)
		draw.SimpleText("APPEARANCE", "ZC_MM_Header", S(12), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local body = vgui.Create("DPanel", self)
	body:Dock(FILL)
	body:DockMargin(INSET, S(8), INSET, INSET)
	body:SetPaintBackground(false)

	self.Left = vgui.Create("DPanel", body)
	self.Left:Dock(LEFT)
	self.Left:SetWide(S(280))
	self.Left:SetPaintBackground(false)

	local right = vgui.Create("DPanel", body)
	right:Dock(FILL)
	right:DockMargin(S(8), 0, 0, 0)
	right:SetPaintBackground(false)

	local under = vgui.Create("DPanel", self.Left)
	under:Dock(BOTTOM)
	under:DockMargin(0, S(6), 0, 0)

	self.Chips = vgui.Create("DPanel", right)
	self.Chips:Dock(TOP)
	self.Chips:DockMargin(0, 0, 0, S(6))

	for _, row in ipairs({under, self.Chips}) do
		row:SetTall(S(30))
		row:SetPaintBackground(false)
		row.Buttons = {}
		row.PerformLayout = LayoutButtons
	end

	for _, cat in ipairs(Categories) do
		local row = cat.under and under or self.Chips
		local btn = MakeButton(row, cat.label, function() self:SelectCategory(cat.id) end)
		btn.IsOn = function() return self.CategoryId == cat.id end
		row.Buttons[#row.Buttons + 1] = btn
		if cat.id == "extras" then self.ExtrasBtn = btn end
		if cat.id == "color" then
			btn.PaintOver = function(_, _, h)
				local clr = self.AppearanceTable.AColor
				surface.SetDrawColor(clr.r, clr.g, clr.b)
				surface.DrawRect(S(3), S(4), S(4), h - S(8))
			end
		end
	end

	local well = vgui.Create("DPanel", self.Left)
	well:Dock(FILL)
	well.Paint = function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 160)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText("YOUR PLAYER MODEL", "ZC_MM_Tiny", S(10), S(46), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
	end

	local pitch = GetConVar("hg_voicepitch")
	local voice = vgui.Create("DPanel", well)
	voice:Dock(TOP)
	voice:SetTall(S(38))
	voice:DockPadding(S(150), S(6), S(8), S(6))
	voice.Paint = function(_, w, h)
		draw.SimpleText("VOICE PITCH: " .. (pitch:GetInt() > 0 and pitch:GetInt() .. "%" or "RANDOM"), "ZC_MM_Tiny", S(10), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
		surface.DrawRect(0, h - 1, w, 1)
	end

	local test = MakeButton(voice, "TEST", function()
		local female = APmodule.GetModelData(self.AppearanceTable.AModel).sex
		EmitSound(string.format("vo/npc/%s01/question%02d.wav", female and "female" or "male", math.random(3, 30)), vector_origin, -2, CHAN_VOICE, 1, 75, 0, pitch:GetInt() > 0 and pitch:GetInt() or math.random(93, 107))
	end)
	test:Dock(RIGHT)

	local slider = MakeSlider(voice, math.max(pitch:GetInt() - 79, 0) / 41)
	slider:Dock(FILL)
	slider:DockMargin(0, 0, S(8), 0)
	slider.OnValueChanged = function(_, x)
		local step = math.Round(x * 41)
		local value = step > 0 and step + 79 or 0
		if pitch:GetInt() ~= value then pitch:SetInt(value) end
	end

	self:CreateViewer(well)

	self.SearchRow = vgui.Create("DPanel", right)
	self.SearchRow:Dock(TOP)
	self.SearchRow:SetTall(S(32))
	self.SearchRow:DockMargin(0, 0, 0, S(6))
	self.SearchRow:SetPaintBackground(false)

	self.FitBtn = MakeButton(self.SearchRow, "OPTIONS", function()
		-- going back shows the list the way you left it
		local list = self.Fit and self.LastList or {tag = "", search = "", scroll = 0}
		self.LastList = {tag = self.Tag, search = self.Search:GetText(), scroll = self.Scroll:GetVBar():GetScroll()}
		self.Fit = not self.Fit
		self.Tag = list.tag
		self:FillCategory()
		self.Search:SetText(list.search)
		self.Search:OnValueChange(list.search)
		self.ScrollTo, self.ScrollUntil = list.scroll, RealTime() + 0.5
	end)
	self.FitBtn:Dock(RIGHT)
	self.FitBtn:SetTooltip("Options for how this piece sits")
	self.FitBtn.IsOn = function() return self.Fit end

	self.TagButtons = {}
	for i, tag in ipairs({"shirt", "outfit", "hoodie", "jacket"}) do
		local btn = MakeButton(self.SearchRow, string.upper(tag), function()
			self.Tag = self.Tag == tag and "" or tag
			self:ApplyFilter()
		end)
		btn:Dock(RIGHT)
		btn.IsOn = function() return self.Tag == tag end
		self.TagButtons[i] = btn
	end

	local clear = MakeButton(self.SearchRow, "X", function()
		self.Search:SetText("")
		self.Search:OnValueChange("")
		self.Search:RequestFocus()
	end)
	clear:Dock(RIGHT)

	self.Search = MakeEntry(self.SearchRow, "Search")
	self.Search.OnValueChange = function(_, text)
		ShowButton(clear, text ~= "")
		self:ApplyFilter()
	end
	ShowButton(clear, false)

	local detail = vgui.Create("DPanel", right)
	detail:Dock(TOP)
	detail:SetTall(S(40))
	detail:DockMargin(0, 0, 0, S(6))
	detail.Paint = function(_, w)
		local cat = CategoryById[self.CategoryId]
		local text = self.DetailText
		if not text or text == "" then text = self.Fit and "Options for this piece." or cat.hint end
		draw.SimpleText(Fit(self.DetailTitle or cat.label, "ZC_MM_Header", w - S(8)), "ZC_MM_Header", S(2), 0, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		draw.SimpleText(Fit(text, "ZC_MM_Tiny", w - S(8)), "ZC_MM_Tiny", S(2), S(22), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
	end

	self.Scroll = vgui.Create("DScrollPanel", right)
	self.Scroll:Dock(FILL)
	StyleScroll(self.Scroll)

	local saved = APmodule.LoadAppearanceFile(APmodule.SelectedAppearance:GetString())
	self:SetAppearance(saved or APmodule.GetRandomAppearance())
	self.Baseline = table.Copy(self.AppearanceTable)
	self.Applied = saved and self.Baseline
end

-- Leaving the menu applies the outfit. A name that isn't allowed goes back to the old one, so the rest still gets saved.
function PANEL:OnRemove()
	if not self:IsModified() then return end
	local tbl = self.AppearanceTable
	if string.Trim(tbl.AName) ~= "" and APmodule.InvalidReason(tbl) then tbl.AName = self.Baseline.AName end
	self:Apply()
end

vgui.Register("HG_AppearanceMenu", PANEL, "DPanel")

concommand.Add("hg_appearance_menu", function()
	print("use esc menu")
end)

function hg.CreateApperanceMenu(ParentPanel)
	hg.PointShop:SendNET("SendPointShopVars", nil, function()
		if IsValid(zpan) then zpan:Remove() end
		if not IsValid(ParentPanel) then return end
		zpan = vgui.Create("HG_AppearanceMenu", ParentPanel)
		zpan:SetSize(ParentPanel:GetSize())
	end)
end
