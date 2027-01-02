MODE.name = "hl2dm"
MODE.PrintName = "Half-Life 2 Deathmatch"

MODE.Chance = 0.05

MODE.LootSpawn = false
MODE.SkipSpawnAppearance = true

function MODE:ClearPlayerRoles() --Thanks to the deck!!
    for _, ply in player.Iterator() do
        ply:SetNWString("PlayerRole", "")
    end
end

function MODE.GuiltCheck(Attacker, Victim, add, harm, amt)
	return 1, true--returning true so guilt bans
end

util.AddNetworkString("hl2dm_start")
function MODE:Intermission()
	game.CleanUpMap()

	for i, ply in player.Iterator() do
		ply:SetupTeam(ply:Team())
	end

	net.Start("hl2dm_start")
	net.Broadcast()
end

function MODE:CheckAlivePlayers()
	return zb:CheckAliveTeams(true)
end

function MODE:ShouldRoundEnd()
	local endround, winner = zb:CheckWinner(self:CheckAlivePlayers())
	--print("ShouldRoundEnd", endround, winner)
	return endround
end

function MODE:RoundStart()
end

function MODE:GetPlySpawn(ply)
end

function MODE:GiveEquipment()
	local roundData = self.saved
	timer.Simple(0.1, function()
		if CurrentRound() ~= self or self.saved ~= roundData or zb.ROUND_STATE ~= 0 then return end

		local elites = 1
		local medics = 1
		local grenadiers = 1
		local shotgunners = 1
		local snipersC = 1
		local snipersR = 1

		local players_alive = zb:CheckPlaying()
		local leader = false
		table.Shuffle(players_alive)
		zb.StaggerPlayers(players_alive, function(ply)
			local teamId = ply:Team()
			if teamId ~= 0 and teamId ~= 1 then return end

			ply:SetSuppressPickupNotices(true)
			ply.noSound = true
			ply.subClass = nil
			ply.leader = nil
			ply:SetNWString("PlayerRole", "")

			ply:Give("weapon_hands_sh")
			ply:SelectWeapon("weapon_hands_sh")

			if teamId == 1 then
				if elites > 0 and not ply.subClass then
					elites = elites - 1
					ply.subClass = "elite"
					if not leader then
						ply.leader = true
						ply:SetNWString("PlayerRole", "Elite")
						leader = true
					end
				end

				if shotgunners > 0 and not ply.subClass then
					shotgunners = shotgunners - 1
					ply.subClass = "shotgunner"
					ply:SetNWString("PlayerRole", "Shotgunner")
				end

				if snipersC > 0 and (#players_alive > 6) and not ply.subClass then
					snipersC = snipersC - 1
					ply.subClass = "sniper"
					local points = zb.GetMapPoints( "HL2DM_SNIPERSPAWN" )
					if #points > 0 then
						ply:SetPos(points[math.random(#points)].pos)
					end
				end
			else
				if medics > 0 and not ply.subClass then
					medics = medics - 1
					ply.subClass = "medic"
				end

				if grenadiers > 0 and (#players_alive > 6) and not ply.subClass then
					grenadiers = grenadiers - 1
					ply.subClass = "grenadier"
				end

				if snipersR > 0 and (#players_alive > 6) and not ply.subClass then
					snipersR = snipersR - 1
					ply.subClass = "sniper"
					local points = zb.GetMapPoints( "HL2DM_CROSSBOWSPAWN" )
					if #points > 0 then
						ply:SetPos(points[math.random(#points)].pos)
					end
				end
			end
			
			local inv = ply:GetNetVar("Inventory") or {}
			inv.Weapons = inv.Weapons or {}
			inv.Weapons.hg_sling = true
			ply:SetNetVar("Inventory", inv)

			local className = teamId == 1 and "Combine" or "Rebel"
			local ok = pcall(ply.SetPlayerClass, ply, className)

			ply:SetSuppressPickupNotices(false)
			if ok then
				timer.Simple(0.1, function()
					if IsValid(ply) then ply.noSound = false end
				end)
			else
				ply.noSound = false
			end
		end)
	end)
end

function MODE:RoundThink()
end

function MODE:GetTeamSpawn()
	return zb.TranslatePointsToVectors(zb.GetMapPoints( "HMCD_TDM_T" )), zb.TranslatePointsToVectors(zb.GetMapPoints( "HMCD_TDM_CT" ))
end

function MODE:CanSpawn()
end

util.AddNetworkString("hl2dm_roundend")
function MODE:EndRound()
	local team0, team1, winnerteam = 0, 0, 0
	for _, ply in player.Iterator() do
		if ply:Alive() and ply:Team() == 0 then
			team0 = team0 + 1
		elseif ply:Alive() and ply:Team() == 1 then
			team1 = team1 + 1
		end
	end
	if team0 > team1 then
		winnerteam = 0 -- rebel wins
	elseif team1 > team0 then
		winnerteam = 1 -- combine winds
	elseif team0 == team1 then
		winnerteam = 2 -- draw
	elseif team0 == 0 and team1 == 0 then
		winnerteam = 3 -- everybody died
	end
	--print("Endround winnerteam ", winnerteam)
	self:ClearPlayerRoles()
	timer.Simple(2,function()
		net.Start("hl2dm_roundend")
		net.Broadcast()
	end)
end

function MODE:PlayerDeath(ply)
end

function MODE:CanLaunch()
	return true
    --[[local TPoints = zb.GetMapPoints("HMCD_TDM_T")
    local CTPoints = zb.GetMapPoints("HMCD_TDM_CT")
    if TPoints and #TPoints > 0 and CTPoints and #CTPoints > 0 then
        return true
    end
    return false]]
end

util.AddNetworkString("ZB_RequestAirStrike")

local ACD_NextAirstrikeTime = 0 
local ACD_MaxStrikes = 2 
local ACD_StrikesLeft = {} 


local function FindAccessibleAngle(pos)
    for i = 1, 50 do
        local ang = AngleRand()
        local trace = util.QuickTrace(pos, ang:Forward() * 10000)
        if trace.HitSky then
            return ang
        end
    end
    return nil
end


local function FindCanisterPos(pos, normal, dist)
    local offsetPos = pos + normal * 10
    local trace = util.QuickTrace(offsetPos, -normal * dist * 2)
    
    if trace.Hit and util.PointContents(offsetPos) ~= CONTENTS_SOLID then
        local ang = FindAccessibleAngle(trace.HitPos + normal * 7)
        if ang then
            return {
                Pos = trace.HitPos + normal * 7,
                Ang = ang
            }
        end
    end
    return nil
end


local function AirStrike(pos, normal, ply)
    if CurTime() < ACD_NextAirstrikeTime then return end 
    local canisterData = FindCanisterPos(pos, normal, 1000)
    
    if canisterData then
        local ent = ents.Create("env_headcrabcanister")
        ent:SetPos(canisterData.Pos)
        ent:SetAngles(canisterData.Ang)
        ent:SetKeyValue("spawnflags", 8192)
        ent:Spawn()
        ent:Activate()
        ent:SetKeyValue("FlightSpeed", 5000)
        ent:SetKeyValue("FlightTime", 5)
        ent:SetKeyValue("SmokeLifetime", 30)
        ent:SetKeyValue("HeadcrabType", math.random(0, 2))
        ent:SetKeyValue("HeadcrabCount", 0)
        ent:SetKeyValue("Damage", 200)
        ent:SetKeyValue("DamageRadius", 300)
        ent:Fire("FireCanister")

        ACD_NextAirstrikeTime = CurTime() + 70
        ACD_StrikesLeft[ply] = (ACD_StrikesLeft[ply] or ACD_MaxStrikes) - 1
    end
end


net.Receive("ZB_RequestAirStrike", function(len, ply)
	if not ply.leader or not ply:Alive() then return end

    if ACD_StrikesLeft[ply] == nil then
        ACD_StrikesLeft[ply] = ACD_MaxStrikes
    end

    if ACD_StrikesLeft[ply] > 0 then
        local pos = ply:GetEyeTrace().HitPos
        local normal = ply:GetEyeTrace().HitNormal
        AirStrike(pos, normal, ply)
    else
        ply:ChatPrint("Access denied.")
    end
end)

hook.Add("PostCleanupMap", "ACD_ResetAirstrikes", function()
    ACD_StrikesLeft = {} 
    ACD_NextAirstrikeTime = 0 
end)


