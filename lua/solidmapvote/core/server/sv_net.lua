util.AddNetworkString( 'SolidMapVote.start' )
util.AddNetworkString( 'SolidMapVote.end' )
util.AddNetworkString( 'SolidMapVote.sendVotes' )
util.AddNetworkString( 'SolidMapVote.sendNominations' )
util.AddNetworkString( 'SolidMapVote.sendMessage' )
util.AddNetworkString( 'SolidMapVote.sendPlayCounts' )
util.AddNetworkString( 'SolidMapVote.sendMapPool' )
util.AddNetworkString( 'SolidMapVote.sendCooldowns' )

function SolidMapVote.sendVotes( all, ply )
    net.Start( 'SolidMapVote.sendVotes' )
    net.WriteTable( SolidMapVote.votes )

    if all then net.Broadcast()
    else net.Send( ply ) end
end

function SolidMapVote.sendNominations( all, ply )
    net.Start( 'SolidMapVote.sendNominations' )
    net.WriteTable( SolidMapVote.nominations )

    if all then net.Broadcast()
    else net.Send( ply ) end
end

function SolidMapVote.sendMessage( tblMsg, all, ply )
    net.Start( 'SolidMapVote.sendMessage' )
    net.WriteTable( tblMsg )

    if all then net.Broadcast()
    else net.Send( ply ) end
end

function SolidMapVote.sendPlayCounts( maps, all, ply )
    net.Start( 'SolidMapVote.sendPlayCounts' )
    net.WriteTable( maps )

    if all then net.Broadcast()
    else net.Send( ply ) end
end

function SolidMapVote.sendMapPool( all, ply )
    net.Start( 'SolidMapVote.sendMapPool' )
    net.WriteTable( SolidMapVote.mapPool )

    if all then net.Broadcast()
    else net.Send( ply ) end
end

function SolidMapVote.sendCooldowns( all, ply )
    net.Start( 'SolidMapVote.sendCooldowns' )
    net.WriteTable( SolidMapVote.mapCooldowns or {} )

    if all then net.Broadcast()
    else net.Send( ply ) end
end


concommand.Add( 'solidmapvote_vote', function( ply, cmd, args )
    if not IsValid( ply ) then return end

    local vote = args[1]
    local steamId64 = ply:SteamID64()

    if not SolidMapVote.isOpen then return end
    if not vote or ( ply.nextMapVote or 0 ) > RealTime() then return end
    ply.nextMapVote = RealTime() + 0.5

    if table.HasValue( SolidMapVote.maps, vote ) or
    (vote == 'extend' and SolidMapVote[ 'Config' ][ 'Enable Extend' ]) or
    (vote == 'random' and SolidMapVote[ 'Config' ][ 'Enable Random' ]) then
        SolidMapVote.vote( steamId64, vote )
    end
end )

concommand.Add( 'solidmapvote_nominate', function( ply, cmd, args )
    if not IsValid( ply ) then return end

    local nomination = args[1]
    local steamId64 = ply:SteamID64()
    local name = ply:Nick()

    if SolidMapVote.isOpen then return end
    if not nomination or ( ply.nextMapVote or 0 ) > RealTime() then return end
    ply.nextMapVote = RealTime() + 1

    if SolidMapVote.isMapOnCooldown( nomination ) then
        local left = SolidMapVote.getMapCooldown( nomination )
        SolidMapVote.sendMessage( { color_white, nomination .. ' is on cooldown for ', Color( 0, 177, 106 ), tostring( left ), color_white, ' more map vote' .. ( left == 1 and '' or 's' ) .. '!' }, false, ply )
        return
    end

    local maxNominations = math.min( SolidMapVote.getMapsOnVote(), math.max( #SolidMapVote.filterEligibleMaps( SolidMapVote.mapPool ), 1 ) )
    if table.Count( SolidMapVote.nominations ) >= maxNominations and
    not SolidMapVote.playerHasNominated( steamId64 ) then
        SolidMapVote.sendMessage( { color_white, 'There is no more room for nominations in the map vote!' }, false, ply )
        return
    end

    if not SolidMapVote[ 'Config' ][ 'Nomination Permissions' ]( ply ) then
        SolidMapVote.sendMessage( { color_white, 'You do not have permission to nominate maps!' }, false, ply )
        return
    end

    if table.HasValue( SolidMapVote.mapPool, nomination ) and
    not table.HasValue( SolidMapVote.nominations, nomination ) and
    SolidMapVote[ 'Config' ][ 'Allow Nominations' ] then
        local changed = SolidMapVote.playerHasNominated( steamId64 )
        SolidMapVote.nominate( steamId64, nomination )
        if changed then
            SolidMapVote.sendMessage( { Color( 0, 177, 106 ), name, color_white, ' has changed his map nomination to ', Color( 0, 177, 106 ), nomination }, true )
        else
            SolidMapVote.sendMessage( { Color( 0, 177, 106 ), name, color_white, ' has nominated ', Color( 0, 177, 106 ), nomination, color_white, ' to the map vote.' }, true )
        end
    end
end )

concommand.Add( 'solidmapvote_request_mappool', function( ply, cmd, args )
    if not IsValid( ply ) then return end
    if ( ply.nextMapPoolReq or 0 ) > RealTime() then return end
    ply.nextMapPoolReq = RealTime() + 0.5

    SolidMapVote.sendMapPool( false, ply )
    SolidMapVote.sendCooldowns( false, ply )
end )

concommand.Add( 'solidmapvote_request_nominations', function( ply, cmd, args )
    if not IsValid( ply ) then return end
    if ( ply.nextNomReq or 0 ) > RealTime() then return end
    ply.nextNomReq = RealTime() + 0.5

    SolidMapVote.sendNominations( false, ply )
end )
