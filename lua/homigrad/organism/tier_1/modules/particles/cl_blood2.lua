hg.bloodparticles2 = hg.bloodparticles2 or {}
bloodparticles_hook = bloodparticles_hook or {}

local result = {}
local tr = {
    mask = MASK_SOLID_BRUSHONLY,
    output = result
}

local LerpVector = LerpVector

local table_remove = table.remove

local util_TraceLine = util.TraceLine
local render_SetMaterial = render.SetMaterial
local render_DrawSprite = render.DrawSprite

local color = Color(90,0,0,122)

bloodparticles_hook[3] = function(anim_pos)
    local parts = hg.bloodparticles2
    local time = CurTime()

    for i = 1, #parts do
        local part = parts[i]
        local animpos = math.max((part[7] - time) / part[8], 0)
        local sizeing = part.water and math.max(1 - animpos, 0.1) or 1
        color.a = (part.water and 200 or 122) * animpos
        render_SetMaterial(part[4])
        render_DrawSprite(LerpVector(anim_pos, part[2], part[1]), part[5] * sizeing, part[6] * sizeing, color)
    end
end

local waterOffset = Vector(0, 0, 7)

local radius = 20000
local radiusSqr = radius * radius

hook.Add("InitPostEntity", "sizeget2", function()
	radius = hg.GetWorldSize()
    radiusSqr = radius * radius
end)

bloodparticles_hook[4] = function(mul)
    local parts = hg.bloodparticles2
    local time = CurTime()
    local drag = 1 - 0.5 * mul

    for i = #parts, 1, -1 do
        local part = parts[i]
        if part[7] <= time then table_remove(parts, i) continue end

        local pos, posSet, vel = part[1], part[2], part[3]

        tr.start = posSet
        tr.endpos = posSet + vel * mul
        util_TraceLine(tr)

        local hitPos = result.HitPos
        if result.Hit or radiusSqr < hitPos:LengthSqr() then table_remove(parts, i) continue end

        pos:Set(posSet)
        posSet:Set(hitPos)
        vel:Mul(drag)

        if bit.band(util.PointContents(pos + waterOffset), CONTENTS_WATER) != CONTENTS_WATER then
            vel[3] = -5
        end
    end
end
