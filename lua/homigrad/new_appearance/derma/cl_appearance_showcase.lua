local APmodule = hg.Appearance

local cams = {
    Outfit = {pos = Vector(120, 0, 38), look = Vector(0, 0, 30), fov = 16, angle = 0},
    MaleFace = {pos = Vector(45, 2, 66), look = Vector(7, 2, 64), fov = 20, angle = 0},
    FemaleFace = {pos = Vector(45, 2, 63), look = Vector(7, 2, 63), fov = 20, angle = 0},
    Bodygroups = {pos = Vector(220, -45, 60), look = Vector(0, 0, 38), fov = 24, angle = 0},
}

local clr_item = Color(20, 20, 20)
local clr_window = Color(15, 15, 20, 250)
local scrollPositions = {} -- the lists are long, so they open where they were closed

local function CreateFrame(main, w, h)
    if IsValid(main.Menu) then main.Menu:Close() end

    local frame = vgui.Create("DFrame")
    main.Menu = frame -- closes together with the appearance menu
    frame:SetSize(w, h)
    frame:SetTitle("")
    frame:Center()
    frame:MakePopup()
    frame:SetDraggable(false)

    return frame
end

local function CreateFullscreen(main, id)
    local frame = CreateFrame(main, ScrW(), ScrH())
    function frame:Paint(w, h)
        surface.SetDrawColor(0, 0, 0)
        surface.DrawRect(0, 0, w, h)
    end

    local scroll = APmodule.CreateScrollPanel(frame)
    scroll:Dock(FILL)
    timer.Simple(0.1, function() -- after the list got its size
        if IsValid(scroll) then scroll:GetVBar():SetScroll(scrollPositions[id] or 0) end
    end)
    function frame:OnClose() scrollPositions[id] = scroll:GetVBar():GetScroll() end

    -- A preview with one thing changed. Clicking it makes the same change to the real appearance
    function frame:AddItem(layout, name, cam, w, h, change)
        local item = vgui.Create("DPanel", layout)
        item:SetSize(w, h)
        item:SetCursor("hand")
        function item:Paint(w, h)
            draw.RoundedBox(6, 0, 0, w, h, clr_item)
            draw.SimpleText(name, "DermaDefault", w / 2, h - 10, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        function item:OnMousePressed()
            change(main.AppearanceTable)
            main:Refresh()
            surface.PlaySound("player/clothes_generic_foley_0" .. math.random(5) .. ".wav")
            frame:Close()
        end

        APmodule.SetLazyPreview(item, function()
            local look = table.Copy(main.AppearanceTable)
            change(look)
            APmodule.NormalizeAppearance(look)
            look.AColor = color_white

            local preview = APmodule.CreatePreview(item, look, cam)
            preview:Dock(FILL)
            preview:DockMargin(2, 2, 2, 20)

            return preview
        end)
    end

    return frame, scroll
end

-- All clothes as full outfits
function APmodule.OpenShowcaseMenu(main)
    local frame, scroll = CreateFullscreen(main, "outfits")
    local layout = APmodule.CreateIconLayout(scroll)
    local iSex = APmodule.GetModelData(main.AppearanceTable.AModel).sex and 2 or 1
    for id in SortedPairs(APmodule.Clothes[iSex]) do
        local desc, other = APmodule.ClothesDesc[id] or {}, APmodule.OtherClothesDesc[id] or {}
        frame:AddItem(layout, desc.name or other[1] or string.NiceName(id), cams.Outfit, 150, 310, function(look)
            look.AClothes = {main = id, pants = id, boots = id}
        end)
    end
end

-- The faces of every character
function APmodule.OpenAllFacemapsMenu(main)
    local frame, scroll = CreateFullscreen(main, "faces")
    for iSex = 1, 2 do
        for strModel, tMdl in SortedPairs(APmodule.PlayerModels[iSex]) do
            local layout = APmodule.CreateIconLayout(scroll, strModel)
            for strFace in SortedPairs(APmodule.GetFaces(tMdl)) do
                frame:AddItem(layout, strFace, tMdl.sex and cams.FemaleFace or cams.MaleFace, 128, 146, function(look)
                    look.AModel, look.AFacemap = strModel, strFace
                end)
            end
        end
    end
end

-- One big preview with a slider for every body part
function APmodule.OpenBodygroupsMenu(main)
    local tbl = main.AppearanceTable
    local frame = CreateFrame(main, math.min(ScrW() - 40, 1080), math.min(ScrH() - 40, 680))
    frame:SetTitle("Bodygroups")
    function frame:Paint(w, h) APmodule.DrawBox(w, h, clr_window) end

    local preview = APmodule.CreatePreview(frame, tbl, cams.Bodygroups)
    preview:Dock(LEFT)
    preview:DockMargin(8, 8, 8, 8)
    preview:SetWide(frame:GetWide() * 0.56)

    local scroll = APmodule.CreateScrollPanel(frame)
    scroll:Dock(FILL)
    scroll:DockMargin(0, 8, 8, 8)

    local sliders = {}
    local function UpdateSliders()
        for group, slider in pairs(sliders) do
            slider:SetText(string.NiceName(group) .. ": " .. (tbl.ABodygroups[group] or "Default"))
        end
    end

    for _, group in ipairs(preview.Entity:GetBodyGroups()) do
        local names = table.GetKeys(APmodule.GetBodygroupOptions(preview.Entity, group.name, APmodule.GetModelData(tbl.AModel).sex))
        if #names < 2 then continue end
        table.sort(names)

        local slider = vgui.Create("DNumSlider", scroll)
        slider:Dock(TOP)
        slider:DockMargin(0, 0, 0, 4)
        slider:SetMinMax(1, #names)
        slider:SetDecimals(0)
        slider:SetValue(table.KeyFromValue(names, tbl.ABodygroups[group.name]) or 1)
        slider.Label:SetTextColor(color_white)
        slider.TextArea:SetTextColor(color_white)
        function slider:Paint(w, h) APmodule.DrawBox(w, h, clr_item) end

        function slider:OnValueChanged(value)
            local strName = names[math.Round(value)]
            if tbl.ABodygroups[group.name] == strName then return end

            tbl.ABodygroups[group.name] = strName
            main:Refresh()
            preview.Dressed = nil
            UpdateSliders()
        end
        sliders[group.name] = slider
    end
    UpdateSliders()
end
