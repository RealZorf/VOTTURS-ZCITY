local PLAYER = FindMetaTable("Player")
if not HookGetRagdollEntity then HookGetRagdollEntity = PLAYER.GetRagdollEntity end
function PLAYER:GetRagdollEntity()
	local ent = self:GetNWEntity("RagdollDeath")
	return IsValid(ent) and ent or HookGetRagdollEntity(self)
end

function PLAYER:CreateRagdoll()
	return false
end

local hook_Run = hook.Run
hook.Add("OnEntityCreated", "bull_add", function(npc)
	timer.Simple(0, function()
		if IsValid(npc) then
			if npc:IsNPC() or string.Explode( "_" , npc:GetClass() ) == "terminator" then
				for i, ent in pairs(ents.FindByClass("npc_bullseye")) do
					if IsValid(ent) and IsValid(ent.ply) then npc:AddEntityRelationship(ent, npc:Disposition(ent.ply)) end
				end
			end
		end
	end)
end)
local vecZero = Vector(0,0,0)

--[[

ValveBiped.Bip01_Pelvis 12.775918006897
ValveBiped.Bip01_Spine2 24.36336517334
ValveBiped.Bip01_R_UpperArm     3.4941370487213
ValveBiped.Bip01_L_UpperArm     3.441034078598
ValveBiped.Bip01_L_Forearm      1.7655730247498
ValveBiped.Bip01_L_Hand 1.0779889822006
ValveBiped.Bip01_R_Forearm      1.7567429542542
ValveBiped.Bip01_R_Hand 1.0214320421219
ValveBiped.Bip01_R_Thigh        10.212161064148
ValveBiped.Bip01_R_Calf 4.9580898284912
ValveBiped.Bip01_Head1  5.169750213623
ValveBiped.Bip01_L_Thigh        10.213202476501
ValveBiped.Bip01_L_Calf 4.9809679985046
ValveBiped.Bip01_L_Foot 2.3848159313202
ValveBiped.Bip01_R_Foot 2.3848159313202

12.775918006897 0
24.36336517334  3
3.4941370487213 9
3.441034078598  14
1.7655730247498 15
1.0779889822006 16
1.7567429542542 10
1.0214320421219 11
10.212161064148 18
4.9580898284912 19
5.169750213623  6
10.213202476501 22
4.9809679985046 23
2.3848159313202 24
2.3848159313202 20
]]--

hg = hg or {}

hg.cachedmodels = {}

local function cacheModel(ragdoll)
	local model = ragdoll:GetModel()
		
	if not hg.cachedmodels[model] then
		local tbl = {}
		hg.cachedmodels[model] = {}
		for i = 0,ragdoll:GetPhysicsObjectCount()-1 do
			tbl[i] = ragdoll:GetBoneName(ragdoll:TranslatePhysBoneToBone(i))
		end

		for i, bone in pairs(tbl) do
			hg.cachedmodels[model][bone] = i
		end
	end
end

hg.cacheModel = cacheModel

local function cacheFakeRagdollData(ragdoll)
	if not IsValid(ragdoll) then return end

	ragdoll.ZCPhysicsObjectCount = ragdoll:GetPhysicsObjectCount()
	ragdoll.ZCBoneLookup = ragdoll.ZCBoneLookup or {}
	ragdoll.ZCAttachmentLookup = ragdoll.ZCAttachmentLookup or {}

	local spine2 = ragdoll:LookupBone("ValveBiped.Bip01_Spine2")
	ragdoll.ZCBoneLookup["ValveBiped.Bip01_Spine2"] = spine2 or false
	ragdoll.ZCSpine2Bone = spine2 or false

	local head1 = ragdoll:LookupBone("ValveBiped.Bip01_Head1")
	ragdoll.ZCBoneLookup["ValveBiped.Bip01_Head1"] = head1 or false
	ragdoll.ZCHeadBone = head1 or false
	ragdoll.ZCHeadPhysBone = head1 and ragdoll:TranslateBoneToPhysBone(head1) or -1

	local eyes = ragdoll:LookupAttachment("eyes")
	ragdoll.ZCAttachmentLookup["eyes"] = eyes or false
	ragdoll.ZCEyesAttachment = eyes or false
end

hg.CacheFakeRagdollData = cacheFakeRagdollData

local IdealMassPlayer = hg.IdealMassPlayer

local scaledRagdolls = {}

-- ragdolls can only be drawn bigger, their physics can't be resized
-- so what would hit the bigger body gets traced against the normal one, scaled down the same way
function hg.TraceScaledRagdolls(tr, start, endpos, mask, filter, owner)
	local distance = start:Distance(tr.HitPos)
	local length = start:Distance(endpos)

	for ragdoll, scale in pairs(scaledRagdolls) do
		if not IsValid(ragdoll) then
			scaledRagdolls[ragdoll] = nil
			continue
		end

		if ragdoll == filter or istable(filter) and table.HasValue(filter, ragdoll) or hg.RagdollOwner(ragdoll) == owner then continue end

		local origin = ragdoll:GetPos()
		local hit = util.TraceLine({
			start = origin + (start - origin) / scale,
			endpos = origin + (endpos - origin) / scale,
			mask = mask,
			ignoreworld = true,
			filter = function(ent) return ent == ragdoll end
		})

		if hit.Entity ~= ragdoll or hit.StartSolid or hit.Fraction * length >= distance then continue end

		local bone = ragdoll:TranslatePhysBoneToBone(hit.PhysicsBone)
		local limb = hg.amputeetable[ragdoll:GetBoneName(math.max(bone, 0))]
		if limb and ragdoll.organism and ragdoll.organism[limb .. "amputated"] then continue end

		tr = hit
		distance = hit.Fraction * length
	end

	return tr
end

function hg.ApplyRagdollPhysicsScale(ragdoll, scale)
	if not IsValid(ragdoll) or not ragdoll.GetPhysicsObjectCount then return end

	scale = math.Clamp(tonumber(scale) or 1, 0.1, 10)
	ragdoll.ZCPhysicsModelScale = scale
	scaledRagdolls[ragdoll] = scale ~= 1 and scale or nil
	ragdoll.ZCOriginalPhysMasses = ragdoll.ZCOriginalPhysMasses or {}

	local mass_mul = math.Clamp(scale * scale * scale, 0.05, 8)

	for phys_id = 0, ragdoll:GetPhysicsObjectCount() - 1 do
		local phys = ragdoll:GetPhysicsObjectNum(phys_id)
		if not IsValid(phys) then continue end

		if not ragdoll.ZCOriginalPhysMasses[phys_id] then
			ragdoll.ZCOriginalPhysMasses[phys_id] = phys:GetMass()
		end

		phys:SetMass(math.max(1, ragdoll.ZCOriginalPhysMasses[phys_id] * mass_mul))
		phys:Wake()
	end
end

local fixbones = {
	["ValveBiped.Bip01_Pelvis"] = true,
	["ValveBiped.Bip01_L_Thigh"] = true,
	["ValveBiped.Bip01_R_Thigh"] = true,
	["ValveBiped.Bip01_R_Calf"] = true,
	["ValveBiped.Bip01_L_Calf"] = true,
	--["ValveBiped.Bip01_L_Hand"] = true,
}

local ragdollTorsoBones = {
	"ValveBiped.Bip01_Spine2",
	"ValveBiped.Bip01_Spine1",
	"ValveBiped.Bip01_Pelvis"
}

local function GetRagdollTorsoPhysics(ragdoll)
	for _, boneName in ipairs(ragdollTorsoBones) do
		local bone = ragdoll:LookupBone(boneName)
		local physBone = bone and ragdoll:TranslateBoneToPhysBone(bone) or -1
		local phys = physBone >= 0 and ragdoll:GetPhysicsObjectNum(physBone) or nil
		if IsValid(phys) then return phys end
	end

	local phys = ragdoll:GetPhysicsObject()
	return IsValid(phys) and phys or nil
end

function hg.Ragdoll_Create(ply)
	local Data = duplicator.CopyEntTable( ply )
	local ragdoll = ents.Create("prop_ragdoll")
	duplicator.DoGeneric( ragdoll, Data )

	ragdoll:SetPos(ply:GetPos())
	ragdoll:SetAngles(ply:GetAngles())
	--ragdoll:SetVelocity(ply:GetVelocity())
	ragdoll:SetModel(ply:GetModel())
	local model_scale = hg.GetPlayerModelScale and hg.GetPlayerModelScale(ply) or ply:GetModelScale()
	ragdoll:SetNWFloat("ZCModelScale", model_scale)
	ragdoll:SetModelScale(1, 0)
	ragdoll.CurAppearance = table.Copy(ply.CurAppearance)

	local bodygroups = ply:GetBodyGroups()
	ragdoll:Spawn()
	ragdoll:Activate()
	ragdoll:SetModelScale(1, 0)
	hg.SetRagdollCollisionState(ragdoll, hg.RagdollCollisionState.ACTIVE, true)
	ragdoll:AddEFlags(EFL_NO_DAMAGE_FORCES + EFL_DONTBLOCKLOS)
	--ragdoll:AddFlags(FL_NOTARGET)
	--ply:AddFlags(FL_NOTARGET)

	hg.queue_ragdolls[ragdoll] = {}
	cacheFakeRagdollData(ragdoll)

	if IsValid(ply.bull) then ply.bull:Remove() ply.bull = nil end
	ragdoll.bull = ents.Create("npc_bullseye")
	local bull = ragdoll.bull
	bull.ply = ply
	bull.rag = ragdoll
	local bodyphy = GetRagdollTorsoPhysics(ragdoll)
	local bullPos = IsValid(bodyphy) and (bodyphy:GetPos() + bodyphy:GetAngles():Right() * 7) or (ragdoll:GetPos() + vector_up * 36)
	bull:SetPos(bullPos)
	--bull:SetPos( eyeatt.Pos + eyeatt.Ang:Up() * 3.5 )
	bull:SetAngles( ragdoll:GetAngles() )
	bull:SetMoveType(MOVETYPE_OBSERVER)
	--bull:SetCollisionGroup(COLLISION_GROUP_BREAKABLE_GLASS)
	bull:SetKeyValue( "targetname", "Bullseye" )
	--bull:SetParent(ragdoll, ragdoll:LookupAttachment("eyes"))
	bull:SetKeyValue( "health","9999" )
	bull:SetKeyValue( "spawnflags", tostring(256 + 65536) ) -- 65536 = SF_BULLSEYE_NONSOLID
	bull:Spawn()
	bull:Activate()
	bull:SetNotSolid(true)
	bull:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	
	--bull:SetCollisionBoundsWS(-Vector(5,5,5),Vector(5,5,5))
	--bull:SetSurroundingBounds(-Vector(50,50,50),Vector(50,50,50))
	--[[local enta = ents.Create("prop_dynamic")
	enta:SetPos(bull:GetPos())
	enta:SetAngles(bull:GetAngles())
	enta:SetModel("models/props_junk/metal_paintcan001a.mdl")
	enta:SetParent(bull)
	enta:Spawn()
	enta:SetNotSolid(true)
	bull:CallOnRemove("asdsad",function() enta:Remove() end)--]]
	
	for i, ent in ipairs(ents.FindByClass("npc_*")) do
		if not IsValid(ent) or not ent.AddEntityRelationship then continue end
		ent:AddEntityRelationship(bull, ent:Disposition(ply))
	end


	for i, ent in ipairs(ents.FindByClass("terminator_*")) do
		if not IsValid(ent) or not ent.AddEntityRelationship then continue end
		ent:AddEntityRelationship(bull, ent:Disposition(ply))
	end

	ragdoll:CallOnRemove("removeBull", function()
		hg.queue_ragdolls[ragdoll] = nil

		if IsValid(ragdoll.bull) then
			ragdoll.bull:Remove()
		end
	end)
	ragdoll:AddCallback("PhysicsCollide", function(outEnt, data) hook_Run("Ragdoll Collide", ragdoll, data) end)
	local velocity = ply:GetVelocity()
	--local phys = ragdoll:GetPhysicsObject()
	--if IsValid(phys) then --phys:SetMass(20)
	--end
	
	--[[local phys = ragdoll:GetPhysicsObject()
	if IsValid(phys) then
		phys:SetMass(20)
	end]]--

	local model = ragdoll:GetModel()
	
	cacheModel(ragdoll)

	local offset = ply:GetPos() - ply:GetBoneMatrix(0):GetTranslation() + vector_up * 36
	
	if ply:InVehicle() then
		local veh = ply:GetVehicle()
		veh.rags = veh.rags or {}
		table.insert(veh.rags, ragdoll)
	end

	for physNum = 0, ragdoll:GetPhysicsObjectCount() - 1 do
		local phys = ragdoll:GetPhysicsObjectNum(physNum)
		local bone = ragdoll:TranslatePhysBoneToBone(physNum)
		if bone < 0 then continue end
		local matrix = ply:GetBoneMatrix(bone)
		ply.AddForceRag = ply.AddForceRag or {}
		ply.AddForceRag[physNum] = ply.AddForceRag[physNum] or {}
		local vel = (ply.AddForceRag[physNum][2] or vecZero) * math.max(0, (ply.AddForceRag[physNum][1] or CurTime()) - CurTime()) / 0.25
		
		--print(ragdoll:GetBoneName(ragdoll:TranslatePhysBoneToBone(hg.cachedmodels[model][ragdoll:GetBoneName(bone)])),ragdoll:GetBoneName(bone),IdealMassPlayer[ragdoll:GetBoneName(bone)])
		
		phys:SetMass(IdealMassPlayer[ragdoll:GetBoneName(bone)] or 4)
		phys:SetVelocity(velocity)
		phys:ApplyForceCenter(vel)

		--phys:SetContents(bit.band(phys:GetContents(), bit.bnot(MASK_SHOT)))
		
		ply.AddForceRag[physNum][2] = vecZero
		
		/*local ent = Entity(1)
		for i=0, ent:GetNumPoseParameters() - 1 do
			local min, max = ent:GetPoseParameterRange( i )
			print( ent:GetPoseParameterName( i ) .. ' ' .. min .. " / " .. max )
		end*/

		local bonename = ragdoll:GetBoneName(bone)
		local hitgroup = hg.bonetohitgroup[bonename]--( ent:IsPlayer() and tr.HitGroup or hg.bonetohitgroup[bonename])
		
		if hg.amputeetable[bonename] and ply.organism[hg.amputeetable[bonename].."amputated"] then
			--phys:SetContents(CONTENTS_EMPTY)
			Gib_RemoveBone(ragdoll, bone, physNum, true)
			--phys:SetCollisionGroup(COLLISION_GROUP_WORLD)
		end

		if ply:InVehicle() then
			local veh = ply:GetVehicle()
			local veh2 = ply.GetSimfphys and IsValid(ply:GetSimfphys()) and ply:GetSimfphys() or ply:GetVehicle()

			--ply.nocollide1 = constraint.NoCollide(ragdoll, veh, physNum, 0)
			--ply.nocollide2 = constraint.NoCollide(ragdoll, IsValid(veh:GetParent()) and veh:GetParent() or veh, physNum, 0)

			ragdoll:SetParent(IsValid(veh:GetParent()) and veh:GetParent() or veh)

			--ragdoll:SetCollisionGroup(COLLISION_GROUP_DEBRIS)

			ply:SetEyeAngles(angle_zero)

			local OwOveh = veh:GetModel() == "models/props_junk/popcan01a.mdl"
			local add = vector_origin

			local OwOcar = false
			if veh2:GetModel() == "models/vehicles/7seatvan.mdl" then
				OwOcar = true
			end

			local matrix = ply:GetBoneMatrix(bone)

			local pos = matrix:GetTranslation() + veh:GetAngles():Up() * 5-- + (OwOcar and veh:GetAngles():Right() * 3 + veh:GetAngles():Forward() * 2 or vector_origin)
			if veh:GetClass() == "prop_vehicle_airboat" and veh:GetInternalVariable("EnableGun") then
				--pos:Add(veh:GetAngles():Right() * 10 + veh:GetAngles():Forward() * -10 + veh:GetAngles():Up() * -15)
				pos:Add(veh:GetAngles():Right() * 10)
			end
			
			local ang = matrix:GetAngles()-- + (OwOcar and Angle(0, -90, 0) or Angle(0, 0, 0))

			--ply:GetBoneMatrix(0):GetTranslation()
			--local pos, ang = hg.RotateAroundPoint2(pos, ang, vector_origin, vector_origin, Angle(-90,0,0))
			phys:SetPos(pos)
			phys:SetAngles(ang)

			--ragdoll:SetCollisionGroup(COLLISION_GROUP_WORLD)

			if fixbones[ragdoll:GetBoneName(bone)] then
				local weld = constraint.Weld(ragdoll, IsValid(veh:GetParent()) and veh:GetParent() or veh, physNum, 0, 10000, false, false)

				ragdoll.welds = ragdoll.welds or {}
				table.insert(ragdoll.welds, weld)
				weld:CallOnRemove("removeOwO", function()
					if not IsValid(ragdoll) or ragdoll.removingwelds then return end
					ragdoll.removingwelds = true

					if IsValid(ply) and ply:InVehicle() then
						ply.HGVehicleForcedExit = true
						ply:ExitVehicle()
					end

					table.RemoveByValue(veh.rags, ragdoll)

					timer.Simple(0.1, function()
						if IsValid(ragdoll) then
							if hg.ApplyRagdollPhysicsScale then
								hg.ApplyRagdollPhysicsScale(ragdoll, ragdoll:GetNWFloat("ZCModelScale", 1))
							else
								for physNum = 0, ragdoll:GetPhysicsObjectCount() - 1 do
									local phys = ragdoll:GetPhysicsObjectNum(physNum)
									local bone = ragdoll:TranslatePhysBoneToBone(physNum)
									phys:SetMass(IdealMassPlayer[ragdoll:GetBoneName(bone)] or 4)
								end
							end
						end
					end)

					if ragdoll.welds then
						for i, weld in pairs(ragdoll.welds) do
							if IsValid(weld) then weld:Remove() end
						end
						
						ragdoll.welds = nil
					end

					ragdoll:SetParent()
					ragdoll.removingwelds = nil

					if IsValid(ply.nocollide1) then
						ply.nocollide1:Remove()
						ply.nocollide1 = nil
					end

					if IsValid(ply.nocollide2) then
						ply.nocollide2:Remove()
						ply.nocollide2 = nil
					end
				end)
			end

		end

		phys:SetPos(matrix:GetTranslation() + (ply:InVehicle() and vector_origin or offset))
		phys:SetAngles(matrix:GetAngles())
		if ragdoll:GetBoneName(bone) == "ValveBiped.Bip01_Head1" then
			local _,ang = LocalToWorld(vecZero,Angle(-80,0,90),vecZero,ply:EyeAngles())
			phys:SetAngles(ang)
		end
		--phys:EnableDrag(true)
		--phys:SetDragCoefficient( 1500 )
		--phys:SetDamping(0,2)
		--print(bone)
		--[[if !string.find(ragdoll:GetBoneName(bone),"L") then
			phys:EnableMotion(false)
		end--]]
		phys:Wake()
	end

	ragdoll:SetNWString("PlayerName", ply:GetNWString("PlayerName") or ply:Name())
	ragdoll:SetNWVector("PlayerColor", ply:GetPlayerColor())
	if ply:GetNWBool("HasNameColor") then
		ragdoll:SetNWVector("NameColor", ply:GetNWVector("NameColor"))
		ragdoll:SetNWBool("HasNameColor", true)
	end
	--print(ply:GetNetVar("Accessories","none"))
	--timer.Simple(1,function()
	--print(ragdoll:GetNetVar("Accessories","none"))
	--end)

	ply:SetNWEntity("FakeRagdoll",ragdoll)

	ragdoll:SetNWEntity("ply", ply)
	--ply:SetPos(ragdoll:GetPos())

	--[[if ply.organism.LodgedEntities then
		timer.Simple(0, function()
			for lodged, settings in pairs(ragdoll.organism.LodgedEntities) do
				constraint.RemoveConstraints(lodged, "Weld")

				timer.Simple(0, function()
					local phys_obj = ragdoll:GetPhysicsObjectNum(settings.PhysBoneID)
					local pos, ang = LocalToWorld(settings.OffsetPos, settings.OffsetAng, phys_obj:GetPos(), phys_obj:GetAngles())

					lodged:SetPos(pos)
					lodged:SetAngles(ang)
					
					constraint.Weld(lodged, ragdoll, 0, settings.PhysBoneID, 0, true, false)			
					
					lodged:SetPos(pos)
					lodged:SetAngles(ang)
				end)
			end
		end)
	end]]

	hook_Run("Ragdoll_Create", ply, ragdoll)
	hg.ApplyRagdollPhysicsScale(ragdoll, model_scale)
	
	ragdoll.ply = ply
	ApplyAppearanceRagdoll(ragdoll, ply)
	return ragdoll
end

local Ragdoll_Create = hg.Ragdoll_Create
util.AddNetworkString("Player Ragdoll")
util.AddNetworkString("HG Fake Up")
local function NET_Fake(self, ply, send)
	ply:SetNWEntity("FakeRagdoll",self)
	net.Start("Player Ragdoll")
	net.WriteEntity(ply)
	net.WriteEntity(self)
	--net.WriteInt(self:EntIndex(),32)
	if IsValid(send) and send:IsPlayer() then
		net.Send(send)
	else
		net.Broadcast()
	end
end

local function NET_Fake2(num, ply, send)
	ply:SetNWEntity("FakeRagdoll", Entity(num))
	net.Start("Player Ragdoll")
	net.WriteEntity(ply)
	net.WriteEntity(Entity(num) or NULL)
	--net.WriteInt(num,32)
	if IsValid(send) and send:IsPlayer() then
		net.Send(send)
	else
		net.Broadcast()
	end
end

local function NET_Up(ply, send)
	ply:SetNWEntity("FakeRagdoll", NULL)
	net.Start("Player Ragdoll")
	net.WriteEntity(ply)
	net.WriteEntity(NULL)
	--net.WriteInt(0,32)
	if IsValid(send) and send:IsPlayer() then
		net.Send(send)
	else
		net.Broadcast()
	end
	net.Start("HG Fake Up")
	net.WriteEntity(ply)
	net.WriteBool(ply:GetNWBool("HG_FakeUpCrouched", false))
	if IsValid(send) and send:IsPlayer() then
		net.Send(send)
	else
		net.Broadcast()
	end
end

hook.Add("PlayerSpawn", "Fake", function(ply)
	ply:RemoveFlags(FL_NOTARGET)
	hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_PLAYER)
	if OverrideSpawn then return end
	ply:SetNWBool("HG_FakeUpCrouched", false)
	ply.HG_FakeUpCrouchPending = nil
	timer.Remove("fake_up_crouch_hull" .. ply:EntIndex())
	if ply.gottarespawn then
		ply:SetNWEntity("RagdollDeath", NULL)
		ply.gottarespawn = nil
	end
	--NET_Fake2(0, ply)
	timer.Simple(.1, function()
		if IsValid(ply.organism) then
			ply.organism.holdingbreath = false
		end
	end)
	ply:SetCanZoom(false)
end)

local fakeUpWeaponBlacklist = {
	["weapon_hands_sh"] = true,
	["weapon_zombclaws"] = true
}

local function IsSandboxFakeLoadoutFixActive()
	return HG_SANDBOX and HG_SANDBOX.IsSandboxModeActive and HG_SANDBOX.IsSandboxModeActive()
end

local function CaptureFakeUpLoadout(ply)
	local snapshot = {
		weapons = {},
		ammo = {},
		attachments = {},
		inventoryWeapons = {},
		armors = table.Copy(ply.armors or {}),
		armorsHealth = table.Copy(ply.armors_health or {}),
		activeWeaponClass = nil,
		armorPoints = ply:Armor()
	}

	local inv = ply:GetNetVar("Inventory", ply.inventory or {})
	if istable(inv.Attachments) then
		snapshot.attachments = table.Copy(inv.Attachments)
	end

	if istable(inv.Weapons) then
		for class, value in pairs(inv.Weapons) do
			if fakeUpWeaponBlacklist[class] then continue end
			if IsValid(value) and value:IsWeapon() then continue end

			snapshot.inventoryWeapons[class] = istable(value) and table.Copy(value) or value
		end
	end

	for _, wep in ipairs(ply:GetWeapons()) do
		if not IsValid(wep) then continue end

		local class = wep:GetClass()
		if fakeUpWeaponBlacklist[class] then continue end

		local weaponData = wep.GetInfo and wep:GetInfo() or nil
		if istable(weaponData) then
			snapshot.weapons[class] = table.Copy(weaponData)
		else
			snapshot.weapons[class] = {
				Clip1 = wep:Clip1(),
				Clip2 = wep:Clip2()
			}
		end
	end

	local activeWeapon = ply:GetActiveWeapon()
	if IsValid(activeWeapon) and not fakeUpWeaponBlacklist[activeWeapon:GetClass()] then
		snapshot.activeWeaponClass = activeWeapon:GetClass()
	end

	for ammoID, count in pairs(ply:GetAmmo()) do
		if count <= 0 then continue end

		local ammoName = game.GetAmmoName(ammoID)
		if ammoName then
			snapshot.ammo[ammoName] = count
		end
	end

	return snapshot
end

local function RestoreFakeUpLoadout(ply, snapshot)
	if not IsValid(ply) or not ply:Alive() or not snapshot then return end

	local restoringThiefInventory = ply.HMCD_IsThief == true
	if restoringThiefInventory then
		ply.HMCD_ThiefInitializing = true
	end

	ply:SetSuppressPickupNotices(true)
	ply:StripWeapons()
	ply:RemoveAllAmmo()
	ply:Give("weapon_hands_sh")

	local inv = {
		Weapons = {},
		Ammo = {},
		Armor = {},
		Attachments = table.Copy(snapshot.attachments or {})
	}

	for class, value in pairs(snapshot.inventoryWeapons or {}) do
		inv.Weapons[class] = istable(value) and table.Copy(value) or value
	end

	ply.inventory = inv
	ply:SetNetVar("Inventory", inv)

	for class, weaponData in pairs(snapshot.weapons or {}) do
		local wep = ply:Give(class)
		if not IsValid(wep) then continue end

		if istable(weaponData) then
			if wep.SetInfo then
				wep:SetInfo(table.Copy(weaponData))
			else
				if weaponData.Clip1 then wep:SetClip1(weaponData.Clip1) end
				if weaponData.Clip2 then wep:SetClip2(weaponData.Clip2) end
			end
		end
	end

	for ammoName, count in pairs(snapshot.ammo or {}) do
		ply:GiveAmmo(count, ammoName, true)
	end

	if hg.AddArmor then
		for _, armorName in pairs(snapshot.armors or {}) do
			hg.AddArmor(ply, armorName)
		end
	end

	ply.armors_health = ply.armors_health or {}
	for placement, health in pairs(snapshot.armorsHealth or {}) do
		ply.armors_health[placement] = health
	end

	ply:SetArmor(snapshot.armorPoints or 0)

	inv = ply.inventory or inv
	inv.Attachments = table.Copy(snapshot.attachments or {})
	for class, value in pairs(snapshot.inventoryWeapons or {}) do
		inv.Weapons[class] = istable(value) and table.Copy(value) or value
	end
	inv.Ammo = ply:GetAmmo()

	ply.inventory = inv
	ply:SetNetVar("Inventory", inv)

	if ply.SyncArmor then
		ply:SyncArmor()
	end

	if snapshot.activeWeaponClass and ply:HasWeapon(snapshot.activeWeaponClass) then
		ply:SelectWeapon(snapshot.activeWeaponClass)
	else
		ply:SelectWeapon("weapon_hands_sh")
	end

	if restoringThiefInventory then
		ply.HMCD_ThiefInitializing = nil
	end

	timer.Simple(0, function()
		if not IsValid(ply) then return end

		ply:SetSuppressPickupNotices(false)
	end)
end

-- local FrameTimeS
-- local LastTick = 0


-- hook.Add("Tick", "FPS Check", function()
-- 	FrameTimeS = SysTime() - (LastTick or SysTime())
-- 	LastTick = SysTime()

-- 	local tps = 1 / FrameTimeS

-- 	if tps < 66 then
-- 		print(tps)
-- 	end
-- end)

hg.ragdollFake = hg.ragdollFake or {}
--local ragdollFake = hg.ragdollFake
hook.Add("DoPlayerDeath", "Fake", function(ply)
	local ragdoll = ply.FakeRagdoll
	--if not IsValid(ragdoll) then return end
	if (not ply.Removed) and not IsValid(ragdoll) then
		ragdoll = Ragdoll_Create(ply)
		ply.FakeRagdoll = ragdoll
		NET_Fake(ragdoll, ply)
	end

	if not IsValid(ragdoll) then return end
	if IsValid(ragdoll.bull) then ragdoll.bull:Remove() end
	
	ply:SetNWEntity("RagdollDeath", ragdoll)
	ragdoll:SetNetVar("wounds", ply:GetNetVar("wounds"))
	ragdoll:SetNetVar("arterialwounds", ply:GetNetVar("arterialwounds"))
	ply.RagdollDeath = ragdoll
end)

hook.Add("PostPlayerDeath", "Garbage", function(ply)
	local ragdoll = HookGetRagdollEntity(ply)
	if IsValid(ragdoll) then ragdoll:Remove() end

	ply:SetNWEntity("FakeRagdoll", NULL)
	--ply:SetNWEntity("RagdollDeath", ragdoll)

	ply.FakeRagdoll = nil
	hg.ragdollFake[ply] = nil
	
	ply.fakecd = 0
	ply.viewmode = 3
end)

local function RemoveRag(self, ply)
	if self.override then return end
	if not IsValid(ply) or ply.FakeRagdoll ~= self then return end
	ply.FakeRagdoll = nil
	ply.Removed = true
	if ply:Alive() then ply:Kill() end
	NET_Fake2(-1, ply)
	ply.Removed = false
end

hg.queue_ragdolls = hg.queue_ragdolls or {}
hg.humans_cached = hg.humans_cached or {}

hook.Add("SetupPlayerVisibility", "fuckragdolls", function( ply )
	local queue = hg.queue_ragdolls

	for ent, tbl in pairs(queue) do--he's probably in pain
		if not IsValid(ent) then queue[ent] = nil continue end
		if queue[ent].count == #hg.humans_cached then queue[ent] = nil continue end
		if queue[ent][ply] then continue end

		if IsValid(ent) then
			AddOriginToPVS( ent:GetPos() )
			queue[ent][ply] = true
			queue[ent].count = (queue[ent].count or 0) + 1
		end
	end

end)

hook.Add("SetupPlayerVisibility", "ragdollview", function( ply )
	local ent = IsValid(hg.ragdollFake[ply]) and hg.ragdollFake[ply] or ply:GetNWEntity("FakeRagdoll")
	if not IsValid(ent) then return end

	-- The player's bounds can be visible from the body while the engine eye is above a vent.
	-- Include the actual fake view every snapshot, independent of TestPVS on those bounds.
	AddOriginToPVS(ent:GetPos())
	AddOriginToPVS(ply:GetPos())

	if ent.ZCHeadPhysBone == nil then cacheFakeRagdollData(ent) end
	local headIndex = ent.ZCHeadPhysBone
	if headIndex and headIndex >= 0 then
		local head = ent:GetPhysicsObjectNum(headIndex)
		if IsValid(head) then AddOriginToPVS(head:GetPos()) end
	end
end)

function hg.SavePoses(ply)
	ply.poses = {}
	if IsValid(ply.FakeRagdoll) then
		for i = 0, ply.FakeRagdoll:GetPhysicsObjectCount() - 1 do
			local obj = ply.FakeRagdoll:GetPhysicsObjectNum(i)
			local p, a = obj:GetPos(), obj:GetAngles()
			ply.poses[ply.FakeRagdoll:GetBoneName(ply.FakeRagdoll:TranslatePhysBoneToBone(i))] = {p, a}
		end
	end
end

function hg.ApplyPoses(ply)
	if IsValid(ply.FakeRagdoll) and ply.poses then
		for i, t in pairs(ply.poses) do
			local bon = ply.FakeRagdoll:TranslateBoneToPhysBone(ply.FakeRagdoll:LookupBone(i))

			local obj = ply.FakeRagdoll:GetPhysicsObjectNum(bon)

			obj:SetPos(t[1])
			obj:SetAngles(t[2])
			obj:EnableMotion(false)

			timer.Simple(0.1, function()
				if IsValid(obj) then
					obj:EnableMotion(true)
				end
			end)
		end
	end
end

function hg.Fake(ply, huyragdoll, no_freemove, force)
	if not IsValid(ply) then return end
	if ply.PlayerClassEvent and ply:PlayerClassEvent("CanFake", huyragdoll, no_freemove, force) == false then return end
	ply.switchingseat = nil
	if ply:GetMoveType() == 0 then return end
	if ply.InVehicle and ply:InVehicle() and not force then return end
	if not IsValid(huyragdoll) and (not IsValid(ply) or IsValid(ply.FakeRagdoll) or not (ply:IsPlayer() and ply:Alive())) then return end
	local ragdoll = IsValid(huyragdoll) and huyragdoll or Ragdoll_Create(ply, true)
	
	if IsValid(huyragdoll) then
		ply:SetNWEntity("FakeRagdoll", ragdoll)
		ragdoll:SetNWEntity("ply", ply)
		hook_Run("Ragdoll_Create", ply, ragdoll)
	end
	if !IsValid(ragdoll) then return end
	ragdoll:CallOnRemove("Fake", RemoveRag, ply)
	ply.fakecd = CurTime() + 1-- + ply.organism.shock / 10
	NET_Fake(ragdoll, ply)
	
	ply.FakeRagdoll = ragdoll

	if hg.ApplyPlayerModelScale then
		hg.ApplyPlayerModelScale(ply)
	end
	
	if IsValid(ply.FakeRagdollOld) then
		ply.FakeRagdollOld:Remove()
	end

	ply.FakeRagdollOld = nil
	ply.OldRagdoll = nil

	if timer.Exists("faking_up"..ply:EntIndex()) then
		timer.Remove("faking_up"..ply:EntIndex(), 0)
	end

	--if ragdoll:GetVelocity():LengthSqr() < (200 * 200) or ply:InVehicle() then hg.SetFreemove(ply,not no_freemove) end

	hg.ragdollFake[ply] = ragdoll
	ply.ActiveWeapon = ply:GetActiveWeapon()
	hook_Run("Fake", ply, ragdoll, listArmor)
	
	--timer.Simple(0,function()
		ply:DrawWorldModel(false)
		ply:DrawShadow(false)
		local pos = ply:GetPos()
		--ply:Spectate(OBS_MODE_FREEZECAM)
		--ply:UnSpectate()
		--ply:SetSolidFlags(bit.bor(ply:GetSolidFlags(), FSOLID_NOT_SOLID, FSOLID_TRIGGER, FSOLID_USE_TRIGGER_BOUNDS))
		hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_IN_VEHICLE)

		if ply:InVehicle() then
			hg.ApplySetCollisionGroupNow(ragdoll, COLLISION_GROUP_IN_VEHICLE)
		end

		ply:SetPos(pos)
		ply:SetNoDraw(false)
		ply:SetRenderMode(RENDERMODE_NONE)
		--ply:ExitVehicle()
	--end)

	timer.Simple(0, function() -- bandaid shitfix for now
		hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_IN_VEHICLE)
	end)

	if ply:FlashlightIsOn() then ply:Flashlight(false) end
	ply.oldCanUseFlashlight = ply:CanUseFlashlight()
	ply:AllowFlashlight(false)
	if ply:IsOnFire() then
		timer.Simple(0.1,function()
			if not IsValid(ply) then return end
			--ragdoll:Ignite(30 * ((ragdoll.shouldburn or 0) + 1),16)
			ply:Extinguish()
			--ragdoll.fires = ply.fires
			if ply.fires and IsValid(ragdoll) then
				for fire, pos in pairs(ply.fires) do
					fire:Remove()
					local fire = CreateVFire(ragdoll, ragdoll:GetPos(), vector_up, 50, ragdoll)
				end
			end
		end)
	end
end

local hg_ragdollcombat = ConVarExists("hg_ragdollcombat") and GetConVar("hg_ragdollcombat") or CreateConVar("hg_ragdollcombat", 0, FCVAR_REPLICATED, "Toggle ragdoll combat-like ragdoll mode (walking, running in ragdoll, etc.)", 0, 1)

local veczero = Vector(0,0,0)
function hg.SetFreemove(ply, set)
	if ply:InVehicle() or IsValid(ply.OldRagdoll) then return end
	if set then
		ply.lastFakeTime = hg_ragdollcombat:GetBool() and 9999 or 1
		ply.lastFake = CurTime() + ply.lastFakeTime
		--ply:SetNetVar("lastFake", ply.lastFake)
		ply:SetMoveType(MOVETYPE_WALK)
		if hg.ApplyScaledPlayerHull then
			hg.ApplyScaledPlayerHull(ply, true)
		else
			local hull = Vector(5,5,5)
			ply:SetHull(-Vector(hull,hull,0),Vector(hull,hull,72))
			ply:SetHullDuck(-Vector(hull,hull,0),Vector(hull,hull,36))
			ply:SetViewOffset(Vector(0,0,64))
			ply:SetViewOffsetDucked(Vector(0,0,34))
		end
	else
		ply.lastFake = 0
		ply.lastFakeTime = 0
		--ply:SetNetVar("lastFake",0)
		--if ply:GetMoveType() != (ply:InVehicle() and MOVETYPE_NOCLIP or MOVETYPE_NONE) then
			--ply:SetMoveType(ply:InVehicle() and MOVETYPE_NOCLIP or MOVETYPE_NONE)
		--end
		ply:SetMoveType(MOVETYPE_NOCLIP)
		if hg.ApplyScaledPlayerHull then
			hg.ApplyScaledPlayerHull(ply, false)
		else
			local hull = Vector(1, 1, 1)
			local hull2 = Vector(1, 1, 0)
			ply:SetHull(-hull2, hull)
			ply:SetHullDuck(-hull2, hull)
			ply:SetViewOffset(vector_up)
			ply:SetViewOffsetDucked(vector_up)
		end
	end
end

local CurTime = CurTime

hook.Add("PreCleanupMap","VSEM_VSTAT",function()
	for i, ply in player.Iterator() do
		hg.FakeUp(ply)
	end
end)

hook.Add("PlayerSpawn", "!!!!!!", function() if OverrideSpawn then return false end end)
hook.Add("PlayerSpawn", "z", function() if OverrideSpawn then return false end end)
hook.Add("Player Spawn", "!!!!!!", function() if OverrideSpawn then return false end end)
hook.Add("Player Spawn", "z", function() if OverrideSpawn then return false end end)

util.AddNetworkString("Override Spawn")
function hg.OverrideSpawn(ply)
	net.Start("Override Spawn")
	net.WriteEntity(ply)
	net.Broadcast()
end

local vecZero = Vector(0, 0, 0)
local tr = {
	filter = {}
}

hook.Add("Should Fake Up","speedhuy",function(ply)
	if IsValid(ply.FakeRagdoll) then
		if ply.FakeRagdoll:GetVelocity():Length() > 200 then return false end
		if (ply.organism.stun - CurTime()) > 0 then return false end
		if (ply.organism.lightstun - CurTime()) > 0 then return false end
		if bit.band(ply.FakeRagdoll:GetFlags(),FL_DISSOLVING) == FL_DISSOLVING then return false end
	end
end)

hook.Add("Player Spawn", "fuckingremoveragdoll", function(ply)
	local ragdoll = ply:GetNWEntity("FakeRagdoll")
	
	if IsValid(ragdoll) then
		ragdoll:SetNWEntity("ply", NULL)
	end

	ply:SetNWEntity("FakeRagdoll", NULL)
	ply:SetNWEntity("RagdollDeath", NULL)
end)

hook.Add("CanControlFake","stunnednocontrol",function(ply,rag)
	if (ply.organism.stun - CurTime()) > 0 then return false end
end)

local util_TraceLine = util.TraceLine
local function BeginFakeUpCrouchTransition(ply, ragdoll)
	if not IsValid(ply) then return end

	local scale = hg.GetEntityModelScale and hg.GetEntityModelScale(ply) or 1
	local radius = math.max(2, 10 * scale)
	local standHeight = math.max(12, 72 * scale)
	local crouchMins = Vector(-radius, -radius, 0)
	local standMaxs = Vector(radius, radius, standHeight)
	local timerName = "fake_up_crouch_hull" .. ply:EntIndex()

	ply:SetNWBool("HG_FakeUpCrouched", true)
	hg.EnterFakeUpCrouch(ply)

	timer.Remove(timerName)
	timer.Create(timerName, 0.05, 0, function()
		if not IsValid(ply) or not ply:Alive() then
			if IsValid(ply) then ply:SetNWBool("HG_FakeUpCrouched", false) end
			timer.Remove(timerName)
			return
		end

		if IsValid(ply.FakeRagdoll) then
			ply:SetNWBool("HG_FakeUpCrouched", false)
			timer.Remove(timerName)
			return
		end

		local standingTrace = util.TraceHull({
			start = ply:GetPos(),
			endpos = ply:GetPos(),
			mins = crouchMins,
			maxs = standMaxs,
			filter = {ply, ragdoll},
			mask = MASK_PLAYERSOLID,
			collisiongroup = COLLISION_GROUP_PLAYER
		})

		if not ply.HG_FakeUpCrouchPending and not (standingTrace.Hit or standingTrace.StartSolid or standingTrace.AllSolid) then
			ply:SetNWBool("HG_FakeUpCrouched", false)
			timer.Remove(timerName)
		end
	end)
end

function hg.FakeUp(ply, forced, instant, preferredPos, preferredVelocity, usePreferredPos)
	local ragdoll = ply.FakeRagdoll
	
	if !IsValid(ragdoll) then return end

	if ragdoll.welds then
		if ply:InVehicle() then
			ply:ExitVehicle()
		end

		--ragdoll.removingwelds = true
		--for i, weld in pairs(ragdoll.welds) do
		--	if IsValid(weld) then weld:Remove() end
		--end
		--
		--ragdoll.welds = nil
		--ragdoll.removingwelds = nil
		--ragdoll:SetParent()
		
		--table.RemoveByValue(veh.rags, ragdoll)
	end

	if ply:InVehicle() then forced = true end
	--if ply:InVehicle() and ply:GetVehicle():WaterLevel() >= 3 then return end
	if not forced and (not IsValid(ply.FakeRagdoll) or not ply:Alive() or hook_Run("Should Fake Up", ply) ~= nil) then return false end
	ply.fakecd = CurTime() + 2

	if ply:InVehicle() then
		return
	end

	local ent = (IsValid(ragdoll) and ragdoll or ply)
	local pelvis = ent:LookupBone("ValveBiped.Bip01_Pelvis")
	local matrix = pelvis and ent:GetBoneMatrix(pelvis)
	local posit = isvector(preferredPos) and preferredPos or matrix and matrix:GetTranslation() or ent:WorldSpaceCenter()
	local pos, crouchOnly

	if usePreferredPos and isvector(preferredPos) then
		pos = preferredPos
		crouchOnly = false
	else
		pos, crouchOnly = hg.GetUpPos(ply, posit, 50, 50)
	end

	if not pos and isvector(preferredPos) then
		pos = preferredPos
		crouchOnly = false
	end
	
	if not pos then return false end
	timer.Remove("fake_up_crouch_hull" .. ply:EntIndex())
	ply:SetNWBool("HG_FakeUpCrouched", false)
	local oldpos = pos

	hook_Run("Fake Up", ply, ragdoll)

	ply.FakeRagdollOld = ragdoll
	ply.OldRagdoll = ragdoll
	ply:SetNWEntity("FakeRagdollOld", ragdoll)
	ply.FakeRagdoll = nil
	
	if IsValid(ragdoll) and ragdoll:IsOnFire() then
		timer.Simple(0.1,function()
			if not IsValid(ply) then return end
			--ply.fires = ragdoll.fires
			--ply:Ignite(30 * ((ply.shouldburn or 0) + 1),16)
			if ragdoll.fires then
				for fire, pos in pairs(ragdoll.fires) do
					fire:Remove()
					local fire = CreateVFire(ply, ply:GetPos(), vector_up, 50, ply)
				end
			end
		end)--]]
	end	

	if IsValid(ragdoll) and ragdoll.welds then
		ragdoll.removingwelds = true

		for i, weld in pairs(ragdoll.welds) do
			if IsValid(weld) then weld:Remove() end
		end

		ragdoll.welds = nil
		ragdoll.removingwelds = nil
	end

	local fakeUpLoadout = IsSandboxFakeLoadoutFixActive() and CaptureFakeUpLoadout(ply) or nil

	OverrideSpawn = true
	local hp, armor = ply:Health(), ply:Armor()
	local ang, wep = ply:EyeAngles(), ply:GetActiveWeapon()
	hg.OverrideSpawn(ply)
	--local pos = ply:GetPos()
	ply:Spawn()

	if crouchOnly then
		instant = true
		BeginFakeUpCrouchTransition(ply, ragdoll)
	elseif hg.ApplyScaledPlayerHull then
		hg.ApplyScaledPlayerHull(ply, true)
	end

	--ply:SetPos(pos)
	ply:SetRenderMode(RENDERMODE_NORMAL)
	ply:SetNoDraw(false)
	ply.LastFakeUp = CurTime()
	ply:DrawWorldModel(true)
	ply:SetHealth(hp)
	ply:SetArmor(armor)
	ply:SetEyeAngles(ang)
	if IsValid(wep) then ply:SelectWeapon(wep:GetClass()) else ply:SelectWeapon("weapon_hands_sh") end
	
	if IsValid(ragdoll) and ragdoll.rope_attach then
		local ropeWeapon = ragdoll.rope_attach
		ply:PickupWeapon(ragdoll.rope_attach)
		ragdoll.rope_attach = nil

		if fakeUpLoadout and IsValid(ropeWeapon) and not fakeUpWeaponBlacklist[ropeWeapon:GetClass()] then
			local weaponData = ropeWeapon.GetInfo and ropeWeapon:GetInfo() or nil
			if istable(weaponData) then
				fakeUpLoadout.weapons[ropeWeapon:GetClass()] = table.Copy(weaponData)
			else
				fakeUpLoadout.weapons[ropeWeapon:GetClass()] = {
					Clip1 = ropeWeapon:Clip1(),
					Clip2 = ropeWeapon:Clip2()
				}
			end
		end
	end

	OverrideSpawn = nil

	if IsValid(ragdoll) then
		local phys = ragdoll:GetPhysicsObject()
		local wakeVelocity = isvector(preferredVelocity) and preferredVelocity or IsValid(phys) and phys:GetVelocity() or vecZero
		ply:SetVelocity(-ply:GetVelocity() + wakeVelocity)
		--hg.SetFreemove(ply, true)

		if pos then
			ply:SetPos(pos)
		end

		ragdoll.override = true
		
		NET_Up(ply)

		if not instant then
			ply:SetRenderMode(RENDERMODE_NORMAL)
			--ply:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
			--ply:SetSolidFlags(bit.bor(ply:GetSolidFlags(), FSOLID_NOT_SOLID, FSOLID_TRIGGER, FSOLID_USE_TRIGGER_BOUNDS))
			ply:DrawShadow(false)

			timer.Create("faking_up"..ply:EntIndex(), 1, 1, function()
				if not IsValid(ply) or not ply:Alive() or IsValid(ply.FakeRagdoll) then return end

				if IsValid(ragdoll) then
					ragdoll:Remove()
				end

				ply:SetNWEntity("FakeRagdoll",NULL)
				ply:SetNWEntity("FakeRagdollOld", NULL)
				ply.OldRagdoll = nil
				ply.FakeRagdollOld = nil

				ply:DrawShadow(true)
				ply:SetRenderMode(RENDERMODE_NORMAL)
				hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_PLAYER)

				--ply:SetSolidFlags(bit.band(ply:GetSolidFlags(), bit.bnot(FSOLID_NOT_SOLID), bit.bnot(FSOLID_TRIGGER), bit.bnot(FSOLID_USE_TRIGGER_BOUNDS)))
				hg.ragdollFake[ply] = nil
				ply:SetMoveType(MOVETYPE_WALK)

				if pos then
					--ply:SetPos(pos)
				end

				if fakeUpLoadout then
					RestoreFakeUpLoadout(ply, fakeUpLoadout)
				end
			end)
		else
			ply:DrawShadow(true)
			ply:SetRenderMode(RENDERMODE_NORMAL)
			hg.ApplySetCollisionGroupNow(ply, ply.switchingseat and COLLISION_GROUP_IN_VEHICLE or COLLISION_GROUP_PLAYER)
			ply:SetMoveType(ply.switchingseat and MOVETYPE_NONE or MOVETYPE_WALK)
			
			--ply:SetSolidFlags(bit.band(ply:GetSolidFlags(), bit.bnot(FSOLID_NOT_SOLID), bit.bnot(FSOLID_TRIGGER), bit.bnot(FSOLID_USE_TRIGGER_BOUNDS)))
			hg.ragdollFake[ply] = nil
			ply:SetNWEntity("FakeRagdoll",NULL)
			ply:SetNWEntity("FakeRagdollOld", NULL)
			ply.OldRagdoll = nil
			ply.FakeRagdollOld = nil

			if IsValid(ragdoll) then
				ragdoll:Remove()
			end

			if fakeUpLoadout then
				timer.Simple(0.05, function()
					RestoreFakeUpLoadout(ply, fakeUpLoadout)
				end)
			end
		end
	end

	if IsValid(ragdoll) then ragdoll:SetNWEntity("ply", NULL) end
	if ply.oldCanUseFlashlight and not ply:CanUseFlashlight() then ply:AllowFlashlight(true) end
	local time = (ply.lastFake or 0) > 0 and 0.1 or 1.5
	--[[timer.Simple(time,function()
		if IsValid(ply) then
			ply:ConCommand("-duck")
		end
	end)--]]

	return true
end

function hg.GetCurrentCharacter(ply)
	if not IsValid(ply) then return false end
	local rag = IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or IsValid(ply:GetNWEntity("FakeRagdoll",NULL)) and ply:GetNWEntity("FakeRagdoll",NULL)
	return (IsValid(rag) and rag) or ply
end

hook.Add("PlayerDisconnected", "Fake", function(ply) hg.ragdollFake[ply] = nil end)
hook.Add("PlayerFootstep", "CustomFootstep", function(ply) if IsValid(ply.FakeRagdoll) then return true end end)
function hg.RagdollOwner(ragdoll)
	if not IsValid(ragdoll) then return end
	if ragdoll.IsSeveredPart or ragdoll:GetNWBool("IsSeveredPart", false) then return end
	local ply = ragdoll.ply
	return IsValid(ply) and ply.FakeRagdoll == ragdoll and ply
end

hook.Add("PlayerDisconnected", "hg-killniers", function(ply)
	if ply:Alive() then
		ply:Kill()
		local ragdoll = ply:GetNWEntity("RagdollDeath")
		if IsValid(ragdoll) then
			local newOrg = hg.organism.Add(ragdoll)
			table.Merge(newOrg,ply.organism)
			newOrg.alive = false
			newOrg.owner = ragdoll
			ragdoll:CallOnRemove("organism", hg.organism.Remove, ragdoll)
		end
		hg.organism.Clear(ply.organism)
	end
end)

function hg.RemoveDeadBodies(veh)
	local anydeadbodies = false

	if veh.rags then
		for i, ragdoll in pairs(veh.rags) do
			if ragdoll.organism and ragdoll.organism.isPly then continue end
			ragdoll.removingwelds = true
			if ragdoll.welds then
				for i, weld in pairs(ragdoll.welds) do
					if IsValid(weld) then weld:Remove() end
				end

				ragdoll.welds = nil
			end
			ragdoll.removingwelds = nil

			anydeadbodies = true
		end
	end

	return anydeadbodies
end

hook.Add("Glide_CanSwitchSeat", "letsslowdownalittle", function(ply, seat)
	if ply.lastswitched and ply.lastswitched > CurTime() then return false end

	ply.lastswitched = CurTime() + 1.5
end)

hook.Add("CanPlayerEnterVehicle","fake_enterveh",function(ply, veh)
	if hg.RemoveDeadBodies(veh) then return false end
	
	local parent = veh:GetParent()
	if IsValid(parent) and parent:GetVelocity():LengthSqr() > 256 * 256 and !ply.switchingseat then return false end
	
	return true--not IsValid(ply.FakeRagdoll)-- or IsValid(ply.wasveh)
end)
hook.Add("PlayerEnteredVehicle","allowweapons",function(ply,veh,role)
	ply.HGVehicleForcedExit = nil
	ply:SetAllowWeaponsInVehicle(true)
	if isfunction(hg.NoFakeInCar) and hg.NoFakeInCar(veh) then return end
	ply:SetEyeAngles(angle_zero)
	--local veh2 = veh:GetParent()

	timer.Create("EnterVehicleRag"..ply:EntIndex(), (veh:GetVehicleClass() == "Pod") and 0.5 or 1, 1, function()
		if not IsValid(ply) or not ply:InVehicle() then return end

		ply:SetEyeAngles(angle_zero)
		hg.Fake(ply, nil, nil, true)

		hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_IN_VEHICLE)
		--ply:SetSolidFlags(bit.band(ply:GetSolidFlags(), bit.bnot(FSOLID_NOT_SOLID), bit.bnot(FSOLID_TRIGGER), bit.bnot(FSOLID_USE_TRIGGER_BOUNDS)))
	end)

end)

hook.Add("HG_OnWakeOtrub", "enterveh", function(ply)
	--if Glide and IsValid(ply.glideveh) then
	--	Glide.ActivateInput(ply, ply.glideveh, ply.seat)
	--	
	--end
	--if IsValid(ply.wasveh) then
	--	ply:EnterVehicle(ply.wasveh)
	--	ply.wasveh = nil
	--end
end)

hook.Add("HG_OnOtrub", "leaveveh", function(ply)
	if ply:InVehicle() then
		local veh = ply:GetVehicle()
		
		--if Glide and veh.IsGlideVehicle then
		--	Glide.DeactivateInput(ply)
		--	ply.glideveh = veh
		--	ply.seat = ply:GlideGetSeatIndex()
		--end
		--ply.wasveh = veh
		--hg.leaveveh = true
		--ply:ExitVehicle()
	end
end)

hook.Add("PlayerLeaveVehicle","allowweapons",function(ply,veh)
	ply:SetAllowWeaponsInVehicle(false)

	if timer.Exists("EnterVehicleRag"..ply:EntIndex()) then
		timer.Remove("EnterVehicleRag"..ply:EntIndex())
	end

	local parent = IsValid(veh) and veh:GetParent() or NULL
	local carrier = IsValid(parent) and parent or veh
	local carrierPhys = IsValid(carrier) and carrier:GetPhysicsObject()
	local exitVelocity = IsValid(carrierPhys) and carrierPhys:GetVelocity() or IsValid(carrier) and carrier:GetVelocity() or vecZero
	local ragdoll = ply.FakeRagdoll
	local ragdollVelocity = IsValid(ragdoll) and ragdoll:GetVelocity() or vecZero

	if ragdollVelocity:LengthSqr() > exitVelocity:LengthSqr() then
		exitVelocity = ragdollVelocity
	end

	if IsValid(carrier) and isvector(carrier.localVelocity) then
		local cachedVelocity = carrier:LocalToWorld(carrier.localVelocity) - carrier:GetPos()
		if cachedVelocity:LengthSqr() > exitVelocity:LengthSqr() then exitVelocity = cachedVelocity end
	end

	local exitSpeed = exitVelocity:Length()
	local forcedExit = ply.HGVehicleForcedExit == true
	local dangerousExit = forcedExit or exitSpeed > 200
	local switchingSeat = ply.switchingseat == true
	local exitPos
	ply.HGVehicleForcedExit = nil

	if IsValid(carrier) and carrier.IsGlideVehicle and isfunction(carrier.GetSeatExitPos) then
		local seatIndex = IsValid(veh) and veh.GlideSeatIndex
		if isnumber(seatIndex) then exitPos = carrier:GetSeatExitPos(seatIndex) end
	end

	if IsValid(ragdoll) then
		ragdoll.removingwelds = true

		if ragdoll.welds then
			for _, weld in pairs(ragdoll.welds) do
				if IsValid(weld) then weld:Remove() end
			end
		end

		ragdoll.welds = nil
		ragdoll:SetParent()
		ragdoll.removingwelds = nil
	end

	if ply:Alive() and (switchingSeat or not dangerousExit) then
		timer.Simple(0, function()
			if not IsValid(ply) or not ply:Alive() or ply:InVehicle() then return end
			if not IsValid(ply.FakeRagdoll) then return end
			if not switchingSeat and hook_Run("Should Fake Up", ply) ~= nil then return end

			hg.FakeUp(ply, true, true, exitPos, exitVelocity, isvector(exitPos))
		end)
	elseif IsValid(ragdoll) then
		hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_IN_VEHICLE)

		if dangerousExit then
			local launchDirection = forcedExit and IsValid(carrier) and carrier:GetForward() or exitSpeed > 1 and exitVelocity / exitSpeed or vector_up
			local inheritedVelocity = launchDirection * exitSpeed + vector_up * math.min(exitSpeed * 0.12, 90)

			for physIndex = 0, ragdoll:GetPhysicsObjectCount() - 1 do
				local phys = ragdoll:GetPhysicsObjectNum(physIndex)
				if IsValid(phys) then phys:SetVelocity(inheritedVelocity) end
			end

			local rootPhys = ragdoll:GetPhysicsObject()
			if forcedExit and IsValid(rootPhys) then
				rootPhys:ApplyForceCenter(launchDirection * 10000 + vector_up * 10000)
			end

			if IsValid(veh) then
				veh:EmitSound("zbattle/glass_shatter.ogg")
			end
		end
	else
		hg.ApplySetCollisionGroupNow(ply, COLLISION_GROUP_PLAYER)
	end
end)

/*
local PLAYER = FindMetaTable("Player")

hg.ExitVehicle = hg.ExitVehicle or PLAYER.ExitVehicle

function PLAYER:ExitVehicle()
	--if hg.leaveveh then hg.ExitVehicle(self) hg.leaveveh = nil end
	hg.ExitVehicle(self)
end
*/

function hg.GetUpPos(target,pos,tries,starttries)
	if not IsValid(target) or not isvector(pos) then return end

	local scale = hg.GetEntityModelScale and hg.GetEntityModelScale(target) or 1
	local radius = math.max(2, 10 * scale)
	local height = math.max(8, 36 * scale)
	local standingHeight = math.max(12, 72 * scale)
	local mins = Vector(-radius, -radius, 0)
	local maxs = Vector(radius, radius, height)
	local standingMaxs = Vector(radius, radius, standingHeight)
	local filter = {target, target.FakeRagdoll, target.ply}
	local groundLift = Vector(0, 0, math.max(1, scale))
	local footInset = math.min(0.5 * scale, radius * 0.1)
	local footRadius = math.max(radius - footInset, radius * 0.9)
	local footMins = Vector(-footRadius, -footRadius, 0)
	local footMaxs = Vector(footRadius, footRadius, math.max(2 * scale, 1))
	local groundDown = math.max(height + 96 * scale, 128)
	local maxRadius = math.Clamp(math.max(48 * scale, radius * 3), 24, 96)
	local step = math.max(radius * 1.35, 12)
	local waterContents = bit.bor(CONTENTS_WATER, CONTENTS_SLIME)
	local ragdoll = target.FakeRagdoll
	local inWater = target:WaterLevel() > 0
		or (IsValid(ragdoll) and ragdoll:WaterLevel() > 0)
		or bit.band(util.PointContents(pos), waterContents) ~= 0

	local function CheckCandidate(candidate)
		local groundTrace = util.TraceHull({
			start = candidate,
			endpos = candidate - Vector(0, 0, groundDown),
			mins = footMins,
			maxs = footMaxs,
			filter = filter,
			mask = MASK_PLAYERSOLID,
			collisiongroup = COLLISION_GROUP_PLAYER
		})

		if groundTrace.StartSolid or groundTrace.AllSolid or not groundTrace.Hit or groundTrace.HitSky or groundTrace.HitNormal.z < 0.45 then return end

		local standPos = groundTrace.HitPos + groundLift
		local spaceTrace = util.TraceHull({
			start = standPos,
			endpos = standPos,
			mins = mins,
			maxs = maxs,
			filter = filter,
			mask = MASK_PLAYERSOLID,
			collisiongroup = COLLISION_GROUP_PLAYER
		})

		if spaceTrace.Hit or spaceTrace.StartSolid or spaceTrace.AllSolid then return end

		local pathTrace = util.TraceLine({
			start = pos,
			endpos = standPos + groundLift,
			filter = filter,
			mask = MASK_PLAYERSOLID,
			collisiongroup = COLLISION_GROUP_PLAYER
		})

		if pathTrace.Hit or pathTrace.StartSolid or pathTrace.AllSolid then return end

		local standingTrace = util.TraceHull({
			start = standPos,
			endpos = standPos,
			mins = mins,
			maxs = standingMaxs,
			filter = filter,
			mask = MASK_PLAYERSOLID,
			collisiongroup = COLLISION_GROUP_PLAYER
		})

		local crouchOnly = standingTrace.Hit or standingTrace.StartSolid or standingTrace.AllSolid
		return standPos, crouchOnly
	end

	local function CheckWaterCandidate(candidate)
		local pathTrace = util.TraceLine({
			start = pos,
			endpos = candidate,
			filter = filter,
			mask = MASK_PLAYERSOLID,
			collisiongroup = COLLISION_GROUP_PLAYER
		})

		if pathTrace.Hit or pathTrace.StartSolid or pathTrace.AllSolid then return end

		local function HullIsClear(origin, hullMaxs)
			local spaceTrace = util.TraceHull({
				start = origin,
				endpos = origin,
				mins = mins,
				maxs = hullMaxs,
				filter = filter,
				mask = MASK_PLAYERSOLID,
				collisiongroup = COLLISION_GROUP_PLAYER
			})

			return not (spaceTrace.Hit or spaceTrace.StartSolid or spaceTrace.AllSolid)
		end

		local standPos = candidate - Vector(0, 0, standingHeight * 0.5)
		if HullIsClear(standPos, standingMaxs) then return standPos, false end

		local crouchPos = candidate - Vector(0, 0, height * 0.5)
		if HullIsClear(crouchPos, maxs) then return crouchPos, true end
	end

	local function FindCandidate(check)
		local result, crouchOnly = check(pos)
		if result then return result, crouchOnly end

		local ring = 1
		while ring * step <= maxRadius do
			local distance = ring * step
			local samples = math.min(8 + ring * 2, 18)
			local phase = ring % 2 == 0 and math.pi / samples or 0

			for sample = 0, samples - 1 do
				local angle = phase + sample / samples * math.pi * 2
				local candidate = pos + Vector(math.cos(angle) * distance, math.sin(angle) * distance, 0)
				result, crouchOnly = check(candidate)
				if result then return result, crouchOnly end
			end

			ring = ring + 1
		end
	end

	local result, crouchOnly
	if inWater then
		result, crouchOnly = FindCandidate(CheckWaterCandidate)
		if result then return result, crouchOnly end
	end

	result, crouchOnly = FindCandidate(CheckCandidate)
	if result then return result, crouchOnly end
end
/*
local ent = Entity(1)
local ragdoll = ents.Create("prop_ragdoll")
ragdoll.Appearance = ent.Appearance
ragdoll:SetModel(ent:GetModel())
ragdoll:SetPos(ent:GetPos())
ragdoll:Spawn()
	hg.SafeSetCollisionGroup(ragdoll, COLLISION_GROUP_DEBRIS)
ent:SetRenderMode(RENDERMODE_NONE)
ent:SetNWEntity("huy",ragdoll)
ApplyAppearanceRagdoll(ent,ragdoll)
hook.Add("Think","ragdollShittt",function()
	local ragbonecount = ragdoll:GetBoneCount()
	for i = 0, ragbonecount - 1 do
		local bonename = ragdoll:GetBoneName(i)
		local boneent = ent:LookupBone(bonename)
		--[[ for _,name in ipairs(boneDamage) do
			if name==bonename and gotdamaged==true then return end
		end]]
		if boneent then
			local bonepos,boneang = ent:GetBonePosition(ent:TranslatePhysBoneToBone(i))
			if bonepos and boneang then
				local bonerag = ragdoll:LookupBone(bonename)
				if bonerag then
					if bonerag == 0 then bonepos = ent:GetPos() end
					local physobj = ragdoll:GetPhysicsObjectNum(bonerag)
					if IsValid(physobj) then
						local p = {}
						p.secondstoarrive = 0.01
						p.pos = bonepos
						p.angle = boneang
						p.maxangular = 650
						p.maxangulardamp = 500
						p.maxspeed = 45
						p.maxspeeddamp = 35
						p.teleportdistance = 0

						physobj:Wake()
						physobj:ComputeShadowControl(p)
					end
				end
			end
		end
	end
end)
*/
--[[local ents_FindInSphere = ents.FindInSphere
local sphereRadius = 25
hook.Add("Move","PushAwayRagdolls",function(ply, mv)
	do return end
	if not ply:Alive() or not hg.GetCurrentCharacter(ply):IsPlayer() then return end
    local sphereCenter = ply:GetPos()
    local entities = ents_FindInSphere(sphereCenter, sphereRadius)

    for _, ent in ipairs(entities) do
		if ent:GetCollisionGroup() == COLLISION_GROUP_WEAPON then
			for i = 0, ent:GetPhysicsObjectCount() - 1 do
				local physObj = ent:GetPhysicsObjectNum(i)
				local limbPos = physObj:GetPos()

				local pushDir = (limbPos - sphereCenter):GetNormalized()
				if limbPos:Distance(sphereCenter) < sphereRadius then
					physObj:ApplyForceCenter(pushDir * math.min(ply:GetVelocity():Length()/3,200) *  (physObj:GetMass()/5))
				end
				--ply:SetVelocity(-pushDir * 2)
			end
		end

		if not ent:IsRagdoll() then continue end
		ent.pushCooldown = ent.pushCooldown or 0
		if ent.pushCooldown < CurTime() then
			if ply:GetVelocity():Length() > 200 then
				--print(ply:EyeAngles()[1])
				if math.random(1,ply:EyeAngles()[1] < 20 and 3 or 10) == 2 then
					hg.LightStunPlayer(ply,2)
				else
					--ply:SetVelocity(-ply:GetVelocity())
					ply:SetVelocity(-ply:GetVelocity()*0.5)
				end
			end
		end
		ent.pushCooldown = CurTime() + 0.5
    end
end)]]

local mRandom = math.random
local function PushManagedRagdollAway(rag, awayDir, speed)
	if not IsValid(rag) then return end
	if awayDir:LengthSqr() <= 0.0001 then return end

	awayDir:Normalize()

	local physCount = rag.ZCPhysicsObjectCount or rag:GetPhysicsObjectCount()
	for i = 0, physCount - 1 do
		local phys = rag:GetPhysicsObjectNum(i)
		if IsValid(phys) then
			phys:AddVelocity(awayDir * speed)
		end
	end
end

hook.Add("Ragdoll Collide", "FallSounds", function(rag, data)
	if not IsValid(rag) then return end

	if not data.HitEntity:IsWorld() then return end
	if data.OurOldVelocity:LengthSqr() < 165000 or (rag.NextSND or 0) > data.DeltaTime then return end
	rag:EmitSound("player/falling_foley/fall_foley"..mRandom(13)..".wav", 60, mRandom(95, 115), 1, CHAN_AUTO)
	if mRandom(3) == 2 then
		rag:EmitSound("physics/flesh/flesh_impact_hard"..mRandom(6)..".wav", 55, mRandom(85, 105), 1, CHAN_AUTO)
	end

	--[[local ply = rag:GetNWEntity("ply")
	if IsValid(ply) and ply:Alive() and not ply.organism.otrub then
		local mul = math.Clamp(data.OurOldVelocity:LengthSqr() / 240000, 0.25, 1.2)
		ply:ViewPunch(AngleRand(-20 * mul, 20 * mul))
	end]]

	rag.NextSND = data.DeltaTime + 1
end)

local hg_corpse_settle_delay = ConVarExists("hg_corpse_settle_delay") and GetConVar("hg_corpse_settle_delay") or CreateConVar("hg_corpse_settle_delay", "10", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Delay before settled corpse ragdolls are put to sleep.", 0, 300)
local hg_corpse_sleep_velocity = ConVarExists("hg_corpse_sleep_velocity") and GetConVar("hg_corpse_sleep_velocity") or CreateConVar("hg_corpse_sleep_velocity", "16", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Maximum linear velocity for a corpse to be considered settled.", 0, 500)
local hg_corpse_sleep_ang_velocity = ConVarExists("hg_corpse_sleep_ang_velocity") and GetConVar("hg_corpse_sleep_ang_velocity") or CreateConVar("hg_corpse_sleep_ang_velocity", "35", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Maximum angular velocity for a corpse to be considered settled.", 0, 1000)
local hg_corpse_cleanup_max = ConVarExists("hg_corpse_cleanup_max") and GetConVar("hg_corpse_cleanup_max") or CreateConVar("hg_corpse_cleanup_max", "18", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Maximum amount of inactive corpse ragdolls before oldest ones start getting cleaned up. 0 disables corpse culling.", 0, 128)
local hg_corpse_cleanup_age = ConVarExists("hg_corpse_cleanup_age") and GetConVar("hg_corpse_cleanup_age") or CreateConVar("hg_corpse_cleanup_age", "45", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Minimum corpse age before the automatic ragdoll cleanup can remove it.", 0, 1800)
local hg_corpse_cleanup_player_radius = ConVarExists("hg_corpse_cleanup_player_radius") and GetConVar("hg_corpse_cleanup_player_radius") or CreateConVar("hg_corpse_cleanup_player_radius", "350", FCVAR_ARCHIVE + FCVAR_NOTIFY, "Corpses near living players are preserved by the automatic ragdoll cleanup.", 0, 5000)

timer.Create("hg_fake_ragdoll_bodyblock", 0.04, 0, function()
	return
end)

local function RagdollIsSettled(rag)
	local maxVelocitySqr = hg_corpse_sleep_velocity:GetFloat() ^ 2
	local maxAngularVelocitySqr = hg_corpse_sleep_ang_velocity:GetFloat() ^ 2

	for i = 0, rag:GetPhysicsObjectCount() - 1 do
		local phys = rag:GetPhysicsObjectNum(i)
		if not IsValid(phys) then continue end
		if phys:GetVelocity():LengthSqr() > maxVelocitySqr then return false end
		if phys:GetAngleVelocity():LengthSqr() > maxAngularVelocitySqr then return false end
	end

	return true
end

local function HasNearbyLivingPlayer(pos, radius)
	local radiusSqr = radius * radius

	for _, ply in ipairs(player.GetAll()) do
		if IsValid(ply) and ply:Alive() and ply:GetPos():DistToSqr(pos) <= radiusSqr then
			return true
		end
	end

	return false
end

local function SettleCorpseRagdoll(rag)
	hg.SetRagdollCollisionState(rag, hg.RagdollCollisionState.SETTLED)
end

timer.Create("hg_corpse_optimizer", 5, 0, function()
	local corpses = {}
	local now = CurTime()

	for _, rag in ipairs(ents.FindByClass("prop_ragdoll")) do
		if not IsValid(rag) then continue end

		rag.hg_corpseSpawnTime = rag.hg_corpseSpawnTime or now

		local isLive = hg.IsLiveManagedRagdoll(rag)
		local isInteracting = hg.IsRagdollCollisionInteracting(rag)
		if isLive or isInteracting then
			rag.hg_corpseLastActive = now
			hg.RefreshRagdollCollisionState(rag)
			continue
		end

		corpses[#corpses + 1] = rag

		local settleReference = math.max(rag.hg_corpseSpawnTime, rag.hg_corpseLastActive or 0)
		if (now - settleReference) >= hg_corpse_settle_delay:GetFloat() and RagdollIsSettled(rag) then
			SettleCorpseRagdoll(rag)
		else
			hg.RefreshRagdollCollisionState(rag, nil, true)
		end
	end

	local maxCorpses = math.max(hg_corpse_cleanup_max:GetInt(), 0)
	if maxCorpses <= 0 or #corpses <= maxCorpses then return end

	table.sort(corpses, function(a, b)
		return (a.hg_corpseSpawnTime or now) < (b.hg_corpseSpawnTime or now)
	end)

	local minAge = hg_corpse_cleanup_age:GetFloat()
	local keepRadius = hg_corpse_cleanup_player_radius:GetFloat()
	local toRemove = #corpses - maxCorpses

	for i = 1, #corpses do
		if toRemove <= 0 then break end

		local rag = corpses[i]
		if not IsValid(rag) then continue end
		if (now - (rag.hg_corpseSpawnTime or now)) < minAge then break end
		if HasNearbyLivingPlayer(rag:GetPos(), keepRadius) then continue end

		rag:Remove()
		toRemove = toRemove - 1
	end
end)

local hg_shitty_fake = CreateConVar("hg_shitty_fake", "1", FCVAR_ARCHIVE + FCVAR_NOTIFY, "enable shitty fake", 0, 1)
SetGlobalBool("hg_shitty_fake", hg_shitty_fake:GetBool())
cvars.AddChangeCallback("hg_shitty_fake", function(convar_name, value_old, value_new)
	SetGlobalBool("hg_shitty_fake", hg_shitty_fake:GetBool())
end)
