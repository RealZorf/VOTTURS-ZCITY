Glide.AdminThirdperson = Glide.AdminThirdperson or {}

local Thirdperson = Glide.AdminThirdperson

if SERVER then return end

local STATE_CONVAR = CreateClientConVar(
    "zcity_glide_thirdperson",
    "0",
    true,
    false,
    "Toggle third person while inside Glide vehicles.",
    0,
    1
)

local TOGGLE_KEY = KEY_P
local CHAT_PREFIX_COLOR = Color( 110, 190, 255 )

local isToggleKeyDown = false

local function GetGlideVehicle( ply )
    if not IsValid( ply ) then
        return NULL, 0
    end

    local vehicle = ply.GlideGetVehicle and ply:GlideGetVehicle() or NULL
    local seatIndex = ply.GlideGetSeatIndex and ply:GlideGetSeatIndex() or 0

    if IsValid( vehicle ) and vehicle.IsGlideVehicle then
        return vehicle, seatIndex
    end

    local seat = ply:GetVehicle()
    local parent = IsValid( seat ) and seat:GetParent() or NULL

    if IsValid( parent ) and parent.IsGlideVehicle then
        return parent, seatIndex
    end

    return NULL, 0
end

function Thirdperson.IsEnabled()
    return STATE_CONVAR:GetBool()
end

function Thirdperson.SetEnabled( enabled )
    RunConsoleCommand( "zcity_glide_thirdperson", enabled and "1" or "0" )
end

function Thirdperson.Toggle()
    local enabled = not Thirdperson.IsEnabled()
    Thirdperson.SetEnabled( enabled )

    chat.AddText(
        CHAT_PREFIX_COLOR,
        "[Glide] ",
        color_white,
        enabled and "Third person enabled." or "Third person disabled."
    )

    return enabled
end

function Thirdperson.IsAvailable( ply )
    local vehicle = GetGlideVehicle( ply )
    return IsValid( vehicle )
end

function Thirdperson.IsActive( ply )
    return Thirdperson.IsEnabled() and Thirdperson.IsAvailable( ply )
end

local ShouldUseThirdperson = Thirdperson.IsActive

function Thirdperson.GetClientView( ply )
    local camera = Glide.Camera

    if camera and IsValid( camera.vehicle ) and ShouldUseThirdperson( ply ) then
        return camera:CalcView()
    end
end

local function ForceThirdperson()
    local ply = LocalPlayer()
    if not ShouldUseThirdperson( ply ) then
        return
    end

    local vehicle = GetGlideVehicle( ply )
    local camera = Glide.Camera

    if IsValid( vehicle ) then
        vehicle.isLocalPlayerInFirstPerson = false
    end

    if camera and camera.isInFirstPerson then
        camera:SetFirstPerson( false )
    end
end

hook.Add( "Think", "ZCity.GlideThirdperson.VehicleToggle", function()
    local ply = LocalPlayer()
    local isDown = input.IsKeyDown( TOGGLE_KEY )

    if isToggleKeyDown ~= isDown then
        isToggleKeyDown = isDown

        if
            isDown and
            IsValid( ply ) and
            Thirdperson.IsAvailable( ply ) and
            not vgui.CursorVisible() and
            not gui.IsGameUIVisible() and
            not ( ply.IsTyping and ply:IsTyping() )
        then
            Thirdperson.Toggle()
        end
    end

    ForceThirdperson()
end )

hook.Add( "ShouldDrawLocalPlayer", "ZCity.GlideThirdperson.DrawLocalPlayer", function()
    local ply = LocalPlayer()

    if ShouldUseThirdperson( ply ) then
        return true
    end
end )

hook.Add( "Glide_OnLocalEnterVehicle", "ZCity.GlideThirdperson.EnterMessage", function()
    chat.AddText(
        CHAT_PREFIX_COLOR,
        "[Glide] ",
        color_white,
        "Press P to toggle third person."
    )

    timer.Simple( 0, function()
        ForceThirdperson()
    end )
end )
