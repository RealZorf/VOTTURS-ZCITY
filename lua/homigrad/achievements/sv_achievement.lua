hg.achievements = hg.achievements or {}
hg.achievements.achievements_data = hg.achievements.achievements_data or {}
hg.achievements.achievements_data.created_achevements = {}

local function loadPlayer(ply)
    if not hg.achievements.SqlActive or ply:IsBot() then return end

    local steamID64 = ply:SteamID64()
    local query = mysql:Select("hg_achievement_unlocks")
        query:Select("achievement")
        query:Where("steamid", steamID64)
        query:Callback(function(result)
            if not IsValid(ply) or ply.hgAchievements then return end

            if istable(result) and #result > 0 then
                local data = {}
                for i = 1, #result do
                    local ach = hg.achievements.GetAchievementInfo(result[i].achievement)
                    if ach then data[ach.key] = {value = ach.needed_value} end
                end
                ply.hgAchievements = data
                return
            end

            local legacy = mysql:Select("hg_achievements")
                legacy:Select("achievements")
                legacy:Where("steamid", steamID64)
                legacy:Callback(function(rows)
                    if not IsValid(ply) or ply.hgAchievements then return end
                    ply.hgAchievements = {}

                    for key, saved in pairs(istable(rows) and rows[1] and util.JSONToTable(rows[1].achievements) or {}) do
                        local ach = hg.achievements.GetAchievementInfo(key)
                        if ach and istable(saved) and (tonumber(saved.value) or 0) >= ach.needed_value then
                            hg.achievements.SetPlayerAchievement(ply, key, ach.needed_value, true)
                        end
                    end
                end)
            legacy:Execute()
        end)
    query:Execute()
end

hook.Add("DatabaseConnected", "AchievementsCreateData", function()
    mysql:RawQuery("CREATE TABLE IF NOT EXISTS `hg_achievement_unlocks` (`steamid` VARCHAR(20) NOT NULL, `achievement` VARCHAR(32) NOT NULL, PRIMARY KEY (`steamid`, `achievement`))")

    -- Old table, only read by the import above.
    local query = mysql:Create("hg_achievements")
        query:Create("steamid", "VARCHAR(20) NOT NULL")
        query:Create("steam_name", "VARCHAR(32) NOT NULL")
        query:Create("achievements", "TEXT NOT NULL")
        query:PrimaryKey("steamid")
    query:Execute()

    hg.achievements.SqlActive = true

    print("Achievements SQL database connected.")

    for _, ply in player.Iterator() do
        loadPlayer(ply)
    end
end)

hook.Add("PlayerInitialSpawn", "hg_Exp_OnInitSpawn", loadPlayer)

local replacement_img = "homigrad/vgui/models/star.png"

function hg.achievements.CreateAchievementType(key, needed_value, start_value, description, name, img, showpercent)
    img = img or replacement_img
    hg.achievements.achievements_data.created_achevements[key] = {
        start_value = start_value,
        needed_value = needed_value,
        description = description,
        name = name,
        img = img,
        key = key,
        showpercent = showpercent,
    }
end


function hg.achievements.GetAchievements()
    return hg.achievements.achievements_data.created_achevements
end


function hg.achievements.GetAchievementInfo(key)
    return hg.achievements.achievements_data.created_achevements[key]
end


function hg.achievements.GetPlayerAchievement(ply, key)
    return ply.hgAchievements and ply.hgAchievements[key] or {}
end


util.AddNetworkString("hg_NewAchievement")

function hg.achievements.SetPlayerAchievement(ply, key, val, silent)
    local data = ply.hgAchievements
    if not data then return end

    local ach = hg.achievements.GetAchievementInfo(key)
    if data[key] and data[key].value >= ach.needed_value then return end

    data[key] = {value = val}
    if val < ach.needed_value then return end

    local query = mysql:InsertIgnore("hg_achievement_unlocks")
        query:Insert("steamid", ply:SteamID64())
        query:Insert("achievement", key)
    query:Execute()

    if silent then return end

    net.Start("hg_NewAchievement")
        net.WriteString(ach.name)
        net.WriteString(ach.img)
    net.Send(ply)
end

function hg.achievements.AddPlayerAchievement(ply, key, val)
    local ach = hg.achievements.GetPlayerAchievement(ply, key)
    local ach_info = hg.achievements.GetAchievementInfo(key)

    hg.achievements.SetPlayerAchievement(ply, key, math.Approach(ach.value or ach_info.start_value, ach_info.needed_value, val))
end

util.AddNetworkString("req_ach")

net.Receive("req_ach", function(len, ply)
    if not ply.hgAchievements or (ply.ach_cooldown or 0) > CurTime() then return end
    ply.ach_cooldown = CurTime() + 2
    net.Start("req_ach")
        net.WriteTable(hg.achievements.GetAchievements())
        net.WriteTable(ply.hgAchievements)
    net.Send(ply)
end)

--if !hg.init_ach then
    -- braindeath
    hg.achievements.CreateAchievementType("brain",1,0,"Die from hypoxia.","I will definitely survive...", nil, false)
    -- death from drugs
    hg.achievements.CreateAchievementType("drugs",1,0,"Die from opioids overdose.","Overstimulated", nil, false)
    -- TERMINATOR
    hg.achievements.CreateAchievementType("illbeback",3,0,"Get shot in the head and get up alive.","I'll be back", nil, true)
    -- kill everyone
    hg.achievements.CreateAchievementType("killemall",1,0,"Kill everyone being a traitor and win the round\nplayers on the server should be more than 9.","Kill Em All", nil, false)
    -- russian roulette
    hg.achievements.CreateAchievementType("deadlygambling",10,0,"Survive 10 games of Russian roulette in one life.","Deadly Gambling", nil, true)
    -- lobotomized kill
    hg.achievements.CreateAchievementType("lobotomygaming",1,0,"Kill the traitor while having brain damage","Hydrogen bomb vs Lobotomized patient", nil, false)
    -- hot potato
    hg.achievements.CreateAchievementType("hotpotato",1,0,"Kill the traitor using his own grenade","Hot Potato", nil, false)
    -- please calm down
    hg.achievements.CreateAchievementType("bking", 1, 0, "Something terrible happened on that plane...", "Sir please calm down", nil, false)

    --hg.init_ach = true
--end

local roundply = 0

hook.Add("ZB_StartRound","hg_killemall_Acchivment",function()
    roundply = 0
    for k,v in player.Iterator() do
        roundply = roundply + 1
        v.hotpotato = nil
        if not v.hgAchievements then loadPlayer(v) end -- the query on join failed
    end
end)

hook.Add("ZB_TraitorWinOrNot","hg_killemall_Acchivment",function(ply,winner)
    --if gmod.GetGamemode() ~= "zcity" then return end

    if winner == 1 and (ply.HMCDRoundKillCount or 0) >= roundply - 1 and roundply >= 10 then
        hg.achievements.SetPlayerAchievement(ply,"killemall",1)
    end
end)

hook.Add("PlayerDeath", "hg_killemall_Acchivment", function(ply)
    hg.achievements.SetPlayerAchievement(ply, "deadlygambling", 0)

    if not ply.isTraitor then return end

    local killer, most = nil, 0
    for attacker, harm in pairs(zb.HarmDone[ply] or {}) do
        if harm > most then killer, most = attacker, harm end
    end
    if not IsValid(killer) or killer == ply then return end

    if killer:Alive() and killer.organism.brain >= 0.1 then
        hg.achievements.SetPlayerAchievement(killer, "lobotomygaming", 1)
    end

    if killer == ply.hotpotato then
        hg.achievements.SetPlayerAchievement(killer, "hotpotato", 1)
    end
end)

hook.Add("HomigradDamage","hg_illbeback_Acchivment",function(ply, dmgInfo, hitgroup, ent, harm, hitBoxs)
    --if gmod.GetGamemode() ~= "zcity" then return end
    if not ply:IsPlayer() then return end

    local inflictor = dmgInfo:GetInflictor()
    if ply.isTraitor and IsValid(inflictor) and inflictor.ishggrenade and inflictor.owner2 == ply and inflictor.owner ~= ply then
        ply.hotpotato = inflictor.owner
    end

    if (dmgInfo:IsDamageType(128) or dmgInfo:IsDamageType(DMG_BULLET)) and hitgroup == HITGROUP_HEAD then
        hg.achievements.SetPlayerAchievement(ply,"illbeback",1)
        ply.illbeback = CurTime() + 10
    end
end)

hook.Add("HG_OnOtrub","hg_illbeback_Acchivment",function(ply)
    if ply:IsRagdoll() then
        ply = hg.RagdollOwner(ply)
    end
    if hg.achievements.GetPlayerAchievement(ply,"illbeback")["value"] == 1 and (ply.illbeback or 0) > CurTime() then
        hg.achievements.SetPlayerAchievement(ply,"illbeback",2)
    end
end)

hook.Add("PlayerDeath","hg_illbeback_Acchivment",function(ply)
    hg.achievements.SetPlayerAchievement(ply,"illbeback",0)
end)

hook.Add("PlayerSilentDeath","hg_illbeback_Acchivment",function(ply)
    hg.achievements.SetPlayerAchievement(ply,"illbeback",0)
end)

hook.Add("HG_OnWakeOtrub","hg_illbeback_Acchivment",function(ply)
    if ply:IsRagdoll() then
        ply = hg.RagdollOwner(ply)
    end
    if hg.achievements.GetPlayerAchievement(ply,"illbeback")["value"] == 2 then
        hg.achievements.SetPlayerAchievement(ply,"illbeback",3)
    end
end)

hook.Add("HG_PlayerSay","burgerking",function(ply, txtTbl, txt)
    txt = txt:lower()
    if txt:find("sir", 1, true) and txt:find("please", 1, true) and txt:find("calm down", 1, true) then
        hg.achievements.SetPlayerAchievement(ply,"bking",1)
    end
end)
