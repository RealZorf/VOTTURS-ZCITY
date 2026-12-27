-- uzelezz smart UwU
local TPIKBones = {
    "ValveBiped.Bip01_L_Wrist",
    "ValveBiped.Bip01_L_Ulna",
    "ValveBiped.Bip01_L_Hand",
    "ValveBiped.Bip01_L_Finger4",
    "ValveBiped.Bip01_L_Finger41",
    "ValveBiped.Bip01_L_Finger42",
    "ValveBiped.Bip01_L_Finger3",
    "ValveBiped.Bip01_L_Finger31",
    "ValveBiped.Bip01_L_Finger32",
    "ValveBiped.Bip01_L_Finger2",
    "ValveBiped.Bip01_L_Finger21",
    "ValveBiped.Bip01_L_Finger22",
    "ValveBiped.Bip01_L_Finger1",
    "ValveBiped.Bip01_L_Finger11",
    "ValveBiped.Bip01_L_Finger12",
    "ValveBiped.Bip01_L_Finger0",
    "ValveBiped.Bip01_L_Finger01",
    "ValveBiped.Bip01_L_Finger02",
    "ValveBiped.Bip01_R_Wrist",
    "ValveBiped.Bip01_R_Ulna",
    "ValveBiped.Bip01_R_Hand",
    "ValveBiped.Bip01_R_Finger4",
    "ValveBiped.Bip01_R_Finger41",
    "ValveBiped.Bip01_R_Finger42",
    "ValveBiped.Bip01_R_Finger3",
    "ValveBiped.Bip01_R_Finger31",
    "ValveBiped.Bip01_R_Finger32",
    "ValveBiped.Bip01_R_Finger2",
    "ValveBiped.Bip01_R_Finger21",
    "ValveBiped.Bip01_R_Finger22",
    "ValveBiped.Bip01_R_Finger1",
    "ValveBiped.Bip01_R_Finger11",
    "ValveBiped.Bip01_R_Finger12",
    "ValveBiped.Bip01_R_Finger0",
    "ValveBiped.Bip01_R_Finger01",
    "ValveBiped.Bip01_R_Finger02",
}

local TPIKBonesTranslate = {
    --["ValveBiped.Bip01_L_UpperArm"] = "ValveBiped.Bip01_L_UpperArm",
    --["ValveBiped.Bip01_L_Forearm"] = "ValveBiped.Bip01_L_Forearm",
    --["ValveBiped.Bip01_L_Ulna"] = "ValveBiped.Bip01_L_Ulna",
    --["ValveBiped.Bip01_L_Wrist"] = "ValveBiped.Bip01_L_Wrist",
    ["ValveBiped.Bip01_L_Hand"] = "ValveBiped.Bip01_L_Hand",
    ["ValveBiped.Bip01_L_Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["ValveBiped.Bip01_L_Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["ValveBiped.Bip01_L_Finger42"] = "ValveBiped.Bip01_L_Finger42",
    ["ValveBiped.Bip01_L_Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["ValveBiped.Bip01_L_Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["ValveBiped.Bip01_L_Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["ValveBiped.Bip01_L_Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["ValveBiped.Bip01_L_Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["ValveBiped.Bip01_L_Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["ValveBiped.Bip01_L_Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["ValveBiped.Bip01_L_Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["ValveBiped.Bip01_L_Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["ValveBiped.Bip01_L_Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["ValveBiped.Bip01_L_Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["ValveBiped.Bip01_L_Finger02"] = "ValveBiped.Bip01_L_Finger02",

    --["ValveBiped.Bip01_R_UpperArm"] = "ValveBiped.Bip01_R_UpperArm",
    --["ValveBiped.Bip01_R_Forearm"] = "ValveBiped.Bip01_R_Forearm",
    --["ValveBiped.Bip01_R_Ulna"] = "ValveBiped.Bip01_R_Ulna",
    --["ValveBiped.Bip01_R_Wrist"] = "ValveBiped.Bip01_R_Wrist",
    ["ValveBiped.Bip01_R_Hand"] = "ValveBiped.Bip01_R_Hand",
    ["ValveBiped.Bip01_R_Finger4"] = "ValveBiped.Bip01_R_Finger4",
    ["ValveBiped.Bip01_R_Finger41"] = "ValveBiped.Bip01_R_Finger41",
    ["ValveBiped.Bip01_R_Finger42"] = "ValveBiped.Bip01_R_Finger42",
    ["ValveBiped.Bip01_R_Finger3"] = "ValveBiped.Bip01_R_Finger3",
    ["ValveBiped.Bip01_R_Finger31"] = "ValveBiped.Bip01_R_Finger31",
    ["ValveBiped.Bip01_R_Finger32"] = "ValveBiped.Bip01_R_Finger32",
    ["ValveBiped.Bip01_R_Finger2"] = "ValveBiped.Bip01_R_Finger2",
    ["ValveBiped.Bip01_R_Finger21"] = "ValveBiped.Bip01_R_Finger21",
    ["ValveBiped.Bip01_R_Finger22"] = "ValveBiped.Bip01_R_Finger22",
    ["ValveBiped.Bip01_R_Finger1"] = "ValveBiped.Bip01_R_Finger1",
    ["ValveBiped.Bip01_R_Finger11"] = "ValveBiped.Bip01_R_Finger11",
    ["ValveBiped.Bip01_R_Finger12"] = "ValveBiped.Bip01_R_Finger12",
    ["ValveBiped.Bip01_R_Finger0"] = "ValveBiped.Bip01_R_Finger0",
    ["ValveBiped.Bip01_R_Finger01"] = "ValveBiped.Bip01_R_Finger01",
    ["ValveBiped.Bip01_R_Finger02"] = "ValveBiped.Bip01_R_Finger02",
}

local TPIKBonesRHDict = {
    ["ValveBiped.Bip01_R_Hand"] = "ValveBiped.Bip01_R_Hand",
    ["ValveBiped.Bip01_R_Finger4"] = "ValveBiped.Bip01_R_Finger4",
    ["ValveBiped.Bip01_R_Finger41"] = "ValveBiped.Bip01_R_Finger41",
    ["ValveBiped.Bip01_R_Finger42"] = "ValveBiped.Bip01_R_Finger42",
    ["ValveBiped.Bip01_R_Finger3"] = "ValveBiped.Bip01_R_Finger3",
    ["ValveBiped.Bip01_R_Finger31"] = "ValveBiped.Bip01_R_Finger31",
    ["ValveBiped.Bip01_R_Finger32"] = "ValveBiped.Bip01_R_Finger32",
    ["ValveBiped.Bip01_R_Finger2"] = "ValveBiped.Bip01_R_Finger2",
    ["ValveBiped.Bip01_R_Finger21"] = "ValveBiped.Bip01_R_Finger21",
    ["ValveBiped.Bip01_R_Finger22"] = "ValveBiped.Bip01_R_Finger22",
    ["ValveBiped.Bip01_R_Finger1"] = "ValveBiped.Bip01_R_Finger1",
    ["ValveBiped.Bip01_R_Finger11"] = "ValveBiped.Bip01_R_Finger11",
    ["ValveBiped.Bip01_R_Finger12"] = "ValveBiped.Bip01_R_Finger12",
    ["ValveBiped.Bip01_R_Finger0"] = "ValveBiped.Bip01_R_Finger0",
    ["ValveBiped.Bip01_R_Finger01"] = "ValveBiped.Bip01_R_Finger01",
    ["ValveBiped.Bip01_R_Finger02"] = "ValveBiped.Bip01_R_Finger02",
    ["R Hand"] = "ValveBiped.Bip01_R_Hand",
    ["R Finger0"] = "ValveBiped.Bip01_R_Finger0",
    ["R Finger01"] = "ValveBiped.Bip01_R_Finger01",
    ["R Finger02"] = "ValveBiped.Bip01_R_Finger02",
    ["R Finger1"] = "ValveBiped.Bip01_R_Finger1",
    ["R Finger11"] = "ValveBiped.Bip01_R_Finger11",
    ["R Finger12"] = "ValveBiped.Bip01_R_Finger12",
    ["R Finger2"] = "ValveBiped.Bip01_R_Finger2",
    ["R Finger21"] = "ValveBiped.Bip01_R_Finger21",
    ["R Finger22"] = "ValveBiped.Bip01_R_Finger22",
    ["R Finger3"] = "ValveBiped.Bip01_R_Finger3",
    ["R Finger31"] = "ValveBiped.Bip01_R_Finger31",
    ["R Finger32"] = "ValveBiped.Bip01_R_Finger32",
    ["R Finger4"] = "ValveBiped.Bip01_R_Finger4",
    ["R Finger41"] = "ValveBiped.Bip01_R_Finger41",
    ["R Finger42"] = "ValveBiped.Bip01_R_Finger42",
    ["Bip01 R Hand"] = "ValveBiped.Bip01_R_Hand",
    ["Bip01 R Finger0"] = "ValveBiped.Bip01_R_Finger0",
    ["Bip01 R Finger01"] = "ValveBiped.Bip01_R_Finger01",
    ["Bip01 R Finger02"] = "ValveBiped.Bip01_R_Finger02",
    ["Bip01 R Finger1"] = "ValveBiped.Bip01_R_Finger1",
    ["Bip01 R Finger11"] = "ValveBiped.Bip01_R_Finger11",
    ["Bip01 R Finger12"] = "ValveBiped.Bip01_R_Finger12",
    ["Bip01 R Finger2"] = "ValveBiped.Bip01_R_Finger2",
    ["Bip01 R Finger21"] = "ValveBiped.Bip01_R_Finger21",
    ["Bip01 R Finger22"] = "ValveBiped.Bip01_R_Finger22",
    ["Bip01 R Finger3"] = "ValveBiped.Bip01_R_Finger3",
    ["Bip01 R Finger31"] = "ValveBiped.Bip01_R_Finger31",
    ["Bip01 R Finger32"] = "ValveBiped.Bip01_R_Finger32",
    ["Bip01 R Finger4"] = "ValveBiped.Bip01_R_Finger4",
    ["Bip01 R Finger41"] = "ValveBiped.Bip01_R_Finger41",
    ["Bip01 R Finger42"] = "ValveBiped.Bip01_R_Finger42",
}

local TPIKBonesLHDict = {
    ["ValveBiped.Bip01_L_Hand"] = "ValveBiped.Bip01_L_Hand",
    ["ValveBiped.Bip01_L_Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["ValveBiped.Bip01_L_Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["ValveBiped.Bip01_L_Finger42"] = "ValveBiped.Bip01_L_Finger42",
    ["ValveBiped.Bip01_L_Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["ValveBiped.Bip01_L_Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["ValveBiped.Bip01_L_Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["ValveBiped.Bip01_L_Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["ValveBiped.Bip01_L_Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["ValveBiped.Bip01_L_Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["ValveBiped.Bip01_L_Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["ValveBiped.Bip01_L_Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["ValveBiped.Bip01_L_Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["ValveBiped.Bip01_L_Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["ValveBiped.Bip01_L_Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["ValveBiped.Bip01_L_Finger02"] = "ValveBiped.Bip01_L_Finger02",
    ["L Hand"] = "ValveBiped.Bip01_L_Hand",
    ["L Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["L Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["L Finger02"] = "ValveBiped.Bip01_L_Finger02",
    ["L Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["L Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["L Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["L Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["L Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["L Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["L Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["L Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["L Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["L Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["L Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["L Finger42"] = "ValveBiped.Bip01_L_Finger42",
    ["Bip01 L Hand"] = "ValveBiped.Bip01_L_Hand",
    ["Bip01 L Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["Bip01 L Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["Bip01 L Finger02"] = "ValveBiped.Bip01_L_Finger02",
    ["Bip01 L Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["Bip01 L Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["Bip01 L Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["Bip01 L Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["Bip01 L Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["Bip01 L Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["Bip01 L Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["Bip01 L Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["Bip01 L Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["Bip01 L Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["Bip01 L Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["Bip01 L Finger42"] = "ValveBiped.Bip01_L_Finger42",
}

local TPIKBonesRHDictTranslate = {
    ["ValveBiped.Bip01_R_Hand"] = "ValveBiped.Bip01_L_Hand",
    ["ValveBiped.Bip01_R_Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["ValveBiped.Bip01_R_Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["ValveBiped.Bip01_R_Finger42"] = "ValveBiped.Bip01_L_Finger42",
    ["ValveBiped.Bip01_R_Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["ValveBiped.Bip01_R_Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["ValveBiped.Bip01_R_Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["ValveBiped.Bip01_R_Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["ValveBiped.Bip01_R_Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["ValveBiped.Bip01_R_Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["ValveBiped.Bip01_R_Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["ValveBiped.Bip01_R_Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["ValveBiped.Bip01_R_Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["ValveBiped.Bip01_R_Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["ValveBiped.Bip01_R_Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["ValveBiped.Bip01_R_Finger02"] = "ValveBiped.Bip01_L_Finger02",
    ["R Hand"] = "ValveBiped.Bip01_L_Hand",
    ["R Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["R Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["R Finger02"] = "ValveBiped.Bip01_L_Finger02",
    ["R Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["R Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["R Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["R Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["R Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["R Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["R Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["R Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["R Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["R Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["R Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["R Finger42"] = "ValveBiped.Bip01_L_Finger42",
    ["Bip01 R Hand"] = "ValveBiped.Bip01_L_Hand",
    ["Bip01 R Finger0"] = "ValveBiped.Bip01_L_Finger0",
    ["Bip01 R Finger01"] = "ValveBiped.Bip01_L_Finger01",
    ["Bip01 R Finger02"] = "ValveBiped.Bip01_L_Finger02",
    ["Bip01 R Finger1"] = "ValveBiped.Bip01_L_Finger1",
    ["Bip01 R Finger11"] = "ValveBiped.Bip01_L_Finger11",
    ["Bip01 R Finger12"] = "ValveBiped.Bip01_L_Finger12",
    ["Bip01 R Finger2"] = "ValveBiped.Bip01_L_Finger2",
    ["Bip01 R Finger21"] = "ValveBiped.Bip01_L_Finger21",
    ["Bip01 R Finger22"] = "ValveBiped.Bip01_L_Finger22",
    ["Bip01 R Finger3"] = "ValveBiped.Bip01_L_Finger3",
    ["Bip01 R Finger31"] = "ValveBiped.Bip01_L_Finger31",
    ["Bip01 R Finger32"] = "ValveBiped.Bip01_L_Finger32",
    ["Bip01 R Finger4"] = "ValveBiped.Bip01_L_Finger4",
    ["Bip01 R Finger41"] = "ValveBiped.Bip01_L_Finger41",
    ["Bip01 R Finger42"] = "ValveBiped.Bip01_L_Finger42",
}

hg.TPIKBonesRHDict = TPIKBonesRHDict
hg.TPIKBonesLHDict = TPIKBonesLHDict
hg.TPIKBonesRHDictTranslate = TPIKBonesRHDictTranslate

hg.TPIKBones = TPIKBones
hg.TPIKBonesTranslate = TPIKBonesTranslate

hg.TPIKBonesOther = {
    "ValveBiped.Bip01_R_Clavicle",
    "ValveBiped.Bip01_R_UpperArm",
    "ValveBiped.Bip01_R_Forearm",
    "ValveBiped.Bip01_L_Clavicle",
    "ValveBiped.Bip01_L_UpperArm",
    "ValveBiped.Bip01_L_Forearm"
}

local TPIKBonesRH = {
    "ValveBiped.Bip01_R_Hand",
    "ValveBiped.Bip01_R_Finger4",
    "ValveBiped.Bip01_R_Finger41",
    "ValveBiped.Bip01_R_Finger42",
    "ValveBiped.Bip01_R_Finger3",
    "ValveBiped.Bip01_R_Finger31",
    "ValveBiped.Bip01_R_Finger32",
    "ValveBiped.Bip01_R_Finger2",
    "ValveBiped.Bip01_R_Finger21",
    "ValveBiped.Bip01_R_Finger22",
    "ValveBiped.Bip01_R_Finger1",
    "ValveBiped.Bip01_R_Finger11",
    "ValveBiped.Bip01_R_Finger12",
    "ValveBiped.Bip01_R_Finger0",
    "ValveBiped.Bip01_R_Finger01",
    "ValveBiped.Bip01_R_Finger02",
}

hg.TPIKBonesRH = TPIKBonesRH

local TPIKBonesLH = {
    "ValveBiped.Bip01_L_Hand",
    "ValveBiped.Bip01_L_Finger4",
    "ValveBiped.Bip01_L_Finger41",
    "ValveBiped.Bip01_L_Finger42",
    "ValveBiped.Bip01_L_Finger3",
    "ValveBiped.Bip01_L_Finger31",
    "ValveBiped.Bip01_L_Finger32",
    "ValveBiped.Bip01_L_Finger2",
    "ValveBiped.Bip01_L_Finger21",
    "ValveBiped.Bip01_L_Finger22",
    "ValveBiped.Bip01_L_Finger1",
    "ValveBiped.Bip01_L_Finger11",
    "ValveBiped.Bip01_L_Finger12",
    "ValveBiped.Bip01_L_Finger0",
    "ValveBiped.Bip01_L_Finger01",
    "ValveBiped.Bip01_L_Finger02",
}

hg.TPIKBonesLH = TPIKBonesLH

local math, Vector, Angle, util, IsValid, CurTime, game, FrameTime, LerpAngle = math, Vector, Angle, util, IsValid, CurTime, game, FrameTime, LerpAngle
local math_Clamp = math.Clamp
local function getTPIKBoneCache(ent)
    if not IsValid(ent) or not ent.LookupBone then return end

    local model = ent.GetModel and ent:GetModel() or ""
    local boneCount = ent:GetBoneCount()
    local creationID = ent.GetCreationID and ent:GetCreationID() or ent:EntIndex()
    if ent.ZCTPIKBoneCacheModel ~= model or ent.ZCTPIKBoneCacheCount ~= boneCount or ent.ZCTPIKBoneCacheCreationID ~= creationID then
        ent.ZCTPIKBoneCacheModel = model
        ent.ZCTPIKBoneCacheCount = boneCount
        ent.ZCTPIKBoneCacheCreationID = creationID
        ent.ZCTPIKBoneCacheValidateAt = 0
        ent.ZCTPIKBoneCache = {}
    end

    local cache = ent.ZCTPIKBoneCache
    if (ent.ZCTPIKBoneCacheValidateAt or 0) <= CurTime() then
        ent.ZCTPIKBoneCacheValidateAt = CurTime() + 1
        for cachedName, cachedBone in pairs(cache) do
            if cachedBone ~= false and (cachedBone < 0 or cachedBone >= boneCount or ent:GetBoneName(cachedBone) ~= cachedName) then
                table.Empty(cache)
                break
            end
        end
    end

    return cache
end

local function cachedLookupBone(ent, boneName, cache)
    cache = cache or getTPIKBoneCache(ent)
    if not cache then return end

    local bone = cache[boneName]
    if bone == nil then
        bone = ent:LookupBone(boneName)
        cache[boneName] = bone or false
    end

    return bone == false and nil or bone
end

local developer = GetConVar("developer")

local PrikolModel = {
    ["models/male_09.mdl"] = true,
    ["models/player/zcity/male_04.mdl"] = true
}

local vecUpX, vecUpZ, vecUpY, vecZero, angZero = Vector(1, 0, 0), Vector(0, 0, 1), Vector(0, 1, 0), Vector(0, 0, 0), Angle(0, 0, 0)
function hg._DeprecatedDoTPIK(ply, ent, rhmat, lhmat)
    local ent = IsValid(ent) and ent or ply
    ply.lastTPIK = ply.lastTPIK or SysTime()
    local dt = SysTime() - ply.lastTPIK
    
    local shouldfullupdate = true
    if dt > 0.01 then
        ply.lastTPIK = SysTime()

        shouldfullupdate = true
    end

    local ply_spine_index = ply:LookupBone("ValveBiped.Bip01_Spine4")
    if !ply_spine_index then return end
    local ply_spine_matrix = ent:GetBoneMatrix(ply_spine_index)

    local ply_head_index = ply:LookupBone("ValveBiped.Bip01_Head1")
    if !ply_head_index then return end
    local ply_head_matrix = ent:GetBoneMatrix(ply_head_index)

	local self = ply:GetActiveWeapon()
    local lhik2 = ((IsValid(self) and self.lhandik) or ply:InVehicle()) and hg.CanUseLeftHand(ply)
    local rhik2 = ((IsValid(self) and self.rhandik) or ply:InVehicle()) and hg.CanUseRightHand(ply)
    
    ply.lerp_lh = LerpFT(0.1, ply.lerp_lh or 1, lhik2 and 1 or 0.001)
    ply.lerp_rh = LerpFT(0.1, ply.lerp_rh or 1, rhik2 and 1 or 0.001)
    
    local rhik = ply.lerp_rh > 0.01
    local lhik = ply.lerp_lh > 0.01
    
    if not rhik and not lhik then return end

    local ply_l_upperarm_index = ply:LookupBone("ValveBiped.Bip01_L_UpperArm")
    local ply_r_upperarm_index = ply:LookupBone("ValveBiped.Bip01_R_UpperArm")
    local ply_l_forearm_index = ply:LookupBone("ValveBiped.Bip01_L_Forearm")
    local ply_r_forearm_index = ply:LookupBone("ValveBiped.Bip01_R_Forearm")
    local ply_l_hand_index = ply:LookupBone("ValveBiped.Bip01_L_Hand")
    local ply_r_hand_index = ply:LookupBone("ValveBiped.Bip01_R_Hand")

    if !ply_l_upperarm_index then return end
    if !ply_r_upperarm_index then return end
    if !ply_l_forearm_index then return end
    if !ply_r_forearm_index then return end
    if !ply_l_hand_index then return end
    if !ply_r_hand_index then return end

    local eyepos, eyeang = ply:EyePos(), ply:GetAimVector():Angle()
    local headpos = ply_head_matrix:GetTranslation()

    local ply_r_upperarm_matrix = ent:GetBoneMatrix(ply_r_upperarm_index)
    local ply_r_forearm_matrix = ent:GetBoneMatrix(ply_r_forearm_index)
    local ply_r_hand_matrix = ent:GetBoneMatrix(ply_r_hand_index)
    
    local ply_l_upperarm_matrix = ent:GetBoneMatrix(ply_l_upperarm_index)
    local ply_l_forearm_matrix = ent:GetBoneMatrix(ply_l_forearm_index)
    local ply_l_hand_matrix = ent:GetBoneMatrix(ply_l_hand_index)

    if not ply_r_hand_matrix or not ply_l_hand_matrix then return end

    local limblength = ply:BoneLength(ply_l_forearm_index)
    local limblength2 = ply:BoneLength(ply_l_upperarm_index)
    if !limblength or limblength == 0 then limblength = 12 end

    local r_upperarm_length = limblength
    local r_forearm_length = limblength
    local l_upperarm_length = limblength
    local l_forearm_length = limblength

    local ply_r_upperarm_pos, ply_r_forearm_pos, ply_r_upperarm_angle, ply_r_forearm_angle

    if not rhik2 then
        local lpos, _ = WorldToLocal(ply_r_hand_matrix:GetTranslation(), angle_zero, eyepos, eyeang)
        ply.last_rh_pos = lpos

        if ply.last_rh_pos2 then
            local pos, _ = LocalToWorld(ply.last_rh_pos2, angle_zero, eyepos, eyeang)
            ply_r_hand_matrix:SetTranslation(Lerp(ply.lerp_rh, ply_r_hand_matrix:GetTranslation(), pos))
        end
    else
        local lpos, _ = WorldToLocal(ply_r_hand_matrix:GetTranslation(), angle_zero, eyepos, eyeang)
        ply.last_rh_pos2 = lpos
        
        if ply.last_rh_pos then
            local pos, _ = LocalToWorld(ply.last_rh_pos, angle_zero, eyepos, eyeang)
            ply_r_hand_matrix:SetTranslation(Lerp(ply.lerp_rh, pos, ply_r_hand_matrix:GetTranslation()))
        end
    end

    local r_arm_startingpos = ply_r_upperarm_matrix:GetTranslation()
    local offset = vector_origin
    local r_arm_endpos = ply_r_hand_matrix:GetTranslation() + offset
    
    local angasd = ent:GetBoneMatrix(ent:LookupBone("ValveBiped.Bip01_Head1")):GetAngles()
    angasd:RotateAroundAxis(angasd:Up(), -90)
    angasd:RotateAroundAxis(angasd:Forward(), -90)
    --debugoverlay.Line(r_arm_startingpos + vector_up * 10, r_arm_startingpos + vector_up * 10 + angasd:Right() * 10, 1, color_white)
    --local _, angasd = LocalToWorld(vector_origin, Angle(180, 90, 90), vector_origin, angasd)
    if shouldfullupdate or !ply.ply_r_upperarm_pos then
        ply_r_upperarm_pos, ply_r_forearm_pos, ply_r_upperarm_angle, ply_r_forearm_angle = hg.Solve2PartIK(r_arm_startingpos, r_arm_endpos, r_upperarm_length, r_forearm_length, ply_r_upperarm_matrix, ply_r_hand_matrix, -1, ply_spine_matrix, angasd, ply_r_hand_matrix:GetAngles())

        ply.ply_r_upperarm_pos, ply.ply_r_upperarm_angle = WorldToLocal(ply_r_upperarm_pos, ply_r_upperarm_angle, headpos, eyeang)
        ply.ply_r_forearm_pos, ply.ply_r_forearm_angle = WorldToLocal(ply_r_forearm_pos, ply_r_forearm_angle, headpos, eyeang)
    else
        ply_r_upperarm_pos, ply_r_upperarm_angle = LocalToWorld(ply.ply_r_upperarm_pos, ply.ply_r_upperarm_angle, headpos, eyeang)
        ply_r_forearm_pos, ply_r_forearm_angle = LocalToWorld(ply.ply_r_forearm_pos, ply.ply_r_forearm_angle, headpos, eyeang)
    end
    ply_r_forearm_angle:RotateAroundAxis(ply_r_forearm_angle:Forward(), -45)

    ply_r_upperarm_matrix:SetAngles(LerpAngle(ply.lerp_rh, ply_r_upperarm_matrix:GetAngles(), ply_r_upperarm_angle))
    ply_r_forearm_matrix:SetAngles(LerpAngle(ply.lerp_rh, ply_r_forearm_matrix:GetAngles(), ply_r_forearm_angle))
    ply_r_forearm_matrix:SetTranslation(LerpVector(ply.lerp_rh, ply_r_forearm_matrix:GetTranslation(), ply_r_upperarm_pos))

    if rhik then
        hg.bone_apply_matrix(ent, ply_r_upperarm_index, ply_r_upperarm_matrix, ply_r_forearm_index)
        hg.bone_apply_matrix(ent, ply_r_forearm_index, ply_r_forearm_matrix, ply_r_hand_index)
        ply_r_hand_matrix:SetTranslation(ply_r_forearm_pos - offset)
        hg.bone_apply_matrix(ent, ply_r_hand_index, ply_r_hand_matrix)

        if IsValid(ply.OldRagdoll) then
            hg.bone_apply_matrix(ply, ply_r_upperarm_index, ply_r_upperarm_matrix, ply_r_forearm_index)
            hg.bone_apply_matrix(ply, ply_r_forearm_index, ply_r_forearm_matrix, ply_r_hand_index)
            hg.bone_apply_matrix(ply, ply_r_hand_index, ply_r_hand_matrix)
        end

        local wrst = ent:LookupBone("ValveBiped.Bip01_R_Wrist")
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            wmat:SetAngles(ply_r_forearm_angle)
            ent:SetBoneMatrix(wrst, wmat)
        end
 
        local wrst = ent:LookupBone("ValveBiped.Bip01_R_Ulna")
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            wmat:SetAngles(ply_r_forearm_angle)
            ent:SetBoneMatrix(wrst, wmat)
        end
    end

    local ply_l_upperarm_pos, ply_l_forearm_pos, ply_l_upperarm_angle, ply_l_forearm_angle

    if not lhik2 or ply.pullingTowards then
        local lpos, _ = WorldToLocal(ply_l_hand_matrix:GetTranslation(), angle_zero, eyepos, eyeang)
        ply.last_lh_pos = lpos
        
        if ply.last_lh_pos2 then
            local pos, _ = LocalToWorld(ply.last_lh_pos2, angle_zero, eyepos, eyeang)
            
            local lerp = ply.lerp_lh
            
            if ply.pullingTowards then
                if not IsValid(self) or not self.GetWM or not IsValid(self:GetWM()) || self != ply.pullingTowardsWeapon || (ply.pullingTowardsStart and ((ply.pullingTowardsStart + ply.pullingTowardsTime) < CurTime())) then
                    if ply.pullingTowardsCallback and IsValid(self) and self.GetWM and IsValid(self:GetWM()) and self == ply.pullingTowardsWeapon then
                        ply.pullingTowardsCallback(self)
                        ply.pullingTowardsCallback = nil
                    end

                    ply.pullingTowards = nil
                    ply.pullingTowardsStart = nil
                    ply.pullingTowardsTime = nil
                    ply.pullingTowardsWeapon = nil

                    if IsValid(ply.pullingTowardsModel) then
                        ply.pullingTowardsModel:Remove()
                    end

                    ply.pullingTowardsModel = nil
                    ply.pullingTowardsOffsets = nil
                else
                    lerp = math.ease.InOutSine(1 - math.abs(((ply.pullingTowardsStart + ply.pullingTowardsTime - CurTime()) / ply.pullingTowardsTime) * 2 - 1))
                    
                    local spine2Bone = cachedLookupBone(ent, "ValveBiped.Bip01_Spine2")
                    local spine2Matrix = spine2Bone and ent:GetBoneMatrix(spine2Bone)
                    local pullBone = ply.pullingTowards and cachedLookupBone(ent, ply.pullingTowards)
                    local pullMatrix = pullBone and ent:GetBoneMatrix(pullBone)
                    if not spine2Matrix or not pullMatrix then return end

                    local ang = spine2Matrix:GetAngles()
                    ang:RotateAroundAxis(ang:Right(), -90)
                    ang:RotateAroundAxis(ang:Up(), 90)
                    ang:RotateAroundAxis(ang:Right(), -30)

                    local pullAng = pullMatrix:GetAngles()
                    local pullTarget = pullMatrix:GetTranslation() + pullAng:Right() * -4 + pullAng:Up() * 5
                    ply_l_hand_matrix:SetTranslation(LerpVector(lerp, ply_l_hand_matrix:GetTranslation(), pullTarget or pos))
                    ply_l_hand_matrix:SetAngles(LerpAngle(math.min(lerp * 2,1), ply_l_hand_matrix:GetAngles(), ang))

                    if ((((ply.pullingTowardsStart + ply.pullingTowardsTime - CurTime()) / ply.pullingTowardsTime) * 2 - 1) < 0) then-- || ply.pullingMagNow then
                        if IsValid(ply.pullingTowardsModel) and ply.pullingTowardsOffsets then
                            local pos2, ang2 = LocalToWorld(ply.pullingTowardsOffsets[1], ply.pullingTowardsOffsets[2], ply_l_hand_matrix:GetTranslation(), ply_l_hand_matrix:GetAngles())
                            local lerp = math.max(((((1 - (ply.pullingTowardsStart + ply.pullingTowardsTime - CurTime()) / ply.pullingTowardsTime)) - 0.5) * 2 - 0.6) / 0.4,0)
                            
                            local wm = self:GetWM()
                            local pullOffsetMatrix = IsValid(wm) and wm:GetBoneMatrix(ply.pullingTowardsOffsets[3]) or nil
                            if pullOffsetMatrix then
                                local pos1, ang1 = LocalToWorld(ply.pullingTowardsOffsets[4], ply.pullingTowardsOffsets[5], pullOffsetMatrix:GetTranslation(), pullOffsetMatrix:GetAngles())
                                ang1:RotateAroundAxis(ang1:Up(),-90)
                                
                                local pos = LerpVector(lerp, pos2, pos1)
                                local ang = LerpAngle(lerp, ang2, ang1)
                                
                                ply.pullingTowardsModel:SetPos(pos)
                                ply.pullingTowardsModel:SetAngles(ang)
                                ply.pullingTowardsModel:DrawModel()
                            end
                        end
                    end
                end
            else
                local pos, _ = LocalToWorld(ply.last_lh_pos2, angle_zero, eyepos, eyeang)
                ply_l_hand_matrix:SetTranslation(Lerp(ply.lerp_lh, ply_l_hand_matrix:GetTranslation(), pos))
            end
        end
    else
        local lpos, _ = WorldToLocal(ply_l_hand_matrix:GetTranslation(), angle_zero, eyepos, eyeang)
        ply.last_lh_pos2 = lpos
        
        if ply.last_lh_pos then
            local pos, _ = LocalToWorld(ply.last_lh_pos, angle_zero, eyepos, eyeang)
            ply_l_hand_matrix:SetTranslation(LerpVector(ply.lerp_lh, pos, ply_l_hand_matrix:GetTranslation()))
        end
    end

    if IsValid(self.OwOmodel) and developer:GetBool() and lply:IsSuperAdmin() and self.lmagpos3 then
        local hand = ply_l_hand_matrix
        local pos, ang = LocalToWorld(self.lmagpos3, self.lmagang3, hand:GetTranslation(), hand:GetAngles())
        self.OwOmodel:SetPos(pos)
        self.OwOmodel:SetAngles(ang)
        self.OwOmodel:SetupBones()
        self.OwOmodel:DrawModel()
    end

    local l_arm_startingpos = ply_l_upperarm_matrix:GetTranslation()
    
    local offset = vector_origin
    local l_arm_endpos = ply_l_hand_matrix:GetTranslation() + offset
    
    if shouldfullupdate or !ply.ply_l_upperarm_pos then
        ply_l_upperarm_pos, ply_l_forearm_pos, ply_l_upperarm_angle, ply_l_forearm_angle = hg.Solve2PartIK(l_arm_startingpos, l_arm_endpos, l_upperarm_length, l_forearm_length, ply_l_upperarm_matrix, ply_l_hand_matrix, 1, ply_spine_matrix, angasd, ply_l_hand_matrix:GetAngles())

        ply.ply_l_upperarm_pos, ply.ply_l_upperarm_angle = WorldToLocal(ply_l_upperarm_pos, ply_l_upperarm_angle, headpos, eyeang)
        ply.ply_l_forearm_pos, ply.ply_l_forearm_angle = WorldToLocal(ply_l_forearm_pos, ply_l_forearm_angle, headpos, eyeang)
    else
        ply_l_upperarm_pos, ply_l_upperarm_angle = LocalToWorld(ply.ply_l_upperarm_pos, ply.ply_l_upperarm_angle, headpos, eyeang)
        ply_l_forearm_pos, ply_l_forearm_angle = LocalToWorld(ply.ply_l_forearm_pos, ply.ply_l_forearm_angle, headpos, eyeang)
    end
    ply_l_forearm_angle:RotateAroundAxis(ply_l_forearm_angle:Forward(), -45)
    if PrikolModel[ply:GetModel()] and ply:GetBodygroup(4) == 1 then
        local prikolAng = ply_l_hand_matrix:GetAngles()
        prikolAng[1] = 0
        prikolAng[2] = 0
        prikolAng[3] =  math.max(prikolAng[3],0)  
        ply_l_forearm_angle = ply_l_forearm_angle + prikolAng * 1.5
        ply_l_upperarm_angle = ply_l_upperarm_angle + prikolAng * 1
    end
    
    ply_l_upperarm_matrix:SetAngles(LerpAngle(ply.lerp_lh, ply_l_upperarm_matrix:GetAngles(), ply_l_upperarm_angle))
    ply_l_forearm_matrix:SetAngles(LerpAngle(ply.lerp_lh, ply_l_forearm_matrix:GetAngles(), ply_l_forearm_angle))
    ply_l_forearm_matrix:SetTranslation(LerpVector(ply.lerp_lh, ply_l_forearm_matrix:GetTranslation(), ply_l_upperarm_pos))

    --debugoverlay.Line(l_arm_startingpos, ply_l_upperarm_pos, 1, color_white)
    --debugoverlay.Line(ply_l_upperarm_pos, ply_l_forearm_pos, 1, color_white)

    if lhik then
        hg.bone_apply_matrix(ent, ply_l_upperarm_index, ply_l_upperarm_matrix, ply_l_forearm_index)
        hg.bone_apply_matrix(ent, ply_l_forearm_index, ply_l_forearm_matrix, ply_l_hand_index)
        ply_l_hand_matrix:SetTranslation(ply_l_forearm_pos - offset)
        hg.bone_apply_matrix(ent, ply_l_hand_index, ply_l_hand_matrix)
        
        if IsValid(ply.OldRagdoll) then
            hg.bone_apply_matrix(ply, ply_l_upperarm_index, ply_l_upperarm_matrix, ply_l_forearm_index)
            hg.bone_apply_matrix(ply, ply_l_forearm_index, ply_l_forearm_matrix, ply_l_hand_index)
            hg.bone_apply_matrix(ply, ply_l_hand_index, ply_l_hand_matrix)
        end

        local wrst = ent:LookupBone("ValveBiped.Bip01_L_Wrist")
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            wmat:SetAngles(ply_l_forearm_angle)
            ent:SetBoneMatrix(wrst, wmat)
        end

        local wrst = ent:LookupBone("ValveBiped.Bip01_L_Ulna")
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
           wmat:SetAngles(ply_l_forearm_angle)
           ent:SetBoneMatrix(wrst, wmat)
        end
    end

    self.lhandik = false
    self.rhandik = false
end

local cached_huy = {}

--local hg_coolgloves = ConVarExists("hg_coolgloves") and GetConVar("hg_coolgloves") or CreateClientConVar("hg_coolgloves", 0, true, false, "Enable cool gloves (only firstperson) (laggy)", 0, 1)
--local hg_change_gloves = ConVarExists("hg_change_gloves") and GetConVar("hg_change_gloves") or CreateClientConVar("hg_change_gloves", 1, true, false, "Change cool gloves model (only with hg_coolgloves enabled)", 0, 5)

local vector_small = Vector(0,0,0)
local vector_small2 = Vector(0.001,0.001,0.001)

--[[local gloves = {
	[0] = Model("models/weapons/c_arms_citizen.mdl"),
	[1] = Model("models/weapons/c_arms_combine.mdl"),
	[2] = Model("models/epangelmatikes/e3_elite_suit.mdl"),
	[3] = Model("models/pms/quantum_break/characters/operators/monarchoperator01playermodel.mdl"),
	[4] = Model("models/kuma96/gta5_splintercell/gta5_splintercell_pm.mdl"),
	[5] = Model("models/blacklist/spy1.mdl"),
}

for k, v in ipairs(gloves) do
	util.PrecacheModel(v)
end

local blackmans = {
	["models/player/corpse1.mdl"] = true,
	["models/player/group01/female_03.mdl"] = true,
	["models/player/group01/male_01.mdl"] = true,
	["models/player/group01/male_03.mdl"] = true,
	["models/player/group03/male_01.mdl"] = true,
	["models/player/group03/male_03.mdl"] = true,
	["models/player/group03m/male_01.mdl"] = true,
	["models/player/group03m/male_03.mdl"] = true,
	["models/monolithservers/mpd/male_01.mdl"] = true,
	["models/monolithservers/mpd/male_03.mdl"] = true,
	["models/monolithservers/mpd/female_03.mdl"] = true,
}]]

local hg, LocalToWorld = hg, LocalToWorld
local durachok = "models/epangelmatikes/e3_elite_suit.mdl"
local TPIK_SOLVER_VERSION = 4
local tpikRemoteNearFPS = CreateClientConVar("hg_tpik_remote_near_fps", "30", true, false, "Remote TPIK solve rate at close range.", 1, 120)
local tpikRemoteMidFPS = CreateClientConVar("hg_tpik_remote_mid_fps", "20", true, false, "Remote TPIK solve rate at medium range.", 1, 120)
local tpikRemoteFarFPS = CreateClientConVar("hg_tpik_remote_far_fps", "10", true, false, "Remote TPIK solve rate at long range.", 1, 120)
local tpikRemoteNearDistance = CreateClientConVar("hg_tpik_remote_near_distance", "384", true, false, "Close-range boundary for remote TPIK solving.", 64, 2048)
local tpikRemoteMidDistance = CreateClientConVar("hg_tpik_remote_mid_distance", "768", true, false, "Medium-range boundary for remote TPIK solving.", 64, 4096)
local tpikViewFrame = -1
local tpikViewOrigin = Vector()
local tpikConfigFrame = -1
local tpikNearDistance = 384
local tpikMidDistance = 768
local tpikHysteresis = 64
local tpikNearInterval = 1 / 30
local tpikMidInterval = 1 / 20
local tpikFarInterval = 1 / 10

local function updateTPIKConfig()
    local frame = FrameNumber()
    if tpikConfigFrame == frame then return end

    tpikConfigFrame = frame
    tpikNearDistance = tpikRemoteNearDistance:GetFloat()
    tpikMidDistance = math.max(tpikRemoteMidDistance:GetFloat(), tpikNearDistance)
    tpikHysteresis = math.min(64, math.max((tpikMidDistance - tpikNearDistance) * 0.2, 16))
    tpikNearInterval = 1 / tpikRemoteNearFPS:GetFloat()
    tpikMidInterval = 1 / tpikRemoteMidFPS:GetFloat()
    tpikFarInterval = 1 / tpikRemoteFarFPS:GetFloat()
end

local function getTPIKViewOrigin()
    local frame = FrameNumber()
    if tpikViewFrame == frame then return tpikViewOrigin end

    tpikViewFrame = frame
    local view = render.GetViewSetup(true)
    if view and isvector(view.origin) then
        tpikViewOrigin:Set(view.origin)
    elseif IsValid(lply) then
        tpikViewOrigin:Set(lply:EyePos())
    end

    return tpikViewOrigin
end

local function getTPIKSolveInterval(ply, ent)
    if not IsValid(lply) then return 0, false end

    local spectated = lply:GetNWEntity("spect")
    local observed = lply:GetObserverTarget()
    if ply == lply or ply == spectated or ply == observed or ent == observed then return 0, false end

    updateTPIKConfig()
    local distanceSqr = ent:GetPos():DistToSqr(getTPIKViewOrigin())
    local previousTier = ply.ZCTPIKDistanceTier
    local tier = previousTier

    if tier == 1 then
        local threshold = tpikNearDistance + tpikHysteresis
        if distanceSqr > threshold * threshold then tier = 2 end
    elseif tier == 2 then
        local nearThreshold = math.max(tpikNearDistance - tpikHysteresis, 0)
        local farThreshold = tpikMidDistance + tpikHysteresis
        if distanceSqr < nearThreshold * nearThreshold then
            tier = 1
        elseif distanceSqr > farThreshold * farThreshold then
            tier = 3
        end
    elseif tier == 3 then
        local threshold = math.max(tpikMidDistance - tpikHysteresis, 0)
        if distanceSqr < threshold * threshold then tier = 2 end
    else
        tier = distanceSqr <= tpikNearDistance * tpikNearDistance and 1 or distanceSqr <= tpikMidDistance * tpikMidDistance and 2 or 3
    end

    ply.ZCTPIKDistanceTier = tier
    local changed = previousTier ~= nil and previousTier ~= tier
    if tier == 1 then return tpikNearInterval, changed end
    if tier == 2 then return tpikMidInterval, changed end
    return tpikFarInterval, changed
end

local function sampleInterpolationLocal(state, index, now, out)
    local from = state.from[index]
    local target = state.target[index]
    if not from or not target then return end

    local duration = state.duration or 0
    local alpha = duration > 0 and math.Clamp((now - (state.started or now)) / duration, 0, 1) or 1
    out = out or Vector()
    out.x = Lerp(alpha, from.x, target.x)
    out.y = Lerp(alpha, from.y, target.y)
    out.z = Lerp(alpha, from.z, target.z)
    return out
end

local function setInterpolationTarget(ply, key, segments, rootPos, rootAng, now, duration)
    local state = ply[key]
    if not state then
        state = {from = {}, target = {}, sample = {}, display = {}}
        ply[key] = state
    end

    for i = 1, 3 do
        local localPos = WorldToLocal(segments[i].Pos, angle_zero, rootPos, rootAng)
        local current = state.sample[i] or Vector()
        state.sample[i] = current

        if state.target[i] then
            sampleInterpolationLocal(state, i, now, current)
        else
            current:Set(localPos)
        end

        state.from[i] = state.from[i] or Vector()
        state.target[i] = state.target[i] or Vector()
        state.from[i]:Set(current)
        state.target[i]:Set(localPos)
    end

    state.started = now
    state.duration = duration
end

local function restoreSolverTarget(ply, key, segments, rootPos, rootAng)
    local state = ply[key]
    if not state then return end

    for i = 1, 3 do
        local target = state.target[i]
        if target then
            local worldPos = LocalToWorld(target, angle_zero, rootPos, rootAng)
            segments[i].Pos = worldPos
        end
    end
end

local function getInterpolatedSegments(ply, key, source, rootPos, rootAng, now)
    local state = ply[key]
    if not state then return source end

    for i = 1, 3 do
        local localPos = state.sample[i] or Vector()
        state.sample[i] = localPos
        if sampleInterpolationLocal(state, i, now, localPos) then
            local worldPos = LocalToWorld(localPos, angle_zero, rootPos, rootAng)
            local segment = state.display[i] or {}
            state.display[i] = segment
            segment.Pos = worldPos
            segment.Len = source[i].Len
        end
    end

    return state.display
end

local function handTargetJumped(ply, key, matrix)
    if not matrix then
        ply[key] = nil
        return false
    end

    local pos = matrix:GetTranslation()
    if not isvector(pos) then return false end

    local previous = ply[key]
    local jumped = previous and previous:DistToSqr(pos) > 24 * 24 or false
    if previous then
        previous:Set(pos)
    else
        ply[key] = Vector(pos.x, pos.y, pos.z)
    end

    return jumped
end

function hg.ResetTPIKState(ply)
    if not IsValid(ply) then return end

    ply.ZCTPIKBoneCache = nil
    ply.ZCTPIKBoneCacheModel = nil
    ply.ZCTPIKBoneCacheCount = nil
    ply.ZCTPIKBoneCacheCreationID = nil
    ply.ZCTPIKBoneCacheValidateAt = nil
    ply.lhold = nil
    ply.rhold = nil
    ply.last_lh = nil
    ply.last_rh = nil
    ply.last_lh_pos = nil
    ply.last_lh_pos2 = nil
    ply.last_rh_pos = nil
    ply.last_rh_pos2 = nil
    ply.segmentsl = nil
    ply.segmentsr = nil
    ply.ZCTPIKSolverScratchL = nil
    ply.ZCTPIKSolverScratchR = nil
    ply.ZCTPIKSolverVersion = TPIK_SOLVER_VERSION
    ply.lerp_lh = 0
    ply.lerp_rh = 0
    ply.lerpedsegmenthit = nil
    ply.lerpedsegmenthit2 = nil
    ply.oldhitnormal = nil
    ply.oldhitnormal2 = nil
    ply.oldposlh = nil
    ply.oldposrh = nil
    ply.BonesLength = nil
    ply.leftClicking = nil
    ply.lerp_hand = nil
    ply.ply_r_upperarm_pos = nil
    ply.ply_r_upperarm_angle = nil
    ply.ply_r_forearm_pos = nil
    ply.ply_r_forearm_angle = nil
    ply.ply_l_upperarm_pos = nil
    ply.ply_l_upperarm_angle = nil
    ply.ply_l_forearm_pos = nil
    ply.ply_l_forearm_angle = nil
    ply.pullingTowards = nil
    ply.pullingTowardsStart = nil
    ply.pullingTowardsTime = nil
    ply.pullingTowardsWeapon = nil
    ply.pullingTowardsCallback = nil
    ply.pullingTowardsOffsets = nil
    if IsValid(ply.pullingTowardsModel) then
        ply.pullingTowardsModel:Remove()
    end
    ply.pullingTowardsModel = nil
    ply.ZCTPIKLastWeapon = nil
    ply.ZCTPIKLastModel = nil
    ply.ZCTPIKLastEnt = nil
    ply.ZCTPIKInterpolationL = nil
    ply.ZCTPIKInterpolationR = nil
    ply.ZCTPIKLastHandTargetL = nil
    ply.ZCTPIKLastHandTargetR = nil
    ply.ZCTPIKLimbState = nil
    ply.ZCTPIKDistanceTier = nil
    ply.nextrebuild = 0
end

local function shouldResetTPIKState(ply, ent, wpn)
    if not IsValid(ply) or not IsValid(ent) then return false end

    local model = ent:GetModel()
    if ply.ZCTPIKLastWeapon ~= wpn or ply.ZCTPIKLastModel ~= model or ply.ZCTPIKLastEnt ~= ent then
        ply.ZCTPIKLastWeapon = wpn
        ply.ZCTPIKLastModel = model
        ply.ZCTPIKLastEnt = ent
        return true
    end

    return false
end

local function validSegment(segment, origin)
    if not segment or not isvector(segment.Pos) then return false end
    if segment.Pos.x ~= segment.Pos.x or segment.Pos.y ~= segment.Pos.y or segment.Pos.z ~= segment.Pos.z then return false end
    return segment.Pos:DistToSqr(origin) < 250000
end

local function validSegmentPos(segment)
    return segment and isvector(segment.Pos) and segment.Pos.x == segment.Pos.x and segment.Pos.y == segment.Pos.y and segment.Pos.z == segment.Pos.z
end

local function validSegmentChain(segments, maxSegmentLength, shoulder)
    if not segments then return false end
    if not validSegmentPos(segments[1]) or not validSegmentPos(segments[2]) or not validSegmentPos(segments[3]) then return false end
    if shoulder and segments[1].Pos:DistToSqr(shoulder) > 12 * 12 then return false end

    local upperToForearm = segments[1].Pos:DistToSqr(segments[2].Pos)
    local forearmToHand = segments[2].Pos:DistToSqr(segments[3].Pos)
    local maxLengthSqr = (maxSegmentLength or 120) ^ 2
    return upperToForearm > 0.01 and forearmToHand > 0.01 and upperToForearm < maxLengthSqr and forearmToHand < maxLengthSqr
end

local function hasBadArmSegments(ply, origin)
    local segmentsr = ply.segmentsr
    if segmentsr and (not validSegmentChain(segmentsr) or not validSegment(segmentsr[1], origin) or not validSegment(segmentsr[2], origin) or not validSegment(segmentsr[3], origin)) then
        return true
    end

    local segmentsl = ply.segmentsl
    if segmentsl and (not validSegmentChain(segmentsl) or not validSegment(segmentsl[1], origin) or not validSegment(segmentsl[2], origin) or not validSegment(segmentsl[3], origin)) then
        return true
    end

    return false
end

local function validMatrix(mat, origin, maxDistSqr)
    if not mat then return false end

    local pos = mat:GetTranslation()
    if not isvector(pos) then return false end
    if pos.x ~= pos.x or pos.y ~= pos.y or pos.z ~= pos.z then return false end

    if origin and maxDistSqr and pos:DistToSqr(origin) > maxDistSqr then return false end

    local ang = mat:GetAngles()
    return ang.p == ang.p and ang.y == ang.y and ang.r == ang.r
end

--hook.Add("PostDrawPlayerRagdoll", "!!!!!!!zcity_PostDrawPlayerRagdollmain", function(ent, ply)
local ang_head1, ang_head2 = Angle(-90, 0, 220), Angle(-90, 0, -30)
function hg.MainTPIKFunction(ent, ply, wpn)
    if not IsValid(ply) then return end
    if not ply:IsPlayer() then return end
    if not ply.InVehicle then return end

    --local systime = SysTime()
    if shouldResetTPIKState(ply, ent, wpn) then
        hg.ResetTPIKState(ply)
        ply.ZCTPIKLastWeapon = wpn
        ply.ZCTPIKLastModel = ent:GetModel()
        ply.ZCTPIKLastEnt = ent
    end

    local should = hg.ShouldTPIK(ply)
    --print("shouldtpik func: ", SysTime() - systime)

    if should then
        if ent != ply then
            --ent:SetupBones()
        end
        
        --local systime = SysTime()
        if IsValid(wpn) and wpn.ismelee and wpn.DrawWorldModel2 then
            wpn:DrawWorldModel2(true)
        end

        if IsValid(wpn) and wpn.SetHandPos then
            wpn:SetHandPos()
        end

        --print("sethandpos: ", SysTime() - systime)
        
        if ply:InVehicle() then
            --print(ply:IsDrivingSimfphys())
            local Car = ply.IsDrivingSimfphys and ply.GetSimfphys and ply:IsDrivingSimfphys() and IsValid(ply:GetSimfphys()) and ply:GetSimfphys() or (ply.GlideGetVehicle and IsValid(ply:GlideGetVehicle()) and ply:GlideGetSeatIndex() == 1 and ply:GlideGetVehicle() ) or ply:GetVehicle()
            if(IsValid(Car))then
                Car:SetupBones()
                local bone,adjust = hg.GetCarSteering(Car)
                --print(adjust)
                
                if bone and Car:GetBoneMatrix(bone) and wpn and not wpn.reload then
                    local pos, ang = Car:GetBoneMatrix(bone):GetTranslation(), Car:GetBoneMatrix(bone):GetAngles()

                    pos, ang = LocalToWorld(adjust[1], adjust[2], pos, ang)

                    wpn.lhandik = true

                    hg.DragLeftHand_Ex(ent,wpn,pos,ang)
                    if not IsValid(wpn) and adjust[3] then
                        pos, ang = Car:GetBoneMatrix(bone):GetTranslation(), Car:GetBoneMatrix(bone):GetAngles()
                        pos, ang = LocalToWorld(adjust[3], adjust[4], pos, ang)
                        ply.lerp_rh = 1
                        wpn.rhandik = true
                        hg.DragRightHand_Ex(ent,wpn,pos,ang)
                    end
                end
            end
            
            --hg.DragHandsToPos(ent,self,ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_L_Hand")):GetTranslation(),false,0,vector_up,angle_zero,ply:GetBoneMatrix(ply:LookupBone("ValveBiped.Bip01_L_Hand")):GetAngles())
        end

        --local systime = SysTime()
        hg.FlashlightPos(ply)
        --print("FlashlightPos: ", SysTime() - systime)

        --local systime = SysTime()
        if IsValid(wpn) and (wpn:GetClass() ~= "weapon_hands_sh") and IsValid(ply:GetNetVar("carryent2")) then
            hg.DragHands(ply,wpn)
        end
		
		if IsValid(wpn) and wpn:GetClass() == "weapon_hands_sh" and ply:GetNetVar("headcrab") and not ply.ZCDisableHeadcrabHands and ply.PlayerClassName ~= "headcrabzombie" then
			local headBone = cachedLookupBone(ent, "ValveBiped.Bip01_Head1")
			local bone_matrix = headBone and ent:GetBoneMatrix(headBone)
			if bone_matrix then
				local pos, ang = bone_matrix:GetTranslation(), bone_matrix:GetAngles()
				hg.DragHandsToPos(ply, ply:GetActiveWeapon(), pos + ang:Right() * 7 - ang:Forward() * 5, true, 5.5, ang:Right(), ang_head1, ang_head2)
			end
		end
        
        --print("DragHands: ", SysTime() - systime)
        hg.DoZManip(ent, ply)
        --local systime = SysTime()
        hg.DoTPIK(ply, ent)
        --hg._DeprecatedDoTPIK(ply, ent)
        --print("DoTPIK: ", SysTime() - systime)
    end

    if ent ~= ply and ent.organism and ent.organism.stamina and ent.organism.stamina[1] then
        local stammul = math_Clamp(1 - ent.organism.stamina[1] / 90, 0, 1)

        local holdingrh = false
        local rhFinger = cachedLookupBone(ent, "ValveBiped.Bip01_R_Finger11")
        if rhFinger then
            holdingrh = ent:GetManipulateBoneAngles(rhFinger)[2] < 0
        end
        if holdingrh then
            local rh = cachedLookupBone(ent, "ValveBiped.Bip01_R_Hand")
            local rhmat = rh and ent:GetBoneMatrix(rh)

            if rh and rhmat then
                rhmat:SetTranslation(rhmat:GetTranslation() + VectorRand(-0.2, 0.2) * stammul)
                hg.bone_apply_matrix(ent, rh, rhmat)
            end
        end
        
        local holdinglh = false
        local lhFinger = cachedLookupBone(ent, "ValveBiped.Bip01_L_Finger11")
        if lhFinger then
            holdinglh = ent:GetManipulateBoneAngles(lhFinger)[2] < 0
        end
        if holdinglh then
            local lh = cachedLookupBone(ent, "ValveBiped.Bip01_L_Hand")
            local lhmat = lh and ent:GetBoneMatrix(lh)

            if lh and lhmat then
                lhmat:SetTranslation(lhmat:GetTranslation() + VectorRand(-0.2, 0.2) * stammul)
                hg.bone_apply_matrix(ent, lh, lhmat)
            end
        end
    end
end

--[[hook.Add("IKPoleLeftArm", "asdasdr", function(ply, ent, pos, segments)
    return vector_origin
end)--]]

function hg.CoolGloves(ent, ply)
    if not hg_coolgloves:GetBool() then return end

    local huy = (GetViewEntity() == ply) or (not lply:Alive() and lply:GetNWEntity("spect") == ply and lply:GetNWInt("viewmode",0) == 1)
    
    if ply.GetPlayerClass and ply:GetPlayerClass() and ply:GetPlayerClass().NoGloves or ThatPlyIsFemale(ply) then return end

    if not huy then return end

    if not IsValid(ply.c_hands) then
        ply.c_hands = ClientsideModel(gloves[hg_change_gloves:GetInt()])
        ply.c_hands:SetNoDraw(true)
        ply.c_hands:SetPos(ply:EyePos())
        ply.c_hands:SetParent(ply)
        ply.c_hands.GetPlayerColor = function()
            return ply:GetPlayerColor()
        end
    end
	--ply.c_hands:Remove()
    local mdl = ply.c_hands
    local gloveModel = gloves[hg_change_gloves:GetInt()]
    if mdl:GetModel() ~= gloveModel then
        mdl:SetModel(gloveModel)
        mdl.ZCCoolGloveSequence = nil
    end

    local gloveSequence = mdl:GetSequenceCount() > 2 and 2 or 0
    if gloveSequence >= 0 and gloveSequence < mdl:GetSequenceCount() and mdl.ZCCoolGloveSequence ~= gloveSequence then
        mdl:SetSequence(gloveSequence)
        mdl.ZCCoolGloveSequence = gloveSequence
    end

    mdl:SetCycle(1)--TRI TOPORA
	if (mdl:GetModel() == durachok and mdl:GetBodygroup(1) ~= 1) then
		mdl:SetBodygroup(1, 1)
		mdl:SetBodygroup(2, 1)
	elseif mdl:GetModel() ~= durachok then
		mdl:SetBodygroup(1, 0)
		mdl:SetBodygroup(2, 0)
		mdl:SetSkin(blackmans[lply:GetModel()] and 1 or 0)
	end
    mdl:SetPos(ent:GetPos())
    mdl:SetAngles(ent:GetAngles())
    mdl:SetupBones()

    --local ent2 = wpn.GetWM and IsValid(wpn:GetWM()) and (!wpn.GetFists or wpn:GetFists()) and wpn:GetWM() or ent
    --ply.c_hands:SetParent(ent2)
    
    local mdlmodel = mdl:GetModel()
    cached_huy[mdlmodel] = cached_huy[mdlmodel] or {names = {}, indices = {}}
    local modelCache = cached_huy[mdlmodel]
    
    --mdl:RemoveEffects(EF_BONEMERGE)
    --mdl:AddEffects(EF_BONEMERGE)
    
    for bone1 = 0, mdl:GetBoneCount() - 1 do
        if not modelCache.names[bone1] then modelCache.names[bone1] = mdl:GetBoneName(bone1) end
        local bone = modelCache.names[bone1]
        
        local wm_boneindex = modelCache.indices[bone]
        if wm_boneindex == nil then
            wm_boneindex = mdl:LookupBone(bone)
            modelCache.indices[bone] = wm_boneindex or false
        end
        wm_boneindex = wm_boneindex == false and nil or wm_boneindex
        if !wm_boneindex then continue end
        local wm_bonematrix = mdl:GetBoneMatrix(wm_boneindex)
        if !wm_bonematrix then continue end
        
        local translatedBone = TPIKBonesTranslate[bone]
        local ply_boneindex = cachedLookupBone(ent, bone) or translatedBone and cachedLookupBone(ent, translatedBone)
        if !ply_boneindex then continue end
        local ply_bonematrix = ent:GetBoneMatrix(ply_boneindex) or translatedBone and ent:GetBoneMatrix(cachedLookupBone(ent, translatedBone))
        if !ply_bonematrix then continue end

        local bonepos = ply_bonematrix:GetTranslation()
        local boneang = ply_bonematrix:GetAngles()
        local scl = ply_bonematrix:GetScale()
        
        if TPIKBonesTranslate[bone] == bone then
            ply_bonematrix:SetScale(vector_small2)
            --ply_bonematrix:SetTranslation(ent:GetBoneMatrix(ent:GetBoneParent(ply_boneindex)):GetTranslation())
            ent:SetBoneMatrix(cachedLookupBone(ent, bone), ply_bonematrix)
            ply_bonematrix:SetScale(scl)
        end
        
        wm_bonematrix:SetTranslation(bonepos)
        wm_bonematrix:SetAngles(boneang)
        wm_bonematrix:SetScale(scl)
        
        --mdl:SetBoneMatrix(wm_boneindex, wm_bonematrix)
        hg.bone_apply_matrix(mdl, wm_boneindex, wm_bonematrix)

        --ent:SetBoneMatrix(ply_boneindex, localmats[bone])

        if !TPIKBonesTranslate[bone] then
            wm_bonematrix:SetScale(vector_small)
            mdl:SetBoneMatrix(wm_boneindex, wm_bonematrix)
		else
			mdl:SetBoneMatrix(wm_boneindex, wm_bonematrix)
		end
    end

    mdl:DrawModel()
end

local function createSolverBuffer(count)
    local values = {}
    local records = {}

    for i = 1, count do
        local record = {Pos = Vector(), Len = 0}
        values[i] = record
        records[i] = record
    end

    return {values = values, records = records}
end

local function acquireSolverWorkspace(pool, count)
    pool.depth = (pool.depth or 0) + 1

    local workspace = pool[pool.depth]
    if not workspace or workspace.count ~= count then
        workspace = {
            count = count,
            source = createSolverBuffer(count),
            first = createSolverBuffer(count),
            second = createSolverBuffer(count)
        }
        pool[pool.depth] = workspace
    end

    return workspace
end

local function copySegment(record, source)
    local pos = record.Pos
    pos:Set(source.Pos)
    record.Len = source.Len
end

local function copySegments(buffer, segments, count)
    for i = 1, count do
        local record = buffer.records[i]
        buffer.values[i] = record
        copySegment(record, segments[i])
    end
end

local function setSegmentPosition(record, base, target, length)
    local pos = record.Pos

    pos:Set(target)
    pos:Sub(base)
    pos:Normalize()
    pos:Mul(length)
    pos:Add(base)
end

local function backward(final, segments, buffer, count)
    local inverse = buffer.values
    local records = buffer.records

    for i = count, 1, -1 do
        if i == count then
            local record = records[i]
            inverse[i] = record
            copySegment(record, segments[i])
        else
            local record = records[i]
            local nextpos = inverse[i + 1].Pos
            local source = final[i]

            inverse[i] = record
            setSegmentPosition(record, nextpos, source.Pos, source.Len)
            record.Len = segments[i].Len
        end
    end

    return inverse
end

local function forward(inverse, segments, buffer, count)
    local result = buffer.values
    local records = buffer.records

    for i = 1, count do
        if i == 1 then
            local record = records[i]
            result[i] = record
            copySegment(record, segments[i])
        else
            local record = records[i]
            local prev = result[i - 1].Pos
            local source = inverse[i]

            result[i] = record
            setSegmentPosition(record, prev, source.Pos, segments[i - 1].Len)
            record.Len = segments[i].Len
        end
    end

    return result
end

local function solve(segments, iter, pool)
    local count = #segments
    local workspace = acquireSolverWorkspace(pool, count)
    local sourceBuffer = workspace.source
    local first = workspace.first
    local second = workspace.second

    copySegments(sourceBuffer, segments, count)
    local source = sourceBuffer.values

    local final = source
    for i = 1, iter do
        final = backward(final, source, first, count)
        final = forward(final, source, second, count)
    end

    if source[1].Pos:DistToSqr(source[count].Pos) < 225 then
        final = backward(final, source, first, count)
    end

    for i = 1, count do
        copySegment(segments[i], final[i])
    end

    pool.depth = pool.depth - 1
    return segments
end

local function getCachedBoneLength(ply, ent, bone)
    if not IsValid(ent) or not isnumber(bone) or bone < 0 then return end

    local model = ent:GetModel() or ""
    local scale = ent.GetModelScale and ent:GetModelScale() or 1
    local boneCount = ent:GetBoneCount()
    local creationID = ent.GetCreationID and ent:GetCreationID() or ent:EntIndex()
    local cache = ply.BonesLength

    if not cache or cache.ent ~= ent or cache.model ~= model or cache.scale ~= scale or cache.boneCount ~= boneCount or cache.creationID ~= creationID then
        cache = {ent = ent, model = model, scale = scale, boneCount = boneCount, creationID = creationID}
        ply.BonesLength = cache
    end

    if bone >= boneCount then return end
    local boneName = ent:GetBoneName(bone)
    if not boneName or boneName == "__INVALIDBONE__" then return end

    local length = cache[boneName]
    if length == nil then
        length = ent:BoneLength(bone)
        if not isnumber(length) or length ~= length or length <= 0 or length > 128 * math.max(scale, 1) then
            return
        end

        cache[boneName] = length
    end

    return length
end

local function ensureArmSegments( segments, upperarmMatrix, forearmMatrix, handMatrix, limbLength )
    local upperPos = upperarmMatrix:GetTranslation()
    local forearmPos = forearmMatrix:GetTranslation()
    local handPos = handMatrix:GetTranslation()

    segments[1] = segments[1] or {Pos = upperPos, Len = limbLength}
    segments[2] = segments[2] or {Pos = forearmPos, Len = limbLength}
    segments[3] = segments[3] or {Pos = handPos, Len = 12}

    segments[1].Pos = segments[1].Pos or upperPos
    segments[2].Pos = segments[2].Pos or forearmPos
    segments[3].Pos = segments[3].Pos or handPos
    segments[1].Len = segments[1].Len or limbLength
    segments[2].Len = segments[2].Len or limbLength
    segments[3].Len = segments[3].Len or 12
end

local function discardArmPose(ply, ent)
    hg.ResetTPIKState(ply)
    if ent:IsRagdoll() then
        ent:InvalidateBoneCache()
        ent:SetupBones()
    end
end

function hg.DoTPIK(ply, ent)
    if ply.ZCTPIKSolverVersion ~= TPIK_SOLVER_VERSION then
        ply.segmentsl = nil
        ply.segmentsr = nil
        ply.ZCTPIKSolverScratchL = nil
        ply.ZCTPIKSolverScratchR = nil
        ply.ZCTPIKSolverVersion = TPIK_SOLVER_VERSION
    end

    local boneCache = getTPIKBoneCache(ent)
    if not boneCache then return end
    local ply_head_index = cachedLookupBone(ent, "ValveBiped.Bip01_Head1", boneCache)
    if !ply_head_index then return end
    local ply_head_matrix = ent:GetBoneMatrix(ply_head_index)
    if !ply_head_matrix then return end
    local ply_spine_matrix = ply_head_matrix

    local ply_pelvis_index = cachedLookupBone(ent, "ValveBiped.Bip01_Pelvis", boneCache)
    if !ply_pelvis_index then return end
    local ply_pelvis_matrix = ent:GetBoneMatrix(ply_pelvis_index)

    local ply_l_clavicle_index = cachedLookupBone(ent, "ValveBiped.Bip01_L_Clavicle", boneCache)
    local ply_r_clavicle_index = cachedLookupBone(ent, "ValveBiped.Bip01_R_Clavicle", boneCache)
    local ply_l_upperarm_index = cachedLookupBone(ent, "ValveBiped.Bip01_L_UpperArm", boneCache)
    local ply_r_upperarm_index = cachedLookupBone(ent, "ValveBiped.Bip01_R_UpperArm", boneCache)
    local ply_l_forearm_index = cachedLookupBone(ent, "ValveBiped.Bip01_L_Forearm", boneCache)
    local ply_r_forearm_index = cachedLookupBone(ent, "ValveBiped.Bip01_R_Forearm", boneCache)
    local ply_l_hand_index = cachedLookupBone(ent, "ValveBiped.Bip01_L_Hand", boneCache)
    local ply_r_hand_index = cachedLookupBone(ent, "ValveBiped.Bip01_R_Hand", boneCache)
    local ply_l_ulna_index = cachedLookupBone(ent, "ValveBiped.Bip01_L_Ulna", boneCache)
    local ply_r_ulna_index = cachedLookupBone(ent, "ValveBiped.Bip01_R_Ulna", boneCache)
    local ply_l_wrist_index = cachedLookupBone(ent, "ValveBiped.Bip01_L_Wrist", boneCache)
    local ply_r_wrist_index = cachedLookupBone(ent, "ValveBiped.Bip01_R_Wrist", boneCache)

    if !ply_l_upperarm_index then return end
    if !ply_r_upperarm_index then return end
    if !ply_l_forearm_index then return end
    if !ply_r_forearm_index then return end
    if !ply_l_hand_index then return end
    if !ply_r_hand_index then return end

    local eyeang = ply:EyeAngles() + (IsValid(ply:GetVehicle()) and hg.IsLocal(ply) and ply:GetVehicle():GetAngles() or angle_zero)

    local origin = ent:GetPos()
    local ply_r_upperarm_matrix = ent:GetBoneMatrix(ply_r_upperarm_index)
    local ply_r_forearm_matrix = ent:GetBoneMatrix(ply_r_forearm_index)
    local ply_r_hand_matrix = ent:GetBoneMatrix(ply_r_hand_index)
    local ply_r_hand_matrix_old = ply.rhold
    local ply_r_clavicle_matrix = ent:GetBoneMatrix(ply_r_clavicle_index)
    local ply_r_ulna_matrix 
    local ply_r_wrist_matrix
    if ply_r_ulna_index and ply_r_wrist_index then
        ply_r_ulna_matrix = ent:GetBoneMatrix(ply_r_ulna_index)
        ply_r_wrist_matrix = ent:GetBoneMatrix(ply_r_wrist_index)
    end

    local ply_l_upperarm_matrix = ent:GetBoneMatrix(ply_l_upperarm_index)
    local ply_l_forearm_matrix = ent:GetBoneMatrix(ply_l_forearm_index)
    local ply_l_hand_matrix = ent:GetBoneMatrix(ply_l_hand_index)
    local ply_l_hand_matrix_old = ply.lhold
    local ply_l_clavicle_matrix = ent:GetBoneMatrix(ply_l_clavicle_index)
    local ply_l_ulna_matrix 
    local ply_l_wrist_matrix
    if ply_l_ulna_index and ply_l_wrist_index then
        ply_l_ulna_matrix = ent:GetBoneMatrix(ply_l_ulna_index)
        ply_l_wrist_matrix = ent:GetBoneMatrix(ply_l_wrist_index)
    end

    ply.lhold = nil 
    ply.rhold = nil
    if not ply_r_upperarm_matrix or not ply_r_forearm_matrix or not ply_r_hand_matrix then return end
    if not ply_l_upperarm_matrix or not ply_l_forearm_matrix or not ply_l_hand_matrix then return end

    local ragdoll = ent:IsRagdoll()
    local maxReachSqr = ragdoll and 96 * 96 or 250000
    if not validMatrix(ply_r_upperarm_matrix, origin, maxReachSqr) or not validMatrix(ply_r_forearm_matrix, origin, maxReachSqr) or not validMatrix(ply_r_hand_matrix, origin, maxReachSqr) or
        not validMatrix(ply_l_upperarm_matrix, origin, maxReachSqr) or not validMatrix(ply_l_forearm_matrix, origin, maxReachSqr) or not validMatrix(ply_l_hand_matrix, origin, maxReachSqr) then
        discardArmPose(ply, ent)
        return
    end

	local self = ply:GetActiveWeapon()

    if hasBadArmSegments(ply, origin) then
        discardArmPose(ply, ent)
        ply.ZCTPIKLastWeapon = self
        ply.ZCTPIKLastModel = ent:GetModel()
        ply.ZCTPIKLastEnt = ent
        return
    end

    local lhik2 = ((IsValid(self) and self.lhandik) or ply:InVehicle()) and hg.CanUseLeftHand(ply)
    local rhik2 = ((IsValid(self) and self.rhandik) or ply:InVehicle()) and hg.CanUseRightHand(ply)
    local limbState = (lhik2 and 1 or 0) + (rhik2 and 2 or 0)
    local forceRebuild = ply.ZCTPIKLimbState ~= nil and ply.ZCTPIKLimbState ~= limbState
    ply.ZCTPIKLimbState = limbState

    if forceRebuild then
        ply.ZCTPIKInterpolationL = nil
        ply.ZCTPIKInterpolationR = nil
    end

    forceRebuild = handTargetJumped(ply, "ZCTPIKLastHandTargetL", ply_l_hand_matrix_old or ply_l_hand_matrix) or forceRebuild
    forceRebuild = handTargetJumped(ply, "ZCTPIKLastHandTargetR", ply_r_hand_matrix_old or ply_r_hand_matrix) or forceRebuild

    local solveInterval, tierChanged = getTPIKSolveInterval(ply, ent)
    forceRebuild = forceRebuild or tierChanged
    local solveTime = CurTime()
    local shouldrebuild = solveInterval <= 0 or forceRebuild or (ply.nextrebuild or 0) <= solveTime
    if shouldrebuild then
        ply.nextrebuild = solveTime + solveInterval
    end

    if rhik2 then
        ply.last_rh = ply_r_hand_matrix
    end

    if lhik2 then
        ply.last_lh = ply_l_hand_matrix
    end

    /*if !lhik2 then
        ply.last_lh = ply_l_hand_matrix

        ent.dirtymatrixlh = nil
    end

    if !lhik2 then
        ply.last_rh = ply_r_hand_matrix

        ent.dirtymatrixrh = nil
    end*/

    ply.lerp_lh = math.Approach(ply.lerp_lh or 0, lhik2 and 1 or 0, FrameTime() * 2.0 * game.GetTimeScale())--LerpFT(0.1, ply.lerp_lh or 1, lhik2 and 1 or 0)
    ply.lerp_rh = math.Approach(ply.lerp_rh or 0, rhik2 and 1 or 0, FrameTime() * 2.0 * game.GetTimeScale())--LerpFT(0.1, ply.lerp_rh or 1, rhik2 and 1 or 0)

    local lerp_lh = math.ease.InOutSine(ply.lerp_lh)
    local lerp_rh = math.ease.InOutSine(ply.lerp_rh)

    --if lerp_rh == 0 and lerp_lh == 0 then return end

    local limblength = getCachedBoneLength(ply, ent, ply_l_forearm_index)

    if !limblength or limblength == 0 then limblength = 12 end
    local maxArmSegment = ragdoll and math.Clamp(limblength * 1.6, 22, 32) or math.max(limblength * 3, 48)

    --local r_upperarm_length = limblength
    --local r_forearm_length = limblength
    --local l_upperarm_length = limblength
    --local l_forearm_length = limblength

    ply.segmentsr = ply.segmentsr or {}
    ensureArmSegments( ply.segmentsr, ply_r_upperarm_matrix, ply_r_forearm_matrix, ply_r_hand_matrix, limblength )

    ply.segmentsl = ply.segmentsl or {}
    ensureArmSegments( ply.segmentsl, ply_l_upperarm_matrix, ply_l_forearm_matrix, ply_l_hand_matrix, limblength )
    
    local spinepos = ply_spine_matrix:GetTranslation()
    local spineang = ply_spine_matrix:GetAngles()
    local rootMatrix = ply_pelvis_matrix or ply_spine_matrix
    local rootPos = rootMatrix:GetTranslation()
    local rootAng = rootMatrix:GetAngles()

    local up = spineang:Up()
    local spinetan = -math.deg(math.atan2(up.x, up.y)) + 180
    
    if lerp_rh != 0 then
        local segments = ply.segmentsr

        if shouldrebuild then
            if solveInterval > 0 then restoreSolverTarget(ply, "ZCTPIKInterpolationR", segments, rootPos, rootAng) end
            local old = segments[2] and ((segments[2].Pos - segments[1].Pos):GetNormalized() * 2) or vector_origin

            local eyeang = -(-eyeang)
            eyeang.p = math.NormalizeAngle(eyeang.p) * 0.5
            segments[1].Pos = ply_r_upperarm_matrix:GetTranslation()
            segments[1].Len = limblength
            segments[2].Pos = spinepos + eyeang:Right() * 25 - eyeang:Up() * 20 - eyeang:Forward() * 20
            segments[2].Len = limblength

            local tr = util.TraceLine({
                start = segments[1].Pos,
                endpos = segments[2].Pos,
                filter = {ent, ply},
                mask = MASK_SOLID_BRUSHONLY,
            })
            
            ply.lerpedsegmenthit = LerpFT(0.1, ply.lerpedsegmenthit or 0, (1 - tr.Fraction))
            ply.oldhitnormal = LerpAngleFT(0.1, ply.oldhitnormal or tr.HitNormal:Angle(), tr.Hit and tr.HitNormal:Angle() or ply.oldhitnormal or Angle())
            
            if ply.lerpedsegmenthit > 0.01 and ply.oldhitnormal then
                local hitnormal = ply.oldhitnormal:Forward()
                local dist = 20--ply.segmentsl[2].Pos:Distance(ply.segmentsl[1].Pos)
                local new = hitnormal * dist * ply.lerpedsegmenthit * (math.sin(math.acos(math.Clamp(hitnormal:Dot(tr.Normal), -1, 1)))) + segments[2].Pos

                segments[2].Pos = new
            end

            local newpos = hook.Run("IKPoleRightArm", ply, ent, segments[2].Pos, segments)

            if newpos then
                segments[2].Pos = newpos
            end

            ply.leftClicking = LerpFT(0.05, ply.leftClicking or 0, (ishgweapon(self) and hg.KeyDown(ply, IN_ATTACK)) and 1 or 0.05)

            local hand = ply_r_hand_matrix:GetTranslation()

            if false and !ishgweapon(self) and ply.organism and ply.organism.rarm and ply.organism.rarm > 0.99 then
                segments[3] = segments[3] or {Pos = hand, Len = limblength}
                segments[3].Pos = LerpVector(ply.leftClicking, segments[3].Pos + (-vector_up * 0.8 + eyeang:Forward() * 0.4 + ent:GetVelocity() / 400) * 0.5, hand)
            else
                segments[3].Pos = Lerp(1 - lerp_rh, ply.last_rh and ply.last_rh:GetTranslation() or segments[3].Pos, ply_r_hand_matrix_old and ply_r_hand_matrix_old:GetTranslation() or hand)
                segments[3].Len = 12
            end

            if lply:IsSuperAdmin() then
                for i = 2, #segments do
                    debugoverlay.Line(segments[i - 1].Pos, segments[i].Pos, 0, color_white, true)
                end
            end

            ply.ZCTPIKSolverScratchR = ply.ZCTPIKSolverScratchR or {depth = 0}
            segments = solve(segments, 4, ply.ZCTPIKSolverScratchR)

            --[[if lply:IsSuperAdmin() then
                for i = 2, #segments do
                    debugoverlay.Line(segments[i - 1].Pos, segments[i].Pos, 0, color_white, true)
                end
            end--]]

            ply.segmentsr = segments
            if solveInterval > 0 then setInterpolationTarget(ply, "ZCTPIKInterpolationR", segments, rootPos, rootAng, solveTime, solveInterval) end
        end

        if solveInterval > 0 then segments = getInterpolatedSegments(ply, "ZCTPIKInterpolationR", segments, rootPos, rootAng, solveTime) end
        if not validSegmentChain(segments, maxArmSegment, ragdoll and ply_r_upperarm_matrix:GetTranslation()) then
            discardArmPose(ply, ent)
            return
        end
        local new = -(-segments[3].Pos)

        ply_r_upperarm_matrix:SetTranslation(segments[1].Pos)
        ply_r_forearm_matrix:SetTranslation(segments[2].Pos)
        ply_r_hand_matrix:SetTranslation(new)


        local diff = (segments[2].Pos - segments[1].Pos):GetNormalized()
        local angrr = diff:Angle()
        local angle2 = math.deg(math.atan2(-math.sqrt(diff.x * diff.x + diff.y * diff.y), diff.z)) - 90
        local angle3 = -math.deg(math.atan2(diff.x, diff.y)) - 90
        angle3 = math.NormalizeAngle(angle3)
        local torsoright = eyeang.y + 120
    
        local q = Quaternion()
        q = q * Quaternion():SetAngleAxis(angrr.y, vecUpZ)
        q = q * Quaternion():SetAngleAxis(angrr.p, vecUpY)
        q = q * Quaternion():SetAngleAxis(-120 + angrr.y - eyeang.y + eyeang.r, vecUpX)

        local ang = q:Angle()

        ply_r_upperarm_matrix:SetAngles(ang)

        local diff = (segments[3].Pos - segments[2].Pos):GetNormalized()
        local angrr = diff:Angle()
        local angle2 = math.deg(math.atan2(-math.sqrt(diff.x * diff.x + diff.y * diff.y), diff.z)) - 90
        local angle3 = -math.deg(math.atan2(diff.x, diff.y)) - 90
        angle3 = math.NormalizeAngle(angle3)
        local torsoright = eyeang.y + 120
    
        local q = Quaternion()
        q = q * Quaternion():SetAngleAxis(angrr.y, vecUpZ)
        q = q * Quaternion():SetAngleAxis(angrr.p, vecUpY)
        q = q * Quaternion():SetAngleAxis(-120 - angrr.r + eyeang.r - math.NormalizeAngle((eyeang.y - angrr.y)) * (math.NormalizeAngle(angrr.p)) / 90, vecUpX)

        local ang = q:Angle()
        ply_r_forearm_matrix:SetAngles(ang)

        if false and ply.organism and ply.organism.rarm and ply.organism.rarm > 0.99 then
            local ang = ang--qt:Angle()
            ang:RotateAroundAxis(ang:Forward(), -95)
            ply_r_hand_matrix:SetAngles(LerpAngle(math_Clamp(ply.leftClicking * 2, 0, 1), ang, ply_r_hand_matrix:GetAngles()))
        end

        hg.bone_apply_matrix(ent, ply_r_upperarm_index, ply_r_upperarm_matrix, ply_r_forearm_index)
        hg.bone_apply_matrix(ent, ply_r_forearm_index, ply_r_forearm_matrix, ply_r_hand_index)
        hg.bone_apply_matrix(ent, ply_r_hand_index, ply_r_hand_matrix)

        if IsValid(ply.OldRagdoll) then
            hg.bone_apply_matrix(ply, ply_r_upperarm_index, ply_r_upperarm_matrix, ply_r_forearm_index)
            hg.bone_apply_matrix(ply, ply_r_forearm_index, ply_r_forearm_matrix, ply_r_hand_index)
            hg.bone_apply_matrix(ply, ply_r_hand_index, ply_r_hand_matrix)
        end

        local angrotate = math.NormalizeAngle(-eyeang.r + ply_r_hand_matrix:GetAngles().r + math.NormalizeAngle((eyeang.y - ply_r_hand_matrix:GetAngles().y)) * (math.NormalizeAngle(ply_r_hand_matrix:GetAngles().p)) / 90 + -90)
        
        local wrst = ply_r_ulna_index
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            ang:RotateAroundAxis(ang:Forward(), angrotate * 0.5 + -30)
            wmat:SetAngles(ang)
            ent:SetBoneMatrix(wrst, wmat)
        end

        local wrst = ply_r_wrist_index
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            ang:RotateAroundAxis(ang:Forward(), angrotate * 0.5 - 30)
            wmat:SetAngles(ang)
            ent:SetBoneMatrix(wrst, wmat)
        end
    end
    
    if lerp_lh != 0 then
        local segments = ply.segmentsl
        
        if shouldrebuild then
            if solveInterval > 0 then restoreSolverTarget(ply, "ZCTPIKInterpolationL", segments, rootPos, rootAng) end
            local old = segments[2] and ((segments[2].Pos - segments[1].Pos):GetNormalized() * 2) or vector_origin
            local eyeang = -(-eyeang)
            eyeang.p = math.NormalizeAngle(eyeang.p) * 0.5
            segments[1].Pos = ply_l_upperarm_matrix:GetTranslation()
            segments[1].Len = limblength
            segments[2].Pos = spinepos + eyeang:Right() * -25 - eyeang:Up() * 20
            segments[2].Len = limblength
            
            local tr = util.TraceLine({
                start = segments[1].Pos,
                endpos = segments[2].Pos,
                filter = {ent, ply},
                mask = MASK_SOLID_BRUSHONLY,
            })

            ply.lerpedsegmenthit2 = LerpFT(0.1, ply.lerpedsegmenthit2 or 0, (1 - tr.Fraction))
            
            ply.oldhitnormal2 = LerpAngleFT(0.1, ply.oldhitnormal2 or tr.HitNormal:Angle(), tr.Hit and tr.HitNormal:Angle() or ply.oldhitnormal2 or Angle())
            if ply.lerpedsegmenthit2 > 0.01 and ply.oldhitnormal2 then
                local hitnormal = ply.oldhitnormal2:Forward()
                local dist = 20--segments[2].Pos:Distance(segments[1].Pos)
                local new = hitnormal * dist * ply.lerpedsegmenthit2 * (math.sin(math.acos(math.Clamp(hitnormal:Dot(tr.Normal), -1, 1)))) + segments[2].Pos

                segments[2].Pos = new
            end

            local newpos = hook.Run("IKPoleLeftArm", ply, ent, segments[2].Pos, segments)

            if newpos then
                segments[2].Pos = newpos
            end

            local hand = ply_l_hand_matrix:GetTranslation()
            local add = (hand - segments[1].Pos):GetNormalized() * 5 + eyeang:Right() * -5 + eyeang:Forward() * ((ply.lerp_hand or 0) - 0.5) * 10

            if ply.organism and ply.organism.larm and ply.organism.larm > 0.99 and ishgweapon(self) and !self.reload and ishgweapon(self) then
                segments[3] = segments[3] or {Pos = hand, Len = limblength}
                segments[3].Pos = LerpVector(!(ishgweapon(self) and self:IsPistolHoldType()) and 0.05 or 0.01, segments[3].Pos + (-vector_up * 0.6 + eyeang:Forward() * 0.4 + ((ishgweapon(self) and !self:IsPistolHoldType()) and eyeang:Right() * 0.7 or vector_origin) + ent:GetVelocity() / 400) * 0.5, hand)
            else
                segments[3].Pos = Lerp(1 - lerp_lh, ply.last_lh and ply.last_lh:GetTranslation() or segments[3].Pos, ply_l_hand_matrix_old and ply_l_hand_matrix_old:GetTranslation() or hand)
                segments[3].Len = 12
            end

            if lply:IsSuperAdmin() then
                for i = 2, #segments do
                    debugoverlay.Line(segments[i - 1].Pos, segments[i].Pos, 0, color_white, true)
                end
            end

            ply.ZCTPIKSolverScratchL = ply.ZCTPIKSolverScratchL or {depth = 0}
            segments = solve(segments, 4, ply.ZCTPIKSolverScratchL)

            --[[if lply:IsSuperAdmin() then
                for i = 2, #segments do
                    debugoverlay.Line(segments[i - 1].Pos, segments[i].Pos, 0, color_white, true)
                end
            end]]
            
            ply.segmentsl = segments
            if solveInterval > 0 then setInterpolationTarget(ply, "ZCTPIKInterpolationL", segments, rootPos, rootAng, solveTime, solveInterval) end
        end

        if solveInterval > 0 then segments = getInterpolatedSegments(ply, "ZCTPIKInterpolationL", segments, rootPos, rootAng, solveTime) end
        if not validSegmentChain(segments, maxArmSegment, ragdoll and ply_l_upperarm_matrix:GetTranslation()) then
            discardArmPose(ply, ent)
            return
        end
        local new = -(-segments[3].Pos)

        ply_l_upperarm_matrix:SetTranslation(segments[1].Pos)
        ply_l_forearm_matrix:SetTranslation(segments[2].Pos)
        ply_l_hand_matrix:SetTranslation(new)

        local diff = (segments[2].Pos - segments[1].Pos):GetNormalized()
        local angrr = diff:Angle()
        local angle2 = math.deg(math.atan2(-math.sqrt(diff.x * diff.x + diff.y * diff.y), diff.z)) - 90
        local angle3 = -math.deg(math.atan2(diff.x, diff.y)) - 90
        angle3 = math.NormalizeAngle(angle3)
        local torsoright = eyeang.y + 90
    
        local q = Quaternion()
        q = q * Quaternion():SetAngleAxis(angrr.y, vecUpZ)
        q = q * Quaternion():SetAngleAxis(angrr.p, vecUpY)
        q = q * Quaternion():SetAngleAxis(-30 + angrr.y - eyeang.y + eyeang.r, Vector(1, 0, 0))
        
        local ang = q:Angle()
        ply_l_upperarm_matrix:SetAngles(ang)

        local diff = (segments[3].Pos - segments[2].Pos):GetNormalized()
        local angrr = diff:Angle()
        local angle2 = math.deg(math.atan2(-math.sqrt(diff.x * diff.x + diff.y * diff.y), diff.z)) - 90
        local angle3 = -math.deg(math.atan2(diff.x, diff.y)) - 90
        angle3 = math.NormalizeAngle(angle3)
        local torsoright = eyeang.y + 180
    
        local q = Quaternion()
        q = q * Quaternion():SetAngleAxis(angrr.y, vecUpZ)
        q = q * Quaternion():SetAngleAxis(angrr.p, vecUpY)
        q = q * Quaternion():SetAngleAxis(-60 - angrr.r + eyeang.r - math.NormalizeAngle((eyeang.y - angrr.y)) * (math.NormalizeAngle(angrr.p)) / 90, Vector(1, 0, 0))

        local ang = q:Angle()

        ply_l_forearm_matrix:SetAngles(ang)

        if ply.organism and ply.organism.larm and ply.organism.larm > 0.99 and ishgweapon(self) and !self.reload and ishgweapon(self) then
            local ang = ang--qt:Angle()
            ang:RotateAroundAxis(ang:Forward(), 95)
            ply_l_hand_matrix:SetAngles(LerpAngle(0.5, ply_l_hand_matrix:GetAngles(), ang))
        end

        hg.bone_apply_matrix(ent, ply_l_upperarm_index, ply_l_upperarm_matrix, ply_l_forearm_index)
        hg.bone_apply_matrix(ent, ply_l_forearm_index, ply_l_forearm_matrix, ply_l_hand_index)
        hg.bone_apply_matrix(ent, ply_l_hand_index, ply_l_hand_matrix)

        if IsValid(ply.OldRagdoll) then
            hg.bone_apply_matrix(ply, ply_l_upperarm_index, ply_l_upperarm_matrix, ply_l_forearm_index)
            hg.bone_apply_matrix(ply, ply_l_forearm_index, ply_l_forearm_matrix, ply_l_hand_index)
            hg.bone_apply_matrix(ply, ply_l_hand_index, ply_l_hand_matrix)
        end

        local angrotate = math.NormalizeAngle(-eyeang.r + ply_l_hand_matrix:GetAngles().r + math.NormalizeAngle((eyeang.y - ply_l_hand_matrix:GetAngles().y)) * (math.NormalizeAngle(ply_l_hand_matrix:GetAngles().p)) / 90 - 45)

        local wrst = ply_l_ulna_index
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            ang:RotateAroundAxis(ang:Forward(), angrotate * 0.5 + 00)
            wmat:SetAngles(ang)
            ent:SetBoneMatrix(wrst, wmat)
        end

        local wrst = ply_l_wrist_index
        local wmat = wrst and ent:GetBoneMatrix(wrst)
        if wrst and wmat then
            ang:RotateAroundAxis(ang:Forward(), angrotate * 0.5 + 00)
            wmat:SetAngles(ang)
            ent:SetBoneMatrix(wrst, wmat)
        end
    end
    
    self.lhandik = false
    self.rhandik = false
end

hg.IKSolve = solve

function hg.Solve2PartIK(start_p, end_p, length0, length1, mat0, mat1, sign, torsomat, angs, ang)
    local length2 = (start_p - end_p):Length()
    if length2 < 0.001 or length0 < 0.001 or length1 < 0.001 then
        return start_p, end_p, mat0:GetAngles(), mat1:GetAngles()
    end

    if length0 + length1 < length2 then
        local add = length2 - length1 - length0
        --length0 = length0 + add * length0 / (length2 - add)
        --length1 = length1 + add * length1 / (length2 - add)
    end

    local prev_ang0 = Quaternion():SetMatrix(mat0)
    local prev_ang1 = Quaternion():SetMatrix(mat1)
    local angar = prev_ang1:Angle()

    local cosAngle0 = math_Clamp(((length2 * length2) + (length0 * length0) - (length1 * length1)) / (2 * length2 * length0), -1, 1)
    local angle0 = -math.deg(math.acos(cosAngle0))
    local cosAngle1 = math_Clamp(((length1 * length1) + (length0 * length0) - (length2 * length2)) / (2 * length1 * length0), -1, 1)
    local angle1 = -math.deg(math.acos(cosAngle1))
    local diff = end_p - start_p-- + lply:EyeAngles():Forward() * 555
    diff:Normalize()
    local angle2 = math.deg(math.atan2(-math.sqrt(diff.x * diff.x + diff.y * diff.y), diff.z)) - 90
    local angle3 = -math.deg(math.atan2(diff.x, diff.y)) - 90
    angle3 = math.NormalizeAngle(angle3)
    
    local diff2 = -torsomat:GetAngles():Forward()
    --debugoverlay.Line(start_p,start_p + diff2 * 10,0.1,color_white,true)
    --debugoverlay.Line(start_p,start_p + diff * 10,0.1,color_red,true)
    local axis = diff * 1
    axis:Normalize()
    
    local torsoang = torsomat:GetAngles()

    local Joint0 = Angle(angle0 + angle2, angle3, 0)

    local asdot = math_Clamp(-vector_up:Dot(torsoang:Up()), -1, 1)
    local diffa = math.deg(math.acos(asdot)) + (sign < 0 and -0 or 0)
    local diffa2 = 90 + (sign > 0 and -30 or 30)--math.deg(math.acos(asdot))
    
    local tors = torsoang:Up()
    local torsoright = -math.deg(math.atan2(tors.x, tors.y)) - 180 - 60 * sign
    
    torsoright = angs.y - angs.r + 120 * sign-- + (math.NormalizeAngle(angs.p) < 0 and math.NormalizeAngle(angs.p) or 0) * 1 * (sign < 0 and -0.5 or 0.5)// + 90// + -math.abs(math.NormalizeAngle(angs.p)) * sign * (angs.r - 90) / 90 * -2 + angs.r
    
    Joint0:RotateAroundAxis(Joint0:Forward(), diffa2 + 15)
    Joint0:RotateAroundAxis(axis, angle3 - torsoright)
    prev_ang0:SetAngle(Joint0)

    --debugoverlay.Line(start_p,start_p + -diff:Angle():Up() * 10,0.1,color_black,true)
    --debugoverlay.Line(start_p,start_p + torsoang:Up() * sign * 10,0.1,color_red,true)
    
    --render.DrawLine(start_p,start_p + -diff:Angle():Up() * 10,color_black, true)
    --render.DrawLine(start_p,start_p + torsoang:Up() * sign * 10,color_red, true)

    local Joint0 = prev_ang0:Angle():Forward() * length0
    --local diffa2 = ang[3] + 90

    local Joint1 = Angle(angle0 + angle2 + 180 + angle1, angle3, 0)
    Joint1:RotateAroundAxis(Joint1:Forward(), diffa2 + 30)-- + angar[3] * (sign > 0 and 1 or 0) * (1 - math.abs(angar[1] / 90)))--+ ang[3] / 4 + 60)
    Joint1:RotateAroundAxis(axis, angle3 - torsoright)
    prev_ang1:SetAngle(Joint1)
    --prev_ang1:SetDirection(Joint1:Forward(), torsomat:GetAngles():Up() * 1)
    
    local Joint1 = prev_ang1:Angle():Forward() * length1

    local Joint0_F = start_p + Joint0
    local Joint1_F = Joint0_F + Joint1

    return Joint0_F, Joint1_F, prev_ang0:Angle(), prev_ang1:Angle()
end

function hg.FlashlightPos(ply)    
    if not ply:GetNetVar("flashlight", false) then
        if IsValid(ply.flashlight) then
            ply.flashlight:Remove()
        end

        return
    end

    if not ply:GetNetVar("Inventory") or not ply:GetNetVar("Inventory")["Weapons"] or not ply:GetNetVar("Inventory")["Weapons"]["hg_flashlight"] or ply.organism and ply.organism.larmamputated then
        if IsValid(ply.flashlight) then
            ply.flashlight:Remove()
        end
        
        if IsValid(ply.flmodel) then
            ply.flmodel:SetNoDraw(true)
        end

        return
    end
    
    local wep = ply:GetActiveWeapon()
    local flashlightwep

    if IsValid(wep) then
        local laser = wep.attachments and wep.attachments.underbarrel
        local attachmentData
        if (laser and not table.IsEmpty(laser)) or wep.laser then
            if laser and not table.IsEmpty(laser) then
                attachmentData = hg.attachments.underbarrel[laser[1]]
            else
                attachmentData = wep.laserData
            end
        end
        
        if attachmentData then flashlightwep = attachmentData.supportFlashlight end
    end

    if flashlightwep then if IsValid(ply.flashlight) then ply.flashlight:Remove() end return end --maybe add hooks for this kind of crap
    
    local ent = ply.FakeRagdoll
	local rh,lh = cachedLookupBone(ply, "ValveBiped.Bip01_R_Hand"), cachedLookupBone(ply, "ValveBiped.Bip01_L_Hand")
	local rhmat = rh and ply:GetBoneMatrix(rh)
	local lhmat = lh and ply:GetBoneMatrix(lh)
	
    local veclh,lang
    if ply == lply and ply == GetViewEntity() then
        veclh,lang = hg.FlashlightTransform(ply)
    else
        veclh,lang = hg.FlashlightTransform(ply,false)
    end

    if IsValid(ply.FakeRagdoll) then return end
    if not rhmat or not lhmat then return end
    if not ishgweapon(wep) or wep.reload then return end
	if ply.organism and ply.organism.larmamputated then return end

    if veclh and lang then
	    lhmat:SetTranslation(veclh)
	    lhmat:SetAngles(lang)
    end
    
	--hg.bone_apply_matrix(ply,rh,rhmat)
	--hg.bone_apply_matrix(ply,lh,lhmat)
end

local vec1 = Vector(0, 2, 0)
local vec2 = Vector(0, -2, 0)
local ang1 = Angle(-30,5,70)
local ang2 = Angle(-30,-5,110)
function hg.DragHands(ply,self)
    if not IsValid(ply) then return end
    	
    local ply_spine_index = cachedLookupBone(ply, "ValveBiped.Bip01_Spine4")
    if !ply_spine_index then return end
    local ply_spine_matrix = ply:GetBoneMatrix(ply_spine_index)
    if not ply_spine_matrix then return end
    local ply_spine_pos = ply_spine_matrix:GetTranslation()

    local eyetr = hg.eyeTrace(ply)

	local ent = IsValid(ply:GetNetVar("carryent")) and ply:GetNetVar("carryent") or IsValid(ply:GetNetVar("carryent2")) and ply:GetNetVar("carryent2")
	local pos = IsValid(ent) and ent:GetPos() or false
	local bon = ply:GetNetVar("carrybone",0) ~= 0 and ply:GetNetVar("carrybone",0) or ply:GetNetVar("carrybone2",0)
	local lpos = IsValid(ent) and ply:GetNetVar("carrypos",nil) or ply:GetNetVar("carrypos2",nil)
	--local twohands = (ply:GetNetVar("carrymass",0) ~= 0 and ply:GetNetVar("carrymass",0) or ply:GetNetVar("carrymass2",0)) > 15
	local wep = IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon()
	local twohands = ply:GetNetVar("carrymass",0) > 15 or (!hg.CanUseLeftHand(ply) and wep and wep:GetClass() == "weapon_hands_sh")

	local norm
    local dist

    local TraceResult
    if IsValid(ent) then
		local bone = ent:TranslatePhysBoneToBone(bon)
		local wantedBoneMatrix = bone and ent:GetBoneMatrix(bone) or nil
		local wanted_pos = wantedBoneMatrix or ent:GetPos()

        if lpos then
            if not ent:IsRagdoll()then
                wanted_pos = ent:LocalToWorld(lpos)
            elseif wantedBoneMatrix then
                wanted_pos = LocalToWorld(lpos, angle_zero, wantedBoneMatrix:GetTranslation(), wantedBoneMatrix:GetAngles())
            end
        end
        dist = wanted_pos:Distance(ply_spine_pos)

		local start = ply_spine_pos
		local len = (wanted_pos - start):Length()
		len = math.min(len,40)
        local tr = {}

		tr.start = start
		tr.endpos = start + (wanted_pos - start):GetNormalized() * len
		tr.filter = ply
		TraceResult = util.TraceLine(tr)
		pos = TraceResult.HitPos - TraceResult.Normal * 4
		norm = wanted_pos - ply:EyePos()
	end

	local rh,lh = cachedLookupBone(ply, "ValveBiped.Bip01_R_Hand"), cachedLookupBone(ply, "ValveBiped.Bip01_L_Hand")
	local rhmat,lhmat = ply:GetBoneMatrix(rh), ply:GetBoneMatrix(lh)
    
	if pos then
        local dot = (pos - ply_spine_pos):GetNormalized():Dot(eyetr.Normal:Angle():Right())

		if wep and not ishgweapon(wep) then --USLESS PRATIIIIII PRASTIIIIII
			hg.bone.Set(ply, "spine", vector_origin, Angle(0, 0, -dot * 20), "holding")
			hg.bone.Set(ply, "spine2", vector_origin, Angle(0, 0, -dot * 25), "holding2")
			hg.bone.Set(ply, "head", vector_origin, -Angle(0, 0, -dot * 30), "holding3")
		end
        --Then you have to do it on the server, otherwise it will differ --!! not that much different

		--!! breaks accessories
        --local matang = ply_spine_matrix:GetAngles()
        --matang[2] = matang[2] - dot * 40
        --ply_spine_matrix:SetAngles(matang)
        --hg.bone_apply_matrix(ply, ply_spine_index, ply_spine_matrix)

		local amputee = ply.organism and ply.organism.larmamputated

		local posDot = (pos - ply_spine_pos):GetNormalized():Dot(ply_spine_matrix:GetAngles():Forward()) * -50
		local posMul = math_Clamp(-(-posDot / 20), 0.1, 1.5)
		local posMul2 = math_Clamp(-posDot / 20, -1, 1)
		local posMul3 = math_Clamp((-posDot + 30) / 20, 1, 2)

		ang1 = Angle(-30 * posMul,5,70 * -posMul2)
		ang2 = Angle(-30 * posMul,-5,-120 * -posMul3)

        if twohands or amputee then

            local oldpos = rhmat:GetTranslation()
            --pos = pos + LerpFT(0.01,ply.oldposrh or (pos - oldpos),pos - oldpos)
            pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
            pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
            pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

            rhmat:SetTranslation(pos)

            if norm then
                --local min, max = ent:GetModelBounds()
                --local len = max:Distance(min)
                --local tr = util.TraceLine({start = ent:GetPos() + -TraceResult.HitNormal:Angle():Right() * (len), endpos = ent:GetPos() + -TraceResult.HitNormal:Angle():Right() * (len) + TraceResult.HitNormal:Angle():Right() * len, filter = {ply, Entity(0)}})
                --local pos = tr.HitPos
                local pos,newang = LocalToWorld(vec2,ang2,pos,norm:Angle())
                rhmat:SetTranslation(pos)
                rhmat:SetAngles(newang)
            end

            hg.bone_apply_matrix(ply,rh,rhmat)
            
            ply.oldposrh = pos - oldpos
            self.rhandik = true
        end

        if amputee then return end

        local oldpos = lhmat:GetTranslation()
        pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
        pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
        pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

        if norm then
            local pos,newang = LocalToWorld(twohands and vec1 or vector_origin,ang1,pos,norm:Angle())
            lhmat:SetTranslation(pos)
            lhmat:SetAngles(newang)
        end
        
        if hg.CanUseLeftHand(ply) then
            hg.bone_apply_matrix(ply,lh,lhmat)
        end
        ply.oldposlh = pos - oldpos
        
        self.lhandik = true
    end
end

function hg.DragRightHand(ply,self,pos,norm,anglh)
    if not IsValid(ply) then return end   	
	
	--local ent = IsValid(ply:GetNetVar("carryent")) and ply:GetNetVar("carryent") or IsValid(ply:GetNetVar("carryent2")) and ply:GetNetVar("carryent2")
	--local pos = IsValid(ent) and ent:GetPos() or false
	--local bon = ply:GetNetVar("carrybone",0) ~= 0 and ply:GetNetVar("carrybone",0) or ply:GetNetVar("carrybone2",0)
	--local lpos = IsValid(ent) and (ply:GetNetVar("carrypos",nil) and ent:LocalToWorld(ply:GetNetVar("carrypos",nil)) or ply:GetNetVar("carrypos2",nil) and ent:LocalToWorld(ply:GetNetVar("carrypos2",nil)))
	--local twohands = (ply:GetNetVar("carrymass",0) ~= 0 and ply:GetNetVar("carrymass",0) or ply:GetNetVar("carrymass2",0)) > 15
	
	local norm = norm

	local rh = cachedLookupBone(ply, "ValveBiped.Bip01_R_Hand")
	local rhmat = ply:GetBoneMatrix(rh)
    
    self.rhandik = true
    
	if pos then
        local oldpos = rhmat:GetTranslation()
        pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
        pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
        pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

        if norm then
            local pos,newang = LocalToWorld(vecZero, anglh or angZero,pos,norm:Angle())
            rhmat:SetTranslation(pos)
            rhmat:SetAngles(newang)
        end

        hg.bone_apply_matrix(ply,rh,rhmat)
        ply.oldposrh = pos - oldpos
    end
end

function hg.DragLeftHand(ply, self, pos, norm, anglh)
    if not IsValid(ply) then return end
	
	--local ent = IsValid(ply:GetNetVar("carryent")) and ply:GetNetVar("carryent") or IsValid(ply:GetNetVar("carryent2")) and ply:GetNetVar("carryent2")
	--local pos = IsValid(ent) and ent:GetPos() or false
	--local bon = ply:GetNetVar("carrybone",0) ~= 0 and ply:GetNetVar("carrybone",0) or ply:GetNetVar("carrybone2",0)
	--local lpos = IsValid(ent) and (ply:GetNetVar("carrypos",nil) and ent:LocalToWorld(ply:GetNetVar("carrypos",nil)) or ply:GetNetVar("carrypos2",nil) and ent:LocalToWorld(ply:GetNetVar("carrypos2",nil)))
	--local twohands = (ply:GetNetVar("carrymass",0) ~= 0 and ply:GetNetVar("carrymass",0) or ply:GetNetVar("carrymass2",0)) > 15
	
	local norm = norm

	local lh = cachedLookupBone(ply, "ValveBiped.Bip01_L_Hand")
	local lhmat = ply:GetBoneMatrix(lh)
    
    self.lhandik = true
    
	if pos then
        local oldpos = lhmat:GetTranslation()
        pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
        pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
        pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

        if norm then
            local pos,newang = LocalToWorld(vecZero, anglh or angZero,pos,norm:Angle())
            lhmat:SetTranslation(pos)
            lhmat:SetAngles(newang)
        end

        hg.bone_apply_matrix(ply,lh,lhmat)
        ply.oldposlh = pos - oldpos
    end
end

function hg.DragLeftHand_Ex(ply, self, pos, ang, anglh)
    if not IsValid(ply) then return end

	local lh = cachedLookupBone(ply, "ValveBiped.Bip01_L_Hand")
	local lhmat = ply:GetBoneMatrix(lh)
    
    self.lhandik = true
    
	if pos then
        local oldpos = lhmat:GetTranslation()
        pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
        pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
        pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

        if ang then
            local pos,newang = LocalToWorld(vecZero, anglh or angZero,pos,ang)
            lhmat:SetTranslation(pos)
            lhmat:SetAngles(newang)
        end

        hg.bone_apply_matrix(ply,lh,lhmat)
        ply.oldposlh = pos - oldpos
    end
end

function hg.DragRightHand_Ex(ply, self, pos, ang, angrh)
    if not IsValid(ply) then return end

	local rh = cachedLookupBone(ply, "ValveBiped.Bip01_R_Hand")
	local rhmat = ply:GetBoneMatrix(rh)
    
    self.rhandik = true
    
	if pos then
        local oldpos = rhmat:GetTranslation()
        pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
        pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
        pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

        if ang then
            local pos,newang = LocalToWorld(vecZero, angrh or angZero,pos,ang)
            rhmat:SetTranslation(pos)
            rhmat:SetAngles(newang)
        end

        hg.bone_apply_matrix(ply,rh,rhmat)
        ply.oldposrh = pos - oldpos
    end
end

function hg.DragHandsToPos(ply,self,pos,twohanded,twohanddist,norm,angrh,anglh)
    if not IsValid(ply) then return end
    	
    local ply_spine_index = cachedLookupBone(ply, "ValveBiped.Bip01_Spine4")
    if !ply_spine_index then return end
    local ply_spine_matrix = ply:GetBoneMatrix(ply_spine_index)
    if !ply_spine_matrix then return end

	--local ent = IsValid(ply:GetNetVar("carryent")) and ply:GetNetVar("carryent") or IsValid(ply:GetNetVar("carryent2")) and ply:GetNetVar("carryent2")
	--local pos = IsValid(ent) and ent:GetPos() or false
	--local bon = ply:GetNetVar("carrybone",0) ~= 0 and ply:GetNetVar("carrybone",0) or ply:GetNetVar("carrybone2",0)
	--local lpos = IsValid(ent) and (ply:GetNetVar("carrypos",nil) and ent:LocalToWorld(ply:GetNetVar("carrypos",nil)) or ply:GetNetVar("carrypos2",nil) and ent:LocalToWorld(ply:GetNetVar("carrypos2",nil)))
	--local twohands = (ply:GetNetVar("carrymass",0) ~= 0 and ply:GetNetVar("carrymass",0) or ply:GetNetVar("carrymass2",0)) > 15
	local twohands = twohanded
	
	local norm = norm

	local rh,lh = cachedLookupBone(ply, "ValveBiped.Bip01_R_Hand"), cachedLookupBone(ply, "ValveBiped.Bip01_L_Hand")
	local rhmat,lhmat = ply:GetBoneMatrix(rh),ply:GetBoneMatrix(lh)
    
    self.lhandik = true
    
	if pos then
        if twohanded then
            self.rhandik = true

            local oldpos = rhmat:GetTranslation()
            --pos = pos + LerpFT(0.01,ply.oldposrh or (pos - oldpos),pos - oldpos)
            pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
            pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
            pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

            rhmat:SetTranslation(pos)

            if norm then
                local pos,newang = LocalToWorld(Vector(0, -twohanddist or -5,0),angrh or Angle(0,0,180),pos,norm:Angle())
                rhmat:SetTranslation(pos)
                rhmat:SetAngles(newang)
            end
            
            hg.bone_apply_matrix(ply,rh,rhmat)
            ply.oldposrh = pos - oldpos
        end


        local oldpos = lhmat:GetTranslation()
        pos.x = math_Clamp(pos.x, oldpos.x - 38, oldpos.x + 38)
        pos.y = math_Clamp(pos.y, oldpos.y - 38, oldpos.y + 38)
        pos.z = math_Clamp(pos.z, oldpos.z - 38, oldpos.z + 38)

        if norm then
            local pos,newang = LocalToWorld(Vector(0,twohands and twohanddist or 5 or 0,0), anglh or angZero,pos,norm:Angle())
            lhmat:SetTranslation(pos)
            lhmat:SetAngles(newang)
        end

        hg.bone_apply_matrix(ply,lh,lhmat)
        ply.oldposlh = pos - oldpos
    end
end

local meta = FindMetaTable("Entity")
function meta:PullLHTowards(towards, timetopull, mdl, offsets, callback)

    if !callback or !IsValid(self) then return end

    local ply = hg.RagdollOwner(self) or self
    local wep = ply:GetActiveWeapon()

    timer.Simple(timetopull, function()
        -- the callback changes the model of the gun, which is gone if it was put away or dropped
        if !IsValid(ply) or !IsValid(wep) or ply:GetActiveWeapon() != wep or !wep.GetWM or !IsValid(wep:GetWM()) then return end
        callback()
    end)

    do return end

    if towards == nil then
        ply.pullingTowards = nil
        ply.pullingTowardsStart = nil
        ply.pullingTowardsTime = nil
        ply.pullingTowardsWeapon = nil

        if IsValid(ply.pullingTowardsModel) then
            ply.pullingTowardsModel:Remove()
        end

        --ply.pullingMagNow = nil
        ply.pullingTowardsModel = nil
        ply.pullingTowardsOffsets = nil

        return
    end

    --ply.pullingMagNow = magNOW
    ply.pullingTowards = towards
    ply.pullingTowardsStart = CurTime()
    ply.pullingTowardsTime = timetopull
    ply.pullingTowardsWeapon = ply:GetActiveWeapon()
    ply.pullingTowardsCallback = callback
    if mdl then
        ply.pullingTowardsModel = ClientsideModel(mdl)
        ply.pullingTowardsModel:SetNoDraw(true)
        ply.pullingTowardsOffsets = offsets
        --ply.pullingTowardsModel:SetPos(self:GetPos())
    end
end
