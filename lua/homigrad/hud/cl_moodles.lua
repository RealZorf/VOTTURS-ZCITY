local enabled = CreateClientConVar("mzb_MoodleHud_enabled", "1", true, false, "Show status icons like pain and bleeding", 0, 1)
local showIcons = CreateClientConVar("mzb_Disable_moodle", "1", true, false, "Show the status icons on the right side of the screen", 0, 1)
local alwaysShowBody = CreateClientConVar("mzb_popalimbs", "0", true, false, "Keep the body picture visible while unhurt", 0, 1)
local altIcons = CreateClientConVar("mzb_nopixelicons", "0", true, false, "Use smooth icons instead of pixel ones", 0, 1)

local tooltips = {
	pain = {
		[4] = {title = "Agony", text = "Mind-shattering pain. Movement compromised. Death sounds preferable right about now."},
		[3] = {title = "Severe pain", text = "Half-conscious, mind fogged by intense pain."},
		[2] = {title = "Pain", text = "Hurting a decent bit."},
		[1] = {title = "Mild pain", text = "Feeling mild pain."}
	},
	bleeding = {title = "Bleeding", text = "Blood is flowing from a relatively large wound. It's unlikely to be fatal if you're completely healthy."},
	conscious = {
		[4] = {title = "Unconscious", text = "No reaction to any external stimuli. You're out cold."},
		[3] = {title = "Fainting", text = "Barely conscious, feeling like you could fall at any moment."},
		[2] = {title = "Confused", text = "Feeling of confusion and dizziness, difficulty perceiving the world around you."},
		[1] = {title = "Disoriented", text = "Slightly disoriented with mild dizziness."}
	},
	stamina = {
		[4] = {title = "Completely exhausted", text = "Barely able to breathe."},
		[3] = {title = "Very exhausted", text = "Practically unable to move."},
		[2] = {title = "Exhausted", text = "Experiencing discomfort and fatigue, difficulty moving and working."},
		[1] = {title = "Slightly tired", text = "Minor physical strain."}
	},
	fracture = {title = "Limb fracture", text = "You have a broken arm or leg. Movement with the injured limb is difficult and causes severe pain."},
	dislocation = {title = "Joint dislocation", text = "You've dislocated a limb. Try not to use the injured limb and find a way to reset it."},
	amputant = {title = "Amputation", text = "A limb has been amputated. You will never be able to use it again."},
	blood_loss = {
		[4] = {title = "Exsanguination", text = "Blood loss threatens your life. A little more and your heart will stop. Death is inevitable."},
		[3] = {title = "Critical hypovolemia", text = "Severe blood loss. Semi-conscious. You see blurry... Treatment needed."},
		[2] = {title = "Hypovolemia", text = "Weakness and disorientation due to blood loss. You feel very unwell. Treatment recommended."},
		[1] = {title = "Pale", text = "Minor blood loss. Blood pressure is low. You feel slight weakness, skin is pale."}
	},
	cardiac_arrest = {title = "Cardiac arrest", text = "Your heart has stopped beating, which means oxygen no longer reaches your brain."},
	cold = {
		[4] = {title = "Freezing to death", text = "For some unknown reason, you're feeling warm... Good night."},
		[3] = {title = "Hypothermia", text = "Dangerously low temperature, body and mind exhausted from cold. The whole body is gradually failing."},
		[2] = {title = "Cold", text = "Unpleasantly cold. Your body is slowing down."},
		[1] = {title = "Chilly", text = "A bit chilly for comfort."}
	},
	heat = {
		[4] = {title = "Heat stroke", text = "Brain cells are starting to die from intense heat."},
		[3] = {title = "Hyperthermia", text = "Dangerously hot. It's hard for you to bear the heat..."},
		[2] = {title = "Hot", text = "Unpleasantly hot."},
		[1] = {title = "Warm", text = "A bit too warm for comfort."}
	},
	lungs_failure = {title = "Lung failure", text = "Lungs have stopped working due to damage or prolonged absence of breathing cycle."},
	overdose = {
		[4] = {title = "Fatal overdose", text = "Respiratory failure. You're leaving this world in a drug-induced euphoria, but you couldn't care less."},
		[3] = {title = "Overdose", text = "Breathing is hard, euphoria reigns in your head. This is definitely bad for the body. If only this could last forever..."},
		[2] = {title = "Moderate dose", text = "Very relaxed and calm, but your lungs feel heavy. You tire a bit faster than usual. You feel great, for now..."},
		[1] = {title = "Dose", text = "Relaxed and calm. Your body feels numb."}
	},
	oxygen = {
		[4] = {title = "Anoxemia", text = "Your brain is dying from oxygen starvation. The whole body is rapidly failing. Death is inevitable."},
		[3] = {title = "Asphyxia", text = "You're losing consciousness. Tissues are deprived of oxygen. Inevitable brain damage."},
		[2] = {title = "Severe hypoxemia", text = "Insufficient oxygen in the body. Dizziness and numbness in extremities. Something is DEFINITELY wrong."},
		[1] = {title = "Hypoxemia", text = "Low blood oxygen level. Slightly confused, skin is sluggish. Something's not right..."}
	},
	brain_damage = {
		[4] = {title = "Coma", text = "Barely clinging to life, you suffer from severe brain damage. You're a vegetable. Recovery is unlikely."},
		[3] = {title = "Severe neurophysiological deterioration", text = "Severely mentally impaired, barely able to think rationally and remain conscious. Serious brain injury."},
		[2] = {title = "Neurological damage", text = "Severe mental deficit. Limited ability for intellectual thinking and self-sufficiency. Serious brain damage."},
		[1] = {title = "Cognitive impairment", text = "Mental disorders due to brain damage. You feel strange confusion..."}
	},
	adrenaline = {
		[4] = {title = "Adrenaline", text = "Heart working overtime pumping blood. Almost complete absence of pain, surge of strength, and increased resilience."},
		[3] = {title = "Adrenaline", text = "Almost no pain felt. Stamina increased dramatically."},
		[2] = {title = "Adrenaline", text = "Pain dulled. State of heightened alertness."},
		[1] = {title = "Adrenaline", text = "You feel a slight surge of strength."}
	},
	shock = {
		[4] = {title = "Shock", text = "Your body activates the best defense mechanism to cope with this pain. Sweet dreams."},
		[3] = {title = "Shock", text = "The most intense pain of your life clouds your mind and reason, turning you into an animal."},
		[2] = {title = "Shock", text = "Agonizing pain cuts through every cell of your body."},
		[1] = {title = "Shock", text = "Entering a state of shock"}
	},
	trauma = {
		[4] = {title = "Shell-shocked", text = "Terror. Helplessness."},
		[3] = {title = "Severe disorientation", text = "Ringing in ears and the world like a carousel."},
		[2] = {title = "Serious disorientation", text = "Head spinning and everything floating around."},
		[1] = {title = "Mild disorientation", text = "Feeling sleepy."}
	},
	death = {title = "Death", text = "You are dead. Observe what's happening."},
	berserk = {title = "???", text = "That which lurks deep within you thirsts for blood..."},
	berserk_brain_damage = {title = "Brain damage", text = "Mental disorders due to brain damage. You feel strange confusion..."},
	berserk_fracture = {title = "Fracture", text = "You have a broken arm or leg. Movement with the injured limb is difficult, but you don't seem to notice it at all?."},
	berserk_dislocation = {title = "Dislocation", text = "You've dislocated a limb. In any other state, this would be a very painful injury."},
	berserk_adrenaline = {title = "Adrenaline", text = "Heart working overtime pumping blood. Almost complete absence of pain, surge of strength, and increased resilience."},
	berserk_oxygen = {title = "Oxygen deprivation", text = "Low blood oxygen level. Slightly confused, skin is sluggish. What went wrong?."},
	berserk_trauma = {title = "Disorientation", text = "Feeling sleepy... Strange that you can be disoriented at all."},
	berserk_amputant = {title = "Amputation", text = "One of your limbs has been torn off. Traumatic, but that won't stop you, will it?"},
	berserk_cardiac_arrest = {title = "Cardiac arrest", text = "Your heart has stopped... Did you really think you were invincible?"},
	berserk_lungs_failure = {title = "Lung failure", text = "Lungs have stopped working due to damage, prolonged absence of a breathing cycle, or another reason. Looks like you're not so invincible after all, are you?"},
	bleedartery = {title = "Arterial bleeding", text = "An artery has been damaged. Blood is pouring out at a dangerous rate. Without immediate help, the outcome will be fatal."},
	arrhythmia = {title = "Arrhythmia", text = "Your heart rhythm is disrupted. Pulse is dangerously low while the heart beats too fast."},
	fibrillation = {title = "Fibrillation", text = "Chaotic heart contractions. Pulse is critically low, heartbeat is uncontrollably high. How did you let yourself get to this point?"},
}

local limbs = {
	{name = "head", x = 55, y = -15, w = 40, h = 40, furX = -2.5, furY = 63, furSize = 200, damage = "headDamage", amputated = "headamputated"},
	{name = "torso", x = 54, y = 33, w = 56, h = 72, furX = -2.9, furY = 73, furSize = 240, damage = "torsoDamage"},
	{name = "right_arm", x = 83, y = 36, w = 40, h = 80, furX = 1, furY = 64, furSize = 200, damage = "rarm", amputated = "rarmamputated"},
	{name = "left_arm", x = 24, y = 38, w = 40, h = 80, furX = -7, furY = 64, furSize = 200, damage = "larm", amputated = "larmamputated"},
	{name = "right_leg", x = 66, y = 92, w = 48, h = 140, furX = -2.9, furY = 72, furSize = 240, damage = "rleg", amputated = "rlegamputated"},
	{name = "left_leg", x = 35, y = 106, w = 48, h = 108, furX = -4.9, furY = 72, furSize = 240, damage = "lleg", amputated = "llegamputated"}
}

for _, limb in ipairs(limbs) do
	limb.mat = Material("vgui/hud/health_" .. limb.name .. ".png", "smooth")
	limb.furMat = Material("vgui/hud/health_" .. limb.name .. "furry.png", "smooth")
	limb.alpha = 0
end

local iconFiles = {
	pain = "pain_icon", conscious = "conscious_icon", stamina = "stamina_icon", bleeding = "bleeding_icon", fracture = "leg_fracture",
	dislocation = "dislocation", blood_loss = "blood_loss", cardiac_arrest = "cardiac_arrest", cold = "cold", heat = "heat",
	lungs_failure = "lungs_failure", overdose = "overdose", oxygen = "oxygen", brain_damage = "brain_damage", adrenaline = "adrenaline",
	shock = "shock", trauma = "trauma", death = "death", berserk = "berserk", amputant = "amputant", bleedartery = "bleedartery",
	arrhythmia = "arrhythmia", fibrillation = "fibrillation"
}
local icons, backgrounds = {}, {}

local function loadIcons()
	local suffix = altIcons:GetBool() and "alt.png" or ".png"
	for name, file in pairs(iconFiles) do icons[name] = Material("vgui/hud/status_" .. file .. suffix, "smooth") end
	for i = 1, 4 do backgrounds[i] = Material("vgui/hud/status_level" .. i .. "_bg" .. suffix, "smooth") end
	backgrounds[0] = Material("vgui/hud/status_background" .. suffix, "smooth")
	icons.overflow = Material("vgui/hud/overmanydofigaikonok.png", "smooth")
end

loadIcons()
cvars.AddChangeCallback("mzb_nopixelicons", loadIcons, "hg_moodles")

local scrambleChances = {{0.15, 0.025}, {0.2, 0.05}, {0.25, 0.1}, {0.3, 0.175}, {0.35, 0.25}, {0.4, 0.5}, {0.45, 0.7}, {0.5, 0.8}, {0.6, 0.9}, {0.7, 0.85}}
local scrambleLetters = {"m", "b", "n", "o", "a", "u", "c", "v", "w", "q"}

local function scramble(text, brain)
	local chance = 1
	for _, step in ipairs(scrambleChances) do
		if brain <= step[1] then chance = step[2] break end
	end

	return (string.gsub(utf8.force(text), utf8.charpattern, function(char)
		if char ~= " " and math.random() < chance then return scrambleLetters[math.random(#scrambleLetters)] end
	end))
end

local names, levels, count = {}, {}, 0
local appearedAt, lastSeen, pass = {}, {}, 0

local function markSeen(name)
	if lastSeen[name] ~= pass - 1 then appearedAt[name] = CurTime() end
	lastSeen[name] = pass
end

local function add(name, value, two, three, four)
	markSeen(name)
	count = count + 1
	names[count] = name
	levels[count] = value and (value > four and 4 or value > three and 3 or value > two and 2 or 1) or 0
end

local function drawBody(org, furry)
	local hurt = alwaysShowBody:GetBool()
	for _, limb in ipairs(limbs) do
		if (org[limb.damage] or 0) > 0.01 then hurt = true break end
	end

	for _, limb in ipairs(limbs) do
		limb.alpha = Lerp(FrameTime() * 3, limb.alpha, hurt and not org[limb.amputated] and 255 or 0)
		if limb.alpha < 1 then continue end

		local damage = math.Clamp(org[limb.damage] or 0, 0, 1)
		if damage < 0.5 then
			surface.SetDrawColor(128 + 254 * damage, 128 + 74 * damage, 128 - 256 * damage, limb.alpha)
		else
			surface.SetDrawColor(255, 330 * (1 - damage), 0, limb.alpha)
		end

		local x, y = ScrW() - 120, 60
		if furry then
			local size = limb.furSize
			surface.SetMaterial(limb.furMat)
			surface.DrawTexturedRect(x + limb.furX - size * 0.5, y + limb.furY - size * 0.5, size, size)
		else
			surface.SetMaterial(limb.mat)
			surface.DrawTexturedRect(x + limb.x - limb.w * 0.5, y + limb.y - limb.h * 0.5, limb.w, limb.h)
		end
	end
end

local function collectIcons(ply, org)
	count = 0
	if not ply:Alive() or org.alive == false then add("death") return end

	local berserk = org.berserkActive2
	local pain, brain = org.pain or 0, org.brain or 0
	local oxygen = org.o2 and org.o2[1] or 30
	local adrenaline, trauma = org.adrenaline or 0, org.disorientation or 0

	if berserk then
		add("berserk", org.berserk or 0, 0.5, 1.5, 2.5)
	else
		if pain > 10 then add("pain", pain, 25, 40, 60) end

		local arterial = ply.arterialwounds
		if org.arteria == 1 or arterial and next(arterial) then add("bleedartery") end

		local pulse, heartbeat = org.pulse or 70, org.heartbeat or 70
		local fibrillation = pulse <= 20 and heartbeat >= 200
		if fibrillation then add("fibrillation") end

		local blood, temperature = org.blood or 5000, org.temperature or 36.7
		if blood < 4700 then add("blood_loss", -blood, -4500, -3600, -2500) end

		if heartbeat < 1 then
			add("cardiac_arrest")
		elseif not fibrillation and pulse <= 40 and heartbeat >= 170 then
			add("arrhythmia")
		end

		if temperature < 36 then add("cold", -temperature, -35, -33, -31) end
		if temperature > 37 then add("heat", temperature, 38, 39, 40) end
		if (org.bleed or 0) > 0.1 then add("bleeding") end
	end

	if org.lungsfunction == false then add("lungs_failure") end
	if not berserk and (org.analgesia or 0) > 0.1 then add("overdose", org.analgesia, 1, 1.6, 2) end
	if oxygen < 28 then add("oxygen", -oxygen, -23, -14, -8) end
	if brain > 0.01 then add("brain_damage", brain, 0.15, 0.25, 0.3) end
	if adrenaline > 0.3 then add("adrenaline", adrenaline, 0.8, 1.5, 2.1) end
	if not berserk and (org.shock or 0) > 20 then add("shock", org.shock, 10, 25, 35) end
	if trauma > 0.2 then add("trauma", trauma, 1, 2.5, 3) end

	if not berserk then
		local consciousness = org.consciousness or 1
		if consciousness < 0.9 then add("conscious", -consciousness, -0.75, -0.5, -0.25) end

		local stamina = org.stamina
		local fraction = stamina and stamina[1] and stamina[1] / (stamina.max and stamina.max > 0 and stamina.max or 180) or 1
		if fraction < 0.75 then add("stamina", -fraction, -0.74, -0.49, -0.24) end
	end

	if org.llegdislocation or org.rlegdislocation or org.larmdislocation or org.rarmdislocation or org.jawdislocation then add("dislocation") end

	if (org.lleg or 0) >= 0.95 and not org.llegamputated or (org.rleg or 0) >= 0.95 and not org.rlegamputated
		or (org.larm or 0) >= 0.95 and not org.larmamputated or (org.rarm or 0) >= 0.95 and not org.rarmamputated then
		add("fracture")
	end

	if org.llegamputated or org.rlegamputated or org.larmamputated or org.rarmamputated then add("amputant") end
end

local tooltipKey, tooltipTitle, tooltipText
local tooltipStart, tooltipSeen = 0, 0

local function drawTooltip(name, level, iconX, iconY, size, mx, my, org, now)
	local entry = org.berserkActive2 and tooltips["berserk_" .. name] or tooltips[name]
	entry = entry[level] or entry

	local brain = org.brain or 0
	local scrambled = brain > 0.1 and math.floor(brain * 100) or 0
	local key = name .. level .. " " .. scrambled .. entry.title

	if tooltipKey ~= key then
		tooltipKey = key
		tooltipTitle = scrambled > 0 and scramble(entry.title, brain) or entry.title
		tooltipText = scrambled > 0 and scramble(entry.text, brain) or entry.text
		tooltipStart = now
	elseif now - tooltipSeen > 0.1 then
		tooltipStart = now
	end
	tooltipSeen = now

	local eased = 1 - (1 - math.min((now - tooltipStart) / 0.18, 1)) ^ 3
	if eased <= 0.02 then return end

	local titleFont = org.berserkActive2 and "HuyFont" or "DermaDefaultBold"
	local textFont = org.berserkActive2 and "HuyFont" or "DermaDefault"
	surface.SetFont(titleFont)
	local titleW, titleH = surface.GetTextSize(tooltipTitle)
	surface.SetFont(textFont)
	local textW, textH = surface.GetTextSize(tooltipText)

	local w, h = math.max(titleW, textW) + 20, titleH + textH + 24
	local x = math.max(iconX - w - 10 + math.Clamp((mx - iconX + w * 0.5 + 10) * 0.1, -15, 15), 10)
	local y = math.max(iconY + (size - h) * 0.5 + math.Clamp((my - iconY - size * 0.5) * 0.1, -15, 15), 10)
	y = math.min(y, ScrH() - h - 10)

	local boxW, boxH = math.floor(w * eased), math.floor(h * eased)
	local boxX, boxY = math.floor(x - 10 + w - w * eased), math.floor(y - 10)
	local alpha = math.min(eased * 1.5, 1)

	surface.SetDrawColor(25, 25, 35, 240 * alpha)
	surface.DrawRect(boxX, boxY, boxW, boxH)
	surface.SetDrawColor(255, 50, 50, 255 * alpha)
	surface.DrawOutlinedRect(boxX, boxY, boxW, boxH)

	render.SetScissorRect(boxX, boxY, boxX + boxW, boxY + boxH, true)
	draw.SimpleText(tooltipTitle, titleFont, x, y, Color(255, 255, 255, 255 * alpha))
	draw.SimpleText(tooltipText, textFont, x, y + titleH + 4, Color(200, 200, 200, 255 * alpha))
	render.SetScissorRect(0, 0, 0, 0, false)
end

local hovered
local hoverScale = 1

local function drawIcons(ply, org)
	pass = pass + 1
	collectIcons(ply, org)
	if count == 0 then hovered = nil return end

	local now = CurTime()
	local mx, my = gui.MousePos()
	local scale = math.Clamp(ScrH() / 1080, 0.65, 1.6)
	local spacing, size = math.floor(55 * scale), math.floor(58 * scale)
	local baseX, baseY = ScrW() - 10 - size, math.floor(220 * scale)

	local slots = math.max(math.floor((ScrH() - 10 - baseY) / spacing), 1)
	local total, overflow, expanded = count, nil, false
	if count > slots then
		markSeen("overflow")
		overflow = slots
		total = count + 1

		local iconY, columnX = baseY + (slots - 1) * spacing, baseX - spacing
		expanded = mx >= baseX and mx <= baseX + size and my >= iconY and my <= iconY + size
			or mx >= columnX and mx <= columnX + size and my >= baseY and my <= baseY + (count - slots) * spacing + size
		if not expanded then total = slots end
	end

	local function position(i)
		if overflow and i > overflow then return baseX - spacing, baseY + (i - overflow - 1) * spacing end
		return baseX, baseY + (i - 1) * spacing
	end

	local oldHovered = hovered
	hovered = nil
	for i = 1, total do
		local x, y = position(i)
		if mx >= x and mx <= x + size and my >= y and my <= y + size then hovered = i break end
	end
	if hovered and hovered ~= oldHovered then surface.PlaySound("speechbad.wav") end
	hoverScale = Lerp(0.2, hoverScale, hovered and 1.35 or 1)

	local shakeX, shakeY, beatScale = 0, 0, 1
	local pain = org.pain or 0
	if pain > 20 then
		local strength = math.min((pain - 20) / 80, 1) * 5
		shakeX = (math.sin(now * 120) * 0.8 + math.sin(now * 70) * 0.4) * strength
		shakeY = math.cos(now * 2) * 1.2 * strength
	end

	if org.berserkActive2 then
		local time = IsValid(hg.berserkStation) and hg.berserkStation:GetTime() or now % (6 / 7) * 7 / 6
		local beat = math.sin((1 - (time - 0.85) * 7 / 6) * math.pi * 2) ^ 2 * math.Clamp((org.berserk or 0) * 2, 0, 1)
		shakeX = shakeX + math.sin(now * math.pi * 7 / 3) * beat * 5
		shakeY = shakeY + math.cos(now * 0.2) * beat * 4
		beatScale = 1 + beat * 0.2
	end

	local alt = altIcons:GetBool()
	local hoveredX, hoveredY, pullX, pullY = 0, 0, 0, 0
	if hovered then
		hoveredX, hoveredY = position(hovered)
		pullX = math.Clamp((mx - hoveredX - size * 0.5) * 0.15, -30, 30)
		pullY = math.Clamp((my - hoveredY - size * 0.5) * 0.15, -30, 30)
	end

	local tipName, tipLevel, tipX, tipY
	for i = 1, total do
		local index = overflow and i > overflow and i - 1 or i
		local isOverflow = i == overflow
		local name = isOverflow and "overflow" or names[index]

		if isOverflow and expanded then continue end

		local x, y = position(i)
		local drawSize = size * beatScale
		if i == hovered then
			drawSize = drawSize * hoverScale
		elseif hovered then
			local dx, dy = x - hoveredX, y - hoveredY
			local push = (hoverScale - 1) * size * 0.8 / (1 + math.abs(i - hovered) * 0.3) / math.sqrt(dx * dx + dy * dy)
			x, y = x + dx * push, y + dy * push * 0.5
		end

		local age = now - appearedAt[name]
		if age < 1.5 then x = x + math.sin(age * 18) * (1 - age) ^ 3 * 30 end

		x = math.Clamp(x + shakeX, 10, ScrW() - size - 10)
		y = math.Clamp(y + shakeY, 10, ScrH() - size - 10)
		if i == hovered then tipName, tipLevel, tipX, tipY = name, levels[index], x, y end

		local offsetX, offsetY = i == hovered and pullX or 0, i == hovered and pullY or 0
		local centerX, centerY = x + size * 0.5, y + size * 0.5

		if not isOverflow then
			local backSize = alt and drawSize * 0.85 + 2 or drawSize
			surface.SetDrawColor(255, 255, 255, 220)
			surface.SetMaterial(backgrounds[levels[index]])
			surface.DrawTexturedRect(centerX - backSize * 0.5 + offsetX * 0.5, centerY - backSize * 0.5 + offsetY * 0.5, backSize, backSize)
		end

		local iconSize = (drawSize - 4) * (alt and 0.85 or 1)
		surface.SetDrawColor(255, 255, 255, 255)
		surface.SetMaterial(icons[name])
		surface.DrawTexturedRect(centerX - iconSize * 0.5 + offsetX, centerY - iconSize * 0.5 + offsetY, iconSize, iconSize)
	end

	if tipName and tipName ~= "overflow" and not (IsValid(g_SpawnMenu) and g_SpawnMenu:IsVisible()) then
		drawTooltip(tipName, tipLevel, tipX, tipY, size, mx, my, org, now)
	end
end

hook.Add("HUDPaint", "hg_moodles", function()
	if not enabled:GetBool() then return end

	local ply = LocalPlayer()
	local org = IsValid(ply) and ply.new_organism
	if not org then return end

	drawBody(org, ply.PlayerClassName == "furry")
	if showIcons:GetBool() then drawIcons(ply, org) end
end)
