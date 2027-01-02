hg.DynamicMusicV2 = hg.DynamicMusicV2 or {}
hg.DynamicMusicV2.Trakcs = hg.DynamicMusicV2.Trakcs or {}

--[[
    ["conditional track"] = {
        ["SelectPreset"] = function(ply)
            local intens = 0
            local org = ply.organism
            if org.adrenaline > 0.2 then
                intens = intens + 1
            end

            --and so on...
        end,

        ["Presets"] = {
            [1] = {"Name for layers1"}
            [2] = {
                ["Name for layers2"] = {volume = 1}, 
                ["Name for layers4"] = {volume = 1}
            }

            --I think it's clear...
        },

        ["Layers"] = {
            ["Name for layers1"] = ".wav .mp3 path to any file that the game can eat",
            ["Name for layers2"] = ".wav .mp3 path to any file that the game can eat",
            ["Name for layers3"] = ".wav .mp3 path to any file that the game can eat",
            ["Name for layers4"] = ".wav .mp3 path to any file that the game can eat",
            ["Name for layers5"] = ".wav .mp3 path to any file that the game can eat",
        }
    }
--]]

local function basicSelectPreset(ply)
    local intens = 0
    local org = ply.organism
    if org.adrenaline > 0.2 then
        intens = intens + 1
    end

    return intens
end

local function AddTrack(strName, tPresets, tLayers, fSelectPreset, strAuthor, strNormalName, iBPM, fOffset)
    hg.DynamicMusicV2.Trakcs[strName] = {}
    local Track = hg.DynamicMusicV2.Trakcs[strName]

    Track["Presets"] = tPresets
    Track["Layers"] = tLayers
    Track["SelectPreset"] = fSelectPreset or basicSelectPreset
    Track["Author"] = strAuthor or "Unknown"
    Track["Name"] = strNormalName or "Unknown"
    Track["BPM"] = iBPM
    Track["Offset"] = fOffset
end

AddTrack(
    "overdose",
    { -- Presets
        [0] = {
            --["kick"]        = { volume = 2 },
            --["perc"]        = { volume = 1 },
            --["synth_bass"]        = { volume = 0.5 },
            --["synth_keys"]        = { volume = 2 },
            --["weird"]        = { volume = 2 },
        },
        [1] = {
            --["kick"]        = { volume = 1 },
            --["perc"]        = { volume = 0.5 },
            ["synth_bass"]        = { volume = 0.5 },
            --["synth_keys"]        = { volume = 2 },
            --["weird"]        = { volume = 2 },
        },
        [2] = {
            ["kick"]        = { volume = 1 },
            ["perc"]        = { volume = 0.5 },
            ["synth_bass"]        = { volume = 0.7 },
            --["synth_keys"]        = { volume = 1 },
            --["weird"]        = { volume = 1 },
        },
        [3] = {
            ["kick"]        = { volume = 1 },
            ["perc"]        = { volume = 1 },
            ["synth_bass"]        = { volume = 2 },
            --["synth_keys"]        = { volume = 1 },
            ["weird"]        = { volume = 0.5 },
        },
        [4] = {
            ["kick"]        = { volume = 1 },
            ["perc"]        = { volume = 1 },
            ["synth_bass"]        = { volume = 2 },
            ["synth_keys"]        = { volume = 1 },
            ["weird"]        = { volume = 2 },
        },
        [5] = {
            ["kick"]        = { volume = 2 },
            ["perc"]        = { volume = 1 },
            ["synth_bass"]        = { volume = 2 },
            ["synth_keys"]        = { volume = 1 },
            ["weird"]        = { volume = 2 },
        },
    },
    { -- Layers
        ["kick"] = "zcity_ost/uzelezz/overdose/kick.wav",
        ["perc"] = "zcity_ost/uzelezz/overdose/perc.wav",
        ["synth_bass"] = "zcity_ost/uzelezz/overdose/synth_bass.wav",
        ["synth_keys"] = "zcity_ost/uzelezz/overdose/synth_keys.wav",
        ["weird"] = "zcity_ost/uzelezz/overdose/weird.wav",
    },
    function(ply)
        local intens = 0
        local org = ply.organism
        if (!org or org.otrub) or !ply:Alive() then return -1 end

        if org.noradrenaline and org.noradrenaline > 0 then
            local timediff = SysTime() - hg.noradrenalineStartTime
            local add = hg.GetCurrentCharacter(ply):GetVelocity():LengthSqr() > 650 * 650 and 1 or 0
            return math.min(5, (org.noradrenaline > 1.5 and 5 or (timediff < 3) and 1 or timediff < 8 and 2 or (org.noradrenaline > 0.6 and 3 or org.noradrenaline > 0.3 and 2 or org.noradrenaline > 0.1 and 1 or 0)) + add)
        end

        if org.fear > 0.1 then
            intens = intens + 1
        end

        if org.fear > 0.6 then
            intens = intens + 1
        end

        if org.adrenaline > 0.1 then
            intens = intens + 1
        end

        if org.adrenaline > 1.5 then
            intens = intens + 1
        end

        if org.adrenaline > 2.5 then
            intens = intens + 1
        end
        
        return intens
    end,
    "uzelezz",
    "Overdose",
    160,
    0.1
)

AddTrack(
    "final_heartbeat",
    { -- Presets
        [0] = {
            ["kick"]        = { volume = 1 },
            --["cymbal"]        = { volume = 2 },
            --["synth_bass"]        = { volume = 2 },
            --["synth_bass2"]        = { volume = 2 },
            --["synth_perc"]        = { volume = 2 },
            --["ride"]        = { volume = 2 },
            ["keys"]        = { volume = 1 },
        },
        [1] = {
            ["kick"]        = { volume = 2 },
            ["cymbal"]        = { volume = 1 },
            --["synth_bass"]        = { volume = 2 },
            --["synth_bass2"]        = { volume = 2 },
            --["synth_perc"]        = { volume = 2 },
            ["ride"]        = { volume = 1 },
            ["keys"]        = { volume = 2 },
        },
        [2] = {
            ["kick"]        = { volume = 2 },
            ["cymbal"]        = { volume = 2 },
            ["synth_bass"]        = { volume = 2 },
            --["synth_bass2"]        = { volume = 2 },
            --["synth_perc"]        = { volume = 2 },
            ["ride"]        = { volume = 2 },
            ["keys"]        = { volume = 2 },
        },
        [3] = {
            ["kick"]        = { volume = 2 },
            ["cymbal"]        = { volume = 2 },
            --["synth_bass"]        = { volume = 2 },
            ["synth_bass2"]        = { volume = 2 },
            --["synth_perc"]        = { volume = 2 },
            ["ride"]        = { volume = 2 },
            ["keys"]        = { volume = 2 },
        },
    },
    { -- Layers
        ["kick"] = "zcity_ost/uzelezz/final_heartbeat/kick.wav",
        ["cymbal"] = "zcity_ost/uzelezz/final_heartbeat/cymbal.wav",
        ["synth_bass"] = "zcity_ost/uzelezz/final_heartbeat/synth_bass.wav",
        ["synth_bass2"] = "zcity_ost/uzelezz/final_heartbeat/synth_bass2.wav",
        ["synth_perc"] = "zcity_ost/uzelezz/final_heartbeat/synth_perc.wav",
        ["ride"] = "zcity_ost/uzelezz/final_heartbeat/ride.wav",
        ["keys"] = "zcity_ost/uzelezz/final_heartbeat/keys.wav",
    },
    function(ply)
        local intens = 0
        local org = ply.organism
        if (!org or org.otrub) or !ply:Alive() then return -1 end
        
        return 2
    end,
    "uzelezz",
    "Final Heartbeat",
    140,
    0.15
)