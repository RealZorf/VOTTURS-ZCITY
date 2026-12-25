hg.Appearance = hg.Appearance or {}
local APmodule = hg.Appearance

local M, F = "models/humans/male/group01/", "models/humans/female/group01/"
local SLAV = "models/humans/slav/"

-- [menu name] = {file, materials that change with the chosen face}
local MODELS = {
	[1] = {
		["Male 01"] = {"male_01", M .. "van_facemap"},
		["Male 02"] = {"male_02", M .. "ted_facemap"},
		["Male 03"] = {"male_03", M .. "joe_facemap"},
		["Male 04"] = {"male_04", M .. "eric_facemap"},
		["Male 05"] = {"male_05", M .. "art_facemap"},
		["Male 06"] = {"male_06", M .. "sandro_facemap"},
		["Male 07"] = {"male_07", M .. "mike_facemap"},
		["Male 08"] = {"male_08", M .. "vance_facemap"},
		["Male 09"] = {"male_09", M .. "erdim_cylmap"},
		["Male 10"] = {"male_10", M .. "cub_facemap"},
		["Male Barney"] = {"barney", SLAV .. "barney/barneyface"},
		["Male Bill"] = {"bill", SLAV .. "bill/bill_hair", SLAV .. "bill/bill_hairs", SLAV .. "bill/bill_hairs2", SLAV .. "bill/bill_head", SLAV .. "bill/bill_head_nohat"},
		["Male Black Mesa Citizen"] = {"bms_male", SLAV .. "bodygroups/bmc_hands", SLAV .. "bodygroups/bmc_legs_m", SLAV .. "bodygroups/bmc_arms", "models/sirgibs/ragdolls/bms_heads/base_m_d"},
		["Male Cheaple"] = {"cheaple", "models/gregrogers/warren/gregrogers_warren_facemap"},
		["Male Cohrt"] = {"cohrt", SLAV .. "cohrt/cohrt"},
		["Male Eli"] = {"eli", "models/eli/eli_tex4z"},
		["Male JohnWick"] = {"johnwick", SLAV .. "johnwick/wick_head"},
		["Male Leet"] = {"leet", "models/cstrike/t_leet"},
		["Male Terry Davis"] = {"terry", "models/panman/terryadavis/terry_facemap"},
		["Male Travis"] = {"travis", SLAV .. "travis/trav_facemap"},
	},
	[2] = {
		["Female 01"] = {"female_01", F .. "joey_facemap"},
		["Female 02"] = {"female_02", F .. "kanisha_cylmap"},
		["Female 03"] = {"female_03", F .. "kim_facemap"},
		["Female 04"] = {"female_04", F .. "chau_facemap"},
		["Female 05"] = {"female_07", F .. "lakeetra_facemap"},
		["Female 06"] = {"female_06", F .. "naomi_facemap"},
		["Female Azian Vance"] = {"azian", "models/azian/alyx_faceandhair"},
		["Female BlackMesa"] = {"scientist_female", SLAV .. "blackmesa/base_female/base_f_d", SLAV .. "blackmesa/hair_trans_blonde", SLAV .. "bodygroups/bms_legs", SLAV .. "bodygroups/bms_body"},
		["Female Black Mesa Citizen"] = {"bms_female", SLAV .. "bodygroups/bmc_body", SLAV .. "bodygroups/bmc_legs", "models/sirgibs/ragdolls/bms_heads/base_f_d"},
		["Female Mossman"] = {"mossman", "models/mossman/mossman_face", "models/mossman/mossman_hair"},
		["Female Rochelle"] = {"rochelle", SLAV .. "rochelletrs/trs_rochelle_head"},
		["Female Zoey"] = {"zoey", SLAV .. "zoey/zoey_head", SLAV .. "zoey/zoey_hair"},
	}
}

APmodule.PlayerModels = {{}, {}} -- by menu name
APmodule.FuckYouModels = {{}, {}} -- by file

for iSex, models in ipairs(MODELS) do
	local bFemale = iSex == 2
	for strName, data in pairs(models) do
		local tMdl = {
			mdl = "models/zcmerged/" .. (bFemale and "f/" or "m/") .. data[1] .. ".mdl",
			sex = bFemale,
			faceSlots = {unpack(data, 2)},
			submatSlots = {
				main = (bFemale and F or M) .. "players_sheet",
				pants = "distac/gloves/pants",
				boots = "distac/gloves/cross",
				hands = "distac/gloves/hands"
			}
		}
		APmodule.PlayerModels[iSex][strName] = tMdl
		APmodule.FuckYouModels[iSex][tMdl.mdl] = tMdl
	end
end
