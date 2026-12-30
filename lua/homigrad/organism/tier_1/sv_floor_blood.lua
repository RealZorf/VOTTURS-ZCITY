local CHANNEL = "zc_floor_blood"
local MESSAGE = CHANNEL .. "_v2"
util.AddNetworkString(MESSAGE)

local marks, sources, sent = {}, {}, {}
local poolLimit, trailLimit = 64, 160
local printLimit = 96
local markLimit = poolLimit + trailLimit + printLimit
local nextPool, nextTrail, nextPrint = 0, 0, 0
local shoes = {}

local function reset()
    marks, sources, sent = {}, {}, {}
    nextPool, nextTrail, nextPrint = 0, 0, 0
    shoes = {}
    net.Start(MESSAGE)
    net.WriteUInt(0, 8)
    net.Broadcast()
end

util.AddNetworkString(CHANNEL .. "_remove")

function hg.RemoveBlood(pos, radius)
    for i, m in pairs(marks) do
        if m.pos:DistToSqr(pos) < radius * radius then marks[i] = nil end
    end
    net.Start(CHANNEL .. "_remove")
    net.WriteVector(pos)
    net.WriteUInt(radius, 12)
    net.Broadcast()
end

hook.Add("PostCleanupMap", CHANNEL, reset)
hook.Add("ZB_PreRoundStart", CHANNEL, reset)
local function wash(ply)
    shoes[ply] = nil
end
hook.Add("PlayerDisconnected", CHANNEL, function(ply)
    sent[ply] = nil
    wash(ply)
end)
hook.Add("PlayerDeath", CHANNEL, wash)
hook.Add("PlayerSpawn", CHANNEL, wash)
hook.Add("OnEntityWaterLevelChanged", CHANNEL, function(ent, old, level)
    if level > 0 and shoes[ent] then wash(ent) end
end)
hook.Add("Org Clear", CHANNEL, function(org) sources[org] = nil end)
hook.Add("RagdollDeath", CHANNEL, function(ply, rag)
    if IsValid(rag) and rag.organism and ply.organism then
        sources[rag.organism] = sources[ply.organism]
    end
end)

hook.Add("HG_BloodParticleStartedDropping", CHANNEL, function(owner, org, wound, dir, artery, loss)
    if not loss or loss <= 0 or not IsValid(owner) then return end
    local s = sources[org]
    if not s then
        s = {amount = 0, strongest = 0, wet = 0}
        sources[org] = s
    end
    s.amount = s.amount + loss
    local severity = wound[1] * (artery and 10 or 1)
    if severity > s.strongest then
        s.strongest = severity
        s.bone = wound[4]
    end
end)

local function nearestPool(pos, normal, now)
    local pool, best
    for i = 1, poolLimit do
        local m = marks[i]
        if m and m.expires > now and m.normal:Dot(normal) > 0.98 then
            local dist = m.pos:DistToSqr(pos)
            if dist < math.max(25, m.size * m.size * 0.46) and (not best or dist < best)
                and math.abs((pos - m.pos):Dot(normal)) < 1.25 then
                pool, best = m, dist
            end
        end
    end
    return pool
end

local function deposit(pos, normal, amount, now)
    local pool = nearestPool(pos, normal, now)
    if not pool then
        nextPool = nextPool % poolLimit + 1
        pool = {pos = pos, normal = normal, volume = 0, size = 0}
        marks[nextPool] = pool
    end
    pool.volume = math.min(pool.volume + amount, 700)
    local radius = math.min(31, math.sqrt(pool.volume * 1.4))
    if radius >= 1.6 and (radius >= pool.size + 0.5 or now >= (pool.refresh or 0)) then
        pool.size = radius
        pool.expires = now + 240
        pool.refresh = now + 10
        pool.version = {pos = pool.pos}
    end
    pool.expires = pool.expires or now + 15
end

local function pickup(pair, foot, start, delta, length2, now)
    local strength = 0
    local inside = false
    for i = 1, poolLimit do
        local pool = marks[i]
        if pool and pool.size > 0 and pool.expires > now + 168 then
            local radius = pool.size * 0.9 + 2
            local dist = start:DistToSqr(pool.pos)
            if dist <= 2 * (radius * radius + length2) + 16 then
                local offset = pool.pos - start
                local t = length2 > 0 and math.Clamp(offset:Dot(delta) / length2, 0, 1) or 0
                local gap = offset - delta * t
                local height = gap:Dot(pool.normal)
                if math.abs(height) < 3 and gap:Dot(gap) - height * height <= radius * radius then
                    if (offset - delta):LengthSqr() <= radius * radius then inside = true end
                    local wet = math.min(1, (pool.expires - now - 168) / 36)
                    strength = math.max(strength, math.min(1, pool.size / 7) * wet)
                end
            end
        end
    end
    local shoe = pair[foot]
    if shoe and shoe.untilTime <= now then pair[foot], shoe = nil, nil end
    if strength < 0.06 then return false end
    if not shoe or strength >= shoe.strength * shoe.steps / 4 then
        pair[foot] = {untilTime = now + 9, strength = strength, steps = 4}
    end
    return inside
end

local function leavePrint(shoe, foot, step, yaw, now)
    local strength = shoe.strength * shoe.steps / 4 * math.min(1, (shoe.untilTime - now) / 4)
    if strength < 0.06 then return end
    local tr = util.TraceLine({start = step + vector_up * 8, endpos = step - vector_up * 12,
        mask = MASK_SOLID_BRUSHONLY})
    if not tr.HitWorld or tr.StartSolid or tr.HitSky or tr.HitNoDraw or tr.HitNormal.z < 0.8 then return end
    shoe.steps = shoe.steps - 1
    nextPrint = nextPrint % printLimit + 1
    marks[poolLimit + trailLimit + nextPrint] = {
        pos = tr.HitPos, normal = tr.HitNormal, yaw = yaw, left = foot == 0,
        size = strength, expires = now + 45, version = {pos = tr.HitPos}
    }
end

local function trackSteps(ply, now)
    if not ply:Alive() or ply:WaterLevel() > 0 then wash(ply) return end
    local pair = shoes[ply]
    if not ply:OnGround() or IsValid(ply.FakeRagdoll) or ply:InVehicle() or ply:GetMoveType() ~= MOVETYPE_WALK then
        if pair then pair.last, pair.distance = nil, 0 end
        return
    end
    local pos = ply:GetPos()
    if not pair then
        pair = {foot = 0, distance = 0}
        shoes[ply] = pair
    end
    local last = pair.last or pos
    pair.last = pos
    local delta = pos - last
    local length2 = delta:Dot(delta)
    if length2 > 80 * 80 then
        wash(ply)
        return
    end
    if length2 < 0.01 and now < (pair.nextCheck or 0) then return end
    pair.nextCheck = now + 0.5
    local yaw = ply:EyeAngles().y
    local side = Angle(0, yaw, 0):Right() * 4
    local leftWet = pickup(pair, 0, last - side, delta, length2, now)
    local rightWet = pickup(pair, 1, last + side, delta, length2, now)
    if not pair[0] and not pair[1] then pair.distance = 0 return end
    pair.distance = pair.distance + math.sqrt(delta.x * delta.x + delta.y * delta.y)
    if pair.distance < 22 then return end
    pair.distance = pair.distance % 22
    local foot = pair.foot
    pair.foot = 1 - foot
    local shoe = pair[foot]
    if not shoe or (foot == 0 and leftWet) or (foot == 1 and rightWet) then return end
    leavePrint(shoe, foot, foot == 0 and pos - side or pos + side, yaw, now)
    if shoe.steps == 0 then pair[foot] = nil end
end

timer.Create(CHANNEL .. "_steps", 0.1, 0, function()
    if not next(marks) then return end
    local now = CurTime()
    for _, ply in player.Iterator() do trackSteps(ply, now) end
end)

local function smear(a, b, normal, wet, now)
    local center = (a + b) * 0.5
    nextTrail = nextTrail % trailLimit + 1
    marks[poolLimit + nextTrail] = {
        pos = center, normal = normal, tail = a,
        size = 0.75 + 5.5 * wet, expires = now + 180, version = {pos = center}
    }
end

local function sample(org, s, now)
    local owner = org.owner
    if not IsValid(owner) or (owner:IsPlayer() and not owner:Alive()) then
        sources[org] = nil
        return
    end
    local body = IsValid(owner.FakeRagdoll) and owner.FakeRagdoll or owner
    local rag = body:IsRagdoll()
    local loss = s.amount
    s.amount, s.strongest = 0, 0
    s.wet = math.Clamp(s.wet - 0.003 + loss * 0.06, 0, 1)
    if loss <= 0 and s.wet <= 0 then
        sources[org] = nil
        return
    end
    if body ~= s.body then
        s.body, s.last, s.part = body, nil, nil
    end
    if body:WaterLevel() > 0 or (not rag and (not owner:IsPlayer() or owner:InVehicle() or not owner:OnGround())) then
        s.last = nil
        return
    end
    if loss <= 0 and not rag then return end

    local pos = body:GetPos()
    if rag then
        local bone = s.bone and body:LookupBone(s.bone)
        local part = bone and body:TranslateBoneToPhysBone(bone) or 0
        if part < 0 then part = 0 end
        if part ~= s.part then s.last, s.part = nil, part end
        local phys = body:GetPhysicsObjectNum(part)
        if not IsValid(phys) then return end
        if loss <= 0 and phys:IsAsleep() then return end
        pos = phys:GetPos()
    end
    local tr = util.TraceLine({
        start = pos + vector_up * 3, endpos = pos - vector_up * 22,
        mask = MASK_SOLID, filter = body
    })
    if not tr.HitWorld or tr.StartSolid or tr.HitSky or tr.HitNoDraw or tr.HitNormal.z < 0.8
        or bit.band(util.PointContents(tr.HitPos + vector_up), CONTENTS_WATER + CONTENTS_SLIME) ~= 0 then
        s.last = nil
        return
    end
    local point, normal = tr.HitPos, tr.HitNormal
    local touching = rag and pos.z - point.z <= 9
    local last = s.last
    local distance = last and point:Distance(last) or 0
    if touching and s.touching and last and distance >= 5 and distance <= 48 and s.wet > 0.06
        and math.abs((point - last):Dot(normal)) < 1.2 and normal:Dot(s.normal) > 0.985 then
        local mid = (point + last) * 0.5
        local floor = util.TraceLine({start = mid + normal * 2, endpos = mid - normal * 2, mask = MASK_SOLID_BRUSHONLY})
        if floor.HitWorld and not floor.StartSolid and floor.HitPos:DistToSqr(mid) < 1 then
            if s.wet < 0.85 then
                local pool = nearestPool(last, normal, now)
                if pool and pool.size > 0 then
                    local fresh = math.Clamp((pool.expires - now - 168) / 72, 0, 1)
                    s.wet = math.max(s.wet, math.min(pool.size / 18, 0.9) * fresh)
                end
            end
            local pressure = math.Clamp(1.18 - (pos.z - point.z) * 0.055, 0.52, 1)
            smear(last, point, normal, s.wet * pressure, now)
            s.wet = math.max(0, s.wet - distance * (0.001 + s.wet * 0.0025))
        end
    elseif loss > 0 and distance < 5 and (rag or owner:GetVelocity():LengthSqr() < 225) then
        deposit(point, normal, loss, now)
    end
    if not last or distance >= 5 or touching ~= s.touching then
        s.last, s.normal = point, normal
    end
    s.touching = touching
end

timer.Create(CHANNEL .. "_sample", 0.16, 0, function()
    local now = CurTime()
    for org, s in pairs(sources) do sample(org, s, now) end
end)

local syncSlots, syncSlot = 6, 0
timer.Create(CHANNEL .. "_sync", 0.3 / syncSlots, 0, function()
    syncSlot = (syncSlot + 1) % syncSlots
    if syncSlot == 0 then
        local now = CurTime()
        for i, m in pairs(marks) do
            if m.expires <= now then marks[i] = nil end
        end
    end
    if not next(marks) then return end
    for _, ply in player.Iterator() do
        if ply:EntIndex() % syncSlots == syncSlot and not ply:IsBot() then
            local known = sent[ply] or {}
            sent[ply] = known
            local observer = ply:GetObserverTarget()
            local viewer = IsValid(observer) and observer or ply
            local eye = viewer:EyePos()
            local batch = {}
            local cursor = known.cursor or 0
            for offset = 1, markLimit do
                local i = (cursor + offset - 1) % markLimit + 1
                local m = marks[i]
                if m and m.version ~= known[i] then
                    if m.version and eye:DistToSqr(m.pos) < 4200 * 4200 and viewer:TestPVS(m.pos + vector_up) then
                        batch[#batch + 1] = i
                    elseif known[i] and known[i].pos ~= m.pos then
                        batch[#batch + 1] = -i
                    end
                    if #batch >= 24 then
                        known.cursor = i
                        break
                    end
                end
            end
            if #batch > 0 then
                net.Start(MESSAGE)
                net.WriteUInt(#batch, 8)
                for _, slot in ipairs(batch) do
                    local i = math.abs(slot)
                    net.WriteUInt(i, 9)
                    net.WriteBool(slot > 0)
                    if slot > 0 then
                        local m = marks[i]
                        net.WriteVector(m.pos)
                        net.WriteNormal(m.normal)
                        net.WriteUInt(m.yaw and 2 or m.tail and 1 or 0, 2)
                        net.WriteUInt(math.Round(m.size * (m.yaw and 255 or 8)), 8)
                        net.WriteFloat(m.expires)
                        if m.yaw then
                            net.WriteUInt(math.Round(m.yaw * 256 / 360) % 256, 8)
                            net.WriteBool(m.left)
                        elseif m.tail then
                            net.WriteVector(m.tail)
                        end
                        known[i] = m.version
                    else
                        known[i] = nil
                    end
                end
                net.Send(ply)
            end
        end
    end
end)
