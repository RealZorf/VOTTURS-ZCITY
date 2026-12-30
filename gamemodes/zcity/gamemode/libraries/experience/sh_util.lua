zb = zb or {}
zb.Experience = zb.Experience or {}

local EXP = zb.Experience

EXP.Badges = {
	{level = 1, name = "Bronze Medal I", icon = "icon16/medal_bronze_1.png"},
	{level = 5, name = "Bronze Medal II", icon = "icon16/medal_bronze_2.png"},
	{level = 10, name = "Bronze Medal III", icon = "icon16/medal_bronze_3.png"},
	{level = 15, name = "Silver Medal I", icon = "icon16/medal_silver_1.png"},
	{level = 20, name = "Silver Medal II", icon = "icon16/medal_silver_2.png"},
	{level = 25, name = "Silver Medal III", icon = "icon16/medal_silver_3.png"},
	{level = 30, name = "Gold Medal I", icon = "icon16/medal_gold_1.png"},
	{level = 35, name = "Gold Medal II", icon = "icon16/medal_gold_2.png"},
	{level = 40, name = "Gold Medal III", icon = "icon16/medal_gold_3.png"},
	{level = 45, name = "Bronze Star I", icon = "icon16/award_star_bronze_1.png"},
	{level = 50, name = "Bronze Star II", icon = "icon16/award_star_bronze_2.png"},
	{level = 55, name = "Bronze Star III", icon = "icon16/award_star_bronze_3.png"},
	{level = 60, name = "Silver Star I", icon = "icon16/award_star_silver_1.png"},
	{level = 65, name = "Silver Star II", icon = "icon16/award_star_silver_2.png"},
	{level = 70, name = "Silver Star III", icon = "icon16/award_star_silver_3.png"},
	{level = 75, name = "Gold Star I", icon = "icon16/award_star_gold_1.png"},
	{level = 80, name = "Gold Star II", icon = "icon16/award_star_gold_2.png"},
	{level = 85, name = "Gold Star III", icon = "icon16/award_star_gold_3.png"},
	{level = 90, name = "Rosette", icon = "icon16/rosette.png"},
	{level = 95, name = "Star", icon = "icon16/star.png"},
	{level = 100, name = "Ruby", icon = "icon16/ruby.png"},
}

function EXP.GetLevelXP(level)
	return 25 * level * (level - 1)
end

function EXP.GetLevel(xp)
	return math.floor((1 + math.sqrt(1 + 0.16 * math.max(xp, 0))) / 2 + 0.000001)
end

function EXP.GetBadge(level)
	for i = #EXP.Badges, 1, -1 do
		if level >= EXP.Badges[i].level then return EXP.Badges[i], i end
	end
end

if CLIENT then
	for _, badge in ipairs(EXP.Badges) do
		badge.mat = Material(badge.icon)
	end
end
