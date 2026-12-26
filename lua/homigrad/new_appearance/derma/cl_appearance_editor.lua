hg.Appearance = hg.Appearance or {}
local APmodule = hg.Appearance
local PANEL = {}

local colors = {
    secondary = Color(25,25,35,195),
    mainText = Color(255,255,255,255),
    selectionBG = Color(20,130,25,225),
    highlightText = Color(120,35,35),
    presetBG = Color(35,35,45,220),
    presetHover = Color(50,50,65,240),
    border = Color(100,100,120,200),
    scrollbarBG = Color(20,20,30,200),
    scrollbarGrip = Color(70,70,90,255),
    scrollbarGripHover = Color(100,100,130,255),
    entry = Color(15,15,20,255),
    menu = Color(15,15,20,250),
    details = Color(20,20,28,230),
    detailsText = Color(190,190,200,255),
    icon = Color(30,30,40,255),
    iconHover = Color(48,48,64,255),
    equipped = Color(60,200,90,55),
    equippedBorder = Color(80,230,110,255),
    label = Color(0,0,0,170),
}

-- Where the previews look from. The ones without an angle turn around
local cams = {
    All = {pos = Vector(80, 0, 48), look = Vector(0, 0, 36), fov = 42},
    Torso = {pos = Vector(36, 30, 40), look = Vector(0, 0, 46), fov = 39.3, angle = 40},
    Legs = {pos = Vector(-100, -55.84, 25.38), look = Vector(0, 0, 16.27), fov = 20.75, angle = -160},
    Boots = {pos = Vector(-100, -18.27, 49.75), look = Vector(0, 0, 0), fov = 7.37, angle = -180, bStanding = true},
    Face = {pos = Vector(24.37, -5.08, 61.93), look = Vector(0, 0, 66), fov = 34.56, angle = -29.24},
    Hands = {pos = Vector(25.38, 12.18, 22.34), look = Vector(5.08, 1.02, 33.5), fov = 34.99, angle = 104.16},
}

-- Height of the camera of the big preview
local offsets = {
    All = 1,
    Head = 1.15,
    Face = 1.1,
    Torso = 0.9,
    Legs = 0.4,
    Boots = 0.1,
    Hands = 0.5
}

-- Presets
local presetsDir = "zcity/appearances/presets/"

local function PresetPath(strName)
    return presetsDir .. strName .. ".json"
end

-- Shared with the showcase menus
function APmodule.DrawBox(w, h, bg, border, thickness)
    draw.RoundedBox(4, 0, 0, w, h, bg)
    surface.SetDrawColor(border or colors.border)
    surface.DrawOutlinedRect(0, 0, w, h, thickness or 1)
end
local DrawBox = APmodule.DrawBox

function APmodule.CreateScrollPanel(parent)
    local scroll = vgui.Create("DScrollPanel", parent)

    local sbar = scroll:GetVBar()
    sbar:SetWide(ScreenScale(4))
    sbar:SetHideButtons(true)

    function sbar:Paint(w, h)
        DrawBox(w, h, colors.scrollbarBG)
    end

    function sbar.btnGrip:Paint(w, h)
        DrawBox(w, h, self:IsHovered() and colors.scrollbarGripHover or colors.scrollbarGrip)
    end

    return scroll
end

function APmodule.CreateIconLayout(scroll, title)
    if title then
        local header = vgui.Create("DLabel", scroll)
        header:Dock(TOP)
        header:DockMargin(ScreenScale(2), ScreenScale(4), 0, ScreenScale(2))
        header:SetFont("ZCity_Tiny")
        header:SetTextColor(colors.mainText)
        header:SetText(title)
        header:SizeToContentsY()
    end

    local layout = vgui.Create("DIconLayout", scroll)
    layout:Dock(TOP)
    layout:SetSpaceX(ScreenScale(2))
    layout:SetSpaceY(ScreenScale(2))

    return layout
end

-- Gives an item of a list its model when it comes on screen, one item per frame, and takes it away again when it is scrolled out.
-- create returns the panel with the model. The item itself handles the clicks
local lastCreated = 0
function APmodule.SetLazyPreview(item, create)
    local paint, think = item.Paint, item.Think
    local preview
    local lastSeen = 0

    function item:Paint(w, h)
        lastSeen = RealTime()
        paint(self, w, h)
    end

    function item:Think()
        if think then think(self) end

        local bSeen = RealTime() - lastSeen < 1
        if IsValid(preview) then
            if not bSeen then preview:Remove() end
        elseif bSeen and lastCreated ~= FrameNumber() then
            lastCreated = FrameNumber()
            preview = create(self)
            preview:SetMouseInputEnabled(false)
        end
    end
end

-- A character wearing the given appearance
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
            if not cam.bStanding then ent:SetSequence(ent:LookupSequence("idle_suitcase")) end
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

-- {[menu name] = data} of everything this character has for a body part
function APmodule.GetBodygroupOptions(ent, strGroup, bFemale)
    local options = {}
    for _, group in ipairs(ent:GetBodyGroups()) do
        if group.name ~= strGroup or not APmodule.Bodygroups[strGroup] then continue end

        for strName, data in pairs(APmodule.Bodygroups[strGroup][bFemale and 2 or 1]) do
            local bPaid = data[2] and not lply:PS_HasItem(data.ID) and not APmodule.GetAccessToAll(lply)
            if not bPaid and table.HasValue(group.submodels, data[1]) then options[strName] = data end
        end
    end

    return options
end

local function CreateButton(parent, text, w, h, onClick, bg, bgHover, border)
    local button = vgui.Create("DButton", parent)
    button:SetSize(ScreenScale(w), ScreenScale(h))
    button:SetFont("ZCity_Tiny")
    button:SetText(text)
    if bg then button:SetTextColor(colors.mainText) end
    button.DoClick = onClick

    function button:Paint(w, h)
        DrawBox(w, h, self:IsHovered() and bgHover or bg or colors.secondary, border)
    end

    return button
end

local function CreateIconButton(parent, icon, onClick)
    local button = CreateButton(parent, "", 16, 16, onClick)
    local mat = Material(icon, "smooth")
    local paint = button.Paint

    function button:Paint(w, h)
        paint(self, w, h)
        local size = math.floor(h * 0.62)
        surface.SetMaterial(mat)
        surface.SetDrawColor(235, 235, 245)
        surface.DrawTexturedRect((w - size) / 2, (h - size) / 2, size, size)
    end

    return button
end

local function CreateEntry(parent, placeholder)
    local entry = vgui.Create("DTextEntry", parent)
    entry:SetFont("ZCity_Tiny")
    entry:SetContentAlignment(5)

    function entry:Paint(w, h)
        DrawBox(w, h, colors.entry)
        if self:GetText() == "" and not self:HasFocus() then
            draw.SimpleText(placeholder, "ZCity_Tiny", w / 2, h / 2, colors.border, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        self:DrawTextEntryText(colors.mainText, colors.selectionBG, colors.mainText)
    end

    return entry
end

-- Every word of the search has to be in the name
local function MatchesSearch(name, query)
    name = string.lower(name)
    for word in string.gmatch(string.lower(query), "[^%s_%-%.]+") do
        if not string.find(name, word, 1, true) then return false end
    end

    return true
end

local function IsPanelInside(pnl, container)
    while IsValid(pnl) do
        if pnl == container then return true end
        pnl = pnl:GetParent()
    end

    return false
end

local iconSize, iconSpace, iconColumns = 36, 2, 3
local detailsWidth = 46

-- opts: search = true for a search bar, tags = {words} for buttons below it, details = true for a panel with the description
local function CreateMenu(title, h, opts)
    local menu = vgui.Create("DFrame")
    menu:SetTitle(title)
    -- 8 for the scroll bar and the margins, 14 pixels for the frame
    local w = (iconSize + iconSpace) * iconColumns - iconSpace + 8 + (opts.details and detailsWidth + 2 or 0)
    menu:SetSize(ScreenScale(w) + 14, ScreenScale(h))
    menu:SetPos(math.Clamp(gui.MouseX(), 0, ScrW() - menu:GetWide()), math.Clamp(gui.MouseY(), 0, ScrH() - menu:GetTall()))
    menu:MakePopup()
    menu:SetDraggable(false)
    menu:ShowCloseButton(false)

    function menu:Paint(w, h)
        draw.RoundedBox(8, 0, 0, w, h, colors.menu)
        draw.RoundedBoxEx(8, 0, 0, w, ScreenScale(10), colors.secondary, true, true, false, false)
        surface.SetDrawColor(colors.border)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        surface.DrawLine(0, ScreenScale(10), w, ScreenScale(10))
    end

    function menu:OnKeyCodePressed(key)
        if key == KEY_ESCAPE then self:Close() end
    end

    function menu:OnFocusChanged(gained)
        if not gained and not IsPanelInside(vgui.GetKeyboardFocus(), self) then self:Close() end
    end

    if opts.search then
        local query, activeTag = "", ""
        local function Filter()
            for _, icon in ipairs(menu.Layout:GetChildren()) do
                icon:SetVisible(MatchesSearch(icon.SearchName, query .. " " .. activeTag))
            end
            menu.Layout:Layout()
        end

        local header = vgui.Create("DPanel", menu)
        header:Dock(TOP)
        header:SetTall(ScreenScale(opts.tags and 30 or 14))
        header:DockMargin(ScreenScale(2), ScreenScale(2), ScreenScale(2), 0)
        header:SetPaintBackground(false)

        local entry = CreateEntry(header, "Search...")
        entry:Dock(TOP)
        entry:SetTall(ScreenScale(14))
        entry:SetUpdateOnType(true)
        function entry:OnValueChange(value)
            query = value
            Filter()
        end

        local tagRow = vgui.Create("DPanel", header)
        tagRow:Dock(FILL)
        tagRow:DockMargin(0, ScreenScale(2), 0, 0)
        tagRow:SetPaintBackground(false)

        for _, tag in ipairs(opts.tags or {}) do
            local button = CreateButton(tagRow, string.NiceName(tag), 39, 14, function()
                activeTag = activeTag == tag and "" or tag
                surface.PlaySound("buttons/button15.wav")
                Filter()
            end, colors.presetBG)
            button:Dock(LEFT)
            button:DockMargin(0, 0, ScreenScale(2), 0)
            function button:Paint(w, h)
                DrawBox(w, h, activeTag == tag and colors.selectionBG or self:IsHovered() and colors.presetHover or colors.presetBG)
            end
        end
    end

    if opts.details then
        local details = vgui.Create("DPanel", menu)
        details:Dock(RIGHT)
        details:SetWide(ScreenScale(detailsWidth))
        details:DockMargin(0, ScreenScale(2), ScreenScale(2), ScreenScale(2))
        function details:Paint(w, h) DrawBox(w, h, colors.details) end

        local function AddLabel(font, color, text)
            local label = vgui.Create("DLabel", details)
            label:Dock(TOP)
            label:DockMargin(ScreenScale(2), ScreenScale(2), ScreenScale(2), 0)
            label:SetFont(font)
            label:SetTextColor(color)
            label:SetText(text)
            label:SetWrap(true)
            label:SetAutoStretchVertical(true)

            return label
        end

        menu.DetailName = AddLabel("DermaDefaultBold", colors.mainText, "")
        menu.DetailText = AddLabel("DermaDefault", colors.detailsText, "Hover an item to see details.")
    end

    menu.Scroll = APmodule.CreateScrollPanel(menu)
    menu.Scroll:Dock(FILL)
    menu.Scroll:DockMargin(ScreenScale(2), ScreenScale(2), ScreenScale(2), ScreenScale(2))

    function menu:AddSection(title)
        self.Layout = APmodule.CreateIconLayout(self.Scroll, title)
    end
    menu:AddSection()

    -- opts: name, text, search, equipped, sound, link, onSelect, onHover, paintOver, create = returns the panel with the model
    function menu:AddIcon(opts)
        local icon = vgui.Create("DPanel", self.Layout)
        icon:SetSize(ScreenScale(iconSize), ScreenScale(iconSize))
        icon:SetCursor("hand")
        icon:SetTooltip(opts.name)
        icon.SearchName = opts.search or opts.name

        local pulse, bHovered = 0, false
        function icon:Paint(w, h)
            DrawBox(w, h, bHovered and colors.iconHover or colors.icon, opts.equipped and colors.equippedBorder or bHovered and colors.scrollbarGripHover or colors.icon, opts.equipped and 2 or 1)
            if opts.equipped then draw.RoundedBox(4, 0, 0, w, h, colors.equipped) end
            surface.SetDrawColor(255, 255, 255, pulse * 100)
            surface.DrawRect(0, 0, w, h)
        end

        function icon:PaintOver(w, h)
            if opts.paintOver then opts.paintOver(w, h) end

            local tall = draw.GetFontHeight("DermaDefault") + 2
            surface.SetDrawColor(colors.label)
            surface.DrawRect(2, h - tall - 2, w - 4, tall)
            surface.SetFont("DermaDefault")
            local bFits = surface.GetTextSize(opts.name) <= w - 8 -- long names show their beginning
            draw.SimpleText(opts.name, "DermaDefault", bFits and w / 2 or 4, h - tall / 2 - 2, colors.mainText, bFits and TEXT_ALIGN_CENTER or TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        function icon:Think()
            local bNow = self:IsHovered() or self:IsChildHovered()
            if bNow and not bHovered then
                if IsValid(menu.DetailName) then
                    menu.DetailName:SetText(opts.name)
                    menu.DetailText:SetText(isfunction(opts.text) and opts.text() or opts.text or "")
                end
                if opts.onHover then opts.onHover() end
            end
            bHovered = bNow
            pulse = Lerp(FrameTime() * 8, pulse, 0)
        end

        function icon:Select()
            opts.onSelect()
            surface.PlaySound(opts.sound or "player/weapon_draw_0" .. math.random(2, 5) .. ".wav")
            pulse = 1
            timer.Simple(0.12, function()
                if IsValid(menu) then menu:Close() end
            end)
        end

        function icon:OnMousePressed(key)
            if key ~= MOUSE_RIGHT then
                self:Select()
            elseif opts.link then
                gui.OpenURL(opts.link)
            end
        end

        if opts.create then APmodule.SetLazyPreview(icon, opts.create) end

        return icon
    end

    return menu
end

local xbars = 17
local ybars = 30
local gradient_l = Material("vgui/gradient-l")

function PANEL:Paint(w, h)
    surface.SetDrawColor(28, 28, 28)
    surface.DrawRect(0, 0, w, h)

    local sw, sh = ScrW(), ScrH()
    surface.SetDrawColor(107, 107, 107, 20)
    for i = 1, ybars + 1 do
        surface.DrawRect(sw / ybars * i - CurTime() * 30 % (sw / ybars), 0, ScreenScale(1), sh)
    end
    for i = 1, xbars + 1 do
        surface.DrawRect(0, sh / xbars * (i - 1) + CurTime() * 30 % (sh / xbars), sw, ScreenScale(1))
    end

    surface.SetDrawColor(0, 0, 0)
    surface.SetMaterial(gradient_l)
    surface.DrawTexturedRect(0, 0, 5, sh)
end

-- Opens one of the small menus and points the big preview at that part of the body
function PANEL:OpenMenu(camId, ...)
    if IsValid(self.Menu) then self.Menu:Close() end

    local menu = CreateMenu(...)
    self.Menu = menu
    self.CamId = camId
    function menu.OnClose()
        if menu.OnCancel then menu.OnCancel() end
        if IsValid(self) and self.Menu == menu then self.CamId = "All" end
    end

    return menu
end

-- Adds a preview of the current appearance with one thing changed. Clicking it makes the same change to the real one
function PANEL:AddLook(menu, camId, opts, change)
    local tbl = self.AppearanceTable

    function opts.onSelect()
        change(tbl)
        self:Refresh()
    end

    function opts.create(icon)
        local look = table.Copy(tbl)
        change(look)
        APmodule.NormalizeAppearance(look)

        local preview = APmodule.CreatePreview(icon, look, cams[camId])
        preview:Dock(FILL)
        preview:DockMargin(2, 2, 2, 2)

        return preview
    end

    menu:AddIcon(opts)
end

function PANEL:OpenClothesMenu(strSlot, title, camId)
    local tbl = self.AppearanceTable
    local menu = self:OpenMenu(camId, title, 184, {details = true, search = true, tags = {"jacket", "hoodie", "outfit", "shirt"}})

    for id, strMat in SortedPairs(APmodule.Clothes[APmodule.GetModelData(tbl.AModel).sex and 2 or 1]) do
        local desc, other = APmodule.ClothesDesc[id] or {}, APmodule.OtherClothesDesc[id] or {}
        local name = desc.name or other[1] or string.NiceName(id)
        self:AddLook(menu, camId, {
            name = name,
            search = id .. " " .. name,
            text = function()
                local bTakesColor = Material(strMat):GetInt("$blendtintbybasealpha") == 1
                return (other[2] and other[2] .. "\n" or "") .. (desc.desc or "") .. "\n\n" .. (bTakesColor and "Takes your color." or "Fixed colors.")
            end,
            link = desc.link,
            equipped = tbl.AClothes[strSlot] == id
        }, function(look) look.AClothes[strSlot] = id end)
    end
end

function PANEL:AddBodygroupLooks(menu, camId, strGroup, title)
    local tbl = self.AppearanceTable
    local options = APmodule.GetBodygroupOptions(self.Viewer.Entity, strGroup, APmodule.GetModelData(tbl.AModel).sex)
    if title and not table.IsEmpty(options) then menu:AddSection(title) end

    for strName in SortedPairs(options) do
        self:AddLook(menu, camId, {
            name = strName,
            equipped = tbl.ABodygroups[strGroup] == strName
        }, function(look) look.ABodygroups[strGroup] = strName end)
    end
end

function PANEL:OpenBodygroupMenu(strGroup, title, camId)
    self:AddBodygroupLooks(self:OpenMenu(camId, title, 160, {details = true}), camId, strGroup)
end

local handNotes = {
    ["Bare Arms"] = "Bare forearms. Picked for you with the T-shirt.",
    ["Robotic Hands"] = "The only hands that fit the Robotic Arm.",
    ["Torn Gloves"] = "Worn over bare hands. Takes your other gloves off.",
}

function PANEL:OpenGlovesMenu()
    local tbl = self.AppearanceTable
    local menu = self:OpenMenu("Hands", "Select Gloves", 160, {details = true})
    local bFemale = APmodule.GetModelData(tbl.AModel).sex

    for _, strGroup in ipairs({"HANDS", "gloves2"}) do
        local bTorn = strGroup == "gloves2"
        for strName in SortedPairs(APmodule.GetBodygroupOptions(self.Viewer.Entity, strGroup, bFemale)) do
            if bTorn and (strName == "None" or tbl.ABodygroups.sheet == "Robotic Arm") then continue end
            if not bTorn and not APmodule.HandsAllowed(tbl.ABodygroups.sheet, strName) then continue end

            self:AddLook(menu, "Hands", {
                name = strName,
                text = handNotes[strName] or "Hand covering.",
                equipped = tbl.ABodygroups[strGroup] == strName and (bTorn or not tbl.ABodygroups.gloves2)
            }, function(look)
                look.ABodygroups.HANDS = not bTorn and strName or "None"
                look.ABodygroups.gloves2 = bTorn and strName or nil
            end)
        end
    end
end

function PANEL:OpenFaceMenu()
    local tbl = self.AppearanceTable
    local menu = self:OpenMenu("Face", "Select Facemap", 150, {details = true})
    for strFace in SortedPairs(APmodule.GetFaces(APmodule.GetModelData(tbl.AModel))) do
        self:AddLook(menu, "Face", {
            name = strFace,
            text = "Facial appearance variant.",
            equipped = tbl.AFacemap == strFace
        }, function(look) look.AFacemap = strFace end)
    end
end

function PANEL:OpenModelMenu()
    local menu = self:OpenMenu("All", "Select Model", 200, {details = true})
    for iSex = 1, 2 do
        for strModel in SortedPairs(APmodule.PlayerModels[iSex]) do
            self:AddLook(menu, "All", {
                name = strModel,
                text = iSex == 2 and "Female player model." or "Male player model.",
                equipped = self.AppearanceTable.AModel == strModel
            }, function(look) look.AModel, look.AFacemap = strModel, "Default" end)
        end
    end
end

-- index: 1 hats, 2 face, 3 body
function PANEL:OpenAccessoryMenu(index, title, camId, placements)
    local tbl = self.AppearanceTable
    local worn = tbl.AAttachments[index]
    local menu = self:OpenMenu(camId, title, 156, {search = true})

    -- hovering puts it on the big preview, closing without a click takes it off again
    function menu.OnCancel() tbl.AAttachments[index] = worn end

    local function AddIcon(id, name, create, paintOver)
        menu:AddIcon({
            name = name,
            search = id .. " " .. name,
            create = create,
            paintOver = paintOver,
            equipped = worn == id,
            sound = "player/clothes_generic_foley_0" .. math.random(5) .. ".wav",
            onHover = function() tbl.AAttachments[index] = id end,
            onSelect = function() worn = id end
        })
    end

    for id, data in SortedPairs(hg.Accessories) do
        if not placements[data.placement] then continue end
        if data.bPointShop and not lply:PS_HasItem(id) and not APmodule.GetAccessToAll(lply) then continue end

        AddIcon(id, string.NiceName(data.name or id), function(icon)
            local preview = vgui.Create("DModelPanel", icon)
            preview:Dock(FILL)
            preview:DockMargin(2, 2, 2, 2)
            preview:SetModel(data.model)
            preview:SetFOV(15)
            preview:SetLookAt(data.vpos or vector_origin)

            function preview:LayoutEntity(ent)
                if self.Dressed ~= ent then
                    self.Dressed = ent
                    ent:SetSkin(isfunction(data.skin) and data.skin() or data.skin or 0)
                    ent:SetBodyGroups(data.bodygroups or "0000000")
                    if data.SubMat then ent:SetSubMaterial(0, data.SubMat) end
                end
                ent:SetAngles(Angle(0, RealTime() * 10 % 360, 0))
            end

            if data.bSetColor then
                function preview:PreDrawModel()
                    local clr = data.vecColorOveride
                    if clr then
                        render.SetColorModulation(clr[1], clr[2], clr[3])
                    else
                        render.SetColorModulation(tbl.AColor.r / 255, tbl.AColor.g / 255, tbl.AColor.b / 255)
                    end
                end

                function preview:PostDrawModel()
                    render.SetColorModulation(1, 1, 1)
                end
            end

            return preview
        end)
    end

    AddIcon("none", "None", nil, function(w, h)
        local margin = ScreenScale(8)
        surface.SetDrawColor(colors.highlightText)
        surface.DrawLine(margin, margin, w - margin, h - margin)
        surface.DrawLine(w - margin, margin, margin, h - margin)
    end)
end

-- The big preview shows the color while you pick it
function PANEL:OpenColorMenu()
    local clr = self.AppearanceTable.AColor
    local menu = self:OpenMenu("All", "Select Color", 112, {})

    local mixer = vgui.Create("DColorMixer", menu.Scroll)
    mixer:Dock(TOP)
    mixer:SetTall(ScreenScale(84))
    mixer:SetPalette(false)
    mixer:SetAlphaBar(false)
    mixer:SetColor(Color(clr.r, clr.g, clr.b))
    function mixer:ValueChanged(new)
        clr.r, clr.g, clr.b = new.r, new.g, new.b
    end
end

function PANEL:Randomize()
    local tbl = APmodule.GetRandomAppearance()
    tbl.AName, tbl.AAttachments = self.AppearanceTable.AName, self.AppearanceTable.AAttachments

    for strGroup, sexes in pairs(APmodule.Bodygroups) do
        local data, strName = table.Random(sexes[APmodule.GetModelData(tbl.AModel).sex and 2 or 1])
        if data and (not data[2] or lply:PS_HasItem(data.ID) or APmodule.GetAccessToAll(lply)) then tbl.ABodygroups[strGroup] = strName end
    end

    surface.PlaySound("player/weapon_draw_0" .. math.random(2, 5) .. ".wav")
    self:SetAppearance(tbl)
end

function PANEL:SetAppearance(tbl)
    self.AppearanceTable = tbl
    APmodule.EditorDraft = tbl -- unsaved changes are still there when the menu is opened again
    self:Refresh()
end

-- Call this after changing the appearance
function PANEL:Refresh()
    local tbl = self.AppearanceTable
    APmodule.NormalizeAppearance(tbl)

    local mdl = APmodule.GetModelData(tbl.AModel).mdl
    if self.Viewer:GetModel() ~= mdl then self.Viewer:SetModel(mdl) end
    self.Viewer.Dressed = nil

    self.ModelSelector:SetText(tbl.AModel)
    self.NameEntry:SetText(tbl.AName)
end

function PANEL:CreateViewer()
    local main = self
    local viewer = vgui.Create("DModelPanel", self)
    self.Viewer = viewer
    viewer:Dock(FILL)
    viewer:SetFOV(75)
    viewer:SetDirectionalLight(BOX_RIGHT, Color(255, 0, 0))
    viewer:SetDirectionalLight(BOX_LEFT, Color(125, 155, 255))
    viewer:SetDirectionalLight(BOX_FRONT, Color(160, 160, 160))
    viewer:SetDirectionalLight(BOX_BACK, Color(0, 0, 0))
    viewer:SetDirectionalLight(BOX_TOP, Color(255, 255, 255))
    viewer:SetDirectionalLight(BOX_BOTTOM, Color(0, 0, 0))
    viewer:SetAmbientLight(Color(255, 0, 0, 255))
    viewer.LookX = 0
    viewer.Angles = Angle(0, 0, 0)

    local fov, pitch, offset = 75, 11, 0
    function viewer:Think()
        if not IsValid(self.Entity) then self:SetModel(APmodule.GetModelData(main.AppearanceTable.AModel).mdl) end

        local bAll = main.CamId == "All"
        fov = LerpFT(0.05, fov, bAll and 75 or 35)
        pitch = LerpFT(0.05, pitch, bAll and 11 or 0)
        offset = LerpFT(0.1, offset, offsets[main.CamId])
        self:SetFOV(fov)
        self:SetLookAng(Angle(pitch, 180, 0))
        self:SetCamPos(Vector(100, 0, 55 * offset))
    end

    function viewer:LayoutEntity(ent)
        local tbl = main.AppearanceTable
        if self.Dressed ~= ent then
            self.Dressed = ent
            ent:SetSequence(ent:LookupSequence("idle_suitcase"))
            APmodule.DressEntity(ent, tbl)
            ent:SetNWString("Colthesmain", tbl.AClothes.main)

            local bFemale = APmodule.GetModelData(tbl.AModel).sex
            main.Extras:SetVisible(not table.IsEmpty(APmodule.GetBodygroupOptions(ent, "glasses", bFemale)))
        end

        local mouseX, mouseY = input.GetCursorPos()
        self.LookX = mouseX / ScrW() - 0.5
        self.Angles = LerpAngle(FrameTime() * 5, self.Angles, Angle((mouseY / ScrH() - 0.5) * 2, (self.Rotate and -179 or 0) - self.LookX * 75, 0))
        ent:SetAngles(self.Angles)
        ent:SetNWVector("PlayerColor", Vector(tbl.AColor.r / 255, tbl.AColor.g / 255, tbl.AColor.b / 255))
    end

    function viewer:PostDrawModel(ent)
        for _, id in ipairs(main.AppearanceTable.AAttachments) do
            DrawAccesories(ent, ent, id, hg.Accessories[id], false, true)
        end
        ent:SetupBones()
    end
end

function PANEL:CreateTopBar()
    local bar = vgui.Create("DPanel", self.Viewer)
    bar:Dock(TOP)
    bar:DockMargin(ScreenScale(100), 0, ScreenScale(100), 0)
    bar:SetTall(ScreenScale(15))
    function bar:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, colors.secondary)
    end

    CreateButton(bar, "Models", 48, 15, function() self:OpenModelMenu() end):Dock(RIGHT)

    local selector = vgui.Create("DComboBox", bar)
    self.ModelSelector = selector
    selector:Dock(FILL)
    selector:SetFont("ZCity_Tiny")
    selector:SetContentAlignment(5)
    for iSex = 1, 2 do
        for strModel in SortedPairs(APmodule.PlayerModels[iSex]) do
            selector:AddChoice(strModel)
        end
    end

    selector.OnSelect = function(_, _, strModel)
        self.AppearanceTable.AModel = strModel
        self.AppearanceTable.AFacemap = "Default"
        self:Refresh()
    end
end

function PANEL:Apply()
    local reason = APmodule.InvalidReason(self.AppearanceTable)
    if reason then
        surface.PlaySound("buttons/button10.wav")
        notification.AddLegacy("Can't apply: " .. reason, NOTIFY_ERROR, 4)
        return
    end

    APmodule.CreateAppearanceFile(APmodule.SelectedAppearance:GetString(), self.AppearanceTable)
    net.Start("OnlyGet_Appearance")
        net.WriteTable(self.AppearanceTable)
    net.SendToServer()

    surface.PlaySound("pwb2/weapons/iron.wav")
end

function PANEL:CreateBottomBar()
    local container = vgui.Create("DPanel", self.Viewer)
    container:Dock(BOTTOM)
    container:SetTall(ScreenScale(50))
    container:DockMargin(ScreenScale(50), 0, ScreenScale(50), ScreenScale(8))
    container:SetPaintBackground(false)

    local bar = vgui.Create("DPanel", container)
    bar:Dock(BOTTOM)
    bar:SetTall(ScreenScale(15))
    bar:DockMargin(ScreenScale(44), 0, ScreenScale(44), 0)
    bar:SetPaintBackground(false)

    CreateButton(bar, "Rotate", 72, 15, function()
        self.Viewer.Rotate = not self.Viewer.Rotate
        surface.PlaySound("pwb2/weapons/iron.wav")
    end):Dock(LEFT)
    CreateButton(bar, "Apply", 72, 15, function() self:Apply() end, colors.selectionBG, nil, Color(30, 160, 35)):Dock(RIGHT)

    local entry = CreateEntry(bar, "Name...")
    self.NameEntry = entry
    entry:Dock(FILL)
    entry:DockMargin(ScreenScale(4), 0, ScreenScale(4), 0)
    entry.OnChange = function() self.AppearanceTable.AName = entry:GetValue() end

    self:CreatePresetBar(container)
end

function PANEL:CreatePresetBar(parent)
    local bar = vgui.Create("DPanel", parent)
    bar:Dock(BOTTOM)
    bar:SetTall(ScreenScale(16))
    bar:DockMargin(ScreenScale(60), 0, ScreenScale(60), ScreenScale(4))
    bar:SetPaintBackground(false)

    local entry
    local function Notify(text, bError)
        surface.PlaySound(bError and "buttons/button10.wav" or "buttons/button14.wav")
        notification.AddLegacy(text, bError and NOTIFY_ERROR or NOTIFY_GENERIC, 3)
    end

    local function GetName()
        return string.Trim((string.gsub(entry:GetValue(), "[^%w%s_-]", "")))
    end

    local function AddButton(text, w, ...)
        local button = CreateButton(bar, text, w, 16, ...)
        button:Dock(LEFT)
        button:DockMargin(0, 0, 5, 0)

        return button
    end

    AddButton("Save", 30, function()
        local name = GetName()
        if #name < 2 then return Notify("Enter a preset name (min 2 chars)", true) end

        file.CreateDir(presetsDir)
        file.Write(PresetPath(name), util.TableToJSON(self.AppearanceTable, true))
        Notify("Preset '" .. name .. "' saved!")
    end, colors.selectionBG, Color(30, 150, 35), Color(40, 180, 45))

    AddButton("Reset", 28, function()
        local worn = APmodule.LoadAppearanceFile(APmodule.SelectedAppearance:GetString())
        if not worn then return Notify("Nothing to reset to yet. Apply an appearance first.", true) end

        self:SetAppearance(worn)
        Notify("Back to what you're wearing.")
    end, Color(95, 45, 145, 230), Color(135, 70, 195), Color(160, 95, 220)):SetTooltip("Drop your changes and go back to what you're wearing")

    AddButton("Load", 30, function()
        local presets = file.Find(presetsDir .. "*.json", "DATA")
        if #presets == 0 then return Notify("No presets saved yet!", true) end

        local menu = self:OpenMenu("All", "Load Preset", 100, {})
        for _, strFile in ipairs(presets) do
            local name = string.StripExtension(strFile)
            local button = CreateButton(menu.Scroll, name, 0, 14, function()
                local tbl = util.JSONToTable(file.Read(presetsDir .. strFile, "DATA") or "")
                if not tbl then return Notify("Failed to load preset!", true) end

                if not APmodule.GetModelData(tbl.AModel) then tbl.AModel = self.AppearanceTable.AModel end
                if not isstring(tbl.AName) then tbl.AName = self.AppearanceTable.AName end
                self:SetAppearance(tbl)
                entry:SetText(name)
                Notify("Preset '" .. name .. "' loaded!")
                menu:Close()
            end, colors.presetBG, colors.presetHover)
            button:Dock(TOP)
            button:DockMargin(2, 2, 2, 0)

            function button:DoRightClick()
                local confirm = DermaMenu()
                confirm:AddOption("Delete '" .. name .. "'", function()
                    file.Delete(presetsDir .. strFile)
                    Notify("Preset deleted!")
                    if IsValid(self) then self:Remove() end
                end):SetIcon("icon16/cross.png")
                confirm:Open()
            end
        end
    end, Color(35, 75, 150, 230), Color(50, 100, 180), Color(60, 120, 200))

    AddButton("Delete", 35, function()
        local name = GetName()
        if name == "" then return Notify("Enter preset name to delete", true) end
        if not file.Exists(PresetPath(name), "DATA") then return Notify("Preset not found!", true) end

        file.Delete(PresetPath(name))
        entry:SetText("")
        Notify("Preset '" .. name .. "' deleted!")
    end, Color(140, 40, 40, 230), Color(180, 50, 50), Color(200, 60, 60))

    entry = CreateEntry(bar, "Preset name...")
    entry:Dock(FILL)
end

-- The buttons around the character
function PANEL:CreateSelectors()
    local main, viewer = self, self.Viewer

    -- side: -1 left, 1 right. They move a little with the mouse
    local function AddSelector(text, side, row, onClick)
        local button = CreateButton(viewer, text, 100, 16, onClick)
        function button:Think()
            local x = side == -1 and ScrW() * 0.1 + viewer.LookX * 25 or ScrW() * 0.5 + viewer.LookX * 75
            self:SetPos(x, ScrH() * 0.2 + ScreenScale(32) * row)
        end

        return button
    end

    local function AttachTo(button, anchor)
        function button:Think()
            self:SetPos(anchor:GetX() + anchor:GetWide() + ScreenScale(2), anchor:GetY())
        end
    end

    AddSelector("Hats", -1, 0, function() self:OpenAccessoryMenu(1, "Select Hat", "Head", {head = true, ears = true}) end)
    AddSelector("Face", -1, 1, function() self:OpenAccessoryMenu(2, "Select Face Accessory", "Face", {face = true}) end)
    AddSelector("Body", -1, 2, function() self:OpenAccessoryMenu(3, "Select Body Accessory", "Torso", {torso = true, spine = true}) end)

    local color = AddSelector("Color", -1, 3, function() self:OpenColorMenu() end)
    function color:PaintOver(w, h)
        local clr = main.AppearanceTable.AColor
        surface.SetDrawColor(clr.r, clr.g, clr.b)
        surface.DrawRect(w - h + 4, 4, h - 8, h - 8)
        surface.SetDrawColor(colors.border)
        surface.DrawOutlinedRect(w - h + 4, 4, h - 8, h - 8)
    end

    for i, data in ipairs({
        {"Jacket", "main", "sheet", "Torso"},
        {"Pants", "pants", "pants", "Legs"},
        {"Boots", "boots", "shoes", "Boots"}
    }) do
        local name, slot, group, camId = unpack(data)
        local button = AddSelector(name, 1, i - 1, function() self:OpenClothesMenu(slot, "Select " .. name, camId) end)
        AttachTo(CreateIconButton(viewer, "icon16/cog.png", function() self:OpenBodygroupMenu(group, name .. " Fit", camId) end), button)
    end

    AddSelector("Gloves", 1, 3, function() self:OpenGlovesMenu() end)
    local faceSelector = AddSelector("Facemap", 1, 4, function() self:OpenFaceMenu() end)

    -- only the Black Mesa citizens have these
    self.Extras = CreateButton(viewer, "Extras", 50, 16, function()
        local menu = self:OpenMenu("Face", "Glasses and Hair", 160, {details = true})
        self:AddBodygroupLooks(menu, "Face", "glasses", "Glasses")
        self:AddBodygroupLooks(menu, "Face", "hair", "Hair")
    end)
    self.Extras:SetVisible(false)
    AttachTo(self.Extras, faceSelector)

    local function AddCorner(text, row, onClick)
        local button = CreateButton(viewer, text, 78, 12, onClick)
        function button:Think()
            local margin = ScreenScale(6)
            self:SetPos(viewer:GetWide() - self:GetWide() - margin, viewer:GetTall() - ScreenScale(15) * row - margin)
        end
    end

    AddCorner("Showcase", 1, function() APmodule.OpenShowcaseMenu(self) end)
    AddCorner("All Faces", 2, function() APmodule.OpenAllFacemapsMenu(self) end)
    AddCorner("Bodygroups", 3, function() APmodule.OpenBodygroupsMenu(self) end)

    local random = CreateIconButton(viewer, "icon16/arrow_refresh.png", function() self:Randomize() end)
    random:SetSize(ScreenScale(12), ScreenScale(12))
    random:SetTooltip("Random appearance")
    function random:Think()
        self:SetPos(ScreenScale(6), viewer:GetTall() - self:GetTall() - ScreenScale(6))
    end
end

function PANEL:PostInit()
    self:SetBorder(false)
    self:SetDraggable(false)
    self.CamId = "All"

    self:CreateViewer()
    self:CreateTopBar()
    self:CreateBottomBar()
    self:CreateSelectors()
    self:SetAppearance(APmodule.EditorDraft or APmodule.LoadAppearanceFile(APmodule.SelectedAppearance:GetString()) or APmodule.GetRandomAppearance())
end

function PANEL:OnRemove()
    if IsValid(self.Menu) then self.Menu:Close() end
end

vgui.Register("HG_AppearanceMenu", PANEL, "ZFrame")

-- Loads the models before they are needed, so the menu does not freeze when it opens
local function PrecacheModels()
    for iSex = 1, 2 do
        for _, tMdl in pairs(APmodule.PlayerModels[iSex]) do util.PrecacheModel(tMdl.mdl) end
    end

    for _, data in pairs(hg.Accessories) do
        if data.model then util.PrecacheModel(data.model) end
    end
end

hook.Add("InitPostEntity", "HG_PrecacheAppearanceModels", function()
    timer.Simple(5, PrecacheModels)
end)

concommand.Add("hg_appearance_menu", function()
    print("use esc menu")
end)

function hg.CreateApperanceMenu(ParentPanel)
    hg.PointShop:SendNET("SendPointShopVars", nil, function()
        if IsValid(zpan) then zpan:Close() end
        if not IsValid(ParentPanel) then return end

        zpan = vgui.Create("HG_AppearanceMenu", ParentPanel)
        zpan:SetSize(ParentPanel:GetWide(), ParentPanel:GetTall())
        zpan:SetPos(0, 0)
    end)
end