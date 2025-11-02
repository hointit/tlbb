--//////////////////////////
--王权使者NPC
--//////////////////////////

--脚本号
x990017_g_scriptId = 990017
--**********************************
--事件交互入口
--**********************************
function x990017_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x990017_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{FMYZ_180529_10}")
		AddNumText( sceneId, x990017_g_scriptId, "#{FMYZ_180529_11}", 6, 1 )
		AddNumText( sceneId, x990017_g_scriptId, "#{FMYZ_180529_12}", 6, 2 )
		AddNumText( sceneId, x990017_g_scriptId, "#{FMYZ_180529_13}", 6, 3 )
		AddNumText( sceneId, x990017_g_scriptId, "#{FMYZ_180529_14}", 11, 4 )
		AddNumText( sceneId, x990017_g_scriptId, "#{FMYZ_180529_15}", 11, 5 )
		AddNumText( sceneId, x990017_g_scriptId, "#{FMYZ_180529_16}", 11, 6 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件列表选中一项
--**********************************

function x990017_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Operation = GetNumText()

	if Operation == 1 then
		BeginUICommand( sceneId )
			--UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2019032202)
		return
	end
	if Operation == 2 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, -1 )
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId, 20800031))
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId, 20800032))
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2019032203)
		return
	end
	if Operation == 3 then
		BeginUICommand( sceneId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2019032204)
		return
	end
	if Operation == 4 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZZZB_150811_294}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	if Operation == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZZZB_150811_295}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end	
	if Operation == 6 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZZZB_150811_296}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end	
end