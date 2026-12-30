local CHANNEL = "zc_floor_blood"
local marks = {}
local material = CreateMaterial("zc_floor_blood_film", "UnlitGeneric", {
    ["$basetexture"] = "detail/metal_detail_01", ["$model"] = 1, ["$nocull"] = 1,
    ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1
})

local printMaterial = CreateMaterial("zc_floor_blood_pool", "UnlitGeneric", {
    ["$basetexture"] = "vgui/white", ["$model"] = 1, ["$nocull"] = 1,
    ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1
})

local bloodFilm = CreateMaterial("zc_blood_film_grain", "UnlitGeneric", {
    ["$basetexture"] = "detail/plaster_detail_01", ["$model"] = 1, ["$nocull"] = 1,
    ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1
})
local wetFilm = CreateMaterial("zc_blood_wet_film", "UnlitGeneric", {
    ["$basetexture"] = "engine/noise-blur-256x256", ["$model"] = 1, ["$nocull"] = 1,
    ["$vertexcolor"] = 1, ["$vertexalpha"] = 1, ["$translucent"] = 1, ["$additive"] = 1
})

local function release(m)
    if m.mesh then
        m.mesh:Destroy()
        m.mesh = nil
    end
end

local reflectionMesh, lastCount
local reflections = {}
local sheenTime, nextSheen = 0, 0
local wallFrame, wallViewer, wallCursor, wallGeneration = nil, nil, 0, 0
local function clear()
    wallFrame, wallViewer, wallCursor = nil, nil, 0
    if reflectionMesh then reflectionMesh:Destroy() end
    reflectionMesh, lastCount = nil, nil
    sheenTime, nextSheen = 0, 0
    reflections = {}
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
                    seed = id * 1.73, nextBuild = 0, plane = pos:Dot(normal)}
                marks[id] = m
            end
            if size ~= m.target then m.wallGeneration = nil end
            m.radius = yaw and 9 or tail and (pos:Distance(tail) + size * 2 + 4) or (size * 1.85 + 4)
            m.closeDist2 = (96 + m.radius) ^ 2
            if size ~= m.target or expires ~= m.expires then m.nextBuild = math.min(m.nextBuild, CurTime() + 0.2) end
            m.target, m.expires = size, expires
        end
    end
end)

net.Receive(CHANNEL .. "_remove", function()
    local pos, radius = net.ReadVector(), net.ReadUInt(12)
    for id, m in pairs(marks) do
        if m.pos:DistToSqr(pos) < radius * radius then
            release(m)
            marks[id] = nil
        end
    end
    for i = #hg.bloodparticles1, 1, -1 do
        local part = hg.bloodparticles1[i]
        if part and part[2]:DistToSqr(pos) < radius * radius then table.remove(hg.bloodparticles1, i) end
    end
    hg.bloodpositions, hg.bloodcount = {}, 0
    util.RemoveDecalsAt(pos, radius)
end)

local probe = {mask = MASK_SOLID_BRUSHONLY, output = {}}
local function supported(pos, normal)
    local offset = normal * 2
    probe.start, probe.endpos = pos + offset, pos - offset
    local tr = util.TraceLine(probe)
    return tr.HitWorld and not tr.StartSolid and tr.HitPos:DistToSqr(pos) < 0.36 and tr.HitNormal:Dot(normal) > 0.98
end

local sin, cos, min, max = math.sin, math.cos, math.min, math.max
local segments, probeStep = 48, 4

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
    local contrast = min(1, bright:Length() * 2)
    bright = bright:GetNormalized()
    local flow = phase + noise(seed) * math.pi
    for i = 1, segments do
        local a = i * math.pi * 2 / segments
        local dir = x * cos(a) + y * sin(a)
        local b = a + phase
        local lobe = sin(3 * b + seed + 0.6 * cos(2 * b)) * 0.064 + cos(5 * b - phase) * 0.035
        local run = max(0, cos(a - flow)) ^ 30
        local downhill = math.Clamp(-dir.z * 1.8, -0.26, 0.38)
        local rough = noise(seed + i * 0.53)
        local reach = 0.9 + 0.09 * cos(b) + 0.12 * cos(2 * b + seed) + lobe + downhill
            + run * (0.24 - 0.14 * m.absorb) + 0.018 * sin(11 * b + seed)
        outline[i] = {
            dir = dir, u = cos(b), v = sin(b), grain = rough,
            radius = max(0.34, reach + (rough - 0.5) * (0.025 + 0.06 * m.absorb)),
            seep = 0.016 + 0.08 * noise(phase + i) ^ 3,
            light = max(0, dir:Dot(bright)) ^ 4 * contrast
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
    local limits = m.limits or {}
    for i = 1, segments, probeStep do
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
    for i = 1, segments, probeStep do
        local a, b = limits[i], limits[(i + probeStep - 1) % segments + 1]
        for j = 1, probeStep - 1 do
            limits[i + j] = a + (b - a) * j / probeStep
        end
    end
    m.limits = limits
end

local points, pointCount = {}, 0
local function point(pos, color, alpha, u, v)
    pointCount = pointCount + 1
    local p = points[pointCount]
    if not p then
        p = {}
        points[pointCount] = p
    end
    p[1], p[2], p[3], p[4], p[5] = pos, color, math.floor(alpha), u or pos.x / 31, v or pos.y / 31
    return p
end

local position, texCoord, vertexColor, advance = mesh.Position, mesh.TexCoord, mesh.Color, mesh.AdvanceVertex
local function vertex(p)
    position(p[1])
    texCoord(0, p[4], p[5])
    local c = p[2]
    vertexColor(c.r, c.g, c.b, p[3])
    advance()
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

local rim, tints, radialPositions = {}, {}, {}
for i = 1, segments do rim[i] = {} end

local function radialPoint(center, dir, radius, color, alpha)
    local index = pointCount + 1
    local pos = radialPositions[index]
    if not pos then
        pos = Vector()
        radialPositions[index] = pos
    end
    pos:Set(dir)
    pos:Mul(radius)
    pos:Add(center)
    return point(pos, color, alpha)
end

local function pool(m, center, brightness, wet)
    m.outline = m.outline or poolOutline(m)
    trimPool(m)
    local seed, size = m.seed, m.size
    local light = brightness * 1.73
    local tintCount = 0
    local function tint(r, g, b)
        tintCount = tintCount + 1
        local c = tints[tintCount]
        if not c then
            c = {}
            tints[tintCount] = c
        end
        c.r, c.g, c.b = min(255, r * light), min(255, g * light), min(255, b * light)
        return c
    end
    local red = tint(42 + wet * 14, 10 - wet * 6, 5)
    local shine = wet * wet * (1 - m.absorb)
    m.sheen = size >= 5 and shine * brightness or 0
    m.center = center
    m.centerU, m.centerV = center.x / 14, center.y / 14
    m.lastEye, m.centerAlpha = nil, nil
    local function film(ray, distance)
        local depth = density(ray, distance, seed)
        local shade = 1 - 0.38 * depth
        return tint((25 + 6 * wet) * shade, (7 - 5 * wet) * shade, (4 - wet) * shade)
    end
    local core = point(center, film(m.outline[1], 0), 255)
    local drops = {}
    local spread = math.Clamp((size - 2) / 13, 0, 1)
    local rings = min(2, math.floor(size / 7))
    local edgeWet = max(0, wet * 1.6 - 0.6)
    for i, ray in ipairs(m.outline) do
        local grain, dir = ray.grain, ray.dir
        local edge = ray.smooth - m.absorb * 0.04
        local reach = min(size * (0.79 + (edge - 0.79) * (0.66 + 0.34 * spread)), m.limits[i])
        local gleam = shine * ray.light * grain ^ 3 * 31
        local glint = tint(30 + wet * 7 + gleam, 8 - wet * 5 + gleam, 4 + gleam)
        local deep = reach * (0.81 + 0.055 * sin(seed + i * math.pi * 6 / segments) + 0.025 * grain)
        if (i - 1) % probeStep == 0 then
            ray.inner = center + dir * (deep * 0.68)
            ray.outer = center + dir * (deep * 0.98)
            ray.innerU, ray.innerV = ray.inner.x / 14, ray.inner.y / 14
            ray.outerU, ray.outerV = ray.outer.x / 14, ray.outer.y / 14
        end
        local band = min((reach - deep) * 0.42, 0.18 + grain * 0.46)
        local row = rim[i]
        for j = 1, rings do
            local dist = deep * (j + 0.22 * (grain - 0.5)) / (rings + 1)
            row[j] = radialPoint(center, dir, dist, film(ray, dist), 255)
        end
        row[rings + 1] = radialPoint(center, dir, deep, film(ray, deep), 255)
        local thin = tint(32 + 10 * edgeWet + 5 * grain, 9 - 6 * edgeWet, 4)
        row[rings + 2] = radialPoint(center, dir, reach - band * 2, thin, 255)
        local seep = min(m.limits[i], reach + min(size, 11) * ray.seep * m.absorb)
        local fade = min(band + seep - reach, 0.22 + grain * (0.22 + 0.38 * m.absorb))
        row[rings + 3] = radialPoint(center, dir, seep - fade, glint, 255)
        row[rings + 4] = radialPoint(center, dir, seep, red, 0)
        if grain > 0.53 then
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
    local extension = min(1.35, length * 0.32)
    for j = 0, steps do
        local t = math.Clamp((j - 1) / (steps - 2), 0, 1)
        local along = (length - extension) * (2 * t - 1)
        if j == 0 then along = -length - extension elseif j == steps then along = length + extension end
        local pos = center + forward * along
        local fade = (j == 0 or j == steps) and 0 or 1
        local pressure = 0.7 + 0.2 * sin(pos.x * 0.17 + pos.y * 0.11) + 0.1 * cos(pos.y * 0.38 - pos.x * 0.19)
        local width = m.width * (0.46 + 0.61 * pressure)
        for i = 1, 9 do
            local phase = pos.x * (0.23 + i * 0.013) + pos.y * (0.36 - i * 0.09) + i * 31
            local streak = sin(phase) * cos(phase * 1.63)
            local shift = i == 1 and 0 or ((i % 2 == 0 and 1 or -1) * (0.16 + i * 0.098))
            local offset = pos + side * (width * (shift + 0.04 * streak))
            local cross = side * (width * (i == 1 and 0.94 or (0.28 - i * 0.022) * (1 + 0.52 * streak)))
            local alpha = fade * strength * pressure * (i == 1 and (152 + 72 * streak) or max(0, 196 - i * 15 + 230 * streak))
            local u, v = along / 108 + m.seed, shift * 0.19 + 0.35
            point(offset - cross, red, 0, u, v - 0.08)
            point(offset, i < 5 and dark or red, min(255, alpha), u, v)
            point(offset + cross, red, 0, u, v + 0.08)
        end
    end
    local count = math.floor(length * 0.46)
    mesh.Begin(m.mesh, MATERIAL_TRIANGLES, 36 * steps + count * 7)
    local stride = 9 * 3
    for a = 1, steps * stride, 3 do
        local b = a + stride
        quad(points[a], points[a+1], points[b+1], points[b])
        quad(points[a+1], points[a+2], points[b+2], points[b+1])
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
    pointCount = 0
    release(m)
    m.mesh = Mesh()
    m.stage = stage
    m.nextBuild = now + 0.2
    m.size = math.Approach(m.size, m.target, max(0.5, (m.target - m.size) * 0.5))
    local center = m.pos + m.normal * 0.11
    local light = render.GetLightColor(center + m.normal)
    local brightness = math.Clamp(math.sqrt(max(light.x, light.y, light.z, 0)) * 1.3, 0.14, 1.08)
    local wet = 1 - stage / 4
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

local function sheenVertex(pos, u, v, alpha)
    position(pos)
    texCoord(0, u, v)
    vertexColor(214, 206, 194, alpha)
    advance()
end

local sheenView = Vector()
local function updateSheen(m, eye, dist2, refresh)
    if m.lastEye and (not refresh or m.lastEye == eye) then return false end
    m.lastEye = eye
    local view = sheenView
    view:Set(eye)
    view:Sub(m.pos)
    view:Normalize()
    local facing = math.Clamp(view:Dot(m.normal), 0, 1)
    local fade = min(1, (420 * 420 - dist2) / (420 * 420 - 240 * 240))
    local strength = m.sheen * fade * (32 + 100 * (1 - facing) ^ 3)
    local centerAlpha = math.floor(strength * 0.08)
    local changed = centerAlpha ~= m.centerAlpha
    m.centerAlpha = centerAlpha
    for i = 1, segments, probeStep do
        local ray = m.outline[i]
        local alignment = max(0, -view:Dot(ray.dir))
        local arc = alignment ^ 6 * (0.4 + ray.light) + (0.14 + 0.45 * ray.light) * facing
        local alpha = math.floor(strength * (0.04 + arc * (0.42 + ray.grain * 0.58)))
        if ray.highlight ~= alpha then changed = true end
        ray.highlight = alpha
    end
    return changed
end

local function drawSheen(m)
    local centerAlpha = m.centerAlpha
    for i = 1, segments, probeStep do
        local a, b = m.outline[i], m.outline[(i + probeStep - 1) % segments + 1]
        sheenVertex(m.center, m.centerU, m.centerV, centerAlpha)
        sheenVertex(a.inner, a.innerU, a.innerV, a.highlight)
        sheenVertex(b.inner, b.innerU, b.innerV, b.highlight)
        sheenVertex(a.inner, a.innerU, a.innerV, a.highlight)
        sheenVertex(a.outer, a.outerU, a.outerV, 0)
        sheenVertex(b.outer, b.outerU, b.outerV, 0)
        sheenVertex(b.outer, b.outerU, b.outerV, 0)
        sheenVertex(b.inner, b.innerU, b.innerV, b.highlight)
        sheenVertex(a.inner, a.innerU, a.innerV, a.highlight)
    end
end

local candidates, visible, trails, prints = {}, {}, {}, {}
local wallEnabled, wallChecks, wallDelay, wallHideDelay
local wallOrigin, wallTarget = Vector(), Vector()
local wallTrace = {mask = MASK_VISIBLE, filter = {}, output = {}, endpos = wallTarget}
local wallSpan = {mask = MASK_VISIBLE, filter = wallTrace.filter, output = {}, start = Vector(), endpos = Vector()}
local wallNormal = Vector()
local tracesLeft

local function wallHit()
    tracesLeft = tracesLeft - 1
    local tr = util.TraceLine(wallTrace)
    if not tr or not tr.HitWorld or tr.StartSolid or tr.HitSky or tr.HitNoDraw
        or tr.HitTexture == "**studio**" or tr.HitTexture == "**displacement**"
        or tr.MatType == MAT_GLASS or tr.HitPos:DistToSqr(wallTarget) <= 4 then return end
    return tr
end

local function behindWall(m)
    wallTarget:Set(m.pos)
    wallTarget:Add(m.normal)
    local center = wallHit()
    if not center then return false end
    wallNormal:Set(center.HitNormal)
    local plane = wallNormal:Dot(center.HitPos)

    if not m.wallSide then
        m.wallSide = m.normal:Angle():Right()
        m.wallAcross = m.normal:Cross(m.wallSide)
    end
    local side, across, radius = m.wallSide, m.wallAcross, m.radius
    for diagonal = -1, 1, 2 do
        for x = -1, 1, 2 do
            local y = diagonal * x
            wallTarget.x = m.pos.x + m.normal.x + (side.x * x + across.x * y) * radius
            wallTarget.y = m.pos.y + m.normal.y + (side.y * x + across.y * y) * radius
            wallTarget.z = m.pos.z + m.normal.z + (side.z * x + across.z * y) * radius
            local hit = wallHit()
            if not hit or hit.HitNormal:Dot(wallNormal) < 0.999
                or math.abs(hit.HitPos:Dot(wallNormal) - plane) > 0.5 then return false end
            local endpoint = x < 0 and wallSpan.start or wallSpan.endpos
            endpoint:Set(hit.HitPos)
            endpoint:Sub(wallNormal)
        end
        tracesLeft = tracesLeft - 1
        local span = util.TraceLine(wallSpan)
        if not span or not span.HitWorld or not span.AllSolid then return false end
    end
    return true
end

local function checkWalls(count, eye, now, frame)
    if not wallEnabled then
        wallChecks = GetConVar("hg_player_occlusion_checks")
        wallDelay = GetConVar("hg_player_occlusion_delay")
        wallHideDelay = GetConVar("hg_player_occlusion_hide_delay")
        wallEnabled = wallChecks and wallDelay and wallHideDelay and GetConVar("hg_player_occlusion")
    end
    if not wallEnabled or not wallEnabled:GetBool() then
        if wallViewer then wallGeneration, wallViewer = wallGeneration + 1, nil end
        return false
    end
    local viewer = GetViewEntity()
    if wallFrame == frame then return viewer == wallViewer and wallOrigin == eye end
    if viewer ~= wallViewer or wallOrigin:DistToSqr(eye) > 512 * 512 then
        wallGeneration = wallGeneration + 1
    end
    wallFrame, wallViewer = frame, viewer
    wallOrigin:Set(eye)
    wallTrace.start = wallOrigin
    wallTrace.filter[1], wallTrace.filter[2] = LocalPlayer(), viewer
    local limit = min(2, wallChecks:GetInt())
    tracesLeft = 14
    local delay, hideDelay = wallDelay:GetFloat(), wallHideDelay:GetFloat()
    for i = 1, count do
        wallCursor = wallCursor % count + 1
        local m = candidates[wallCursor]
        if m.viewDist2 > m.closeDist2 then
            local fresh = m.wallGeneration == wallGeneration
            if not fresh or (now >= m.nextWallCheck and (m.wallEye ~= eye or now >= m.wallRefresh)) then
                if not fresh then m.wallSince = nil end
                m.wallEye = m.wallEye or Vector()
                m.wallEye:Set(eye)
                m.wallGeneration = wallGeneration
                m.nextWallCheck = now + max(delay, m.viewDist2 < 700 * 700 and 0.03 or 0.07)
                m.wallSince = behindWall(m) and (m.wallSince or now) or nil
                m.wallHidden = m.wallSince and now - m.wallSince >= hideDelay
                m.wallRefresh = m.wallSince and not m.wallHidden and m.wallSince + hideDelay or now + 0.5
                limit = limit - 1
                if limit <= 0 or tracesLeft < 7 then break end
            end
        end
    end
    return true
end

local distance
local budgetFrame, budget, remaining, reserved
local forward, right, up, slope, padding
local eyeDepth, eyeRight, eyeUp
local function inView(m)
    if not forward then return true end
    local depth = m.pos:Dot(forward) - eyeDepth
    if depth < -m.radius then return false end
    if slope then
        local limit = depth * slope + m.radius * padding
        if math.abs(m.pos:Dot(right) - eyeRight) > limit or math.abs(m.pos:Dot(up) - eyeUp) > limit then return false end
    end
    return true
end

hook.Add("PostDrawOpaqueRenderables", CHANNEL, function(depth, sky, sky3d)
    if depth or sky or sky3d then return end
    if not next(marks) then
        if lastCount and lastCount > 0 then clear() end
        return
    end
    distance = distance or GetConVar("hg_blood_draw_distance")
    local range = distance and distance:GetInt() or 1024
    local range2 = range * range
    local eye, now = EyePos(), CurTime()
    local view = render.GetViewSetup(true)
    forward, slope = nil, nil
    if view and view.angles and not view.ortho and not view.offcenter and not (g_VR and g_VR.active) then
        forward = view.angles:Forward()
        eyeDepth = eye:Dot(forward)
        if view.fov and view.fov > 0 and view.fov < 170 and view.width and view.height and view.width >= view.height then
            right, up = view.angles:Right(), view.angles:Up()
            eyeRight, eyeUp = eye:Dot(right), eye:Dot(up)
            slope = math.tan(math.rad(view.fov * 0.5)) * max(1, view.width / max(1, view.height) * 0.75) + 0.08
            padding = math.sqrt(1 + slope * slope)
        end
    end
    local frame = FrameNumber()
    if budgetFrame ~= frame then
        reserved = min(sheenTime, 0.00075)
        budgetFrame, budget, remaining = frame, 1, 0.0015 - reserved
        sheenTime = 0
    end
    local candidateCount = 0
    for id, m in pairs(marks) do
        local dist2 = m.pos:DistToSqr(eye)
        if now >= m.expires then
            release(m)
            marks[id] = nil
        elseif dist2 <= (m.yaw and min(range2, 512 * 512) or range2) and inView(m)
            and eye:Dot(m.normal) > m.plane then
            candidateCount = candidateCount + 1
            candidates[candidateCount] = m
            m.viewDist2 = dist2
        end
    end
    local cull = forward and candidateCount > 0 and checkWalls(candidateCount, eye, now, frame)
    local count, trailCount, printCount, reflectionCount = 0, 0, 0, 0
    local changed = false
    for i = 1, candidateCount do
        local m = candidates[i]
        candidates[i] = nil
        local dist2 = m.viewDist2
        if not cull or not m.wallHidden or m.wallGeneration ~= wallGeneration
            or dist2 <= m.closeDist2 or m.wallEye:DistToSqr(eye) > 256 then
            if budget > 0 and remaining > 0 and now >= m.nextBuild then
                local start = SysTime()
                local age = now + (m.tail and 180 or 240) - m.expires
                local interval = m.tail and 10 or 18
                local stage = m.yaw and 0 or math.Clamp(math.floor(age / interval), 0, 4)
                if not m.mesh or m.size < m.target or stage ~= m.stage then
                    build(m, now, stage)
                    remaining = remaining - (SysTime() - start)
                    budget = budget - 1
                end
                if m.size >= m.target then
                    if m.yaw or stage == 4 then
                        m.nextBuild = m.expires
                    else
                        m.nextBuild = m.expires - (m.tail and 180 or 240) + (stage + 1) * interval
                    end
                end
            end
            if m.mesh and m.tail then
                trailCount = trailCount + 1
                trails[trailCount] = m.mesh
            elseif m.mesh and m.yaw then
                printCount = printCount + 1
                prints[printCount] = m.mesh
            elseif m.mesh then
                count = count + 1
                visible[count] = m.mesh
                if m.sheen > 0.04 and dist2 < 420 * 420 then
                    reflectionCount = reflectionCount + 1
                    if reflections[reflectionCount] ~= m then changed = true end
                    reflections[reflectionCount] = m
                end
            end
        end
    end
    if count > 0 then render.SetMaterial(bloodFilm) end
    for i = 1, count do
        visible[i]:Draw()
        visible[i] = nil
    end
    local sheenStart = SysTime()
    local refresh = now >= nextSheen
    if refresh then nextSheen = now + 0.1 end
    for i = 1, reflectionCount do
        local m = reflections[i]
        if updateSheen(m, eye, m.viewDist2, refresh) then changed = true end
    end
    if changed or reflectionCount ~= lastCount then
        if reflectionMesh then
            reflectionMesh:Destroy()
            reflectionMesh = nil
        end
        for i = reflectionCount + 1, lastCount or 0 do reflections[i] = nil end
        lastCount = reflectionCount
    end
    if reflectionCount > 0 then
        render.SetMaterial(wetFilm)
        if not reflectionMesh then
            local triangles = reflectionCount * 3 * segments / probeStep
            reflectionMesh = Mesh()
            mesh.Begin(reflectionMesh, MATERIAL_TRIANGLES, triangles)
            for i = 1, reflectionCount do drawSheen(reflections[i]) end
            mesh.End()
        end
        reflectionMesh:Draw()
        local elapsed = SysTime() - sheenStart
        sheenTime = sheenTime + elapsed
        remaining = remaining + reserved - elapsed
        reserved = 0
    end
    if printCount > 0 then render.SetMaterial(printMaterial) end
    for i = 1, printCount do
        prints[i]:Draw()
        prints[i] = nil
    end
    if trailCount > 0 then render.SetMaterial(material) end
    for i = 1, trailCount do
        trails[i]:Draw()
        trails[i] = nil
    end
end)
