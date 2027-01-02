AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

function ENT:Initialize()
    self:SetModel(self.Model)
    self:PhysicsInit(SOLID_VPHYSICS)
    if SERVER then
        self:SetMoveType(MOVETYPE_VPHYSICS)
    end
    self:SetSolid(SOLID_VPHYSICS)
    self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
    self:DrawShadow(true)
    self:AddEFlags(EFL_IN_SKYBOX)
    
    local phys = self:GetPhysicsObject()

    if SERVER and IsValid(phys) then
        phys:SetMass(10)
        phys:Wake()
        phys:EnableMotion(true)
    end
end

hook.Add("OnEntityCreated", "radioCreate", function( ent )
	if ent:GetClass() == "ent_hg_hmcd_radio" then
		SetGlobalEntity("radio",ent)
	end
end)

util.AddNetworkString("RadioURLInput")
util.AddNetworkString("PlayRadioSound")
util.AddNetworkString("RadioChangeValue")
util.AddNetworkString("RadioChangeVolume")
util.AddNetworkString("RadioPause")
util.AddNetworkString("RadioStop")
util.AddNetworkString("RadioLooping")

local function canUseRadio(ply, ent)
	if not IsValid(ent) or ent:GetClass() ~= "ent_hg_hmcd_radio" or ent:GetPos():Distance(ply:EyePos()) > 75 then return false end
	if not ply:Alive() or (ply.nextRadioUse or 0) > CurTime() then return false end
	ply.nextRadioUse = CurTime() + 0.3
	return true
end

net.Receive("RadioURLInput", function(len, ply)
	local id = net.ReadString()
	local title = net.ReadString()
	local ent = net.ReadEntity()

	if not canUseRadio(ply, ent) or #id > 16 or not string.match(id, "^%w+$") then return end

	net.Start("PlayRadioSound")
	net.WriteString("https://api.audius.co/v1/tracks/" .. id .. "/stream?app_name=VottursZCity")
	net.WriteInt(ent:EntIndex(),32)
	net.WriteString(string.sub(string.gsub(title, "%c", ""), 1, 100))
	net.Broadcast()
end)

net.Receive("RadioChangeValue", function(len, ply)
	local val = math.Clamp(net.ReadFloat(), 0, 86400)
	local index = net.ReadInt(32)
	if val ~= val then return end
	local ent = Entity(index)

	if not canUseRadio(ply, ent) then return end

	net.Start("RadioChangeValue")
	net.WriteFloat(val)
	net.WriteInt(index,32)
	net.Broadcast()
end)

net.Receive("RadioChangeVolume", function(len, ply)
	local val = math.Clamp(net.ReadFloat(), 0, 2)
	local index = net.ReadInt(32)
	if val ~= val then return end
	local ent = Entity(index)
	
	if not canUseRadio(ply, ent) then return end

	net.Start("RadioChangeVolume")
	net.WriteFloat(val)
	net.WriteInt(index,32)
	net.Broadcast()
end)

net.Receive("RadioPause", function(len, ply)
	local bool = net.ReadBool()
	local ent = net.ReadEntity()
	
	if not canUseRadio(ply, ent) then return end
	
	net.Start("RadioPause")
		net.WriteBool(bool)
		net.WriteInt(ent:EntIndex(),32)
	net.Broadcast()
end)

net.Receive("RadioLooping", function(len, ply)
	local bool = net.ReadBool()
	local ent = net.ReadEntity()

	if not canUseRadio(ply, ent) then return end

	net.Start("RadioLooping")
		net.WriteBool(bool)
		net.WriteInt(ent:EntIndex(),32)
	net.Broadcast()
end)

net.Receive("RadioStop", function(len, ply)
	local ent = net.ReadEntity()

	if not canUseRadio(ply, ent) then return end

	net.Start("RadioStop")
		net.WriteInt(ent:EntIndex(),32)
	net.Broadcast()
end)