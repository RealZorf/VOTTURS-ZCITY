hg.Appearance = hg.Appearance or {}
local APmodule = hg.Appearance

-- Gloves from the pointshop
-- [menu name] = {male part, female part, price, bodygroup of the shop model, its material, name in the shop}
local GLOVES = {
	["Gloves"] = {"reggloves_FIN_M", "reggloves_FIN_F", 300, 0},
	["Gloves fingerless"] = {"reggloves_outFIN_M", "reggloves_outFIN_F", 300, 1},
	["Skilet"] = {"sceletgloves_FIN_M", "sceletgloves_FIN_F", 399, 0, "distac/gloves/sceletgloves"},
	["Skilet fingerless"] = {"sceletgloves_outFIN_M", "sceletgloves_outFIN_F", 399, 1, "distac/gloves/sceletgloves"},
	["Winter"] = {"wingloves_FIN_M", "wingloves_FIN_F", 300, 2, nil, "Bikers"},
	["Winter fingerless"] = {"wingloves_outFIN_M", "wingloves_outFIN_F", 300, 3, nil, "Bikers fingerless"},
	["Bikers gloves"] = {"biker_gloves_M", "biker_gloves_F.smd", 300, 5},
	["Bikers wool"] = {"bikerwool_gloves_M", "bikerwool_gloves_F", 399, 6},
	["Wool fingerless"] = {"wool_glove_M", "wool_gloves_F", 300, 7},
	["Mitten wool"] = {"mittenwool_M", "mittenwool_F", 300, 8},
}

-- [menu name] = part name inside the model.
local PARTS = {
	sheet = {
		[1] = {
			["Hoodie"] = "sheet_hood_m",
			["Closed"] = "sheet_closed_m",
			["Odessa"] = "sheet_odessa_m",
			["Wide Jacket"] = "sheet_wide_jacket_m",
			["Standard"] = "sheet_m",
			["T-Shirt"] = "sheet_tshirt_m",
			["Wide"] = "sheet_wide_m",
			["T-Shirt (Collar)"] = "cp_tshirt_m",
			["Closed Collar"] = "cp_closed_collar_m",
			["Odessa (Bulky)"] = "cp_odessa_m",
			["Robotic Arm"] = "cp_robotic_arm_m",
			["Arm Patch"] = "cp_patch_m",
			["Vest"] = "cp_vest_m",
		},
		[2] = {
			["Standard"] = "sheet_f",
			["Wide"] = "sheet_wide_f",
			["Mossman"] = "sheet_mossman_f",
			["Open Jacket"] = "cp_open_jacket_f",
			["Robotic Arm"] = "cp_robotic_arm_f",
			["T-Shirt"] = "cp_tshirt_f",
			["Tank Top"] = "cp_tanktop_f",
		}
	},
	pants = {
		[1] = {
			["Wide"] = "pants_wide_m",
			["Army"] = "army_pants_m",
			["Standard"] = "pants_m",
			["Shorts"] = "shorts_m",
			["Flared"] = "cp_wide_m",
			["Cropped"] = "cp_boot_pants_m",
			["Cropped Wide"] = "cp_boot_pants_wide_m",
			["Rebel Denim"] = "cp_rebel_m",
			["Rebel Multicam"] = "cp_rebel_multicam_m",
			["Rebel Arctic"] = "cp_rebel_arctic_m",
			["Rebel Woodland"] = "cp_rebel_woodland_m",
		},
		[2] = {
			["Standard"] = "pants_f",
			["Skinny"] = "pants_02_f",
			["Shorts"] = "shorts_f",
			["Flared"] = "cp_wide_f",
			["Cropped"] = "cp_boot_pants_f",
			["Long Shorts"] = "cp_long_shorts_f",
			["Rebel Denim"] = "cp_rebel_f",
			["Rebel Multicam"] = "cp_rebel_multicam_f",
			["Rebel Arctic"] = "cp_rebel_arctic_f",
			["Rebel Woodland"] = "cp_rebel_woodland_f",
		}
	},
	shoes = {
		[1] = {
			["Standard"] = "shoes_m",
			["Sneakers"] = "shoes_02_m",
			["High Top"] = "shoes_03_m",
			["Army"] = "army_boots_m",
			["Combat Boots"] = "cp_boots_m",
			["Rebel Boots"] = "cp_rebel_boots_m",
		},
		[2] = {
			["Standard Shoes"] = "shoes_f",
			["Ballet Flats"] = "shoes_02_f",
			["Combat Boots"] = "cp_boots_f",
			["Rebel Boots"] = "cp_rebel_boots_f",
		}
	},
	HANDS = {
		[1] = {
			["None"] = "hands",
			["Bare Arms"] = "cp_tshirt_hands_m",
			["Robotic Hands"] = "cp_robotic_hands_m",
			["Medical Gloves"] = "cp_medical_gloves_m",
		},
		[2] = {
			["None"] = "hand_f",
			["Robotic Hands"] = "cp_robotic_hands_f",
		}
	},
	gloves2 = {
		[1] = {
			["None"] = "",
			["Torn Gloves"] = "torn_gloves_M",
		},
		[2] = {
			["None"] = "",
			["Torn Gloves"] = "torn_gloves_F",
		}
	},
	-- only the Black Mesa citizens have these two
	glasses = {
		[1] = {
			["None"] = "",
			["Glasses"] = "scientist_glasses.smd",
			["Rectangular"] = "scientist_glasses_02.smd",
			["Round"] = "scientist_glasses_round.smd",
			["Emo"] = "scientist_glasses_emo.smd",
			["Half Rims"] = "scientist_glasses_halfrims.smd",
		},
		[2] = {
			["None"] = "",
			["Glasses"] = "glasses.smd",
			["Rectangular"] = "glasses_02.smd",
			["Round"] = "glasses_round.smd",
			["Emo"] = "glasses_emo.smd",
			["Half Rims"] = "glasses_halfrims.smd",
		}
	},
	hair = {
		[2] = {
			["None"] = "",
			["Bun Blonde"] = "hair_bun_blonde.smd",
			["Bun Dark"] = "hair_bun_dark.smd",
			["Bun Grey"] = "hair_bun_grey.smd",
			["Combed Blonde"] = "hair_combed_blonde.smd",
			["Combed Dark"] = "hair_combed_dark.smd",
			["Combed Grey"] = "hair_combed_grey.smd",
		}
	}
}

APmodule.Bodygroups = {}
for strGroup, sexes in pairs(PARTS) do
	APmodule.Bodygroups[strGroup] = {{}, {}}
	for iSex, parts in pairs(sexes) do
		for strName, strPart in pairs(parts) do
			APmodule.Bodygroups[strGroup][iSex][strName] = {strPart, false}
		end
	end
end

for strName, data in pairs(GLOVES) do
	local id = "Standard_BodyGroups_" .. (data[6] or strName)
	for iSex = 1, 2 do
		APmodule.Bodygroups.HANDS[iSex][strName] = {data[iSex], true, ID = id}
	end
end

hook.Add("ZPointshopLoaded", "AddBodygroups", function()
	for strName, data in pairs(GLOVES) do
		hg.PointShop:CreateItem("Standard_BodyGroups_" .. (data[6] or strName), string.NiceName(strName), "models/zcity/gloves/degloves.mdl", data[4], 0, Vector(0, 0, 0), data[3], true, {[0] = data[5]})
	end
end)
