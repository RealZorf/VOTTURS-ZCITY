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

for id, info in pairs({
	vottur = {"Vottur's Z-City Shirt", "Glorp"},
	facecover_halloween_slander = {"Slander Mask", "I Want to Believe"},
	facecover_halloween_jason = {"Jason Mask", "Called Shotgun"},
	["straw hat"] = {"Straw Hat", "Pat's Last Commit"},
	["welding glasses"] = {"Welding Glasses", "Head of the House"},
	hw_headdress = {"Wolf Headdress", "Feral"},
	aviators = {"Aviators", "Flight School"},
	headband = {"Headband", "Deadly Gambling"},
	fe_mime_mask = {"Mime Mask", "Tragedy"},
	["bandana ghost"] = {"Ghost Bandana", "Tryhard"},
	["medieval hood"] = {"Medieval Hood", "Tis But A Scratch"},
	["cap nurse"] = {"Nurse Cap", "Staying Alive"},
	phoenix_balaclava = {"Phoenix Balaclava", "Hostile Intent"},
	arctic_balaclava = {"Arctic Balaclava", "Countermeasure"},
	head_cowboy = {"Canvas Cowboy Hat", "Best in the West"},
	["headband kamikadze"] = {"Kamikaze Headband", "Banzai!"},
	warmcap = {"Warmcap", "A Real Hero"},
	facecover_halloween_vampire = {"Vampire Mask", "Welcome to Wisconsin"},
	["leather bag"] = {"Leather Bag", "Go Outside"},
}) do
	hg.PointShop.Items[id] = {ID = id, NAME = info[1], ACHIEVEMENT = info[2]}
end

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
