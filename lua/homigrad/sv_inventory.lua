local blackList = {
    ["weapon_hands_sh"] = true,
    ["weapon_zombclaws"] = true
}

local META = getmetatable("PLAYER")
META.inventory = {
    Weapons = {},
    Ammo = {},
    Armor = {},
    Attachments = {}
}
META.armors = {}

local lootableSearchClasses = {
	["prop_physics"] = true,
	["prop_physics_multiplayer"] = true,
	["prop_dynamic"] = true,
	["func_physbox"] = true,
}

local function isOwnInventoryTarget(ply, ent)
	if not IsValid(ply) or not IsValid(ent) then return false end
	if ent == ply then return true end

	local owner = hg.RagdollOwner(ent)
	return IsValid(owner) and owner == ply
end

local function isHMCDThief(ent)
	return IsValid(ent) and ent.HMCD_IsThief == true
end

local function canThiefSearchLive(ply, ent)
	return isHMCDThief(ply)
		and IsValid(ent)
		and ent:IsPlayer()
		and ent ~= ply
		and ent:Alive()
		and not IsValid(ent.FakeRagdoll)
		and IsValid(ply)
		and ply:Alive()
		and not IsValid(ply.FakeRagdoll)
end

local function canSearchPlayerInventory(ply, ent)
	if IsValid(ent) and ent.organism and ent.organism.godmode then return false end
	if not IsValid(ent) or not ent:IsPlayer() then return true end
	if not IsValid(ent.FakeRagdoll) then return canThiefSearchLive(ply, ent) end
	return true
end

hg.HMCDCanThiefSearchLive = canThiefSearchLive

local function getThiefPickupKeys(tab, key, ...)
	if tab == "Armor" then
		local armor = select(1, ...)
		return tostring(key), armor and tostring(armor) or nil
	end

	if tab == "Attachments" then
		local attachment = select(1, ...)
		return tostring(attachment or key), tostring(key)
	end

	return tostring(key)
end

function hg.MarkThiefPickup(ply, tab, key, ...)
	if not isHMCDThief(ply) or ply.HMCD_ThiefInitializing then return end
	if not tab or key == nil then return end

	local picked = ply.HMCD_ThiefPickupInventory or {}
	if not istable(picked) then picked = {} end

	picked[tab] = picked[tab] or {}
	local key1, key2 = getThiefPickupKeys(tab, key, ...)
	picked[tab][key1] = true
	if key2 then picked[tab][key2] = true end

	ply.HMCD_ThiefPickupInventory = picked
end

local function isThiefPickupVisible(ent, tab, key, ...)
	if not isHMCDThief(ent) then return true end

	local picked = ent.HMCD_ThiefPickupInventory or {}
	if not istable(picked) or not istable(picked[tab]) then return false end

	local key1, key2 = getThiefPickupKeys(tab, key, ...)
	return picked[tab][key1] == true or (key2 and picked[tab][key2] == true) or false
end

local function thiefNowOwnsItem(ply, tab, key, ...)
	if not isHMCDThief(ply) then return false end

	if tab == "Weapons" then
		return ply.inventory and ply.inventory.Weapons and ply.inventory.Weapons[key] ~= nil
	end

	if tab == "Ammo" then
		local ammoName = game.GetAmmoName(tonumber(key) or -1)
		return ammoName and ply:GetAmmoCount(ammoName) > 0
	end

	if tab == "Armor" then
		local armor = select(1, ...)
		return armor and ply.armors and ply.armors[key] == armor
	end

	if tab == "Attachments" then
		local attachment = select(1, ...)
		if not attachment or not ply.inventory or not istable(ply.inventory.Attachments) then return false end

		for _, owned in pairs(ply.inventory.Attachments) do
			if owned == attachment then return true end
		end
	end

	return false
end

local function weaponUsesSling(wepClass, weaponEnt)
	if wepClass == "hg_sling" then return true end

	if isentity(weaponEnt) and IsValid(weaponEnt) and weaponEnt.IsPistolHoldType then
		return not weaponEnt:IsPistolHoldType()
	end

	local weaponData = weapons.Get(wepClass)
	if not weaponData then return false end
	if weaponData.weaponInvCategory == 1 then return true end
	if weaponData.IsPistol or weaponData.HoldType == "pistol" or weaponData.HoldType == "revolver" then return false end

	return false
end

local function isSlingProtectedLoot(ent, tab, key)
	if tab ~= "Weapons" or not IsValid(ent) then return false end
	if not ent:IsPlayer() or IsValid(ent.FakeRagdoll) then return false end

	local inv = ent.inventory or ent:GetNetVar("Inventory", {})
	local weaponsInv = istable(inv) and inv.Weapons
	if not istable(weaponsInv) or not weaponsInv["hg_sling"] then return false end

	return weaponUsesSling(key, weaponsInv[key])
end

local function resolveLootEntityFromTrace(ply, trace)
	if not trace then return nil end

	local tracedEnt = trace.Entity
	if IsValid(tracedEnt) and (tracedEnt.IsSeveredPart or tracedEnt:GetNWBool("IsSeveredPart", false)) then return nil end
	local tracedOwner = hg.RagdollOwner(tracedEnt)
	local ent = IsValid(tracedOwner) and tracedOwner or tracedEnt
	if isOwnInventoryTarget(ply, tracedEnt) or ent == ply then ent = nil end

	local function getBodyTarget(candidate)
		if not IsValid(candidate) or not candidate:IsRagdoll() then return nil end
		if candidate.IsSeveredPart or candidate:GetNWBool("IsSeveredPart", false) then return nil end
		if isOwnInventoryTarget(ply, candidate) then return nil end

		local owner = hg.RagdollOwner(candidate)
		if IsValid(owner) then return owner end
		if candidate:GetNetVar("Inventory") ~= nil then return candidate end
	end

	local directBody = getBodyTarget(tracedEnt)
	if IsValid(directBody) then return directBody end

	local hitPos = trace.HitPos
	if not isvector(hitPos) then return ent end

	local startPos = isvector(trace.StartPos) and trace.StartPos or ply:EyePos()
	local aimDelta = hitPos - startPos
	local aimLength = aimDelta:Length()
	local aimDir = aimLength > 0 and aimDelta / aimLength or ply:GetAimVector()
	aimLength = math.max(aimLength, 1)
	local bestBody, bestBodyScore
	local bestContainer, bestContainerScore

	local function getCrosshairScore(candidate)
		local center = candidate:WorldSpaceCenter()
		local along = math.Clamp((center - startPos):Dot(aimDir), 0, aimLength)
		local rayPoint = startPos + aimDir * along
		local nearest = candidate.NearestPoint and candidate:NearestPoint(rayPoint) or center

		along = math.Clamp((nearest - startPos):Dot(aimDir), 0, aimLength)
		rayPoint = startPos + aimDir * along
		nearest = candidate.NearestPoint and candidate:NearestPoint(rayPoint) or center

		local missSqr = nearest:DistToSqr(rayPoint)
		return missSqr + along * 0.05, missSqr
	end

	for _, candidate in ipairs(ents.FindInSphere(hitPos, 40)) do
		if not IsValid(candidate) then continue end

		local bodyTarget = getBodyTarget(candidate)
		if IsValid(bodyTarget) then
			local score, missSqr = getCrosshairScore(candidate)
			if missSqr <= 18 * 18 and (not bestBodyScore or score < bestBodyScore) then
				bestBody = bodyTarget
				bestBodyScore = score
			end
			continue
		end

		if not hg.GetLootBoxData then continue end
		if not lootableSearchClasses[candidate:GetClass()] then continue end
		if not hg.GetLootBoxData(candidate) then continue end

		local score, missSqr = getCrosshairScore(candidate)
		if missSqr <= 12 * 12 and (not bestContainerScore or score < bestContainerScore) then
			bestContainer = candidate
			bestContainerScore = score
		end
	end

	if IsValid(bestBody) then return bestBody end
	if IsValid(ent) and ent:GetNetVar("Inventory") ~= nil then return ent end

	if IsValid(ent) and hg.GetLootBoxData and hg.GetLootBoxData(ent) then
		return ent
	end

	return bestContainer or ent
end

function hg.CreateInv(ply)
    ply.inventory = {}
    local inv = ply.inventory
    inv.Weapons = {}
    for i, wep in ipairs(ply:GetWeapons()) do
        if blackList[wep:GetClass()] then continue end
        inv.Weapons[wep:GetClass()] = wep--wep.GetInfo and wep:GetInfo() or true
    end

    inv.Ammo = ply:GetAmmo()
    inv.Armor = {}
    inv.Attachments = {}
    ply:SetNetVar("Inventory", inv)
end

function hg.RenewInv(ply, isDead, deathRagdoll)
    ply.inventory = ply.inventory or {}
    local inv = ply.inventory
    inv.Weapons = inv.Weapons or {}

    local sling = inv.Weapons["hg_sling"] --I wish I could automate all this
    local kastet = inv.Weapons["hg_brassknuckles"]
    local flashlight = inv.Weapons["hg_flashlight"]

    inv.Weapons = {}

    for i, wep in pairs(ply:GetWeapons()) do
        if blackList[wep:GetClass()] then continue end
        if not isDead then
            inv.Weapons[wep:GetClass()] = wep--wep.GetInfo and wep:GetInfo() or true
        else
            ply.nohook = true
            ply:DropWeapon(wep)

            wep:SetNoDraw(true)
            wep:DrawShadow(false)
            wep:AddSolidFlags(FSOLID_NOT_SOLID)

            local rag = IsValid(deathRagdoll) and deathRagdoll or ply:GetNWEntity("RagdollDeath")

            if IsValid(rag) then
                wep:SetPos(rag:GetPos() + vector_up * - 10000)
                wep:SetParent(rag, 0)
            else
                wep:SetParent(NULL)
                wep:SetPos(ply:GetPos() + vector_up * -10000)
            end

            inv.Weapons[wep:GetClass()] = wep
        end
    end

    inv.Weapons["hg_sling"] = sling
    inv.Weapons["hg_brassknuckles"] = kastet
    inv.Weapons["hg_flashlight"] = flashlight
    inv.Ammo = ply:GetAmmo()
    inv.Armor = inv.Armor or {}
    inv.Attachments = inv.Attachments or {}
    ply:SetNetVar("Inventory", inv)
end

hook.Add("Player Spawn", "homigrad-inventory", function(ply)
    hg.CreateInv(ply)
    ply.armors = {}
    ply.armors_health = {}
    ply:SyncArmor()
end)

hook.Add("WeaponEquip", "homigrad-inventory", function(wep, ply)
    wep.hgForcedDrop = nil
    local inv = ply.inventory or {}
    if blackList[wep:GetClass()] then return end

    wep:SetNoDraw(false)

    inv.Weapons = inv.Weapons or {}
    inv.Weapons[wep:GetClass()] = wep
    hg.MarkThiefPickup(ply, "Weapons", wep:GetClass())
    
    if wep.sling then
        wep.sling = nil
        if not inv["Weapons"]["hg_sling"] then
            inv["Weapons"]["hg_sling"] = true
            ply:ChatPrint("You took the sling the weapon was attached to.")
        else
            local sling = ents.Create("hg_sling")
            sling:SetPos(ply:EyePos())
            sling:SetVelocity(ply:GetAimVector() * 5)
            sling:Spawn()
            ply:ChatPrint("You deattached the sling the weapon was connected to.")
        end
    end

    ply:SetNetVar("Inventory", inv)
end)

hook.Add("PlayerDroppedWeapon", "homigrad-inventory", function(ply, wep)
    local inv = ply.inventory or {}
    if ply:IsNPC() then return end
    if blackList[wep:GetClass()] then return end
    if not inv.Weapons or not inv.Weapons[wep:GetClass()] then return end
    if ply.nohook then ply.nohook = nil return end
    inv.Weapons[wep:GetClass()] = nil
    ply:SetNetVar("Inventory", inv)
end)

hook.Add("PlayerAmmoChanged", "homigrad-inventory", function(ply,ammoID,oldcount,newcount)
    if not ply.inventory then return end
    ply.inventory.Ammo = ply:GetAmmo()
    if newcount > oldcount then
        hg.MarkThiefPickup(ply, "Ammo", ammoID)
    end
    ply:SetNetVar("Inventory", ply.inventory)

    if game.GetAmmoName(ammoID) == "Grenade" then

        local wep = ply:Give("weapon_hg_hl2nade_tpik")
        wep.DontEquipInstantly = true
        wep.count = newcount-oldcount
        ply:SetAmmo(0,ammoID)

        timer.Simple(0.1,function()
            wep.DontEquipInstantly = nil
        end)
    end
end)

local function dropHull(wep, ply, rag)
    local mins, maxs = wep:WorldSpaceAABB()
    local origin = wep:GetPos()
    return {
        mins = mins - origin, maxs = maxs - origin,
        filter = {ply, wep, rag}, mask = MASK_SOLID, collisiongroup = COLLISION_GROUP_WEAPON
    }
end

local function fitsAt(hull, pos)
    hull.start, hull.endpos = pos, pos
    local tr = util.TraceHull(hull)
    return not tr.StartSolid and not tr.Hit
end

local function settleWeapon(wep, pos)
    wep:SetPos(pos)
    local phys = wep:GetPhysicsObject()
    if not IsValid(phys) then return end
    phys:SetVelocity(vector_origin)
    phys:AddAngleVelocity(-phys:GetAngleVelocity())
    phys:Wake()
end

local function placeLooseWeapon(wep, ply, drop)
    local center, original = drop.center, wep:GetAngles()
    for turn = 0, 1 do
        local ang = Angle(0, drop.yaw + turn * 90, 0)
        wep:SetAngles(ang)
        local hull = dropHull(wep, ply, drop.rag)
        local offset = (hull.mins + hull.maxs) * 0.5
        local lift = vector_up * (math.max(0, offset.z - hull.mins.z) + 4)
        local side = ang:Right() * 18
        for _, delta in ipairs({side + lift, lift, lift - side, vector_origin}) do
            local target = center + delta
            if fitsAt(hull, target - offset) and not util.TraceLine({
                start = center, endpos = target, filter = hull.filter, mask = MASK_SOLID
            }).Hit then
                settleWeapon(wep, target - offset)
                return target
            end
        end
    end
    wep:SetAngles(original)
end

local function releaseWeapon(ply, wep)
    local rag = ply.FakeRagdoll
    if not IsValid(rag) and not ply:Alive() then rag = ply:GetNWEntity("RagdollDeath") end
    local root = IsValid(rag) and rag:GetPhysicsObject()
    local drop = {
        rag = IsValid(rag) and rag or nil, yaw = ply:EyeAngles().y,
        center = IsValid(root) and root:GetPos() or ply:WorldSpaceCenter()
    }
    if wep.RemoveFake then wep:RemoveFake() end
    ply:DropWeapon(wep, nil, vector_origin)
    if not IsValid(wep) or IsValid(wep:GetOwner()) or IsValid(wep:GetParent()) then return end
    wep.hgForcedDrop = drop
    drop.start = placeLooseWeapon(wep, ply, drop)
    return drop
end

local function checkForcedDrop(ply, wep, drop)
    if not IsValid(wep) or wep.hgForcedDrop ~= drop then return false end
    wep.hgForcedDrop = nil
    if not IsValid(ply) or IsValid(wep:GetOwner()) or IsValid(wep:GetParent()) then return false end
    if wep:GetNoDraw() or wep:IsPlayerHolding() or wep.sling then return false end

    if not drop.start or util.TraceLine({
        start = drop.start, endpos = wep:WorldSpaceCenter(), mask = MASK_SOLID_BRUSHONLY
    }).Hit then
        placeLooseWeapon(wep, ply, drop)
    end
    return true
end

function hg.DisarmWeapon(ply, wep)
    if not ply:IsPlayer() or not IsValid(wep) or wep.NoDrop or ply:GetNWFloat("willsuicide", 0) > 0 then return end
    timer.Simple(0, function()
        if not IsValid(ply) or not ply:Alive() or not IsValid(wep) then return end
        if ply:GetActiveWeapon() ~= wep or wep:GetOwner() ~= ply then return end
        local drop = releaseWeapon(ply, wep)
        if not drop then return end
        wep.init = true
        ply:SetActiveWeapon(ply:GetWeapon("weapon_hands_sh"))
        timer.Simple(0.1, function() checkForcedDrop(ply, wep, drop) end)
    end)
end

hook.Add("PlayerDropWeapon", "homigrad-inventory", function(ply)
    local wep = ply:GetActiveWeapon()
    if not IsValid(wep) or wep.NoDrop then return end
    local drop = releaseWeapon(ply, wep)
    if not drop then return end
    ply.inventory.Weapons[wep:GetClass()] = nil
    ply:SetNetVar("Inventory", ply.inventory)
    ply:SetActiveWeapon(NULL)

    timer.Simple(0.1,function()
        if not checkForcedDrop(ply, wep, drop) then return end
        local ent = IsValid(ply:GetNWEntity("RagdollDeath")) and ply:GetNWEntity("RagdollDeath") or ply.FakeRagdoll
        if not IsValid(ent) then return end
        local bon = ent:LookupBone("ValveBiped.Bip01_R_Hand")
        local physbone = bon and ent:TranslateBoneToPhysBone(bon)
        local hand = physbone and physbone >= 0 and ent:GetPhysicsObjectNum(physbone)
        local cons
        if IsValid(hand) then
            local pos, ang = LocalToWorld(wep.WorldPos and wep.WorldPos + Vector(3.5,0,0) or vector_origin,wep.WorldAng or angle_zero,hand:GetPos(),hand:GetAngles())
            ang:RotateAroundAxis(ang:Forward(),180)
            local oldAng = wep:GetAngles()
            wep:SetAngles(ang)
            local hull = dropHull(wep, ply, ent)
            if fitsAt(hull, pos) then
                settleWeapon(wep, pos)
                cons = constraint.Weld(wep, ent, 0, physbone, 600, true, false)
            else
                wep:SetAngles(oldAng)
            end
        end
        hg.SafeSetCollisionGroup(wep, COLLISION_GROUP_WEAPON)
        hg.SafeCollisionRulesChanged(wep)

        if IsValid(cons) then
            ent.weldHuy = cons
            cons:CallOnRemove("weaponNoCollide", function()
                timer.Simple(0, function()
                    if IsValid(wep) and IsValid(ent) and not IsValid(wep:GetOwner()) then
                        constraint.NoCollide(wep, ent, 0, 0)
                    end
                end)
            end)
            if math.random(1,10) <= 2 then
                timer.Simple(4, function()
                    if IsValid(cons) then cons:Remove() end
                end)
            end
        end

        local enta = ply:Alive() and (ply.organism and !ply.organism.otrub) and ply or ent
        local inv = enta:GetNetVar("Inventory",{})
        if not inv["Weapons"] then return end
        if inv["Weapons"]["hg_sling"] and weaponUsesSling(wep:GetClass(), wep) then
            local spine = ent:LookupBone("ValveBiped.Bip01_Spine2")
            local physbonetorso = spine and ent:TranslateBoneToPhysBone(spine)
            if not physbonetorso or physbonetorso < 0 then return end
            local rope = constraint.Rope(wep,ent,0,physbonetorso,vector_origin,vector_origin,10,5,0,0,"null",true,color_white)
            if not IsValid(rope) then return end
            wep.sling = true
            ent.rope_attach = wep
            inv["Weapons"]["hg_sling"] = nil
            enta:SetNetVar("Inventory",inv)
        end
    end)
end)

hook.Add("PlayerLoadout", "giveHands", function(ply)
    ply:Give("weapon_hands_sh")
    return true
end)

hook.Add("DoPlayerDeath", "homigrad-inventory", function(ply)
    hook.Run("PlayerDropWeapon", ply)
end)

function hg.TransferItems(ply,ragdoll)
	if IsValid(ragdoll) then
		local inv = ply:GetNetVar("Inventory",{})
		--if inv["Weapons"] then
		--	for wep,tbl in pairs(inv["Weapons"]) do
		--		local weapon = weapons.Get(wep)
		--		if weapon and weapon.holsteredBone and not weapon.shouldntDrawHolstered then
		--			tbl[3] = true
		--		end
		--	end
		--end
		ragdoll.inventory = inv
		ragdoll:SetNetVar("Inventory",ragdoll.inventory)
		ragdoll.HMCD_IsThief = ply.HMCD_IsThief == true
		ragdoll.HMCD_ThiefPickupInventory = table.Copy(ply.HMCD_ThiefPickupInventory or {})
		-- ragdoll:SetNetVar("zb_Scrappers_RaidMoney",ply:GetNetVar("zb_Scrappers_RaidMoney"))

		hg.CreateInv(ply)
		ply:SetNetVar("Inventory",{})
		ply.inventory = ply:GetNetVar("Inventory",{})

        hook.Run("ItemsTransfered",ply,ragdoll)

		ragdoll:SetNetVar("Armor",ply.armors)
		ragdoll.armors = ragdoll:GetNetVar("Armor",{})
		ragdoll:SetNetVar("HideArmorRender", ply:GetNetVar("HideArmorRender", false))
		
		ply:SetNetVar("Armor",{})
		ply.armors = ply:GetNetVar("Armor",{})
		
		hg.SyncWeapons()
	end
end

hook.Add("PostPlayerDeath", "homigrad-inventory", function(ply)
    local ragdoll = ply:GetNWEntity("RagdollDeath")
    hg.RenewInv(ply, true, ragdoll)
    hg.TransferItems(ply, ragdoll)
    ply:SetNetVar("Inventory", ply.inventory)
    if IsValid(ragdoll) then ragdoll:SetNetVar("Inventory", ragdoll.inventory) end

    --ply:StripWeapons() -- WTF
    ply:SetNetVar("Armor",{})
    ply:SetNetVar("Inventory",{})
    ply:RemoveAllAmmo()
end)

local functions = {
    ["Weapons"] = function(ply, ent, wep)
        if (ent:IsPlayer() and IsValid(ent:GetActiveWeapon()) and ent:GetActiveWeapon():GetClass() == wep) then return end
        if (not ent.inventory.Weapons[wep]) then return end
        if ent:IsPlayer() and isSlingProtectedLoot(ent, "Weapons", wep) then return end

        --local weapon = weapons.Get(wep)
        --if not weapon then return end
        
        local weapon
        local weaponIsEnt = (not isbool(ent.inventory.Weapons[wep]) )and IsValid(ent.inventory.Weapons[wep]) and ent.inventory.Weapons[wep]:IsWeapon()
        --print(weaponIsEnt)
        if not weaponIsEnt then
            weapon = ents.Create(wep)
            weapon.IsSpawned = true
            weapon.init = true
            --weapon.init = true--<^aren't these the same thing?
            weapon:Spawn()
            weapon:SetPos(ent:GetPos())
            weapon:SetAngles(ent:GetAngles())
            
            local tbl = ent.inventory.Weapons[wep]
            if weapon.SetInfo then weapon:SetInfo(tbl) end
        else
            weapon = ent.inventory.Weapons[wep]

            weapon:SetParent( NULL )
            weapon:SetPos(hg.eyeTrace(ply, 60).HitPos)
            weapon:SetAngles( ent:GetAngles() )
            weapon:SetNoDraw( false )
            weapon:DrawShadow( true )
            weapon:RemoveSolidFlags(FSOLID_NOT_SOLID)
            --

            --local tbl = ent.inventory.Weapons[wep]
            --if weapon.SetInfo then weapon:SetInfo(tbl) end
        end

        weapon.DontEquipInstantly = true
        ent.inventory.Weapons[wep] = nil

        if ent:IsPlayer() then
            if weaponIsEnt then
                ent:DropWeapon(weapon)
                weapon:SetPos(hg.eyeTrace(ply, 60).HitPos)
            else
                ent:StripWeapon(wep)
            end
        end

        ply:DropObject()

        if not weapon:IsWeapon() then weapon:Use(ply) return end
        
        weapon.IsSpawned = false
        weapon.init = false

        local active = ply:GetActiveWeapon()
        local loose = !ply.organism.allowholster and !ply:HasWeapon(wep) and (weapon.NoHolster or weapon.weaponInvCategory == 1 and !weapon.bigNoDrop and !weapon.sling and zb.CROUND == "hmcd" and GetConVar("hg_slings"):GetBool() and !ply.inventory.Weapons["hg_sling"])
        if loose and (not active.GetCarrying or IsValid(ply.ZCSearch.loose)) or not hook.Run("PlayerCanPickupWeapon",ply,weapon) then
            weapon.IsSpawned = true weapon.init = true 
            weapon:SetPos(ply:EyePos())
            weapon:PhysWake()
            return
        end
        
        ply:PickupWeapon(weapon)
        if IsValid(active) and active:GetOwner() ~= ply then ply:SelectWeapon("weapon_hands_sh") end

        if loose then ply.ZCSearch.loose = weapon end
    end,
    ["Ammo"] = function(ply, ent, ammo, amt)
        local amt2 = ent.inventory.Ammo[tonumber(ammo)]
        if not amt2 or amt != amt2 then return end

        ply:GiveAmmo(amt2, game.GetAmmoName(ammo), true)
        --ent.inventory.Ammo[tonumber(ammo)] = nil
        if ent:IsPlayer() then
            ent:SetAmmo(0, game.GetAmmoName(ammo))
        else
            ent.inventory.Ammo[tonumber(ammo)] = nil
        end
    end,
    ["Armor"] = function(ply, ent, placement, armor)
        if hg.armor[placement][armor].nodrop then return end
        if (not ent.armors[placement]) or (ent.armors[placement] ~= armor) or ply.armors[placement] then return end
        if !hg.AddArmor(ply, armor) then return end
        ent.armors[placement] = nil

        if placement == "face" and ent:GetNetVar("zableval_masku", false) and armor != "nightvision1" then
            ply:SetNetVar("zableval_masku", true)
            ent:SetNetVar("zableval_masku", false)
        end

        hook.Run("ItemTransfer",ply, ent, placement, armor)
    end,
    ["Attachments"] = function(ply, ent, att)
        att = tonumber(att)
        if not ent.inventory.Attachments[att] then return end
        ply.inventory.Attachments[#ply.inventory.Attachments + 1] = ent.inventory.Attachments[att]
        ent.inventory.Attachments[att] = nil
    end,
    -- ["Money"] = function(ply, ent)
    --     local money = ent:GetNetVar("zb_Scrappers_RaidMoney", 0)
    --     ply:SetNetVar("zb_Scrappers_RaidMoney", ply:GetNetVar("zb_Scrappers_RaidMoney", 0) + money)
    --     ent:SetNetVar("zb_Scrappers_RaidMoney", 0)
    -- end,
}

util.AddNetworkString("ply_take_item")
net.Receive("ply_take_item", function(len, ply)
    if (ply.cooldown_takeitem or 0) > CurTime() then return end
    ply.cooldown_takeitem = CurTime() + 0.5

    local tblIndex = net.ReadString()
    local thing = net.ReadString()
    local tbl = net.ReadTable()
	local ent = net.ReadEntity()

	if !IsValid(ent) or !ply.ZCSearch or ply.ZCSearch.ent != ent or !ply:Alive() or ply.organism.otrub then return end
	if ent.IsSeveredPart or ent:GetNWBool("IsSeveredPart", false) then return end
	local ragdollOwner = hg.RagdollOwner(ent)
	if IsValid(ragdollOwner) then ent = ragdollOwner end
	if isOwnInventoryTarget(ply, ent) then return end
    if not canSearchPlayerInventory(ply, ent) then return end
    if not isThiefPickupVisible(ent, tblIndex, thing, unpack(tbl)) then return end
    if isSlingProtectedLoot(ent, tblIndex, thing) then return end

    if ent:GetPos():Distance(ply:GetPos()) > 125 then return end
    local func = functions[tblIndex]
    if func then func(ply, ent, thing, unpack(tbl)) end
    if thiefNowOwnsItem(ply, tblIndex, thing, unpack(tbl)) then
        hg.MarkThiefPickup(ply, tblIndex, thing, unpack(tbl))
    end
    ply:SetNetVar("Inventory", ply.inventory)
    ent:SetNetVar("Inventory", ent.inventory)
    ply:SyncArmor()
    ent:SyncArmor()
end)

util.AddNetworkString("should_open_inv")
local playerMeta = FindMetaTable("Player")
function playerMeta:OpenInventory(ent)
	if not IsValid(ent) then return end
	if ent.IsSeveredPart or ent:GetNWBool("IsSeveredPart", false) then return end
	if isOwnInventoryTarget(self, ent) then return end
    if not canSearchPlayerInventory(self, ent) then return end
    hook.Run("ZB_InventoryOpened",self,ent)
    if ent:IsPlayer() then hg.RenewInv(ent) end
    if self:IsPlayer() then hg.RenewInv(self) end
    self.cooldown_takeitem = CurTime() + 0.5
    local isThief = isHMCDThief(ent)
    ent:SendNetVar("Inventory")
    ent:SendNetVar("Armor")
    net.Start("should_open_inv")
    net.WriteEntity(ent)
    net.WriteBool(isThief)
    if isThief then net.WriteTable(ent.HMCD_ThiefPickupInventory or {}) end
    net.WriteBool(ent:IsPlayer() and not IsValid(ent.FakeRagdoll))
    net.Send(self)
end

function playerMeta:GetLookTrace()
    if not IsValid(self) or not self:Alive() then return end
    local tr = {}
    local ent = IsValid(self.FakeRagdoll) and self.FakeRagdoll or self
    local att = ent:GetAttachment(ent:LookupAttachment("eyes"))
    if not att then return false end
    tr.start = att.Pos
    tr.endpos = att.Pos + self:EyeAngles():Forward() * 80
    tr.filter = ent
    return util.TraceLine(tr)
end

local function isCrate(ent)
	return lootableSearchClasses[ent:GetClass()] and hg.GetLootBoxData and hg.GetLootBoxData(ent)
end

local function getHeld(ply)
	local wep, rag = ply:GetActiveWeapon(), ply.FakeRagdoll
	local left, right = wep.GetCarrying and wep:GetCarrying(), ply:GetNetVar("carryent2")
	if IsValid(rag) then
		left = IsValid(rag.ConsLH) and rag.ConsLH.Ent2
		right = IsValid(rag.ConsRH) and rag.ConsRH.Ent2
	end

	if IsValid(left) and not left.IsSeveredPart and (left:IsRagdoll() or isCrate(left)) then return left end
	if IsValid(right) and not right.IsSeveredPart and (right:IsRagdoll() or isCrate(right)) then return right end
end

util.AddNetworkString("zc_search_end")

local function endSearch(ply)
	local search = ply.ZCSearch
	if not search then return end

	ply.ZCSearch = nil
	timer.Remove("ZCSearch" .. ply:EntIndex())

	local wep = ply:GetActiveWeapon()
	if search.offhand then
		if ply:GetNetVar("carryent2") == search.held then hg.SetCarryEnt2(ply) end
	elseif wep.GetCarrying and wep:GetCarrying() == search.held and not ply:KeyDown(IN_ATTACK2) then
		wep:SetCarrying()
	end

	local loose = search.loose
	if IsValid(loose) and loose:GetOwner() == ply and wep.GetCarrying and ply:Alive() and not IsValid(ply.FakeRagdoll) then
		ply.thinkdropwep = CurTime() + 0.5
		ply:SelectWeapon(loose:GetClass())
	end
end

net.Receive("zc_search_end", function(_, ply) endSearch(ply) end)

local function trySearchLoot(ply, cratesOnly)
	if not IsValid(ply) or not ply:Alive() or ply.ZCSearch then return false end
	if ply:KeyDown(IN_USE) and ply:KeyDown(IN_ATTACK2) and ply:KeyDown(IN_ATTACK) and not IsValid(ply.FakeRagdoll) then return false end
	local held, wep = getHeld(ply), ply:GetActiveWeapon()
	local ent, trace, offhand = held
	if ent and not (cratesOnly and ent:IsRagdoll()) then
		local owner = hg.RagdollOwner(ent)
		ent = IsValid(owner) and owner or ent
		if held:IsRagdoll() and isHMCDThief(ply) then held = nil end
	else
		held = nil
		trace = hg.eyeTrace(ply, 60)
		if not trace then return false end
		ent = trace.Entity
		if not cratesOnly then ent = resolveLootEntityFromTrace(ply, trace) end
		if not IsValid(ent) then return false end

		local body = ent:IsPlayer() and ent.FakeRagdoll or ent
		local crate = isCrate(ent)
		if cratesOnly and not crate then return false end

		if crate and IsValid(ent:GetPhysicsObject()) or not crate and IsValid(body) and body:IsRagdoll() and not body.ZCWheelchairOccupant and not isHMCDThief(ply) then
			if cratesOnly and not wep.GetCarrying then return false end
			if cratesOnly or wep.GetCarrying or IsValid(ply.FakeRagdoll) or ply.organism.larmamputated or heldents[body:EntIndex()] then
				ply:Notify(crate and "I need to grab it first." or "I need to grab the body first.", 3, "grabtosearch", 0)
				return false
			end
			held, offhand = body, true
		end
	end
	local _ply, _ent, canloot = hook.Run("ZB_CanLootInventory", ply, ent)
	if canloot == false or not IsValid(ent) or isOwnInventoryTarget(ply, ent)
		or not canSearchPlayerInventory(ply, ent) then return false end
	if (ply.ZCNextLootSearch or 0) > CurTime() then
		return ent:GetNetVar("Inventory") ~= nil
	end

	hook.Run("ZB_InventoryChecked", ply, ent)
	if not IsValid(ent) or not ent:GetNetVar("Inventory") then return false end
	ply.ZCNextLootSearch = CurTime() + 0.3

	if offhand then
		local bone, best = trace.PhysicsBone, math.huge
		if trace.Entity ~= held then
			for i = 0, held:GetPhysicsObjectCount() - 1 do
				local phys = held:GetPhysicsObjectNum(i)
				local dist = IsValid(phys) and phys:GetPos():DistToSqr(trace.HitPos) or math.huge
				if dist < best then bone, best = i, dist end
			end
		end

		local phys = held:GetPhysicsObjectNum(bone)
		if not IsValid(phys) then return false end

		local pos = trace.Entity == held and trace.HitPos or phys:GetPos()
		local offset = pos - trace.StartPos
		if IsValid(ply:GetNetVar("carryent2")) then hg.SetCarryEnt2(ply) end
		hg.SetCarryEnt2(ply, held, held:TranslatePhysBoneToBone(bone), phys:GetMass(), held:IsRagdoll() and WorldToLocal(pos, angle_zero, phys:GetPos(), phys:GetAngles()) or held:WorldToLocal(pos), trace.StartPos + offset * math.min(45 / offset:Length(), 1))
	end

	ply.ZCSearch = {ent = ent, held = held, offhand = offhand}
	ply:OpenInventory(ent)

	local name, fake = "ZCSearch" .. ply:EntIndex(), IsValid(ply.FakeRagdoll)
	timer.Create(name, 0.1, 0, function()
		if not IsValid(ply) then timer.Remove(name) return end

		local active = ply:GetActiveWeapon()
		if active.GetCarrying or not IsValid(wep) or wep:GetOwner() ~= ply then wep = active end
		if IsValid(ent) and ply:Alive() and not ply.organism.otrub and IsValid(ply.FakeRagdoll) == fake and ent:GetPos():DistToSqr(ply:GetPos()) <= 15625
			and (not held or getHeld(ply) == held and active == wep) then return end

		endSearch(ply)
		net.Start("zc_search_end")
		net.Send(ply)
	end)
	return true
end

concommand.Add("zc_search_loot", function(ply)
	timer.Simple(0.1, function() trySearchLoot(ply) end)
end)

concommand.Add("zc_ragdoll_use", function(ply)
	if not IsValid(ply) or not ply:Alive() or ply:InVehicle() or not IsValid(ply.FakeRagdoll) or (ply.ZCNextRagdollUse or 0) > CurTime() then return end
	local org = ply.organism
	if not org.canmove or org.otrub or org.larmamputated and org.rarmamputated then return end
	ply.ZCNextRagdollUse = CurTime() + 0.3

	local ent
	if not getHeld(ply) then
		local start, aim, filter = hg.eye(ply, 80, nil, nil, nil, true)
		if not start then return end

		local trace = util.TraceLine({start = start, endpos = start + aim, filter = filter})
		ent = trace.Entity

		if not IsValid(ent) then
			local best = math.huge
			for _, item in ipairs(ents.FindInSphere(trace.HitPos, 16)) do
				if not item.IsZPickup and (not item:IsWeapon() or IsValid(item:GetOwner())) or item:GetNoDraw() then continue end

				local offset = item:WorldSpaceCenter() - trace.HitPos
				if offset:Dot(trace.HitNormal) < -4 or offset:LengthSqr() >= best then continue end

				best = offset:LengthSqr()
				ent = item
			end
		end
	end

	if not IsValid(ent) or ent:IsPlayer() or ent:IsRagdoll() or ent:GetNetVar("Inventory") or isCrate(ent) then
		trySearchLoot(ply)
		return
	end

	if ent:IsVehicle() or ent.IsGlideVehicle or not hook.Run("PlayerUse", ply, ent) then return end

	if ent:IsWeapon() then
		ply.force_pickup = true
		if hook.Run("PlayerCanPickupWeapon", ply, ent) then ply:PickupWeapon(ent) end
		ply.force_pickup = nil
	else
		ent:Use(ply)
	end
end)

hook.Add("KeyPress", "ZC_UseOpensCrates", function(ply, key)
	if key == IN_USE and not ply:KeyDown(IN_WALK) and not ply:InVehicle() and not IsValid(ply.FakeRagdoll) then trySearchLoot(ply, true) end
end)

hook.Add("AllowPlayerPickup", "ZC_UseOpensCrates", function(ply, ent)
	if hg.GetLootBoxData and hg.GetLootBoxData(ent) then return false end
end)

-- Prop inventory example
--[[
	local pos = Entity(1):GetEyeTrace().HitPos
	local ent = ents.Create("prop_physics")
	ent:SetModel("models/props_interiors/Furniture_Desk01a.mdl")
	ent:SetPos(pos)
	ent:Spawn()
	ent.inventory = {}
	local wep = "weapon_ar15"
	local weapon = weapons.Get(wep)
	ent.inventory.Weapons = {[wep] = {30,hg.ClearAttachments(wep)}}
	hg.SetAttachment(ent.inventory.Weapons[wep][2],"supressor2",wep)
	ent:SetNetVar("Inventory",ent.inventory)
]]
