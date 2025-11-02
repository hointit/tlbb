--资源找回系统
--2019-9-10 17:32:52 逍遥子
x892659_g_ScriptId = 892659
--**********************************
--打开找回页面 请求数据
--**********************************
function x892659_RequestOpenZhaoHui(sceneId,selfId)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,0)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 1000000113)
end
--**********************************
--醒目提示
--**********************************
function x892659_NotifyTips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end