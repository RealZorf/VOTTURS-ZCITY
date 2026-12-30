zb = zb or {}
zb.Experience = zb.Experience or {}

local EXP = zb.Experience

local CRT_R, CRT_G, CRT_B = 35, 225, 110
local FRAME_R, FRAME_G, FRAME_B = 86, 94, 90
local color_idle = Color(168, 172, 170)
local color_idle_dim = Color(112, 118, 116)
local color_bezel = Color(12, 13, 13)
local color_panel = Color(20, 22, 21)
local color_text = Color(236, 238, 236)
local color_live = Color(CRT_R, CRT_G, CRT_B)
local color_danger = Color(225, 35, 35)
local color_gold = Color(220, 175, 55)
local BEZEL = 3
local INSET = BEZEL + 4
local SND_CLICK = "shitty/tap_depress.wav"
local SND_HOVER = "shitty/tap-resonant.wav"

local boardList = {
	{"level", "LEVEL"}, {"kills", "KILLS"}, {"wins", "WINS"}, {"headshots", "HEADSHOTS"}, {"damage", "DAMAGE"},
	{"longest", "LONGEST"}, {"revives", "REVIVES"}, {"time", "TIME ALIVE"}, {"skill", "SKILL"}, {"points", "POINTS"},
	{"traitorwins", "TRAITOR WINS"}, {"traitorkills", "TRAITOR KILLS"}, {"traitorskilled", "TRAITORS KILLED"},
}

local podium = {Material("icon16/medal_gold_1.png"), Material("icon16/medal_silver_1.png"), (Material("icon16/medal_bronze_1.png"))}

local function S(n)
	return math.max(1, math.Round(n * ScrH() / 1080))
end

local function ClickSound(path)
	LocalPlayer():EmitSound(path, 75, 100, 0.09)
end

local function Num(value)
	return string.Comma(math.Round(value or 0))
end

local function Percent(part, total)
	return (total or 0) > 0 and math.Round((part or 0) / total * 100, 1) .. "%" or "-"
end

local function Ratio(a, b)
	return tostring(math.Round((a or 0) / math.max(b or 0, 1), 2))
end

local function Duration(seconds)
	seconds = seconds or 0
	if seconds < 60 then return math.floor(seconds) .. "s" end
	if seconds < 3600 then return math.floor(seconds / 60) .. "m " .. math.floor(seconds % 60) .. "s" end
	return Num(math.floor(seconds / 3600)) .. "h " .. math.floor(seconds % 3600 / 60) .. "m"
end

local function BoardValue(id, value)
	if id == "level" then return Num(value) .. " XP" end
	if id == "longest" then return math.Round(value, 1) .. " m" end
	if id == "skill" then return tostring(math.Round(value, 2)) end
	if id == "time" then return Duration(value) end
	return Num(value)
end

local function Clip(text, font, maxW)
	surface.SetFont(font)
	if surface.GetTextSize(text) <= maxW then return text end
	local len = utf8.len(text) or #text
	while len > 0 and surface.GetTextSize(utf8.sub(text, 1, len) .. "...") > maxW do len = len - 1 end
	return utf8.sub(text, 1, len) .. "..."
end

local function DrawIcon(mat, x, y, size, alpha)
	surface.SetDrawColor(255, 255, 255, alpha or 255)
	surface.SetMaterial(mat)
	render.PushFilterMag(TEXFILTER.POINT)
	surface.DrawTexturedRect(math.floor(x), math.floor(y), size, size)
	render.PopFilterMag()
end

local function Chip(parent, label, wide, isActive, doClick)
	local btn = vgui.Create("DButton", parent)
	btn:SetText("")
	btn:SetWide(wide)
	btn.OnCursorEntered = function() ClickSound(SND_HOVER) end
	btn.DoClick = function()
		ClickSound(SND_CLICK)
		doClick()
	end
	btn.Paint = function(self, w, h)
		local on, hover = isActive and isActive(), self:IsHovered()
		surface.SetDrawColor(color_bezel)
		surface.DrawRect(0, 0, w, h)
		if on or hover then
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, on and 36 or 16)
			surface.DrawRect(1, 1, w - 2, h - 2)
		end
		surface.SetDrawColor(on and CRT_R or FRAME_R, on and CRT_G or FRAME_G, on and CRT_B or FRAME_B, (on or hover) and 200 or 140)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		draw.SimpleText(label, "ZC_MM_Tiny", w * 0.5, h * 0.5, (on or hover) and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	return btn
end

local function Block(scroll, tall, paint)
	local panel = vgui.Create("DPanel", scroll)
	panel:Dock(TOP)
	panel:SetTall(tall)
	panel:DockMargin(0, 0, S(8), S(8))
	panel.Paint = paint
	return panel
end

local function SectionTitle(title, icon, w, extra)
	DrawIcon(icon, 0, S(15) - 8, 16)
	draw.SimpleText(title, "ZC_MM_Header", S(12) + 14, S(15), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	if extra then draw.SimpleText(extra, "ZC_MM_Tiny", w, S(15), color_idle_dim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER) end
end

local function StatGrid(scroll, title, iconPath, stats, extra)
	local icon = Material(iconPath)
	local top, gap, tileH, columns = S(34), S(6), S(54), 5

	Block(scroll, top + math.ceil(#stats / columns) * (tileH + gap) - gap, function(_, w)
		SectionTitle(title, icon, w, extra)
		local tileW = (w - gap * (columns - 1)) / columns
		for i = 1, #stats do
			local stat = stats[i]
			local x = math.floor((i - 1) % columns * (tileW + gap))
			local y = top + math.floor((i - 1) / columns) * (tileH + gap)
			surface.SetDrawColor(32, 34, 33, 160)
			surface.DrawRect(x, y, tileW, tileH)
			surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
			surface.DrawOutlinedRect(x, y, tileW, tileH, 1)
			draw.SimpleText(stat[1], "ZC_MM_Tiny", x + S(10), y + S(7), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(stat[2], "ZC_MM_Header", x + S(10), y + tileH - S(6), stat[3] or color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM)
		end
	end)
end

local function StatTable(scroll, title, iconPath, headers, rows)
	local icon = Material(iconPath)
	local top, headH, rowH = S(34), S(24), S(30)
	local most = 1
	for i = 1, #rows do most = math.max(most, rows[i].weight) end

	Block(scroll, top + headH + math.max(#rows, 1) * rowH, function(_, w, h)
		SectionTitle(title, icon, w)
		surface.SetDrawColor(32, 34, 33, 160)
		surface.DrawRect(0, top, w, h - top)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 22)
		surface.DrawRect(0, top, w, headH)

		local first = w * 0.32
		local columnW = (w - first - S(12)) / (#headers - 1)
		for i = 1, #headers do
			draw.SimpleText(headers[i], "ZC_MM_Tiny", i == 1 and S(12) or first + columnW * (i - 1), top + headH * 0.5, color_idle_dim, i == 1 and TEXT_ALIGN_LEFT or TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
		end

		if #rows == 0 then
			draw.SimpleText("Nothing here yet, play some rounds", "ZC_MM_Tiny", S(12), top + headH + rowH * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		for i = 1, #rows do
			local row = rows[i]
			local y = top + headH + (i - 1) * rowH
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 18)
			surface.DrawRect(0, y + 1, w * row.weight / most, rowH - 2)
			surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 45)
			surface.DrawRect(0, y, w, 1)
			for j = 1, #row do
				draw.SimpleText(row[j], "ZC_MM_Tiny", j == 1 and S(12) or first + columnW * (j - 1), y + rowH * 0.5, j == 1 and color_text or color_idle, j == 1 and TEXT_ALIGN_LEFT or TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
			end
		end

		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
		surface.DrawOutlinedRect(0, top, w, h - top, 1)
	end)
end

local function BuildProfile(scroll, steamID64, data)
	local stats = data.stats
	local xp = data.experience or 0
	local level = EXP.GetLevel(xp)
	local badge, badgeIndex = EXP.GetBadge(level)
	local levelXP, nextXP = EXP.GetLevelXP(level), EXP.GetLevelXP(level + 1)

	local info = {}
	if data.character and data.character ~= data.name then info[#info + 1] = data.character end
	if data.group then info[#info + 1] = string.upper(data.group) end
	if not data.online and (stats.last_seen or 0) > 0 then info[#info + 1] = "Last seen " .. os.date("%d.%m.%Y %H:%M", stats.last_seen) end
	info[#info + 1] = util.SteamIDFrom64(steamID64)
	info = table.concat(info, "   ")

	local cardH, avatarSize = S(132), S(108)
	local badgeSize = 16 * math.max(1, math.floor(S(64) / 16))
	local rank = data.above and "RANK #" .. Num(data.above + 1) .. " OF " .. Num(data.players) or ""
	local levelText = "LEVEL " .. level .. "   " .. string.upper(badge.name)
	local xpText = Num(xp - levelXP) .. " / " .. Num(nextXP - levelXP) .. " XP"
	local name, clippedAt = data.name
	surface.SetFont("ZC_MM_Tiny")
	local sideW = math.max(surface.GetTextSize(rank), badgeSize)

	local card = Block(scroll, cardH, function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 160)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 160)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		local x, right = S(12) + avatarSize + S(16), w - S(32) - sideW
		if clippedAt ~= w then
			clippedAt = w
			name = Clip(data.name, "ZC_MM_Title", right - x)
		end

		draw.SimpleText(name, "ZC_MM_Title", x, S(10), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		draw.SimpleText(info, "ZC_MM_Tiny", x, S(54), color_idle, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

		draw.SimpleText(levelText, "ZC_MM_Header", x, h - S(32), color_live, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM)
		draw.SimpleText(xpText, "ZC_MM_Tiny", right, h - S(34), color_idle, TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM)
		local barW = right - x
		surface.SetDrawColor(0, 0, 0, 180)
		surface.DrawRect(x, h - S(26), barW, S(10))
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 230)
		surface.DrawRect(x, h - S(26), barW * (xp - levelXP) / (nextXP - levelXP), S(10))

		DrawIcon(badge.mat, w - S(16) - (sideW + badgeSize) * 0.5, S(20), badgeSize)
		draw.SimpleText(rank, "ZC_MM_Tiny", w - S(16) - sideW * 0.5, h - S(14), color_gold, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
	end)

	local avatar = vgui.Create("AvatarImage", card)
	avatar:SetPos(S(12), S(12))
	avatar:SetSize(avatarSize, avatarSize)
	avatar:SetSteamID(steamID64, 184)

	local badgeIcon = Material("icon16/medal_gold_3.png")
	local small = 16 * math.max(1, math.floor(S(32) / 16))
	local nextBadge = EXP.Badges[badgeIndex + 1]
	local nextText = nextBadge and "NEXT: " .. string.upper(nextBadge.name) .. " AT LEVEL " .. nextBadge.level or "ALL UNLOCKED"
	Block(scroll, S(34) + small + S(36), function(_, w, h)
		SectionTitle("LEVEL BADGES", badgeIcon, w, nextText)
		local top = S(34)
		surface.SetDrawColor(32, 34, 33, 160)
		surface.DrawRect(0, top, w, h - top)
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 70)
		surface.DrawOutlinedRect(0, top, w, h - top, 1)

		local cell = w / #EXP.Badges
		for i, entry in ipairs(EXP.Badges) do
			local x = (i - 1) * cell
			if i == badgeIndex then
				surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
				surface.DrawRect(x, top + 1, cell, h - top - 2)
			end
			DrawIcon(entry.mat, x + (cell - small) * 0.5, top + S(8), small, i <= badgeIndex and 255 or 35)
			draw.SimpleText(entry.level, "ZC_MM_Tiny", x + cell * 0.5, h - S(5), i <= badgeIndex and color_text or color_idle_dim, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
		end
	end)

	local karma = data.karma
	local since = (stats.first_seen or 0) > 0 and "SINCE " .. os.date("%d.%m.%Y", stats.first_seen) or nil
	StatGrid(scroll, "ACCOUNT", "icon16/user.png", {
		{"PLAYTIME", data.playtime and Duration(data.playtime) or "-"},
		{"THIS SESSION", data.online and Duration(data.session) or "Offline"},
		{"XP TO NEXT LEVEL", Num(nextXP - xp)},
		{"KARMA", karma and tostring(math.Round(karma, 1)) or "-", karma and (karma >= 70 and color_live or karma < 30 and color_danger or color_gold)},
		{"SKILL", tostring(math.Round(data.skill or 0, 2))},
		{"TOTAL XP", Num(xp)},
		{"POINTS", Num(data.points)},
		{"DONATOR POINTS", Num(data.donpoints)},
		{"TOKENS", data.tokens and Num(data.tokens) or "-"},
		{"POINTSHOP ITEMS", Num(data.items)},
	})

	local progress = data.progress
	StatGrid(scroll, "ALL TIME", "icon16/time.png", {
		{"KILLS", Num(data.kills), color_live},
		{"DEATHS", Num(data.deaths)},
		{"K/D", Ratio(data.kills, data.deaths)},
		{"SUICIDES", Num(data.suicides)},
		{"KILLS PER HOUR", (data.playtime or 0) > 0 and Ratio(data.kills, data.playtime / 3600) or "-"},
		{"TRAITOR WINS", Num(data.traitorWins), color_danger},
		{"KILLS AS TRAITOR", Num(data.traitorKills)},
		{"TRAITORS KILLED", Num(data.traitorsKilled), color_live},
		{"KATANA KILLS", progress.banzai or "0"},
		{"HATCHET KILLS", progress.feral or "0"},
		{"LONGSWORD KILLS", progress.tisbutascratch or "0"},
		{"DEFIB REVIVES", progress.stayingalive or "0"},
		{"CONTAINERS SEARCHED", progress.hoarder or "0"},
		{"TDM WINS AS CT", progress.countermeasure or "0"},
		{"TDM WINS AS T", progress.hostileintent or "0"},
		{"ROUNDS WITHOUT KILLING", progress.pacifist or "0"},
		{"BODIES EATEN", progress.wisconsin or "0"},
		{"WINS AS SHOOTER", progress.tragedy or "0"},
		{"TOKENS SPENT", Num(data.tokensSpent)},
		{"TOKENS FROM PLAYTIME", Num(data.tokensEarned)},
	}, "SAVED BY THE OLDER SYSTEMS, + MEANS IT STOPPED COUNTING THERE")

	StatGrid(scroll, "COMBAT", "icon16/bomb.png", {
		{"KILLS", Num(stats.kills), color_live},
		{"DEATHS", Num(stats.deaths)},
		{"K/D", Ratio(stats.kills, stats.deaths)},
		{"DAMAGE PER ROUND", Num((stats.damage_dealt or 0) / math.max(stats.rounds or 0, 1))},
		{"MOST KILLS IN A ROUND", Num(stats.best_kills)},
		{"HEADSHOT KILLS", Num(stats.headshot_kills)},
		{"SHOTS FIRED", Num(stats.shots)},
		{"ACCURACY", Percent(math.min(stats.bullet_hits or 0, stats.shots or 0), stats.shots)},
		{"HEADSHOT RATE", Percent(stats.headshots, stats.hits)},
		{"LONGEST KILL", math.Round(stats.longest_kill or 0, 1) .. " m"},
		{"DAMAGE DEALT", Num(stats.damage_dealt)},
		{"DAMAGE TAKEN", Num(stats.damage_taken)},
		{"MOST DAMAGE IN A ROUND", Num(stats.best_damage)},
		{"HITS LANDED", Num(stats.hits)},
		{"HITS TAKEN", Num(stats.hits_taken)},
		{"KNOCKOUTS", Num(stats.knockouts)},
		{"LIMBS CUT OFF", Num(stats.amputations)},
		{"THROATS CUT", Num(stats.throats)},
		{"NPC KILLS", Num(stats.npc_kills)},
		{"NPC DAMAGE", Num(stats.damage_npcs)},
	}, since)

	local innocent = (stats.rounds or 0) - (stats.traitor_rounds or 0)
	StatGrid(scroll, "ROUNDS", "icon16/flag_green.png", {
		{"ROUNDS PLAYED", Num(stats.rounds)},
		{"WINS", Num(stats.wins), color_live},
		{"WIN RATE", Percent(stats.wins, stats.rounds)},
		{"SURVIVED", Percent(stats.survived, stats.rounds)},
		{"TIME ALIVE", Duration(stats.time_alive)},
		{"TRAITOR ROUNDS", Num(stats.traitor_rounds)},
		{"TRAITOR WINS", Num(stats.traitor_wins), color_danger},
		{"TRAITOR WIN RATE", Percent(stats.traitor_wins, stats.traitor_rounds)},
		{"OTHER WIN RATE", Percent((stats.wins or 0) - (stats.traitor_wins or 0), innocent)},
		{"KILLS PER ROUND", Ratio(stats.kills, stats.rounds)},
	}, since)

	StatGrid(scroll, "MEDIC", "icon16/heart.png", {
		{"MEDICAL ITEMS USED", Num(stats.heals)},
		{"USED ON OTHERS", Num(stats.heals_others)},
		{"HEARTS RESTARTED", Num(stats.revives), color_live},
		{"CPR COMPRESSIONS", Num(stats.compressions)},
	}, since)

	local rows = {}
	for i, wep in ipairs(data.weapons) do
		local stored = weapons.GetStored(wep.name)
		rows[i] = {
			weight = wep.kills,
			stored and stored.PrintName and language.GetPhrase(stored.PrintName) or string.NiceName(wep.name),
			Num(wep.kills), Num(wep.headshot_kills), Num(wep.shots), Num(wep.hits), Percent(wep.headshots, wep.hits), Num(wep.damage)
		}
	end
	StatTable(scroll, "BEST WEAPONS", "icon16/wrench.png", {"WEAPON", "KILLS", "HS KILLS", "SHOTS", "HITS", "HS RATE", "DAMAGE"}, rows)

	rows = {}
	for i, mode in ipairs(data.modes) do
		rows[i] = {weight = mode.rounds, mode.name, Num(mode.rounds), Num(mode.wins), Percent(mode.wins, mode.rounds), Num(mode.kills), Ratio(mode.kills, mode.rounds)}
	end
	StatTable(scroll, "MODES", "icon16/controller.png", {"MODE", "ROUNDS", "WINS", "WIN RATE", "KILLS", "KILLS / ROUND"}, rows)

	local achIcon = Material("icon16/award_star_gold_1.png")
	local unlocked = data.achievements
	for i = 1, #unlocked do unlocked[i].mat = Material(unlocked[i].img, "smooth mips") end

	local columns, top, gap, tileH, iconSize = 3, S(34), S(6), S(60), S(48)
	local clipped
	Block(scroll, top + math.max(math.ceil(#unlocked / columns), 1) * (tileH + gap) - gap, function(_, w)
		SectionTitle("ACHIEVEMENTS", achIcon, w, #unlocked .. " / " .. data.achievementCount .. " UNLOCKED")
		if #unlocked == 0 then
			draw.SimpleText("No achievements unlocked yet", "ZC_MM_Tiny", S(12), top + tileH * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			return
		end

		local tileW = (w - gap * (columns - 1)) / columns
		local textX = iconSize + S(16)
		if clipped ~= w then
			clipped = w
			for i = 1, #unlocked do
				local ach = unlocked[i]
				ach.title = Clip(ach.name, "ZC_MM_Header", tileW - textX - S(8))
				ach.text = Clip(ach.description, "ZC_MM_Tiny", tileW - textX - S(8))
			end
		end

		for i = 1, #unlocked do
			local ach = unlocked[i]
			local x = math.floor((i - 1) % columns * (tileW + gap))
			local y = top + math.floor((i - 1) / columns) * (tileH + gap)
			surface.SetDrawColor(32, 34, 33, 160)
			surface.DrawRect(x, y, tileW, tileH)
			surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 110)
			surface.DrawOutlinedRect(x, y, tileW, tileH, 1)
			surface.SetDrawColor(255, 255, 255)
			surface.SetMaterial(ach.mat)
			surface.DrawTexturedRect(x + S(6), y + (tileH - iconSize) * 0.5, iconSize, iconSize)
			draw.SimpleText(ach.title, "ZC_MM_Header", x + textX, y + S(8), color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(ach.text, "ZC_MM_Tiny", x + textX, y + tileH - S(9), color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM)
		end
	end)
end

function EXP.DrawAccount(parent, steamID64)
	parent:Clear()
	EXP.Panel = parent

	local view, board, account, boards = "profile", "level", nil, {}
	local own = LocalPlayer():SteamID64()

	parent.Paint = function(_, w, h)
		surface.SetDrawColor(color_bezel.r, color_bezel.g, color_bezel.b, 230)
		surface.DrawRect(0, 0, w, h)
		local ix, iy, iw, ih = BEZEL, BEZEL, w - BEZEL * 2, h - BEZEL * 2
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 200)
		surface.DrawOutlinedRect(ix, iy, iw, ih, 1)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 230)
		surface.DrawRect(ix, iy, 10, 2)
		surface.DrawRect(ix, iy, 2, 10)
		surface.DrawRect(ix + iw - 10, iy, 10, 2)
		surface.DrawRect(ix + iw - 2, iy, 2, 10)
		surface.DrawRect(ix, iy + ih - 2, 10, 2)
		surface.DrawRect(ix, iy + ih - 10, 2, 10)
		surface.DrawRect(ix + iw - 10, iy + ih - 2, 10, 2)
		surface.DrawRect(ix + iw - 2, iy + ih - 10, 2, 10)
		local px, py, pw, ph = ix + 1, iy + 1, iw - 2, ih - 2
		surface.SetDrawColor(color_panel.r, color_panel.g, color_panel.b, 210)
		surface.DrawRect(px, py, pw, ph)
		local step = S(72)
		local ox = (CurTime() * 18) % step
		surface.SetDrawColor(FRAME_R, FRAME_G, FRAME_B, 8)
		for gx = 0, math.ceil(pw / step) do
			surface.DrawRect(px + gx * step - ox, py, 2, ph)
		end
		for gy = 0, math.ceil(ph / step) do
			surface.DrawRect(px, py + gy * step - ox + step, pw, 2)
		end
	end

	local header = vgui.Create("DPanel", parent)
	header:Dock(TOP)
	header:SetTall(S(36))
	header:DockMargin(INSET, INSET, INSET, 0)
	header.Paint = function(_, w, h)
		surface.SetDrawColor(32, 34, 33, 210)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 36)
		surface.DrawRect(0, 0, w, h)
		draw.SimpleText(view == "profile" and "ACCOUNT" or "LEADERBOARD", "ZC_MM_Header", S(12), h * 0.5, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local chips = vgui.Create("DPanel", parent)
	chips:Dock(TOP)
	chips:SetTall(S(30))
	chips:DockMargin(INSET, S(8), INSET, 0)
	chips:SetPaintBackground(false)
	chips:SetVisible(false)

	local scroll = vgui.Create("DScrollPanel", parent)
	scroll:Dock(FILL)
	scroll:DockMargin(INSET, S(8), INSET, INSET)
	scroll:SetPaintBackground(false)

	local list = vgui.Create("DButton", parent)
	list:SetText("")
	list:Dock(FILL)
	list:DockMargin(INSET, S(8), INSET, INSET)
	local listBar = vgui.Create("DVScrollBar", list)
	listBar:Dock(RIGHT)

	for _, bar in ipairs({scroll:GetVBar(), listBar}) do
		bar:SetWide(S(8))
		bar:SetHideButtons(true)
		bar.Paint = function(_, w, h)
			surface.SetDrawColor(0, 0, 0, 70)
			surface.DrawRect(1, 0, w - 2, h)
		end
		bar.btnGrip.Paint = function(self, w, h)
			local hover = self:IsHovered()
			surface.SetDrawColor(hover and CRT_R or FRAME_R, hover and CRT_G or FRAME_G, hover and CRT_B or FRAME_B, hover and 180 or 130)
			surface.DrawRect(1, 0, w - 2, h)
		end
	end

	local function Message(text)
		Block(scroll, S(40), function(_, _, h)
			draw.SimpleText(text, "ZC_MM_Tiny", S(12), h * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end)
	end

	local Show

	local rowH, step, hovered = S(38), S(42), nil
	local rankX, badgeX, nameX, rightX = S(14), S(60), S(90), S(16)

	function list:OnVScroll() end

	function list:OnMouseWheeled(delta)
		return listBar:OnMouseWheeled(delta)
	end

	function list:PerformLayout(_, h)
		listBar:SetUp(h, boards[board] and #boards[board].rows * step or 0)
	end

	function list:DoClick()
		local entry = boards[board].rows[hovered]
		if not entry then return end
		ClickSound(SND_CLICK)
		steamID64, account = entry.id, nil
		Show("profile")
	end

	function list:Paint(w, h)
		local data = boards[board]
		local rows = data.rows
		local offset = math.floor(listBar:GetScroll())
		local last = math.min(math.ceil((offset + h) / step), #rows)

		if not data.done and last > #rows - 50 and data.wait < RealTime() then
			data.wait = RealTime() + 2
			net.Start("zb_leaderboard")
				net.WriteString(board)
				net.WriteUInt(data.page, 8)
			net.SendToServer()
		end

		if #rows == 0 then
			draw.SimpleText(data.done and "Nobody is on this board yet" or "Loading", "ZC_MM_Tiny", rankX, rowH * 0.5, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			return
		end

		local _, mouseY = self:CursorPos()
		local hover = self:IsHovered() and math.floor((mouseY + offset) / step) + 1 or 0
		if hover ~= hovered then
			hovered = hover
			if rows[hover] then ClickSound(SND_HOVER) end
		end

		w = w - rightX
		for i = math.floor(offset / step) + 1, last do
			local entry, y = rows[i], (i - 1) * step - offset
			local cy, isOwn = y + rowH * 0.5, entry.id == own

			if entry.name == "" then
				entry.name = "Unknown"
				steamworks.RequestPlayerInfo(entry.id, function(name)
					if name and name ~= "" then entry.name = name end
				end)
			end

			surface.SetDrawColor(32, 34, 33, i == hover and 210 or 160)
			surface.DrawRect(0, y, w, rowH)
			surface.SetDrawColor(isOwn and CRT_R or FRAME_R, isOwn and CRT_G or FRAME_G, isOwn and CRT_B or FRAME_B, isOwn and 160 or 70)
			surface.DrawOutlinedRect(0, y, w, rowH, 1)
			if isOwn then
				surface.SetDrawColor(CRT_R, CRT_G, CRT_B, 220)
				surface.DrawRect(0, y, 3, rowH)
			end

			if podium[i] then
				DrawIcon(podium[i], rankX, cy - 8, 16)
			else
				draw.SimpleText("#" .. i, "ZC_MM_Tiny", rankX, cy, color_idle_dim, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end
			DrawIcon(entry.badge, badgeX, cy - 8, 16)
			draw.SimpleText(entry.name, "ZC_MM_Header", nameX, cy, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(entry.level, "ZC_MM_Tiny", w * 0.7, cy, color_idle, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
			draw.SimpleText(entry.text, "ZC_MM_Header", w - rankX, cy, i <= 3 and color_gold or color_text, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
		end
	end

	function Show(newView)
		view = newView
		chips:SetVisible(view == "board")
		list:SetVisible(view == "board")
		scroll:SetVisible(view == "profile")
		parent:InvalidateLayout()

		if view == "board" then
			boards[board] = boards[board] or {rows = {}, seen = {}, page = 0, wait = 0}
			listBar:SetScroll(0)
			list:InvalidateLayout()
			return
		end

		scroll:Clear()
		scroll:GetVBar():SetScroll(0)
		if account then
			BuildProfile(scroll, steamID64, account)
		else
			Message("Loading")
			net.Start("zb_account")
				net.WriteString(steamID64)
			net.SendToServer()
		end
	end

	function parent:OnAccount(id, data)
		if id ~= steamID64 then return end
		account = data.name and data
		if view ~= "profile" then return end
		if account then
			Show("profile")
		else
			scroll:Clear()
			Message("This player has no account yet")
		end
	end

	function parent:OnBoard(id, page, rows)
		local data = boards[id]
		if not data or page ~= data.page then return end

		for _, entry in ipairs(rows) do
			if data.seen[entry.id] then continue end
			data.seen[entry.id] = true

			local level = EXP.GetLevel(entry.xp)
			entry.badge, entry.level, entry.text = EXP.GetBadge(level).mat, "LEVEL " .. level, BoardValue(id, entry.value)
			data.rows[#data.rows + 1] = entry
		end

		data.page, data.wait, data.done = page + 1, 0, #rows < 200 or page == 255
		if id == board then list:InvalidateLayout() end
	end

	local function HeaderChip(label, wide, isActive, doClick)
		local chip = Chip(header, label, S(wide), isActive, doClick)
		chip:Dock(RIGHT)
		chip:DockMargin(0, S(5), S(6), S(5))
	end

	if parent.Close then HeaderChip("X", 30, nil, function() parent:Close() end) end
	HeaderChip("LEADERBOARD", 120, function() return view == "board" end, function()
		boards = {}
		Show("board")
	end)
	HeaderChip("MY ACCOUNT", 110, function() return view == "profile" and steamID64 == own end, function()
		steamID64, account = own, nil
		Show("profile")
	end)
	if steamID64 ~= own then
		local first = steamID64
		HeaderChip("PROFILE", 90, function() return view == "profile" and steamID64 == first end, function()
			steamID64, account = first, nil
			Show("profile")
		end)
	end

	surface.SetFont("ZC_MM_Tiny")
	for _, entry in ipairs(boardList) do
		local chip = Chip(chips, entry[2], surface.GetTextSize(entry[2]) + S(22), function() return board == entry[1] end, function()
			board = entry[1]
			Show("board")
		end)
		chip:Dock(LEFT)
		chip:DockMargin(0, 0, S(6), 0)
	end

	Show("profile")
end
