--修武之约
--2019-11-14 09:46:22 逍遥子
x790029_g_ScriptId = 790029
x790029_g_PuTiXinJing = 38002899
--**********************************
--刷新界面
--**********************************
function x790029_RefreshZhanLin(sceneId,selfId)
	local nDayPoint = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_DAY)
	local nMonPoint = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_MONTH)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,2);
		UICommand_AddInt(sceneId,nDayPoint)
		UICommand_AddInt(sceneId,nMonPoint)
		UICommand_AddInt(sceneId,GetMissionFlag(sceneId,selfId,MF_STUDY_PUTIXINGJIN))
		UICommand_AddInt(sceneId,LuaFnGetServerTimeEx())
		UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_ZHANLING_LEFTPRIZE))
		UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_ZHANLING_RIGHTPRIZE))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 79002901)
end
--**********************************
--打开界面
--**********************************
function x790029_AskOpenZhanLin(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 30 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_03}" )
		return
	end
--	SetMissionDataEx(sceneId,selfId,MD_ZHANLING_LEFTPRIZE,0)
--	SetMissionDataEx(sceneId,selfId,MD_ZHANLING_RIGHTPRIZE,0)
	
	local nDayPoint = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_DAY)
	local nMonPoint = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_MONTH)

	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,1);
		UICommand_AddInt(sceneId,nDayPoint)
		UICommand_AddInt(sceneId,nMonPoint)
		UICommand_AddInt(sceneId,GetMissionFlag(sceneId,selfId,MF_STUDY_PUTIXINGJIN))
		UICommand_AddInt(sceneId,LuaFnGetServerTimeEx())
		UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_ZHANLING_LEFTPRIZE))
		UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_ZHANLING_RIGHTPRIZE))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 79002901)
end
--**********************************
--奖励获取
--**********************************
function x790029_AskGetReward(sceneId,selfId,nIndex,nType)
	if nIndex == nil or nIndex < 1 or nIndex > 7 then
		return
	end
	nType = nType + 1;
	if nType ~= 1 and nType ~= 2 then
		return
	end
	local nXWDataMonth = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_MONTH)
	local nNeedXiuwei,
	nItem_1,num_1,
	nItem_2,num_2,
	nItem_3,num_3,
	nItem_4,num_4 = LuaFnGetZhanLingInfo(sceneId,floor(LuaFnGetServerTimeEx()/100),nIndex,nType);
	
	if nNeedXiuwei == -1 then
		x790029_NotifyTip( sceneId, selfId, StringTable_GetData(335))
		return
	end
	if nXWDataMonth < nNeedXiuwei then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_48}" )
		return
	end
	--类型
	local nPrizeGet = 0
	if nType == 1 then
		nPrizeGet = GetMissionDataEx(sceneId,selfId,MD_ZHANLING_LEFTPRIZE)
	elseif nType == 2 then
		if GetMissionFlag(sceneId,selfId,MF_STUDY_PUTIXINGJIN) ~= 1 then
			x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_49}" )
			return
		end
		nPrizeGet = GetMissionDataEx(sceneId,selfId,MD_ZHANLING_RIGHTPRIZE)
	end
	local nPrizeGetData = MathCilCompute_1_In(nPrizeGet)
	if nPrizeGetData[nIndex] == 1 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_25}" )
		return
	end
	--发奖
	local nPrizeData = {nItem_1,nItem_2,nItem_3,nItem_4}
	local nPrizeDataNum = {num_1,num_2,num_3,num_4}
	BeginAddItem(sceneId)
	for i = 1,4 do
		if nPrizeData[i] > 0 then
			AddItem( sceneId,nPrizeData[i], nPrizeDataNum[i] )
		end
	end
	if EndAddItem(sceneId,selfId) <= 0 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_96}" )
		return
	end
	--数据存档
	nPrizeGetData[nIndex] = 1
	nPrizeGet = MathCilCompute_1_Out(nPrizeGetData)
	if nType == 1 then
		SetMissionDataEx(sceneId,selfId,MD_ZHANLING_LEFTPRIZE,nPrizeGet)
	elseif nType == 2 then
		SetMissionDataEx(sceneId,selfId,MD_ZHANLING_RIGHTPRIZE,nPrizeGet)
	end
	--发放物品
	AddItemListToHuman(sceneId,selfId)
	--称号特写
	if nIndex == 1 and nType == 2 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_90}" )
		LuaFnAwardTitleEx(sceneId, selfId,1608,-1)
		LuaFnSetCurTitleEx(sceneId,selfId,1608)
	end
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x790029_NotifyTip( sceneId, selfId, "#{JNHD_190813_07}" )
	for i = 1,4 do
		if nPrizeData[i] > 0 then
			x790029_NotifyTip( sceneId, selfId, format("B課 疸 鹫t 疬㧟 %s c醝 %s. ",nPrizeDataNum[i],GetItemName(sceneId,nPrizeData[i])) )
		end
	end
	x790029_RefreshZhanLin(sceneId,selfId)
end
--**********************************
--人民币奖励请求
--**********************************
function x790029_AskActRMBReward(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 30 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_43}" )
		return
	end
	if GetMissionFlag(sceneId,selfId,MF_STUDY_PUTIXINGJIN) == 1 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_72}" )
		return
	end
	--检测菩提心经
	local nHave = LuaFnMtl_GetCostNum(sceneId,selfId,x790029_g_PuTiXinJing)
	if nHave < 1 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_45}" )
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,x790029_g_PuTiXinJing,1,1)
		return
	end
	--TLZL_190802_46
	--扣除菩提心经
	local nDel = LuaFnDelAvailableItem(sceneId,selfId,x790029_g_PuTiXinJing,1);
	if nDel ~= 1 then
		x790029_NotifyTip( sceneId, selfId, "#{TLZL_190802_46}" )
		return
	end
	SetMissionFlag(sceneId,selfId,MF_STUDY_PUTIXINGJIN,1)
	--界面刷新
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x790029_RefreshZhanLin(sceneId,selfId)
end
--**********************************
--醒目提示
--**********************************
function x790029_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end