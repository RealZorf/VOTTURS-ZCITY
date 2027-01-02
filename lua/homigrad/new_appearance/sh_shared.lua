hg.Appearance = hg.Appearance or {}
hg.PointShop = hg.PointShop or {}
hg.PointShop.Items = hg.PointShop.Items or {}

local APmodule = hg.Appearance

-- Names
local function IsInvalidName(name)
	if not isstring(name) or #string.Trim(name) < 2 or #name > 25 then return true end
	if string.find(name, "[^a-zA-Z ]") then return true end

	return hook.Run("ZB_IsInvalidName", name) or false
end

function APmodule.GenerateRandomName(iSex)
	local strName = table.Random(APmodule.RandomNames[iSex or math.random(2)])
	return strName
end

-- Access to the paid items
local hg_appearance_access_for_all = CreateConVar("hg_appearance_access_for_all", 0, {FCVAR_REPLICATED, FCVAR_NEVER_AS_STRING, FCVAR_ARCHIVE}, "Toggle free items in appearance for everyone", 0, 1)
if SERVER then
	local function Update() SetGlobalBool("hg_appearance_access_for_all", hg_appearance_access_for_all:GetBool()) end
	cvars.AddChangeCallback("hg_appearance_access_for_all", Update, "hg_appearance")
	Update()
end

function APmodule.GetAccessToAll(ply)
	return GetGlobalBool("hg_appearance_access_for_all")
end

function APmodule.PointshopItem(key)
	if not isstring(key) or key == "" or key == "none" then return end
	local items = hg.PointShop.Items
	if items[key] then return items[key] end
	for _, item in pairs(items) do
		if item.BODYGROUP == key or item.HANDS == key then return item end
	end
end

function APmodule.PlayerOwnsItem(ply, id)
	local item = APmodule.PointshopItem(id)
	if not item then return true end
	if not IsValid(ply) or not ply:IsPlayer() then return false end
	if APmodule.GetAccessToAll(ply) then return true end
	return ply.PS_HasItem and ply:PS_HasItem(item.ID) or false
end

-- Drops shop bodygroups and attachments the player has not bought.
function APmodule.ClearUnownedItems(ply, tbl)
	if not istable(tbl) or not IsValid(ply) or not ply:IsPlayer() or APmodule.GetAccessToAll(ply) then return end

	local tMdl = APmodule.GetModelData(tbl.AModel)
	local sex = tMdl and tMdl.sex and 2 or 1
	for strGroup, strName in pairs(istable(tbl.ABodygroups) and tbl.ABodygroups or {}) do
		local group = APmodule.Bodygroups[strGroup]
		local option = group and group[sex] and group[sex][strName]
		if option and not APmodule.PlayerOwnsItem(ply, strName) then
			tbl.ABodygroups[strGroup] = nil
		end
	end

	for strSlot, strName in pairs(istable(tbl.AClothes) and tbl.AClothes or {}) do
		if not APmodule.PlayerOwnsItem(ply, strName) then tbl.AClothes[strSlot] = nil end
	end

	for i, uid in ipairs(istable(tbl.AAttachments) and tbl.AAttachments or {}) do
		if not APmodule.PlayerOwnsItem(ply, uid) then tbl.AAttachments[i] = "none" end
	end
end

-- Models and faces
function APmodule.GetModelData(strName)
	return APmodule.PlayerModels[1][strName] or APmodule.PlayerModels[2][strName]
end

-- Returns {[face name] = true}
function APmodule.GetFaces(tMdl)
	local faces = {}
	-- characters from other addons can share one of our models
	local slots = tMdl.faceSlots or (APmodule.FuckYouModels[tMdl.sex and 2 or 1][tMdl.mdl] or {}).faceSlots or {}
	for _, strSlot in ipairs(slots) do
		for strFace in pairs(APmodule.FacemapsSlots[strSlot]) do faces[strFace] = true end
	end

	return faces
end

function APmodule.GetRandomFace(tMdl)
	local _, strFace = table.Random(APmodule.GetFaces(tMdl))
	return strFace or "Default"
end

-- Some tops only fit certain hands
local HANDS_FOR_TOP = {["Robotic Arm"] = "Robotic Hands", ["T-Shirt (Collar)"] = "Bare Arms"}

function APmodule.HandsAllowed(strTop, strHands)
	if strTop == "Robotic Arm" or strHands == "Robotic Hands" then return strTop == "Robotic Arm" and strHands == "Robotic Hands" end
	if strTop == "T-Shirt (Collar)" then return strHands ~= nil and strHands ~= "None" end

	return strHands ~= "Bare Arms"
end

local function FixHands(bodygroups)
	local hands = bodygroups.HANDS
	-- the torn gloves go over bare hands
	if bodygroups.gloves2 == "Torn Gloves" and bodygroups.sheet ~= "Robotic Arm" and (not hands or hands == "None" or hands == "Bare Arms" or hands == "Robotic Hands") then
		bodygroups.HANDS = "None"
		return
	end

	bodygroups.gloves2 = nil
	if not APmodule.HandsAllowed(bodygroups.sheet, hands) then bodygroups.HANDS = HANDS_FOR_TOP[bodygroups.sheet] end
end

-- Replaces everything that is missing, broken or does not fit the character
function APmodule.NormalizeAppearance(tbl)
	local tMdl = APmodule.GetModelData(tbl.AModel)
	local sex = tMdl and tMdl.sex and 2 or 1

	local clothes = APmodule.Clothes[sex]
	local worn = istable(tbl.AClothes) and tbl.AClothes or {}
	local main = clothes[worn.main] and worn.main or "normal"
	tbl.AClothes = {
		main = main,
		pants = clothes[worn.pants] and worn.pants or worn.pants and "normal" or main,
		boots = clothes[worn.boots] and worn.boots or worn.boots and "normal" or main
	}

	local clr = tbl.AColor
	if not istable(clr) or not isnumber(clr.r) or not isnumber(clr.g) or not isnumber(clr.b) then tbl.AColor = Color(180, 0, 0) end
	clr = tbl.AColor
	local nameClr = tbl.ANameColor
	if not istable(nameClr) or not isnumber(nameClr.r) or not isnumber(nameClr.g) or not isnumber(nameClr.b) then
		tbl.ANameColor = Color(clr.r, clr.g, clr.b)
	end
	for _, col in ipairs({clr, tbl.ANameColor}) do
		col.r, col.g, col.b = math.Clamp(col.r, 0, 255), math.Clamp(col.g, 0, 255), math.Clamp(col.b, 0, 255)
	end

	local attachments = istable(tbl.AAttachments) and tbl.AAttachments or {}
	local taken = {}
	tbl.AAttachments = {}
	for i = 1, 3 do
		local id = attachments[i]
		local placement = hg.Accessories[id] and hg.Accessories[id].placement
		if not hg.Accessories[id] or placement and taken[placement] then id = "none" end
		if placement then taken[placement] = true end
		tbl.AAttachments[i] = id
	end

	if not istable(tbl.ABodygroups) then tbl.ABodygroups = {} end
	FixHands(tbl.ABodygroups)
	for strGroup, strName in pairs(tbl.ABodygroups) do
		local group = APmodule.Bodygroups[strGroup]
		if not group or not group[sex][strName] then tbl.ABodygroups[strGroup] = nil end
	end

	if not tMdl or not APmodule.GetFaces(tMdl)[tbl.AFacemap] then tbl.AFacemap = "Default" end
end

-- Returns nil if there is nothing wrong
function APmodule.InvalidReason(tbl)
	if not APmodule.GetModelData(tbl.AModel) then return "unknown model \"" .. tostring(tbl.AModel) .. "\"" end
	if IsInvalidName(tbl.AName) then return "name must be 2-25 letters, no numbers or symbols" end
end

function APmodule.AppearanceValidater(tbl)
	if not istable(tbl) then return false end
	APmodule.NormalizeAppearance(tbl)

	return APmodule.InvalidReason(tbl) == nil
end

function APmodule.GetRandomAppearance()
	local iSex = math.random(2)
	local tMdl, strModel = table.Random(APmodule.PlayerModels[iSex])
	local _, strClothes = table.Random(APmodule.Clothes[iSex])
	local accessory, strAccessory = table.Random(hg.Accessories)
	local tbl = {
		AModel = strModel,
		AClothes = {main = strClothes},
		AName = APmodule.GenerateRandomName(iSex),
		AColor = ColorRand(false),
		ANameColor = ColorRand(false),
		AAttachments = {not accessory.disallowinappearance and strAccessory or nil},
		AFacemap = APmodule.GetRandomFace(tMdl)
	}
	APmodule.NormalizeAppearance(tbl)

	return tbl
end

-- Puts the clothes, face and body parts on an entity: players on the server, previews in the menu
function APmodule.DressEntity(ent, tbl)
	local tMdl = APmodule.GetModelData(tbl.AModel)
	local sex = tMdl and tMdl.sex and 2 or 1

	ent:SetSubMaterial()
	if tMdl then
		local clothes = APmodule.Clothes[sex]
		for strSlot, strMat in pairs(tMdl.submatSlots) do
			local id = ent:GetSubMaterialIdByName(strMat)
			if id then ent:SetSubMaterial(id, clothes[tbl.AClothes[strSlot]] or clothes.normal) end
		end
	end

	for i, strMat in ipairs(ent:GetMaterials()) do
		local faces = APmodule.FacemapsSlots[strMat]
		if faces and faces[tbl.AFacemap] then ent:SetSubMaterial(i - 1, faces[tbl.AFacemap]) end
	end

	for _, group in ipairs(ent:GetBodyGroups()) do
		local options = APmodule.Bodygroups[group.name]
		local chosen = options and options[sex][tbl.ABodygroups[group.name]]
		ent:SetBodygroup(group.id, chosen and table.KeyFromValue(group.submodels, chosen[1]) or 0)
	end
end

function ThatPlyIsFemale(ply)
	if not IsValid(ply) or not ply.GetModel then return false end
	local mdl = ply:GetModel()
	if ply.CahceModel == mdl then return ply.bSex end

	local subModels = ply:GetSubModels()
	if not subModels then return false end

	ply.CahceModel = mdl
	ply.bSex = false
	for _, sub in ipairs(subModels) do
		if sub.name == "models/m_anm.mdl" then break end
		if sub.name == "models/f_anm.mdl" then
			ply.bSex = true
			break
		end
	end

	return ply.bSex
end

local entmeta = FindMetaTable("Entity")

function entmeta:GetNameColor()
	if self:GetNWBool("HasNameColor") then return self:GetNWVector("NameColor") end
	if self.GetPlayerColor then
		local col = self:GetPlayerColor()
		if isvector(col) then return col end
	end
	return self:GetNWVector("PlayerColor", Vector(1, 1, 1))
end

function entmeta:GetSubMaterialIdByName(strName)
	for i, strMat in ipairs(self:GetMaterials()) do
		if strMat == strName then return i - 1 end
	end

	return false
end

local plymeta = FindMetaTable("Player")
function plymeta:GetSubMaterialSlots()
	local mdl = self:GetModel()
	local tMdl = APmodule.FuckYouModels[1][mdl] or APmodule.FuckYouModels[2][mdl]
	local slots = {}
	for _, strMat in pairs(tMdl and tMdl.submatSlots or {}) do
		slots[#slots + 1] = self:GetSubMaterialIdByName(strMat) or nil
	end

	return slots
end
