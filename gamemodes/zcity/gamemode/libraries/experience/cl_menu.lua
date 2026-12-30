zb = zb or {}
zb.Experience = zb.Experience or {}

local EXP = zb.Experience

net.Receive("zb_account", function()
	local steamID64, data = net.ReadString(), net.ReadTable()
	if IsValid(EXP.Panel) then EXP.Panel:OnAccount(steamID64, data) end
end)

net.Receive("zb_leaderboard", function()
	local id, page, rows = net.ReadString(), net.ReadUInt(8), {}
	for i = 1, net.ReadUInt(8) do
		rows[i] = {id = net.ReadUInt64(), name = net.ReadString(), value = net.ReadDouble(), xp = net.ReadUInt(32)}
	end
	if IsValid(EXP.Panel) then EXP.Panel:OnBoard(id, page, rows) end
end)

net.Receive("zb_levelup", function()
	local level = net.ReadUInt(16)
	table.insert(hg.achievements.NewAchievements, 1, {time = CurTime() + 7.5, name = "Level " .. level, label = "LEVEL UP", badge = EXP.GetBadge(level).mat})
	surface.PlaySound("homigrad/vgui/achievement_earned.wav")
end)

function EXP.AccountMenu(ply)
	if ply:IsBot() then return end
	if IsValid(EXP.OpenedAccount) then EXP.OpenedAccount:Remove() end

	local frame = vgui.Create("EditablePanel")
	EXP.OpenedAccount = frame
	frame:SetSize(math.min(ScrW() * 0.86, ScrH() * 1.18), ScrH() * 0.86)
	frame:Center()
	frame:SetAlpha(0)
	frame:AlphaTo(255, 0.12)
	hg.MakeBackPopup(frame)
	hg.AddSpaceCloseFooter(frame)

	function frame:Close()
		if self.Closing then return end
		self.Closing = true
		self:AlphaTo(0, 0.1, 0, function()
			if IsValid(self) then self:Remove() end
		end)
	end

	EXP.DrawAccount(frame, ply:SteamID64())
end
