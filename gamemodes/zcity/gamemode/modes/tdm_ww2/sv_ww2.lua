local MODE = MODE

local teams = {
	[0] = {class = "ww2germansoldier", role = "German Forces", color = Color(120, 105, 85), radio = {100, 108}},
	[1] = {class = "ww2americansoldier", role = "American Forces", color = Color(70, 120, 85), radio = {88, 95}}
}

hook.Add("PlayerSpawn", "ZB_WW2_ApplyTeamModel", function(ply)
	timer.Simple(0.25, function()
		local round = CurrentRound and CurrentRound()
		if not IsValid(ply) or not ply:Alive() or not round or round.name ~= "ww2" then return end

		local info = teams[ply:Team()]
		if info and ply.PlayerClassName ~= info.class then ply:SetPlayerClass(info.class) end
	end)
end)

function MODE:GiveEquipment()
	timer.Simple(0.1, function()
		zb.StaggerPlayers(player.GetAll(), function(ply)
			if not zb:CanActivelyParticipate(ply) then return end

			local inv = ply:GetNetVar("Inventory") or {}
			inv["Weapons"] = inv["Weapons"] or {}
			inv["Weapons"]["hg_sling"] = true
			ply:SetNetVar("Inventory", inv)

			ply:SetSuppressPickupNotices(true)
			ply.noSound = true

			local info = teams[ply:Team()] or teams[0]

			ply:SetPlayerClass(info.class)
			zb.GiveRole(ply, info.role, info.color)
			ply:SetNetVar("CurPluv", "pluv")

			ply:Give("weapon_melee")
			ply:Give("weapon_bandage_sh")
			ply:Give("weapon_tourniquet")
			ply.organism.allowholster = true

			local Radio = ply:Give("weapon_walkie_talkie")
			if IsValid(Radio) then
				Radio.Frequency = math.Round(math.Rand(info.radio[1], info.radio[2]), 1)
			end

			ply:Give("weapon_hands_sh")
			ply:SelectWeapon("weapon_hands_sh")

			timer.Simple(0.1, function()
				if IsValid(ply) then ply.noSound = false end
			end)

			ply:SetSuppressPickupNotices(false)
		end)
	end)
end
