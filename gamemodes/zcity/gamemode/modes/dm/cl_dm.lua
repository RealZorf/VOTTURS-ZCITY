
MODE.name = "dm"

local MODE = MODE

local radius = nil
local mapsize = 7500

local roundend = false

local snds = {
	"https://kappa.vgmsite.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/ujuwzquyre/01.%20A%20Grim%20Feeling.mp3",
	"https://kappa.vgmsite.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/zgagxqybov/02.%20Alley%20.mp3",
	"https://kappa.vgmsite.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/qsoislqepd/17.%20Hazardous.mp3",
	"https://kappa.vgmsite.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/zqxkrixwbn/26.%20Rooftops.mp3",
	"https://kappa.vgmsite.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/kvlgywwwnt/13.%20Escape.mp3"
}

local deathmatch_nozone = ConVarExists("deathmatch_nozone") and GetConVar("deathmatch_nozone") or CreateConVar("deathmatch_nozone", 0, FCVAR_REPLICATED, "Allows to disable deathmatch mode zone.", 0, 1)
local MusicVolume = GetConVar("snd_musicvolume")
local deathmatchThemeStation

local function IsDeathmatchZoneMode(mode)
	return mode and mode.UsesDeathmatchZone
end

local function StopDeathmatchTheme()
	if IsValid(deathmatchThemeStation) then
		deathmatchThemeStation:Stop()
	end

	deathmatchThemeStation = nil
end

local function GetDeathmatchThemePath(round)
	local themePath = round and round.ThemeMusicFile
	if not themePath or themePath == "" then return nil end

	if string.StartWith(themePath, "sound/") then
		return themePath
	end

	return "sound/" .. themePath
end

local function StartDeathmatchTheme(round)
	local themePath = GetDeathmatchThemePath(round)
	if not themePath then return false end

	local expectedRoundName = round.name
	StopDeathmatchTheme()

	sound.PlayFile(themePath, "noblock noplay", function(station, errCode, errStr)
		if not IsValid(station) then
			print(errCode, errStr)

			local currentRound = CurrentRound()
			if currentRound and currentRound.name == expectedRoundName and hg.DynaMusic then
				hg.DynaMusic:Start("mirrors_edge")
			end

			return
		end

		local currentRound = CurrentRound()
		if not currentRound or currentRound.name != expectedRoundName then
			station:Stop()
			return
		end

		if hg.DynaMusic then
			hg.DynaMusic:Stop()
		end

		deathmatchThemeStation = station
		station:EnableLooping(true)
		station:SetVolume((round.ThemeMusicVolume or 0.35) * ((MusicVolume and MusicVolume:GetFloat()) or 1))
		station:Play()
	end)

	return true
end

local function restartMusic()
	local snd = snds[math.random(#snds)]

	if IsValid(dmmusic) then
		dmmusic:Stop()
		dmmusic = nil
	end
	
	sound.PlayURL(snd, "mono noblock noplay", function(station, errID, err)
		if IsValid(station) then
			station:EnableLooping(true)
			station:SetVolume(0.1)
			
			dmmusic = station
		else
			print(errID, err)
		end
	end)
end


net.Receive("dm_start",function()
	roundend = false

	local round = CurrentRound() or MODE
	if round.ThemeMusicFile then
		StartDeathmatchTheme(round)
	else
		hg.DynaMusic:Start("mirrors_edge")
	end

	zb.RemoveFade()
	
	ZonePos = net.ReadVector()
	zonedistance = net.ReadFloat()

    surface.PlaySound("snd_jack_hmcd_deathmatch.mp3")
	sound.PlayFile( "sound/ambient/energy/force_field_loop1.wav", "noblock", function( station, errCode, errStr )
		if ( IsValid( station ) ) then
			zb.SoundStation = station
			
			station:Play()
			station:EnableLooping( true )
			station:SetVolume(0)
		end
	end )
end)

hook.Add("Think", "ZoneSoundThink", function()
	local round = CurrentRound()
	if not IsDeathmatchZoneMode(round) then return end
	local station = zb.SoundStation
	if not IsValid(station) then return end
	if deathmatch_nozone:GetBool() then return end
	local radius = MODE.GetZoneRadius()
	local volume = math.Clamp((LocalPlayer():GetPos():Distance(ZonePos) - radius) + 200,0,200) / 200
	station:SetVolume(volume)
end)

hook.Add("Think", "DeathmatchThemeVolumeThink", function()
	if not IsValid(deathmatchThemeStation) then return end

	local round = CurrentRound()
	if not round or not round.ThemeMusicFile then
		StopDeathmatchTheme()
		return
	end

	deathmatchThemeStation:SetVolume((round.ThemeMusicVolume or 0.35) * ((MusicVolume and MusicVolume:GetFloat()) or 1))

	if deathmatchThemeStation:GetState() != GMOD_CHANNEL_PLAYING then
		deathmatchThemeStation:Play()
	end
end)

hook.Add("RoundInfoCalled", "DeathmatchThemeRoundInfo", function(rnd)
	if not IsValid(deathmatchThemeStation) then return end

	local currentRound = CurrentRound()
	if currentRound and currentRound.ThemeMusicFile and rnd != currentRound.name then
		StopDeathmatchTheme()
	end
end)

--local zonemodel = ClientsideModel("models/hunter/misc/sphere375x375.mdl",RENDERGROUP_TRANSLUCENT)
--zonemodel:SetNoDraw(true)
--zonemodel:SetMaterial("hmcd_dmzone")

local mat = Material("hmcd_dmzone")

local mapsize = 7500

function MODE:PostDrawTranslucentRenderables(bDepth, bSkybox, isDraw3DSkybox)
	if(!bDepth and !bSkybox and !isDraw3DSkybox) and !deathmatch_nozone:GetBool() then
		local radius = MODE.GetZoneRadius()
		render.SetMaterial(mat)
		render.DrawSphere( ZonePos, -radius, 60, 60, color_white )
	end
	--zonemodel:DrawModel()
end

function MODE:RenderScreenspaceEffects()
    if zb.ROUND_START + 7.5 < CurTime() then return end
	
    local fade = math.Clamp(zb.ROUND_START + 7.5 - CurTime(),0,1)

    surface.SetDrawColor(0,0,0,255 * fade)
    surface.DrawRect(-1,-1,ScrW() + 1,ScrH() + 1)
end

function MODE:HUDPaint()
	if zb.ROUND_START + 20 > CurTime() then
		draw.SimpleText( string.FormattedTime(zb.ROUND_START + 20 - CurTime(), "%02i:%02i:%02i"	), "ZB_HomicideMedium", sw * 0.5, sh * 0.75, Color(255,55,55), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	else
		local ply = LocalPlayer()
		--if IsValid(dmmusic) then
		--	if dmmusic:GetTime() >= (dmmusic:GetLength() - 1) then
		--		restartMusic()
--
		--		return
		--	end
--
		--	if dmmusic:GetState() != GMOD_CHANNEL_PLAYING then
		--		dmmusic:Play()
		--		
		--		return
		--	end
--
		--	local vol = math.Clamp((CurTime() - (zb.ROUND_START + 22)),0.1, ply:Alive() and ply.organism.otrub and 0.1 or 0.2 + math.min((ply.organism.adrenaline or 0) * 25,2))
		--	if roundend then
		--		vol =  math.Clamp((roundend - CurTime() + 1) / 2,0.1, ply:Alive() and ply.organism.otrub and 0.1 or 0.2 + math.min((ply.organism.adrenaline or 0) * 25,2))
		--	end
		--	local musicVolume = GetConVar("snd_musicvolume"):GetFloat()
		--	dmmusic:SetVolume(vol*musicVolume)
		--end
	end
	
	 
	if not lply:Alive() then return end
    if zb.ROUND_START + 8.5 < CurTime() then return end
	zb.RemoveFade()
    local fade = math.Clamp(zb.ROUND_START + 8 - CurTime(),0,1)

	local round = CurrentRound() or MODE
	local introColor = round.IntroColor or Color(0,120,190)
	local title = round.IntroTitle or "Homicide | DeathMatch"
	local roleName = round.IntroRoleName or "Fighter"
	local objective = round.IntroObjective or "Kill everyone."
	local description = round.IntroDescription

	local titleColor = Color(introColor.r, introColor.g, introColor.b, 255 * fade)
	draw.SimpleText(title, "ZB_HomicideMediumLarge", sw * 0.5, sh * 0.1, titleColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	local roleColor = Color(introColor.r, introColor.g, introColor.b, 255 * fade)
	draw.SimpleText("You are a "..roleName, "ZB_HomicideMediumLarge", sw * 0.5, sh * 0.5, roleColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	local objectiveY = sh * 0.9
	if description and description != "" then
		local descriptionColor = Color(introColor.r, introColor.g, introColor.b, 235 * fade)
		draw.SimpleText(description, "ZB_HomicideMedium", sw * 0.5, sh * 0.82, descriptionColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		objectiveY = sh * 0.9
	end

	local objectiveColor = Color(introColor.r, introColor.g, introColor.b, 255 * fade)
	draw.SimpleText(objective, "ZB_HomicideMedium", sw * 0.5, objectiveY, objectiveColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	if hg.PluvTown.Active then
		surface.SetMaterial(hg.PluvTown.PluvMadness)
		surface.SetDrawColor(255, 255, 255, math.random(175, 255) * fade / 2)
		surface.DrawTexturedRect(sw * 0.25, sh * 0.44 - ScreenScale(15), sw / 2, ScreenScale(30))

		draw.SimpleText("SOMEWHERE IN PLUVTOWN", "ZB_ScrappersLarge", sw / 2, sh * 0.44 - ScreenScale(2), Color(0, 0, 0, 255 * fade), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
end

local CreateEndMenu = nil
local winners = {}

net.Receive("dm_end",function()
	StopDeathmatchTheme()

	local ent = net.ReadEntity()
	local most_violent_player = net.ReadEntity()
	local partner = net.BytesLeft() >= 2 and net.ReadEntity() or NULL

	if IsValid(most_violent_player) then
		most_violent_player.most_violent_player = true
	end

	winners = {}
	for _, ply in ipairs({ent, partner}) do
		if IsValid(ply) then
			ply.won = true
			local name = ply:GetPlayerName()
			winners[#winners + 1] = name and name ~= "" and name or ply:Nick()
		end
	end

	zb.SoundStation = nil
	roundend = CurTime()
	
	if(MODE.SoundStation and MODE.SoundStation:IsValid())then
		MODE.SoundStation:Stop()
		
		MODE.SoundStation = nil
	end
	
    CreateEndMenu()
end)

local colGray = Color(85,85,85,255)
local colRed = Color(217,201,99)
local colRedUp = Color(207,181,59)

local colBlue = Color(10,10,160)
local colBlueUp = Color(40,40,160)
local col = Color(255,255,255,255)

local colSpect1 = Color(75,75,75,255)
local colSpect2 = Color(255,255,255)

local colorBG = Color(55,55,55,255)
local colorBGBlacky = Color(40,40,40,255)

local blurMat = Material("pp/blurscreen")
local Dynamic = 0

BlurBackground = BlurBackground or hg.DrawBlur

if IsValid(hmcdEndMenu) then
    hmcdEndMenu:Remove()
    hmcdEndMenu = nil
end

CreateEndMenu = function()
	if SolidMapVote.isOpen then return end
	if IsValid(hmcdEndMenu) then
		hmcdEndMenu:Remove()
		hmcdEndMenu = nil
	end
	Dynamic = 0
	hmcdEndMenu = vgui.Create("ZFrame")

    surface.PlaySound("ambient/alarms/warningbell1.wav")

	local sizeX,sizeY = ScrW() / 2.5 ,ScrH() / 1.2
	local posX,posY = ScrW() / 1.3 - sizeX / 2,ScrH() / 2 - sizeY / 2

	hmcdEndMenu:SetPos(posX,posY)
	hmcdEndMenu:SetSize(sizeX,sizeY)
	--hmcdEndMenu:SetBackgroundColor(colGray)
	hg.MakeBackPopup(hmcdEndMenu)
	hmcdEndMenu:ShowCloseButton(false)

	local closebutton = vgui.Create("DButton",hmcdEndMenu)
	closebutton:SetPos(5,5)
	closebutton:SetSize(ScrW() / 20,ScrH() / 30)
	closebutton:SetText("")
	
	closebutton.DoClick = function()
		if IsValid(hmcdEndMenu) then
			hmcdEndMenu:Close()
			hmcdEndMenu = nil
		end
	end

	closebutton.Paint = function(self,w,h)
		surface.SetDrawColor( 122, 122, 122, 255)
        surface.DrawOutlinedRect( 0, 0, w, h, 2.5 )
		surface.SetFont( "ZB_InterfaceMedium" )
		surface.SetTextColor(col.r,col.g,col.b,col.a)
		local lengthX, lengthY = surface.GetTextSize("Close")
		surface.SetTextPos( lengthX - lengthX/1.1, 4)
		surface.DrawText("Close")
	end

    hmcdEndMenu.PaintOver = function(self,w,h)

		local txt = (#winners > 0 and table.concat(winners, " & ") or "Nobody").." won!"
		surface.SetFont( "ZB_InterfaceMediumLarge" )
		surface.SetTextColor(col.r,col.g,col.b,col.a)
		local lengthX, lengthY = surface.GetTextSize(txt)
		surface.SetTextPos(w / 2 - lengthX/2,20)
		surface.DrawText(txt)
	end
	
	local DScrollPanel = vgui.Create("DScrollPanel", hmcdEndMenu)
	DScrollPanel:SetPos(10, 80)
	DScrollPanel:SetSize(sizeX - 20, sizeY - 90)

	for i,ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then continue end
		local but = vgui.Create("DButton",DScrollPanel)
		but:SetSize(100,50)
		but:Dock(TOP)
		but:DockMargin( 8, 6, 8, -1 )
		but:SetText("")
		but.Paint = function(self,w,h)
			local validPly = IsValid(ply)
			local won = validPly and ply.won
			local mvp = validPly and ply.most_violent_player
			local isAlive = validPly and ply:Alive()
			local col1 = ((won or mvp) and colRed) or (isAlive and colBlue) or colGray
            local col2 = ((won or mvp) and colRedUp) or (isAlive and colBlueUp) or colSpect1
			
			surface.SetDrawColor(col1.r,col1.g,col1.b,col1.a)
			surface.DrawRect(0,0,w,h)
			surface.SetDrawColor(col2.r,col2.g,col2.b,col2.a)
			surface.DrawRect(0,h/2,w,h/2)

            local plyColor = validPly and ply:GetPlayerColor():ToColor() or color_white
			surface.SetFont( "ZB_InterfaceMediumLarge" )
			local displayName = validPly and (ply:GetPlayerName() or ply:Name()) or "He quited..."
			local lengthX, lengthY = surface.GetTextSize(displayName)
			
			surface.SetTextColor(0,0,0,255)
			surface.SetTextPos(w / 2 + 1,h/2 - lengthY/2 + 1)
			surface.DrawText(displayName)

			surface.SetTextColor(plyColor.r,plyColor.g,plyColor.b,plyColor.a)
			surface.SetTextPos(w / 2,h/2 - lengthY/2)
			surface.DrawText(displayName)

            
			local col = colSpect2
			surface.SetFont( "ZB_InterfaceMediumLarge" )
			surface.SetTextColor(col.r,col.g,col.b,col.a)
			local leftText = validPly and (ply:Name() .. (mvp and " - MVP" or (not isAlive and " - died" or ""))) or "He quited..."
			local lengthX, lengthY = surface.GetTextSize(leftText)
			surface.SetTextPos(15,h/2 - lengthY/2)
			surface.DrawText(leftText)

			surface.SetFont( "ZB_InterfaceMediumLarge" )
			surface.SetTextColor(col.r,col.g,col.b,col.a)
			local fragsText = validPly and tostring(ply:Frags()) or "0"
			local lengthX, lengthY = surface.GetTextSize(fragsText)
			surface.SetTextPos(w - lengthX -15,h/2 - lengthY/2)
			surface.DrawText(fragsText)
		end

		function but:DoClick()
			if not IsValid(ply) then return end
			if ply:IsBot() then chat.AddText(Color(255,0,0), "no, you can't") return end
			gui.OpenURL("https://steamcommunity.com/profiles/"..ply:SteamID64())
		end

		DScrollPanel:AddItem(but)
	end

	return true
end

function MODE:RoundStart()
    for i,ply in player.Iterator() do
		ply.won = nil
		ply.most_violent_player = nil
    end

    if IsValid(hmcdEndMenu) then
        hmcdEndMenu:Remove()
        hmcdEndMenu = nil
    end
end
