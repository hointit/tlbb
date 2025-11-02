--豪侠印系统NPC
--2019-11-8 17:54:48 逍遥子
x880009_g_ScriptId = 880009
x880009_g_HXY = {10159001,10159009,10159017,10159025}
--**********************************
--事件列表
--**********************************
function x880009_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "#{BHKF_140909_10}" )
		AddNumText( sceneId, x880009_g_ScriptId, "#{HXYSJ_141031_177}", 6, 0 )
		AddNumText( sceneId, x880009_g_ScriptId, "#{HXYSJ_141031_174}", 6, 1 )
		AddNumText( sceneId, x880009_g_ScriptId, "#{JWSD_140821_3}", 7, 2 )
		--
		AddNumText( sceneId, x880009_g_ScriptId, "#{JWSD_140821_4}", 11, 10 )
		AddNumText( sceneId, x880009_g_ScriptId, "#{JXJW_140822_3}", 11, 11 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--事件列表选中一项
--**********************************
function x880009_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Operation = GetNumText()
	if Operation == 0 then
		--兑换系统
		BeginEvent(sceneId)
			AddText(sceneId,"#{HXYSJ_141031_178}")
			for i = 1,4 do
				AddRadioItemBonus( sceneId, x880009_g_HXY[i], 4 )
			end
		EndEvent(sceneId)
        DispatchMissionContinueInfo(sceneId,selfId,targetId, 88908, 0)
		return
	end
	if Operation == 1 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 1000000129 )
		return
	end
	if Operation == 10 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JWSD_140821_5}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	if Operation == 11 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXJW_141013_12}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
end
--**********************************
--提交已做完的任务
--**********************************
function x880009_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	--处理提交后的显示情况
	--为了安全，这里要仔细，不能出错
--	selectRadioId
	local nSuccess = 0;
	for i = 1,4 do
		if x880009_g_HXY[i] == selectRadioId then
			nSuccess = 1;
			break
		end
	end
	if nSuccess ~= 1 then
		x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_185}" )
		return
	end
	if GetLevel(sceneId,selfId) < 85 then
		x880009_NotifyWind(sceneId,selfId,targetId,"#{HXYSJ_141031_183}")
		x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_184}" )
		return
	end
	local guildid 	= GetHumanGuildID(sceneId,selfId)
	local cityguildid = GetCityGuildID(sceneId, selfId, sceneId)
	--判断是不是帮会成员
	if guildid ~= cityguildid then
		x880009_NotifyWind(sceneId,selfId,targetId,"#{HXYSJ_141031_181}")
		x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_182}" )
		return
	end
	--检查帮会状态
	if CityGetMaintainStatus(sceneId, selfId, sceneId) == 1  then
		x880009_NotifyWind(sceneId,selfId,targetId,"#{HXYSJ_141031_186}")
		x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_187}" )
		return
	end
	--战功检查
	local nMilitaryValue = GetMissionData(sceneId,selfId,HXY_MILITARYEXCHANGE)
	if nMilitaryValue < 100 then
		x880009_NotifyWind(sceneId,selfId,targetId,"#{HXYSJ_141031_188}")
		x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_189}" )
		return
	end
	--检查装备背包空间
	if LuaFnGetPropertyBagSpace( sceneId, selfId) < 1  then
		x880009_NotifyWind(sceneId,selfId,targetId,"#{HXYSJ_141031_191}")
		x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_192}" )
		return
	end
	--开始兑换
	SetMissionData(sceneId,selfId,HXY_MILITARYEXCHANGE,nMilitaryValue - 100)
	TryRecieveItem(sceneId,selfId, selectRadioId ,1)--帮贡给了
	x880009_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_190}" )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 149, 0)
	return
end
--**********************************
--事件交互入口
--**********************************
function x880009_OnDefaultEvent( sceneId, selfId,targetId )
	x880009_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--死亡事件
--**********************************
function x880009_OnDie( sceneId, selfId, killerId )
end
--**********************************
-- 提示窗口
--**********************************
function x880009_NotifyWind(sceneId,selfId,targetId,Msg)
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
-- 屏幕中间信息提示
--**********************************
function x880009_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end