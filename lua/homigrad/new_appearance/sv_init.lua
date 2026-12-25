-- 
util.AddNetworkString("Get_Appearance")
util.AddNetworkString("OnlyGet_Appearance")
util.AddNetworkString("ZC_RequestPermamodelConfig")
util.AddNetworkString("ZC_SendPermamodelConfig")
hg.Appearance = hg.Appearance or {}
local APmodule = hg.Appearance

hg.PointShop = hg.PointShop or {}
local PSmodule = hg.PointShop

local PERMAMODEL_PDATA_KEY = "zcity_permamodel_enabled"
local PERMAMODEL_DEFAULT_MODEL = "models/player/kleiner.mdl"

local function CanUsePermamodel(ply)
    if !IsValid(ply) or !ply:IsPlayer() then return false end

    local ucl = ULib and ULib.ucl
    if !ucl or !ucl.query or !ucl.authed or !ucl.authed[ply:UniqueID()] then return false end

    return ucl.query(ply, "ulx permamodel") == true
end

local function LoadPermamodelPreference(ply)
    if !IsValid(ply) then return false end

    if ply.ZCPermamodelEnabled == nil then
        ply.ZCPermamodelEnabled = ply:GetPData(PERMAMODEL_PDATA_KEY, "0") == "1"
    end

    return ply.ZCPermamodelEnabled == true
end

local function FindPermamodelPath(selected)
    if !isstring(selected) then return end

    selected = string.Trim(selected)
    if selected == "" then return end

    local allModels = player_manager and player_manager.AllValidModels and player_manager.AllValidModels() or {}
    local modelPath = allModels[selected] or allModels[string.lower(selected)]

    if !modelPath then
        local selectedLower = string.lower(selected)

        for _, path in pairs(allModels) do
            if isstring(path) and string.lower(path) == selectedLower then
                modelPath = path
                break
            end
        end
    end

    if !isstring(modelPath) or modelPath == "" then return end
    if util.IsValidModel and !util.IsValidModel(modelPath) then return end

    return modelPath
end

local function GetFallbackPermamodel()
    if !util.IsValidModel or util.IsValidModel(PERMAMODEL_DEFAULT_MODEL) then
        return PERMAMODEL_DEFAULT_MODEL
    end

    local allModels = player_manager and player_manager.AllValidModels and player_manager.AllValidModels() or {}

    for _, path in pairs(allModels) do
        if isstring(path) and path ~= "" then
            return path
        end
    end

    return PERMAMODEL_DEFAULT_MODEL
end

local function SanitizeBodygroups(rawValue)
    if !isstring(rawValue) then return "" end

    rawValue = string.Trim(rawValue)
    if rawValue == "" then return "" end

    return (string.gsub(rawValue, "[^0-9]", ""))
end

local function ReadVectorFromString(rawValue, fallback)
    rawValue = isstring(rawValue) and rawValue or ""
    local values = {}

    for value in string.gmatch(rawValue, "[^%s]+") do
        values[#values + 1] = tonumber(value)
    end

    return Vector(
        math.Clamp(values[1] or fallback.x, 0, 1),
        math.Clamp(values[2] or fallback.y, 0, 1),
        math.Clamp(values[3] or fallback.z, 0, 1)
    )
end

local function ReadClientVector(ply, convarName, fallback)
    return ReadVectorFromString(ply:GetInfo(convarName) or "", fallback)
end

local function BuildPermamodelConfigFromUserInfo(ply)
    return {
        modelPath = FindPermamodelPath(ply:GetInfo("cl_playermodel")) or GetFallbackPermamodel(),
        skin = math.max(tonumber(ply:GetInfo("cl_playerskin")) or 0, 0),
        bodygroups = SanitizeBodygroups(ply:GetInfo("cl_playerbodygroups") or ""),
        playerColor = ReadClientVector(ply, "cl_playercolor", Vector(1, 1, 1)),
        weaponColor = ReadClientVector(ply, "cl_weaponcolor", Vector(0.3, 1, 2))
    }
end

local function NormalizePermamodelConfig(data, fallbackConfig)
    fallbackConfig = fallbackConfig or {}
    data = istable(data) and data or {}

    local config = {
        modelPath = FindPermamodelPath(data.model or data.modelPath or data.modelName) or fallbackConfig.modelPath or GetFallbackPermamodel(),
        skin = math.max(tonumber(data.skin) or fallbackConfig.skin or 0, 0),
        bodygroups = SanitizeBodygroups(data.bodygroups or data.bodygroup or "")
    }

    if config.bodygroups == "" then
        config.bodygroups = fallbackConfig.bodygroups or ""
    end

    config.playerColor = ReadVectorFromString(data.playerColor or "", fallbackConfig.playerColor or Vector(1, 1, 1))
    config.weaponColor = ReadVectorFromString(data.weaponColor or "", fallbackConfig.weaponColor or Vector(0.3, 1, 2))

    return config
end

local function GetPermamodelConfig(ply)
    local fallbackConfig = BuildPermamodelConfigFromUserInfo(ply)

    if !istable(ply.ZCPermamodelConfig) then
        return fallbackConfig
    end

    return NormalizePermamodelConfig(ply.ZCPermamodelConfig, fallbackConfig)
end

local function RequestPermamodelConfig(ply)
    if !IsValid(ply) or !ply:IsPlayer() then return end

    net.Start("ZC_RequestPermamodelConfig")
    net.Send(ply)
end

local function ApplyPermamodel(ply)
    if !IsValid(ply) then return end

    if !istable(ply.ZCPermamodelConfig) then
        RequestPermamodelConfig(ply)
    end

    local config = GetPermamodelConfig(ply)
    local modelPath = config.modelPath or GetFallbackPermamodel()

    util.PrecacheModel(modelPath)

    if ply:GetModel() ~= modelPath then
        ply:SetModel(modelPath)
    end

    local playerColor = config.playerColor or Vector(1, 1, 1)
    local weaponColor = config.weaponColor or Vector(0.3, 1, 2)

    if ply.SetPlayerColor then
        ply:SetPlayerColor(playerColor)
    end

    if ply.SetWeaponColor then
        ply:SetWeaponColor(weaponColor)
    end

    ply:SetNWVector("PlayerColor", playerColor)
    ply:SetNWString("PlayerName", ply:Nick())
    ply:SetNetVar("Accessories", {})
    ply:SetSubMaterial()
    ply:SetSkin(config.skin or 0)

    local bodygroups = config.bodygroups or ""
    if bodygroups ~= "" then
        ply:SetBodyGroups(bodygroups)
    else
        ply:SetBodyGroups("00000000000000000000")
    end

    ply.CurAppearance = nil
end

function APmodule.IsPermamodelEnabled(ply)
    return CanUsePermamodel(ply) and LoadPermamodelPreference(ply)
end

function APmodule.SetPermamodelEnabled(ply, enabled)
    if !CanUsePermamodel(ply) then return false end

    enabled = enabled == true
    ply.ZCPermamodelEnabled = enabled
    ply:SetPData(PERMAMODEL_PDATA_KEY, enabled and "1" or "0")

    if ply:Alive() then
        timer.Simple(0, function()
            if !IsValid(ply) then return end

            if enabled then
                ApplyPermamodel(ply)
            else
                ApplyAppearance(ply)
            end
        end)
    end

    return enabled
end

function APmodule.TogglePermamodel(ply)
    if !CanUsePermamodel(ply) then return false end

    return APmodule.SetPermamodelEnabled(ply, !APmodule.IsPermamodelEnabled(ply))
end

APmodule.CanUsePermamodel = CanUsePermamodel
APmodule.ApplyPermamodel = ApplyPermamodel

hook.Add("PlayerInitialSpawn", "ZC_Permamodel_LoadPreference", function(ply)
    LoadPermamodelPreference(ply)
    RequestPermamodelConfig(ply)
end)

net.Receive("ZC_SendPermamodelConfig", function(_, client)
    if !IsValid(client) or !client:IsPlayer() then return end

    client.ZCPermamodelConfig = NormalizePermamodelConfig(net.ReadTable(), BuildPermamodelConfigFromUserInfo(client))

    if APmodule.IsPermamodelEnabled(client) and client:Alive() then
        timer.Simple(0, function()
            if !IsValid(client) or !client:Alive() then return end
            if !APmodule.IsPermamodelEnabled(client) then return end

            ApplyPermamodel(client)
        end)
    end
end)

local function CheckAttachments(ply, tbl)
    if !ply:IsPlayer() or APmodule.GetAccessToAll(ply) then return end

    for i, uid in ipairs(tbl.AAttachments) do
        if PSmodule.Items[uid] and !ply:PS_HasItem(uid) then
            tbl.AAttachments[i] = "none"
            ply:ChatPrint(uid .. " - not bought, removed")
        elseif hg.Accessories[uid] and hg.Accessories[uid].disallowinappearance then
            tbl.AAttachments[i] = "none"
            ply:ChatPrint(uid .. " - is disallowed in default appearance, removed")
        end
    end

    local sex = APmodule.GetModelData(tbl.AModel).sex and 2 or 1
    for strGroup, strName in pairs(tbl.ABodygroups) do
        local option = APmodule.Bodygroups[strGroup][sex][strName]
        if PSmodule.Items[option.ID] and !ply:PS_HasItem(option.ID) then
            tbl.ABodygroups[strGroup] = nil
            ply:ChatPrint(strName .. " - not bought, removed")
        end
    end
end

local function ForceApplyAppearance(ply, tbl, noModelChange)
    if !istable(tbl) then return end
    APmodule.NormalizeAppearance(tbl)

    local tMdl = APmodule.GetModelData(tbl.AModel)
    local mdl = tMdl and tMdl.mdl or tbl.AModel -- the traitor suit uses the path of a model
    if mdl and mdl ~= ply:GetModel() and !noModelChange then
        ply:SetModel(mdl)
    end

    local clr = Vector(tbl.AColor.r / 255, tbl.AColor.g / 255, tbl.AColor.b / 255)
    if ply.SetPlayerColor then
        ply:SetPlayerColor(clr)
    end
    ply:SetNWVector("PlayerColor", clr)

    APmodule.DressEntity(ply, tbl)

    ply:SetNWString("Colthesmain", tbl.AClothes.main) -- the hood changes its color with the jacket
    ply:SetNWString("PlayerName", tbl.AName)
    ply:SetNetVar("Accessories", tbl.AAttachments)

    ply.CurAppearance = {}
    table.CopyFromTo(tbl, ply.CurAppearance)
end

local function WearAppearance(ply, tbl)
    CheckAttachments(ply, tbl)
    ForceApplyAppearance(ply, tbl)
end

APmodule.ForceApplyAppearance = ForceApplyAppearance

local function CopyAppearanceAccessories(value)
    if istable(value) then
        return table.Copy(value)
    end

    return value
end

local function AccessoriesStateEqual(a, b)
    if istable(a) or istable(b) then
        if !istable(a) or !istable(b) then return false end
        if table.Count(a) != table.Count(b) then return false end

        for key, value in pairs(a) do
            if b[key] != value then
                return false
            end
        end

        for key, value in pairs(b) do
            if a[key] != value then
                return false
            end
        end

        return true
    end

    return a == b
end

local function CaptureLateReplayState(ply)
    return {
        model = ply:GetModel(),
        className = ply.PlayerClassName or "",
        accessories = CopyAppearanceAccessories(ply:GetNetVar("Accessories", "none"))
    }
end

local function ClearLateReplayState(ply)
    ply.ZCLateAppearanceReplayState = nil
    ply.ZCLateAppearanceReplayExpires = nil
end

local function ShouldLateReplayCachedAppearance(ply)
    if !IsValid(ply) or !ply:IsPlayer() then return false end
    if APmodule.IsPermamodelEnabled(ply) then return false end
    if !ply:Alive() then return false end

    local state = ply.ZCLateAppearanceReplayState
    local expires = ply.ZCLateAppearanceReplayExpires or 0
    if !istable(state) or expires < CurTime() then
        ClearLateReplayState(ply)
        return false
    end

    if ply:GetModel() != state.model then
        ClearLateReplayState(ply)
        return false
    end

    if (ply.PlayerClassName or "") != (state.className or "") then
        ClearLateReplayState(ply)
        return false
    end

    if !AccessoriesStateEqual(ply:GetNetVar("Accessories", "none"), state.accessories) then
        ClearLateReplayState(ply)
        return false
    end

    return true
end

local tWaitResponse = {}

local function RoundAllowsRandomAppearance()
    local round = CurrentRound and CurrentRound()
    return round and round.name == "assassinsgreed"
end

local function GetStableAppearance(client, preferred)
    if istable(preferred) and APmodule.AppearanceValidater(preferred) then
        return table.Copy(preferred)
    end
    if istable(client.CachedAppearance) and APmodule.AppearanceValidater(client.CachedAppearance) then
        return table.Copy(client.CachedAppearance)
    end
    if istable(client.CurAppearance) and APmodule.AppearanceValidater(client.CurAppearance) then
        return table.Copy(client.CurAppearance)
    end
end

local function GetOrCreateStableAppearance(client, preferred)
    local appearance = GetStableAppearance(client, preferred)
    if appearance then return appearance end

    appearance = APmodule.GetRandomAppearance()
    client.CachedAppearance = table.Copy(appearance)

    return appearance
end

local function ApplyStableAppearance(client, preferred)
    local appearance = GetOrCreateStableAppearance(client, preferred)

    WearAppearance(client, appearance)
    return true
end

function ApplyAppearance(Client,tAppearance,bRandom,bResponeIsValid,bUseCahsed)
    if not IsValid(Client) then return end
    if APmodule.IsPermamodelEnabled(Client) then
        ApplyPermamodel(Client)
        return
    end

    local isBot = Client.IsBot and Client:IsBot()
    local isRagdoll = Client.IsRagdoll and Client:IsRagdoll()

    if isRagdoll or ((isBot or bRandom) and RoundAllowsRandomAppearance()) then
        ClearLateReplayState(Client)
        tAppearance = APmodule.GetRandomAppearance()
        WearAppearance(Client,tAppearance)
        return
    end
    if isBot then
        ApplyStableAppearance(Client, tAppearance)
        return
    end
    if bRandom then
        ApplyStableAppearance(Client, tAppearance)
        return
    end
    if bUseCahsed then
        net.Start("OnlyGet_Appearance")
        net.Send(Client)

        ApplyStableAppearance(Client, tAppearance)
        Client.ZCLateAppearanceReplayState = CaptureLateReplayState(Client)
        Client.ZCLateAppearanceReplayExpires = CurTime() + 5
        return
    end

    if !bResponeIsValid then
        tWaitResponse[Client] = CurTime() + 3
        net.Start("Get_Appearance")
        net.Send(Client)
    return end
    local responseDeadline = tWaitResponse[Client]
    if !responseDeadline then return end
    tWaitResponse[Client] = nil

    if responseDeadline < CurTime() then return end

    if !istable(tAppearance) or !APmodule.AppearanceValidater(tAppearance) then
        ApplyStableAppearance(Client)
        return
    end

    ClearLateReplayState(Client)
    Client.CachedAppearance = table.Copy(tAppearance)
    WearAppearance(Client,tAppearance)
end

net.Receive("Get_Appearance",function(len,client)
    local tAppearance = net.ReadTable()
    local bRandom = net.ReadBool()
    if !APmodule.AppearanceValidater(tAppearance) then bRandom = true end

    ApplyAppearance(client,tAppearance, table.IsEmpty(tAppearance) and true or bRandom,true)
end)

net.Receive("OnlyGet_Appearance",function(len,client)
    local tAppearance = net.ReadTable()
    if istable(tAppearance) and APmodule.AppearanceValidater(tAppearance) then
        client.CachedAppearance = table.Copy(tAppearance)
    elseif !GetStableAppearance(client) then
        client.CachedAppearance = nil
    end

    if !ShouldLateReplayCachedAppearance(client) then return end
    if !istable(client.CachedAppearance) or !APmodule.AppearanceValidater(client.CachedAppearance) then
        ClearLateReplayState(client)
        return
    end

    timer.Simple(0, function()
        if !ShouldLateReplayCachedAppearance(client) then return end
        if !istable(client.CachedAppearance) or !APmodule.AppearanceValidater(client.CachedAppearance) then
            ClearLateReplayState(client)
            return
        end

        ClearLateReplayState(client)
        WearAppearance(client, table.Copy(client.CachedAppearance))
    end)
end)

APmodule.ApplyAppearance = ApplyAppearance

-- Ragdoll apply
function ApplyAppearanceRagdoll(ent, ply)
    local Appearance = ply.CurAppearance
    if !Appearance then return end
    ent:SetNWString("PlayerName", ply:GetNWString("PlayerName", Appearance.AName))
    ent:SetNetVar("Accessories", ply:GetNetVar("Accessories",""))
    ent:SetNWString("Colthesmain", ply:GetNWString("Colthesmain", "normal"))
end

-- Sandbox applyApperance 
if engine.ActiveGamemode() == "sandbox" then
    hook.Add("PlayerSpawn","SetAppearance",function(ply)
        if OverrideSpawn then return end
        timer.Simple(0,function()
            ApplyAppearance(ply,nil,nil,nil,true)
            --ply.OldAppearance = false
        end)
    end)
end
