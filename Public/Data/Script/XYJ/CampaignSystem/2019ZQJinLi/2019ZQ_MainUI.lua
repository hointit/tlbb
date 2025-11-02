--中秋活动UI
--2019-9-4 07:56:58 逍遥子
x790015_g_ScriptId = 790015

--============================================
--打开活动主界面
--============================================
function x790015_OnOpenMainUI(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,LuaFnDayTime2DateTime(sceneId,selfId,GetDayTime(sceneId)))
		--小红点
		for i = 1,4 do
			UICommand_AddInt( sceneId,1)
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  79001501)
end
