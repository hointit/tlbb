--Á¼³½´ãÉÌµê
--2019-9-20 14:09:03 åÐÒ£×Ó
--**********************************
x990028_g_ScriptId = 990028
x990028_g_Token_Shop_YBItemList = {
[1] = {20310167, 2, 60, 2, 0, 8.6, 1}, 
[2] = {20310175, 1, 85, 5, 0, 8.5, 1}, 
[3] = {38001595, 2, 170, 17, 0, 8.5, 1}, 
[4] = {20700062, 20, 140, 40, 0, 7.0, 1},
}; -- id num cost idx canbuy
x990028_g_Token_Shop_DBItemList = {
[1] = {50313004, 1, 85, 2, 0}, 
[2] = {38000571, 1, 40, 4, 0}, 
[3] = {20700062, 1, 2, 11, 0}, 
[4] = {38000953, 1, 20, 18, 0},
};
x990028_g_MDIndex = {
[4] = 1,
[3] = 2,
[2] = 3,
[1] = 4,
}
x990028_g_MDIndex_YB = {
[4] = 5,
[3] = 6,
[2] = 7,
[1] = 8,
}
--============================================
--´ò¿ªÁ¼³½´ãÉÌµê
--============================================
function x990028_OpenWindowRequest(sceneId,selfId)
--	x990028_LCCOperation(sceneId,selfId,0,100)
	local nLLC = GetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI);
	local nTodayRefreshNum = GetMissionDataEx(sceneId,selfId,MD_TOKEN_REFRESHNUM);
	local nMibaoState = GetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE);
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nTodayRefreshNum) --ReFreshNum
		UICommand_AddInt( sceneId,nLLC) --Á¼³½´ã
		UICommand_AddInt( sceneId,nMibaoState) --is have buy
		--
		UICommand_AddInt( sceneId,0) --Showtips
		--
		UICommand_AddInt( sceneId,1) --DescChange
		UICommand_AddString(sceneId,"")
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 89292101)
	
end
--============================================
--Çå¿ÕÁ¼³½´ãÉÌµê
--============================================
function x990028_OnRefreshShopItem(sceneId,selfId)
	local nTodayRefreshNum = GetMissionDataEx(sceneId,selfId,MD_TOKEN_REFRESHNUM);
	if nTodayRefreshNum >= 200 then
		x990028_Msg( sceneId, selfId, "#{SJSD_180817_47}" )
		return
	end
	local nLLC = GetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI);
	if nLLC < 2 then
		x990028_Msg( sceneId, selfId, "#{SJSD_180817_48}" )
		return
	end
	nTodayRefreshNum = nTodayRefreshNum + 1
	local nMibaoState = GetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE);
	SetMissionDataEx(sceneId,selfId,MD_TOKEN_REFRESHNUM,nTodayRefreshNum);
	SetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI,nLLC - 2);
	SetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE,0);
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nTodayRefreshNum) --ReFreshNum
		UICommand_AddInt( sceneId,nLLC) --Á¼³½´ã
		UICommand_AddInt( sceneId,nMibaoState) --is have buy
		--
		UICommand_AddInt( sceneId,1) --Showtips
		--
		UICommand_AddInt( sceneId,1) --DescChange
		UICommand_AddString(sceneId,"")
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 89292106)
end
--============================================
--Ë¢ÐÂÁ¼³½´ãÉÌµê
--============================================
function x990028_RefreshShopItem(sceneId,selfId)
	local nTodayRefreshNum = GetMissionDataEx(sceneId,selfId,MD_TOKEN_REFRESHNUM);
	local nLLC = GetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI);
	local nMibaoState = GetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE);
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nTodayRefreshNum) --ReFreshNum
		UICommand_AddInt( sceneId,nLLC) --Á¼³½´ã
		UICommand_AddInt( sceneId,nMibaoState) --is have buy
		--
		UICommand_AddInt( sceneId,1) --Showtips
		--
		UICommand_AddInt( sceneId,1) --DescChange
		UICommand_AddString(sceneId,"")
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 89292106)
end
--============================================
--¹ºÂòÉÌÆ·
--============================================
function x990028_OnCommonShopBuy(sceneId,selfId,nType,nIndex,nParamA,nParamB)
	if nType == nil or nIndex == nil or nParamA == nil or nParamB == nil then
		return
	end
--	x990028_Msg( sceneId, selfId, "nType "..nType.." nIndex "..nIndex.." nParamA "..nParamA.." nParamB "..nParamB )
	--Á¼³½´ãÉÌµê
	if nType == 1 then
		if x990028_g_Token_Shop_DBItemList[nIndex] ~= nil then
			if nParamB ~= x990028_g_Token_Shop_DBItemList[nIndex][1] then
				x990028_Msg( sceneId, selfId, "#{SJSD_180817_34}" )
				return
			end
			local nLLC = GetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI)
			if nLLC < x990028_g_Token_Shop_DBItemList[nIndex][3] then
				x990028_Msg( sceneId, selfId, "BÕn có ðßþc lß½ng th¥n tøy s¯ lßþng thiªu"..x990028_g_Token_Shop_DBItemList[nIndex][3].."Không th¬ hoàn thành mua." )
				return
			end
			BeginAddItem(sceneId)
			AddItem( sceneId,nParamB,x990028_g_Token_Shop_DBItemList[nIndex][2])
			if EndAddItem(sceneId,selfId) <= 0 then
				x990028_Msg(sceneId,selfId,"Túi ð° cüa bÕn ch² tr¯ng thiªu, không th¬ mua.")
				return
			end
			--¹ºÂò×´Ì¬Ð£Ñé
			local nPrize_1 = GetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE);
			local nData_Group_1 = MathCilCompute_1_In(nPrize_1);
			if nData_Group_1[x990028_g_MDIndex[nIndex]] == 1 then
				x990028_Msg(sceneId,selfId,"#{SJSD_180817_35}")
				return
			end
			nData_Group_1[x990028_g_MDIndex[nIndex]] = 1
			nLLC = nLLC - x990028_g_Token_Shop_DBItemList[nIndex][3]
			x990028_Msg(sceneId,selfId,"BÕn tÕi m¸ch trân phß¶ng tiêu hao"..x990028_g_Token_Shop_DBItemList[nIndex][3].."Cái mua lß½ng th¥n tøy"..x990028_g_Token_Shop_DBItemList[nIndex][2].."cái"..GetItemName(sceneId,nParamB)..".");
			SetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI,nLLC);
			local nOutData = MathCilCompute_1_Out(nData_Group_1)
			SetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE,nOutData);
			--¸øÍæ¼ÒÎïÆ·
			AddItemListToHuman(sceneId,selfId)
		end
	else
		--Ôª±¦¸ó
		if x990028_g_Token_Shop_YBItemList[nIndex] ~= nil then
			if nParamB ~= x990028_g_Token_Shop_YBItemList[nIndex][1] then
				x990028_Msg( sceneId, selfId, "#{SJSD_180817_34}" )
				return
			end
			local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
			if nYuanBao < x990028_g_Token_Shop_YBItemList[nIndex][3] then
				x990028_Msg( sceneId, selfId, "BÕn có ðßþc kim nguyên bäo s¯ lßþng thiªu"..x990028_g_Token_Shop_YBItemList[nIndex][3].."Không th¬ hoàn thành mua." )
				return
			end
			BeginAddItem(sceneId)
			AddItem( sceneId,nParamB,x990028_g_Token_Shop_YBItemList[nIndex][2])
			if EndAddItem(sceneId,selfId) <= 0 then
				x990028_Msg(sceneId,selfId,"Túi ð° cüa bÕn ch² tr¯ng thiªu, không th¬ mua.")
				return
			end
			--¹ºÂò×´Ì¬Ð£Ñé
			local nPrize_1 = GetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE);
			local nData_Group_1 = MathCilCompute_1_In(nPrize_1);
			if nData_Group_1[x990028_g_MDIndex_YB[nIndex]] == 1 then
				x990028_Msg(sceneId,selfId,"#{SJSD_180817_35}")
				return
			end
			nData_Group_1[x990028_g_MDIndex_YB[nIndex]] = 1
			LuaFnCostYuanBao(sceneId,selfId,x990028_g_Token_Shop_YBItemList[nIndex][3])--¿Û³ýÔª±¦
			x990028_Msg(sceneId,selfId,"BÕn tÕi m¸ch trân phß¶ng tiêu hao"..x990028_g_Token_Shop_YBItemList[nIndex][3].."Cái kim nguyên bäo mua"..x990028_g_Token_Shop_YBItemList[nIndex][2].."cái"..GetItemName(sceneId,nParamB)..".");
			local nOutData = MathCilCompute_1_Out(nData_Group_1)
			SetMissionDataEx(sceneId,selfId,MD_TOKEN_ITEM_STATE,nOutData);
			--¸øÍæ¼ÒÎïÆ·
			AddItemListToHuman(sceneId,selfId)
		end
	end
	x990028_RefreshShopItem(sceneId,selfId)
end
--============================================
--Á¼³½´ã²Ù×÷
--============================================
function x990028_LCCOperation(sceneId,selfId,nType,nValue)
	local nLLC = GetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI)
	if nType == 0 then
		if nLLC + nValue > 99999999 then
			x990028_Msg( sceneId, selfId, "#{SJSD_180817_1}" )
			return
		end
		nLLC = nLLC + nValue
		SetMissionDataEx(sceneId,selfId,MD_LIANGCHENCUI,nLLC);
		x990028_Msg( sceneId, selfId, "Chúc m×ng bÕn ðÕt ðßþc"..nValue.."Cái lß½ng th¥n tøy, có th¬ dùng ð¬ tÕi chü giao di®n phía trên vàng ng÷c m¸ch bäo các nµi tìm ð¡c quý hiªm bäo v§t." );
	end
end
--============================================
--ÆÁÄ»ÖÐ¼äÌáÊ¾
--============================================
function x990028_Msg( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end