hg.PointShop = hg.PointShop or {}

local PLUGIN = hg.PointShop
PLUGIN.PlayerInstances = PLUGIN.PlayerInstances or {}

local function EmptyRow()
	return {donpoints = 0, points = 0, items = {}}
end

local function SaveField(ply, column, value)
	local vars = ply:GetPointshopVars()
	vars[column] = value
	-- never write over a stored row that was not loaded
	if not PLUGIN.Active or not vars.loaded then return end

	local query = mysql:Update("hg_pointshop")
		query:Update(column, column == "items" and util.TableToJSON(value) or value)
		query:Where("steamid", ply:SteamID64())
	query:Execute()
end

hook.Add("DatabaseConnected", "PointshopCreateData", function()
	local query = mysql:Create("hg_pointshop")
		query:Create("steamid", "VARCHAR(20) NOT NULL")
		query:Create("steam_name", "VARCHAR(32) NOT NULL")
		query:Create("donpoints", "FLOAT NOT NULL")
		query:Create("points", "FLOAT NOT NULL")
		query:Create("items", "TEXT NOT NULL")
		query:PrimaryKey("steamid")
	query:Execute()

	PLUGIN.Active = true
end)

hook.Add("PlayerInitialSpawn", "Pointshop_OnInitSpawn", function(ply)
	local steamID64 = ply:SteamID64()
	if not PLUGIN.Active then
		PLUGIN.PlayerInstances[steamID64] = EmptyRow()
		return
	end

	local query = mysql:Select("hg_pointshop")
		query:Select("donpoints")
		query:Select("points")
		query:Select("items")
		query:Where("steamid", steamID64)
		query:Callback(function(result)
			if not IsValid(ply) or result == false then return end

			if istable(result) and #result > 0 and result[1].donpoints then
				local updateQuery = mysql:Update("hg_pointshop")
					updateQuery:Update("steam_name", ply:Name())
					updateQuery:Where("steamid", steamID64)
				updateQuery:Execute()

				local items = util.JSONToTable(result[1].items or "")
				PLUGIN.PlayerInstances[steamID64] = {
					donpoints = tonumber(result[1].donpoints) or 0,
					points = tonumber(result[1].points) or 0,
					items = istable(items) and items or {},
					loaded = true,
				}
			else
				local insertQuery = mysql:Insert("hg_pointshop")
					insertQuery:Insert("steamid", steamID64)
					insertQuery:Insert("steam_name", ply:Name())
					insertQuery:Insert("donpoints", 0)
					insertQuery:Insert("points", 0)
					insertQuery:Insert("items", util.TableToJSON({}))
				insertQuery:Execute()

				PLUGIN.PlayerInstances[steamID64] = EmptyRow()
				PLUGIN.PlayerInstances[steamID64].loaded = true
			end
		end)
	query:Execute()
end)

local plyMeta = FindMetaTable("Player")

function plyMeta:GetPointshopVars()
	local steamID64 = self:SteamID64()
	PLUGIN.PlayerInstances[steamID64] = PLUGIN.PlayerInstances[steamID64] or EmptyRow()
	return PLUGIN.PlayerInstances[steamID64]
end

function plyMeta:PS_SetPoints(value)
	SaveField(self, "points", value)
end

function plyMeta:PS_AddPoints(amount)
	amount = tonumber(amount) or 0
	if amount < 1 then return false, "How." end

	local vars = self:GetPointshopVars()
	self:PS_SetPoints((tonumber(vars.points) or 0) + amount)
	return true, amount .. " points added."
end

function plyMeta:PS_TakePoints(amount, callback)
	amount = tonumber(amount) or 0
	local vars = self:GetPointshopVars()
	if amount > (tonumber(vars.points) or 0) then
		return false, "Not enough points."
	end

	self:PS_SetPoints(vars.points - amount)
	if callback then callback(self) end
	return true
end

function plyMeta:PS_SetDPoints(value)
	SaveField(self, "donpoints", value)
end

function plyMeta:PS_AddDPoints(amount)
	amount = tonumber(amount) or 0
	if amount < 1 then return false, "How." end

	local vars = self:GetPointshopVars()
	self:PS_SetDPoints((tonumber(vars.donpoints) or 0) + amount)
	return true, amount .. " points added."
end

function plyMeta:PS_TakeDPoints(amount, callback)
	amount = tonumber(amount) or 0
	local vars = self:GetPointshopVars()
	if amount > (tonumber(vars.donpoints) or 0) then
		return false, "Not enough points."
	end

	self:PS_SetDPoints(vars.donpoints - amount)
	if callback then callback(self) end
	return true
end

function plyMeta:PS_SetItems(items)
	SaveField(self, "items", items)
end

function plyMeta:PS_AddItem(uid)
	if not hg.PointShop.Items[uid] then return end

	local vars = self:GetPointshopVars()
	vars.items[uid] = true
	self:PS_SetItems(vars.items)
end

function plyMeta:PS_HasItem(uid)
	for key, ach in pairs(hg.achievements.GetAchievements()) do
		if ach.reward == uid then return (hg.achievements.GetPlayerAchievement(self, key).value or 0) >= ach.needed_value end
	end
	return self:GetPointshopVars().items[uid] or false
end

util.AddNetworkString("hg_pointshop_net")
util.AddNetworkString("hg_pointshop_send_notificate")

function PLUGIN:NET_SendPointShopVars(ply)
	local vars = table.Copy(ply:GetPointshopVars())
	for uid in pairs(PLUGIN.Items) do
		vars.items[uid] = ply:PS_HasItem(uid) or nil
	end

	net.Start("hg_pointshop_net")
		net.WriteTable(vars)
	net.Send(ply)
end

function PLUGIN:NET_BuyItem(ply, uid)
	local item = isstring(uid) and hg.PointShop.Items[uid]
	if not item or not item.PRICE then return end
	if ply:PS_HasItem(uid) then
		self:NET_SendPointShopVars(ply)
		return
	end

	local ok, reason = ply:PS_TakePoints(item.PRICE, function()
		ply:PS_AddItem(uid)
	end)

	net.Start("hg_pointshop_send_notificate")
		net.WriteString(ok and (item.NAME .. " purchased.") or (reason or "Purchase failed."))
	net.Send(ply)
	self:NET_SendPointShopVars(ply)
end

net.Receive("hg_pointshop_net", function(len, ply)
	-- len is in bits; real requests are tiny, so don't decode oversized tables
	if len > 2048 then return end
	if ply.PSNetCD and ply.PSNetCD > CurTime() then return end
	ply.PSNetCD = CurTime() + 0.05

	local name = net.ReadString()
	local func = PLUGIN["NET_" .. name]
	if not func then return end

	local vars = net.ReadTable()
	if table.Count(vars) > 5 then return end
	func(PLUGIN, ply, unpack(vars))
end)
