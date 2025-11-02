--新手豪侠路
--2019-9-5 17:05:27 逍遥子
x892677_g_ScriptId = 892677
--**********************************
--请求豪侠路信息-页码
--**********************************
function x892677_AskHeroesRoadInfo(sceneId,selfId,nPage)
	if nPage < 0 or nPage > 7 then
		return
	end
end
--**********************************
--醒目提示
--**********************************
function x892677_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end