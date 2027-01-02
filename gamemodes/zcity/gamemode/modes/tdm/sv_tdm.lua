local MODE = MODE

MODE.name = "tdm"
MODE.BuyTime = 40
MODE.StartMoney = 6500
MODE.start_time = 20
MODE.buymenu = true

MODE.ROUND_TIME = 240

MODE.Chance = 0.04

function MODE.GuiltCheck(Attacker, Victim, add, harm, amt)
	return 1, true--returning true so guilt bans
end

function MODE:CanLaunch()
	return true
	--[[local points = zb.GetMapPoints( "HMCD_TDM_T" )
	local points2 = zb.GetMapPoints( "HMCD_TDM_CT" )
    return (#points > 0) and (#points2 > 0)]] -- can work without them
end

util.AddNetworkString("tdm_start")
function MODE:Intermission()
	game.CleanUpMap()

	for i, ply in player.Iterator() do
		ply:SetupTeam(ply:Team())
		
		ply:SetNWInt( "TDM_Money", self.StartMoney )
	end

	net.Start("tdm_start")
	net.Broadcast()
end

function MODE:CheckAlivePlayers()
	return zb:CheckAliveTeams(true)
end

function MODE:ShouldRoundEnd()
	local endround, winner = zb:CheckWinner(self:CheckAlivePlayers())
	return endround
end

function MODE:RoundStart()
	for k,ply in player.Iterator() do
		ply:Freeze(false)
	end
end

local tblweps = {
	[0] = {
		"weapon_akm",
	},
	[1] = {
		"weapon_m4a1",
	},
}

local tblatts = {
	[0] = {
		{""},
	},
	[1] = {
		{"holo14","laser2","grip3"},
	},
}

local tblarmors = {
	[0] = {
		{"vest4","helmet1"},
	},
	[1] = {
		{"vest4","helmet1"},
	},
}

-- local giveweapons = CreateConVar("zb_tdm_giveweapon","1",FCVAR_LUA_SERVER,"TDMSPAWNS",0,1)

function MODE:GetPlySpawn(ply)
end

function MODE:GiveEquipment()
	timer.Simple(0.1,function()
		zb.StaggerPlayers(player.GetAll(), function(ply)
			if not zb:CanActivelyParticipate(ply) then return end
			
			local inv = ply:GetNetVar("Inventory")
			inv["Weapons"]["hg_sling"] = true
			ply:SetNetVar("Inventory",inv)

			ply:SetSuppressPickupNotices(true)
			ply.noSound = true

			if ply:Team() == 1 then
				ply:SetPlayerClass("swat")
				zb.GiveRole(ply, "Counter Terrorist", Color(0,0,190))
				ply:SetNetVar("CurPluv", "pluvberet")
			else
				ply:SetPlayerClass("terrorist")
				zb.GiveRole(ply, "Terrorist", Color(190,0,0))
				ply:SetNetVar("CurPluv", "pluvboss")
			end

			--[[if giveweapons:GetBool() then
				local gun = ply:Give(tblweps[ply:Team()][mrand])
				ply:GiveAmmo(gun:GetMaxClip1() * 3,gun:GetPrimaryAmmoType(),true)
				
				hg.AddAttachmentForce(ply,gun,tblatts[ply:Team()][mrand])
				hg.AddArmor(ply, tblarmors[ply:Team()][mrand])


				ply:Give("weapon_hg_rgd_tpik")
				ply:Give("weapon_walkie_talkie")
				ply:Give("weapon_bandage_sh")
				ply:Give("weapon_tourniquet")
			end--]]

			--ply:Give("weapon_melee")

			ply:Give("weapon_melee")
			ply:Give("weapon_bandage_sh")
			ply:Give("weapon_tourniquet")
			ply.organism.allowholster = true

			local Radio = ply:Give("weapon_walkie_talkie")
			Radio.Frequency = (ply:Team() == 1 and math.Round(math.Rand(88,95),1)) or math.Round(math.Rand(100,108),1)
			local hands = ply:Give("weapon_hands_sh")
			ply:SelectWeapon("weapon_hands_sh")

			timer.Simple(0.1,function()
				if IsValid(ply) then ply.noSound = false end
			end)

			ply:SetSuppressPickupNotices(false)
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

util.AddNetworkString("tdm_roundend")
function MODE:EndRound()
	timer.Simple(2,function()
		net.Start("tdm_roundend")
		net.Broadcast()
	end)
	local endround, winner = zb:CheckWinner(self:CheckAlivePlayers())
	for k,ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then continue end

		if ply:Team() == winner then
			ply:GiveExp(math.random(15,30))
			ply:GiveSkill(math.Rand(0.1,0.15))
			hg.achievements.AddPlayerAchievement(ply, winner == 1 and "countermeasure" or "hostileintent", 1)
			--print("give",ply)
		else
			--print("take",ply)
			ply:GiveSkill(-math.Rand(0.05,0.1))
		end
	end
end

function MODE:PlayerDeath(ply)
end
local function SyncRoundPurchases(ply)
	if ply.TDMBoughtRound == zb.ROUND_START then return end
	ply.TDMBoughtRound = zb.ROUND_START
	ply.TDMBought = {}
	ply.TDMBoughtState = {}
	ply:SetLocalVar("TDM_Bought", ply.TDMBought)
end

-- What a freshly bought item looks like, so a used one can't be refunded
local function GetItemState(ply, class)
	local state = {}
	if string.sub(class, 1, 10) == "ent_armor_" then
		local placement = hg.GetArmorPlacement(string.sub(class, 11))
		state.armor = placement and ply.armors_health and ply.armors_health[placement] or 1
		return state
	end

	local wep = ply:GetWeapon(class)
	if not IsValid(wep) then return state end
	state.clip = wep:Clip1()
	if istable(wep.modeValues) then state.modes = table.Copy(wep.modeValues) end
	local ammoType, maxClip = wep:GetPrimaryAmmoType(), wep:GetMaxClip1()
	if ammoType >= 0 and maxClip > 0 then state.reserve = math.min(ply:GetAmmoCount(ammoType), maxClip) end
	return state
end

local function IsItemUsed(ply, class, bought)
	if not bought then return false end
	local now = GetItemState(ply, class)
	for _, key in ipairs({"armor", "clip", "reserve"}) do
		if bought[key] and now[key] and now[key] < bought[key] then return true end
	end
	for key, value in pairs(bought.modes or {}) do
		local current = now.modes and now.modes[key]
		if isnumber(value) and isnumber(current) and current < value then return true end
	end
	return false
end

util.AddNetworkString( "tdm_open_buymenu" )
function MODE:ShowSpare2(ply ) -- OpenMenu
	if not zb:CanActivelyParticipate(ply) then return end
	SyncRoundPurchases(ply)
	net.Start( "tdm_open_buymenu" )
	net.Send( ply )
end

util.AddNetworkString( "tdm_buyitem" )

local AttachmentPrice = 50
net.Receive("tdm_buyitem",function(len,ply)
	local round = CurrentRound()
	if !round.buymenu then return end
	if not zb:CanActivelyParticipate(ply) then return end
	if ((zb.ROUND_START or 0) + 40 < CurTime()) then ply:ChatPrint("Time's up!") return end
	if (ply.nextTDMBuy or 0) > CurTime() then return end
	ply.nextTDMBuy = CurTime() + 0.15
	local tItem = net.ReadTable()
	if not istable(tItem) then return end
	local category = tItem[1]
	local index = tItem[2]
	if not isstring(category) or not isstring(index) then return end
	local buyItems = round.BuyItems
	if not buyItems or not buyItems[category] or not buyItems[category][index] then return end
	local item = buyItems[category][index]

	if not istable(item) then return end
	if item.TeamBased != nil and item.TeamBased != ply:Team() then
		ply:ChatPrint("This item is not available for your team.")
		return
	end

	SyncRoundPurchases(ply)
	local buyKey = category .. "\31" .. index
	local isAmmo = category == "Ammo" or item.Type == "Ammo"

	if tItem[4] then
		if isAmmo then return end
		local refund = ply.TDMBought[buyKey]
		if not refund then ply:ChatPrint("You can only refund items bought this round.") return end

		local class = item.ItemClass
		if IsItemUsed(ply, class, ply.TDMBoughtState and ply.TDMBoughtState[buyKey]) then
			ply:ChatPrint("You can't refund a used item.")
			return
		end
		if string.sub(class, 1, 10) == "ent_armor_" then
			local name = string.sub(class, 11)
			local placement = hg.GetArmorPlacement(name)
			if not placement or not ply.armors or ply.armors[placement] ~= name then
				ply.TDMBought[buyKey] = nil
				ply:SetLocalVar("TDM_Bought", ply.TDMBought)
				ply:ChatPrint("You don't have this item.")
				return
			end
			local data = hg.armor[placement][name]
			if data.voice_change and eightbit and eightbit.EnableEffect and ply.UserID then
				eightbit.EnableEffect(ply:UserID(), ply.PlayerClassName == "furry" and eightbit.EFF_PROOT or 0)
			end
			ply.armors[placement] = nil
			if ply.armors_health then ply.armors_health[placement] = nil end
			ply:SyncArmor()
		else
			local inv = ply.inventory
			local hasWep = ply:HasWeapon(class)
			if not hasWep and not (inv and inv.Weapons and inv.Weapons[class] ~= nil) then
				ply.TDMBought[buyKey] = nil
				ply:SetLocalVar("TDM_Bought", ply.TDMBought)
				ply:ChatPrint("You don't have this item.")
				return
			end
			local wep = ply:GetWeapon(class)
			if IsValid(wep) and wep.GetPrimaryAmmoType and wep.GetMaxClip1 then
				local ammoType = wep:GetPrimaryAmmoType()
				local clip = wep:GetMaxClip1()
				if ammoType and ammoType >= 0 and clip and clip > 0 then
					ply:SetAmmo(math.max(ply:GetAmmoCount(ammoType) - clip, 0), ammoType)
				end
			end
			if hasWep then
				if IsValid(wep) and ply:GetActiveWeapon() == wep then ply:SelectWeapon("weapon_hands_sh") end
				ply:StripWeapon(class)
			end
			if inv and inv.Weapons and inv.Weapons[class] ~= nil then
				inv.Weapons[class] = nil
				ply:SetNetVar("Inventory", inv)
			end
		end

		ply.TDMBought[buyKey] = nil
		ply:SetLocalVar("TDM_Bought", ply.TDMBought)
		ply:SetNWInt("TDM_Money", ply:GetNWInt("TDM_Money", 0) + refund)
		ply:EmitSound("items/ammo_pickup.wav")
		return
	end

	if tItem[3] then
		if not istable(item.Attachments) or not table.HasValue(item.Attachments, tItem[3]) then return end
		if not ply:HasWeapon(item.ItemClass) then ply:ChatPrint("You can't buy this attachment without a weapon.") return end
		if ((ply:GetNWInt("TDM_Money",0) - AttachmentPrice) < 0) then ply:ChatPrint("Not enough money.") return end

		local wep = ply:GetWeapon(item.ItemClass)
		hg.AddAttachmentForce( ply,wep,tItem[3] )
		ply:SetNWInt( "TDM_Money", ply:GetNWInt("TDM_Money",0) - AttachmentPrice )
		if not isAmmo and ply.TDMBought[buyKey] then
			ply.TDMBought[buyKey] = ply.TDMBought[buyKey] + AttachmentPrice
		end
		ply:EmitSound("items/itempickup.wav")

		return
	end

	if not isAmmo and ply.TDMBought[buyKey] then
		local class = item.ItemClass
		local stillHas = false
		if string.sub(class, 1, 10) == "ent_armor_" then
			local name = string.sub(class, 11)
			local placement = hg.GetArmorPlacement(name)
			stillHas = placement and ply.armors and ply.armors[placement] == name
		else
			local inv = ply.inventory
			stillHas = ply:HasWeapon(class) or (inv and inv.Weapons and inv.Weapons[class] ~= nil)
		end
		if stillHas then ply:ChatPrint("Refund it first.") return end
	end

	if ((ply:GetNWInt("TDM_Money",0) - item.Price) < 0) then ply:ChatPrint("Not enough money.") return end
	local ent = ply:Give(item.ItemClass)
	-- Give returns NULL when it fails, e.g. the player already has this weapon
	if not IsValid(ent) then ply:ChatPrint("You can't get this item right now.") return end
	
	if ent.Use then
		ent:Use( ply )
	end

	if IsValid(ent) and ent:GetClass() == "weapon_bloodbag" then
		ent.bloodtype = "o-"
		ent.modeValues[1] = 1
	end

	if item.Amount then
		ent.AmmoCount = item.Amount
	end

	if ent.GetPrimaryAmmoType then
		ply:GiveAmmo(ent:GetMaxClip1() * 1,ent:GetPrimaryAmmoType(),true)
	end

	ply:SetNWInt( "TDM_Money", ply:GetNWInt("TDM_Money",0) - item.Price )
	if not isAmmo then
		ply.TDMBought[buyKey] = item.Price
		ply.TDMBoughtState = ply.TDMBoughtState or {}
		ply.TDMBoughtState[buyKey] = GetItemState(ply, item.ItemClass)
		ply:SetLocalVar("TDM_Bought", ply.TDMBought)
	end
	ply:EmitSound("items/itempickup.wav")
end)
