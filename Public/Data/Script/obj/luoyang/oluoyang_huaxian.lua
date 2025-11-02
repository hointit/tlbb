--洛阳NPC
--花仙
--普通
--伉俪情深 2019-10-29 21:40:01 逍遥子
--**********************************
--事件交互入口
--**********************************
function x000094_OnDefaultEvent( sceneId, selfId,targetId )
    local  PlayerName=GetName(sceneId,selfId)	
 	local  PlayerSex=GetSex(sceneId,selfId)
	if PlayerSex == 0 then
		PlayerSex = "姑娘"
	else
		PlayerSex = "少侠"
	end
	BeginEvent(sceneId)
		AddText(sceneId,"#{FQRC_150605_238}")
		if LuaFnIsMarried( sceneId, selfId ) > 0 then
			AddText(sceneId,"#{FQRC_150605_50}")
			AddNumText( sceneId,94,"#{FQRC_150605_49}",6,2)
			AddNumText( sceneId,94,"#{FQRC_150605_51}",6,3)
		end
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x000094_OnEventRequest( sceneId, selfId, targetId, eventId )
	if LuaFnHasTeam(sceneId, selfId) == 0 then
		x000094_Tips( sceneId, selfId, "#{FQRC_150605_52}" )
		return
	end
	if LuaFnGetTeamSize(sceneId, selfId) ~= 2 then
		x000094_Tips( sceneId, selfId, "#{FQRC_150605_52}" )
		return
	end
	local nearNum = GetNearTeamCount(sceneId, selfId)
	if nearNum ~= 2 then
		return
	end
	local ObjID0 = selfId
	local ObjID1
	for i=0, nearNum - 1 do
		ObjID1 = GetNearTeamMember( sceneId, selfId, i )
		if ObjID0 ~= ObjID1 then
			local	SelfGUID	= LuaFnObjId2Guid( sceneId, ObjID0 )
			local	SpouGUID	= LuaFnGetSpouseGUID( sceneId, ObjID1 )
			if LuaFnIsMarried( sceneId, ObjID0 ) ~= 0 and LuaFnIsMarried( sceneId, ObjID1 ) ~= 0 and SelfGUID == SpouGUID then			
				x000094_Tips( sceneId, selfId, "#{FQRC_150605_52}" )
		    return
			end
		end
	end
	if GetNumText() == 2 then
		BeginEvent( sceneId )
			AddText( sceneId, "    暂未开放！" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	if GetNumText() == 3 then
		
	end
end
function x000094_Tips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
