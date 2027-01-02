
SolidMapVote.isOpen = SolidMapVote.isOpen or false
SolidMapVote.isNominating = SolidMapVote.isNominating or false
SolidMapVote.mapCooldowns = SolidMapVote.mapCooldowns or {}

function SolidMapVote.getMapCooldown( map )
    return tonumber( ( SolidMapVote.mapCooldowns or {} )[ map ] ) or 0
end

function SolidMapVote.open( maps, endTime, length )
    SolidMapVote.isOpen = true
    gui.EnableScreenClicker( SolidMapVote.isOpen )

    SolidMapVote.Menu = vgui.Create( 'SolidMapVote' )
    hg.MakeBackPopup( SolidMapVote.Menu )
    if IsValid( hmcdEndMenu ) then hmcdEndMenu:Remove() end
    if IsValid( zb.PathowogenEnd ) then zb.PathowogenEnd:Remove() end
    if ZC_ROUNDSTARS and IsValid( ZC_ROUNDSTARS.ActivePanel ) then ZC_ROUNDSTARS.ActivePanel:Remove() end
    SolidMapVote.Menu:SetMaps( maps )
    if endTime and length then
        SolidMapVote.Menu:SetTime( endTime, length )
    end
end

function SolidMapVote.close()
    if ValidPanel( SolidMapVote.Menu ) then
        SolidMapVote.isOpen = false
        SolidMapVote.Menu:Remove()

        gui.EnableScreenClicker( SolidMapVote.isOpen )
    end
end

function SolidMapVote.GetMapConfigInfo( map )
    if not isstring( map ) or map == '' then
        return {
            filename = '',
            displayname = 'unknown',
            image = SolidMapVote[ 'Config' ][ 'Missing Image' ],
            width = SolidMapVote[ 'Config' ][ 'Missing Image Size' ].width,
            height = SolidMapVote[ 'Config' ][ 'Missing Image Size' ].height
        }
    end

    local specificMaps = SolidMapVote[ 'Config' ] and SolidMapVote[ 'Config' ][ 'Specific Maps' ]
    if istable( specificMaps ) then
        for _, mapData in pairs( specificMaps ) do
            if map == mapData.filename then
                return mapData
            end
        end
    end

    return {
        filename = map,
        displayname = string.Replace( map, '_', ' ' ),
        image = SolidMapVote[ 'Config' ][ 'Missing Image' ],
        width = SolidMapVote[ 'Config' ][ 'Missing Image Size' ].width,
        height = SolidMapVote[ 'Config' ][ 'Missing Image Size' ].height
    }
end

hook.Add( 'PlayerBindPress', 'SolidMapVote.StopMovement', function( ply, bind )
    if ValidPanel( SolidMapVote.Menu ) and
       SolidMapVote.Menu:IsVisible() and
       bind != 'solidmapvote_test' and
       (bind != 'messagemode' and SolidMapVote[ 'Config' ][ 'Enable Chat' ]) and
       (bind != 'messagemode2' and SolidMapVote[ 'Config' ][ 'Enable Chat' ]) and
       (bind != '+voicerecord' and SolidMapVote[ 'Config' ][ 'Enable Voice' ])
    then
        return true
    end
end )

local matBlur = Material( 'pp/blurscreen' )
hook.Add( 'HUDPaint', 'SolidMapVote.DrawBackgroundBlur', function()
    if SolidMapVote.isOpen and not zb.HasAccess( LocalPlayer(), "staff voice panels" ) then
        surface.SetDrawColor( 255, 255, 255, 255 )
        surface.SetMaterial( matBlur )

        for i = 1, 3 do
            matBlur:SetFloat( '$blur', i )
            matBlur:Recompute()
            render.UpdateScreenEffectTexture()
            surface.DrawTexturedRect( 0, 0, ScrW(), ScrH() )
        end
    end
end )

concommand.Add( 'solidmapvote_nomination_menu', function()
    if SolidMapVote.isOpen then return end
    if SolidMapVote.isNominating then
        if ValidPanel( SolidMapVote.Nominate ) then
            SolidMapVote.Nominate:Remove()
            SolidMapVote.isNominating = false
            gui.EnableScreenClicker( SolidMapVote.isNominating )
        end

        return
    end

    SolidMapVote.isNominating = true
    gui.EnableScreenClicker( SolidMapVote.isNominating )
    SolidMapVote.Nominate = vgui.Create( 'SolidMapVoteNomination' )
end )

concommand.Add( 'solidmapvote_close_ui', function()
    SolidMapVote.close()
end )
