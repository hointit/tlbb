--脚本号
--此处时钟牵引为一小时回调一次
x999993_g_scriptId = 999993
--**********************************
--时钟牵引
--**********************************
function x999993_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--神秘商人刷新
	CallScriptFunction(002108, "RefreshMysticItem",sceneId,objId)
end
--**********************************
--对话窗口信息提示
--**********************************
function x999993_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end
--**********************************
--醒目提示
--**********************************
function x999993_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
--关闭对话框
--**********************************
function x999993_CloseMe(sceneId, selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)
end



