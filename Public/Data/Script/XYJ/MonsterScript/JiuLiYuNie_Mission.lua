--«ÂΩ…-æ≈¿Ë”˚ƒı
--2019-10-24 16:12:42 Â–“£◊”
function x981000_OnDie( sceneId, selfId, killerId )
	if LuaFnIsObjValid( sceneId, killerId ) ~= 1  then
		return
	end
	if sceneId ~= 709 and sceneId ~= 711 and sceneId ~= 712 and sceneId ~= 713 and sceneId ~= 714 and sceneId ~= 715 then
		return 
	end
	---≥ËŒÔ‘ÚªÒ»°∆‰÷˜»Àµƒ√˚◊÷
	local playerID = killerId
	local objType = GetCharacterType( sceneId, killerId )
	if objType == 3 then
		playerID = GetPetCreator( sceneId, killerId )
	end
	if LuaFnHasTeam(sceneId,playerID) == 1  then
		local nPlayerNum = GetNearTeamCount(sceneId,playerID)
		if nPlayerNum >=1 then
			for i=0, nPlayerNum-1  do
				local nPlayerId = GetNearTeamMember(sceneId,playerID, i)
				if IsHaveMission( sceneId, nPlayerId, 1391 ) > 0 then  --”–æ≈¿Ë»ŒŒÒ
					local misIndex = GetMissionIndexByID( sceneId, nPlayerId, 1391 )
					local killnum = GetMissionParam(sceneId, nPlayerId, misIndex, 1)
					if killnum < 30 then
						SetMissionByIndex(sceneId, nPlayerId, misIndex, 1, killnum + 1)
						x981000_NotifyTip( sceneId, playerID,format("–·nh b’i cÿu lÍ dﬂ nghiÆt %s/30",tonumber(killnum + 1)) )
					else
						SetMissionByIndex(sceneId, nPlayerId, misIndex, 0, 1)
						x981000_NotifyTip( sceneId, nPlayerId, "#{JXMR_171027_16}" )
					end
				end
			end
		end
	else
		if IsHaveMission( sceneId, playerID, 1391 ) > 0 then  --”–æ≈¿Ë»ŒŒÒ
            local misIndex = GetMissionIndexByID( sceneId, playerID, 1391 )
            local killnum = GetMissionParam(sceneId, playerID, misIndex, 1)
            if killnum < 30 then
                SetMissionByIndex(sceneId, playerID, misIndex, 1, killnum + 1)
				
                x981000_NotifyTip( sceneId, playerID,format("–·nh b’i cÿu lÍ dﬂ nghiÆt %s/30",tonumber(killnum + 1)) )
            else
                SetMissionByIndex(sceneId, playerID, misIndex, 0, 1)
                x981000_NotifyTip( sceneId, playerID, "#{JXMR_171027_16}" )
            end
        end
	end
end

function x981000_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end