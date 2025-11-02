--大理NPC
--天仙妹妹
--普通
x002054_g_ScriptId = 2054
--**********************************
--事件交互入口
--**********************************
function x002054_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{ZSGN_101129_14}")
		AddNumText( sceneId, x002054_g_ScriptId, "#{ZSGN_101129_13}", 6, 0 )
		AddNumText( sceneId, x002054_g_ScriptId, "#{ZSGN_101129_15}", 11, 1 )
		AddNumText( sceneId, x002054_g_ScriptId, "#{ZSGN_101129_41}", 11, 2 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件列表选中一项
--**********************************
function x002054_OnEventRequest( sceneId, selfId, targetId, eventId )
	local Operation = GetNumText()
	if Operation == 0 then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 110526)
		return
	end
	if Operation == 1 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZSGN_101129_16}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 2 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZSGN_101129_42}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
end
