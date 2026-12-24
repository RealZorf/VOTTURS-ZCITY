local CHANNEL = "zc_floor_blood"
local marks = {}
local material = CreateMaterial("zc_floor_blood_film", "UnlitGeneric", {
    ["$basetexture"] = "detail/metal_detail_01", ["$model"] = 1, ["$nocull"] = 1,
    ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1
})

local poolMaterial = CreateMaterial("zc_floor_blood_pool", "UnlitGeneric", {
    ["$basetexture"] = "vgui/white", ["$model"] = 1, ["$nocull"] = 1,
    ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1
})

local function release(m)
    if m.mesh then
        m.mesh:Destroy()
        m.mesh = nil
    end
end

local function clear()
    for _, m in pairs(marks) do release(m) end
    marks = {}
end

hook.Add("PostCleanupMap", CHANNEL, clear)
hook.Add("ShutDown", CHANNEL, clear)

net.Receive(CHANNEL .. "_v2", function()
    local count = net.ReadUInt(8)
    if count == 0 then clear() return end
    for i = 1, count do
        local id = net.ReadUInt(9)
        if not net.ReadBool() then
            if marks[id] then release(marks[id]) end
            marks[id] = nil
        else
            local pos, normal = net.ReadVector(), net.ReadNormal()
            local kind = net.ReadUInt(2)
            local size, expires = net.ReadUInt(8), net.ReadFloat()
            local yaw, left, tail
            if kind == 2 then
                size = size / 255
                yaw = net.ReadUInt(8) * 360 / 256
                left = net.ReadBool()
            else
                size = size / 8
                tail = kind == 1 and net.ReadVector()
            end
            local m = marks[id]
            if not m or yaw or tail or m.pos:DistToSqr(pos) > 0.01 or size < m.target then
                if m then release(m) end
                m = {pos = pos, normal = normal, tail = tail, yaw = yaw, left = left,
                    size = (tail or yaw) and size or size * 0.75,
                    seed = id * 1.73, nextBuild = 0}
                marks[id] = m
            end
            m.target, m.expires = size, expires
        end
    end
end)

local function supported(pos, normal)
    local tr = util.TraceLine({start = pos + normal * 2, endpos = pos - normal * 2, mask = MASK_SOLID_BRUSHONLY})
    return tr.HitWorld and not tr.StartSolid and tr.HitPos:DistToSqr(pos) < 0.36 and tr.HitNormal:Dot(normal) > 0.98
end

local sin, cos, min, max = math.sin, math.cos, math.min, math.max
local segments = 64

local function noise(seed)
    local n = sin(seed * 127.1) * 43758.5453
    return n - math.floor(n)
end

local function poolOutline(m)
    local normal, seed = m.normal, m.seed
    local x = normal:Angle():Right()
    local y = normal:Cross(x)
    local floor = util.TraceLine({start = m.pos + normal * 2, endpos = m.pos - normal * 2, mask = MASK_SOLID_BRUSHONLY})
    local mat = floor.MatType
    m.absorb = (mat == MAT_SAND or mat == MAT_DIRT or mat == MAT_SNOW or mat == MAT_GRASS) and 0.94
        or mat == MAT_WOOD and 0.7 or (mat == MAT_CONCRETE or mat == MAT_TILE) and 0.55
        or mat == MAT_METAL and 0.12 or 0.42
    local outline = {}
    local phase = seed * 2.7
    local lightX = render.GetLightColor(m.pos + vector_up + x * 12) - render.GetLightColor(m.pos + vector_up - x * 12)
    local lightY = render.GetLightColor(m.pos + vector_up + y * 12) - render.GetLightColor(m.pos + vector_up - y * 12)
    local bright = x * (lightX.x + lightX.y + lightX.z) + y * (lightY.x + lightY.y + lightY.z)
    bright = bright:LengthSqr() < 0.01 and Vector(0.6, -0.8, 0) or bright:GetNormalized()
    for i = 1, segments do
        local a = i * math.pi * 2 / segments
        local dir = x * cos(a) + y * sin(a)
        local b = a + phase
        local lobe = sin(3 * b + seed) * 0.09 + cos(5 * b - phase) * 0.065
        local ridge = max(0, sin(8 * b + 2 * sin(3 * a + seed))) ^ 4
        local rough = noise(seed + i * 0.53)
        local reach = 0.9 + 0.15 * cos(b) + 0.16 * cos(2 * b + seed) + lobe
            + 0.045 * sin(11 * b + seed) - math.Clamp(dir.z * 1.6, -0.43, 0.32)
        outline[i] = {
            dir = dir, u = cos(b), v = sin(b), grain = rough,
            radius = max(0.34, reach + 0.03 * ridge + (rough - 0.5) * (0.02 + 0.045 * m.absorb)),
            seep = 0.08 * noise(phase + i) + ridge * 0.06,
            light = max(0, dir:Dot(bright)) ^ 3
        }
    end
    for i, ray in ipairs(outline) do
        local prev, nxt = outline[(i - 2) % segments + 1], outline[i % segments + 1]
        ray.smooth = (prev.radius + 2 * ray.radius + nxt.radius) * 0.25
    end
    return outline
end

local function trimPool(m)
    if m.checked and m.checked >= m.target then return end
    m.checked = min(m.target + 4, 31)
    local limits = {}
    for i = 1, segments, 4 do
        local dir = m.outline[i].dir
        local high, low = m.checked * 1.85, 0
        if supported(m.pos + dir * high, m.normal) then
            low = high
        else
            for j = 1, 4 do
                local mid = (high + low) * 0.5
                if supported(m.pos + dir * mid, m.normal) then low = mid else high = mid end
            end
        end
        limits[i] = low
    end
    for i = 1, segments, 4 do
        local a, b = limits[i], limits[(i + 3) % segments + 1]
        for j = 1, 3 do
            limits[i + j] = a + (b - a) * j / 4
        end
    end
    m.limits = limits
end

local function point(pos, color, alpha, u, v)
    return {pos, color, math.floor(alpha), u or pos.x / 31, v or pos.y / 31}
end

local function vertex(p)
    mesh.Position(p[1])
    mesh.TexCoord(0, p[4], p[5])
    local c = p[2]
    mesh.Color(c.r, c.g, c.b, p[3])
    mesh.AdvanceVertex()
end

local function quad(a, b, c, d)
    vertex(a) vertex(b) vertex(c)
    vertex(c) vertex(d) vertex(a)
end

local function bead(center, along, across, color, alpha)
    local core = point(center, color, alpha)
    local prev = point(center + along, color, 0)
    for i = 1, 7 do
        local a = i * math.pi * 2 / 7
        local edge = point(center + along * cos(a) + across * sin(a), color, 0)
        vertex(core) vertex(prev) vertex(edge)
        prev = edge
    end
end

local function density(ray, distance, seed)
    local x, y = ray.u * distance, ray.v * distance
    local n = sin(x * 0.53 + seed + sin(y * 0.72)) + cos(y * 0.61 - seed + sin(x * 0.38))
    return math.Clamp((n - 0.35) * 0.8, 0, 1)
end

local function pool(m, center, brightness, wet)
    m.outline = m.outline or poolOutline(m)
    trimPool(m)
    local seed, size = m.seed, m.size
    local function tint(r, g, b)
        return Color(min(255, r * brightness), min(255, g * brightness), min(255, b * brightness))
    end
    local red = tint(52 + wet * 24, 7 - wet * 5, 5)
    local function film(ray, distance)
        local shade = 1 - 0.9 * density(ray, distance, seed)
        return tint((20 + 9 * wet) * shade, (3 - wet * 2) * shade, 2 * shade)
    end
    local core = point(center, film(m.outline[1], 0), 255)
    local rim, drops = {}, {}
    local spread = math.Clamp((size - 2) / 13, 0, 1)
    local shine = wet * (1 - m.absorb) ^ 2
    local rings = min(3, math.floor(size / 6))
    for i, ray in ipairs(m.outline) do
        local grain, dir = ray.grain, ray.dir
        local edge = ray.smooth + m.absorb * ((grain - 0.5) * 0.14 - 0.08)
        local reach = min(size * (0.79 + (edge - 0.79) * (0.66 + 0.34 * spread)), m.limits[i])
        local gleam = shine * ray.light * max(0, sin(seed + i * 0.3927)) * grain
        local glint = tint(43 + wet * 13 + gleam * 68, 3 + gleam * 61, 5 + gleam * 64)
        local deep = reach * (0.71 + 0.12 * sin(seed + i * 0.2945) + 0.03 * grain)
        local band = min((reach - deep) * 0.42, 0.28 + grain * 0.89)
        local row = {}
        for j = 1, rings do
            local dist = min(deep, j * 6 - 2 + grain)
            row[j] = point(center + dir * dist, film(ray, dist), 255)
        end
        row[rings + 1] = point(center + dir * deep, film(ray, deep), 255)
        row[rings + 2] = point(center + dir * (reach - band * 2), tint(40 + wet * 12 + 8 * sin(i * 0.39 + seed), 3, 4), 255)
        local seep = min(m.limits[i], reach + size * ray.seep * m.absorb)
        local fade = min(band + seep - reach, 0.35 + grain * 0.35)
        row[rings + 3] = point(center + dir * (seep - fade), glint, 255)
        row[rings + 4] = point(center + dir * seep, red, 0)
        rim[i] = row
        if grain > 0.26 then
            local radius = 0.27 + 1.26 * noise(seed - i) ^ 3
            local dist = 2 + 36 * noise(seed + i * 2)
            if dist > reach + radius and dist < reach + min(10, size * 0.82) and dist + radius * 2 < m.limits[i] then
                local side = m.normal:Cross(dir)
                local pos = center + dir * dist
                drops[#drops + 1] = {pos, dir * (radius * 1.35), side * radius}
                if radius > 0.65 then
                    drops[#drops + 1] = {pos + side * (radius * 1.7), dir * 0.48, side * 0.38}
                    drops[#drops + 1] = {pos - side * (radius * 1.48), dir * 0.32, side * 0.24}
                end
            end
        end
    end
    mesh.Begin(m.mesh, MATERIAL_TRIANGLES, segments * (7 + 2 * rings) + #drops * 7)
    for i = 1, segments do
        local a, b = rim[i], rim[i % segments + 1]
        vertex(core) vertex(a[1]) vertex(b[1])
        for k = 1, rings + 3 do quad(a[k], b[k], b[k + 1], a[k + 1]) end
    end
    for _, d in ipairs(drops) do bead(d[1], d[2], d[3], red, 244) end
    mesh.End()
end

local function trail(m, center, dark, red)
    local axis = m.pos - m.tail
    axis = axis - m.normal * axis:Dot(m.normal)
    local length = axis:Length()
    if length < 0.25 then return end
    local forward = axis / length
    local side = m.normal:Cross(forward)
    if not m.width then
        m.width = m.size
        for sign = -1, 1, 2 do
            if not supported(m.pos + side * (sign * m.width * 1.2), m.normal) then m.width = m.width * 0.5 end
        end
    end
    local strength = min(1, m.size / 3.5)
    local steps = math.ceil(length / 2) + 2
    local sections = {}
    for j = 0, steps do
        local extension = min(1.35, length * 0.32)
        local t = math.Clamp((j - 1) / (steps - 2), 0, 1)
        local along = (length - extension) * (2 * t - 1)
        if j == 0 then along = -length - extension elseif j == steps then along = length + extension end
        local pos = center + forward * along
        local fade = (j == 0 or j == steps) and 0 or 1
        local pressure = 0.7 + 0.2 * sin(pos.x * 0.17 + pos.y * 0.11) + 0.1 * cos(pos.y * 0.38 - pos.x * 0.19)
        local width = m.width * (0.46 + 0.61 * pressure)
        local lanes = {}
        for i = 1, 9 do
            local phase = pos.x * (0.23 + i * 0.013) + pos.y * (0.36 - i * 0.09) + i * 31
            local streak = sin(phase) * cos(phase * 1.63)
            local shift = i == 1 and 0 or ((i % 2 == 0 and 1 or -1) * (0.16 + i * 0.098))
            local offset = pos + side * (width * (shift + 0.04 * streak))
            local cross = side * (width * (i == 1 and 0.94 or (0.28 - i * 0.022) * (1 + 0.52 * streak)))
            local alpha = fade * strength * pressure * (i == 1 and (152 + 72 * streak) or max(0, 196 - i * 15 + 230 * streak))
            local u, v = along / 108 + m.seed, shift * 0.19 + 0.35
            lanes[i] = {
                point(offset - cross, red, 0, u, v - 0.08),
                point(offset, i < 5 and dark or red, min(255, alpha), u, v),
                point(offset + cross, red, 0, u, v + 0.08)
            }
        end
        sections[j] = lanes
    end
    local count = math.floor(length * 0.46)
    mesh.Begin(m.mesh, MATERIAL_TRIANGLES, 36 * steps + count * 7)
    for j = 1, steps do
        for i = 1, 9 do
            local a, b = sections[j - 1][i], sections[j][i]
            quad(a[1], a[2], b[2], b[1])
            quad(a[2], a[3], b[3], b[2])
        end
    end
    for i = 1, count do
        local s = m.seed + i * 2.13
        local offset = (noise(s) - 0.5) * length * 1.75
        local across = (0.65 + noise(s + 1) * 0.54) * (i % 2 == 0 and 1 or -1) * m.width
        local pos = center + forward * offset + side * across
        bead(pos, forward * (0.4 + noise(s + 2) ^ 2), side * 0.28, red, 233 * strength)
    end
    mesh.End()
end

local tread = {
    {-5.6, 1.35}, {-4.6, 1.85}, {-3.6, 1.95}, {-2.6, 1.75},
    {-0.6, 1.55}, {0.4, 2.05}, {1.4, 2.25}, {2.4, 2.35},
    {3.4, 2.25}, {4.4, 2.05}, {5.4, 1.65}, {6.3, 1.05}
}

local function footprint(m, center, brightness)
    local sign = m.left and -1 or 1
    local dir = Angle(0, m.yaw - sign * 6, 0):Forward()
    local outer = dir:Cross(m.normal):GetNormalized() * sign
    local forward = m.normal:Cross(outer) * sign
    local floor = util.TraceLine({start = m.pos + m.normal * 3, endpos = m.pos - m.normal * 3,
        mask = MASK_SOLID_BRUSHONLY})
    if not floor.HitWorld or floor.StartSolid or floor.HitNormal:Dot(m.normal) < 0.98 then
        release(m)
        m.expires = 0
        return
    end
    center = floor.HitPos + m.normal * 0.15
    local toe = supported(floor.HitPos + forward * 5, m.normal)
    local heel = supported(floor.HitPos - forward * 4, m.normal)
    local color = Color(74 * brightness, 5 * brightness, 6 * brightness)
    local dark = Color(46 * brightness, 2 * brightness, 4 * brightness)
    local alpha = 195 * math.sqrt(m.size)
    mesh.Begin(m.mesh, MATERIAL_TRIANGLES, #tread * 20)
    for i, row in ipairs(tread) do
        local base = center + forward * row[1] + outer * (i <= 4 and 0.15 or 0.22 - row[1] * 0.09)
        for side = -1, 1, 2 do
            local grain = noise(m.seed + i * 3 + side)
            local contact = (i <= 4 and heel) or (i > 4 and toe)
            local opacity = contact and alpha * (0.65 + 0.35 * grain) or 0
            local width = row[2] * (0.87 + grain * 0.13)
            local inner = base + outer * (side * 0.1)
            local edge = base + outer * (side * width) - forward * 0.42
            local ink = grain > 0.68 and dark or color
            local pad = outer * (side * (0.12 + grain * 0.08))
            local feather = forward * (0.16 + grain * 0.06)
            local tip = edge + forward * (0.5 + grain * 0.4)
            local top = inner + forward * 0.72
            local a = point(inner + pad + feather, ink, opacity * 0.8)
            local b = point(edge - pad + feather, ink, opacity)
            local c = point(tip - pad - feather, ink, opacity * 0.65)
            local d = point(top + pad - feather, color, opacity)
            local ea = point(inner - pad - feather, ink, 0)
            local eb = point(edge + pad - feather, ink, 0)
            local ec = point(tip + pad + feather, ink, 0)
            local ed = point(top - pad + feather, color, 0)
            quad(a, b, c, d)
            quad(ea, eb, b, a)
            quad(eb, ec, c, b)
            quad(ec, ed, d, c)
            quad(ed, ea, a, d)
        end
    end
    mesh.End()
end

local function build(m, now, stage)
    release(m)
    m.mesh = Mesh()
    m.stage = stage
    m.nextBuild = now + 0.09
    m.size = math.Approach(m.size, m.target, max(0.18, (m.target - m.size) * 0.33))
    local center = m.pos + m.normal * 0.11
    local light = render.GetLightColor(center + m.normal)
    local brightness = math.Clamp(math.sqrt(max(light.x, light.y, light.z, 0)) * 1.3, 0.14, 1.08)
    local wet = 1 - stage / 8
    if m.yaw then
        footprint(m, center, brightness)
    elseif m.tail then
        local dark = Color((73 + 15 * wet) * brightness, (12 - 9 * wet) * brightness, 6 * brightness)
        local red = Color((125 + 76 * wet) * brightness, (21 - 14 * wet) * brightness, 8 * brightness)
        trail(m, center, dark, red)
    else
        pool(m, center, brightness, wet)
    end
end

local visible, trails = {}, {}
local distance
hook.Add("PostDrawOpaqueRenderables", CHANNEL, function(depth, sky, sky3d)
    if depth or sky or sky3d then return end
    distance = distance or GetConVar("hg_blood_draw_distance")
    local range = distance and distance:GetInt() or 1024
    local eye, now = EyePos(), CurTime()
    local budget = 3
    local deadline = SysTime() + 0.0015
    local count, trailCount = 0, 0
    for id, m in pairs(marks) do
        if now >= m.expires then
            release(m)
            marks[id] = nil
        elseif range > 0 and m.pos:DistToSqr(eye) <= range * range and (eye - m.pos):Dot(m.normal) > 0 then
            local age = now + (m.tail and 180 or 240) - m.expires
            local stage = m.yaw and 0 or math.Clamp(math.floor(age / (m.tail and 5 or 9)), 0, 8)
            if budget > 0 and now >= m.nextBuild and (not m.mesh or m.size < m.target or stage ~= m.stage) then
                build(m, now, stage)
                budget = SysTime() >= deadline and 0 or budget - 1
            end
            if m.mesh and m.tail then
                trailCount = trailCount + 1
                trails[trailCount] = m.mesh
            elseif m.mesh then
                count = count + 1
                visible[count] = m.mesh
            end
        end
    end
    render.SetMaterial(poolMaterial)
    for i = 1, count do
        visible[i]:Draw()
        visible[i] = nil
    end
    render.SetMaterial(material)
    for i = 1, trailCount do
        trails[i]:Draw()
        trails[i] = nil
    end
end)
