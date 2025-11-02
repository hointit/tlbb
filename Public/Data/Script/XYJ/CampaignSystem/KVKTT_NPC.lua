--[BUILD 2019-6-27 21:25:56 XYZ QQ857904341]
--通天塔NPC
x889431_g_scriptId = 889431
--**********************************
--事件列表
--**********************************
function x889431_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
	AddText(sceneId,"#{KVKTTT_110712_06}")
		AddNumText(sceneId,x889431_g_scriptId,"#{KVKTTT_110712_07}",6,1)
		AddNumText(sceneId,x889431_g_scriptId,"#{KVKTTT_110712_08}",11,2)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件交互入口
--**********************************
function x889431_OnDefaultEvent( sceneId, selfId,targetId )
	x889431_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--事件列表选中一项
--**********************************
function x889431_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nType = GetNumText();
	if nType == 2 then
		BeginEvent(sceneId)
	       AddText(sceneId,"#{KVKTTT_110712_09}")
	    EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	else
		CallScriptFunction(889432,"EnterKVKTTT",sceneId,selfId)
	end
end

--**********************************
--接受此NPC的任务
--**********************************
function x889431_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x889431_g_eventList do
		if missionScriptId == findId then
			ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId )
			if ret > 0 then
				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
			end
			return
		end
	end
end

--**********************************
--拒绝此NPC的任务
--**********************************
function x889431_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--拒绝之后，要返回NPC的事件列表
	for i, findId in x889431_g_eventList do
		if missionScriptId == findId then
			x889431_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--继续（已经接了任务）
--**********************************
function x889431_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x889431_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--提交已做完的任务
--**********************************
function x889431_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	for i, findId in x889431_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end

--**********************************
--死亡事件
--**********************************
function x889431_OnDie( sceneId, selfId, killerId )
end

--**********************************
--醒目提示
--**********************************
function x889431_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end