local MODE = MODE
MODE.name = "hmcd"
MODE.PrintName = "Homicide"

--\\
MODE.TraitorExpectedAmtBits = 13
--

--\\Sub Roles
MODE.ConVarName_SubRole_Traitor_SOE = "hmcd_subrole_traitor_soe"
MODE.ConVarName_SubRole_Traitor = "hmcd_subrole_traitor"
MODE.SubRole_Traitor_Disabled = "traitor_disabled"
MODE.SubRole_Traitor_Disabled_SOE = "traitor_disabled_soe"
MODE.SubRole_Traitor_Random = "traitor_random"
MODE.SubRole_Traitor_Random_SOE = "traitor_random_soe"

if(CLIENT)then
	MODE.ConVar_SubRole_Traitor_SOE = CreateClientConVar(MODE.ConVarName_SubRole_Traitor_SOE, "traitor_default_soe", true, true, "Choosing the role of a tutor in the SOE homeside mode")
	MODE.ConVar_SubRole_Traitor = CreateClientConVar(MODE.ConVarName_SubRole_Traitor, "traitor_default", true, true, "Choosing the role of a treator in the standard homeside mode")
end

function MODE.IsThiefRole(subrole)
	return subrole == "traitor_thief" or subrole == "traitor_thief_soe"
end

function MODE.IsChemistRole(subrole)
	return subrole == "traitor_chemist" or subrole == "traitor_chemist_soe"
end

function MODE.IsLastManStandingRole(subrole)
	return subrole == "traitor_lastmanstanding" or subrole == "traitor_lastmanstanding_soe"
end

function MODE.IsAssassinRole(subrole)
	return subrole == "traitor_assassin" or subrole == "traitor_assassin_soe"
		or subrole == "traitor_assasin" or subrole == "traitor_assasin_soe"
end

function MODE.NormalizeTraitorSubRole(subrole)
	if subrole == "traitor_assasin" then return "traitor_assassin" end
	if subrole == "traitor_assasin_soe" then return "traitor_assassin_soe" end
	if subrole == "traitor_shadow" then return "traitor_stalker" end
	if subrole == "traitor_shadow_soe" then return "traitor_stalker_soe" end

	return subrole
end

local training = {slot = "Training",
	{item = "stamina", name = "Stamina +30", training = function(ply)
		ply.organism.stamina.range = ply.organism.stamina.range + 30
	end},
	{item = "recoil", name = "Recoil -15%", training = function(ply)
		ply.organism.recoilmul = (ply.organism.recoilmul or 1) * 0.85
	end},
	{item = "melee", name = "Melee +10%", training = function(ply)
		ply.MeleeDamageMul = (ply.MeleeDamageMul or 1) * 1.1
	end},
}

MODE.TraitorGear = {
	traitor_default = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "weapon_traitor_suit"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Sidearm",
			{item = "weapon_rugermk4", attachments = {"supressor4", "holo7"}, ammoMags = 3},
			{item = "weapon_p22", attachments = {"supressor4"}, ammoMags = 2},
			{item = "weapon_ppk", attachments = {"supressor4"}, ammoMags = 3},
		},
		{slot = "Melee",
			{item = "weapon_buck200knife"},
			{item = "weapon_hg_razor"},
			{item = "weapon_switchblade"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_shuriken"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Explosive",
			{item = "weapon_hg_rgd_tpik"},
			{item = "weapon_traitor_ied"},
			{item = "weapon_hg_pipebomb_tpik"},
		},
		{slot = "Poison",
			{item = "weapon_traitor_poison1"},
			{item = "weapon_traitor_poison4"},
			{item = "weapon_traitor_poison_consumable"},
		},
		{slot = "Trap",
			{item = "weapon_hg_jam"},
			{item = "weapon_beartrap_homigrad"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_painkillers"},
			{item = "weapon_medkit_sh"},
		},
		training,
	},
	traitor_default_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Sidearm",
			{item = "weapon_rugermk4", attachments = {"supressor4", "holo7"}, ammoMags = 7},
			{item = "weapon_p22", attachments = {"supressor4"}, ammoMags = 5},
			{item = "weapon_mk23", attachments = {"supressor4"}, ammoMags = 3},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_bayonet"},
			{item = "weapon_hg_kukri", holster = true},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
			{item = "weapon_hg_molotov_tpik"},
		},
		{slot = "Explosive",
			{item = "weapon_hg_rgd_tpik"},
			{item = "weapon_traitor_ied"},
			{item = "weapon_hg_slam"},
		},
		{slot = "Poison",
			{item = "weapon_traitor_poison2"},
			{item = "weapon_traitor_poison3"},
			{item = "weapon_traitor_poison4"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_morphine"},
			{item = "weapon_medkit_sh"},
		},
		training,
	},
	traitor_infiltrator = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_switchblade"},
			{item = "weapon_hg_razor"},
		},
		{slot = "Restraint",
			{item = "weapon_handcuffs"},
			{item = "weapon_ducttape"},
			{item = "weapon_pepperspray_tpik"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_decoynade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Infiltration",
			{item = "weapon_grapplinghook"},
			{item = "weapon_hg_jam"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_betablock"},
			{item = "weapon_painkillers"},
		},
		training,
	},
	traitor_infiltrator_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "weapon_handcuffs"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Less lethal",
			{item = "weapon_taser", ammoMags = 5},
			{item = "weapon_hg_stunstick"},
			{item = "weapon_pepperspray_tpik"},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_bayonet"},
			{item = "weapon_hg_razor"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_m18_tpik"},
			{item = "weapon_hg_flaszarya_tpik"},
		},
		{slot = "Infiltration",
			{item = "weapon_grapplinghook"},
			{item = "weapon_breachcharge"},
			{item = "weapon_hg_jam"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_betablock"},
			{item = "weapon_morphine"},
		},
		training,
	},
	traitor_thief = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_switchblade"},
			{item = "weapon_hg_crowbar", holster = true},
		},
		{slot = "Mugging",
			{item = "weapon_pepperspray_tpik"},
			{item = "weapon_ducttape"},
			{item = "hg_brassknuckles", inventory = true},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_decoynade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Burglary",
			{item = "weapon_grapplinghook"},
			{item = "weapon_hg_jam"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_painkillers"},
		},
		training,
	},
	traitor_thief_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_switchblade"},
			{item = "weapon_hg_crowbar", holster = true},
		},
		{slot = "Mugging",
			{item = "weapon_taser", ammoMags = 4},
			{item = "weapon_handcuffs"},
			{item = "hg_brassknuckles", inventory = true},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flaszarya_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Burglary",
			{item = "weapon_breachcharge"},
			{item = "weapon_grapplinghook"},
			{item = "weapon_hg_jam"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_morphine"},
		},
		training,
	},
	traitor_assassin = {
		{slot = "Signature", all = true,
			{item = "hg_sling", inventory = true},
		},
		{slot = "Blade",
			{item = "weapon_katana"},
			{item = "weapon_hg_kukri", holster = true},
			{item = "weapon_sogknife"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_shuriken"},
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_betablock"},
			{item = "weapon_painkillers"},
		},
		training,
	},
	traitor_assassin_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "hg_sling", inventory = true},
		},
		{slot = "Blade",
			{item = "weapon_katana"},
			{item = "weapon_hg_kukri", holster = true},
			{item = "weapon_sogknife"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_shuriken"},
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_betablock"},
			{item = "weapon_morphine"},
		},
		training,
	},
	traitor_chemist = {
		{slot = "Poisons", all = true,
			{item = "weapon_traitor_poison1"},
			{item = "weapon_traitor_poison2"},
			{item = "weapon_traitor_poison3"},
			{item = "weapon_traitor_poison4"},
			{item = "weapon_traitor_poison_consumable"},
			{item = "weapon_traitor_sleepcanister"},
		},
		{slot = "Signature", all = true,
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_scalpel"},
			{item = "weapon_sogknife"},
		},
		{slot = "Homemade",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_molotov_tpik"},
		},
		{slot = "Drugs",
			{item = "weapon_adrenaline"},
			{item = "weapon_morphine"},
			{item = "weapon_fentanyl"},
		},
		training,
	},
	traitor_chemist_soe = {
		{slot = "Poisons", all = true,
			{item = "weapon_traitor_poison1"},
			{item = "weapon_traitor_poison2"},
			{item = "weapon_traitor_poison3"},
			{item = "weapon_traitor_poison4"},
			{item = "weapon_traitor_poison_consumable"},
			{item = "weapon_traitor_sleepcanister"},
		},
		{slot = "Signature", all = true,
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_scalpel"},
			{item = "weapon_sogknife"},
			{item = "weapon_bayonet"},
		},
		{slot = "Homemade",
			{item = "weapon_hg_molotov_tpik"},
			{item = "weapon_hg_pipebomb_tpik"},
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "Drugs",
			{item = "weapon_adrenaline"},
			{item = "weapon_fentanyl"},
			{item = "weapon_naloxone"},
		},
		training,
	},
	traitor_maniac = {
		{slot = "Signature", all = true,
			{item = "weapon_traitor_suit"},
			{item = "hg_sling", inventory = true},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Butchery",
			{item = "weapon_hg_fireaxe", holster = true, poisoned = true},
			{item = "weapon_hg_machete", holster = true},
			{item = "weapon_barbedbat", holster = true},
		},
		{slot = "Sidearm",
			{item = "weapon_m45", ammoMags = 2},
			{item = "weapon_revolver2", ammoMags = 2},
		},
		{slot = "Throwable",
			{item = "weapon_hg_molotov_tpik"},
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "Drugs",
			{item = "weapon_adrenaline"},
			{item = "weapon_fentanyl"},
			{item = "weapon_painkillers"},
		},
		training,
	},
	traitor_maniac_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_traitor_suit"},
			{item = "hg_sling", inventory = true},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Butchery",
			{item = "weapon_hg_fireaxe", holster = true, poisoned = true},
			{item = "weapon_hg_chainsaw", holster = true},
			{item = "weapon_hg_sledgehammer", holster = true},
		},
		{slot = "Firearm",
			{item = "weapon_m45", ammoMags = 5},
			{item = "weapon_doublebarrel_short", ammoMags = 9},
		},
		{slot = "Throwable",
			{item = "weapon_hg_molotov_tpik"},
			{item = "weapon_hg_rgd_tpik"},
			{item = "weapon_hg_pipebomb_tpik"},
		},
		{slot = "Drugs",
			{item = "weapon_adrenaline"},
			{item = "weapon_fentanyl"},
			{item = "weapon_morphine"},
		},
		training,
	},
	traitor_juggernaut = {
		{slot = "Signature", all = true,
			{item = "weapon_traitor_suit"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Heavy melee",
			{item = "weapon_hg_crowbar", holster = true},
			{item = "weapon_batmetal", holster = true},
			{item = "weapon_heavy_wrench"},
		},
		{slot = "Restraint",
			{item = "weapon_ducttape"},
			{item = "weapon_handcuffs"},
			{item = "hg_brassknuckles", inventory = true},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_painkillers"},
		},
		training,
	},
	traitor_juggernaut_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_traitor_suit"},
			{item = "hg_brassknuckles", inventory = true},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Heavy melee",
			{item = "weapon_hg_sledgehammer", holster = true},
			{item = "weapon_hg_fubar", holster = true},
			{item = "weapon_hg_crowbar", holster = true},
		},
		{slot = "Breaching",
			{item = "weapon_ram"},
			{item = "weapon_breachcharge"},
			{item = "weapon_ballistic_shield"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_morphine"},
		},
		training,
	},
	traitor_cannibal = {
		{slot = "Signature", all = true,
			{item = "weapon_traitor_suit"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Butchery",
			{item = "weapon_hg_cleaver", holster = true},
			{item = "weapon_hatchet", holster = true},
			{item = "weapon_hg_machete", holster = true},
		},
		{slot = "Trapping",
			{item = "weapon_beartrap_homigrad"},
			{item = "weapon_ducttape"},
			{item = "weapon_pepperspray_tpik"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_decoynade_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_painkillers"},
			{item = "weapon_morphine"},
		},
		training,
	},
	traitor_cannibal_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_traitor_suit"},
			{item = "hg_sling", inventory = true},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Butchery",
			{item = "weapon_hg_cleaver", holster = true},
			{item = "weapon_hatchet", holster = true},
			{item = "weapon_hg_machete", holster = true},
		},
		{slot = "Hunting",
			{item = "weapon_hg_crossbow", ammo = 10},
			{item = "weapon_beartrap_homigrad"},
			{item = "weapon_ducttape"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_molotov_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_adrenaline"},
			{item = "weapon_morphine"},
			{item = "weapon_medkit_sh"},
		},
		training,
	},
	traitor_revenant = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "weapon_traitor_suit"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Knockout",
			{item = "weapon_osapb", ammoMags = 2},
			{item = "weapon_taser", ammoMags = 2},
			{item = "weapon_traitor_sleepcanister"},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_scalpel"},
		},
		{slot = "Hideout",
			{item = "weapon_hg_jam"},
			{item = "weapon_hg_motiontracker"},
			{item = "weapon_beartrap_homigrad"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		training,
	},
	traitor_revenant_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_hg_fiberwire"},
			{item = "weapon_traitor_suit"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Knockout",
			{item = "weapon_osapb", ammoMags = 5},
			{item = "weapon_taser", ammoMags = 5},
			{item = "weapon_traitor_sleepcanister"},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_scalpel"},
			{item = "weapon_bayonet"},
		},
		{slot = "Last resort",
			{item = "weapon_bombvest"},
			{item = "weapon_claymore"},
			{item = "weapon_hg_slam"},
		},
		{slot = "Hideout",
			{item = "weapon_hg_jam"},
			{item = "weapon_hg_motiontracker"},
			{item = "weapon_beartrap_homigrad"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		training,
	},
	traitor_terrorist = {
		{slot = "Signature", all = true,
			{item = "weapon_bombvest"},
			{item = "weapon_traitor_ied"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Grenade",
			{item = "weapon_hg_rgd_tpik"},
			{item = "weapon_hg_f1_tpik"},
			{item = "weapon_hg_type59_tpik"},
		},
		{slot = "Mine",
			{item = "weapon_claymore"},
			{item = "weapon_hg_slam"},
		},
		{slot = "Homemade",
			{item = "weapon_hg_molotov_tpik"},
			{item = "weapon_hg_pipebomb_tpik"},
		},
		{slot = "Melee",
			{item = "weapon_buck200knife"},
			{item = "weapon_hg_machete", holster = true},
		},
		training,
	},
	traitor_terrorist_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_bombvest"},
			{item = "weapon_traitor_ied"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Sidearm",
			{item = "weapon_makarov", ammoMags = 5},
			{item = "weapon_tokarev", ammoMags = 5},
		},
		{slot = "Grenade",
			{item = "weapon_hg_rgd_tpik"},
			{item = "weapon_hg_f1_tpik"},
			{item = "weapon_hg_type59_tpik"},
		},
		{slot = "Mine",
			{item = "weapon_claymore"},
			{item = "weapon_hg_slam"},
		},
		{slot = "Homemade",
			{item = "weapon_hg_molotov_tpik"},
			{item = "weapon_hg_pipebomb_tpik"},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_hg_machete", holster = true},
			{item = "weapon_bayonet"},
		},
		training,
	},
	traitor_lastmanstanding = {
		{slot = "Signature", all = true,
			{item = "weapon_delisle", attachments = {"optic12"}, ammo = 28, hidden = true},
			{item = "hg_sling", inventory = true},
			{item = "hg_brassknuckles", inventory = true},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Perimeter",
			{item = "weapon_hg_motiontracker"},
			{item = "weapon_beartrap_homigrad"},
			{item = "weapon_hg_jam"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_flashbang_tpik"},
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_bigbandage_sh"},
			{item = "weapon_painkillers"},
			{item = "weapon_medkit_sh"},
		},
		training,
	},
	traitor_lastmanstanding_soe = {
		{slot = "Signature", all = true,
			{item = "hg_sling", inventory = true},
			{item = "hg_brassknuckles", inventory = true},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Rifle",
			{item = "weapon_delisle", attachments = {"optic12"}, ammo = 49, hidden = true},
			{item = "weapon_kar98", attachments = {"optic12"}, ammo = 30, hidden = true},
		},
		{slot = "Backup",
			{item = "weapon_nailgun", ammoMags = 2},
			{item = "weapon_m1911", ammoMags = 5},
			{item = "weapon_hg_kukri", holster = true},
		},
		{slot = "Perimeter",
			{item = "weapon_claymore"},
			{item = "weapon_hg_slam"},
			{item = "weapon_hg_motiontracker"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_flashbang_tpik"},
			{item = "weapon_hg_m18_tpik"},
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "Medicine",
			{item = "weapon_bigbandage_sh"},
			{item = "weapon_morphine"},
			{item = "weapon_medkit_sh"},
		},
		training,
	},
	traitor_stalker = {
		{slot = "Signature", all = true,
			{item = "weapon_tranquilizer"},
			{item = "weapon_hg_stalker_decoy"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_hg_razor"},
			{item = "weapon_hg_kukri", holster = true},
		},
		{slot = "Isolation",
			{item = "weapon_hammer", ammo = 4, ammoType = "Nails"},
			{item = "weapon_hg_jam"},
			{item = "weapon_beartrap_homigrad"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_decoynade_tpik"},
			{item = "weapon_hg_smokenade_tpik"},
		},
		training,
	},
	traitor_stalker_soe = {
		{slot = "Signature", all = true,
			{item = "weapon_tranquilizer", ammoMags = 2},
			{item = "weapon_hg_stalker_decoy"},
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "Melee",
			{item = "weapon_sogknife"},
			{item = "weapon_bayonet"},
			{item = "weapon_hg_kukri", holster = true},
		},
		{slot = "Isolation",
			{item = "weapon_hammer", ammo = 4, ammoType = "Nails"},
			{item = "weapon_beartrap_homigrad"},
			{item = "weapon_hg_motiontracker"},
		},
		{slot = "Throwable",
			{item = "weapon_hg_decoynade_tpik"},
			{item = "weapon_hg_smokenade_tpik"},
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "Approach",
			{item = "weapon_grapplinghook"},
			{item = "weapon_hg_jam"},
		},
		training,
	},
}

function MODE.GetTraitorGearSlot(role, slot)
	local gear = MODE.TraitorGear and MODE.TraitorGear[role]
	if not gear then return end
	for i = 1, #gear do
		if gear[i].slot == slot then return gear[i] end
	end
end

function MODE.ResolveTraitorGearOption(ply, role, slot)
	local options = MODE.GetTraitorGearSlot(role, slot)
	if not options then return end

	local item
	if SERVER and IsValid(ply) then
		local picked = ply.HMCDTraitorGear
		item = picked and picked[role] and picked[role][slot]
	elseif CLIENT and MODE.GetLocalTraitorGear then
		item = MODE.GetLocalTraitorGear(role, slot)
	end

	for i = 1, #options do
		local opt = options[i]
		if item == opt.item then return opt end
	end

	return options[1]
end

function MODE.GiveTraitorGear(ply, role)
	local gear = MODE.TraitorGear[role]
	if not gear or not SERVER or not IsValid(ply) then return end

	local inv
	for i = 1, #gear do
		local spec = gear[i]
		local options = spec.all and spec or {MODE.ResolveTraitorGearOption(ply, role, spec.slot)}
		for j = 1, #options do
			local opt = options[j]
			if opt.training then continue end

			if opt.inventory then
				inv = inv or ply:GetNetVar("Inventory", {})
				inv["Weapons"] = inv["Weapons"] or {}
				inv["Weapons"][opt.item] = true
				continue
			end

			local wep = ply:Give(opt.item)
			if not IsValid(wep) then continue end

			if opt.attachments then hg.AddAttachmentForce(ply, wep, opt.attachments) end
			if opt.ammoMags then ply:GiveAmmo(wep:GetMaxClip1() * opt.ammoMags, wep:GetPrimaryAmmoType(), true) end
			if opt.ammo then ply:GiveAmmo(opt.ammo, opt.ammoType or wep:GetPrimaryAmmoType(), true) end
			if opt.holster then wep.NoHolster = false end
			if opt.poisoned then wep.poisoned2 = true end
			if opt.hidden then
				wep.shouldntDrawHolstered = true
				wep:SetNWBool("ZCityPocketHolster", true)
			end
		end
	end
	if inv then ply:SetNetVar("Inventory", inv) end
end

if SERVER then
	function MODE.MarkThiefStartInventory(ply)
		if not IsValid(ply) then return end

		ply.HMCD_ThiefInitializing = nil
		ply.HMCD_IsThief = true
		ply.HMCD_ThiefPickupInventory = {}
	end
end

--; TODO
--; Engineer - shahid bomb + food

function MODE.ApplyJuggernautStats(ply)
	if not IsValid(ply) or not ply.organism then return end

	if(hg and hg.SetPlayerModelScale)then
		hg.SetPlayerModelScale(ply, MODE.JuggernautModelScale or 1.15, "traitor_role")
	else
		ply:SetModelScale(MODE.JuggernautModelScale or 1.15, 0)
	end

	local stamina = ply.organism.stamina
	if(stamina)then
		local base_stamina = MODE.BaseProfessionStamina or 180
		local old_range = math.max(stamina.range or base_stamina, 1)
		local current_ratio = math.Clamp((stamina[1] or old_range) / old_range, 0, 1)
		local stamina_max = math.max(1, math.Round(base_stamina * (MODE.JuggernautStaminaMultiplier or 2)))

		stamina.range = stamina_max
		stamina.max = stamina_max
		stamina[1] = math.Clamp(math.Round(stamina_max * current_ratio), 0, stamina.max)
	end

	ply.HMCDJuggernautStatsApplied = true
	ply.MeleeDamageMul = MODE.JuggernautMeleeDamageMultiplier or 1.5
	ply.StaminaExhaustMul = MODE.JuggernautStaminaExhaustMultiplier or 0.7
	ply.JumpPowerMul = MODE.JuggernautJumpPowerMultiplier or 1.15
	ply.organism.legstrength = MODE.JuggernautLegStrengthMultiplier or 1.5
end

MODE.SubRoles = {
	--=\\Traitor
	--==\\
	--; https://youtu.be/zP7ux8WsYYI?si=S-Uw2EAehGR5WD3D
	["traitor_default"] = {
		Name = "Defoko",
		Description = [[Default.
You've prepared for a long time.
The most complete loadout of any traitor: suppressed sidearm, blade, explosive, poison, trap, garrote and a concealed suit.]],
		Objective = "You're geared up with items, poisons, explosives and weapons hidden in your pockets. Murder everyone here.",
		SpawnFunction = function(ply)
			if not IsValid(ply) then return end
			MODE.GiveTraitorGear(ply, "traitor_default")
			ply.organism.stamina.range = 220
		end,
	},
	["traitor_default_soe"] = {
		Name = "Defoko",
		Description = [[Default.
You've prepared a long time for this moment.
The most complete loadout of any traitor: suppressed sidearm with plenty of magazines, combat blade, military explosives, lethal chemicals and a garrote.]],
		Objective = "You're geared up with items, poisons, explosives and weapons hidden in your pockets. Murder everyone here.",
		SpawnFunction = function(ply)
			if not IsValid(ply) then return end
			MODE.GiveTraitorGear(ply, "traitor_default_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 220
		end,
	},
	--==//
	
	--==\\
	["traitor_infiltrator"] = {
		Name = "Infiltrator",
		Description = [[Can break people's necks from behind.
Can completely disguise as other players if they're in ragdoll.
Has no guns. Carries a blade, a garrote, restraints and tools to get in and out unseen.
For people who like to play chess.]],
		Objective = "You're an expert in diversion. Be discreet and kill one by one",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_infiltrator")
			ply.organism.stamina.range = 220
		end,
	},
	["traitor_infiltrator_soe"] = {
		Name = "Infiltrator",
		Description = [[Can break people's necks from behind.
Can completely disguise as other players if they're in ragdoll.
Has no lethal guns. Carries a less lethal weapon, handcuffs, a blade, a garrote and entry tools.
For people who like to play chess.]],
		Objective = "You're an expert in diversion. Be discreet and kill one by one",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_infiltrator_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 220
		end,
	},
	--==//
	
	--==\\
	["traitor_thief"] = {
		Name = "Thief",
		Description = [[Can search standing players.
Every item found while searching a player is instantly revealed.
Searches hide your starting gear, including your knife and fiberwire. Only items you pick up during the round are visible.
Carries burglary tools and everything a mugger needs.]],
		Objective = "You are the Thief. Pickpocket from the living, traitor items stay hidden when searched, and murder everyone.",
		SpawnFunction = function(ply)
			ply.HMCD_ThiefInitializing = true

			MODE.GiveTraitorGear(ply, "traitor_thief")
			ply.organism.stamina.range = 280
			MODE.MarkThiefStartInventory(ply)
		end,
	},
	--==//
	
	--==\\
	["traitor_thief_soe"] = {
		Name = "Thief",
		Description = [[Can search standing players.
Every item found while searching a player is instantly revealed.
Searches hide your starting gear, including your knife and fiberwire. Only items you pick up during the round are visible.
Carries a taser or cuffs for quick robberies, and can bring a charge to blow doors open.]],
		Objective = "You are the Thief. Pickpocket from the living, traitor items stay hidden when searched, and murder everyone.",
		SpawnFunction = function(ply)
			ply.HMCD_ThiefInitializing = true

			MODE.GiveTraitorGear(ply, "traitor_thief_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 280
			MODE.MarkThiefStartInventory(ply)
		end,
	},
	--==//

	--==\\
	["traitor_assassin"] = {
		Name = "Assassin",
		Description = [[Can quickly disarm people from any angle.
Disarms faster from behind.
Disarms faster from front if the victim is in ragdoll.
Proficient in shooting from guns.
Has additional stamina (+ 80 units compared to other traitors).
Equipped with a blade, a throwable and a sling for stolen guns.
For people who like to play checkers.]],
		Objective = "You're an expert in guns and in disarmament. Disarm gunman and use his weapon against others",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_assassin")
			ply.organism.recoilmul = 0.6
			ply.organism.stamina.range = 300
		end,
	},
	["traitor_assassin_soe"] = {
		Name = "Assassin",
		Description = [[Can quickly disarm people from any angle.
Disarms faster from behind.
Disarms faster from front if the victim is in ragdoll.
Equipped with a blade, a garrote, a throwable, medicine and a sling for stolen guns.
Proficient in shooting from guns.
Has additional stamina (+ 80 units compared to other traitors).
For people who like to play checkers.]],
		Objective = "You're an expert in guns and in disarmament. Disarm gunman and use his weapon against others",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_assassin_soe")
			ply.organism.recoilmul = 0.4
			ply.organism.stamina.range = 300
		end,
	},
	--==//
	
	--==\\
	["traitor_chemist"] = {
		Name = "Chemist",
		Description = [[Has every chemical agent, a homemade bomb or smoke, drugs and a scalpel.
Resistant to a certain degree to all chemical agents mentioned.
Can detect presence and potency of chemical agents in the air.
Carries two Neutralizer doses that purge a traitor teammate's chemicals and grant 45 seconds of chemical resistance.]],
		Objective = "You're a chemist who decided to use his knowledge to hurt others. Poison everything.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_chemist")
			ply.organism.stamina.range = 220
			if CleanChemicalsOfPlayer then
				CleanChemicalsOfPlayer(ply)
			end
			ply.Ability_ChemistNeutralizerDoses = MODE.ChemistNeutralizerDoses
			ply:SetNWInt("HMCD_ChemistNeutralizerDoses", MODE.ChemistNeutralizerDoses)
		end,
	},	
	--==//

	["traitor_chemist_soe"] = {
			Name = "Chemist",
			Description = [[Has every chemical agent, a homemade bomb or smoke, drugs and a scalpel.
Resistant to a certain degree to all chemical agents mentioned.
Can detect presence and potency of chemical agents in the air.
Carries two Neutralizer doses that purge a traitor teammate's chemicals and grant 45 seconds of chemical resistance.]],
			Objective = "You're a chemist who decided to use his knowledge to hurt others. Poison everything.",
			SpawnFunction = function(ply)
				MODE.GiveTraitorGear(ply, "traitor_chemist_soe")
				ply.organism.stamina.range = 220
				if CleanChemicalsOfPlayer then
					CleanChemicalsOfPlayer(ply)
				end
				ply.Ability_ChemistNeutralizerDoses = MODE.ChemistNeutralizerDoses
				ply:SetNWInt("HMCD_ChemistNeutralizerDoses", MODE.ChemistNeutralizerDoses)
			end,
		},	
	
	--==\\
	["traitor_maniac"] = {
		Name = "Maniac",
		Description = [[A blood-crazed butcher who lives for close-range slaughter.
Armed with a brutal two-handed weapon, a loud backup gun and something that burns or explodes, you thrive in chaos and panic.
You have massively increased stamina and extra health, allowing you to keep pushing long after others would fall.
The first serious wound you take triggers permanent adrenaline and fentanyl-like pain suppression without overdose risk.
Melee attacks build Rampage, increasing your speed, damage and attack rate. Fury lets attached injured limbs keep functioning.]],
		Objective = "You are a Maniac. Charge into the chaos, survive your first serious wound, and butcher your victims up close.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_maniac")
			ply.organism.stamina.range = 440
			local maniacHealth = math.max(120, math.Round((ply:GetMaxHealth() > 0 and ply:GetMaxHealth() or 100) * 1.2))
			ply:SetMaxHealth(maniacHealth)
			ply:SetHealth(maniacHealth)
		end,
	},
	["traitor_maniac_soe"] = {
		Name = "Maniac",
		Description = [[A blood-crazed butcher who lives for close-range slaughter.
Armed with a brutal two-handed weapon, a loud backup gun and something that burns or explodes, you thrive in chaos and panic.
You have massively increased stamina and extra health, allowing you to keep pushing long after others would fall.
The first serious wound you take triggers permanent adrenaline and fentanyl-like pain suppression without overdose risk.
Melee attacks build Rampage, increasing your speed, damage and attack rate. Fury lets attached injured limbs keep functioning.]],
		Objective = "You are a Maniac. Charge into the chaos, survive your first serious wound, and butcher your victims up close.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_maniac_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 440
			local maniacHealth = math.max(120, math.Round((ply:GetMaxHealth() > 0 and ply:GetMaxHealth() or 100) * 1.2))
			ply:SetMaxHealth(maniacHealth)
			ply:SetHealth(maniacHealth)
		end,
	},
	["traitor_juggernaut"] = {
		Name = "Juggernaut",
		Description = [[A towering traitor built to overpower smaller victims.
You share the Athlete's larger build, but use it for brutal close-quarters control.
You have the same stamina, melee strength, leg strength and jump boost as an Athlete.
Grab smaller non-Athlete victims and hold ALT while lifting them to strangle them.
You can disable player grabbing by pressing ALT + E. Stomp prioritizes the keybind.
Slam carried victims into walls or props to deal bonus impact damage and briefly stun them.
Press ALT + E over an unconscious victim's head to stomp their skull.
Carries the heaviest melee weapons.]],
		Objective = "You are the Juggernaut. Overpower smaller victims, strangle them while lifted.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_juggernaut")
			MODE.ApplyJuggernautStats(ply)
		end,
	},
	["traitor_juggernaut_soe"] = {
		Name = "Juggernaut",
		Description = [[A towering traitor built to overpower smaller victims.
You share the Athlete's larger build, but use it for brutal close-quarters control.
You have the same stamina, melee strength, leg strength and jump boost as an Athlete.
Grab smaller non-Athlete victims and hold ALT while lifting them to strangle them.
Slam carried victims into walls or props to deal bonus impact damage and briefly stun them.
Press ALT + E over an unconscious victim's head to stomp their skull.
Carries the heaviest melee weapons.]],
		Objective = "You are the Juggernaut. Overpower smaller victims, strangle them while lifted.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_juggernaut_soe")
			MODE.ApplyJuggernautStats(ply)
			ply.organism.recoilmul = 1
		end,
	},
	["traitor_cannibal"] = {
		Name = "Cannibal",
		Description = [[You're an expert in survival and close-quarters combat.
Can consume dead bodies to regain health and blood.
Each consumed body increases your stamina and melee strength for the rest of the round.
Proficient in melee combat. Carries butcher's blades and hunting gear to catch the next meal.
For people who enjoy aggressive and high-risk gameplay.]],
		Objective = "You are the Cannibal. Consume fallen victims to restore yourself and grow stronger for each one",
		SpawnFunction = function(ply)
			ply.Ability_CannibalConsumedBodies = nil
			ply.Ability_CannibalBaseStaminaRange = nil
			ply:SetNWInt("HMCD_CannibalStacks", 0)

			MODE.GiveTraitorGear(ply, "traitor_cannibal")

			ply.organism.stamina.range = 240
		end,
	},
	["traitor_cannibal_soe"] = {
		Name = "Cannibal",
		Description = [[You're an expert in survival and close-quarters combat.
Can consume dead bodies to regain health and blood.
Each consumed body increases your stamina and melee strength for the rest of the round.
Proficient in melee combat. Carries butcher's blades and hunting gear to catch the next meal.
For people who enjoy aggressive and high-risk gameplay.]],
		Objective = "You are the Cannibal. Consume fallen victims to restore yourself and grow stronger for each one",
		SpawnFunction = function(ply)
			ply.Ability_CannibalConsumedBodies = nil
			ply.Ability_CannibalBaseStaminaRange = nil
			ply:SetNWInt("HMCD_CannibalStacks", 0)

			MODE.GiveTraitorGear(ply, "traitor_cannibal_soe")

			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 240
		end,
	},
	["traitor_revenant"] = {
		Name = "Revenant",
		Description = [[Carry three neural chips which can possess suitable dead, disconnected or unconscious innocent bodies.
Hold the special interaction bind over a body to possess it for up to 30 seconds.
Your real body remains behind and completely vulnerable while you control the body.
The body keeps its appearance, wounds, limbs and equipment.
Carries weapons that knock people out, and tools to protect the body you leave behind.]],
		Objective = "You are the Revenant. Use stolen bodies to deceive and support your teammate without losing your own.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_revenant")
			ply.Ability_RevenantCharges = MODE.RevenantCharges or 3
			ply:SetNWInt("HMCD_RevenantCharges", ply.Ability_RevenantCharges)
		end,
	},
	["traitor_revenant_soe"] = {
		Name = "Revenant",
		Description = [[Carry three neural chips which can possess suitable dead, disconnected or unconscious innocent bodies.
Hold the special interaction bind over a body to possess it for up to 30 seconds.
Your real body remains behind and completely vulnerable while you control the body.
The body keeps its appearance, wounds, limbs and equipment.
Carries weapons that knock people out, and tools to protect the body you leave behind.]],
		Objective = "You are the Revenant. Use stolen bodies to deceive and support your teammate without losing your own.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_revenant_soe")
			ply.Ability_RevenantCharges = MODE.RevenantCharges or 3
			ply:SetNWInt("HMCD_RevenantCharges", ply.Ability_RevenantCharges)
		end,
	},
	["traitor_terrorist"] = {
		Name = "Terrorist",
		Description = [[A ruthless terrorist who wants everyone dead.
You rely on fire, explosives and a bomb vest to turn the whole round into a massacre.
Perfect for aggressive players who want to spread chaos and kill as many people as possible.]],
		Objective = "You are a terrorist. Burn, blast and butcher everyone before they can stop you.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_terrorist")
			ply.organism.stamina.range = 300
		end,
	},
	["traitor_terrorist_soe"] = {
		Name = "Terrorist",
		Description = [[A ruthless terrorist who wants everyone dead.
You rely on fire, explosives and a bomb vest to turn the whole round into a massacre.
Perfect for aggressive players who want to spread chaos and kill as many people as possible.]],
		Objective = "You are a terrorist. Burn, blast and butcher everyone before they can stop you.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_terrorist_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 300
		end,
	},
	["traitor_lastmanstanding"] = {
		Name = "Last Man Standing",
		Description = [[A marksman with a suppressed De Lisle, something to guard your back and a throwable for a quick escape.
You also carry brass knuckles and a sling.
When your last traitor teammate falls, Final Stand gives you less recoil, faster follow-up shots and quicker reloads with the De Lisle or Karabiner 98k.]],
		Objective = "You are the last man standing. Hunt everyone down and be the only survivor.",
		SpawnFunction = function(ply)
			ply.Ability_LMSHadLivingTeammate = false
			ply.Ability_LMSFinalStand = false
			ply:SetNWBool("HMCD_LMSFinalStand", false)
			ply:SetNWFloat("HMCD_LMSFinalStandMultiplier", 1)

			MODE.GiveTraitorGear(ply, "traitor_lastmanstanding")
			timer.Simple(0, function()
				if IsValid(ply) and MODE.CheckLastManStandingFinalStand then
					MODE.CheckLastManStandingFinalStand()
				end
			end)
		end,
	},
	["traitor_lastmanstanding_soe"] = {
		Name = "Last Man Standing",
		Description = [[A marksman with a suppressed De Lisle or a Karabiner 98k, plenty of ammo, a backup weapon and explosives to guard your flank.
You also carry brass knuckles and a sling.
When your last traitor teammate falls, Final Stand gives you less recoil, faster follow-up shots and quicker reloads with either rifle.]],
		Objective = "You are the last man standing. Hunt everyone down and be the only survivor.",
		SpawnFunction = function(ply)
			ply.Ability_LMSHadLivingTeammate = false
			ply.Ability_LMSFinalStand = false
			ply:SetNWBool("HMCD_LMSFinalStand", false)
			ply:SetNWFloat("HMCD_LMSFinalStandMultiplier", 1)

			MODE.GiveTraitorGear(ply, "traitor_lastmanstanding_soe")
			ply.organism.recoilmul = 1
			timer.Simple(0, function()
				if IsValid(ply) and MODE.CheckLastManStandingFinalStand then
					MODE.CheckLastManStandingFinalStand()
				end
			end)
		end,
	},
	["traitor_stalker"] = {
		Name = "Stalker",
		Description = [[A patient predator who combines sonar tracking with wall camouflage.
Look at victims briefly to mark up to 3 of them.
Marked victims emit a subtle color pulse through walls in rhythm with their heartbeat.
Stand still beside a wall, then press reload to camouflage until you leave cover or cancel it.
Isolated marked victims become clearer prey and make your pursuit much quieter.
Your first hit against each marked victim staggers, drains stamina and deals extra damage; isolated prey are punished harder.
A limited tranquilizer, trapping tools and decoys help you isolate prey without giving you a full combat loadout.]],
		Objective = "You are the Stalker. Mark your prey, disappear into cover and strike when they are isolated.",
		SpawnFunction = function(ply)
			ply.HMCDStalkerDeathDecoyUsed = nil
			MODE.GiveTraitorGear(ply, "traitor_stalker")
			ply.organism.stamina.range = 240
		end,
	},
	["traitor_stalker_soe"] = {
		Name = "Stalker",
		Description = [[A patient predator who combines sonar tracking with wall camouflage.
Look at victims briefly to mark up to 3 of them.
Marked victims emit a subtle color pulse through walls in rhythm with their heartbeat.
Stand still beside a wall, then press reload to camouflage until you leave cover or cancel it.
Isolated marked victims become clearer prey and make your pursuit much quieter.
Your first hit against each marked victim staggers, drains stamina and deals extra damage; isolated prey are punished harder.
A limited tranquilizer, trapping tools and decoys help you isolate prey without giving you a full combat loadout.]],
		Objective = "You are the Stalker. Mark your prey, disappear into cover and strike when they are isolated.",
		SpawnFunction = function(ply)
			ply.HMCDStalkerDeathDecoyUsed = nil
			MODE.GiveTraitorGear(ply, "traitor_stalker_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 240
		end,
	},
	--[[
	 ["traitor_demoman"] = {
		 Name = "Shaid",
		 Description = [[Has many explosives.
 Slightly more stamina than others (+40 Stamina units).
 Has an explosive vest to kill themselves and anyone nearby.
 For those who like to watch things blow up.],
		 Objective = "You're a demolision expert who decided to use your explosives to hurt others.",
		 SpawnFunction = function(ply)
			 ply:Give("weapon_sogknife")
			 ply:Give("weapon_bombvest")
			 ply:Give("weapon_adrenaline")
			 ply:Give("weapon_hg_shuriken")
			 ply:Give("weapon_hg_rgd_tpik")
			 ply:Give("weapon_hg_pipebomb_tpik")
			 ply:Give("weapon_hg_molotov_tpik")
			 ply:Give("weapon_traitor_ied")
			 ply:Give("weapon_walkie_talkie")
 ply.organism.stamina.max = 260
			 local inv = ply:GetNetVar("Inventory", {})
			 inv["Weapons"]["hg_flashlight"] = true
 ply:SetNetVar("Inventory", inv)
		 end,
	 },
	["traitor_zombie"] = {
		Name = "Zombie",
		Description = [[Can infect other players silently.
Infected players can be cured by a medic.
If all players are cured zombie will lose.
Instead of dying will be randomly transported to another infected player's body.
Has no weapons or any tools.
Despite being zombie, still bears appearance of a normal human.],
		Objective = "You're the zombie. Infect everyone to win. Avoid the medic.",
		SpawnFunction = function(ply)
			-- ply:Give("weapon_sogknife")	
			-- ply:Give("weapon_adrenaline")
-- ply.organism.stamina.max = 220
			-- local inv = ply:GetNetVar("Inventory", {})
			-- inv["Weapons"]["hg_flashlight"] = true
-- ply:SetNetVar("Inventory", inv)
		end,
	}, --]]
	--=//
}
--

--\\Professions
MODE.ProfessionsRoundTypes = {
	["standard"] = true,
	["soe"] = true,
	["gunfreezone"] = true,
}

MODE.Professions = {
	["medic"] = {
		Name = "Medic",
		Objective = "You are the Medic. Keep the innocents alive and treat injuries before the murderer can finish the job.",
		Loadout = {
			"weapon_bigbandage_sh",
			"weapon_defibrilator_homigrad",
			"weapon_medkit_sh",
			"weapon_painkillers",
			"weapon_needle",
			"weapon_bloodbag",
			"weapon_mannitol",
			"weapon_tourniquet",
		},
		SpawnFunction = function(ply)
			for _, weapon_class in ipairs(MODE.Professions.medic.Loadout) do
				local wep = ply:Give(weapon_class)

				if(weapon_class == "weapon_bloodbag" and IsValid(wep))then
					timer.Simple(0, function()
						if(IsValid(wep))then
							wep.modeValues = wep.modeValues or {}
							wep.modeValues[1] = 1
							wep.bloodtype = "o-"
						end
					end)
				end
			end
		end,
	},
	["lucky_guy"] = {
		Name = "Lucky Guy",
		Objective = "You are the Lucky Guy. Fortune is on your side, giving you extra health and stamina to outlast the murderer.",
		Loadout = {
			"weapon_screwdriver",
		},
		HealthMultiplier = 1.3,
		StaminaMultiplier = 1.2,
		SpawnFunction = function(ply)
			for _, weapon_class in ipairs(MODE.Professions.lucky_guy.Loadout) do
				ply:Give(weapon_class)
			end
		end,
	},
	["athlete"] = {
		Name = "Athlete",
		Objective = "You are the Athlete. Use your larger build, stamina and strength to outrun danger and win close fights.",
		ModelScale = 1.15,
		StaminaMultiplier = 2,
		StaminaExhaustMultiplier = 0.7,
		MeleeDamageMultiplier = 1.5,
		LegStrengthMultiplier = 1.5,
		JumpPowerMultiplier = 1.15,
		SpawnFunction = function(ply)
			--; It's a bad practice to give professions any weapons or tools
		end,
	},
	["climber"] = {
		Name = "Climber",
		Objective = "You are the Climber. Your grip is stronger, lasts longer and protects your arms while climbing.",
		ClimbStaminaMultiplier = 0.7,
		ClimbHangDurationMultiplier = 2,
		ClimbPullMultiplier = 1.5,
		ClimbArmDamageMultiplier = 0.2,
		ClimbArmDislocationThreshold = 0.92,
		ClimbArmDislocationPain = 12,
		LadderClimbMultiplier = 1.45,
		FallDamageMultiplier = 0.75,
		SpawnFunction = function(ply)
		end,
	},
	["thug"] = {
		Name = "Thug",
		Objective = "You are the Thug. Use your bat and fentanyl to dominate close fights and stay alive.",
		Loadout = {
			"weapon_bat",
			"weapon_fentanyl",
		},
		MaxPlayers = 2,
		SpawnFunction = function(ply)
			local delayed_bat_timer = "HMCD_ThugDelayedBat_" .. ply:EntIndex()

			timer.Remove(delayed_bat_timer)

			for _, weapon_class in ipairs(MODE.Professions.thug.Loadout) do
				if(weapon_class == "weapon_bat")then
					continue
				end

				ply:Give(weapon_class)
			end

			timer.Create(delayed_bat_timer, 3, 1, function()
				if(!IsValid(ply) or !ply:Alive() or ply.Profession != "thug" or ply:HasWeapon("weapon_bat"))then
					return
				end

				local active_weapon = ply:GetActiveWeapon()
				local active_class = IsValid(active_weapon) and active_weapon:GetClass() or nil

				if(!active_class or active_class == "weapon_bat")then
					active_class = ply:HasWeapon("weapon_fentanyl") and "weapon_fentanyl" or nil
				end

				local wep = ply:Give("weapon_bat")

				if(!IsValid(wep))then
					return
				end

				wep.bigNoDrop = true
				wep.NoHolster = false
				wep.weaponInvCategory = 0

				if(active_class and ply:HasWeapon(active_class))then
					timer.Simple(0, function()
						if(IsValid(ply) and ply:Alive() and ply:HasWeapon(active_class))then
							ply:SelectWeapon(active_class)
						end
					end)
				end
			end)
		end,
	},
	["huntsman"] = {
		Name = "Huntsman",
		SpawnFunction = function(ply)
			--; It's a bad practice to give professions any weapons or tools
		end,
	},
	["engineer"] = {
		Name = "Engineer",
		SpawnFunction = function(ply)
			--; It's a bad practice to give professions any weapons or tools
		end,
	},
	["cook"] = {
		Name = "Cook",
		SpawnFunction = function(ply)
			--; It's a bad practice to give professions any weapons or tools
		end,
	},
	["builder"] = {
		Name = "Builder",
		SpawnFunction = function(ply)
			--; It's a bad practice to give professions any weapons or tools
		end,
	},
}

--

--\\
--; The names of the variables are a bit messed up, I'll need to think about how to improve them
--; horror
MODE.FadeScreenTime = 1.5
MODE.DefaultRoundStartTime = 6
MODE.RoleChooseRoundStartTime = 10

MODE.RoleChooseRoundTypes = {
	["standard"] = {
		TraitorDefaultRole = "traitor_default",
		Traitor = {
			["traitor_default"] = true,
			["traitor_infiltrator"] = true,
			["traitor_chemist"] = true,
			["traitor_thief"] = true,
			["traitor_assassin"] = true,
			["traitor_maniac"] = true, 	-- maniac killer
			["traitor_juggernaut"] = true,
			["traitor_cannibal"] = true,
			["traitor_terrorist"] = true,
			["traitor_lastmanstanding"] = true,
			["traitor_stalker"] = true,
			["traitor_revenant"] = true,
		},
		Professions = {
			["medic"] = {
				Chance = 1,
			},
			["lucky_guy"] = {
				Chance = 1,
			},
			["athlete"] = {
				Chance = 1,
			},
			["climber"] = {
				Chance = 1,
			},
			["thug"] = {
				Chance = 1,
			},
			["huntsman"] = {
				Chance = 1,
			},
			["engineer"] = {
				Chance = 1,
			},
			["cook"] = {
				Chance = 1,
			},
			["builder"] = {
				Chance = 1,
			},
		},
	},	
	["gunfreezone"] = {
		TraitorDefaultRole = "traitor_default",
		Traitor = {
			["traitor_default"] = true,
			["traitor_infiltrator"] = true,
			["traitor_chemist"] = true,
			--["traitor_assassin"] = true,	there's no gunman so why have an assassin?
			--["traitor_maniac"] = true,	having a maniac in gfz is crazy
		},
		Professions = {
			["medic"] = {
				Chance = 1,
			},
			["lucky_guy"] = {
				Chance = 1,
			},
			["athlete"] = {
				Chance = 1,
			},
			["climber"] = {
				Chance = 1,
			},
			["huntsman"] = {
				Chance = 1,
			},
			["engineer"] = {
				Chance = 1,
			},
			["cook"] = {
				Chance = 1,
			},
			["builder"] = {
				Chance = 1,
			},
		},
	},
	["soe"] = {
		TraitorDefaultRole = "traitor_default_soe",
		Traitor = {
			["traitor_default_soe"] = true,
			["traitor_infiltrator_soe"] = true,
			["traitor_chemist_soe"] = true,
			["traitor_thief_soe"] = true,
			["traitor_assassin_soe"] = true,
			["traitor_maniac_soe"] = true,
			["traitor_juggernaut_soe"] = true,
			["traitor_cannibal_soe"] = true,
			["traitor_terrorist_soe"] = true,
			["traitor_lastmanstanding_soe"] = true,
			["traitor_stalker_soe"] = true,
			["traitor_revenant_soe"] = true,
			-- ["traitor_demoman_soe"] = true,
		},
		Professions = {
			["medic"] = {
				Chance = 1,
			},
			["lucky_guy"] = {
				Chance = 1,
			},
			["athlete"] = {
				Chance = 1,
			},
			["climber"] = {
				Chance = 1,
			},
			["thug"] = {
				Chance = 1,
			},
			["huntsman"] = {
				Chance = 1,
			},
			["engineer"] = {
				Chance = 1,
			},
			["cook"] = {
				Chance = 1,
			},
		},
	},
}
--

MODE.Roles = {}
MODE.Roles.soe = {
	traitor = {
		name = "Traitor",
		color = Color(190,0,0)
	},

	gunner = {
		name = "Innocent",
		color = Color(158,0,190)
	},

	innocent = {
		name = "Innocent",
		color = Color(0,120,190)
	},
}

MODE.Roles.standard = {
	traitor = {
		objective = "You've been preparing for this for a long time. Kill everyone.",
		name = "Murderer",
		color = Color(190,0,0)
	},

	gunner = {
		name = "Bystander",
		color = Color(158,0,190)
	},

	innocent = {
		name = "Bystander",
		color = Color(0,120,190)
	},
}

MODE.Roles.wildwest = {
	traitor = {
		objective = "You've been preparing for this for a long time. Kill everyone.",
		name = "Murderer",
		color = Color(190,0,0)
	},

	gunner = {
		name = "Sheriff",
		color = Color(159,85,0)
	},

	innocent = {
		name = "Bystander",
		color = Color(159,85,0)
	},
}

MODE.Roles.gunfreezone = {
	traitor = {
		name = "Murderer",
		color = Color(190,0,0)
	},

	gunner = {
		name = "Bystander",
		color = Color(0,120,190)
	},

	innocent = {
		name = "Bystander",
		color = Color(0,120,190)
	},
}

MODE.Roles.supermario = {
	traitor = {
		objective = "You're the evil Mario! Jump around and take down everyone.",
		name = "Traitor Mario",
		color = Color(190,0,0)
	},

	gunner = {
		objective = "You're the hero Mario! Use your jumping ability to stop the traitor.",
		name = "Hero Mario",
		color = Color(0,120,190)
	},

	innocent = {
		objective = "You're an innocent Mario, survive and avoid the traitor's traps!",
		name = "Innocent Mario",
		color = Color(0,190,0)
	},
}

function MODE.GetPlayerTraceToOther(ply, aim_vector, dist)
	local trace = hg.eyeTrace(ply, dist, nil, aim_vector)
	
	if(trace)then
		local aim_ent = trace.Entity
		local other_ply = nil
		
		if(IsValid(aim_ent))then
			if(aim_ent:IsPlayer())then
				other_ply = aim_ent
			elseif(aim_ent:IsRagdoll())then
				if(IsValid(aim_ent.ply))then
					other_ply = aim_ent.ply
				end
			end
		end
		
		return aim_ent, other_ply, trace
	else
		return nil
	end
end
