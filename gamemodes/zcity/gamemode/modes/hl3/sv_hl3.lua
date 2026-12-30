local MODE = MODE

local VORT_MODEL = "models/player/vortigaunt.mdl"
local VORT_ALLOWED_WEAPON = "vort_swep"
local VORT_TEAM = 2
MODE.UseDynamicSpawning = true
MODE.DynamicSpawnTeams = {
	[0] = true,
	[1] = true,
	[VORT_TEAM] = true
}

local VORT_START_HEALTH = 150
local VORT_HEALTH_CAP = 150
local VORT_START_ARMOR = 0
local VORT_ARMOR_CAP = 0
local VORT_REGEN_DELAY = 5
local VORT_REGEN_INTERVAL = 1
local VORT_REGEN_HEALTH = 2
local VORT_REGEN_ARMOR = 0
local VORT_SUPPORT_RADIUS_SQR = 320 * 320
local VORT_SUPPORT_HEALTH_BONUS = 1
local VORT_SUPPORT_ARMOR_BONUS = 0
local VORT_ESSENCE_START = 35
local VORT_ESSENCE_CAP = 100
local VORT_PASSIVE_ESSENCE = 1.25
local VORT_CHORUS_ESSENCE = 4
local VORT_CRITICAL_ESSENCE = 3
local VORT_CHORUS_RADIUS_SQR = 460 * 460
local VORT_SHIELD_DAMAGE_RATIO = 0.22
local VORT_SHIELD_ESSENCE_RATIO = 0.55
local VORT_DEATH_ECHO_MIN_ESSENCE = 45
local VORT_DEATH_ECHO_RADIUS = 360
local VORT_DEATH_ECHO_DAMAGE = 72
local VORT_DEATH_ECHO_HEAL = 22

local function shuffle(tbl)
	for i = #tbl, 2, -1 do
		local j = math.random(i)
		tbl[i], tbl[j] = tbl[j], tbl[i]
	end
end

local function isLiveVort(ply)
	return IsValid(ply)
		and ply:IsPlayer()
		and ply:Team() == VORT_TEAM
		and zb:CanActivelyParticipate(ply)
end

local function isActiveHL3Round()
	return CurrentRound and CurrentRound() == MODE and zb and zb.ROUND_STATE == 1
end

local function enforceVortRoundRestrictions(ply)
	if not IsValid(ply) or ply:Team() ~= VORT_TEAM then return end
	local needsWeaponStrip = false

	if ply:Alive() and not ply:HasWeapon(VORT_ALLOWED_WEAPON) then
		ply:Give(VORT_ALLOWED_WEAPON)
	end

	if ply.organism and ply.organism.godmode then return end

	for _, wep in ipairs(ply:GetWeapons()) do
		local class = IsValid(wep) and wep:GetClass()
		if class and class ~= VORT_ALLOWED_WEAPON then
			needsWeaponStrip = true
			break
		end
	end

	if needsWeaponStrip then
		for _, wep in ipairs(ply:GetWeapons()) do
			local class = IsValid(wep) and wep:GetClass()
			if class and class ~= VORT_ALLOWED_WEAPON then
				ply:StripWeapon(class)
			end
		end
	end

	if ply.RemoveAllAmmo and (ply:GetAmmoCount("Pistol") > 0 or ply:GetAmmoCount("SMG1") > 0 or ply:GetAmmoCount("Buckshot") > 0 or ply:GetAmmoCount("357") > 0 or ply:GetAmmoCount("AR2") > 0 or ply:GetAmmoCount("XBowBolt") > 0 or ply:GetAmmoCount("Grenade") > 0 or ply:GetAmmoCount("RPG_Round") > 0 or ply:GetAmmoCount("slam") > 0) then
		ply:RemoveAllAmmo()
	end

	if ply:Armor() ~= 0 then
		ply:SetArmor(0)
	end

	if ply:Alive() and ply:HasWeapon(VORT_ALLOWED_WEAPON) then
		local active = ply:GetActiveWeapon()
		if not IsValid(active) or active:GetClass() ~= VORT_ALLOWED_WEAPON then
			ply:SelectWeapon(VORT_ALLOWED_WEAPON)
		end
	end
end

local function getVortEssence(ply)
	if not IsValid(ply) then return 0 end
	return ply:GetNWFloat("ZC_HL3_VortEssence", 0)
end

local function getVortEssenceMax(ply)
	if not IsValid(ply) then return VORT_ESSENCE_CAP end
	return ply:GetNWFloat("ZC_HL3_VortEssenceMax", VORT_ESSENCE_CAP)
end

local function setVortEssence(ply, amount)
	if not IsValid(ply) then return 0 end
	local maxEssence = getVortEssenceMax(ply)
	local value = math.Clamp(amount or 0, 0, maxEssence)
	ply:SetNWFloat("ZC_HL3_VortEssence", value)
	return value
end

local function addVortEssence(ply, amount)
	if not isLiveVort(ply) then return 0 end
	return setVortEssence(ply, getVortEssence(ply) + (amount or 0))
end

local function combatCenter(ent)
	if not IsValid(ent) then return vector_origin end
	if ent.WorldSpaceCenter then return ent:WorldSpaceCenter() end
	return ent:GetPos()
end

local function resolvePlayerEntity(ent)
	if not IsValid(ent) then return nil end

	local ragdollOwner = hg and hg.RagdollOwner and hg.RagdollOwner(ent) or nil
	if IsValid(ragdollOwner) then
		return ragdollOwner
	end

	return ent:IsPlayer() and ent or nil
end

function MODE:OverrideBalance()
	return true
end

function MODE:GetTargetTeamSizes(playerCount)
	local targets = {
		[0] = 0,
		[1] = 0,
		[VORT_TEAM] = 0
	}

	local distributionOrder = {VORT_TEAM, 0, 1}
	for index = 1, playerCount do
		local teamID = distributionOrder[((index - 1) % #distributionOrder) + 1]
		targets[teamID] = targets[teamID] + 1
	end

	return targets
end

function MODE:ApplyVortBattleState(ply)
	if not IsValid(ply) or ply:Team() ~= VORT_TEAM then return end

	ply:SetNWBool("ZC_HL3_Vort", true)
	ply:SetNWInt("ZC_HL3_VortHealthCap", VORT_HEALTH_CAP)
	ply:SetNWInt("ZC_HL3_VortArmorCap", VORT_ARMOR_CAP)
	ply:SetNWFloat("ZC_HL3_VortEssenceMax", VORT_ESSENCE_CAP)
	ply:SetNWFloat("ZC_HL3_VortEssence", math.max(ply:GetNWFloat("ZC_HL3_VortEssence", 0), VORT_ESSENCE_START))
	ply:SetNWFloat("ZC_HL3_NextRiftAt", ply:GetNWFloat("ZC_HL3_NextRiftAt", 0))
	ply:SetNWFloat("ZC_HL3_NextBlinkAt", ply:GetNWFloat("ZC_HL3_NextBlinkAt", 0))
	ply:SetNWInt("ZC_HL3_VortChorusCount", 0)

	if ply.SetMaxHealth then
		ply:SetMaxHealth(VORT_HEALTH_CAP)
	end

	ply:SetHealth(VORT_START_HEALTH)
	ply:SetArmor(VORT_START_ARMOR)
	ply.ZCHL3NextRegenAt = CurTime() + VORT_REGEN_DELAY
	enforceVortRoundRestrictions(ply)
end

function MODE:ClearVortBattleState(ply)
	if not IsValid(ply) then return end

	local active = ply:GetActiveWeapon()
	local wasHoldingVort = IsValid(active) and active:GetClass() == VORT_ALLOWED_WEAPON

	if ply:HasWeapon(VORT_ALLOWED_WEAPON) then
		ply:StripWeapon(VORT_ALLOWED_WEAPON)
	end

	if ply:Alive() and ply:Team() ~= TEAM_SPECTATOR then
		if not ply:HasWeapon("weapon_hands_sh") then
			ply:Give("weapon_hands_sh")
		end

		if wasHoldingVort and ply:HasWeapon("weapon_hands_sh") then
			ply:SelectWeapon("weapon_hands_sh")
		end
	end

	if ply.AnimResetGestureSlot then
		for slot = 0, 6 do
			ply:AnimResetGestureSlot(slot)
		end
	end

	if ply.AnimRestartMainSequence then
		ply:AnimRestartMainSequence()
	end

	if ply.SetCycle then
		ply:SetCycle(0)
	end

	if ply.SetPlaybackRate then
		ply:SetPlaybackRate(1)
	end

	ply:SetNWBool("ZC_HL3_Vort", false)
	ply:SetNWInt("ZC_HL3_VortHealthCap", 0)
	ply:SetNWInt("ZC_HL3_VortArmorCap", 0)
	ply:SetNWFloat("ZC_HL3_VortEssence", 0)
	ply:SetNWFloat("ZC_HL3_VortEssenceMax", 0)
	ply:SetNWFloat("ZC_HL3_NextRiftAt", 0)
	ply:SetNWFloat("ZC_HL3_NextBlinkAt", 0)
	ply:SetNWInt("ZC_HL3_VortChorusCount", 0)
	ply.ZCHL3NextRegenAt = nil
end

function MODE:AssignTeams()
	local players = {}
	for _, ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then continue end
		players[#players + 1] = ply
	end

	shuffle(players)

	local teamCounts = {
		[0] = 0,
		[1] = 0,
		[VORT_TEAM] = 0
	}
	local teamTargets = self:GetTargetTeamSizes(#players)

	self.VortIndices = {}

	for _, ply in ipairs(players) do
		local targetTeam = VORT_TEAM
		local highestNeed = -math.huge

		for _, teamID in ipairs({VORT_TEAM, 0, 1}) do
			local need = teamTargets[teamID] - teamCounts[teamID]
			if need > highestNeed then
				highestNeed = need
				targetTeam = teamID
			end
		end

		ply:SetTeam(targetTeam)
		teamCounts[targetTeam] = teamCounts[targetTeam] + 1

		if targetTeam == VORT_TEAM then
			self.VortIndices[ply] = teamCounts[targetTeam]
		end
	end
end

util.AddNetworkString("hl3_start")
function MODE:Intermission()
	game.CleanUpMap()

	self:AssignTeams()
	local players = {}
	for _, ply in player.Iterator() do
		if ply:Team() ~= TEAM_SPECTATOR then players[#players + 1] = ply end
	end

	self.SpawnFailed = false
	zb.DynamicSpawns.Start(self, players, function(success)
		self.SpawnFailed = not success
		if self.SpawnFailed then
			PrintMessage(HUD_PRINTTALK, "HL3 skipped. This map has too few safe spawn positions.")
			return
		end

		net.Start("hl3_start")
		net.Broadcast()
	end)
end

function MODE:ShouldRoundEnd()
	if self.SpawnFailed then return true end
	local endround = zb:CheckWinner(self:CheckAlivePlayers())
	return endround
end

function MODE:GiveEquipment()
	if self.SpawnFailed then return end
	timer.Simple(0.1, function()
		local elites = 1
		local medics = 1
		local grenadiers = 1
		local shotgunners = 1
		local snipersC = 1
		local snipersR = 1

		local playersAlive = zb:CheckPlaying(true)
		local leader = false

		table.Shuffle(playersAlive)
		zb.StaggerPlayers(playersAlive, function(ply)
			ply:SetSuppressPickupNotices(true)
			ply.noSound = true
			ply.subClass = nil
			ply.leader = nil
			ply:SetNWString("PlayerRole", "")

			if ply:Team() == VORT_TEAM then
				ply:SetNWString("PlayerRole", "Vortigaunt")
				ply:SetPlayerClass("Vortigaunt")
				ply:StripWeapons()
				ply:RemoveAllAmmo()
				ply:SetModel(VORT_MODEL)
				ply:SetNetVar("Accessories", "")
				self:ClearVortBattleState(ply)
				local beam = ply:Give(VORT_ALLOWED_WEAPON)
				self:ApplyVortBattleState(ply)
				if IsValid(beam) then
					ply:SelectWeapon(VORT_ALLOWED_WEAPON)
				end
			else
				self:ClearVortBattleState(ply)
				local hands = ply:Give("weapon_hands_sh")
				if IsValid(hands) then
					ply:SelectWeapon("weapon_hands_sh")
				end

				if ply:Team() == 1 then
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

					if snipersC > 0 and (#playersAlive > 6) and not ply.subClass then
						snipersC = snipersC - 1
						ply.subClass = "sniper"
						local points = zb.GetMapPoints("HL2DM_SNIPERSPAWN") or {}
						local sniperSpawn = zb.DynamicSpawns.FindMapPoint(points, ply)
						if sniperSpawn then
							ply:SetPos(sniperSpawn)
						end
					end
				else
					if medics > 0 and not ply.subClass then
						medics = medics - 1
						ply.subClass = "medic"
					end

					if grenadiers > 0 and (#playersAlive > 6) and not ply.subClass then
						grenadiers = grenadiers - 1
						ply.subClass = "grenadier"
					end

					if snipersR > 0 and (#playersAlive > 6) and not ply.subClass then
						snipersR = snipersR - 1
						ply.subClass = "sniper"
						local points = zb.GetMapPoints("HL2DM_CROSSBOWSPAWN") or {}
						local sniperSpawn = zb.DynamicSpawns.FindMapPoint(points, ply)
						if sniperSpawn then
							ply:SetPos(sniperSpawn)
						end
					end
				end

				local inv = ply:GetNetVar("Inventory", {})
				inv["Weapons"] = inv["Weapons"] or {}
				inv["Weapons"]["hg_sling"] = true
				ply:SetNetVar("Inventory", inv)

				ply:SetPlayerClass(ply:Team() == 1 and "Combine" or "Rebel")
			end

			timer.Simple(0.1, function()
				if not IsValid(ply) then return end

				if ply:Team() == VORT_TEAM then
					self:ApplyVortBattleState(ply)
					enforceVortRoundRestrictions(ply)
				end

				ply.noSound = false
			end)

			ply:SetSuppressPickupNotices(false)
		end)
	end)
end

function MODE:RoundThink()
	self.ZCHL3NextRegenThink = self.ZCHL3NextRegenThink or 0
	if self.ZCHL3NextRegenThink > CurTime() then return end

	self.ZCHL3NextRegenThink = CurTime() + VORT_REGEN_INTERVAL

	local aliveVorts = {}
	for _, ply in player.Iterator() do
		if IsValid(ply) and ply:Team() == VORT_TEAM then
			enforceVortRoundRestrictions(ply)
		end

		if isLiveVort(ply) then
			aliveVorts[#aliveVorts + 1] = ply
		end
	end

	for _, ply in ipairs(aliveVorts) do
		local healthCap = ply:GetNWInt("ZC_HL3_VortHealthCap", VORT_HEALTH_CAP)
		local armorCap = ply:GetNWInt("ZC_HL3_VortArmorCap", VORT_ARMOR_CAP)
		local nearbyVorts = 0

		for _, other in ipairs(aliveVorts) do
			if other == ply then continue end
			if other:GetPos():DistToSqr(ply:GetPos()) <= VORT_CHORUS_RADIUS_SQR then
				nearbyVorts = nearbyVorts + 1
			end
		end

		ply:SetNWInt("ZC_HL3_VortChorusCount", nearbyVorts)

		local criticalBonus = ply:Health() <= math.floor(healthCap * 0.35) and VORT_CRITICAL_ESSENCE or 0
		addVortEssence(ply, VORT_PASSIVE_ESSENCE + math.min(nearbyVorts, 3) * VORT_CHORUS_ESSENCE + criticalBonus)

		if (ply.ZCHL3NextRegenAt or 0) > CurTime() then continue end

		local supportBonus = nearbyVorts > 0 and 1 or 0
		if ply:Health() < healthCap then
			ply:SetHealth(math.min(healthCap, ply:Health() + VORT_REGEN_HEALTH + supportBonus * VORT_SUPPORT_HEALTH_BONUS))
		end
	end
end

function MODE:VortDeathEcho(ply)
	if not IsValid(ply) then return end

	local essence = getVortEssence(ply)
	if essence < VORT_DEATH_ECHO_MIN_ESSENCE then return end

	local pos = ply:GetPos() + Vector(0, 0, 38)
	local radius = VORT_DEATH_ECHO_RADIUS + essence * 1.6
	local damage = VORT_DEATH_ECHO_DAMAGE + essence * 0.35

	local fx = EffectData()
	fx:SetOrigin(pos)
	fx:SetScale(2)
	util.Effect("cball_explode", fx, true, true)
	ply:EmitSound("NPC_Vortigaunt.Dispell", 100, 72)

	for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
		if not IsValid(ent) or ent == ply then continue end

		local targetPly = resolvePlayerEntity(ent)
		if IsValid(targetPly) and targetPly:Alive() and targetPly:Team() == VORT_TEAM then
			local healthCap = targetPly:GetNWInt("ZC_HL3_VortHealthCap", VORT_HEALTH_CAP)
			targetPly:SetHealth(math.min(healthCap, targetPly:Health() + VORT_DEATH_ECHO_HEAL))
			addVortEssence(targetPly, math.floor(essence * 0.22))
			continue
		end

		local combatEnt = targetPly or ent
		if IsValid(targetPly) and targetPly:Team() == VORT_TEAM then continue end
		if not (combatEnt:IsPlayer() or combatEnt:IsNPC() or string.find(combatEnt:GetClass() or "", "ragdoll", 1, true)) then continue end

		local entPos = combatCenter(combatEnt)
		local dir = entPos - pos
		if dir:LengthSqr() <= 1 then dir = VectorRand() else dir:Normalize() end

		local dmg = DamageInfo()
		dmg:SetDamageType(bit.bor(DMG_SHOCK, DMG_BLAST, DMG_DISSOLVE))
		dmg:SetDamage(damage)
		dmg:SetAttacker(ply)
		dmg:SetInflictor(ply)
		dmg:SetDamagePosition(entPos)
		dmg:SetDamageForce(dir * 42000)
		combatEnt:TakeDamageInfo(dmg)
	end
end

function MODE:EntityTakeDamage(target, dmgInfo)
	local ply = resolvePlayerEntity(target)
	if not isLiveVort(ply) then return end
	if not dmgInfo or (dmgInfo.GetDamage and dmgInfo:GetDamage() <= 0) then return end

	local damage = dmgInfo:GetDamage()
	local essence = getVortEssence(ply)
	if essence > 0 and damage > 0 then
		local absorbed = math.min(damage * VORT_SHIELD_DAMAGE_RATIO, essence * VORT_SHIELD_ESSENCE_RATIO)
		if absorbed > 0 then
			dmgInfo:SetDamage(math.max(0, damage - absorbed))
			setVortEssence(ply, essence - absorbed / math.max(VORT_SHIELD_ESSENCE_RATIO, 0.01))
		end
	end

	ply.ZCHL3NextRegenAt = CurTime() + VORT_REGEN_DELAY
end

function MODE:PlayerDeath(ply)
	if not IsValid(ply) then return end
	self:VortDeathEcho(ply)
	ply.ZCHL3NextRegenAt = nil
end

util.AddNetworkString("hl3_roundend")
function MODE:EndRound()
	local endround, winnerteam = zb:CheckWinner(self:CheckAlivePlayers())
	if not endround then
		winnerteam = 4
	end

	self:ClearPlayerRoles()
	for _, ply in player.Iterator() do
		self:ClearVortBattleState(ply)
	end

	timer.Simple(2, function()
		net.Start("hl3_roundend")
		net.WriteInt(winnerteam or 4, 3)
		net.Broadcast()
	end)
end

hook.Add("PlayerCanPickupWeapon", "ZC_HL3_VortWeaponLock", function(ply, wep)
	if not isActiveHL3Round() then return end
	if not IsValid(ply) or ply:Team() ~= VORT_TEAM or ply.organism and ply.organism.godmode then return end
	if not IsValid(wep) then return false end

	return wep:GetClass() == VORT_ALLOWED_WEAPON
end)

hook.Add("PlayerCanPickupItem", "ZC_HL3_VortArmorLock", function(ply, item)
	if not isActiveHL3Round() then return end
	if not IsValid(ply) or ply:Team() ~= VORT_TEAM then return end
	if not IsValid(item) then return false end

	local class = string.lower(item:GetClass() or "")
	if class == "item_battery" or class == "item_suit" then
		return false
	end
end)
