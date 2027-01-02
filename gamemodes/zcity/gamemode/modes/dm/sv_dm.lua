local MODE = MODE

local deathmatch_nozone = ConVarExists("deathmatch_nozone") and GetConVar("deathmatch_nozone") or CreateConVar("deathmatch_nozone", 0, FCVAR_REPLICATED, "Allows to disable deathmatch mode zone.", 0, 1)

MODE.name = "dm"
MODE.PrintName = "Deathmatch"
MODE.Description = "Free-for-all survival with a shrinking combat zone. Eliminate everyone and be the last fighter alive."
MODE.LootSpawn = false
MODE.GuiltDisabled = true
MODE.randomSpawns = true

MODE.Chance = 0.04

local radius = nil
local mapsize = 7500
-- MODE.MapSize = mapsize

util.AddNetworkString("dm_start")
util.AddNetworkString("dm_end")

local function IsDeathmatchZoneMode(round)
	return round and round.UsesDeathmatchZone
end

function MODE:CanLaunch()
    return true
end

function MODE:Intermission()
	game.CleanUpMap()

	local fighters = {}
	for k, ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then
			continue
		end
		
		ApplyAppearance(ply)
		ply:SetupTeam(0)
		fighters[#fighters + 1] = ply
	end

	if self.ArrangeDeathmatchSpawns then self:ArrangeDeathmatchSpawns(fighters) end

	local centerpoint = Vector(0, 0, 0)
	for _, ply in ipairs(fighters) do
		centerpoint:Add(ply:GetPos())
	end
	centerpoint:Div(math.max(#fighters, 1))

	local dist = 0
	for _, ply in ipairs(fighters) do
		local dist2 = ply:GetPos():Distance(centerpoint)
		if dist < dist2 then
			dist = dist2
		end
	end

	zonepoint = centerpoint
	zonedistance = dist
	
	net.Start("dm_start")
		net.WriteVector(zonepoint)
		net.WriteFloat(zonedistance)
	net.Broadcast()
end

function MODE:CheckAlivePlayers()
	local AlivePlyTbl = {
	}
	for _, ply in player.Iterator() do
		if not zb:CanActivelyParticipate(ply) then continue end
		AlivePlyTbl[#AlivePlyTbl + 1] = ply
	end
	return AlivePlyTbl
end

function MODE:ShouldRoundEnd()
	return (#zb:CheckAlive(true) <= 1)
end

local loadouts = {
	{primary = "weapon_glock17", attachments = {{"supressor4"},{"holo16","laser3"},{"holo15","laser1"},""}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_cz75", attachments = {{"supressor4"},{"supressor4"},""}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_deagle", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_ar15", attachments = {{"holo1","grip1","supressor2"},{"holo5","grip3","supressor2"},{"laser4","grip2"},{"laser4","supressor2"}}, armor = {"vest4","helmet1"}, ammo = 3},
	{primary = "weapon_sr25", attachments = {{"holo1","laser2"},{"optic2"},{"holo8","supressor7"},{"holo5","supressor7"}}, armor = {"vest1","helmet1","nightvision1"}, ammo = 3},
	{primary = "weapon_ptrd", attachments = "", armor = {}, ammo = 12},
	{primary = "weapon_mp7", attachments = {{"holo1","supressor2"},{"holo5","supressor2"},{"laser4","supressor2"}}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_p90", attachments = {{"holo15","supressor4"},{"laser1","supressor4"},{"holo14","supressor4"}}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_doublebarrel_short", attachments = "", armor = {"vest3","helmet1","mask1"}, ammo = 6},
	{primary = "weapon_akm", attachments = {{"holo6","supressor1"},{"holo4","laser1"},{"supressor1"}}, armor = {"vest1","helmet1","nightvision1"}, ammo = 3},
	{primary = "weapon_remington870", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_m4a1", attachments = {{"holo1","grip1","supressor2"},{"holo5","grip3","supressor2"},{"laser4","grip2"},{"laser4","supressor2"}}, armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_mac11", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_mp5", attachments = {{"supressor4"}}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_m590a1", attachments = "", armor = {"vest4","helmet1","mask1"}, ammo = 3},
	{primary = "weapon_draco", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_uzi", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_tmp", attachments = {{"optic8"},{"holo3"},{"holo4"}}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_xm1014", attachments = "", armor = {"vest3","helmet1","mask1"}, ammo = 3},
	{primary = "weapon_saiga12", attachments = "", armor = {"vest3","helmet1","mask1"}, ammo = 4},
	{primary = "weapon_svd", attachments = {{"holo13"},{"holo6"},{"holo2"}}, armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_spas12", attachments = {{"supressor5"}}, armor = {"vest3","helmet1","mask1"}, ammo = 3},
	{primary = "weapon_hk416", attachments = {{"holo1","grip1","supressor2"},{"holo5","grip3","supressor2"},{"laser4","grip2"},{"laser4","supressor2"}}, armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_akmwreked", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_hk_usp", attachments = {{"supressor3"}}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_glock18c", attachments = {{"mag1","holo16"}}, armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_skorpion", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_tec9", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_sg552", attachments = {{"optic8"},{"holo3"},{"holo4"}}, armor = {"vest4","helmet1"}, ammo = 3},
	{primary = "weapon_vector", attachments = {{"supressor4","holo3"},{"holo4"},{"holo7"}}, armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_revolver2", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_revolver357", attachments = "", armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_pkm", attachments = "", armor = {"vest1","helmet1"}, ammo = 0},
	{primary = "weapon_ak74", attachments = {{"holo6"},{"holo4"},{"optic8"}}, armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_ak74u", attachments = {{"holo6"},{"holo4"}}, armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_winchester", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_sks", attachments = {{"optic8"},{"holo6"}}, armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_ruger", attachments = "", armor = {"vest3","helmet1"}, ammo = 5},
	{primary = "weapon_mini14", attachments = {{"optic8"},{"holo6"}}, armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_ac556", attachments = {{"holo6"},{"holo4"}}, armor = {"vest3","helmet1"}, ammo = 3},
	{primary = "weapon_ar15", secondary = "weapon_cz75", attachments = {{"holo1","grip1"},{"holo5","grip3"}}, armor = {"vest3","helmet1"}, ammo = 3, ammo2 = 2},
	{primary = "weapon_akm", secondary = "weapon_px4beretta", attachments = {{"holo6"},{"holo4"}}, armor = {"vest3","helmet1"}, ammo = 3, ammo2 = 2},
	{primary = "weapon_m4a1", secondary = "weapon_p22", attachments = {{"holo1","grip1"},{"holo5","grip3"}}, armor = {"vest3","helmet1"}, ammo = 3, ammo2 = 2},
	{primary = "weapon_mp5", secondary = "weapon_revolver2", attachments = {{"supressor4"}}, armor = {"vest3","helmet1"}, ammo = 3, ammo2 = 2},
	{primary = "weapon_sks", secondary = "weapon_flintlock", attachments = "", armor = {"vest3","helmet1"}, ammo = 4, ammo2 = 3},
	{primary = "weapon_winchester", secondary = "weapon_cz75", attachments = "", armor = {"vest3","helmet1"}, ammo = 4, ammo2 = 2},
	{primary = "weapon_mini14", secondary = "weapon_px4beretta", attachments = {{"holo6"}}, armor = {"vest3","helmet1"}, ammo = 3, ammo2 = 2},
	{primary = "weapon_hg_bow", attachments = "", armor = {"helmet1"}, ammo = 25, melee = "weapon_pocketknife", noGrenade = true, medicine = {"weapon_bandage_sh"}, medicineCount = 1},
	{primary = "weapon_hg_bow", attachments = "", armor = {"helmet7"}, ammo = 25, melee = "weapon_pocketknife", noGrenade = true, medicine = {"weapon_bigbandage_sh"}, medicineCount = 1},
	{primary = "weapon_musket", secondary = "weapon_flintlock", attachments = "", armor = {"vest2","helmet1"}, ammo = 10, ammo2 = 6, melee = "weapon_pocketknife", randomMedicine = true},
	{primary = "weapon_musket", secondary = "weapon_flintlock", attachments = "", armor = {"vest3"}, ammo = 12, ammo2 = 8, melee = "weapon_pocketknife", randomMedicine = true},
}

local newWeaponLoadoutWeight = 2
local newWeaponLoadouts = {
	{primary = "weapon_python", attachments = "", armor = {"vest3","helmet1"}, ammo = 5},
	{primary = "weapon_vp9hk", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_p220", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_p250", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_pl15", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},
	{primary = "weapon_m9berettacommando", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},

	{primary = "weapon_g3a3", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_mk18", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_lr300", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_ia2", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_vz58", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_scarh", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_xm8", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_fnfal", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},
	{primary = "weapon_ak103d", attachments = "", armor = {"vest1","helmet1"}, ammo = 3},

	{primary = "weapon_vityaz", attachments = "", armor = {"vest3","helmet1"}, ammo = 4},

	{primary = "weapon_moss500", attachments = "", armor = {"vest3","helmet1","mask1"}, ammo = 4},
	{primary = "weapon_toz194", attachments = "", armor = {"vest3","helmet1","mask1"}, ammo = 4},
	{primary = "weapon_maverickshot", attachments = "", armor = {"vest3","helmet1","mask1"}, ammo = 4},
}

for _, loadout in ipairs(newWeaponLoadouts) do
	for i = 1, newWeaponLoadoutWeight do
		loadouts[#loadouts + 1] = loadout
	end
end

local randomGrenades = {"weapon_hg_rgd_tpik", "weapon_hg_pipebomb_tpik", "weapon_hg_smokenade_tpik", "weapon_hg_flashbang_tpik"}
local randomMedicine = {"weapon_bandage_sh", "weapon_bigbandage_sh", "weapon_medkit_sh", "weapon_fentanyl", "weapon_morphine", "weapon_adrenaline", "weapon_tourniquet"}
local randomMelees = {"weapon_melee", "weapon_pocketknife"}

local function MakeDissolver(ent, position, dissolveType)
    local Dissolver = ents.Create("env_entity_dissolver")
    timer.Simple(5, function()
        if IsValid(Dissolver) then Dissolver:Remove() end
    end)
	if !IsValid(Dissolver) then return end
    Dissolver.Target = "dissolve"..ent:EntIndex()
    Dissolver:SetKeyValue("dissolvetype", dissolveType)
    Dissolver:SetKeyValue("magnitude", 0)
    Dissolver:SetPos(position)
    Dissolver:SetPhysicsAttacker(ent)
    Dissolver:Spawn()
    ent:SetName(Dissolver.Target)
	ent:Fire("Open")
    Dissolver:Fire("Dissolve", Dissolver.Target, 0)
    Dissolver:Fire("Kill", "", 0.1)
    return Dissolver
end

local loadout, selectedAttachments
local function giveLoadout(ply)
	if not ply:Alive() then return end
	ply:SetSuppressPickupNotices(true)
	ply.noSound = true
	ply:Give("weapon_hands_sh")

	local inv = ply:GetNetVar("Inventory")
	inv["Weapons"]["hg_sling"] = true
	ply:SetNetVar("Inventory", inv)
	
	local gun = ply:Give(loadout.primary)
	if IsValid(gun) then
		ply:GiveAmmo(gun:GetMaxClip1() * loadout.ammo, gun:GetPrimaryAmmoType(), true)
		hg.AddAttachmentForce(ply, gun, selectedAttachments)
	end

	if loadout.secondary then
		local pistol = ply:Give(loadout.secondary)
		if IsValid(pistol) then
			ply:GiveAmmo(pistol:GetMaxClip1() * (loadout.ammo2 or 2), pistol:GetPrimaryAmmoType(), true)
		end
	end

	hg.AddArmor(ply, loadout.armor)
	ply:Give(loadout.melee or randomMelees[math.random(#randomMelees)])

	if not loadout.noGrenade then
		local grenadeCount = math.random(1, 2)
		local usedGrenades = {}
		for i = 1, grenadeCount do
			local grenade = randomGrenades[math.random(#randomGrenades)]
			while usedGrenades[grenade] and i > 1 do
				grenade = randomGrenades[math.random(#randomGrenades)]
			end
			usedGrenades[grenade] = true
			ply:Give(grenade)
		end
	end

	if loadout.medicine then
		for i = 1, (loadout.medicineCount or 1) do
			ply:Give(loadout.medicine[math.random(#loadout.medicine)])
		end
	elseif loadout.randomMedicine then
		for i = 1, math.random(1, 2) do
			ply:Give(randomMedicine[math.random(#randomMedicine)])
		end
	else
		ply:Give("weapon_bandage_sh")
		ply:Give("weapon_tourniquet")
	end

	ply:Give("weapon_walkie_talkie")
	ply:SelectWeapon("weapon_hands_sh")

	if ply.organism then ply.organism.recoilmul = 0.5 end

	timer.Simple(0.1, function() ply.noSound = false end)
	ply:SetSuppressPickupNotices(false)
	zb.GiveRole(ply, "Fighter", Color(190,15,15))
	ply:SetNetVar("CurPluv", "pluvboss")
end

function MODE:RoundStart()
	for _, ply in player.Iterator() do
		if not ply:HasWeapon(loadout.primary) then giveLoadout(ply) end
	end
end

local cooldown = CurTime()
hook.Add("Think","bober",function(ply)
	local rnd = CurrentRound()
	if not IsDeathmatchZoneMode(rnd) then return end
	if (zb.ROUND_START or CurTime()) + 20 > CurTime() then return end
	if cooldown > CurTime() then return end
	if deathmatch_nozone:GetBool() then return end
	cooldown = CurTime() + 0.5

	local pos = zonepoint
	local radius = MODE.GetZoneRadius()
	local radiussqr = radius * radius
	
	for i, ent in ents.Iterator() do
		if pos:DistToSqr(ent:GetPos()) > radiussqr then
			if ent:IsPlayer() then
				hg.LightStunPlayer(ent)
				
				continue
			end

			if hgIsDoor(ent) then
				if !ent:GetNoDraw() then
					hgBlastThatDoor(ent)
				end

				continue
			end
			
			if string.find(ent:GetClass(), "prop_") and !hg.expItems[ent:GetModel()] then
				MakeDissolver(ent, ent:GetPos(), 0)
			end
		end
	end
end)

function MODE:GiveWeapons()
end

function MODE:GiveEquipment()
	loadout = loadouts[math.random(#loadouts)]
	selectedAttachments = istable(loadout.attachments) and table.Random(loadout.attachments) or loadout.attachments
	zb.StaggerPlayers(player.GetAll(), giveLoadout)
end

function MODE:RoundThink()
end

function MODE:PlayerDeath(ply)
	if zb.ROUND_STATE == 1 then
		ply:GiveSkill(-0.1)
	end
end

function MODE:CanSpawn()
end

function MODE:EndRound()
	local winners = self.GetDeathmatchWinners and self:GetDeathmatchWinners()
	local playersharm = {}
	for ply, tbl in pairs(zb.HarmDone) do
		for attacker, harm in pairs(tbl) do
			playersharm[attacker] = (playersharm[attacker] or 0) + harm
		end
	end

	local most_violent_player
	local curharm = 0
	for ply, harm in pairs(playersharm) do
		if harm > curharm then
			most_violent_player = ply
			curharm = harm
		end
	end

	local function reward(ent)
		if IsValid(ent) then
			ent:GiveExp(math.random(150,200))
			ent:GiveSkill(math.Rand(0.2,0.3))
		end
	end

	timer.Simple(2,function()
		local first, second
		if winners then
			first, second = winners[1], winners[2]
		else
			first = zb:CheckAlive(true)[1]
		end
		reward(first)
		reward(second)
		reward(most_violent_player)

		net.Start("dm_end")
		net.WriteEntity(IsValid(first) and (winners or first:Alive()) and first or NULL)
		net.WriteEntity(IsValid(most_violent_player) and most_violent_player or NULL)
		if winners then net.WriteEntity(IsValid(second) and second or NULL) end
		net.Broadcast()
	end)
end
