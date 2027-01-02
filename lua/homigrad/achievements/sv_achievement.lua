hg.achievements = hg.achievements or {}
hg.achievements.achievements_data = hg.achievements.achievements_data or {}
hg.achievements.achievements_data.created_achevements = {}

local unlockedPlayers = 0

local function updatePercents()
    for _, ach in pairs(hg.achievements.GetAchievements()) do
        ach.percent = math.Round((ach.unlocks or 0) / math.max(unlockedPlayers, 1) * 100, 1)
    end
end

local savePlayer

local function loadPlayer(ply)
    if not hg.achievements.SqlActive or ply:IsBot() then return end

    local steamID64 = ply:SteamID64()
    local query = mysql:Select("hg_achievements")
        query:Select("achievements")
        query:Where("steamid", steamID64)
        query:Callback(function(rows)
            if not IsValid(ply) or ply.hgAchievements then return end

            local row = istable(rows) and rows[1]
            local saved = util.JSONToTable(row and row.achievements or "{}")
            if not saved then
                ErrorNoHalt("[Achievements] Broken achievements in the row of " .. steamID64 .. ", not loading or saving them.\n")
                return
            end

            if not row then
                local insert = mysql:InsertIgnore("hg_achievements")
                    insert:Insert("steamid", steamID64)
                    insert:Insert("steam_name", "")
                    insert:Insert("achievements", "{}")
                insert:Execute()
            end

            local update = mysql:Update("hg_achievements")
                update:Update("steam_name", ply:Name())
                update:Where("steamid", steamID64)
            update:Execute()

            ply.hgAchievements = {}
            local upgraded = false
            for key, value in pairs(saved) do
                local ach = hg.achievements.GetAchievementInfo(key)
                -- older rows store {value = n} instead of a plain number
                if istable(value) then
                    value = tonumber(value.value)
                    upgraded = true
                end
                if isnumber(value) then
                    ply.hgAchievements[key] = {value = ach and math.min(value, ach.needed_value) or value}
                end
            end

            -- save only after every entry has been read
            if upgraded then
                ply.hgAchievementsChanged = true
                savePlayer(ply)
            end
        end)
    query:Execute()
end

local function start()
    hg.achievements.SqlActive = true
    print("Achievements SQL database connected.")

    mysql:RawQuery("SELECT `achievements` FROM `hg_achievements`", function(rows)
        unlockedPlayers = 0
        for _, ach in pairs(hg.achievements.GetAchievements()) do ach.unlocks = 0 end

        for _, row in ipairs(rows or {}) do
            local unlockedAny = 0
            for key, value in pairs(util.JSONToTable(row.achievements) or {}) do
                local ach = hg.achievements.GetAchievementInfo(key)
                if ach and isnumber(value) and value >= ach.needed_value then
                    ach.unlocks = ach.unlocks + 1
                    unlockedAny = 1
                end
            end
            unlockedPlayers = unlockedPlayers + unlockedAny
        end
        updatePercents()
    end)

    for _, ply in player.Iterator() do
        loadPlayer(ply)
    end
end

hook.Add("DatabaseConnected", "AchievementsCreateData", function()
    local query = mysql:Create("hg_achievements")
        query:Create("steamid", "VARCHAR(20) NOT NULL")
        query:Create("steam_name", "VARCHAR(32) NOT NULL")
        query:Create("achievements", "TEXT NOT NULL")
        query:PrimaryKey("steamid")
    query:Execute()

    if file.Exists("zbattle/achievements_merged.txt", "DATA") then
        start()
        return
    end

    if mysql.module == "mysqloo" then mysql:RawQuery("ALTER TABLE `hg_achievements` MODIFY `achievements` TEXT NOT NULL") end
    mysql:RawQuery("CREATE TABLE IF NOT EXISTS `hg_achievement_unlocks` (`steamid` VARCHAR(20) NOT NULL, `achievement` VARCHAR(32) NOT NULL, PRIMARY KEY (`steamid`, `achievement`))")
    mysql:RawQuery("CREATE TABLE IF NOT EXISTS `hg_achievement_progress` (`steamid` VARCHAR(20) NOT NULL, `achievement` VARCHAR(32) NOT NULL, `value` INT NOT NULL, PRIMARY KEY (`steamid`, `achievement`))")

    mysql:RawQuery("SELECT `steamid`, `achievements` FROM `hg_achievements`", function(existing)
        local current, broken = {}, {}
        for _, row in ipairs(existing or {}) do
            current[row.steamid] = util.JSONToTable(row.achievements)
            if not current[row.steamid] then
                broken[row.steamid] = true
                print("Not merging achievements of " .. row.steamid .. ": the saved row can't be read.")
            end
        end

        mysql:RawQuery("SELECT `steamid`, `achievement`, 2147483647 AS `value` FROM `hg_achievement_unlocks` UNION ALL SELECT `steamid`, `achievement`, `value` FROM `hg_achievement_progress`", function(rows)
            local players = {}
            for _, row in ipairs(rows or {}) do
                local ach = hg.achievements.GetAchievementInfo(row.achievement)
                if not ach or broken[row.steamid] then continue end

                local data = players[row.steamid]
                if not data then
                    data = {}
                    players[row.steamid] = data
                    for key, value in pairs(current[row.steamid] or {}) do
                        -- older rows store {value = n} instead of a plain number
                        if istable(value) then value = tonumber(value.value) end
                        if isnumber(value) then data[key] = value end
                    end
                end
                data[ach.key] = math.max(data[ach.key] or 0, math.min(tonumber(row.value), ach.needed_value))
            end

            local left = table.Count(players)
            print("Merging the achievements of " .. left .. " players into hg_achievements.")
            for steamID64, data in pairs(players) do
                local insert = mysql:InsertIgnore("hg_achievements")
                    insert:Insert("steamid", steamID64)
                    insert:Insert("steam_name", "")
                    insert:Insert("achievements", "{}")
                insert:Execute()

                local update = mysql:Update("hg_achievements")
                    update:Update("achievements", util.TableToJSON(data))
                    update:Where("steamid", steamID64)
                    update:Callback(function()
                        left = left - 1
                        if left == 0 then file.Write("zbattle/achievements_merged.txt", "hg_achievement_unlocks and hg_achievement_progress were merged into hg_achievements") end
                    end)
                update:Execute()
            end

            start()
        end)
    end)
end)

hook.Add("PlayerInitialSpawn", "hg_Exp_OnInitSpawn", loadPlayer)

function savePlayer(ply)
    if not ply.hgAchievementsChanged then return end
    ply.hgAchievementsChanged = nil

    local data = {}
    for key, saved in pairs(ply.hgAchievements) do
        local ach = hg.achievements.GetAchievementInfo(key)
        if not ach or ach.save_progress or saved.value >= ach.needed_value then data[key] = saved.value end
    end

    local query = mysql:Update("hg_achievements")
        query:Update("achievements", util.TableToJSON(data))
        query:Where("steamid", ply:SteamID64())
    query:Execute()
end

hook.Add("PlayerDisconnected", "hg_achievements_save", savePlayer)

hook.Add("ZB_EndRound", "hg_achievements_save", function()
    for _, ply in player.Iterator() do
        if ply.hgPeaceful and ply:Alive() and ply:Team() ~= TEAM_SPECTATOR then hg.achievements.AddPlayerAchievement(ply, "pacifist", 1) end
        ply.hgPeaceful = nil
        savePlayer(ply)
    end
end)

function hg.achievements.CreateAchievementType(key, needed_value, name, description, unlocked_description, save_progress, reward)
    hg.achievements.achievements_data.created_achevements[key] = {
        needed_value = needed_value,
        description = description,
        unlocked_description = unlocked_description,
        name = name,
        img = "achievements/" .. key .. ".jpg",
        key = key,
        save_progress = save_progress,
        reward = reward,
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
    if not data or zb.CROUND == "sandbox" and val > 0 and not silent then return end

    local ach = hg.achievements.GetAchievementInfo(key)
    if data[key] and data[key].value >= ach.needed_value then return end

    if val < ach.needed_value then
        data[key] = {value = val}
        if ach.save_progress then ply.hgAchievementsChanged = true end
        return
    end

    local first = 1
    for other, saved in pairs(data) do
        local info = hg.achievements.GetAchievementInfo(other)
        if info and saved.value >= info.needed_value then first = 0 break end
    end
    unlockedPlayers = unlockedPlayers + first
    ach.unlocks = (ach.unlocks or 0) + 1
    updatePercents()

    data[key] = {value = val}
    ply.hgAchievementsChanged = true
    savePlayer(ply)

    if not silent then
        net.Start("hg_NewAchievement")
            net.WriteString(ach.name)
            net.WriteString(ach.img)
        net.Send(ply)
    end

    for other, info in pairs(hg.achievements.GetAchievements()) do
        if other ~= "gooutside" and (not data[other] or data[other].value < info.needed_value) then return end
    end
    hg.achievements.SetPlayerAchievement(ply, "gooutside", 1)
end

function hg.achievements.AddPlayerAchievement(ply, key, val)
    local ach = hg.achievements.GetPlayerAchievement(ply, key)
    local ach_info = hg.achievements.GetAchievementInfo(key)

    hg.achievements.SetPlayerAchievement(ply, key, math.Approach(ach.value or 0, ach_info.needed_value, val))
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

hg.achievements.CreateAchievementType("realhero", 1, "A Real Hero", "Not all heroes wear a badge.", "Kill the traitor as an innocent bystander.", nil, "warmcap")
hg.achievements.CreateAchievementType("banzai", 100, "Banzai!", "Kill 100 people with a katana.", nil, true, "headband kamikadze")
hg.achievements.CreateAchievementType("bestinthewest", 1, "Best in the West", "There's a new sheriff in town.", "Kill the traitor as the Sheriff in Wild West.", nil, "head_cowboy")
hg.achievements.CreateAchievementType("countermeasure", 25, "Countermeasure", "Win 25 Team Deathmatch rounds as the Counter Terrorists.", nil, true, "arctic_balaclava")
hg.achievements.CreateAchievementType("hostileintent", 25, "Hostile Intent", "Win 25 Team Deathmatch rounds as the Terrorists.", nil, true, "phoenix_balaclava")
hg.achievements.CreateAchievementType("stayingalive", 50, "Staying Alive", "Bring 50 people back from the dead with a defibrillator.", nil, true, "cap nurse")
hg.achievements.CreateAchievementType("tisbutascratch", 100, "Tis But A Scratch", "Kill 100 people with the Iron Longsword.", nil, true, "medieval hood")
hg.achievements.CreateAchievementType("tryhard", 1000, "Tryhard", "Kill 1,000 people.", nil, true, "bandana ghost")
hg.achievements.CreateAchievementType("wisconsin", 100, "Welcome to Wisconsin", "Eat 100 bodies.", "Eat 100 bodies as the Cannibal.", true, "facecover_halloween_vampire")
hg.achievements.CreateAchievementType("glorp", 1, "Glorp", "Something with antennae is loose on this server.", "Kill Zorf.", nil, "vottur")
hg.achievements.CreateAchievementType("iwanttobelieve", 1, "I Want to Believe", "The truth is out there, and it can bleed.", "Kill Jensen.", nil, "facecover_halloween_slander")
hg.achievements.CreateAchievementType("calledshotgun", 1, "Called Shotgun", "Somebody here is named after his favorite gun.", "Kill Shotgun.", nil, "facecover_halloween_jason")
hg.achievements.CreateAchievementType("lastcommit", 1, "Pat's Last Commit", "Make sure he never pushes to main again.", "Kill Pat.", nil, "straw hat")
hg.achievements.CreateAchievementType("headofthehouse", 1, "Head of the House", "His name is on the door. Take the house from him.", "Kill Vottur.", nil, "welding glasses")
hg.achievements.CreateAchievementType("gooutside", 1, "Go Outside", "There is nothing left for you here.", "Unlock every other achievement.", nil, "leather bag")
hg.achievements.CreateAchievementType("tragedy", 10, "Tragedy", "Win 10 Overstimulated rounds as the shooter before SWAT arrives.", nil, true, "fe_mime_mask")
hg.achievements.CreateAchievementType("deadlygambling", 10, "Deadly Gambling", "Survive 10 games of Russian roulette in one life.", nil, nil, "headband")
hg.achievements.CreateAchievementType("hotpotato", 1, "Hot Potato", "I believe you dropped this.", "Kill the traitor with his own grenade.")
hg.achievements.CreateAchievementType("lobotomygaming", 1, "Hydrogen Bomb vs Lobotomized Patient", "You are not thinking straight, and he still lost.", "Kill the traitor while having brain damage.")
hg.achievements.CreateAchievementType("brain", 1, "I Will Definitely Survive...", "Just keep breathing.", "Die from hypoxia.")
hg.achievements.CreateAchievementType("illbeback", 3, "I'll Be Back", "That should have killed you.", "Get shot in the head and get back up.")
hg.achievements.CreateAchievementType("killemall", 1, "Kill Em All", "Leave nobody to tell the story.", "Kill everyone as the traitor and win, with at least 10 players.")
hg.achievements.CreateAchievementType("drugs", 1, "One Too Many", "Nothing hurts anymore.", "Die from an opioid overdose.")
hg.achievements.CreateAchievementType("bking", 1, "Sir, Please Calm Down", "Something terrible happened on that plane...", "Tell somebody \"Sir, please calm down\" in chat.")
hg.achievements.CreateAchievementType("flightschool", 1, "Flight School", "Please keep clear of the aircraft.", "Kill a player with the rotor of a helicopter.", nil, "aviators")
hg.achievements.CreateAchievementType("thelawwon", 1, "I Fought the Law", "...and the law won.", "Kill the traitor as the Police or National Guard.")
hg.achievements.CreateAchievementType("feral", 100, "Feral", "Kill 100 people with a hatchet.", nil, true, "hw_headdress")
hg.achievements.CreateAchievementType("graveyard", 1, "Welcome to the Graveyard", "Everybody ends up here eventually.", "Die for the first time.")
hg.achievements.CreateAchievementType("firstblood", 1, "First Blood", "You never forget your first.", "Kill somebody for the first time.")
hg.achievements.CreateAchievementType("hoarder", 10000, "Hoarder", "Search 10,000 containers.", nil, true)
hg.achievements.CreateAchievementType("pacifist", 100, "Wouldn't Hurt a Fly", "Survive 100 rounds without killing anyone.", nil, true)

local roundply = 0

local victimAchievements = {
    ["76561198244107984"] = "glorp",
    ["76561198188156215"] = "calledshotgun",
    ["76561198037779517"] = "lastcommit",
    ["76561198049768315"] = "headofthehouse",
    ["76561198995673730"] = "iwanttobelieve",
}

hook.Add("ZB_StartRound","hg_killemall_Acchivment",function()
    roundply = 0
    for k,v in player.Iterator() do
        roundply = roundply + 1
        v.hotpotato = nil
        v.hurtBy = nil
        v.hgPeaceful = true
        if not v.hgAchievements then loadPlayer(v) end -- the query on join failed

        local ownAchievement = victimAchievements[v:SteamID64()]
        if ownAchievement then hg.achievements.SetPlayerAchievement(v, ownAchievement, 1) end
    end
end)

hook.Add("ZB_TraitorWinOrNot","hg_killemall_Acchivment",function(ply,winner)
    --if gmod.GetGamemode() ~= "zcity" then return end

    if winner == 1 and (ply.HMCDRoundKillCount or 0) >= roundply - 1 and roundply >= 10 then
        hg.achievements.SetPlayerAchievement(ply,"killemall",1)
    end
end)

local weaponAchievements = {
    weapon_hg_katana = "banzai",
    weapon_katana = "banzai",
    iron_sword = "tisbutascratch",
    weapon_hatchet = "feral",
    weapon_hatchethmcd = "feral",
    glide_rotor = "flightschool",
}

hook.Add("PlayerDeath", "hg_killemall_Acchivment", function(ply)
    hg.achievements.SetPlayerAchievement(ply, "deadlygambling", 0)
    hg.achievements.SetPlayerAchievement(ply, "graveyard", 1)

    ply.hgPeaceful = nil

    local killer, weapon, most = nil, nil, 0
    for attacker, hurt in pairs(ply.hurtBy or {}) do
        local score = CurTime() - hurt.time < 3 and 1000000 + hurt.time or hurt.harm
        if IsValid(attacker) and score > most then killer, weapon, most = attacker, hurt.weapon, score end
    end
    ply.hurtBy = nil
    if not killer or killer == ply then return end

    killer.hgPeaceful = nil
    hg.achievements.SetPlayerAchievement(killer, "firstblood", 1)
    hg.achievements.AddPlayerAchievement(killer, "tryhard", 1)

    local weaponAchievement = weaponAchievements[weapon]
    if weaponAchievement then
        hg.achievements.AddPlayerAchievement(killer, weaponAchievement, 1)
    end

    local victimAchievement = victimAchievements[ply:SteamID64()]
    if victimAchievement then
        hg.achievements.SetPlayerAchievement(killer, victimAchievement, 1)
    end

    if not ply.isTraitor then return end

    if killer:Alive() and killer.organism.brain >= 0.1 then
        hg.achievements.SetPlayerAchievement(killer, "lobotomygaming", 1)
    end

    if killer == ply.hotpotato then
        hg.achievements.SetPlayerAchievement(killer, "hotpotato", 1)
    end

    if killer.isPolice then
        hg.achievements.SetPlayerAchievement(killer, "thelawwon", 1)
    elseif killer.isGunner then
        if CurrentRound().Type == "wildwest" then
            hg.achievements.SetPlayerAchievement(killer, "bestinthewest", 1)
        end
    elseif not killer.isTraitor then
        hg.achievements.SetPlayerAchievement(killer, "realhero", 1)
    end
end)

hook.Add("OnNPCKilled", "hg_pacifist_Acchivment", function(_, attacker)
    if IsValid(attacker) then attacker.hgPeaceful = nil end
end)

hook.Add("InitPostEntity", "hg_stayingalive_Acchivment", function()
    local defib = weapons.GetStored("weapon_defibrilator_homigrad")
    if not defib then return end

    local heal = defib.Heal
    defib.Heal = function(self, ent, mode, bone)
        local revived = heal(self, ent, mode, bone)
        if revived and mode == 2 then
            hg.achievements.AddPlayerAchievement(self:GetOwner(), "stayingalive", 1)
        end
        return revived
    end
end)

hook.Add("HomigradDamage","hg_illbeback_Acchivment",function(ply, dmgInfo, hitgroup, ent, harm, hitBoxs)
    --if gmod.GetGamemode() ~= "zcity" then return end
    if not ply:IsPlayer() then ply = hg.RagdollOwner(ply) end
    if not IsValid(ply) then return end

    local attacker, inflictor = dmgInfo:GetAttacker(), dmgInfo:GetInflictor()
    if zb.ROUND_STATE == 1 and IsValid(attacker) and attacker:IsPlayer() and not zb.IsKarmaExemptDamage(dmgInfo) then
        ply.hurtBy = ply.hurtBy or {}
        local hurt = ply.hurtBy[attacker] or {harm = 0}
        hurt.harm = hurt.harm + harm
        hurt.time = CurTime()
        if IsValid(inflictor) then hurt.weapon = inflictor.wep or inflictor:GetClass() end
        ply.hurtBy[attacker] = hurt
    end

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
    ply.hurtBy = nil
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
