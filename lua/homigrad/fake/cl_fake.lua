 
local att, ent, oldEntView
follow = follow or nil
local vecZero, vecFull, angZero = Vector(0, 0, 0), Vector(1, 1, 1), Angle(0, 0, 0)
local vecPochtiZero = Vector(0.1, 0.1, 0.1)
local view = {}
local math_Clamp = math.Clamp
local ang
local att_Ang, ot
local angEye = Angle(0, 0, 0)
local firstPerson

local deathLocalAng = Angle(0, 0, 0)

local angle

local hg_coolcamera = ConVarExists("hg_coolcamera") and GetConVar("hg_coolcamera") or CreateConVar("hg_coolcamera", 0, FCVAR_ARCHIVE + FCVAR_REPLICATED, "Cool camera movement", 0, 1)
local hg_coolcameralerpmult = ConVarExists("hg_coolcameralerpmult") and GetConVar("hg_coolcameralerpmult") or CreateConVar("hg_coolcameralerpmult", 1, FCVAR_ARCHIVE + FCVAR_REPLICATED, "Cool camera movement lerp multiplier", 0, 5)
function GetCoolCameraBool()
	return hg_coolcamera:GetBool() and !lply:InVehicle() and lply:Alive()
end
local vpangs

hook.Add("CreateMove", "asdasdas22", function(cmd)
	if hg.InGame() or !GetCoolCameraBool() then return end

	hook.Run("InputMouseApply", cmd, 0, 0, (realanglelerp or Angle()) + (vpangs or Angle()))
end)

local diff = Angle()
local inputMouseTbl = {}
local quatMain = Quaternion()
local quatPitch = Quaternion()
local quatYaw = Quaternion()
local quatRoll = Quaternion()

local function isVortigauntModel(ent)
	return IsValid(ent) and string.lower(ent:GetModel() or "") == "models/player/vortigaunt.mdl"
end

local function getCachedEyesAttachment(ent)
	if not IsValid(ent) then return end
	local model = ent:GetModel()
	local fastZombie = string.lower(model or "") == "models/zombie/fast.mdl"
	if ent.ZCEyesAttachmentModel ~= model then
		ent.ZCEyesAttachmentModel = model
		local id = ent.LookupAttachment and ent:LookupAttachment("eyes") or 0
		ent.ZCEyesAttachment = (id and id > 0) and id or false
	end

	if fastZombie then
		local headBone = ent.LookupBone and ent:LookupBone("ValveBiped.Bip01_Head1")
		local headMatrix = headBone and ent:GetBoneMatrix(headBone)
		if not headMatrix then return end

		local headAng = headMatrix:GetAngles()
		headAng:RotateAroundAxis(headAng:Up(), -90)
		headAng:RotateAroundAxis(headAng:Forward(), -90)

		return {
			Pos = headMatrix:GetTranslation() + headAng:Forward() * 3,
			Ang = headAng
		}
	end

	local id = ent.ZCEyesAttachment
	local eye = id ~= false and id and ent:GetAttachment(id) or nil
	if not eye or not istable(eye) then return end

	if not isVortigauntModel(ent) then
		return eye
	end

	return {
		Pos = eye.Pos + eye.Ang:Forward() * 3 + eye.Ang:Up() * 3 + eye.Ang:Right() * 0,
		Ang = eye.Ang
	}
end

hook.Add("InputMouseApply", "fakeCameraAngles", function(cmd, x, y, angle)
	local tbl = inputMouseTbl
	local cc = GetCoolCameraBool()
	if cc then
		realanglelerp = realanglelerp or angle
		vpangs = GetViewPunchAngles2() * 1 + GetViewPunchAngles() * 1 + GetViewPunchAngles3() * 1 + GetViewPunchAngles4() * 1
		diff = diff + realanglelerp + vpangs - angle
		diff.r = 0
		realangle = realangle and (realangle - diff) or angle
		realangle:Normalize()
		angle = realangle
	end
	
	tbl.cmd = cmd
	tbl.x = x
	tbl.y = y
	tbl.angle = angle
	tbl.override_angle = nil
	tbl.vpangle = nil
	
	if cc then
		tbl.angle = realangle
	end

	hook.Run("HG.InputMouseApply", tbl)

	if !lply:Alive() then
		tbl.angle.r = 0
	end

	cmd = tbl.cmd
	x = tbl.x
	y = tbl.y
	angle = tbl.angle
	
	if cc then
		realangle = tbl.angle
	end

	if not tbl.override_angle then
		angle.pitch = math.Clamp(angle.pitch + y / 50, -89, 89)
		angle.yaw = angle.yaw - x / 50
	end

	if cc then
		realanglelerp = LerpAngleFT(0.09 * (hg_coolcameralerpmult:GetFloat() or 1), realanglelerp, realangle)
		angle = realanglelerp + vpangs
		if !IsValid(lply.FakeRagdoll) then angle[1] = math.Clamp(angle[1], -89, 89) end
		realangle = realangle + diff
		diff = LerpAngleFT(0.02 / game.GetTimeScale(), diff, angle_zero)
		cmd:SetViewAngles(angle)
	else
		cmd:SetViewAngles(angle)
	end
	
	lply.fakeangles = angle

	return true
end)

local turned = false
local anglesadd = Angle()
local oldangs = Angle()
local lerpedq = Quaternion()
local rollang = 0
local ctime
local vecUpX, vecUpY, vecUpZ = Vector(1, 0, 0), Vector(0, 1, 0), Vector(0, 0, 1)
local deathlerp = 0
local lerpasad = 0
local function getCachedHeadBone(ent)
	if not IsValid(ent) then return end
	local bone = ent.ZCHeadBoneFakeCam
	if bone == nil and ent.LookupBone then
		bone = ent:LookupBone("ValveBiped.Bip01_Head1")
		ent.ZCHeadBoneFakeCam = bone or false
	end

	return bone == false and nil or bone
end

local function setHeadScaleIfNeeded(ent, wantedScale)
	local bone = getCachedHeadBone(ent)
	if not bone then return end
	local current = ent:GetManipulateBoneScale(bone)
	if current and current:IsEqualTol(wantedScale, 0.001) then return end
	ent:ManipulateBoneScale(bone, wantedScale)
end

local function getLocalFakeRagdoll()
	local ply = LocalPlayer()
	if not IsValid(ply) then return end

	local ragdoll = IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or nil
	if not IsValid(ragdoll) and ply.GetNWEntity then
		ragdoll = ply:GetNWEntity("FakeRagdoll", NULL)
	end

	return IsValid(ragdoll) and ragdoll or nil
end

local function getScaledRagdollPoint(ent, pos)
	if not IsValid(ent) or not isvector(pos) then return pos end
	if not ent.GetNWFloat then return pos end

	local scale = math.Clamp(ent:GetNWFloat("ZCModelScale", 1), 0.1, 10)
	if scale == 1 then return pos end

	return ent:GetPos() + (pos - ent:GetPos()) * scale
end

local function isLocalSpectatorFreecam()
	local ply = LocalPlayer()
	if not IsValid(ply) or ply:Alive() then return false end

	return ply:GetNWInt("viewmode", viewmode or 1) == 3
end

local function clearLocalFollow()
	if IsValid(follow) then
		setHeadScaleIfNeeded(follow, vecFull)
	end

	follow = nil
	fakeTimer = nil
	deathlerp = 0
	lerpasad = 0

	local ply = LocalPlayer()
	if IsValid(ply) then
		ply.bGetUp = nil
	end
end
hg.ClearLocalFakeFollow = clearLocalFollow

hook.Add("HG.InputMouseApply", "fakeCameraAngles2", function(tbl)
	if IsValid(follow) and ctime != CurTime() then
		ctime = CurTime()

		hook.Run("ViewpunchThink", tbl)
	end

	local cmd = tbl.cmd
	local x = tbl.x
	local y = tbl.y
	local angle = tbl.angle

	local wep = lply:GetActiveWeapon()
	local org = lply.organism or {}

	local consmul = 1 - hg.CalculateConsciousnessMul()

	if IsValid(wep) and (wep.weight or wep.visualweight) and ((wep.weight and wep.weight > 0 or wep.visualweight and wep.visualweight > 0) or org.larmamputated or consmul > 0.3) then
		ViewPunch3(Angle(-y / 50 / 16, x / 50 / 16, 0) * math.min(((wep.visualweight ~= nil and wep.visualweight > 0) and wep.visualweight) or wep.weight, 10) / 3 / (1 - consmul * 0.5) * (org.larmamputated and 4 or 1) * (org.rarmamputated and 2 or 1))
	end

	ViewPunch4(Angle(y / 50 / 16, -x / 50 / 16, -x / 50 / 1) * 0.1)

	if !IsValid(lply) or !lply:Alive() then return end

	if lply.lean and math.abs(lply.lean) < 0.01 then
		oldlean = 0
		lean_lerp = 0
	end

	--[[local follow
	if not lply:OnGround() and lply:GetMoveType() ~= MOVETYPE_NOCLIP then
		follow = follow or lply
	end]]

	local vehicle = lply:GetVehicle()
	local glideThirdperson = Glide and Glide.AdminThirdperson
	local blockVehicleCamera = glideThirdperson and isfunction(glideThirdperson.IsActive) and glideThirdperson.IsActive(lply)
	blockVehicleCamera = blockVehicleCamera or IsValid(vehicle) and isfunction(hg.NoCameraInCar) and hg.NoCameraInCar(vehicle)
	local blockVehicleFake = IsValid(vehicle) and isfunction(hg.NoFakeInCar) and hg.NoFakeInCar(vehicle)

	if lply:InVehicle() and not blockVehicleCamera and not blockVehicleFake and not IsValid(follow) then
		tbl.override_angle = true
		tbl.angle = angle_zero
		return true
	end

	if !IsValid(follow) then
		tbl.angle.roll = lean_lerp * 10
		
		return
	end

	local att = getCachedEyesAttachment(follow)
	if not att or not istable(att) then return end
	local att_Ang = att.Ang
	local vel = follow:GetVelocity()
	local huy = vel:Dot(angle:Right()) / 1500

	angle.roll = angle.roll
	angle.roll = math.NormalizeAngle(angle.roll)
	local adda = 1--math.Clamp((0.7 - math.abs(angle.roll / 90)), 0, 1) * math.Clamp((0.7 - math.abs(angle.pitch / 90)), 0, 1)
	
	local angle2 = -(-angle)
	rollang = follow == lply.OldRagdoll and 0 or rollang
	angle2.roll = rollang
	
	if GetGlobalBool("hg_shitty_fake", true) and math.abs(math.AngleDifference(rollang, angle.roll)) < 60 then
		angle = LerpAngleFT(follow == lply.OldRagdoll and 0.1 or 0.01, angle, angle2)--math.Approach(angle.roll, rollang, adda * ftlerped * 80)
	end

	angle.roll = angle.roll - (tbl.vpangle and tbl.vpangle.roll or 0)

	rollang = rollang + lean_lerp * 0.5

	local q = quatMain:SetAngle(angle)
    local q_pitch = quatPitch:SetAngleAxis(y / 50, vecUpY)
    local q_yaw = quatYaw:SetAngleAxis(-x / 50, vecUpZ)
    local q_roll = quatRoll:SetAngleAxis(lean_lerp * 0.5 + huy + x / 50 * math.abs(angle.pitch / 90), vecUpX)
	
	q = q * q_pitch * q_yaw * q_roll

	--oldangs = oldangs or q
	--local diffq = -(-q):Invert() * oldangs * 1
	--oldangs = -(-q)
	--if diffq then lerpedq:SLerp(diffq, 0.1) end
	
	--q = q * lerpedq

    local newAng = q:Angle() --thank you, Bara :3

	angle.pitch = newAng.p
    angle.yaw = newAng.y
    angle.roll = newAng.r

	if wep.IsResting and wep:IsResting() then
		angle.roll = math.Clamp(angle.roll, -15, 15)
	end

	if lply:InVehicle() then
		angle.roll = 0
	end
	
	tbl.override_angle = true
	tbl.angle = angle
end)

fakeTimer = fakeTimer or nil
local hg_cshs_fake = CreateConVar("hg_cshs_fake", "0", FCVAR_ARCHIVE, "Toggle C'SHS-like ragdoll camera view", 0, 1)
local hg_firstperson_death = CreateClientConVar("hg_firstperson_death", "0", true, false, "Toggle first-person death camera view", 0, 1)
local hg_firstperson_ragdoll = CreateConVar("hg_firstperson_ragdoll", "0", FCVAR_ARCHIVE, "Toggle first-person ragdoll camera view", 0, 1)
local hg_fov = CreateClientConVar("hg_fov", "75", true, false, "Change first-person field of view", 75, 100)
local hg_gopro = CreateClientConVar("hg_gopro", "0", true, false, "Toggle GoPro-like camera view", 0, 1)
local hg_thirdperson = CreateConVar("hg_thirdperson", "0", FCVAR_REPLICATED, "Toggle third-person camera view", 0, 1)

local k = 0
local wepPosLerp = Vector(0,0,0)
local CalcView
local angleZero = Angle(0,0,0)

local tblfollow = {}
local fakeCameraHull = Vector(2, 2, 2)
local function SafeFakeCameraOrigin(ply, rag, desired)
	if not IsValid(rag) or ply:InVehicle() then return desired end
	local filter = {ply, rag, ply.OldRagdoll}
	for _, boneName in ipairs({"ValveBiped.Bip01_Neck1", "ValveBiped.Bip01_Spine2", "ValveBiped.Bip01_Pelvis"}) do
		local bone = rag:LookupBone(boneName)
		local matrix = bone and rag:GetBoneMatrix(bone)
		local start = matrix and matrix:GetTranslation()
		if start then
			local trace = util.TraceHull({start = start, endpos = desired,
				mins = -fakeCameraHull, maxs = fakeCameraHull, filter = filter, mask = MASK_SOLID})
			if not trace.StartSolid and not trace.AllSolid then return trace.HitPos end
		end
	end
	return desired
end

local lastCrouchTransition
hook.Add("Think", "HG_FakeUpCrouchHull", function()
	local ply = LocalPlayer()
	if not IsValid(ply) then return end
	local transition = ply:GetNWBool("HG_FakeUpCrouched", false)
	if transition == lastCrouchTransition then return end
	lastCrouchTransition = transition
	if transition and not IsValid(ply.FakeRagdoll) then hg.EnterFakeUpCrouch(ply) end
end)
hook.Add("FakeUp", "HG_FakeUpCrouchHull", function(ply)
	if not IsValid(ply) then return end
	if ply:GetNWBool("HG_FakeUpCrouched", false) then
		hg.EnterFakeUpCrouch(ply)
	else
		hg.ApplyScaledPlayerHull(ply, true)
	end
end)

CalcView = function(ply, origin, angles, fov, znear, zfar)
	if GetViewEntity() ~= (ply or LocalPlayer()) then return end
	local oldorigin = -(-origin)
	local oldangles = -(-angles)
	fov = hg_fov:GetInt()
	lerpfovadd2 = LerpFT(0.1, lerpfovadd2, zooming and -25 or 0)

	local localFake = getLocalFakeRagdoll()
	if lply:Alive() and IsValid(follow) and follow ~= localFake and not IsValid(lply.OldRagdoll) then
		clearLocalFollow()
	end

	if not lply:Alive() and IsValid(follow) and (isLocalSpectatorFreecam() or IsValid(lply:GetNWEntity("spect", NULL))) then
		clearLocalFollow()
	end
	
	if not lply:Alive() and not isLocalSpectatorFreecam() and not IsValid(lply:GetNWEntity("spect", NULL)) then
		fakeTimer = fakeTimer or CurTime() + 30
	end
	
	if not lply:Alive() and follow and ((fakeTimer < CurTime()) or lply:KeyPressed(IN_RELOAD) or lply:KeyPressed(IN_ATTACK) or lply:KeyPressed(IN_ATTACK2)) then
		follow = nil

		return
	end
	
	if not lply:Alive() and not follow then
		return hook.Run("HG_CalcView", ply, origin, angles, fov, znear, zfar)
	end

	if LocalPlayer().lean and math.abs(LocalPlayer().lean) < 0.01 then
		oldlean = 0
		lean_lerp = 0
	end

	angles.roll = (turned and 180 or 0) + lean_lerp * 10

	if ply:InVehicle() then
		local ex = ply:GetAimVector():AngleEx(ply:GetVehicle():GetUp())
		ex[3] = 0
		angles = ex

		if ply:GetVehicle():GetParent().MovePlayerView then
			ply.lockcamera = false
			ply:GetVehicle():GetParent().MovePlayerView = function() end
		end
	end


	if not lply:Alive() and hg.DeathCam and hg.DeathCamAvailable(ply) then return hg.DeathCam(ply,origin,angles,fov,znear,zfar) end

	if not IsValid(ply) then return end
	if not IsValid(follow) then return end
	if not getCachedHeadBone(follow) then return end
	
	local vpang = GetViewPunchAngles2() + GetViewPunchAngles3()
	vpang[3] = 0

	view.fov = hg_fov:GetInt()
	firstPerson = GetViewEntity() == lply
	
	if not firstPerson then return end

	att = getCachedEyesAttachment(follow)
	if not att or not istable(att) then return end
	ang = angles
	ang:Normalize()
	
	att_Ang = att.Ang
	att_Ang:Normalize()
	
	local _, ot = WorldToLocal(vector_origin, ang, vector_origin, att_Ang)
	ot:Normalize()

	ot[2] = math.Clamp(ot[2], -90, 90)
	ot[1] = math.Clamp(ot[1], -90, 90)

	local _, angEye = LocalToWorld(vector_origin, ot, vector_origin, att_Ang)
	angEye:Normalize()
	
	angEye[3] = ply.fakeangles and ply.fakeangles[3] or 0
	--angEye = ang
	--angEye = att_Ang

	if ply:InVehicle() then
		angEye = angles
	end

	if ply.organism and ply.organism.otrub then
		angEye = att_Ang
	end

	local cshs_fake = hg_cshs_fake:GetBool() or not ply:Alive() or (ply.organism and ply.organism.otrub)
	
	if IsValid(ply.OldRagdoll) then DrawPlayerRagdoll(follow, ply) end

	local desired = hg.eye(ply, 10, follow, att_Ang, nil, true)
	if not isvector(desired) then desired = ply:GetPos() end
	desired = getScaledRagdollPoint(follow, desired)
	local pos = SafeFakeCameraOrigin(ply, follow, desired)

	--local dot = ang:Forward():Dot((pos - att.Pos):GetNormalized())
	

	if cshs_fake then
		deathlerp = LerpFT(0.1,deathlerp,not ply.bGetUp and 1 or 0)
		att_Ang:Normalize()
	else
		deathlerp = LerpFT( 0.1, deathlerp, 0 )
	end

	local angdeath = LerpAngle(deathlerp, angEye, att_Ang)
	angEye = angdeath

	view.angles = angEye

	if ply:Alive() then
		deathLocalAng:Set(view.angles)
	end

	hg.cam_things(ply, view, angleZero)
	
	if hg_thirdperson:GetBool() or hg.RagdollCombatInUse(ply) or (fakeTimer and fakeTimer > CurTime()) then
		if hg_firstperson_death:GetBool() and not ply:Alive() then
			deathlerp = LerpFT(0.05,deathlerp,1)
			local angdeath = LerpAngle(deathlerp,deathLocalAng,att_Ang)

			setHeadScaleIfNeeded(follow, firstPerson and vecPochtiZero or vecFull)

			view.origin = pos
			view.angles = att_Ang
		else
			setHeadScaleIfNeeded(follow, lerpasad > 0.9 and vecFull or vecPochtiZero)

			lerpasad = Lerp(0.1, lerpasad, (IsAimingNoScope(ply) and 0 or 1))

			local ang = ply:EyeAngles()
			
			if !hg_firstperson_ragdoll:GetBool() then
				local tr = {}
				tr.start = pos
				tr.endpos = pos - ang:Forward() * 60 * lerpasad + ang:Right() * 15 * lerpasad
				tr.filter = {ply, follow}
				tr.mask = MASK_SOLID

				view.origin = util.TraceLine(tr).HitPos + ((tr.endpos - tr.start):GetNormalized() * -5) * lerpasad
			else
				view.origin = pos
			end

			view.angles = ang
		end
	else
		view.origin = pos
	end
	
	view.angles:Add(ply:GetViewPunchAngles())
	--view.origin, view.angles = HGAddView(lply, view.origin, view.angles, 0)

	view.angles:Add(-vpang)
	view.angles[3] = view.angles[3] + GetViewPunchAngles4()[3]
	view.angles:RotateAroundAxis(view.angles:Up(),-LookX)
	view.angles:RotateAroundAxis(view.angles:Right(),-LookY)
	view.fov = math.Clamp(hg_fov:GetFloat(),75,100) + lerpfovadd + lerpfovadd2
	view.znear = 1

	if ply.gettingup and (ply.gettingup + 1 - CurTime()) > 0 then
		local k = 1 - (ply.gettingup + 1 - CurTime())
		local k2 = math.max(k - 0.5, 0) * 2
		--view.origin = LerpVector(k2, view.origin, oldorigin)
		view.angles = LerpAngle(k2, view.angles, oldangles)
	end
	--view.angles = angles

	view = hook.Run("Camera", ply, view.origin, view.angles, view, vector_origin) or view
	view.origin = SafeFakeCameraOrigin(ply, follow, view.origin)
	
	if GetCoolCameraBool() and !hg_cshs_fake:GetBool() and ply:Alive() then
		local angcool = realangle + GetViewPunchAngles() * 0.2 - vpang
		view.angles = LerpAngle(deathlerp,angcool,deathLocalAng)
		view.angles:RotateAroundAxis(view.angles:Up(),-LookX)
		view.angles:RotateAroundAxis(view.angles:Right(),-LookY)
		view.angles[3] = view.angles[3]
	else
		view.angles = view.angles + GetViewPunchAngles() * 0.2
	end

	local wep = ply:GetActiveWeapon()
	
	k = Lerp(0.1, k, ply:KeyDown(IN_JUMP) and 1 or 0)
	--[[if wep.GetMuzzleAtt then
		wep:WorldModel_Transform()
		wep:DrawAttachments()
	end--]]
	
	if ply.organism and ply.organism.otrub then view.angles = att_Ang end

	if hg_gopro:GetBool() then
		return SpecCam(follow, origin, angles, fov, znear, zfar)
	end

	hook.Run("PostHGCalcView", ply, view)

	result = hook.Run("PostPostHGCalcView", ply, view)
	if result then
		return result
	end

	return view
end

hg.CalcViewFake = CalcView

local MAX_EDICT_BITS = 13

function net.ReadEntity2()

	local i = net.ReadUInt( MAX_EDICT_BITS )
	if ( !i ) then return end

	return Entity( i ), i

end

--hook.Add("EntityNetworkedVarChanged","huhuhuasd",function()
	
--end)

local hook_Run = hook.Run
local indexes = {}

local directZombieRagdollModels = {
	["models/zombie/fast.mdl"] = true,
	["models/zombie/poison.mdl"] = true
}

local function RagdollReadyToRender(ragdoll)
	if not IsValid(ragdoll) or ragdoll:IsDormant() or ragdoll.ZCFakeUpPoseSource then return false end
	if directZombieRagdollModels[string.lower(ragdoll:GetModel() or "")] then
		return true
	end

	local bonePos = ragdoll:GetBonePosition(1)
	return bonePos ~= nil and not bonePos:IsEqualTol(ragdoll:GetPos(), 0.01)
end

net.Receive("Player Ragdoll", function()
	--local ply, ragdoll_index = net.ReadEntity(), net.ReadInt(32) --,net_ReadTable()
	local ply, ragdoll, ragdoll_index = net.ReadEntity(), net.ReadEntity2() --,net_ReadTable()
	if not IsValid(ply) or not ragdoll_index then return end
	local ragdoll = IsValid(ragdoll) and ragdoll
	--print(ragdoll)

	ply.ragdoll_index = ragdoll_index
end)

net.Receive("HG Fake Up", function()
	local ply = net.ReadEntity()
	if not IsValid(ply) then return end
	ply.ragdoll_index = 0
	local crouchOnly = net.ReadBool()
	local oldrag = ply.FakeRagdoll
	ply.FakeRagdoll = nil
	if IsValid(oldrag) then
		oldrag.ply = nil
		oldrag.ZCFakeUpPoseSource = true
		oldrag:DrawShadow(false)
	end
	if ply == LocalPlayer() then clearLocalFollow() end
	ply:SetNoDraw(false)
	ply:SetRenderMode(RENDERMODE_NORMAL)
	if crouchOnly then
		ply.OldRagdoll = nil
		ply.FakeRagdollOld = nil
		ply.gettingup = nil
		ply.prevragdoll_index = 0
		hg.EnterFakeUpCrouch(ply)
	else
		hg.ApplyScaledPlayerHull(ply, true)
	end
end)

hook.Add("NetworkEntityCreated", "HG_GiveRenderOverride", function(ragdoll)
	if ragdoll:GetClass() == "prop_ragdoll" then
		if !IsValid(ragdoll:GetNWEntity("ply")) then
			ragdoll.RenderOverride = function(self, flags)
				if not RagdollReadyToRender(self) then return end
				if not self:GetNWString("PlayerName") then return end
				local ply = self:GetNWEntity("ply")
				local ply = (IsValid(ply) and ply:IsPlayer() and ply:Alive() and ply.FakeRagdoll == self) and ply or self
				
				hg.renderOverride(ply, self, flags)
			end
		end

		for _, ply in player.Iterator() do
			if ply.FakeRagdoll ~= ragdoll and ply:GetNWEntity("FakeRagdoll") == ragdoll then
				hook.Run("RagdollEntityCreated", ply, ragdoll, "FakeRagdoll")
			end
		end

		for _, v in ipairs(ents.FindInSphere(ragdoll:GetPos(),16)) do
			if IsValid(v) and v:IsPlayer() and v:GetModel() == ragdoll:GetModel() then
				--ragdoll:SetNWString("PlayerName", v:Name())
				ragdoll:SetNWVector("PlayerColor", v:GetPlayerColor())
				if v:GetNWBool("HasNameColor") then
					ragdoll:SetNWVector("NameColor", v:GetNWVector("NameColor"))
					ragdoll:SetNWBool("HasNameColor", true)
				end
				ragdoll.PredictedAccessories = v:GetNetVar("Accessories","none")
				ragdoll.PredictedArmor = v:GetNetVar("Armor",{})
				ragdoll.PredictedHideArmorRender = v:GetNetVar("HideArmorRender", false)

				hook.Run("RagdollPerdiction",ragdoll,v)
				break
			end
		end
	end
end)
--h
hook.Add("RagdollEntityCreated", "RagdollFinder", function(ply, ent, key)
	if not IsValid(ply) then return end
	--print(ply)
	local oldrag = ply.FakeRagdoll
	ply.bGetUp = false

	if key == "RagdollDeath" and not IsValid(ent) and not IsValid(ply:GetNWEntity("FakeRagdoll", NULL)) then
		timer.Simple(0, function()
			if not IsValid(ply) or IsValid(ply:GetNWEntity("FakeRagdoll", NULL)) then return end

			if IsValid(ply.FakeRagdoll) then
				ply.FakeRagdoll.ply = nil
			end

			ply.FakeRagdoll = nil

			if ply == lply then
				clearLocalFollow()
			end
		end)
		return
	end
	
	if IsValid(ent) then
		ent.ZCFakeUpPoseSource = nil
		ent.RenderOverride = function(self, flags)
			if not RagdollReadyToRender(self) then return end
			local ply = (IsValid(ply) and ply:IsPlayer() and ply:Alive() and ply.FakeRagdoll == self) and ply or self
			
			hg.renderOverride(ply, self, flags)
		end
	end
	
	ply.FakeRagdoll = (key == "FakeRagdoll" and ent or ply.FakeRagdoll)-- or (key == "RagdollDeath" and IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or ent)
	
	if key == "RagdollDeath" and ply == LocalPlayer() then
		ply.FakeRagdoll = IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or ent
	end

	--if key == "RagdollDeath" then ply.FakeRagdoll = nil return end

	--ply:SetNWEntity("FakeRagdoll", ent)
	--if not IsValid(oldrag) then oldrag = ent end
	hook.Run("ServerRagdollTransferDecals", ply, ent)

	 

	local ragdoll = ply.FakeRagdoll
	
	ragdoll = IsValid(ragdoll) and ragdoll
	
	if ply == lply then
		if isLocalSpectatorFreecam() then
			clearLocalFollow()
		else
			follow = ragdoll

			if follow and hg.IsChanged(follow,1,tblfollow) then
				if IsValid(tblfollow[1]) then
					--tblfollow[1]:ManipulateBoneScale(tblfollow[1]:LookupBone("ValveBiped.Bip01_Head1"),vecFull)
				elseif IsValid(follow) and not follow:GetManipulateBoneScale(follow:LookupBone("ValveBiped.Bip01_Head1")):IsEqualTol(vecZero,0.001) then
					--follow:ManipulateBoneScale(follow:LookupBone("ValveBiped.Bip01_Head1"),vecPochtiZero)
				end

				tblfollow[1] = follow
			end
		end
	end

	if ragdoll then
		if not hg.RagdollCombatInUse(ply) then hg.ApplyScaledPlayerHull(ply, false) end
		--ragdoll:SetPredictable(true)--causes ragdoll to shake bruh lol
		ragdoll.ply = ply
		ragdoll.organism = ply.organism

		
		ragdoll:CallOnRemove("RagdollRemove",function()
			hook.Run("RagdollRemove",ply,ragdoll)
		end)

		--ply.FakeRagdollOld = nil

		ply.FakeRagdoll = ragdoll
		hook_Run("Fake", ply, ragdoll)
	else
		if IsValid(ply.FakeRagdoll) then
			ply.fakecd = CurTime() + 2
		end

		if ply == lply then
			clearLocalFollow()
		end

		if IsValid(ply) then ply:SetNoDraw(false) end
		ply:SetRenderMode(RENDERMODE_NORMAL)
		
		if IsValid(oldrag) then
			oldrag.ply = nil
			if oldrag ~= ply:GetNWEntity("RagdollDeath", NULL) then
				oldrag.ZCFakeUpPoseSource = true
				oldrag:DrawShadow(false)
			end
		end
		--ply.FakeRagdollOld = oldrag

		ply.FakeRagdoll = nil

		hook_Run("FakeUp", ply, ragdoll)
	end
	
	--if IsValid(ply) and ply.BoneScaleChange then ply:BoneScaleChange() end

	ply.ragdollindex = nil
end)

local vec123 = Vector(0,0,0)
local entityMeta = FindMetaTable("Entity")

function entityMeta:GetPlayerColor()
	return self:GetNWVector("PlayerColor",vec123)
end

function entityMeta:GetPlayerName()
	if self:GetNWBool("IsSeveredLimb", false) and self:GetNWString("SeveredLimb", "") ~= "head" then
		return ""
	end
	return self:GetNWString("PlayerName","")
end

local playerMeta = FindMetaTable("Player")

function playerMeta:GetPlayerViewEntity()
	return (IsValid(self:GetNWEntity("spect")) and self:GetNWEntity("spect")) or (IsValid(self.FakeRagdoll) and self.FakeRagdoll) or self
end

function playerMeta:GetPlayerName()
	return self:GetNWString("PlayerName","")
end

function playerMeta:IsFirstPerson()
	if IsValid(self:GetNWEntity("spect",NULL)) then
		return self:GetNWInt("viewmode",viewmode or 1) == 1
	else
		return (GetViewEntity() == self)
	end
end

-- local ents_FindByClass = ents.FindByClass
-- function playerMeta:BoneScaleChange()
-- 	do return end
-- 	local firstPerson = LocalPlayer():IsFirstPerson()
-- 	local viewEnt = LocalPlayer():GetPlayerViewEntity()
	
-- 	for i,ent in ipairs(ents_FindByClass("prop_ragdoll")) do
-- 		if not ent:LookupBone("ValveBiped.Bip01_Head1") then continue end
-- 		if ent:GetManipulateBoneScale(ent:LookupBone("ValveBiped.Bip01_Head1")) == vector_origin then continue end
-- 		--if not hg.RagdollOwner(ent) then continue end
-- 		if ent == viewEnt then
-- 			ent:ManipulateBoneScale(ent:LookupBone("ValveBiped.Bip01_Head1"),firstPerson and vecPochtiZero or vecFull)
-- 		else
-- 			ent:ManipulateBoneScale(ent:LookupBone("ValveBiped.Bip01_Head1"),vecFull)
-- 		end
-- 	end

-- 	for i,ent in player.Iterator() do
-- 		if not ent:LookupBone("ValveBiped.Bip01_Head1") then continue end
-- 		if ent:GetManipulateBoneScale(ent:LookupBone("ValveBiped.Bip01_Head1")) == vector_origin then continue end
-- 		if ent == viewEnt then
-- 			ent:ManipulateBoneScale(ent:LookupBone("ValveBiped.Bip01_Head1"),firstPerson and vecPochtiZero or vecFull)
-- 		else
-- 			ent:ManipulateBoneScale(ent:LookupBone("ValveBiped.Bip01_Head1"),vecFull)
-- 		end
-- 	end
-- end

-- hook.Add("PostCleanupMap","wtfdude",function()
-- 	LocalPlayer():BoneScaleChange()
-- end)

local function funcrag(ply, name, oldval, ragdoll)
	--ragdoll = IsValid(ragdoll) and ragdoll or IsValid(ply:GetNWEntity("FakeRagdoll")) and ply:GetNWEntity("FakeRagdoll") or ply:GetNWEntity("RagdollDeath")
	--if ply.onetime then return end
	--ply.onetime = true
	pcall(hook.Run, "RagdollEntityCreated", ply, ragdoll, name)
	--ply.onetime = false
end

hook.Add("PlayerInitialSpawn","asdfgacke",function(ply)
	ply:SetNWVarProxy("RagdollDeath",funcrag)
	ply:SetNWVarProxy("FakeRagdoll", funcrag)
end)

hook.Add("InitPostEntity","fuckyou",function()
	for i, ply in player.Iterator() do
		ply:SetNWVarProxy("RagdollDeath",funcrag)
		ply:SetNWVarProxy("FakeRagdoll", funcrag)
	end
end)

hook.Add("Player Getup", "Fake", function(ply)
	if ply == lply then
		ply.bGetUp = true
		fakeTimer = nil
	end

	ply:SetNWVarProxy("RagdollDeath", funcrag)
	ply:SetNWVarProxy("FakeRagdoll", funcrag)
end)

function hg.RagdollOwner(ragdoll)
	if not IsValid(ragdoll) then return end
	if ragdoll:GetNWBool("IsSeveredPart", false) then return end
	local ply = ragdoll:GetNWEntity("ply")
	return IsValid(ply) and ply:GetNWEntity("FakeRagdoll") == ragdoll and ply
end

hook.Add("Player_Death", "Fake", function(ply)		
	if ply != lply then return end
	
	fakeTimer = CurTime() + 5

	hg.override[ply] = nil

	-- timer.Simple(0.5 * math.max(ply:Ping() / 30,1),function()
	-- 	//ply:BoneScaleChange()
	-- end)
end)

function hg.GetCurrentCharacter(ply)
	if not IsValid(ply) then return end

	local ragdoll = IsValid(ply.FakeRagdoll) and ply.FakeRagdoll or IsValid(ply:GetNWEntity("FakeRagdoll", NULL)) and ply:GetNWEntity("FakeRagdoll", NULL)
	if ply:Alive() then
		return (IsValid(ragdoll) and ragdoll) or ply
	end

	ragdoll = IsValid(ragdoll) and ragdoll or IsValid(ply:GetNWEntity("RagdollDeath", NULL)) and ply:GetNWEntity("RagdollDeath", NULL)
	return (IsValid(ragdoll) and ragdoll) or ply
end

hook.Add("Player Spawn", "fuckingremoveragdoll", function(ply)
	local ragdoll = ply:GetNWEntity("FakeRagdoll")
	
	if IsValid(ragdoll) then
		ragdoll:SetNWEntity("ply", NULL)
		setHeadScaleIfNeeded(ragdoll, vecFull)
	end
	--FUCKING SHIT
	if IsValid(ply.FakeRagdoll) then
		ply.FakeRagdoll.ply = nil
		ply.FakeRagdoll = nil
	end
	
	if ply == lply then
		clearLocalFollow()
	end

	ply:SetNWEntity("FakeRagdoll", NULL)
	ply:SetNWEntity("RagdollDeath", NULL)
end)

local override = {}
hg.override = override
net.Receive("Override Spawn", function() override[net.ReadEntity()] = true end)
hook.Add("Player Spawn", "!Override", function(ply)
	if override[ply] then
		override[ply] = nil
		return false
	end
end)

hook.Add("Player Spawn", "zOverride", function(ply)
	if override[ply] then
		override[ply] = nil
		return false
	end
end)

hook.Add("PlayerFootstep", "CustomFootstep", function(ply) if IsValid(ply.FakeRagdoll) then return true end end)

hook.Add("EntityRemoved", "ragdollmodelsnatchinstance", function(ent)
	if IsValid(ent.ply) then
		ent.ply:SnatchModelInstance(ent)
	end
end)

hook.Add("ServerRagdollTransferDecals","raghuy", function(ent, rag)
    if IsValid(ent) && IsValid(rag) && !rag.DecalTransferDone then
        rag:SnatchModelInstance( ent )
        rag.DecalTransferDone = true
    end
end)


--[[hook.Add("OnEntityCreated", "TryCopyAppearanceNow", function( ent )
	--if not ent:IsRagdoll() then return end
	--for k,ply in ipairs(ents.FindInSphere(ent:GetPos(),15)) do
	--	if ply:IsPlayer() then
	--		ent:SetPlayerColor(ply:GetPlayerColor())
	--		local copy = duplicator.CopyEntTable(ply)
	--		duplicator.DoGeneric(ent,copy)
--
	--		ent:SetNWString("PlayerName",ply:Name())
	--		--ent:SetNWVector("PlayerColor",ply:GetPlayerColor())
	--		ent:SetNetVar("Armor", ply:GetNetVar("Armor",{}))
	--		ent:SetNetVar("Accessories", ply:GetNetVar("Accessories","none"))
	--	end
	--end
end)]]

--[[local sphereRadius = 12
hook.Add("Move","PushAwayRagdolls",function(ply) -- lagging
	do return end
	if not ply:Alive() and not hg.GetCurrentCharacter(ply):IsPlayer() then return end
	local playerPos = ply:GetPos()
    local sphereCenter = playerPos
    local entities = ents.FindInSphere(sphereCenter, sphereRadius)
    for _, ent in ipairs(entities) do
		if not ent:IsRagdoll() then continue end
		ent.pushCooldown = ent.pushCooldown or 0
		if ent.pushCooldown < CurTime() then
			if ply:GetVelocity():Length() > 200 then
				ViewPunch(Angle(15,math.random(-1,1),0))
			end
		end
		ent.pushCooldown = CurTime() + 0.1
    end
end)]]

local holdFade, holdPrompt = 0
local holdColor, holdShadow = Color(236, 238, 236), Color(12, 13, 13)
hook.Add("HUDPaint", "HoldWoundPrompt", function()
	local ply = LocalPlayer()
	local show = IsValid(ply.FakeRagdoll)
	if not show and holdFade == 0 then return end

	if show then
		local org = ply.organism
		show = (ply.wounds and #ply.wounds > 0 or ply.arterialwounds and #ply.arterialwounds > 0) and org and not org.otrub and not (org.larmamputated and org.rarmamputated) and ply:Alive() and not ply:InVehicle()
	end

	holdFade = LerpFT(0.12, holdFade, show and 1 or 0)
	if not show and holdFade < 0.01 then holdFade, holdPrompt = 0 return end

	holdPrompt = holdPrompt or string.format("(HOLD)[%s + %s] Hold Wound", string.upper(input.LookupBinding("+use") or "E"), string.upper(input.LookupBinding("+jump") or "SPACE"))
	holdColor.a = 255 * holdFade
	holdShadow.a = holdColor.a

	-- same look as the ability prompts in homicide
	local text = ply:GetNWInt("HoldingWound", 0) > 0 and "Holding Wound" or holdPrompt
	local x, y = ScrW() * 0.5, ScrH() * 0.9
	draw.SimpleText(text, "ZC_HMCD_Body", x + 1, y + 1, holdShadow, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
	draw.SimpleText(text, "ZC_HMCD_Body", x, y, holdColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end)
