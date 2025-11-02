--角色时间数据变动
--2019-11-14 19:42:04 逍遥子
x900016_g_scriptId = 900016
--新的一月
function x900016_LuaFnNewMonth(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_ZHENLING_MONTH,0)--清空每月修武数据
	SetMissionDataEx(sceneId,selfId,MD_ZHANLING_LEFTPRIZE,0)
	SetMissionDataEx(sceneId,selfId,MD_ZHANLING_RIGHTPRIZE,0)
	
end
--新的一天
function x900016_LuaFnNewDay(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_CHARTER_LOGIN_TIME,GetMissionDataEx(sceneId,selfId,MD_CHARTER_LOGIN_TIME) + 1)
	CallScriptFunction(900002, "ClearUp", sceneId, selfId) --重置武意数据
	CallScriptFunction(990025, "RePowerData", sceneId, selfId) --重置功力数据
	CallScriptFunction(900020, "ResetData", sceneId, selfId) --重置帮会红包数据
	SetMissionDataEx(sceneId,selfId,MD_DIANJING_NUM_WEEK,0) --重置材料点金数据
	SetMissionData(sceneId,selfId,MD_MURENXIANG_HUAN,0) --重置天劫楼环数
	CallScriptFunction(890174, "ResetLHLLData", sceneId, selfId) --重置离火炼炉数据
	CallScriptFunction(999995, "ResetDay", sceneId, selfId) --重置VIP数据
	SetMissionData(sceneId,selfId,XYJ_DAY_KILL,0) --重置每日杀怪数据
	SetMissionFlag(sceneId,selfId,MF_JUEXINGPET_DAY,0) --重置每日珍兽觉醒
	SetMissionDataEx(sceneId,selfId,MD_ZAOHUADAN_NUM,0) --重置每日造化丹炼制
	SetMissionDataEx(sceneId,selfId,MD_ZAOHUADAN_USE_NUM,0) --重置每日造化丹使用
	SetMissionDataEx(sceneId,selfId,MD_LUCKY_TURNTABLE_NUM,0) --重置每日幸运转盘数据
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_XINGDONG,1) --重置每日月兔活力
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEHUA,0) --重置月华
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_JUMPNUM,0) --重置玉兔行动力
	SetMissionDataEx(sceneId,selfId,MD_TOKEN_REFRESHNUM,0) --重置刷新次数
	SetMissionDataEx(sceneId,selfId,MD_GONGLIDAN_DATA,0) --重置功力丹使用次数	
	SetMissionDataEx(sceneId,selfId,MD_SHENGSILEITAI,0)--杀星次数重置
	SetMissionDataEx(sceneId,selfId,MD_DANRENFB_GETTIME,10)--五行法帖重置
	SetMissionDataEx(sceneId,selfId,MD_DANRENFB_ITEMTIME,0)--今日使用的五行法帖数据
	
	SetMissionDataEx(sceneId,selfId,MD_ZHENLING_DAY,0)--清空每日修武数据
	SetMissionDataEx(sceneId,selfId,MD_TAOHUADAO_JIAORENYI,0)--清空每日鲛人衣数量
	SetMissionFlag(sceneId,selfId,MF_IS_USEDJIAORENYI,0)
	SetMissionData(sceneId,selfId,MD_PayRewardButtonState,0)
	SetMissionData(sceneId,selfId,MD_PayRewardPrzie,0)
	SetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM,0)
end
--新的一周
function x900016_LuaFnNewWeek(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_WEEK,0)
	SetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_1,0)
	SetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_2,0)
	CallScriptFunction(980000, "RestartSJTXData_Week", sceneId, selfId) --重置试剑天下周数据
	CallScriptFunction(999995, "ResetMonth", sceneId, selfId) --重置VIP数据
	SetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_DATA,0)--重置周活跃数据
	SetMissionDataEx(sceneId,selfId,MD_QINGYIZHI_WEEK,0)----重置情义值数据
end
--**********************************
--醒目提示
--**********************************
function x900016_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end



