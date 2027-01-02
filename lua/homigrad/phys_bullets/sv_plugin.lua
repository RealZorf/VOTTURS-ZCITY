hg.PhysBullet = hg.PhysBullet or {}
local PLUGIN = hg.PhysBullet
PLUGIN.NetMaxCreateBullet = 250
PLUGIN.NetCreateUsage = PLUGIN.NetCreateUsage or 0
PLUGIN.NetCreateLast = PLUGIN.NetCreateLast or 0
PLUGIN.NetMaxUpdateBullet = 300
PLUGIN.NetUpdateUsage = PLUGIN.NetUpdateUsage or 0
PLUGIN.NetUpdateLast = PLUGIN.NetUpdateLast or 0
PLUGIN.NetCDCreateBullet = 0.1
PLUGIN.NetCDUpdateBullet = 1
PLUGIN.NetCDRemoveBullet = 0.1 --; Unused

util.AddNetworkString("HG.Plugin[bullet](CreateBullet)")
util.AddNetworkString("HG.Plugin[bullet](UpdateBullet)")
util.AddNetworkString("HG.Plugin[bullet](RemoveBullet)")

function PLUGIN.NetworkWriteBulletsTable(bullet, net_table)
	for _, info in ipairs(net_table) do
		local key = info[1]
		local write = info[2]
		
		if(write(bullet[key]) == false)then
			return false
		end
	end
end

function PLUGIN.NetworkBulletUpdate(bullet, ply, forced)
	if(PLUGIN.NetUpdateLast and PLUGIN.NetUpdateLast + 1 <= CurTime())then
		PLUGIN.NetUpdateLast = CurTime()
		PLUGIN.NetUpdateUsage = 0
	end

	if(forced or PLUGIN.NetUpdateUsage < PLUGIN.NetMaxUpdateBullet)then
		local recipients = RecipientFilter(true)
		
		recipients:AddPVS(bullet.Pos)
		
		PLUGIN.NetUpdateUsage = PLUGIN.NetUpdateUsage + recipients:GetCount()
	
		net.Start("HG.Plugin[bullet](UpdateBullet)", true)
			if(PLUGIN.NetworkWriteBulletsTable(bullet, PLUGIN.NetworkTableUpdate) == false)then
				net.Abort()
				return false
			end
		
		if(ply)then
			net.Send(ply)
		else
			net.Send(recipients)
		end
	end
end

function PLUGIN.NetworkBulletFull(bullet, ply, forced)
	if(PLUGIN.NetCreateLast and PLUGIN.NetCreateLast + 1 <= CurTime())then
		PLUGIN.NetCreateLast = CurTime()
		PLUGIN.NetCreateUsage = 0
	end
	
	-- Resends to a single player do not use up the shared broadcast budget
	if(ply or forced or PLUGIN.NetCreateUsage < PLUGIN.NetMaxCreateBullet)then
		local recipients = RecipientFilter(true)
		
		recipients:AddPVS(bullet.Pos)
	
		if(not ply)then
			PLUGIN.NetCreateUsage = PLUGIN.NetCreateUsage + recipients:GetCount()
		end
	
		net.Start("HG.Plugin[bullet](CreateBullet)", true)
			if(PLUGIN.NetworkWriteBulletsTable(bullet, PLUGIN.NetworkTableFull) == false)then
				net.Abort()
				return false
			end
		
		if(ply)then
			net.Send(ply)
		else
			net.Send(recipients)
		end
	end
end

function PLUGIN.NetworkBulletRemove(bullet, ply)
	net.Start("HG.Plugin[bullet](RemoveBullet)", true)
		PLUGIN.net_writekey(bullet.Key)
	
	if(ply)then
		net.Send(ply)
	else
		net.SendPVS(bullet.Pos)
	end
end

local RESEND_KEY_DELAY = 0.5
local RESEND_MAX_PER_SECOND = 30

local function canResendBullet(ply, key)
	local now = CurTime()
	local state = ply.HG_PHYSBULLET_Resend

	if(not state)then
		state = {start = now, count = 0, keys = {}}
		ply.HG_PHYSBULLET_Resend = state
	end

	if(state.start + 1 <= now or state.start > now)then
		state.start = now
		state.count = 0

		for old_key, next_time in pairs(state.keys) do
			if(next_time <= now)then
				state.keys[old_key] = nil
			end
		end
	end

	if(state.count >= RESEND_MAX_PER_SECOND or (state.keys[key] or 0) > now)then return false end

	state.count = state.count + 1
	state.keys[key] = now + RESEND_KEY_DELAY
	return true
end

net.Receive("HG.Plugin[bullet](CreateBullet)", function(len, ply)
	-- if(not ply.HG_PHYSBULLET_LastFullNet or (ply.HG_PHYSBULLET_LastFullNet + PLUGIN.NetCDCreateBullet) <= CurTime())then
	local bullet_key = PLUGIN.net_readkey()
	local bullet = PLUGIN.BulletsTable[bullet_key]
	
	if(bullet and ply:TestPVS(bullet.Pos) and canResendBullet(ply, bullet_key))then
		PLUGIN.NetworkBulletFull(bullet, ply)
	end
	-- end
end)