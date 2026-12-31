local lifetime, previousLifetime, revealSpeed = 4.2, 2.4, 24
local maxDistance, fadeDistance, whisperScale = 900, 700, 0.6
local wrapWidth = 320

local fonts = {}
for name, font in pairs({
	Main = {weight = 800, 28, 24, 20},
	Whisper = {weight = 650, italic = true, 22, 19, 16},
	Typing = {weight = 900, 24, 20, 17}
}) do
	fonts[name] = {}
	for step, size in ipairs(font) do
		fonts[name][step] = "PAT_TextPresence_" .. name .. step
		surface.CreateFont(fonts[name][step], {
			font = "Bahnschrift",
			size = size,
			weight = font.weight,
			italic = font.italic,
			antialias = true,
			extended = true
		})
	end
end

function hg.ShowSpeech(ply, text, whisper)
	if text == "" then return end

	text = utf8.force(text)

	local now = CurTime()
	local chars = utf8.len(text)
	local reveal = now + math.Clamp(chars / revealSpeed, 0.22, 3.8)
	local previous = ply.speech

	if previous then
		previous.previous = nil
		previous.reveal = 0
		previous.expire = now + previousLifetime
	end

	ply.speech = {
		text = text,
		chars = chars,
		whisper = whisper,
		start = now,
		reveal = reveal,
		expire = reveal + lifetime,
		previous = previous
	}
end

hook.Add("HG_OnOtrub", "ClearTextPresence", function()
	for _, ply in player.Iterator() do ply.speech = nil end
end)

local function drawOutlined(text, x, y, r, g, b, a, outline)
	surface.SetTextColor(255, 255, 255, outline)
	for ox = -1, 1 do
		for oy = -1, 1 do
			surface.SetTextPos(math.ceil(x + ox), math.ceil(y + oy))
			surface.DrawText(text)
		end
	end

	surface.SetTextColor(r, g, b, a)
	surface.SetTextPos(math.ceil(x), math.ceil(y))
	surface.DrawText(text)
end

local function getDistanceLook(distance, whisper)
	local scale = whisper and whisperScale or 1
	local far, fade = maxDistance * scale, fadeDistance * scale
	local fraction = (distance - fade * 0.35) / (far - fade * 0.35)

	return 255 * math.Clamp((far - distance) / (far - fade), 0, 1), fraction >= 0.72 and 3 or fraction >= 0.36 and 2 or 1,
		math.floor(math.Clamp((distance - fade * 0.72) / (far - fade * 0.72), 0, 1) * 100)
end

local function drawSpeech(speech, now, x, y, distance, color, isPrevious)
	local whisper = speech.whisper
	local alpha, step, hidden = getDistanceLook(distance, whisper)
	alpha = math.floor(alpha * (isPrevious and 0.55 or 1) * math.Clamp((speech.expire - now) / (isPrevious and 0.5 or 0.45), 0, 1))
	if alpha <= 0 then return 0 end

	local font = fonts[whisper and "Whisper" or "Main"][step]
	local shown = now >= speech.reveal and speech.chars or math.max(math.floor(speech.chars * (now - speech.start) / (speech.reveal - speech.start)), 1)
	surface.SetFont(font)

	if speech.shown ~= shown or speech.hidden ~= hidden or speech.font ~= font then
		speech.shown, speech.hidden, speech.font = shown, hidden, font

		local text = shown < speech.chars and string.sub(speech.text, 1, utf8.offset(speech.text, shown) - 1) or speech.text
		if hidden > 0 then
			local hash, index = 0, 0
			for i = 1, math.min(#text, 32) do hash = (hash + string.byte(text, i) * i) % 997 end

			text = string.gsub(text, utf8.charpattern, function(char)
				index = index + 1
				if char ~= " " and char ~= "\t" and (index * 17 + hash) % 100 < hidden then return "•" end
			end)
		end

		local lines, widths, line, width = {}, {}, "", 0
		for _, word in ipairs(string.Explode(" ", text)) do
			local longer = line == "" and word or line .. " " .. word
			local longerWidth = surface.GetTextSize(longer)

			if line ~= "" and longerWidth > wrapWidth * (whisper and 0.85 or 1) then
				lines[#lines + 1], widths[#widths + 1] = line, width
				line, width = word, surface.GetTextSize(word)
			else
				line, width = longer, longerWidth
			end
		end
		if line ~= "" or #lines == 0 then lines[#lines + 1], widths[#widths + 1] = line, width end

		speech.lines, speech.widths = lines, widths
		speech.lineHeight = select(2, surface.GetTextSize("Ag"))
	end

	local lines, height = speech.lines, speech.lineHeight + 2
	local progress = (now - speech.reveal) / (speech.expire - speech.reveal)

	for i = #lines, 1, -1 do
		local age = #lines - i
		local lineAlpha = alpha * (isPrevious and 0.65 or 1) * (age == 0 and 1 or math.max(0.16, 0.58 - age * 0.18))
		if not isPrevious and age > 0 then
			lineAlpha = lineAlpha * math.Clamp((math.Clamp(1 - age / #lines, 0.15, 0.9) - progress) / 0.16, 0, 1)
		end

		lineAlpha = math.floor(lineAlpha)
		if lineAlpha > 0 then
			drawOutlined(lines[i], x - speech.widths[i] / 2, y - speech.lineHeight - age * height, color.r, color.g, color.b,
				math.floor(math.min(math.floor(lineAlpha * 1.55), 255) * (whisper and 0.9 or 1)), math.floor(lineAlpha * 0.14))
		end
	end

	return #lines * height - 2
end

hook.Add("HUDPaint", "PAT_TextPresence_Draw", function()
	local now, eyePos = CurTime(), EyePos()
	local lply = LocalPlayer()

	for _, ply in player.Iterator() do
		local speech = ply.speech
		if speech and (now >= speech.expire or not ply:Alive() or ply.organism and ply.organism.otrub) then
			ply.speech = nil
			speech = nil
		end

		if not speech and not (ply:IsTyping() and ply:Alive()) then continue end

		local char = hg.GetCurrentCharacter(ply)
		if char:IsDormant() then continue end

		local bone = char:LookupBone("ValveBiped.Bip01_Head1")
		local matrix = bone and char:GetBoneMatrix(bone)
		local pos = matrix and matrix:GetTranslation() + Vector(0, 0, 9) or char:WorldSpaceCenter() + Vector(0, 0, 38)
		local distance = eyePos:Distance(pos)
		if distance >= maxDistance then continue end

		local screen = pos:ToScreen()
		if not screen.visible then continue end

		if (ply.speechTraceAt or 0) <= now then
			ply.speechTraceAt = now + 0.09

			local trace = {start = eyePos, mask = MASK_SHOT, filter = {lply, hg.GetCurrentCharacter(lply), ply, char, GetViewEntity()}}
			for offset = 0, 16, 8 do
				trace.endpos = pos - Vector(0, 0, offset)
				ply.speechVisible = not util.TraceLine(trace).Hit
				if ply.speechVisible then break end
			end
		end
		if not ply.speechVisible then continue end

		if not speech then
			local alpha, step = getDistanceLook(distance, ply.ChatWhisper)
			alpha = math.floor(alpha * 0.9)
			if alpha <= 0 then continue end

			local phase = now * 5
			local dots = phase % 3 > 2 and "..." or phase % 3 > 1 and ".." or "."
			surface.SetFont(fonts.Typing[step])
			local w, h = surface.GetTextSize(dots)
			drawOutlined(dots, screen.x - w / 2, screen.y - 32 - h / 2, 255, 220, 160, math.floor(alpha * (145 + math.abs(math.sin(phase)) * 110) / 255), math.floor(alpha * 0.8))
			continue
		end

		local color = ply:GetPlayerColor():ToColor()
		local height = drawSpeech(speech, now, screen.x, screen.y + (speech.whisper and 6 or 0), distance, color)

		if speech.previous then
			if now >= speech.previous.expire then
				speech.previous = nil
			else
				drawSpeech(speech.previous, now, screen.x, screen.y - height - 8, distance, color, true)
			end
		end
	end
end)
