local MODE = MODE

local gold, white, grey, shadow = Color(244, 197, 66), Color(255, 255, 255), Color(190, 190, 190), Color(0, 0, 0, 200)
local counts = {{"Props", "props"}, {"Entities", "sents"}, {"Vehicles", "vehicles"}, {"NPCs", "npcs"}}
local hints = {"F1 Spawn menu", "C Context menu", "Z Undo"}
local deadAt

surface.CreateFont("ZB_Sandbox", {
	font = "Bahnschrift",
	size = ScreenScale(5.5),
	weight = 700
})

local function drawText(text, font, x, y, color, align)
	draw.SimpleText(text, font, x + 1, y + 1, shadow, align)
	draw.SimpleText(text, font, x, y, color, align)
end

function MODE:HUDPaint()
	if zb.ROUND_STATE ~= 1 then return end

	local ply, limits = LocalPlayer(), self.Limits
	local y, step = 16, draw.GetFontHeight("ZB_Sandbox")

	drawText("Sandbox " .. string.FormattedTime(math.max(zb.ROUND_START + zb.ROUND_TIME - CurTime(), 0), "%02i:%02i"), "ScoreboardPlayer", 16, y, gold)
	y = y + draw.GetFontHeight("ScoreboardPlayer") + 2

	for _, row in ipairs(counts) do
		drawText(row[1] .. " " .. ply:GetCount(row[2]) .. "/" .. limits[row[2]], "ZB_Sandbox", 16, y, white)
		y = y + step
	end

	y = y + 4
	for _, hint in ipairs(hints) do
		drawText(hint, "ZB_Sandbox", 16, y, grey)
		y = y + step
	end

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
