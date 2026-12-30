function zb.GetRoundLimit(cfg)
	local total = 0
	for _, entry in ipairs(cfg.entries) do
		if #entry.modes > 0 then total = total + entry.times end
	end

	return total
end

function zb.GetRoundSlots(cfg, playable)
	local slots = {}
	for i, entry in ipairs(cfg.entries) do
		local modes, total, once = {}, 0
		for _, item in ipairs(entry.modes) do
			if item.chance <= 0 or not playable[item.mode] then continue end
			modes[#modes + 1] = {item.chance, item.mode, item.once}
			total = total + item.chance
			once = once or item.once
		end
		if total == 0 then continue end

		local slot = {entry = i, modes = modes, once = once}
		for _ = 1, entry.times do slots[#slots + 1] = slot end
	end

	return slots
end

function zb.GenerateRounds(slots, history, count)
	local rounds, played = {}, {}
	if #slots == 0 then return rounds end
	for _, name in ipairs(history) do played[name] = true end

	for i = 1, count do
		local slot = slots[(#history + i - 1) % #slots + 1]
		local modes = slot.modes
		if slot.once then
			modes = {}
			for _, item in ipairs(slot.modes) do
				if not item[3] or not played[item[2]] then modes[#modes + 1] = item end
			end
			if #modes == 0 then modes = slot.modes end
		end

		local _, name = hg.WeightedRandomSelect(modes)
		played[name] = true
		rounds[i] = name
	end

	return rounds
end
