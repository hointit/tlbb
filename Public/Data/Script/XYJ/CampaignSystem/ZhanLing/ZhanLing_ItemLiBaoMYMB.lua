--修武之约
--2019-11-14 09:47:01 逍遥子
x790031_g_ScriptId = 790031

--**********************************
--醒目提示
--**********************************
function x790031_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end