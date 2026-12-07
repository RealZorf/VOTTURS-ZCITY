
local MODE = MODE

MODE.ZoneNetVar = "SuperfightersCombatZone"
MODE.ZoneGracePeriod = 30
MODE.ZoneShrinkTime = 140
MODE.ZoneMinRadius = 384

function MODE.GetZoneRadius(zone, now)
	local progress = math.Clamp((now - zone.startsAt) / MODE.ZoneShrinkTime, 0, 1)
	return Lerp(progress, zone.radius, MODE.ZoneMinRadius)
end

function MODE.IsOutsideZone(ply, zone, radius)
	local character = hg.GetCurrentCharacter(ply)
	local pos = IsValid(character) and character:GetPos() or ply:GetPos()
	return pos:DistToSqr(zone.center) > radius * radius
end

hook.Add( "StartCommand", "DisallowShoting", function( ply, mv )
	if zb.CROUND == "superfighters" and (zb.ROUND_START or 0) + 5 > CurTime() then
		mv:RemoveKey(IN_ATTACK)
		mv:RemoveKey(IN_ATTACK2)
	end
end)

function MODE:PlayerCanLegAttack( ply )
	if (zb.ROUND_START or 0) + 5 > CurTime() then
		return false
	end
end
