local MODE = MODE

local gold, white, shadow = Color(244, 197, 66), Color(255, 255, 255), Color(0, 0, 0, 200)
local deadAt

local function drawText(text, font, x, y, color, align)
	draw.SimpleText(text, font, x + 1, y + 1, shadow, align)
	draw.SimpleText(text, font, x, y, color, align)
end

function MODE:HUDPaint()
	if zb.ROUND_STATE ~= 1 then return end

	local ply, limits = LocalPlayer(), self.Limits
	drawText("Sandbox " .. string.FormattedTime(math.max(zb.ROUND_START + zb.ROUND_TIME - CurTime(), 0), "%02i:%02i"), "HomigradFontBig", 24, 20, gold)
	drawText(string.format("Props %i/%i   Entities %i/%i   Vehicles %i/%i   NPCs %i/%i",
		ply:GetCount("props"), limits.props, ply:GetCount("sents"), limits.sents,
		ply:GetCount("vehicles"), limits.vehicles, ply:GetCount("npcs"), limits.npcs), "HomigradFont", 24, 56, white)
	drawText("F1 spawn menu   C context menu   Z undo   R with physgun to unfreeze", "HomigradFont", 24, 78, white)

	if ply:Alive() or ply:Team() == TEAM_SPECTATOR then
		deadAt = nil
		return
	end

	deadAt = deadAt or CurTime()
	local left = math.ceil(deadAt + self.RespawnDelay - CurTime())
	drawText(left > 0 and "Respawn in " .. left or "Press SPACE to respawn", "HomigradFontBig", ScrW() / 2, ScrH() * 0.82, white, TEXT_ALIGN_CENTER)
end

function MODE:RoundInfoCalled(round)
	if round == self.name or not IsValid(g_SpawnMenu) or zb.HasAccess(LocalPlayer(), "spawnmenu open") then return end

	g_SpawnMenu:SetHangOpen(false)
	g_SpawnMenu:Close()
	if IsValid(g_ContextMenu) then g_ContextMenu:Close(true) end
end
