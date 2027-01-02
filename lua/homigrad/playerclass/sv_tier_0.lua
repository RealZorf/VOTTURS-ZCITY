local classList = player.classList
local Player = FindMetaTable("Player")

local function ResetClassAnimationState(ply)
	if not IsValid(ply) then return end

	if ply.AnimResetGestureSlot then
		for slot = 0, 6 do
			ply:AnimResetGestureSlot(slot)
		end
	end

	if ply.AnimRestartMainSequence then ply:AnimRestartMainSequence() end
	if ply.SetCycle then ply:SetCycle(0) end
	if ply.SetPlaybackRate then ply:SetPlaybackRate(1) end
end

function Player:SetPlayerClass(value, data)
	data = data or {}

	value = value or "none"
	local old = self.PlayerClassName
	self.PlayerClassNameOld = old
	old = classList[old]
	self.PlayerClassNameNext = value
	if old and old.Off then old.Off(self) end
	self.PlayerClassNameNext = nil
	self.PlayerClassName = value
	self:PlayerClassEvent("On", data) -- WHO WRITE THIS SHIT
	ResetClassAnimationState(self)
	timer.Simple(0, function()
		if IsValid(self) then ResetClassAnimationState(self) end
	end)

	net.Start("setupclass")
		net.WriteEntity(self)
		net.WriteString(value)
		net.WriteString(self.PlayerClassNameOld or "")
		net.WriteTable(data)
	net.Broadcast()

	hook.Run("HG_PlayerClassChanged", self, value, self.PlayerClassNameOld or "", data)
	--if self:Alive() then
	--	hg.FakeUp(self, true, true)
	--end
end

function Player:GiveSwep(list, mulClip1) --improved tdm.GiveSwep
	if not list then return end
	local wep = self:Give(type(list) == "table" and list[math.random(#list)] or list)
	mulClip1 = mulClip1 or 3
	if IsValid(wep) then
		wep:SetClip1(wep:GetMaxClip1())
		self:GiveAmmo(wep:GetMaxClip1() * mulClip1, wep:GetPrimaryAmmoType())
	end
end

util.AddNetworkString("setupclass")
hook.Add("PlayerInitialSpawn", "PlayerClass", function(plySend)
	-- wait for the joining client to be able to receive net messages
	local delay = 10

	for _, ply in player.Iterator() do
		if ply == plySend or not ply:GetPlayerClass() then continue end

		delay = delay + 0.03
		timer.Simple(delay, function()
			if not IsValid(plySend) or not IsValid(ply) then return end

			net.Start("setupclass")
			net.WriteEntity(ply)
			net.WriteString(ply.PlayerClassName or "none")
			net.WriteString(ply.PlayerClassNameOld or "")
			net.WriteTable({})
			net.Send(plySend)
		end)
	end
end)

hook.Add("PostPostPlayerDeath", "PlayerClass", function(ply, ragdoll)
	ply:PlayerClassEvent("PlayerDeath")
	ply:SetPlayerClass()
end)

hook.Add("Player Think", "ClassPlyThink", function(ply, time, dtime)
	if ply.organism and ply.organism.godmode then return end
	ply:PlayerClassEvent("Think", time, dtime)
end)
