if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_base"
SWEP.PrintName = "Improvised Explosive Device"
SWEP.Instructions = "A handmade C4 explosive put in a small cardboard box. The detonator is an old nokia phone. Put the bomb in different objects for shrapnel or fire. LMB to place in an object, RMB to simply place the bomb. LMB to activate it after it's put."
SWEP.Category = "Weapons - Explosive"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Wait = 1
SWEP.Primary.Next = 0
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.HoldType = "normal"
if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/wep_jack_hmcd_ied")
	SWEP.IconOverride = "entities/zcity/weapon_traitor_ied.png"
	SWEP.BounceWeaponIcon = false
end

SWEP.Weight = 0
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Slot = 4
SWEP.SlotPos = 1
SWEP.WorkWithFake = true
SWEP.offsetVec = Vector(3, -3, 0)
SWEP.offsetAng = Angle(0, 0, 0)
SWEP.ModelScale = 0.4

SWEP.traceLen = 5

function SWEP:SetupDataTables()

	self:NetworkVar( "Bool", 0, "Planted" )
	if SERVER then
		self:SetPlanted(false)
	end
end

if SERVER then
	function SWEP:OnRemove() end
end

SWEP.ViewModel = ""

function SWEP:DrawWorldModel()
	if not IsValid(self:GetOwner()) then
		self:DrawWorldModel2()
	end
end

function SWEP:DrawWorldModel2()
	self.model = IsValid(self.model) and self.model or ClientsideModel(self.WorldModel)
	local WorldModel = self.model
	local owner = self:GetOwner()
	WorldModel:SetNoDraw(true)
	WorldModel:SetModelScale(self.ModelScale or 1)
	local renderGuy = hg.GetCurrentCharacter(owner)
	if IsValid(owner) then
		local offsetVec = self.offsetVec
		local offsetAng = self.offsetAng

		local boneid = renderGuy:LookupBone("ValveBiped.Bip01_R_Hand")
		if not boneid then return end
		local matrix = renderGuy:GetBoneMatrix(boneid)
		if not matrix then return end
		local newPos, newAng = LocalToWorld(offsetVec, offsetAng, matrix:GetTranslation(), matrix:GetAngles())

		WorldModel:SetPos(newPos)
		WorldModel:SetAngles(newAng)
		WorldModel:SetupBones()
	else
		WorldModel:SetPos(self:GetPos())
		WorldModel:SetAngles(self:GetAngles())
	end

	WorldModel:DrawModel()
end

function SWEP:SetHold(value)
	self:SetWeaponHoldType(value)
	self:SetHoldType(value)
	self.holdtype = value
end

function SWEP:Think()
	self:SetHold(self.HoldType)
end

function SWEP:GetEyeTrace()
	return hg.eyeTrace(self:GetOwner())
end

SWEP.BlastDis = 12
SWEP.BlastDamage = 350
SWEP.KABOOM = false

SWEP.SoundFar = {"iedins/ied_detonate_dist_01.wav","ied/ied_detonate_dist_02.wav","ied/ied_detonate_dist_03.wav"}
SWEP.Sound = {"ied/ied_detonate_01.wav", "ied/ied_detonate_02.wav", "ied/ied_detonate_03.wav"}
SWEP.SoundWater = "iedins/water/ied_water_detonate_01.wav"

local IED_SOUND_RADIUS_SQR = 4500 * 4500
local IED_NEARBY_ENTITY_CAP = 18
local IED_NEARBY_ENTITY_CAP_CROWDED = 12
local IED_NEARBY_ENTITY_CAP_EXTREME = 8
local IED_SHRAPNEL_SAMPLE_CAP = 96
local IED_SHRAPNEL_SAMPLE_CAP_CROWDED = 24
local IED_SHRAPNEL_SAMPLE_CAP_EXTREME = 12
local IED_SHRAPNEL_SLICE_TIME = 0.0008
local IED_CROWD_PLAYER_THRESHOLD = 10
local IED_CROWD_PLAYER_THRESHOLD_EXTREME = 16

local FireEnts = {
	["models/props_c17/oildrum001_explosive.mdl"] = true,
	["models/props_junk/gascan001a.mdl"] = true,
	["models/props_junk/propane_tank001a.mdl"] = true,
	["models/props_c17/canister02a.mdl"] = true,
	["models/props_c17/canister_propane01a.mdl"] = true,
	["models/props_c17/canister_propane01a.mdl"] = true,
	["models/props_junk/PropaneCanister001a.mdl"] = true
}

if CLIENT then
	local colWhite = Color(255, 255, 255, 255)
	local colblue = Color(40,40,160)
	local colred = Color(160,40,40)
	local lerpthing = 0
	function SWEP:DrawHUD()
		if GetViewEntity() ~= LocalPlayer() then return end
		if LocalPlayer():InVehicle() then return end
		local tr = self:GetEyeTrace()

		if not tr then return end
		local toScreen = tr.HitPos:ToScreen()
		local Size = math.max(math.min(1 - (tr and tr.Fraction or 0), 1), 0.1)
		local x, y = tr.HitPos:ToScreen().x, tr.HitPos:ToScreen().y
	
		lerpthing = Lerp(0.1, lerpthing, tr.Hit and 1 or 0)
		colWhite.a = 255 * Size * lerpthing
		surface.SetDrawColor(colWhite)
		surface.DrawRect(x - 25 * lerpthing * 0.1, y - 2.5, 50 * lerpthing * 0.1, 5)
		surface.DrawRect(x - 2.5, y - 25 * lerpthing * 0.1, 5, 50 * lerpthing * 0.1)

		if IsValid(tr.Entity) and not tr.Entity:IsPlayer() and not tr.Entity:IsRagdoll() and not self:GetPlanted() then
			local min, max = tr.Entity:GetModelBounds()
			local minmaxs = (max - min)
			local size = minmaxs[1] + minmaxs[2] + minmaxs[3]
			if size <= 15 then return end

			if tr.MatType == MAT_METAL then
				draw.SimpleText( "It will explode with shrapnel.", "HomigradFont", toScreen.x+3, toScreen.y + 25 + 32, color_black, TEXT_ALIGN_CENTER )
				draw.SimpleText( "It will explode with shrapnel.", "HomigradFont", toScreen.x, toScreen.y + 25 + 30, colblue, TEXT_ALIGN_CENTER )
			end

			if FireEnts[tr.Entity:GetModel()] then
				draw.SimpleText( "It will explode creating a fire.", "HomigradFont", toScreen.x+3, toScreen.y + 25 + 62, color_black, TEXT_ALIGN_CENTER )
				draw.SimpleText( "It will explode creating a fire.", "HomigradFont", toScreen.x, toScreen.y + 25 + 60, colred, TEXT_ALIGN_CENTER )
			end

			draw.SimpleText( "Plant into Object.", "HomigradFont", toScreen.x + 3, toScreen.y + 27, color_black, TEXT_ALIGN_CENTER )
			draw.SimpleText( "Plant into Object.", "HomigradFont", toScreen.x, toScreen.y + 25, color_white, TEXT_ALIGN_CENTER )
		elseif self:GetPlanted() then		
			local xrand,yrand = math.random(-1,1),math.random(-1,1)
			draw.SimpleText( "LMB to explode.", "HomigradFontMedium", toScreen.x + 2 + xrand, toScreen.y + 26 + yrand, color_black, TEXT_ALIGN_CENTER )
			draw.SimpleText( "LMB to explode.", "HomigradFontMedium", toScreen.x + xrand, toScreen.y + 25 + yrand, colred, TEXT_ALIGN_CENTER )
		end
	end
end

local function oldExplosionDisorientation(enta, tinnitus, disorientation)
	enta.organism.owner:AddTinnitus(tinnitus)
	enta.organism.disorientation = enta.organism.disorientation + (disorientation)

	net.Start("organism_send") --we send only disorientation (so as not to load no), and immediately
	local tbl = {}
	tbl.disorientation = enta.organism.disorientation
	tbl.shock = enta.organism.shock
	tbl.owner = enta.organism.owner
	net.WriteTable(tbl)
	net.WriteBool(true)
	net.WriteBool(false)
	net.WriteBool(false)
	net.WriteBool(true) --this little bitch is responsible for making it just blink and that’s it
	net.Send(enta.organism.owner)
end

function hg.ExplosionDisorientation(enta, tinnitus, disorientation)
	if not IsValid(enta) or not enta.organism or enta.organism.godmode then return end

	local owner = enta.organism.owner
	if not IsValid(owner) or not owner:IsPlayer() then return end

	if isfunction(owner.AddTinnitus) then
		owner:AddTinnitus(tinnitus)
	end
	enta.organism.disorientation = (tonumber(enta.organism.disorientation) or 0) + (tonumber(disorientation) or 0)

	net.Start("organism_send", true)
	local tbl = {}
	tbl.disorientation = enta.organism.disorientation
	tbl.shock = enta.organism.shock or 0
	tbl.owner = owner
	net.WriteTable(tbl)
	net.WriteBool(true)
	net.WriteBool(false)
	net.WriteBool(false)
	net.WriteBool(true)
	net.Send(owner)
end

function SWEP:CreateFake() end

local function sendIEDFarSound(self, ent, pos)
	local recipients = {}

	for _, ply in ipairs(player.GetHumans()) do
		if IsValid(ply) and ply:GetPos():DistToSqr(pos) <= IED_SOUND_RADIUS_SQR then
			recipients[#recipients + 1] = ply
		end
	end

	if #recipients == 0 then return end

	net.Start("projectileFarSound", true)
		net.WriteString(table.Random(self.Sound))
		net.WriteString(table.Random(self.SoundFar))
		net.WriteVector(pos)
		net.WriteEntity(ent)
		net.WriteBool(ent:WaterLevel() > 0)
		net.WriteString(self.SoundWater)
	net.Send(recipients)
end

local function ExplodeTheItem(self,ent)
	if not IsValid(ent) then self:Remove() return end
	if ent:IsPlayer() then self:Remove() return end -- a player entity must never be removed

	local ent = ent
	local body

	if ent.lodged then -- stuck in someone, so put the hidden item back where it sticks out
		for owner, org in pairs(hg.organism.list) do
			for i, lodged in ipairs(org.LodgedEntities or {}) do
				if lodged.bomb ~= ent or not IsValid(owner) then continue end

				body = hg.GetCurrentCharacter(owner)
				local mat = body:GetBoneMatrix(body:TranslatePhysBoneToBone(lodged.PhysBoneID))
				ent:SetPos((LocalToWorld(lodged.OffsetPos, lodged.OffsetAng, mat:GetTranslation(), mat:GetAngles())))
				ent:SetParent(body)
				table.remove(org.LodgedEntities, i)
				owner.fullsend = true
				break
			end
		end

		if not body then ent:Remove() self:Remove() return end -- the body is gone

		ent.lodged = nil
		ent:SetNoDraw(false)
	end

	ent.removed = true -- too late to pick it up

	local EntPos = ent:GetPos() + ent:OBBCenter()
	self.KABOOM = true
	local BlastDamage = self.BlastDamage
	local BlastDis = self.BlastDis
	local owner = self:GetOwner()
	local nearbyPlayers = 0
	;(body or ent):EmitSound("nokia.mp3",55,100,1,CHAN_AUTO)

	for _, ply in ipairs(player.GetHumans()) do
		if IsValid(ply) and ply:GetPos():DistToSqr(EntPos) <= (600 * 600) then
			nearbyPlayers = nearbyPlayers + 1
		end
	end

	local nearbyEntityCap = IED_NEARBY_ENTITY_CAP
	local shrapnelSampleCap = IED_SHRAPNEL_SAMPLE_CAP

	if nearbyPlayers >= IED_CROWD_PLAYER_THRESHOLD_EXTREME then
		nearbyEntityCap = IED_NEARBY_ENTITY_CAP_EXTREME
		shrapnelSampleCap = IED_SHRAPNEL_SAMPLE_CAP_EXTREME
	elseif nearbyPlayers >= IED_CROWD_PLAYER_THRESHOLD then
		nearbyEntityCap = IED_NEARBY_ENTITY_CAP_CROWDED
		shrapnelSampleCap = IED_SHRAPNEL_SAMPLE_CAP_CROWDED
	end

	timer.Simple(0.4,function()
		if not IsValid(ent) then return end
		if body then EntPos = ent:GetPos() end
		timer.Simple(0.1,function()
			if not IsValid(self) or not IsValid(ent) then return end
			sendIEDFarSound(self, ent, EntPos)

			if self:WaterLevel() == 0 then
				ParticleEffect("pcf_jack_groundsplode_medium",ent:GetPos(),-vector_up:Angle())
			else
				local effectdata = EffectData()
				effectdata:SetOrigin(ent:GetPos())
				effectdata:SetScale(3)
				effectdata:SetNormal(-ent:GetAngles():Forward())
				util.Effect("eff_jack_genericboom", effectdata)
			end
			hg.ExplosionEffect(EntPos, BlastDis / 0.2, 80)

			local mat = ent:GetMaterialType()
			if mat == MAT_METAL then
				local Poof=EffectData()
				Poof:SetOrigin(EntPos)
				Poof:SetScale(1)
				util.Effect("eff_jack_hmcd_shrapnel",Poof,true,true)
			end
		end)

		timer.Simple(0.2,function()
			if not IsValid(self) then return end
			if not IsValid(ent) then self:Remove() return end
			util.BlastDamage(self, IsValid(self:GetOwner()) and self:GetOwner() or self, EntPos, BlastDis / 0.01905, BlastDamage * 0.1) --This function is complete crap by the way. hits through any props...
			
			local dis = BlastDis / 0.01905
			local disorientation_dis = 10 / 0.01905
			local processedNearby = 0
			for _, enta in ipairs(ents.FindInSphere(EntPos, disorientation_dis)) do
				processedNearby = processedNearby + 1
				if processedNearby > nearbyEntityCap then break end
				local tracePos = enta:IsPlayer() and (enta:GetPos() + enta:OBBCenter()) or enta:GetPos()
				local tr = hg.ExplosionTrace(EntPos, tracePos, {ent, enta ~= body and body or nil})

				local phys = enta:GetPhysicsObject()
				local force = (enta:GetPos() - EntPos)
				local len = force:Length()
				force:Normalize()
				local frac = math.Clamp((disorientation_dis - len) / disorientation_dis, 0.1, 1)  
				local physics_frac = math.Clamp((dis - len) / dis, 0.5, 1)  
				local forceadd = force * physics_frac * 50000  

				if enta.organism then
					local behindwall = tr.Entity != enta and tr.MatType != MAT_GLASS
					if IsValid(enta.organism.owner) and enta.organism.owner:IsPlayer() and not behindwall then
						hg.ExplosionDisorientation(enta, 5 * frac * 1.5, 6 * frac * 1.5)
						hg.RunZManipAnim(enta.organism.owner, "shieldexplosion")
					end
				end

				if len > dis then continue end
				if tr.Entity != enta then 					
					if IsValid(phys) then
						phys:ApplyForceCenter((forceadd/20) + vector_up * math.random(500,550))
					end

					continue
				end

				if enta:IsPlayer() then
					hg.AddForceRag(enta, 0, forceadd * 0.5, 0.5)
					hg.AddForceRag(enta, 1, forceadd * 0.5, 0.5)

					hg.LightStunPlayer(enta)
				end

				if not IsValid(phys) then continue end
				hg.BlastPush(enta, forceadd)
			end

			--hgWreckBuildings(ent, EntPos, BlastDamage / 400, BlastDis/8, false)
			hgBlastDoors(ent, EntPos, BlastDamage / 400, BlastDis/8, false)
			util.ScreenShake( EntPos, 45, 225, 2.5, 3000 )

			if FireEnts[ent:GetModel()] then
				local Tr = util.QuickTrace(EntPos, -vector_up*500, {EntPos})
				local fire = CreateVFire(game.GetWorld(), Tr.HitPos, Tr.HitNormal, 300, Ent)
				if IsValid(fire) then
					fire:ChangeLife(300)
				end
			end

			local mat = ent:GetMaterialType()
			if mat == MAT_METAL then
				local co = coroutine.create(function()
					local phys = ent:GetPhysicsObject()
					if not IsValid(phys) then
						ent.ShrapnelDone = true
						return
					end

					local rawSampleCount = math.Round(phys:GetMass() * 50)
					local sampleCount = math.min(rawSampleCount, shrapnelSampleCap)

					for i = 1, sampleCount do
							local shrapnelStart = SysTime()

							local dir = VectorRand(-1,1):GetNormalized()--vector_up
							dir[3] = dir[3] > 0 and math.abs(dir[3] - 0.5) or -math.abs(dir[3] + 0.5)
							dir:Normalize()

							local Tr = util.QuickTrace(EntPos, dir * 205, ent)

							if Tr.Hit and !Tr.HitSky and !Tr.HitWorld then
								local bullet = {}
								bullet.Dir = dir
								bullet.Src = EntPos
								bullet.Force = 0.01
								bullet.Damage = BlastDamage
								bullet.AmmoType = "Metal Debris"
								bullet.Attacker = IsValid(owner) and owner or ent
								bullet.Distance = 205
								bullet.DisableLagComp = true
								bullet.Filter = {ent}
								bullet.Penetration = 4
								--bullet.Spread = vecCone * i / self.Fragmentation
								ent:FireLuaBullets(bullet, true)
							end

							if (SysTime() - shrapnelStart) > IED_SHRAPNEL_SLICE_TIME then
								coroutine.yield()
							end
					end

					ent.ShrapnelDone = true
				end)

				local ok, err = coroutine.resume(co)
				if not ok then
					ErrorNoHalt(string.format("[weapon_traitor_ied] shrapnel coroutine failed: %s\n", tostring(err)))
					ent:Remove()
					if IsValid(self) then
						self:Remove()
					end
					return
				end

				local index = ent:EntIndex()

				if IsValid(self) then
					self:Remove()
				end

				timer.Create("IEDCheck_" .. index, 0.01, 0, function()
					local ok, err = coroutine.resume(co)
					if not ok and not ent.ShrapnelDone then
						ErrorNoHalt(string.format("[weapon_traitor_ied] shrapnel timer failed: %s\n", tostring(err)))
						if IsValid(ent) then
							ent:Remove()
						end
						timer.Remove("IEDCheck_" .. index)
						return
					end

					if ent.ShrapnelDone then
						ent:Remove()
						timer.Remove("IEDCheck_" .. index)
					end
				end)
			end

			if IsValid(self) then
				self:Remove()
			end

			if mat != MAT_METAL then
				ent:Remove()
			end
		end)
	end)
end

function SWEP:CanSecondaryAttack()
	return IsValid(self:GetOwner()) and not hg.GetCurrentCharacter(self:GetOwner()):IsRagdoll()
end

function SWEP:SecondaryAttack(calledFrom)
	if SERVER then
		if not calledFrom then
			if not self:CanSecondaryAttack() then
				return
			end
		end
		if not self.Planted then
			local Owner = self:GetOwner()
			local Tr = self:GetEyeTrace()

			local bomb = ents.Create("prop_physics")
			bomb:SetModel("models/props_junk/cardboard_jox004a.mdl")
			bomb:SetPos(Tr.HitPos + Tr.HitNormal * 4)
			bomb:SetModelScale(0.4)
			bomb:Spawn()
			bomb:Activate()

			if IsValid(bomb:GetPhysicsObject()) then
				bomb:GetPhysicsObject():SetMass(20)
			end

			self.Planted = true
			self.HaveTheBomb = bomb

			self.WorldModel = "models/saraphines/insurgency explosives/ied/insurgency_ied_phone.mdl"

			net.Start("ied_have_the_bomb")
			net.WriteEntity(self)
			net.Broadcast()

			Owner:EmitSound("snd_jack_hmcd_bombrig.wav",60,100,1,CHAN_AUTO)
			self.nextattackhuy = CurTime() + 2
			self:SetPlanted(true)
		end
	end
end

function SWEP:Initialize()
	self:SetHold(self.HoldType)
	self.Planted = false
	self.HaveTheBomb = false
	self.WorldModel = "models/props_junk/cardboard_jox004a.mdl"
end

if CLIENT then
	net.Receive("ied_have_the_bomb",function(len)
		local self = net.ReadEntity()
		if not IsValid(self) then return end

		self.WorldModel = "models/saraphines/insurgency explosives/ied/insurgency_ied_phone.mdl"
		if IsValid(self.model) then
			self.model:Remove()
			self.model = nil
		end
		self.model = ClientsideModel(self.WorldModel or "models/saraphines/insurgency explosives/ied/insurgency_ied_phone.mdl")
		if IsValid(self.model) then
			self.model:SetSkin(1)
		end
		self.offsetVec = Vector(5, 0.5, -15)
		self.offsetAng = Angle(0, 70, 180)
		self.ModelScale = 1
	end)

	function SWEP:PrimaryAttack()
	end
end

if SERVER then
	util.AddNetworkString("ied_primary_attack")
	util.AddNetworkString("ied_have_the_bomb")
	SWEP.nextattackhuy = 0
	SWEP.PlantedOnSelf = false

	function SWEP:PrimaryAttack()
		self:AttackHuy()
	end
	function SWEP:AttackHuy()
		if not (self.Planted or self.HaveTheBomb or self.PlantedOnSelf) then
			local Owner = self:GetOwner()
			local Tr = self:GetEyeTrace()

			local target = Tr.Entity
			-- never plant into something alive or a body: detonating removes the entity
			if IsValid(target) and not (target:IsPlayer() or target:IsNPC() or target:IsNextBot() or target:IsRagdoll())
				and IsValid(target:GetPhysicsObject()) and target:GetPhysicsObject():GetMass() < 500 then
				local min, max = Tr.Entity:GetModelBounds()
				local minmaxs = (max - min)
				local size = minmaxs[1] + minmaxs[2] + minmaxs[3]
				if size <= 15 then return end

				local bomb = Tr.Entity
				--bomb:GetPhysicsObject():SetMass(bomb:GetPhysicsObject():GetMass()+20)

				self.Planted = true
				self.HaveTheBomb = bomb
				bomb.bombowner = self

				self.WorldModel = "models/saraphines/insurgency explosives/ied/insurgency_ied_phone.mdl"

				net.Start("ied_have_the_bomb")
				net.WriteEntity(self)
				net.Broadcast()

				Owner:EmitSound("snd_jack_hmcd_bombrig.wav",50,100,1,CHAN_AUTO)
				self:SetNextPrimaryFire(CurTime()+2)
				self.nextattackhuy = CurTime() + 2
				self:SetPlanted(true)
				return
			elseif hg.GetCurrentCharacter(Owner):IsRagdoll() then
				self:SecondaryAttack(true)
				return
			end
		end

		if (self.nextattackhuy or 0) <= CurTime() and (self.Planted or self.HaveTheBomb or self.PlantedOnSelf) and not self.KABOOM then
			if self.PlantedOnSelf then
				ExplodeTheItem(self, self:GetOwner())
			else
				ExplodeTheItem(self, self.HaveTheBomb)
			end
			self:EmitSound("keypad"..math.random(1,3)..".mp3",55)
			self.HaveTheBomb = nil
		end
	end


	function SWEP:Reload() -- hell nah
		--if not self.Planted and not self.PlantedOnSelf then
		--	local Owner = self:GetOwner()
--
		--	self.PlantedOnSelf = true
--
--
		--	self.WorldModel = "models/saraphines/insurgency explosives/ied/insurgency_ied_phone.mdl"
--
		--	net.Start("ied_have_the_bomb")
		--	net.WriteEntity(self)
		--	net.Broadcast()
--
		--	Owner:EmitSound("snd_jack_hmcd_bombrig.wav",50,100,1,CHAN_AUTO)
--
		--	self.Planted = true
--
--
		--	timer.Simple(5, function()
		--		if IsValid(self) and IsValid(Owner) and self.PlantedOnSelf then
		--			ExplodeTheItem(self, Owner)
		--		end
		--	end)
--
		--	self:SetNextPrimaryFire(CurTime() + 2)
		--end
	end
end
