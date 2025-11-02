--虚空幻镜NPC-方羊与
--2019-11-3 16:38:50 逍遥子
x890056_g_scriptId=890056

--**********************************
--事件交互入口
--**********************************
function x890056_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{DRFB_130111_77}")
		AddNumText(sceneId,x890056_g_scriptId,"#{DRFB_130111_78}",6,0)
		AddNumText(sceneId,x890056_g_scriptId,"#{DRFB_130111_79}",6,1)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件列表选中一项
--**********************************
function x890056_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nOperation = GetNumText()
	if nOperation == 0 then
		CallScriptFunction(890057, "KickOut",sceneId,selfId)
	end
end
function x890056_NotifyMsg(sceneId,selfId,Str)
	BeginEvent( sceneId )
		AddText( sceneId, Str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
