--中秋活动主逻辑
--2019-9-4 07:56:58 逍遥子
x790020_g_ScriptId = 790020
--============================================
--打开活动主界面
--============================================
function x790020_OnUIEvent(sceneId,selfId,nType,nData)
	--1000000110
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 20190905)
		UICommand_AddInt( sceneId, 1)
		UICommand_AddInt( sceneId, 1)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000110)
end