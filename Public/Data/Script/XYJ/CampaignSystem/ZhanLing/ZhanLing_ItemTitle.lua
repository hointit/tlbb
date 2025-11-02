--修武之约
--2019-11-14 09:46:37 逍遥子
x790030_g_ScriptId = 790030
--**********************************
--醒目提示
--**********************************
function x790030_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end