--中秋幸运转盘
--2019-9-4 07:56:58 逍遥子
x893162_g_ScriptId = 893162
--============================================
--中秋祈福USE POS
--============================================
function x893162_GoToUse(sceneId,selfId,nPos)

end
--============================================
--中秋祈福GET POS
--============================================
function x893162_GoToGet(sceneId,selfId)

end
--============================================
--中秋祈福P0S选择
--============================================
function x893162_PosSelect(sceneId,selfId,nPos)

end
--============================================
--打开中秋祈福
--============================================
function x893162_OpenGuaUI(sceneId,selfId)
	BeginUICommand(sceneId)
--		g_IsGetHuadeng = Get_XParam_INT( 0 )
--		g_CurGuaIndex = Get_XParam_INT(1)
--		g_CurGuaId = Get_XParam_INT(2)
		UICommand_AddInt( sceneId,0) --0 1
		UICommand_AddInt( sceneId,1) --1-3
		UICommand_AddInt( sceneId,1) --1-9
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 89316201)
end