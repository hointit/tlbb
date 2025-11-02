--**********************************
--九九消寒图夏季版
--[BUILD 2019-6-3 22:54:29 逍遥子 QQ857904341]
--**********************************
x892456_g_ScriptId = 892456
x892456_g_FirstExange = {{38000115,1}}
--**********************************
--打开活动页面
--**********************************
function x892456_OpenLayout(sceneId,selfId)
    BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,60) --在线时间
		UICommand_AddInt( sceneId,0)  --任务和名字 789
		UICommand_AddInt( sceneId,0)  --任务7 1/0
		UICommand_AddInt( sceneId,0)  --任务8 1/0
		UICommand_AddInt( sceneId,0)  --任务9 1/0
		UICommand_AddInt( sceneId,0)  --领奖按钮1 1/0
		UICommand_AddInt( sceneId,0)  --领奖按钮2 1/0
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  201706221)
end
--**********************************
--刷新活动界面
--**********************************
function x892456_RefreshLayout(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,60) --在线时间
		UICommand_AddInt( sceneId,0)  --任务和名字 789
		UICommand_AddInt( sceneId,0)  --任务7 1/0
		UICommand_AddInt( sceneId,0)  --任务8 1/0
		UICommand_AddInt( sceneId,0)  --任务9 1/0
		UICommand_AddInt( sceneId,0)  --领奖按钮1 1/0
		UICommand_AddInt( sceneId,0)  --领奖按钮2 1/0
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  201706223)
end
--**********************************
--按钮状态更新
--**********************************
function x892456_RefreshButton(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,0)  --领奖按钮1 1/0
		UICommand_AddInt( sceneId,0)  --领奖按钮2 1/0
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  201706224)
end
--*********************************
--打开清凉盛夏帮助页面
--*********************************
function x892456_HelpInstruction(sceneId,selfId)
	DispatchUICommand( sceneId, selfId,  2019060305)
	return
end
--*********************************
--薄荷叶兑换奖励
--*********************************
function x892456_ExchangePrizeCheck(sceneId,selfId,nIndex)

end
--*********************************
--页面分页打开
--*********************************
function x892456_OpenWindowRequest(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,60) --在线时间
		UICommand_AddInt( sceneId,7)  --任务和名字 789
		UICommand_AddInt( sceneId,1)  --任务7 1/0
		UICommand_AddInt( sceneId,1)  --任务8 1/0
		UICommand_AddInt( sceneId,1)  --任务9 1/0
		UICommand_AddInt( sceneId,1)  --领奖按钮1 1/0
		UICommand_AddInt( sceneId,1)  --领奖按钮2 1/0
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  201706221)
end
--*********************************
--每日奖励领取
--*********************************
function x892456_GetPrize(sceneId,selfId,nIndex)

end
--**********************************
--醒目提示
--**********************************
function x892456_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end