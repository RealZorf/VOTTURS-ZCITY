if SERVER then AddCSLuaFile() end
SWEP.Base = "weapon_tpik_base"
SWEP.PrintName = "Duct Tape"
SWEP.Instructions = "Reinforced duct tape, useful if you're a terrorist and want to take someone prisoner. It is also useful for creating barricades. RMB on a downed person's mouth to tape it shut."
SWEP.Category = "ZCity Other"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.Ammo = "none"
SWEP.Primary.DefaultClip = 0
SWEP.Primary.ClipSize = 0

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.ClipSize = 0
SWEP.Primary.Automatic = true

--__settings__--
SWEP.fastHitAllow = false
SWEP.HoldType = "slam"
SWEP.DamageType = DMG_CLUB
SWEP.Penetration = 2
SWEP.traceOffsetAng = Angle(70, -5, 0)
SWEP.traceOffsetVec = Vector(3, .5, 0)
SWEP.traceLen = 12
SWEP.offsetVec = Vector(4, -3.5, -1.5)
SWEP.offsetAng = Angle(90, 180, 0)
SWEP.HitSound = "Flesh.ImpactHard"
SWEP.HitSound2 = "Flesh.ImpactHard"
SWEP.HitWorldSound = "Flesh.ImpactHard"
SWEP.r_forearm = Angle(0, 15, 0)
SWEP.r_upperarm = Angle(5, -60, 15)
SWEP.r_hand = Angle(0, 0, 0)
SWEP.l_forearm = Angle(0, 0, 0)
SWEP.l_upperarm = Angle(0, 0, 0)

SWEP.weaponInvCategory = false
SWEP.DeploySnd = "physics/body/body_medium_impact_soft5.wav"
SWEP.HolsterSnd = ""
SWEP.modeNames = {
	[true] = "huy",
	[false] = "chlen"
}

SWEP.sprint_ang = Angle(20, 0, 0)
SWEP.sprint_pos = Vector(-5, 0, -5)
local clr, mat = Color(100, 100, 100, 255), "models/shiny"
function SWEP:Initialize()
	--self:SetModelScale(0.15)
	--self:SetColor(clr)
	--self:SetMaterial(mat)
	self:Activate()
	if IsValid(self:GetPhysicsObject()) then self:GetPhysicsObject():SetMass(5) end
end

function SWEP:InitializeAdd()
	--self:PhysicsInit(SOLID_VPHYSICS)
end

function SWEP:OwnerChanged()
	--self:SetModelScale(0.15)
	--self:SetColor(clr)
	--self:SetMaterial(mat)
	self:Activate()
	self:SetHoldType(self.HoldType)
	if IsValid(self:GetPhysicsObject()) then self:GetPhysicsObject():SetMass(5) end
end

if CLIENT then
	SWEP.WepSelectIcon = Material("vgui/wep_jack_hmcd_ducttape")
	SWEP.IconOverride = "entities/zcity/weapon_ducttape.png"
	SWEP.BounceWeaponIcon = false
end

--
SWEP.ViewModel = ""
SWEP.WorldModel = "models/distac/scotch.mdl"
SWEP.WorldModelReal = "models/distac/weapon/scotchanim.mdl"
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Slot = 4
SWEP.SlotPos = 1
SWEP.WorkWithFake = false
SWEP.angHold = Angle(0, 0, 0)
SWEP.UnTapeables = {MAT_SAND, MAT_SLOSH, MAT_SNOW}
SWEP.TapeAmount = 100
SWEP.AnimList = {
	["start"] = {"start", 2.5, false},
	["stop"] = {"start", 1, false},
}

SWEP.setlh = true
SWEP.setrh = true
SWEP.HoldPos = Vector(8, 0.2, -25)
SWEP.HoldAng = Angle(0, 0, 0)
SWEP.ViewBobCamBase = "ValveBiped.Bip01_R_UpperArm"
SWEP.ViewBobCamBone = "ValveBiped.Bip01_R_Hand"
SWEP.ViewPunchDiv = 120
game.AddDecal("hmcd_jackatape", "decals/mat_jack_hmcd_ducttape")

function SWEP:SetupDataTables()
	self:NetworkVar("Int", 0, "TapeAmount")
	self:SetTapeAmount(self.TapeAmount)
	self:NetworkVar("Float", 0, "Holding")
end

function SWEP:GetEyeTrace()
	return hg.eyeTrace(self:GetOwner())
end

--function SWEP:DrawWorldModel()
--	self.model = IsValid(self.model) and self.model or ClientsideModel(self.WorldModel)
--	local WorldModel = self.model
--	local owner = self:GetOwner()
--	WorldModel:SetNoDraw(true)
--	--WorldModel:SetModelScale(0.15)
--	if IsValid(owner) then
--		local offsetVec = self.offsetVec
--		local offsetAng = self.offsetAng
--		local boneid = owner:LookupBone(((owner.organism and owner.organism.rarmamputated) or (owner.zmanipstart ~= nil and owner.zmanipseq == "interact" and not owner.organism.larmamputated)) and "ValveBiped.Bip01_L_Hand" or "ValveBiped.Bip01_R_Hand")
--		if not boneid then return end
--		local matrix = owner:GetBoneMatrix(boneid)
--		if not matrix then return end
--		local newPos, newAng = LocalToWorld(offsetVec, offsetAng, matrix:GetTranslation(), matrix:GetAngles())
--		WorldModel:SetPos(newPos)
--		WorldModel:SetAngles(newAng)
--		WorldModel:SetupBones()
--	else
--		WorldModel:SetPos(self:GetPos())
--		WorldModel:SetAngles(self:GetAngles())
--	end
--
----WorldModel:SetColor(clr) -- doesn't work at all
--	--WorldModel:SetMaterial(mat)
--	
--	WorldModel:DrawModel()
--end

local bone, name
function SWEP:BoneSet(lookup_name, vec, ang)
	if IsValid(self:GetOwner()) and not self:GetOwner():IsPlayer() then return end
	hg.bone.Set(self:GetOwner(), lookup_name, vec, ang)
end

local lang1, lang2 = Angle(0, -10, 0), Angle(0, 10, 0)
function SWEP:Animation()
	if self:GetOwner().zmanipstart ~= nil and not self:GetOwner().organism.larmamputated then return end
	local hold = self:GetHolding()
	self:BoneSet("r_upperarm", vector_origin, Angle(0, -10 - hold / 1.5, 10))
	self:BoneSet("r_forearm", vector_origin, Angle(0, hold / 1, 0))
	self:BoneSet("l_upperarm", vector_origin, lang1)
	self:BoneSet("l_forearm", vector_origin, lang2)
end

function SWEP:Think()
	local owner = self:GetOwner()
	if IsValid(owner) and owner:KeyDown(IN_ATTACK) then return end
	self:SetHolding(math.max(self:GetHolding() - 1, 25))
	self:PlayAnim('start', 0)
end

function SWEP:CustomTiming()
	self.lasttapeamount = self.lasttapeamount or self:GetTapeAmount()
	if self:GetTapeAmount() < self.lasttapeamount then
		self.LerpedHolding = 0.25
		self.lasttapeamount = self:GetTapeAmount()
	end

	self.LerpedHolding = math.Clamp(LerpFT(0.01, self.LerpedHolding or 0, self:GetHolding() / 100), 0, 0.68)
	self.setlh = not (self.LerpedHolding <= 0.26)
	return self.LerpedHolding
end

if CLIENT then
	local Mat = Material("vgui/wep_jack_hmcd_ducttape")
	local mul = 1
	function SWEP:DrawHUD()
		surface.SetDrawColor(0, 0, 0)
		surface.SetMaterial(Mat)
		surface.DrawTexturedRect(ScrW() - 352.5, ScrH() - 252.5, 306, 156)
		surface.SetDrawColor(255, 255, 255, 255)
		surface.SetMaterial(Mat)
		mul = Lerp(FrameTime() * 15, mul, (self:GetTapeAmount() + 10) / 100)
		surface.DrawTexturedRectUV(ScrW() - 350, ScrH() - 250, 300 * mul, 150, 0, 0, 1 * mul, 1)
		local Owner = self:GetOwner()
		local toScreen = self:GetEyeTrace().HitPos:ToScreen()
		for i = 1, 10 do
			surface.DrawCircle(toScreen.x, toScreen.y, 55 - i, 155 - i * 15, 155 - i * 15, 155 - i * 15, 205)
		end
	end
end

local function BindObjects(ent1, pos1, ent2, pos2, power, bone1, bone2)
	if not ent1:IsWorld() then ent1.DuctTape = ent1.DuctTape or {} end
	if not ent2:IsWorld() then ent2.DuctTape = ent2.DuctTape or {} end

	local entry1 = ent1.DuctTape and ent1.DuctTape[bone1]
	local entry2 = ent2.DuctTape and ent2.DuctTape[bone2]
	local existing = entry1 or entry2
	if istable(existing) and IsValid(existing[1]) then
		local strength = math.max(entry1 and entry1[2] or 0, entry2 and entry2[2] or 0, 1) + 1
		local impactState = entry1 and entry1.ImpactState or entry2 and entry2.ImpactState or {}
		entry1 = entry1 or existing
		entry2 = entry2 or existing
		entry1[2] = strength
		entry2[2] = strength
		entry1.ImpactState = impactState
		entry2.ImpactState = impactState
		if ent1.DuctTape then ent1.DuctTape[bone1] = entry1 end
		if ent2.DuctTape then ent2.DuctTape[bone2] = entry2 end

		local forceLimit = tonumber(existing[1]:GetInternalVariable("forcelimit")) or 3000
		existing[1]:SetKeyValue("forcelimit", tostring(forceLimit + 3000))
		return strength
	end

	if ent1.DuctTape then ent1.DuctTape[bone1] = nil end
	if ent2.DuctTape then ent2.DuctTape[bone2] = nil end
	local weld = not ent1:IsRagdoll() and not ent2:IsRagdoll() and constraint.Rope(ent1, ent2, 0, 0, ent1:WorldToLocal(pos1), ent2:WorldToLocal(pos2), (pos1 - pos2):Length(), -.1, 3000, 0, "", false) or constraint.Weld(ent1, ent2, bone1, bone2, 9000, false, false)
	if not IsValid(weld) then return 0 end

	local entry = {weld, 1}
	entry.ImpactState = {}
	if ent1.DuctTape then ent1.DuctTape[bone1] = entry end
	if ent2.DuctTape then ent2.DuctTape[bone2] = entry end
	weld:CallOnRemove("removefromtbl", function()
		if ent1.DuctTape and ent1.DuctTape[bone1] == entry then ent1.DuctTape[bone1] = nil end
		if ent2.DuctTape and ent2.DuctTape[bone2] == entry then ent2.DuctTape[bone2] = nil end
	end)

	return 1
end

function hgCheckDuctTapeObjects(ent1)
	if not ent1.DuctTape then return end
	return (ent1.DuctTape and ent1.DuctTape[0] and #ent1.DuctTape[0]) or 0
end

local function GetTapeImpactDamage(dmgInfo)
	local damage = math.max(dmgInfo:GetDamage(), 0)
	if damage < 3 then return 0 end

	if dmgInfo:IsDamageType(DMG_BLAST) then
		return math.min(damage * 1.4, 120)
	elseif dmgInfo:IsDamageType(DMG_CLUB) or dmgInfo:IsDamageType(DMG_SLASH) or dmgInfo:IsDamageType(DMG_CRUSH) or dmgInfo:IsDamageType(DMG_VEHICLE) then
		return math.min(damage, 80)
	elseif dmgInfo:IsBulletDamage() or dmgInfo:IsDamageType(DMG_BUCKSHOT) then
		return math.min(damage * 0.8, 80)
	end

	return 0
end

local function ClearDuctTapeConstraint(ent, key, entry)
	if not istable(entry) then return end

	local weld = entry[1]
	local ent1 = IsValid(weld) and weld.Ent1 or nil
	local ent2 = IsValid(weld) and weld.Ent2 or nil
	entry[2] = 0

	if IsValid(weld) then weld:Remove() end

	for _, endpoint in pairs({ent, ent1, ent2}) do
		if not IsValid(endpoint) or not endpoint.DuctTape then continue end

		for endpointKey, endpointEntry in pairs(endpoint.DuctTape) do
			if endpointEntry == entry or (istable(endpointEntry) and endpointEntry[1] == weld) then
				endpoint.DuctTape[endpointKey] = nil
			end
		end
	end

	if IsValid(ent) and ent.DuctTape and ent.DuctTape[key] == entry then
		ent.DuctTape[key] = nil
	end
end

local function FindTapeImpactEntry(ent)
	if not ent.DuctTape then return end

	for key, entry in pairs(ent.DuctTape) do
		if istable(entry) and (entry[2] or 0) > 0 then
			return key, entry
		end
	end
end

if SERVER then
	hook.Add("PostEntityTakeDamage", "DuctTapeBreakFromDamage", function(ent, dmgInfo, tookDamage)
		if not IsValid(ent) then return end

		local impactDamage = GetTapeImpactDamage(dmgInfo)
		if impactDamage <= 0 then return end
		local impactPos = dmgInfo:GetDamagePosition()
		if impactPos == vector_origin then impactPos = ent:WorldSpaceCenter() end

		if isnumber(ent.LockedDoor) then
			ent.LockedDoor = ent.LockedDoor - impactDamage
			if ent.LockedDoor <= 0 then
				ent.LockedDoor = nil
				if not ent.LockedDoorNail and not ent.LockedDoorMap then ent:Fire("unlock", "", 0) end
				sound.Play("tapetear.mp3", impactPos, 65, 100)
			end
		end

		local key, entry = FindTapeImpactEntry(ent)
		if not entry then return end

		local impactState = entry.ImpactState or entry
		impactState.Damage = (impactState.Damage or 0) + impactDamage
		if impactState.Damage < math.max(entry[2] or 1, 1) * 30 then return end

		ClearDuctTapeConstraint(ent, key, entry)
		sound.Play("tapetear.mp3", impactPos, 65, 100)
	end)

	hook.Add("Should Fake Up", "DuctTaped", function(ply)
		if ply and IsValid(ply.FakeRagdoll) then
			local dtape = ply.FakeRagdoll.DuctTape
			if dtape then
				for i, tbl in pairs(dtape) do
					if tbl[2] > 0 then
						tbl[2] = tbl[2] - 0.2
						ply.FakeRagdoll:EmitSound("tape_friction" .. math.random(3) .. ".mp3", 65)
						if tbl[2] <= 0 then
							if IsValid(tbl[1]) then
								tbl[1]:Remove()
								tbl[1] = nil
							end

							dtape[i] = nil
						end

						break
					end
				end

				if table.Count(dtape) > 0 then
					ply.fakecd = CurTime() + 1
					return false
				end
			end
		end
	end)
end

function SWEP:FindObjects()
	local Owner = self:GetOwner()
	local Pos, Vec, GotOne, Tries, TrOne, TrTwo = select(1, hg.eye(Owner)), Owner:GetAimVector(), false, 0, nil, nil
	while not GotOne and (Tries < 100) do
		local Tr = util.QuickTrace(Pos - Vec * 10, Vec * 60, {Owner})
		local FindBone = util.QuickTrace(Pos, Vec * 60, {Owner})
		if Tr.Hit and not Tr.HitSky and not table.HasValue(self.UnTapeables, Tr.MatType) then
			GotOne = true
			TrOne = Tr
			TrOne.PhysicsBone = FindBone.PhysicsBone
		end

		Tries = Tries + 1
	end

	if GotOne then
		GotOne = false
		Tries = 0
		while not GotOne and (Tries < 100) do
			local Tr = util.QuickTrace(Pos - Vec * 10, Vec * 60 + VectorRand() * 1, {Owner, TrOne.Entity})
			local FindBone = util.QuickTrace(Pos, Vec * 60, {Owner, TrOne.Entity})
			if Tr.Hit and not Tr.HitSky and not table.HasValue(self.UnTapeables, Tr.MatType) and (Tr.Entity ~= TrOne.Entity) then
				GotOne = true
				TrTwo = Tr
				TrTwo.PhysicsBone = FindBone.PhysicsBone
			end

			Tries = Tries + 1
		end
	end

	if TrOne and TrTwo and not (TrOne.Entity.organism and TrOne.Entity.organism.godmode or TrTwo.Entity.organism and TrTwo.Entity.organism.godmode) then
		return true, TrOne, TrTwo
	else
		return false, nil, nil
	end
end

function SWEP:PrimaryAttack()
	local Owner = self:GetOwner()
	if Owner:KeyDown(IN_SPEED) then return end
	if not hg.CanUseLeftHand(Owner) or not hg.CanUseRightHand(Owner) then return end

	if SERVER then
		if not self.TapeAmount then self.TapeAmount = 100 end
		local Go, TrOne, TrTwo = self:FindObjects()
		self:SetHolding(math.Clamp(self:GetHolding() + 1, 25, 100))
		if Go then
			if self:GetHolding() < 100 then return end
			local DoorSealed = false
			if hgIsDoor(TrOne.Entity) then
				DoorSealed = true
				if not DoorIsOpen(TrOne.Entity) then
					if not TrOne.Entity.LockedDoor then TrOne.Entity.LockedDoorMap = true end
				else
					TrOne.Entity.LockedDoorMap = false
				end

				TrOne.Entity:Fire("lock", "", 0)
				TrOne.Entity.LockedDoor = self.TapeAmount
			end

			if hgIsDoor(TrTwo.Entity) then
				DoorSealed = true
				if not DoorIsOpen(TrTwo.Entity) then
					if not TrTwo.Entity.LockedDoor then TrTwo.Entity.LockedDoorMap = true end
				else
					TrTwo.Entity.LockedDoorMap = false
				end

				TrTwo.Entity:Fire("lock", "", 0)
				TrTwo.Entity.LockedDoor = self.TapeAmount
			end

			if DoorSealed then
				self.TapeAmount = self.TapeAmount - 100
				self:SetTapeAmount(self.TapeAmount)
				sound.Play("snd_jack_hmcd_ducttape.wav", TrOne.HitPos, 65, math.random(80, 120))
				Owner:SetAnimation(PLAYER_ATTACK1)
				Owner:ViewPunch(Angle(3, 0, 0))
				self:SprayDecals()
				Owner:PrintMessage(HUD_PRINTCENTER, "Door Sealed")
				timer.Simple(.1, function() if IsValid(self) and self.TapeAmount <= 0 then self:Remove() end end)
				self:SetHolding(25)
			else
				local Strength = BindObjects(TrOne.Entity, TrOne.HitPos, TrTwo.Entity, TrTwo.HitPos, 2, TrOne.PhysicsBone, TrTwo.PhysicsBone)
				if not self.TapeAmount then self.TapeAmount = 100 end
				self.TapeAmount = self.TapeAmount - 10
				self:SetTapeAmount(self.TapeAmount)
				sound.Play("snd_jack_hmcd_ducttape.wav", TrOne.HitPos, 65, math.random(80, 120))
				Owner:SetAnimation(PLAYER_ATTACK1)
				Owner:ViewPunch(Angle(3, 0, 0))
				util.Decal("hmcd_jackatape", TrOne.HitPos + TrOne.HitNormal, TrOne.HitPos - TrOne.HitNormal)
				util.Decal("hmcd_jackatape", TrTwo.HitPos + TrTwo.HitNormal, TrTwo.HitPos - TrTwo.HitNormal)
				--Owner:PrintMessage(HUD_PRINTCENTER,"Bond strength: "..tostring(Strength))
				Owner:ChatPrint("Bond strength: " .. tostring(Strength))
				timer.Simple(.1, function() if IsValid(self) and self.TapeAmount <= 0 then self:Remove() end end)
				self:SetHolding(25)
			end
		end
	end

	--self:SetNextPrimaryFire(CurTime() + 1.5)
end

function SWEP:CanSecondaryAttack()
	return true
end

function SWEP:SecondaryAttack()
	if not IsFirstTimePredicted() then return end
	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() then return end
	if owner:KeyDown(IN_SPEED) or not hg.CanUseLeftHand(owner) or not hg.CanUseRightHand(owner) then return end

	self:SetNextSecondaryFire(CurTime() + 0.6)
	if CLIENT then return end

	local tr = hg.eyeTrace(owner, 90)
	if not tr or not tr.Hit then return end
	local victim = hg.RagdollOwner(tr.Entity)
	if not IsValid(victim) or victim == owner or not victim:Alive() or victim:GetNWBool("MouthTaped") or victim.organism.godmode then return end

	local bone = tr.Entity:LookupBone("ValveBiped.Bip01_Head1")
	if not bone then return end
	local head = tr.Entity:GetBonePosition(bone)
	if not head or tr.HitPos:DistToSqr(head) > 14 * 14 then return end

	if not self.TapeAmount then self.TapeAmount = 100 end
	if self.TapeAmount <= 0 then return end
	self.TapeAmount = 0
	self:SetTapeAmount(0)
	local wep = self
	timer.Simple(0.1, function() if IsValid(wep) then wep:Remove() end end)

	victim:SetNWBool("MouthTaped", true)
	hg.MouthTapeSpray(victim)
	tr.Entity:EmitSound("physics/cardboard/cardboard_box_impact_soft2.wav", 65)
end

function SWEP:SprayDecals()
	local Owner = self:GetOwner()
	local pos = select(1, hg.eye(Owner))
	local aim = Owner:GetAimVector()
	local Tr = util.QuickTrace(pos, aim * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr.HitPos + Tr.HitNormal, Tr.HitPos - Tr.HitNormal)
	local Tr2 = util.QuickTrace(pos, (aim + Vector(0, 0, .15)) * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr2.HitPos + Tr2.HitNormal, Tr2.HitPos - Tr2.HitNormal)
	local Tr3 = util.QuickTrace(pos, (aim + Vector(0, 0, -.15)) * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr3.HitPos + Tr3.HitNormal, Tr3.HitPos - Tr3.HitNormal)
	local Tr4 = util.QuickTrace(pos, (aim + Vector(0, .15, 0)) * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr4.HitPos + Tr4.HitNormal, Tr4.HitPos - Tr4.HitNormal)
	local Tr5 = util.QuickTrace(pos, (aim + Vector(0, -.15, 0)) * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr5.HitPos + Tr5.HitNormal, Tr5.HitPos - Tr5.HitNormal)
	local Tr6 = util.QuickTrace(pos, (aim + Vector(.15, 0, 0)) * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr6.HitPos + Tr6.HitNormal, Tr6.HitPos - Tr6.HitNormal)
	local Tr7 = util.QuickTrace(pos, (aim + Vector(-.15, 0, 0)) * 70, {Owner})
	util.Decal("hmcd_jackatape", Tr7.HitPos + Tr7.HitNormal, Tr7.HitPos - Tr7.HitNormal)
end
