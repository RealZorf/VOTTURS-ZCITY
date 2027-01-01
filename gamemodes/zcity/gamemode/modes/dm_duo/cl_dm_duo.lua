local MODE = MODE
local teammateColor = Color(65, 235, 155)

function MODE:HUDPaint()
	zb.modes.dm.HUDPaint(self)
	local ply = LocalPlayer()
	if zb.ROUND_STATE ~= 1 or not ply:Alive() or ply:Team() == TEAM_SPECTATOR then return end

	local mate = ply:GetNWEntity("ZB_DuoPartner")
	if not IsValid(mate) or not mate:IsPlayer() or not mate:Alive() or mate:Team() == TEAM_SPECTATOR then return end
	if mate:GetNWEntity("ZB_DuoPartner") ~= ply then return end
	local body = hg.GetCurrentCharacter(mate)
	if not IsValid(body) or body:IsDormant() then return end
	local center = body:WorldSpaceCenter()
	local _, maxs = body:WorldSpaceAABB()
	center.z = maxs.z + 12
	local point = center:ToScreen()
	if point.visible then zb.ESPPerf.DrawLabel(mate:Nick(), point.x, point.y, teammateColor) end
end
