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

MODE.TraitorGear = {
	traitor_default = {
		{slot = "firearm",
			{item = "weapon_rugermk4", attachments = {"supressor4", "holo7"}, ammoMags = 2},
			{item = "weapon_p22", attachments = {"supressor4"}, ammoMags = 2},
		},
		{slot = "melee",
			{item = "weapon_buck200knife"},
		},
		{slot = "grenade",
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "shuriken",
			{item = "weapon_hg_shuriken"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "ied",
			{item = "weapon_traitor_ied"},
		},
		{slot = "poison",
			{item = "weapon_traitor_poison1"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "wedge",
			{item = "weapon_hg_jam"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_default_soe = {
		{slot = "firearm",
			{item = "weapon_rugermk4", attachments = {"supressor4", "holo7"}, ammoMags = 2},
			{item = "weapon_p22", attachments = {"supressor4"}, ammoMags = 2},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "grenade",
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "ied",
			{item = "weapon_traitor_ied"},
		},
		{slot = "vx",
			{item = "weapon_traitor_poison2"},
		},
		{slot = "cyanide",
			{item = "weapon_traitor_poison3"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_infiltrator = {
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_infiltrator_soe = {
		{slot = "taser",
			{item = "weapon_taser", ammoMags = 2},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},		
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_thief = {
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_thief_soe = {
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_assassin = {
		{slot = "katana",
			{item = "weapon_katana"},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
	},
	traitor_assassin_soe = {
		{slot = "katana",
			{item = "weapon_katana"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
	},
	traitor_chemist = {
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "tetrodotoxin",
			{item = "weapon_traitor_poison1"},
		},
		{slot = "vx",
			{item = "weapon_traitor_poison2"},
		},
		{slot = "cyanide",
			{item = "weapon_traitor_poison3"},
		},
		{slot = "curare",
			{item = "weapon_traitor_poison4"},
		},
		{slot = "capsule",
			{item = "weapon_traitor_poison_consumable"},
		},
		{slot = "sleep",
			{item = "weapon_traitor_sleepcanister"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_chemist_soe = {
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "tetrodotoxin",
			{item = "weapon_traitor_poison1"},
		},
		{slot = "vx",
			{item = "weapon_traitor_poison2"},
		},
		{slot = "cyanide",
			{item = "weapon_traitor_poison3"},
		},
		{slot = "curare",
			{item = "weapon_traitor_poison4"},
		},
		{slot = "capsule",
			{item = "weapon_traitor_poison_consumable"},
		},
		{slot = "sleep",
			{item = "weapon_traitor_sleepcanister"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_maniac = {
		{slot = "firearm",
			{item = "weapon_m45"},
		},
		{slot = "axe",
			{item = "weapon_hg_fireaxe", setup = function(_, wep)
				wep.poisoned2 = true
				wep.NoHolster = false
			end},
		},
		{slot = "molotov",
			{item = "weapon_hg_molotov_tpik"},
		},
		{slot = "grenade",
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "curare",
			{item = "weapon_traitor_poison4"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
	},
	traitor_maniac_soe = {
		{slot = "firearm",
			{item = "weapon_m45"},
		},
		{slot = "axe",
			{item = "weapon_hg_fireaxe", setup = function(_, wep)
				wep.poisoned2 = true
				wep.NoHolster = false
			end},
		},
		{slot = "molotov",
			{item = "weapon_hg_molotov_tpik"},
		},
		{slot = "grenade",
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "curare",
			{item = "weapon_traitor_poison4"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
	},
	traitor_juggernaut = {
		{slot = "crowbar",
			{item = "weapon_hg_crowbar", give = function(ply)
				return MODE.GiveJuggernautCrowbar(ply)
			end},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_juggernaut_soe = {
		{slot = "crowbar",
			{item = "weapon_hg_crowbar", give = function(ply)
				return MODE.GiveJuggernautCrowbar(ply)
			end},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_cannibal = {
		{slot = "cleaver",
			{item = "weapon_hg_cleaver", setup = function(_, wep)
				wep.NoHolster = false
			end},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_cannibal_soe = {
		{slot = "cleaver",
			{item = "weapon_hg_cleaver", setup = function(_, wep)
				wep.NoHolster = false
			end},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_revenant = {
		{slot = "firearm",
			{item = "weapon_osapb"},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
	},
	traitor_revenant_soe = {
		{slot = "firearm",
			{item = "weapon_osapb"},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "wire",
			{item = "weapon_hg_fiberwire"},
		},
		{slot = "vest",
			{item = "weapon_bombvest"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "smoke",
			{item = "weapon_hg_smokenade_tpik"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
	},
	traitor_hunter = {
		{slot = "crossbow",
			{item = "weapon_crossbowowo", setup = function(ply, wep)
				hg.AddAttachmentForce(ply, wep, "optic2")
				wep.NoHolster = false
				wep.shouldntDrawHolstered = true
				wep:SetNWBool("ZCityPocketHolster", true)
				ply:SetAmmo(10, wep:GetPrimaryAmmoType())
			end},
		},
		{slot = "melee",
			{item = "weapon_buck200knife"},
		},
		{slot = "hook",
			{item = "weapon_grapplinghook"},
		},
		{slot = "wedge",
			{item = "weapon_hg_jam"},
		},
		{slot = "epinephrine",
			{item = "weapon_adrenaline"},
		},
		{slot = "poison",
			{item = "weapon_traitor_poison1"},
		},
		{slot = "suit",
			{item = "weapon_traitor_suit"},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_terrorist = {
		{slot = "vest",
			{item = "weapon_bombvest"},
		},
		{slot = "claymore",
			{item = "weapon_claymore"},
		},
		{slot = "grenade",
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "frag",
			{item = "weapon_hg_type59_tpik"},
		},
		{slot = "ied",
			{item = "weapon_traitor_ied"},
		},
		{slot = "melee",
			{item = "weapon_buck200knife"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_terrorist_soe = {
		{slot = "claymore",
			{item = "weapon_claymore"},
		},
		{slot = "grenade",
			{item = "weapon_hg_rgd_tpik"},
		},
		{slot = "frag",
			{item = "weapon_hg_type59_tpik"},
		},
		{slot = "ied",
			{item = "weapon_traitor_ied"},
		},
		{slot = "vest",
			{item = "weapon_bombvest"},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_lastmanstanding = {
		{slot = "rifle", fallbackAmmo = {20, "7.62x51mm"},
			{item = "weapon_delisle", setup = function(ply, wep)
				if hg.AddAttachmentForce then hg.AddAttachmentForce(ply, wep, "optic12") end
				wep.shouldntDrawHolstered = true
				wep:SetNWBool("ZCityPocketHolster", true)
				ply:GiveAmmo(20, wep:GetPrimaryAmmoType(), true)
			end},
		},
		{slot = "flashbang",
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "motion detector",
			{item = "weapon_hg_motiontracker"},
		},
		{slot = "knuckles",
			{item = "hg_brassknuckles", inventory = true},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_lastmanstanding_soe = {
		{slot = "rifle", fallbackAmmo = {20, "7.62x51mm"},
			{item = "weapon_delisle", setup = function(ply, wep)
				if hg.AddAttachmentForce then hg.AddAttachmentForce(ply, wep, "optic12") end
				wep.shouldntDrawHolstered = true
				wep:SetNWBool("ZCityPocketHolster", true)
				ply:GiveAmmo(20, wep:GetPrimaryAmmoType(), true)
			end},
			{item = "weapon_kar98", setup = function(ply, wep)
				if hg.AddAttachmentForce then hg.AddAttachmentForce(ply, wep, "optic12") end
				wep.shouldntDrawHolstered = true
				wep:SetNWBool("ZCityPocketHolster", true)
				ply:GiveAmmo(6, wep:GetPrimaryAmmoType(), true)
			end},
		},
		{slot = "nailgun",
			{item = "weapon_nailgun"},
		},
		{slot = "flashbang",
			{item = "weapon_hg_flashbang_tpik"},
		},
		{slot = "claymore",
			{item = "weapon_claymore"},
		},
		{slot = "knuckles",
			{item = "hg_brassknuckles", inventory = true},
		},
		{slot = "sling",
			{item = "hg_sling", inventory = true},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_stalker = {
		{slot = "tranquilizer",
			{item = "weapon_tranquilizer"},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "decoy",
			{item = "weapon_hg_decoynade_tpik"},
		},
		{slot = "deathdecoy",
			{item = "weapon_hg_stalker_decoy"},
		},
		{slot = "hammer",
			{item = "weapon_hammer", setup = function(ply)
				ply:GiveAmmo(4, "Nails", true)
			end},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
	traitor_stalker_soe = {
		{slot = "tranquilizer",
			{item = "weapon_tranquilizer"},
		},
		{slot = "melee",
			{item = "weapon_sogknife"},
		},
		{slot = "radio",
			{item = "weapon_walkie_talkie"},
		},
		{slot = "decoy",
			{item = "weapon_hg_decoynade_tpik"},
		},
		{slot = "deathdecoy",
			{item = "weapon_hg_stalker_decoy"},
		},
		{slot = "hammer",
			{item = "weapon_hammer", setup = function(ply)
				ply:GiveAmmo(4, "Nails", true)
			end},
		},
		{slot = "flashlight",
			{item = "hg_flashlight", inventory = true},
		},
	},
}
MODE.TraitorGear.traitor_hunter_soe = table.Copy(MODE.TraitorGear.traitor_hunter)
table.insert(MODE.TraitorGear.traitor_hunter_soe, 5, {slot = "explosive", {item = "weapon_hg_pipebomb_tpik"}})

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

	local fallback
	for i = 1, #options do
		local opt = options[i]
		if opt.item and not opt.placeholder then
			if item == opt.item then return opt end
			fallback = fallback or opt
		end
	end

	return fallback
end

function MODE.GiveTraitorGear(ply, role)
	local gear = MODE.TraitorGear and MODE.TraitorGear[role]
	if not gear or not SERVER or not IsValid(ply) then return end

	local inv
	for i = 1, #gear do
		local spec = gear[i]
		local opt = MODE.ResolveTraitorGearOption(ply, role, spec.slot)
		local given
		if opt and opt.item then
			if opt.inventory then
				inv = inv or ply:GetNetVar("Inventory", {})
				inv["Weapons"] = inv["Weapons"] or {}
				inv["Weapons"][opt.item] = true
				given = true
			else
				local wep = opt.give and opt.give(ply) or ply:Give(opt.item)
				if IsValid(wep) then
					if opt.attachments and hg.AddAttachmentForce then
						hg.AddAttachmentForce(ply, wep, opt.attachments)
					end
					if opt.ammoMags then
						ply:GiveAmmo(wep:GetMaxClip1() * opt.ammoMags, wep:GetPrimaryAmmoType(), true)
					end
					if opt.setup then opt.setup(ply, wep) end
					given = true
				end
			end
		end
		if not given and spec.fallbackAmmo then
			ply:GiveAmmo(spec.fallbackAmmo[1], spec.fallbackAmmo[2], true)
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

function MODE.GiveJuggernautCrowbar(ply)
	if not IsValid(ply) then return end

	local crowbar = ply:Give("weapon_hg_crowbar")
	if IsValid(crowbar) then
		crowbar.NoHolster = false
		crowbar.DontEquipInstantly = true
		crowbar.HMCDJuggernautCrowbar = true
	end

	timer.Simple(0, function()
		if not IsValid(ply) or not ply:Alive() then return end
		if ply:HasWeapon("weapon_hands_sh") then
			ply:SelectWeapon("weapon_hands_sh")
		end
	end)

	return crowbar
end

MODE.SubRoles = {
	--=\\Traitor
	--==\\
	--; https://youtu.be/zP7ux8WsYYI?si=S-Uw2EAehGR5WD3D
	["traitor_default"] = {
		Name = "Defoko",
		Description = [[Default.
You've prepared for a long time.
You are equipped with a suppressed sidearm, a blade, a garrote, a grenade, a thrown tool, medicine and a concealed suit.]],
		Objective = "You're geared up with items, poisons, explosives and weapons hidden in your pockets. Murder everyone here.",
		SpawnFunction = function(ply)
			if not IsValid(ply) then return end
			MODE.GiveTraitorGear(ply, "traitor_default")
			ply.organism.stamina.max = 220
		end,
	},
	["traitor_default_soe"] = {
		Name = "Defoko",
		Description = [[Default.
You've prepared a long time for this moment.
You are equipped with a suppressed sidearm and extra magazines, a heavier blade, nastier explosives, better medicine, a radio and a concealed suit.]],
		Objective = "You're geared up with items, poisons, explosives and weapons hidden in your pockets. Murder everyone here.",
		SpawnFunction = function(ply)
			if not IsValid(ply) then return end
			MODE.GiveTraitorGear(ply, "traitor_default_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.max = 220
		end,
	},
	--==//
	
	--==\\
	["traitor_infiltrator"] = {
		Name = "Infiltrator",
		Description = [[Can break people's necks from behind.
Can completely disguise as other players if they're in ragdoll.
Has no guns. You bring a blade, a stimulant, smoke and a garrote.
For people who like to play chess.]],
		Objective = "You're an expert in diversion. Be discreet and kill one by one",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_infiltrator")
			ply.organism.stamina.max = 220
		end,
	},
	["traitor_infiltrator_soe"] = {
		Name = "Infiltrator",
		Description = [[Can break people's necks from behind.
Can completely disguise as other players if they're in ragdoll.
Has a less-lethal option with spare ammo, a blade, smoke, a garrote, cuffs, a radio and a stimulant.
For people who like to play chess.]],
		Objective = "You're an expert in diversion. Be discreet and kill one by one",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_infiltrator_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.max = 220
		end,
	},
	--==//
	
	--==\\
	["traitor_thief"] = {
		Name = "Thief",
		Description = [[Can search standing players.
Every item found while searching a player is instantly revealed.
Searches hide your starting gear, including your knife and fiberwire. Only items you pick up during the round are visible.]],
		Objective = "You are the Thief. Pickpocket from the living, traitor items stay hidden when searched, and murder everyone.",
		SpawnFunction = function(ply)
			ply.HMCD_ThiefInitializing = true

			MODE.GiveTraitorGear(ply, "traitor_thief")
			ply.organism.stamina.max = 280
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
Equipped with a walkie-talkie for State of Emergency coordination.]],
		Objective = "You are the Thief. Pickpocket from the living, traitor items stay hidden when searched, and murder everyone.",
		SpawnFunction = function(ply)
			ply.HMCD_ThiefInitializing = true

			MODE.GiveTraitorGear(ply, "traitor_thief_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.max = 280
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
Equipped with a blade and a sling.
For people who like to play checkers.]],
		Objective = "You're an expert in guns and in disarmament. Disarm gunman and use his weapon against others",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_assassin")
			ply.organism.recoilmul = 0.6
			ply.organism.stamina.max = 300
		end,
	},
	["traitor_assassin_soe"] = {
		Name = "Assassin",
		Description = [[Can quickly disarm people from any angle.
Disarms faster from behind.
Disarms faster from front if the victim is in ragdoll.
Equipped with a blade, a garrote, smoke, a stimulant, a radio and a sling.
Proficient in shooting from guns.
Has additional stamina (+ 80 units compared to other traitors).
For people who like to play checkers.]],
		Objective = "You're an expert in guns and in disarmament. Disarm gunman and use his weapon against others",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_assassin_soe")
			ply.organism.recoilmul = 0.4
			ply.organism.stamina.max = 300
		end,
	},
	--==//
	
	--==\\
	["traitor_chemist"] = {
		Name = "Chemist",
		Description = [[Has multiple chemical agents and epipen and knife.
Resistant to a certain degree to all chemical agents mentioned.
Can detect presence and potency of chemical agents in the air.
Carries two Neutralizer doses that purge a traitor teammate's chemicals and grant 45 seconds of chemical resistance.]],
		Objective = "You're a chemist who decided to use his knowledge to hurt others. Poison everything.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_chemist")
			ply.organism.stamina.max = 220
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
			Description = [[Has multiple chemical agents and epipen and knife.
Resistant to a certain degree to all chemical agents mentioned.
Can detect presence and potency of chemical agents in the air.
Carries two Neutralizer doses that purge a traitor teammate's chemicals and grant 45 seconds of chemical resistance.]],
			Objective = "You're a chemist who decided to use his knowledge to hurt others. Poison everything.",
			SpawnFunction = function(ply)
				MODE.GiveTraitorGear(ply, "traitor_chemist_soe")
				ply.organism.stamina.max = 220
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
Armed with a vicious fire axe and brutal backup weapons, you thrive in chaos and panic.
You have massively increased stamina and extra health, allowing you to keep pushing long after others would fall.
The first serious wound you take triggers permanent adrenaline and fentanyl-like pain suppression without overdose risk.
Melee attacks build Rampage, increasing your speed, damage and attack rate. Fury lets attached injured limbs keep functioning.]],
		Objective = "You are a Maniac. Charge into the chaos, survive your first serious wound, and butcher your victims up close.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_maniac")
			ply.organism.stamina.max = 440
			local maniacHealth = math.max(120, math.Round((ply:GetMaxHealth() > 0 and ply:GetMaxHealth() or 100) * 1.2))
			ply:SetMaxHealth(maniacHealth)
			ply:SetHealth(maniacHealth)
		end,
	},
	["traitor_maniac_soe"] = {
		Name = "Maniac",
		Description = [[A blood-crazed butcher who lives for close-range slaughter.
Armed with a vicious fire axe and brutal backup weapons, you thrive in chaos and panic.
You have massively increased stamina and extra health, allowing you to keep pushing long after others would fall.
The first serious wound you take triggers permanent adrenaline and fentanyl-like pain suppression without overdose risk.
Melee attacks build Rampage, increasing your speed, damage and attack rate. Fury lets attached injured limbs keep functioning.]],
		Objective = "You are a Maniac. Charge into the chaos, survive your first serious wound, and butcher your victims up close.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_maniac_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.max = 440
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
Press ALT + E over an unconscious victim's head to stomp their skull.]],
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
Press ALT + E over an unconscious victim's head to stomp their skull.]],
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
Proficient in melee combat and equipped with adrenaline.
For people who enjoy aggressive and high-risk gameplay.]],
		Objective = "You are the Cannibal. Consume fallen victims to restore yourself and grow stronger for each one",
		SpawnFunction = function(ply)
			ply.Ability_CannibalConsumedBodies = nil
			ply.Ability_CannibalBaseStaminaRange = nil
			ply:SetNWInt("HMCD_CannibalStacks", 0)

			MODE.GiveTraitorGear(ply, "traitor_cannibal")

			ply.organism.stamina.range = 240
			ply.organism.stamina.max = 240
		end,
	},
	["traitor_cannibal_soe"] = {
		Name = "Cannibal",
		Description = [[You're an expert in survival and close-quarters combat.
Can consume dead bodies to regain health and blood.
Each consumed body increases your stamina and melee strength for the rest of the round.
Proficient in melee combat and equipped with adrenaline.
For people who enjoy aggressive and high-risk gameplay.]],
		Objective = "You are the Cannibal. Consume fallen victims to restore yourself and grow stronger for each one",
		SpawnFunction = function(ply)
			ply.Ability_CannibalConsumedBodies = nil
			ply.Ability_CannibalBaseStaminaRange = nil
			ply:SetNWInt("HMCD_CannibalStacks", 0)

			MODE.GiveTraitorGear(ply, "traitor_cannibal_soe")

			ply.organism.recoilmul = 1
			ply.organism.stamina.range = 240
			ply.organism.stamina.max = 240
		end,
	},
	["traitor_revenant"] = {
		Name = "Revenant",
		Description = [[Carry three neural chips which can possess suitable dead, disconnected or unconscious innocent bodies.
Hold the special interaction bind over a body to possess it for up to 30 seconds.
Your real body remains behind and completely vulnerable while you control the body.
The body keeps its appearance, wounds, limbs and equipment.]],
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
The body keeps its appearance, wounds, limbs and equipment.]],
		Objective = "You are the Revenant. Use stolen bodies to deceive and support your teammate without losing your own.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_revenant_soe")
			ply.Ability_RevenantCharges = MODE.RevenantCharges or 3
			ply:SetNWInt("HMCD_RevenantCharges", ply.Ability_RevenantCharges)
		end,
	},
	["traitor_hunter"] = {
		Name = "Hunter",
		Description = [[An expert tracker who hunts from a distance.
Can see the footprints of other players. Crouch to see them from further away.
Can sense heartbeats through walls when 3 or fewer innocents are left alive.
Has much quieter footsteps, and coughs up blood quietly when wounded.
Has additional stamina.
Equipped with a scoped crossbow that stays hidden when holstered, a blade, a grappling hook, a door wedge, a poison syringe, a stimulant, a concealed suit, a sling and a flashlight.
For people who like to play hide and seek.]],
		Objective = "You are the Hunter. Track your prey, stay unheard and pick them off one by one.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_hunter")
			ply.organism.noisemul = MODE.HunterNoiseMultiplier
			ply.organism.stamina.range = 220
			ply.organism.stamina.max = 220
			ply.organism.stamina[1] = 220
		end,
	},
	["traitor_hunter_soe"] = {
		Name = "Hunter",
		Description = [[An expert tracker who hunts from a distance.
Can see the footprints of other players. Crouch to see them from further away.
Can sense heartbeats through walls when 3 or fewer innocents are left alive.
Has much quieter footsteps, and coughs up blood quietly when wounded.
Has additional stamina.
Equipped with a scoped crossbow that stays hidden when holstered, a blade, a grappling hook, a door wedge, a pipe bomb, a poison syringe, a stimulant, a concealed suit, a sling and a flashlight.
For people who like to play hide and seek.]],
		Objective = "You are the Hunter. Track your prey, stay unheard and pick them off one by one.",
		SpawnFunction = function(ply)
			MODE.GiveTraitorGear(ply, "traitor_hunter_soe")
			ply.organism.noisemul = MODE.HunterNoiseMultiplier
			ply.organism.stamina.range = 220
			ply.organism.stamina.max = 220
			ply.organism.stamina[1] = 220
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
			ply.organism.stamina.max = 300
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
			ply.organism.stamina.max = 300
		end,
	},
	["traitor_lastmanstanding"] = {
		Name = "Last Man Standing",
		Description = [[Watch a long sightline with your suppressed De Lisle. Set the motion detector behind you and save your flashbang for a quick escape.
You also carry brass knuckles, a sling, a flashlight and a radio.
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
		Description = [[Choose the suppressed De Lisle or the Karabiner 98k. Cover your flank with a claymore and use your flashbang to change positions.
You also carry a nail gun, brass knuckles, a sling, a flashlight and a radio.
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
A limited tranquilizer, hammer and misdirection tools help you isolate prey without giving you a full combat loadout.]],
		Objective = "You are the Stalker. Mark your prey, disappear into cover and strike when they are isolated.",
		SpawnFunction = function(ply)
			ply.HMCDStalkerDeathDecoyUsed = nil
			MODE.GiveTraitorGear(ply, "traitor_stalker")
			ply.organism.stamina.max = 240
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
A limited tranquilizer, hammer and misdirection tools help you isolate prey without giving you a full combat loadout.]],
		Objective = "You are the Stalker. Mark your prey, disappear into cover and strike when they are isolated.",
		SpawnFunction = function(ply)
			ply.HMCDStalkerDeathDecoyUsed = nil
			MODE.GiveTraitorGear(ply, "traitor_stalker_soe")
			ply.organism.recoilmul = 1
			ply.organism.stamina.max = 240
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
			["traitor_hunter"] = true,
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
			["traitor_hunter_soe"] = true,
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
