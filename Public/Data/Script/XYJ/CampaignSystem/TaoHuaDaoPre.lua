--ÌÒ»¨µºÔ¤ÈÈ-ÌÒ»¨³õÓö
--2019-10-31 20:48:19 åÐÒ£×Ó
x893244_g_ScriptId = 893244
x893244_g_StartTime = 20210101 --»î¶¯¿ªÊ¼Ê±¼ä
x893244_g_EndTime = 20211231 --»î¶¯½áÊøÊ±¼ä
x893244_g_PrizeTab = {
    [1] = { count = 1,  id = 38000572, cnt = 5 },
    [2] = { count = 3,  id = 20502008, cnt = 5 },
    [3] = { count = 6,  id = 38002049, cnt = 20 },
    [4] = { count = 10, id = 38000949, cnt = 5 },
    [5] = { count = 14, id = 10102610, cnt = 1 },
}
--**********************************
--´ò¿ª»î¶¯Ò³Ãæ
--**********************************
function x893244_Open(sceneId,selfId)
	local nServerTime = LuaFnDayTime2DateTime(sceneId,selfId,GetDayTime(sceneId))
	if nServerTime < x893244_g_StartTime or nServerTime > x893244_g_EndTime then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_28}");
		return
	end
	--
	if GetLevel(sceneId,selfId) < 30 then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_27}");
		return
	end
	local nTime = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_TIME);
	local nDay = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_DAY);
    BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nTime)
		UICommand_AddInt( sceneId,nDay)
		local nPrize = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_PRIZE);
		local nPrizeState = MathCilCompute_1_In(nPrize)
		for i = 1,6 do
			UICommand_AddInt( sceneId,nPrizeState[i])
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  89324402)
end
--**********************************
--Ç©µ½
--**********************************
function x893244_Sign(sceneId,selfId)
	local nServerTime = LuaFnDayTime2DateTime(sceneId,selfId,GetDayTime(sceneId))
	if nServerTime < x893244_g_StartTime or nServerTime > x893244_g_EndTime then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_28}");
		return
	end
	--
	if GetLevel(sceneId,selfId) < 30 then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_27}");
		return
	end
	local nTime = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_TIME);
	if nTime == nServerTime then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_06}");
		return
	end
	--
	
    local nDay = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_DAY);
	nDay = nDay + 1
	nTime = nServerTime
	SetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_TIME,nTime)
	SetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_DAY,nDay)
	
	x893244_NotifyTip(sceneId,selfId,format("Các hÕ ðã thåm höi thành công, t±ng cµng thåm höi %s ngày.",nDay));
    BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nTime)
		UICommand_AddInt( sceneId,nDay)
		local nPrize = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_PRIZE);
		local nPrizeState = MathCilCompute_1_In(nPrize)
		for i = 1,6 do
			UICommand_AddInt( sceneId,nPrizeState[i])
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  89324403)
end
--**********************************
--Áì½±
--**********************************
function x893244_Award(sceneId,selfId,nIndex)
	local nServerTime = LuaFnDayTime2DateTime(sceneId,selfId,GetDayTime(sceneId))
	if nServerTime < x893244_g_StartTime or nServerTime > x893244_g_EndTime then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_28}");
		return
	end
	--
	if GetLevel(sceneId,selfId) < 30 then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_27}");
		return
	end
	if nIndex < 1 or nIndex > 6 then
		return
	end
	local nDay = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_DAY);
	local nNeedDay = 0--x893244_g_PrizeTab[nIndex].count
	if nIndex ~= 6 then
		nNeedDay = x893244_g_PrizeTab[nIndex].count
	else
		nNeedDay = 15
	end
	if nDay < nNeedDay then
		x893244_NotifyTip(sceneId,selfId,format("T±ng cµng s¯ ngày thåm höi chßa t¾i %s ngày, không th¬ lînh ph¥n thß·ng.",nNeedDay));
		return
	end
	local nPrize = GetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_PRIZE);
	local nPrizeState = MathCilCompute_1_In(nPrize)
	if nIndex == 6 then
		if nPrizeState[nIndex] == 1 then
			x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_12}");
			return
		end
	else
		if nPrizeState[nIndex] == 1 then
			x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_19}");
			return
		end
	end
	
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_20}");
		return
	end
	if LuaFnGetMaterialBagSpace(sceneId,selfId) < 1 then
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_21}");
		return
	end
	nPrizeState[nIndex] = 1;
	SetMissionDataEx(sceneId,selfId,MD_TAOHUADAOPRE_PRIZE,MathCilCompute_1_Out(nPrizeState));
	if nIndex ~= 6 then
		local nItemID = x893244_g_PrizeTab[nIndex].id
		local nItemNum = x893244_g_PrizeTab[nIndex].cnt
		for i = 1,nItemNum do
			local nPos = TryRecieveItem(sceneId,selfId,nItemID,1)
			LuaFnItemBind(sceneId,selfId,nPos)
		end
		x893244_NotifyTip(sceneId,selfId,format("Chúc m×ng bÕn ðÕt ðßþc %s cái %s.",nItemNum,GetItemName(sceneId,nItemID)));
	else
		local nPos = TryRecieveItem(sceneId,selfId,38004012,1)
		LuaFnItemBind(sceneId,selfId,nPos)
		x893244_NotifyTip(sceneId,selfId,"#{MPYR_190902_14}");
	end
	--
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,x893244_g_StartTime)
		UICommand_AddInt( sceneId,nDay)
		for i = 1,6 do
			UICommand_AddInt( sceneId,nPrizeState[i])
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  89324403)
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x893244_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end