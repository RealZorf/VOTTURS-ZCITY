SWARM = {}
_SWARM_NEWDSP = _SWARM_NEWDSP or 0
_SWARM_NEWFR = _SWARM_NEWFR or false

SWARM_CV_BleedCD = GetConVar("swarm_bleedcd")
SWARM_CV_BleedDmg = GetConVar("swarm_bleeddmg")

function SWARM:Psych(time)
	SWARM_PsychEnd = CurTime() + time
end
net.Receive("SWARM(Psych)",function(len, plycaller)
	SWARM:Psych(net.ReadUInt(4))
end)

function SWARM:Knockout(time,aftertime)
	SWARM_KnockoutEnd = CurTime() + time
	SWARM_AfterKnockoutTime = aftertime
end
net.Receive("SWARM(Knockout)",function(len, plycaller)
	SWARM:Knockout(net.ReadFloat(),net.ReadUInt(4))
end)

function SWARM:ApplyBleed(time)
	SWARM_Bleed = (SWARM_Bleed or 0) + time
	SWARM_NextBleed = CurTime()+SWARM_CV_BleedCD:GetFloat()
end
net.Receive("SWARM(ApplyBleed)",function(len, plycaller)
	SWARM:ApplyBleed(net.ReadFloat())
end)

hook.Add("Think","SWARM",function()
	if(SWARM_PsychEnd)then
		_SWARM_IGNOREDSP = true
		LocalPlayer():SetDSP(math.Round(31,33),false)
		_SWARM_IGNOREDSP = nil
		
		if(SWARM_PsychEnd<=CurTime())then
			SWARM_PsychEnd = nil
			LocalPlayer():SetDSP(_SWARM_NEWDSP,_SWARM_NEWFR)
		end
	end
	
	if(SWARM_KnockoutEnd)then
		if(SWARM_KnockoutEnd<=CurTime())then
			SWARM_KnockoutEnd = nil
			SWARM_AfterKnockoutEnd = CurTime() + SWARM_AfterKnockoutTime
		end
	end
	if(SWARM_AfterKnockoutEnd and SWARM_AfterKnockoutEnd<=CurTime())then
		SWARM_AfterKnockoutEnd = nil
	end
end)

local PlayerMeta = FindMetaTable("Player")
SWARM_OLDFUNC_SetDSP = SWARM_OLDFUNC_SetDSP or PlayerMeta.SetDSP
function PlayerMeta:SetDSP(soundFilter,fastReset)
	if(!_SWARM_IGNOREDSP)then
		_SWARM_NEWDSP = soundFilter
		_SWARM_NEWFR = fastReset
	end
	SWARM_OLDFUNC_SetDSP(self,soundFilter,fastReset)
end

hook.Add("CalcMainActivity","Swarm",function(ply,vel)
	if(SWARM_KnockoutEnd)then
		local seqID = ply:LookupSequence("seq_cower")
		if seqID >= 0 then
			return ACT_INVALID, seqID
		end
	end
end)

hook.Add("CreateMove","Swarm",function(cmd)
	if(SWARM_KnockoutEnd)then
		cmd:ClearMovement()
		cmd:SetMouseX(math.Clamp(cmd:GetMouseX(),-6,6))
	end
end)
