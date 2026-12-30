GM.Name = "ZCity"
GM.Author = "uzelezz, sadsalat, Mr. Point, Zac90, Deka, Mannytko"
GM.Email = "N/A"
GM.Website = "N/A"

team.SetUp(0, "Players", Color(255, 0, 0))
team.SetUp(1, "Players2", Color(0, 0, 255))
team.SetUp(2, "Players3", Color(0, 255, 0))

DeriveGamemode("sandbox")

local blur = Material("pp/blurscreen")
local hg_potatopc --THIS SHIT NEEDS TO BE REWRITTEN NORMALLY, AND ALL THE MENUS ARE THE SAME TOO!!!
function hg.DrawBlur(panel, amount, passes, alpha)
	if is3d2d then return end
	amount = amount or 5
	hg_potatopc = hg_potatopc or hg.ConVars.potatopc

	if(hg_potatopc:GetBool())then
		surface.SetDrawColor(0, 0, 0, alpha or (amount * 20))
		surface.DrawRect(0, 0, panel:GetWide(), panel:GetTall())
	else
		surface.SetMaterial(blur)
		surface.SetDrawColor(0, 0, 0, alpha or 125)
		surface.DrawRect(0, 0, panel:GetWide(), panel:GetTall())

		local x, y = panel:LocalToScreen(0, 0)

		for i = -(passes or 0.2), 1, 0.2 do
			blur:SetFloat("$blur", i * amount)
			blur:Recompute()
			
			render.UpdateScreenEffectTexture()
			surface.DrawTexturedRect(x * -1, y * -1, ScrW(), ScrH())
		end
	end
end

function zb.HasAccess(ply, access)
	if not IsValid(ply) then return false end
	if not ULib then return ply:IsSuperAdmin() end
	return ULib.ucl.authed[ply:UniqueID()] and ULib.ucl.query(ply, access) == true or false
end

function zb.InRoundIntro()
	local mode = CurrentRound()
	local time = CurTime()
	return time < (zb.ROUND_START or 0) + 7 or mode and mode.FadeScreenTime and time < (zb.ROUND_BEGIN or 0) + mode.DefaultRoundStartTime - mode.FadeScreenTime / 2 or false
end

hook.Add("StartCommand", "ZB_RoundIntro", function(ply, cmd)
	if not ply:Alive() or not zb.InRoundIntro() then return end

	cmd:ClearMovement()
	cmd:ClearButtons()
end)

hook.Add("PlayerCanLegAttack", "ZB_RoundIntro", function()
	if zb.InRoundIntro() then return false end
end)

local spawnAccess = {
	PlayerGiveSWEP = {"spawnmenu weapons"},
	PlayerSpawnSWEP = {"spawnmenu weapons"},
	PlayerSpawnEffect = {"spawnmenu effects"},
	PlayerSpawnNPC = {"spawnmenu npcs"},
	PlayerSpawnObject = {"spawnmenu props", "spawnmenu ragdolls", "spawnmenu effects"},
	PlayerSpawnProp = {"spawnmenu props"},
	PlayerSpawnRagdoll = {"spawnmenu ragdolls"},
	PlayerSpawnSENT = {"spawnmenu entities"},
	PlayerSpawnVehicle = {"spawnmenu vehicles"},
}

zb.ContextProperties = {
	ignite = "context ignite",
	gravity = "context edit",
	statue = "context edit",
	puppet = "context edit",
	skin = "context edit",
	keepupright = "context edit",
	remover = "context remove",
	drive = "context drive",
	collision = "context edit",
}

hook.Add("CanProperty", "AntiExploit", function(ply, property)
	if game.SinglePlayer() then return end
	local access = zb.ContextProperties[property]
	if zb.CROUND == "sandbox" or access and zb.HasAccess(ply, access) then return end
	return false
end)

for hookName, perms in pairs(spawnAccess) do
	hook.Add(hookName, "BlockSpawn", function(ply)
		if game.SinglePlayer() then return true end
		if zb.CROUND == "sandbox" then return end
		for _, access in ipairs(perms) do
			if zb.HasAccess(ply, access) then return true end
		end
		return false
	end)
end

hook.Add("CanTool", "ZC_ToolgunAccess", function(ply, _, toolname)
	if game.SinglePlayer() then return end
	if toolname == "permaall" then
		if not zb.HasAccess(ply, "tool permaall") then return false end
		if zb.HasAccess(ply, "tool gun") then return true end
		return
	end
	if zb.CROUND == "sandbox" then return end
	if zb.HasAccess(ply, "tool gun") then return true end
	if SERVER then return false end
end)

hook.Add("CanArmDupe", "ZC_ToolgunAccess", function(ply)
	if game.SinglePlayer() or zb.CROUND == "sandbox" or zb.HasAccess(ply, "tool gun") then return end
	return false
end)

hook.Add( "PlayerNoClip", "FeelFreeToTurnItOff", function( ply, desiredState )
	if ( desiredState == false ) then -- the player wants to turn noclip off
		return true -- always allow
	elseif game.SinglePlayer() or zb.HasAccess(ply, "staff noclip") then
		return true
	end

	return false
end )

if CLIENT then
	hook.Add("SpawnMenuOpen", "SpawnMenuWhitelist", function()
		return game.SinglePlayer() or zb.CROUND == "sandbox" or zb.HasAccess(LocalPlayer(), "spawnmenu open")
	end)
end

local team_GetAllTeams = team.GetAllTeams

function zb:CheckTeams()
	local tbl = {}
	for i, info in pairs(team_GetAllTeams()) do
		tbl[i] = {}
	end

	for _, ply in player.Iterator() do
		tbl[ply:Team()][#tbl[ply:Team()] + 1] = ply
	end
	return tbl
end

function zb:CanActivelyParticipate(ply)
	if not IsValid(ply) or not ply:Alive() then return false end

	local org = ply.organism
	if not org then return false end

	return not org.incapacitated and org.canmove
end

function zb:CheckAliveTeams(incapacitatedcheck)
	local tbl = {}

	for i, info in pairs(team_GetAllTeams()) do
		if i == TEAM_UNASSIGNED or i == TEAM_SPECTATOR then continue end
		tbl[i] = {}
	end

	for _, ply in player.Iterator() do
		if not ply:Alive() then continue end
		if incapacitatedcheck and not zb:CanActivelyParticipate(ply) then continue end

		tbl[ply:Team() or 0] = tbl[ply:Team() or 0] or {}
		tbl[ply:Team()][(#tbl[ply:Team() or 0] or 0) + 1] = ply
	end

	return tbl
end

function zb:CheckAlive(incapacitatedcheck)
	local tbl = {}
	for _, ply in player.Iterator() do
		if not ply:Alive() then continue end
		if incapacitatedcheck and not zb:CanActivelyParticipate(ply) then continue end
		tbl[#tbl + 1] = ply
	end
	return tbl
end

function zb:CheckPlaying(incapacitatedcheck)
	local tbl = {}
	for _, ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then continue end
		if not ply:Alive() then continue end
		if incapacitatedcheck and not zb:CanActivelyParticipate(ply) then continue end

		tbl[#tbl + 1] = ply
	end
	return tbl
end
--Isn't this fundamental?
function GM:HandlePlayerLanding( ply, velocity, WasOnGround )
	if SERVER then return end
	if ply == LocalPlayer() and ply == GetViewEntity() then return end

	if ( ply:GetMoveType() == MOVETYPE_NOCLIP ) then return end

	if ( ply:IsOnGround() && !WasOnGround ) then
		ply:AnimRestartGesture( GESTURE_SLOT_JUMP, ACT_LAND, true )
	end

end

function GM:GrabEarAnimation(ply)
	hg.earanim(ply)
end
