for name, side in pairs({
	ww2germansoldier = {
		model = "models/zcity/ww2/german_0%d.mdl",
		faces = 6,
		color = Vector(0.33, 0.39, 0.35),
		noHeadgear = 2,
		coat = {0},
		face = {0, 0, 0, 0, 1, 2},
		soldier = {
			titles = {"Schütze ", "Gefreiter ", "Obergefreiter "},
			helmets = {3, 4},
			rank = {0}
		},
		leader = {
			titles = {"Unteroffizier ", "Feldwebel ", "Leutnant "},
			helmets = {3},
			rank = {1}
		}
	},
	ww2americansoldier = {
		model = "models/zcity/ww2/american_0%d.mdl",
		faces = 9,
		color = Vector(0.55, 0.5, 0.33),
		noHeadgear = 0,
		gear = {0, 0, 0, 1},
		chest_bag = {0, 0, 0, 1},
		soldier = {
			titles = {"Pvt. ", "Pfc. ", "Cpl. "},
			helmets = {1, 2}
		},
		leader = {
			titles = {"Sgt. ", "Lt. "},
			helmets = {3, 4}
		}
	}
}) do
	local CLASS = player.RegClass(name)

	CLASS.CanUseDefaultPhrase = true

	function CLASS.Off(self)
		if CLIENT then return end

		self:SetNetVar("HideArmorRender", false)
	end

	function CLASS.ArmorChanged(self)
		local headgear = self:FindBodygroupByName("headgear")
		local option = self.armors and self.armors["head"] and self.WW2Helmet or side.noHeadgear

		self:SetBodygroup(headgear, option)
		hg.GetCurrentCharacter(self):SetBodygroup(headgear, option)
	end

	function CLASS.On(self)
		if CLIENT then return end

		ApplyAppearance(self, nil, nil, nil, true)

		local Appearance = self.CurAppearance or hg.Appearance.GetRandomAppearance()
		local look = math.random(6) == 1 and side.leader or side.soldier

		Appearance.AAttachments = ""
		self.CurAppearance = Appearance
		self:SetNetVar("Accessories", "none")
		self:SetNetVar("HideArmorRender", true)
		self:SetNWString("PlayerName", look.titles[math.random(#look.titles)] .. Appearance.AName)
		self:SetPlayerColor(side.color)
		self:SetModel(string.format(side.model, math.random(side.faces)))
		self:SetSubMaterial()
		self:SetSkin(0)

		for _, bg in ipairs(self:GetBodyGroups()) do
			local options = look[bg.name] or side[bg.name]
			self:SetBodygroup(bg.id, options and options[math.random(#options)] or math.random(0, bg.num - 1))
		end

		self.WW2Helmet = look.helmets[math.random(#look.helmets)]
		CLASS.ArmorChanged(self)
	end
end
