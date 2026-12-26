hg.PointShop = hg.PointShop or {}
hg.PointShop.Items = hg.PointShop.Items or {}

hg.PointShop.Items.robotic_arm = {
	ID = "robotic_arm",
	NAME = "Robotic Arm",
	PRICE = 1000,
	MODEL = "Male 01",
	BODYGROUP = "Robotic Arm",
	HANDS = "Robotic Hands",
	DESC = "Replaces your arm. The matching hands come with it.",
}

hg.PointShop.Items.tank_top = {
	ID = "tank_top",
	NAME = "Tank Top",
	PRICE = 200,
	MODEL = "Female 01",
	BODYGROUP = "Tank Top",
	DESC = "Female top.",
}

-- Granted by the burger king phrase, not sold.
hg.PointShop.Items["burger king crown"] = {
	ID = "burger king crown",
	NAME = "Burger King Crown",
}

if CLIENT then
	local pending = {}

	net.Receive("hg_pointshop_net", function()
		LocalPlayer().PS_MyItensens = net.ReadTable()
		local callback = table.remove(pending, 1)
		if callback then callback(LocalPlayer().PS_MyItensens) end
	end)

	function hg.PointShop:SendNET(name, vars, callback)
		net.Start("hg_pointshop_net")
			net.WriteString(name)
			net.WriteTable(vars or {})
		net.SendToServer()
		if callback then pending[#pending + 1] = callback end
	end

	local plyMeta = FindMetaTable("Player")
	function plyMeta:PS_HasItem(uid)
		local vars = LocalPlayer().PS_MyItensens
		return vars and vars.items and vars.items[uid] or false
	end

	net.Receive("hg_pointshop_send_notificate", function()
		hg.PointShop.LastNotice = net.ReadString()
	end)
end
