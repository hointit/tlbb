--**********************************
-- ÕæÔªÏµÍ³
-- åÐÒ£×Ó FOR XYJ
-- QQ 857904341
--**********************************
--2019032801 ´ò¿ªÕæÔª½çÃæ arg1 sex
--88990001   ÕæÔªÄýÁ·½çÃæ´ò¿ª arg0 npcid 1 exp 2 chip
--2019040101 PNEUMA_EXPCHIP_CHANGED arg0 exp 1 chip
--2019040102 ÕæÔªÄýÁ·±³°üÐÅÏ¢¸üÐÂ
--2019040103 PNEUMA_QUICKONCENY_BACK ·þÎñÆ÷»Ø°ü arg0 0[error msg] 
--2019040104 NINGLAINALL_CUIJIECONFIRM_CANCEL Í£Ö¹×Ô¶¯ÄýÁ·
--2019040105 NINGLAINALL_CUIJIECONFIRM_OK ¿ªÊ¼×Ô¶¯ÄýÁ·
--2019040106 ×Ô¶¯ÄýÁ·¡¾ÌØÊâ¡¿·´À¡ÐÅÏ¢
--2019040107 ÕæÔª±³°üÐÅÏ¢¸üÐÂ

--2019040301 ZYNL_KJNLConfig
--2019040302 OPEN_ONE_PARAM_WINDOW

--2019040401 ZHENYUAN_SET_MOUSEENTER
--2019040402 ZHENYUAN_SET_MOUSELEAVE
--½Å±¾ºÅ
x990020_g_ScriptId = 990020
x990020_g_QuikNiangLian_JC={--´ÎÊý
250,500,2500,5000
}
x990020_g_ZhenYuanActivation_JiaoZi={
10,
15,
20,
25,
30,
35,
40,
45,
50,
56,
61,
66,
0,
}
x990020_g_Equip_Point = {7,6,11,14,12,13,16,5,3,4,1,15}
x990020_g_Convert_CostTable = {
	[1] = 10,
	[2] = 20,
	[3] = 50,
	[4] = 100,
	[5] = 200,
	[6]	= 200,--ÊýÖµ´ý¶¨
}
x990020_g_CYZJF = {38001177,38001178}
-----------------------------------------------------------------------
x990020_g_Table_Type= {
[1]={9,8,9,8},					-------------------------									
[2]={24,16,20,28,25,17,21,29,24,16,20,28,25,17,21,29},--------------
[3]={12,12},		-----------------												
[4]={0,14,14},			------------------												
[5]={0,0},															
[6]={0,0},																
[7]={0,0},										
[8]={0,0},																
[9]={0,0},															
[10]={0,0},																
[11]={11,10,11,10},		--------------											
[12]={0,0},		--------------													
[13]={1,2,5,3,4,6,1,2,5,3,4,6},		--------------			
[14]={13,13},				--------------										
[15]={0,0},														
[16]={0,0},															
[17]={0,0},															
[18]={0,0},											
[19]={0,0},
[20]={0,0},
[21]={0,0},														
[22]={0,0,0,0,0,0,0,26,27,0,0,0,0,0,0,0,26,27},---------
[23]={0,0,0,0,0,0,0,18,19,0,0,0,0,0,0,0,18,19},----------
[24]={0,0,0,0,0,0,0,22,23,0,0,0,0,0,0,0,22,23},-------
[25]={0,0,0,0,0,0,0,30,31,0,0,0,0,0,0,0,30,31},--------
}

x990020_g_Table_Grade_Point ={
[3]={37,37,37,37,20,2066,0,364,364,363,363,406,135,3,0,20,33,33,60,20,33,33,60,20,33,33,60,20,33,33,60},
[4]={76,76,76,76,41,4180,0,738,738,734,734,821,273,5,0,25,60,60,120,25,60,60,120,25,60,60,120,25,60,60,120},
[5]={138,138,137,137,74,7548,0,1332,1332,1326,1326,1483,494,7,0,30,120,120,170,30,120,120,170,30,120,120,170,30,120,120,170},
[6]={207,207,206,206,112,11314,0,1997,1997,1988,1988,2223,741,11,0,35,170,170,230,35,170,170,230,35,170,170,230,35,170,170,230},
[7]={270,270,267,267,145,14706,0,2596,2596,2584,2584,2889,963,18,0,40,230,230,290,40,230,230,290,40,230,230,290,40,230,230,290},
[8]={332,332,329,329,179,18113,0,3198,3198,3183,3183,3559,1186,25,0,45,290,290,350,45,290,290,350,45,290,290,350,45,290,290,350},
[9]={345,345,342,342,186,18780,0,3315,3315,3300,3300,3690,1230,27,0,50,350,350,410,50,350,350,410,50,350,350,410,50,350,350,410},
}

-----------------------------------------------------------------------
--**********************************
-- ºËÐÄÖÐ×ª
--**********************************
function x990020_ZhenYuan(sceneId,selfId,A, B, C, D, E, F)
	if A == 1 then
		x990020_ApplyNiangLian(sceneId,selfId)
		return
	end
	if A == 2 then
		x990020_CuiJieZhenYuan(sceneId,selfId,B)
		return
	end
	if A == 3 then
		x990020_CuiJieZhenYuan_All(sceneId,selfId)
		return
	end
	if A == 4 then --×Ô¶¯·Ö½â
		x990020_ApplyNiangLian_Auto(sceneId,selfId,B)
		return
	end
	if A == 5 then --×Ô¶¯·Ö½â[Client]
		x990020_SmeltAllItem_WithCuijie(sceneId,selfId,B)
		return
	end
	if A == 6 then --¿ì½ÝÒ»¼üÄýÔª
		x990020_QuickNingYuan(sceneId,selfId,B)
		return
	end
	if A == 7 then --ZhenYuan_UpgradeClicked
		x990020_ZhenYuan_UpgradeClicked(sceneId,selfId,B)
		return
	end
	if A == 8 then --PickPneumaUpToBag
		x990020_PickPneumaUpToBag(sceneId,selfId,B)
		return
	end
	if A == 9 then --ÕæÔª¼¤»î
		x990020_ActivePneuma(sceneId,selfId,B)
		return
	end
	if A == 10 then --·ÅÈëÕæÔª
		x990020_GetZhenYuan_Equip(sceneId,selfId,B,C)
		return
	end
	if A == 11 then --´â½âÕæÔª
		x990020_CuiJieZhenYuan_Packet(sceneId,selfId,B)
		return
	end
	if A == 12 then --ÕæÔª·ÅÈë±³°ü
		x990020_GetZhenYuan_Equip_Out(sceneId,selfId,B)
		return
	end
	if A == 13 then --ÕæÔª±³°üÕûÀí
		x990020_TidyBagPneuma(sceneId,selfId)
		return
	end
	if A == 14 then --ÕæÔª×ª»»½çÃæ
		x990020_ZhenYuanConvert(sceneId,selfId,B,C)
		return
	end
	if A == 15 then --³ÈÔªÖý½ð
		x990020_OnZhenYuanGoldConfirm(sceneId,selfId,B)
		return
	end
	if A == 16 then --ÕæÔª½çÃæË¢ÐÂ
		x990020_RefreshZhenYuanItem(sceneId,selfId)
		return
	end
	if A == 1000 then --´ò¿ªÕæÔªÖ÷½çÃæ
		x990020_OpenPneumaLayout(sceneId,selfId)
		return
	end
end
--**********************************
-- ÕæÔª¾ÛÔª
-- add 2019-7-3 17:34:17 XYZ
--**********************************
function x990020_ActivationBtnClk(sceneId,selfId)

	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--if LuaFnGetAccoutVipLevel(sceneId,selfId) < 4 then
	if nVipLevel < 4 then
		x990020_NotifyTip( sceneId, selfId,"#{ZYXT_120528_64}")
		return
	end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < 480 then
		x990020_NotifyTip( sceneId, selfId,"#{ZYXT_120528_67}")
		return
	end
	local nCount_Today = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JUYUAN_VIP)
	if nCount_Today <= 0 then
		x990020_NotifyTip( sceneId, selfId,"#{ZYXT_120528_64}")
		return
	end
	local nowJingJie = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE)
	if nowJingJie >= 4 then --ÒÑ¾­ÊÇËÄ¼«¹éÕæ¾³ÁË
		x990020_NotifyTip( sceneId, selfId,"#{ZYXT_120528_65}")
		return
	end
	nCount_Today = nCount_Today - 1
	LuaFnCostYuanBao(sceneId,selfId,480) --ÏûºÄÔª±¦
	SetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE,4)
	SetMissionDataEx(sceneId,selfId,MD_PNEUMA_JUYUAN_VIP,nCount_Today)
	x990020_NotifyTip( sceneId, selfId,"Chúc m×ng các hÕ, thông qua tø nguyên ðem Chân Nguyên cänh gi¾i biªn thành tÑ cñc quy chân cänh, các hÕ hôm nay còn có th¬ sØ døng "..tostring(nCount_Today).." #Hl¥n tø nguyên.")
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, selfId) --ÕâÀïÏÈ¶¥×Å°É£¬¹þ¹þ
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))--g_exp nguyên tinh
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI))--g_chip ÕæÔª¾«´â
		--//mission flag pass
		UICommand_AddInt( sceneId, 0)--ËÄ¼«¹éÕæ¾³
		UICommand_AddInt( sceneId, 0)--ÎåÆø³¯Ôª¾³
		
		UICommand_AddInt( sceneId, 1)
		UICommand_AddInt( sceneId, 1)
		UICommand_AddInt( sceneId, 1)
		UICommand_AddInt( sceneId, 0)
		
		UICommand_AddString(sceneId,x990020_GetZhenYuanNingLianPacket_Client(sceneId,selfId))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 88990001)
end
--**********************************
-- »ñÈ¡ÕæÔªÆÀ·Ö
-- 20190504 new add
--**********************************
function x990020_GetPneumaGrade(sceneId,selfId)
	local nPneumaGrade_Table = {
	{1,2,3,4,5,6,7,8,9},
	{1,2,3,4,5,6,7,8,9},
	{1,2,3,4,5,6,7,8,9},
	{1,2,3,4,5,6,7,8,9},
	{1,2,3,4,5,6,7,8,9},
	{1,2,3,4,5,6,7,8,9},--½ðÉ«ÕæÔª
	}
	local nGrade = 0
	local PneumaData = x990020_GetZhenYuanEquipData(sceneId,selfId)
	for i = 1,12 do
		if PneumaData[i] ~= nil and PneumaData[i] ~= 0 then
			local nZhenYuanLevel = LuaFnGetPneumaProperty(PneumaData[i],4)
			local quality = LuaFnGetPneumaProperty( PneumaData[i], 2 )
			if nPneumaGrade_Table[quality][nZhenYuanLevel] ~= nil then
				nGrade = nGrade + nPneumaGrade_Table[quality][nZhenYuanLevel]
			end
		end
	end
	
	return nGrade
end
--**********************************
-- ³ÈÔªÖý½ð
--**********************************
function x990020_OnZhenYuanGoldConfirm(sceneId,selfId,nSelectIndex)
	if nSelectIndex < 1 or nSelectIndex > 24 then
		return
	end
	local PneumaData = x990020_GetZhenYuanPacket(sceneId,selfId)
	local addtype 	= LuaFnGetPneumaProperty( PneumaData[nSelectIndex], 3 )
	local quality   = LuaFnGetPneumaProperty( PneumaData[nSelectIndex], 2 )
		
	if PneumaData[nSelectIndex] == 0 or addtype == -1 then
		x990020_NotifyTip( sceneId, selfId, "#{CYZJ_150212_16}" )
		return
	end
	local quality   = LuaFnGetPneumaProperty( PneumaData[nSelectIndex], 2 )
	if quality ~= nil and quality ~= 5 then
		x990020_NotifyTip( sceneId, selfId,"#{CYZJ_150212_17}" )
		return
	end	
	local item_num1 = LuaFnGetAvailableItemCount(sceneId, selfId, x990020_g_CYZJF[1])
	local item_num2 = LuaFnGetAvailableItemCount(sceneId, selfId, x990020_g_CYZJF[2])
	if (item_num1 + item_num2) < 1 then
		x990020_NotifyTip( sceneId, selfId,"#{CYZJ_150212_18}" )
		return
	end
	local TempPneumaData = LuaFnGetZhenYuanID(PneumaData[nSelectIndex])
	local GlobalData = TempPneumaData + 100000 --»ñÈ¡Ä¿±ê
	local global_nIndex = LuaFnGetZhenYuanID(GlobalData)
	PneumaData[nSelectIndex] = global_nIndex
	if LuaFnDelAvailableItem(sceneId,selfId,x990020_g_CYZJF[1],1) ~= 1 then
		LuaFnDelAvailableItem(sceneId,selfId,x990020_g_CYZJF[2],1)
	end
	x990020_SetZhenYuanPacket(sceneId,selfId,PneumaData)
	x990020_OpenZhenYuanGold(sceneId,selfId)
	x990020_NotifyTip( sceneId, selfId,"#{CYZJ_150212_20}" )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	local msg = "#{XYJ_SERVER_00004}".."#{_INFOUSR"..GetName(sceneId,selfId).."} #Hc¥m trong tay "..GetItemName(sceneId,38001177).." #HTrong Nµi Lñc dçn vào #H"..GetItemName(sceneId,TempPneumaData).." #Hkhiªn cho chú kim là "..GetItemName(sceneId,GlobalData).."#{XYJ_SERVER_00005}"
	AddGlobalCountNews( sceneId,msg)
end
--**********************************
-- ³ÈÔªÖý½ð½çÃæ
--**********************************
function x990020_OpenZhenYuanGold(sceneId,selfId)
	local item_num1 = LuaFnGetAvailableItemCount(sceneId, selfId, x990020_g_CYZJF[1])
	local item_num2 = LuaFnGetAvailableItemCount(sceneId, selfId, x990020_g_CYZJF[2])
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, item_num1 + item_num2) --³ÈÔªÖý½ð item num
		UICommand_AddInt( sceneId, 0)
		UICommand_AddString(sceneId,x990020_GetZhenYuanPacket_Client(sceneId,selfId))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 88995701)	
	return
end
--**********************************
-- ÕæÔªÉý¼¶
--**********************************
function x990020_ZhenYuan_UpgradeClicked(sceneId,selfId,nIndex)
	nIndex = nIndex + 1 --clientÐÞÕý
	if nIndex < 1 or nIndex > 12 then
		return
	end
	local PneumaData = x990020_GetZhenYuanEquipData(sceneId,selfId)
	if PneumaData[nIndex] == nil or PneumaData[nIndex] == 0 then
		x990020_NotifyTip( sceneId, selfId,  "#{ZYXT_120528_37}" )--µ±Ç°ÅÌÑÛÎ´×°±¸ÕæÔª£¬ÎÞ·¨½øÐÐÉý¼¶.
		return
	end
	local needExp = LuaFnGetPneumaProperty(PneumaData[nIndex],6)
	local nExp = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
	if needExp > nExp then
		x990020_NotifyTip( sceneId, selfId,  "Hi®n tÕi Chân Nguyên tång lên t¾i c¤p tiªp theo c¥n tiêu hao "..needExp.." nguyên tinh, s¯ lßþng nguyên tinh cüa ngß½i thiªu." )
		return
	end
	--¿ªÊ¼ÕæÔªÉý¼¶
	local nZhenYuanLevel = LuaFnGetPneumaProperty(PneumaData[nIndex],4)
	if nZhenYuanLevel >= 9 then --Âú¼¶ÁË
		x990020_NotifyTip( sceneId, selfId,  "#{ZYXT_120528_38}" )
		return
	end
	PneumaData[nIndex] = PneumaData[nIndex] + 1
	nExp = nExp - needExp
	SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,nExp)
	x990020_SetZhenYuanEquipData(sceneId,selfId,PneumaData)
--	
--	x990020_OpenPneumaLayout(sceneId,selfId)
	x990020_NotifyTip( sceneId, selfId,  GetItemName(sceneId,LuaFnGetPneumaProperty(PneumaData[nIndex],1)).." Thång c¤p thành công!" )
--	LuaFnRefreshEngine(sceneId,selfId)
	LuaFnRefreshHumanData(sceneId,selfId)
	x990020_RefreshZhenYuanItem(sceneId,selfId)
end
--**********************************
-- ÕæÔª×ª»»
--**********************************
function x990020_ZhenYuanConvert(sceneId,selfId,ConvertingItem,nConvertType)
	local nExp = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
	local PneumaData = x990020_GetZhenYuanPacket(sceneId,selfId)
	local quality = LuaFnGetPneumaProperty( PneumaData[ConvertingItem], 2 )
	local addtype = LuaFnGetPneumaProperty( PneumaData[ConvertingItem], 3 )
	local needExp = x990020_g_Convert_CostTable[quality]
	if needExp > nExp then
		if addtype < 50 then
			x990020_NotifyTip( sceneId, selfId,  "#{ZYZH_140618_20}" ) --HÄãÃ»ÓÐ×ã¹»µÄnguyên tinh£¬ÎÞ·¨½øÐÐ×ª»».
			return
		elseif addtype > 50 then
			x990020_NotifyTip( sceneId, selfId,  "#{ZYZH_140618_29}" ) --HÄãÃ»ÓÐ×ã¹»µÄnguyên tinh£¬ÎÞ·¨½øÐÐ×ª»».
			return
		end
	end	
	local TempPneumaData = LuaFnGetZhenYuanID(PneumaData[ConvertingItem])
	local GlobalData = Lua_GetConvertPneuma(TempPneumaData) --»ñÈ¡Ä¿±ê
	local global_nIndex = LuaFnGetZhenYuanID(GlobalData)
	PneumaData[ConvertingItem] = global_nIndex
	nExp = nExp - needExp
	SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,nExp)
	x990020_SetZhenYuanPacket(sceneId,selfId,PneumaData)
	x990020_OpenZhenYuanConvert(sceneId,selfId)
	x990020_NotifyTip( sceneId, selfId,  "Thành công sØ døng "..GetItemName(sceneId,TempPneumaData).." Chuy¬n ð±i thành "..GetItemName(sceneId,GlobalData))
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
--	x990020_NotifyTip( sceneId, selfId,"GlobalData "..GlobalData.." global_nIndex "..global_nIndex)
end
--**********************************
-- ´ò¿ªÕæÔª×ª»»½çÃæ
--**********************************
function x990020_OpenZhenYuanConvert(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))
		UICommand_AddString(sceneId,x990020_GetZhenYuanPacket_Client(sceneId,selfId))
--		UICommand_AddString(sceneId,x990020_GetZhenYuanEquipData_Client(sceneId,selfId))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 890893)
end
--**********************************
-- ÕæÔª±³°üÕûÀí
--**********************************
function x990020_TidyBagPneuma(sceneId,selfId)
	local ZhenYuanPacket = x990020_GetZhenYuanPacket(sceneId,selfId)	
	local NewZhenYuanPacket = {}
	local j = 1
	for i = 1,24 do
	    if ZhenYuanPacket[i] ~= 0 then
		    NewZhenYuanPacket[j] = ZhenYuanPacket[i]
			j = j + 1
		end
	end
	--²¹³änullµÄÊý¾Ý
	if j ~= 24 then
	    for i = j,24 do
			NewZhenYuanPacket[i] = 0
		end
	end
	--ÔÙ½øÐÐÒ»´ÎÕûÀíºóÐ£Ñé
	if ZhenYuanPacket == NewZhenYuanPacket then --·ÀÖ¹¶à´Î½øÐÐ´æ´¢
		return
	end
	x990020_SetZhenYuanPacket(sceneId,selfId,NewZhenYuanPacket)
	x990020_RefreshZhenYuanItem(sceneId,selfId)
end
--**********************************
-- Ë¢ÐÂÕæÔªÖ÷½çÃæÊý¾Ý
--**********************************
function x990020_RefreshZhenYuanItem(sceneId,selfId)
	local nPacketData = x990020_GetZhenYuanPacket_Client(sceneId,selfId)
	local nEquipData = x990020_GetZhenYuanEquipData_Client(sceneId,selfId)
	--x990020_NotifyTip( sceneId, selfId,  "nEquipData "..nEquipData )
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,nPacketData)
		UICommand_AddString(sceneId,nEquipData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019040107)
--	x990020_OpenPneumaLayout(sceneId,selfId)
end
--**********************************
-- »ñÈ¡ÕæÔªÊôÐÔ¼Ó³ÉFOR_SERVER
--**********************************
function x990020_GetPneumaData_Server(sceneId,selfId)
	--¡¾£...¡ÐÂ·þÎñÆ÷Îñ±ØÆÁ±ÎÏà¹Ø´úÂë£...¡¡¿
	--ÕæÔªÊý¾ÝÉ¾µµ 2019-11-1 07:08:50 åÐÒ£×Ó
--	if GetMissionFlag(sceneId,selfId,MF_PNEUMA_RESETDATA) == 0 then
--		SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,0)
--		SetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,0)
--		SetMissionFlag(sceneId,selfId,MF_PNEUMA_RESETDATA,1)
--	end
	--¡¾£...¡ÐÂ·þÎñÆ÷Îñ±ØÆÁ±ÎÏà¹Ø´úÂë£...¡¡¿
	local PN_A_maxhp,PN_A_maxmp,PN_A_attack_cold,PN_A_attack_fire,PN_A_attack_light,PN_A_attack_poison,PN_A_attack_p,PN_A_attack_m,PN_A_defence_p,PN_A_defence_m,PN_A_hit,PN_A_miss,PN_A_2attack,PN_A_str,PN_A_spr,PN_A_con,PN_A_int,PN_A_dex,PN_A_all,PN_A_attack_def,PN_A_resistother_cold,PN_A_resistother_fire,PN_A_resistother_light,PN_A_resistother_poison = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	local PneumaData_int = x990020_GetPneumaData(sceneId,selfId)
	--x990020_NotifyTip( sceneId, selfId, "#HPneuma::PN_A_attack_p "..PneumaData_int[9])
	--Êý¾ÝÐ£Ñé 2019-9-14 23:55:25
	for i = 1,19 do
		if PneumaData_int[i] == nil then
			PneumaData_int[i] = 0;
		end
	end
	PN_A_str = PneumaData_int[1]
	PN_A_spr = PneumaData_int[2]
	PN_A_con = PneumaData_int[3]
	PN_A_int = PneumaData_int[4]
	PN_A_dex = PneumaData_int[5]
	PN_A_maxhp = PneumaData_int[6]
	PN_A_maxmp = PneumaData_int[7]
	PN_A_attack_m = PneumaData_int[8]
	PN_A_attack_p = PneumaData_int[9]
	PN_A_defence_m = PneumaData_int[10]
	
	PN_A_defence_p=PneumaData_int[11]
	PN_A_hit=PneumaData_int[12]
	PN_A_miss=PneumaData_int[13]
	PN_A_2attack=PneumaData_int[14]
	PN_A_attack_def=PneumaData_int[15]
	PN_A_attack_cold=PneumaData_int[16]
	PN_A_attack_fire=PneumaData_int[17]
	PN_A_attack_light=PneumaData_int[18]
	PN_A_attack_poison=PneumaData_int[19]
	return PN_A_maxhp,PN_A_maxmp,PN_A_attack_cold,PN_A_attack_fire,PN_A_attack_light,PN_A_attack_poison,PN_A_attack_p,PN_A_attack_m,PN_A_defence_p,PN_A_defence_m,PN_A_hit,PN_A_miss,PN_A_2attack,PN_A_str,PN_A_spr,PN_A_con,PN_A_int,PN_A_dex,PN_A_all,PN_A_attack_def,PN_A_resistother_cold,PN_A_resistother_fire,PN_A_resistother_light,PN_A_resistother_poison
end
--**********************************
-- »ñÈ¡ÕæÔªÊôÐÔ¼Ó³É
--**********************************
function x990020_GetPneumaData(sceneId,selfId)
	local PneumaData_int = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	local PneumaData = x990020_GetZhenYuanEquipData(sceneId,selfId)
	local nType={}
	local nValue={}
	local EQ_A_all_com = 0 --ËùÓÐÊôÐÔ¹¥
	local EquipData = {}
	local Pneuma_Type={
		0,	--ÌåÁ¦
		0,	--ÑªÉÏÏÞ
		0,	--ÃüÖÐ
		0,	--ÉÁ±Ü
		0,	--ËùÓÐÊôÐÔ¹¥
		0,	--ËùÓÐÊôÐÔ
	}
	
	for i = 1,12 do
		if PneumaData[i] ~= 0 then
			local addtype = LuaFnGetPneumaProperty(PneumaData[i], 3 )
			local PneumaAddProperty = LuaFnGetPneumaProperty( PneumaData[i], 5 )
			if addtype < 50 then
				--ÕæÔª
				local EquipPoint = x990020_g_Equip_Point[i]
				local EQ_A_maxhp,EQ_A_maxmp,EQ_A_attack_cold,EQ_A_attack_fire,EQ_A_attack_light,EQ_A_attack_poison,EQ_A_attack_p,EQ_A_attack_m,EQ_A_defence_p,EQ_A_defence_m,EQ_A_hit,EQ_A_miss,EQ_A_2attack,EQ_A_str,EQ_A_spr,EQ_A_con,EQ_A_int,EQ_A_dex,EQ_A_all,equip_yuliu,EQ_A_resistother_cold,EQ_A_resistother_fire,EQ_A_resistother_light,EQ_A_resistother_poison = CallScriptFunction( 999991, "GetEuquipAttrForPneuma", sceneId,selfId,100+EquipPoint)
				EquipData[1] = EQ_A_str
				EquipData[2] = EQ_A_spr
				EquipData[3] = EQ_A_con
				EquipData[4] = EQ_A_int
				EquipData[5] = EQ_A_dex
				EquipData[6] = EQ_A_maxhp
				EquipData[7] = EQ_A_maxmp
				EquipData[8] = EQ_A_attack_m
				EquipData[9] = EQ_A_attack_p
				EquipData[10] = EQ_A_defence_m
				EquipData[11] = EQ_A_defence_p
				EquipData[12] = EQ_A_hit
				EquipData[13] = EQ_A_miss
				EquipData[14] = EQ_A_2attack
				EquipData[15] = equip_yuliu
				EquipData[16] = EQ_A_attack_cold
				EquipData[17] = EQ_A_attack_fire
				EquipData[18] = EQ_A_attack_light
				EquipData[19] = EQ_A_attack_poison
				----------------------------------------------------------------------------------------
				local Gem1,Gem2,Gem3,Gem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,100+EquipPoint)
				local Gem_ID ={Gem1,Gem2,Gem3,Gem4}	
				local Gem_Point = 0
						for a = 1,4 do
							if Gem_ID[a] ~= 0 and Gem_ID[a] ~= nil then				
								local	Grade_Gem = mod(floor (Gem_ID[a]/100000),100)
								local	Type_Gem = mod(floor(Gem_ID[a]/1000),100)
								local	Type_Gem_unit = mod(Gem_ID[a],100)
								local	Type_Gem_Plus = mod(floor(Gem_ID[a]/100),10)
								local   Total_Type = Type_Gem + Type_Gem_Plus
								local	Compare_Type = x990020_g_Table_Type[Total_Type][Type_Gem_unit]
								if  Total_Type == 22 or Total_Type== 23 or	Total_Type == 24 or Total_Type == 25 or Total_Type == 2 then
									if Total_Type ==22 and (Type_Gem_unit == 8 or Type_Gem_unit==9 or Type_Gem_unit ==17 or Type_Gem_unit==18) then
											Compare_Type = 18
									end
									if Total_Type ==23 and (Type_Gem_unit == 8 or Type_Gem_unit==9 or Type_Gem_unit ==17 or Type_Gem_unit==18) then
											Compare_Type = 16
									end
									if Total_Type ==24 and (Type_Gem_unit == 8 or Type_Gem_unit==9 or Type_Gem_unit ==17 or Type_Gem_unit==18) then
											Compare_Type = 17
									end
									if Total_Type ==25 and (Type_Gem_unit == 8 or Type_Gem_unit==9 or Type_Gem_unit ==17 or Type_Gem_unit==18) then
											Compare_Type = 19
									end			
									if Total_Type ==2 then
											if Type_Gem_unit ==1 or Type_Gem_unit==9 or Type_Gem_unit ==5 or Type_Gem_unit==13 then
												Compare_Type = 18
											elseif Type_Gem_unit ==2 or Type_Gem_unit==10 or Type_Gem_unit ==6 or Type_Gem_unit==14 then
												Compare_Type = 16
											elseif Type_Gem_unit ==3 or Type_Gem_unit==11 or Type_Gem_unit ==7 or Type_Gem_unit==15 then
												Compare_Type = 17
											elseif Type_Gem_unit ==4 or Type_Gem_unit==12 or Type_Gem_unit ==8 or Type_Gem_unit==16 then
												Compare_Type = 19
											else
											end											
									end									
								end
								
								if addtype == Compare_Type then
									Gem_Point = Gem_Point + x990020_g_Table_Grade_Point[Grade_Gem][x990020_g_Table_Type[Total_Type][Type_Gem_unit]]
								
								end
								
								
							end
							
						
						end
				-----------------------------------------------------------------------------------------
				local Total_Point = ceil(EquipData[addtype]*(PneumaAddProperty/100)+Gem_Point*(PneumaAddProperty/100))
				
				
				PneumaData_int[addtype] = PneumaData_int[addtype] + Total_Point
				--Ë¢ÐÂ¿Í»§¶ËÏÔÊ¾
				local nPneumaAddIndex = {85,86,87,88,89,90,91,92,93,94,95,96}
				LuaFnUpdateMissionDataToClient(sceneId, selfId,nPneumaAddIndex[i], Total_Point)
			else
				--»êÔª
				PneumaData_int[addtype - 50] = PneumaData_int[addtype - 50] + PneumaAddProperty
			end
		end
	end
	--/////////////////¶îÍâ¼Ó³É
	for TabIndex = 0,1 do
		local minlvl, minqua = LuaFnGetMinLvlQualityInLabel(PneumaData,TabIndex)
		--AddGlobalCountNews( sceneId, "#HPneuma::minlvl "..minlvl.."minqua "..minqua)
		if (minqua==5) then
			nType[1], nValue[1],nType[2], nValue[2],nType[3], nValue[3],nType[4], nValue[4],nType[5], nValue[5],nType[6], nValue[6],nType[7], nValue[7],nType[8], nValue[8],nType[9], nValue[9] = LuaFnGetPneumaSet( TabIndex,5)			
			local curIndex=1
				for i=1,9 do
					if(nType[i] ~= nil and nValue[i]~= nil and nType[i]>0 and nType[i]<7 and nValue[i]>0) then
						if(minlvl >= i) then
							--AddGlobalCountNews( sceneId, "#HPneuma::nValue i "..i.."nValue[i] "..nValue[i].." Success")
							Pneuma_Type[nType[i]] = Pneuma_Type[nType[i]] + nValue[i]
						end
						curIndex = curIndex +1
						if(curIndex>=6) then
							break
						end
					end
				end
		elseif(minqua==3 or minqua==4) then
			nType[1], nValue[1],nType[2], nValue[2],nType[3], nValue[3],nType[4], nValue[4],nType[5], nValue[5],nType[6], nValue[6],nType[7], nValue[7],nType[8], nValue[8],nType[9], nValue[9] = LuaFnGetPneumaSet( TabIndex,minqua)
			local curIndex=1
			for i=1,9 do
				if(nType[i] ~= nil and nValue[i]~= nil and nType[i]>0 and nType[i]<7 and nValue[i]>0) then
					if(minlvl >= i) then
						Pneuma_Type[nType[i]] = Pneuma_Type[nType[i]] + nValue[i]
					end
					curIndex = curIndex +1
					if(curIndex>=6) then
						break
					end
				end
			end	
		end
	end
	PneumaData_int[3] = PneumaData_int[3] + Pneuma_Type[1]
	PneumaData_int[6] = PneumaData_int[6] + Pneuma_Type[2]
	PneumaData_int[12] = PneumaData_int[12] + Pneuma_Type[3]
	PneumaData_int[13] = PneumaData_int[13] + Pneuma_Type[4]
	for i = 16,19 do
		PneumaData_int[i] = PneumaData_int[i] + Pneuma_Type[5]
	end
	for i = 1,5 do
		PneumaData_int[i] = PneumaData_int[i] + Pneuma_Type[6]
	end
	--/////////////////¶îÍâ¼Ó³É
	return PneumaData_int
end
--**********************************
-- ÕæÔªÊôÐÔ¼¤»î
--**********************************
function x990020_GetZhenYuan_Equip_Out(sceneId,selfId,SelectSloct)
	--SelectSloct 1 - 12
	SelectSloct = SelectSloct + 1
	local PneumaData = x990020_GetZhenYuanEquipData(sceneId,selfId)
	if PneumaData[SelectSloct] == nil or PneumaData[SelectSloct] == 0 then
		x990020_NotifyTip( sceneId, selfId, "V¸ trí l² dæ li®u phi pháp")
		return
	end
	local PneumaData_Packet = x990020_GetZhenYuanPacket(sceneId,selfId)
	local nullNum = 0
	for i = 1,24 do
		if PneumaData_Packet[i] == 0 then
			nullNum = nullNum + 1
		end
	end
	if nullNum <= 0 then
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_160}")--HÕæÔª±³°üÒÑÂú£¬ÎÞ·¨·ÅÈëÕæÔª±³°üÖÐ.
		return
	end
	local isInsert = 0
	for i = 1,24 do
		if PneumaData_Packet[i] == 0 and isInsert == 0 then
			PneumaData_Packet[i] = PneumaData[SelectSloct]
			isInsert = 1
		end
	end
	PneumaData[SelectSloct] = 0
	x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_161}")--H³É¹¦½«ÕæÔª·ÅÈëÕæÔª±³°ü
	x990020_SetZhenYuanEquipData(sceneId,selfId,PneumaData)
	x990020_SetZhenYuanPacket(sceneId,selfId,PneumaData_Packet)
--	LuaFnRefreshEngine(sceneId,selfId)
	LuaFnRefreshHumanData(sceneId,selfId)
	x990020_RefreshZhenYuanItem(sceneId,selfId)
	
--	local PneumaData_int = x990020_GetPneumaData(sceneId,selfId)
--	local debug_str = ""
--	for i = 1,19 do
--		debug_str = debug_str..PneumaData_int[i]..","
--	end
--	AddGlobalCountNews( sceneId, "#HPneuma::debug_str "..debug_str)
end
function x990020_GetZhenYuan_Equip(sceneId,selfId,nIndex,SelectSloct)
	--nIndex 1 - 24
	--SelectSloct 1 - 12
	--×¢Òâ£¬´Ë´¦Ñ¡ÔñÎÄ±¾´æÖüÊý¾Ý£¬Ìá¸ßÕæÔª×°±¸\È¡ÏÂÊ±µÄÔËËãÐ§ÂÊ
	local PneumaData_Packet = x990020_GetZhenYuanPacket(sceneId,selfId)
	if PneumaData_Packet[nIndex] == nil or PneumaData_Packet[nIndex] == 0 then
		x990020_NotifyTip( sceneId, selfId, "V¸ trí l² dæ li®u phi pháp")
		return
	end
	local PneumaData = x990020_GetZhenYuanEquipData(sceneId,selfId)
	local EquipData = {}
	if PneumaData[SelectSloct] == 0 then --´Ë´¦Ã»ÓÐÕæÔª
		PneumaData[SelectSloct] = PneumaData_Packet[nIndex]
		PneumaData_Packet[nIndex] = 0
	else
		local nowPneuma = PneumaData[SelectSloct]
		PneumaData[SelectSloct] = PneumaData_Packet[nIndex]
		PneumaData_Packet[nIndex] = 0
		local isInsert = 0
		for i = 1,24 do
			if PneumaData_Packet[i] == 0 and isInsert == 0 then
				PneumaData_Packet[i] = nowPneuma
				isInsert = 1
			end
		end
	end
	x990020_SetZhenYuanEquipData(sceneId,selfId,PneumaData)
	x990020_SetZhenYuanPacket(sceneId,selfId,PneumaData_Packet)
--	LuaFnRefreshEngine(sceneId,selfId)
	LuaFnRefreshHumanData(sceneId,selfId)
	x990020_RefreshZhenYuanItem(sceneId,selfId)
end
--**********************************
-- »ñÈ¡µ±Ç°×°±¸µÄÕæÔªÊý¾Ý
--**********************************
function x990020_GetZhenYuanEquipData_Client(sceneId,selfId)
	local PneumaData = x990020_GetZhenYuanEquipData(sceneId,selfId)
	local FinalData = ""
	for i = 1,12 do
		FinalData = FinalData..PneumaData[i]..","
	end
	return FinalData
end
--**********************************
-- ÕæÔª×°±¸ÈÝÆ÷±£´æ
--**********************************
function x990020_SetZhenYuanEquipData(sceneId,selfId,PneumaData)
	local PneumaDataPoint = {352,353,354,355,356,357}
	for i = 1,6 do
		local nData = PneumaData[i * 2 - 1] + PneumaData[i * 2] * 10000
--		print(nData)
		SetMissionData(sceneId,selfId,PneumaDataPoint[i],nData);
	end
end
--**********************************
-- ÕæÔª×°±¸ÈÝÆ÷¶ÁÈ¡
--**********************************
function x990020_GetZhenYuanEquipData(sceneId,selfId)
	local PneumaData = {0,0,0,0,0,0,0,0,0,0,0,0}
	local PneumaDataPoint = {352,352,353,353,354,354,355,355,356,356,357,357}
	for i = 1,12 do
		local nPointData = GetMissionData(sceneId,selfId,PneumaDataPoint[i]);
		if mod(i,2) == 1 then
			PneumaData[i] = mod(nPointData,10000);
		else
			PneumaData[i] = floor(nPointData/10000);
		end
	end

	return PneumaData
end
--**********************************
-- ÕæÔª¼¤»î
--**********************************
function x990020_ActivePneuma(sceneId,selfId,nIndex)
--	x990020_NotifyTip( sceneId, selfId, "x990020_ActivePneuma "..nIndex )
	local PneumaData = x990020_GetPneumaState(sceneId,selfId)
	if PneumaData[nIndex] ~= 0 then
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_107}")
		return
	end
	local nActive = LuaFnGetActiveCount(PneumaData)
	local needChip = nActive*30
	if nActive==12 then
		needChip=0
	end
	local nChip = GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI)
	if nChip < needChip then
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_108}")
		return
	end
	local needjiaozi = x990020_g_ZhenYuanActivation_JiaoZi[nActive+1]*10000
	local nMoneyJZ = GetMoneyJZ(sceneId,selfId)
	local nMoneyJB = GetMoney(sceneId,selfId)
	local nMoneySelf = nMoneyJZ + nMoneyJB
	if needjiaozi > nMoneySelf then
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_109}")
		return
	end
	nChip = nChip - needChip
	LuaFnCostMoneyWithPriority( sceneId, selfId, needjiaozi)
	x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_110}") --H¹§Ï²Äã£¬Æô·âÅÌÑÛ³É¹¦.
	SetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,nChip)
	x990020_SetPneumaState(sceneId,selfId,nIndex,1)
	x990020_OpenZhenYuanActivation(sceneId,selfId)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
end
--**********************************
-- »ñÈ¡ÕæÔª¼¤»îÊýÁ¿
--**********************************
function LuaFnGetActiveCount(PneumaData)
	local ac = 0
	for i = 1,getn(PneumaData) do
		if PneumaData[i] == 1 then
			ac = ac + 1
		end
	end
	return ac
end
--**********************************
-- ´ò¿ªÕæÔª¼¤»î½çÃæ
--**********************************
function x990020_OpenZhenYuanActivation(sceneId,selfId)
	
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,GetSex(sceneId,selfId))
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI))--g_chip ÕæÔª¾«´â
		--////
		local PneumaData = x990020_GetPneumaState(sceneId,selfId)
		for i = 1,12 do
			UICommand_AddInt( sceneId,PneumaData[i])
		end
		--////MissionFlag 589, 590, 591, 592, 593, 594, 595, 596, 597, 598, 599, 600
		UICommand_AddString(sceneId,x990020_GetZhenYuanEquipData_Client(sceneId,selfId))--UICommand_AddString(sceneId,x990020_GetZhenYuanPacket_Client(sceneId,selfId))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 88990099)
end
--**********************************
-- ´ò¿ªÕæÔªÖ÷½çÃæ-Target
--**********************************
function x990020_OpenPneumaLayout_Target(sceneId,selfId,targetId)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, GetSex(sceneId,targetId))
		--////
		local PneumaData = x990020_GetPneumaState(sceneId,targetId)
		for i = 1,12 do
			UICommand_AddInt( sceneId,PneumaData[i])
		end
		UICommand_AddString(sceneId,x990020_GetZhenYuanEquipData_Client(sceneId,targetId))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000000092)
end
--**********************************
-- ´ò¿ªÕæÔªÖ÷½çÃæ
--**********************************
function x990020_OpenPneumaLayout(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, GetSex(sceneId,selfId))
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))--g_exp nguyên tinh
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI))--g_chip ÕæÔª¾«´â
		--////
		local PneumaData = x990020_GetPneumaState(sceneId,selfId)
		for i = 1,12 do
			UICommand_AddInt( sceneId,PneumaData[i])
		end
		--////MissionFlag 589, 590, 591, 592, 593, 594, 595, 596, 597, 598, 599, 600
		UICommand_AddInt( sceneId,0)
		UICommand_AddInt( sceneId,0)
		--////
		UICommand_AddString(sceneId,x990020_GetZhenYuanPacket_Client(sceneId,selfId))
		UICommand_AddString(sceneId,x990020_GetZhenYuanEquipData_Client(sceneId,selfId))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019032801)
end
--**********************************
-- ÉèÖÃÕæÔªÎ»¿ªÆô×´Ì¬
-- nIndex 1-12
-- State 0 - 1 
--**********************************
function x990020_SetPneumaState(sceneId,selfId,nIndex,State)
	if nIndex < 1 or nIndex > 12 then
		return
	end
	if State ~= 0 and State ~= 1 then
		return
	end
	local PneumaData = {96,97,98,99,100,101,102,103,104,105,106,107}
	SetMissionFlag(sceneId,selfId,PneumaData[nIndex],State)
end
--**********************************
-- »ñÈ¡ÕæÔªÎ»¿ªÆô×´Ì¬
--**********************************
function x990020_GetPneumaState(sceneId,selfId)
	local PneumaData = {0,0,0,0,0,0,0,0,0,0,0,0}
	local PneumaDataPoint = {96,97,98,99,100,101,102,103,104,105,106,107}
	for i = 1,12 do
		PneumaData[i] = GetMissionFlag(sceneId,selfId,PneumaDataPoint[i])
	end
	return PneumaData
end
--**********************************
-- ÄýÔª±³°ü·ÅÈëÖ÷±³°ü
--**********************************
function x990020_PickPneumaUpToBag(sceneId,selfId,nIndex)
	if nIndex >=1 and nIndex <=24 then
		local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
		if NingLianPacket[nIndex] == 0 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_131}" )
			return
		end
		local ZhenYuanParcket = x990020_GetZhenYuanPacket(sceneId,selfId)
		local NullNum = 0
		for i = 1,24 do
			if ZhenYuanParcket[i] == 0 then
				NullNum = NullNum + 1
			end
		end
		if NullNum <= 0 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_160}" ) --ÕæÔª±³°üÒÑÂú£¬ÎÞ·¨·ÅÈëÕæÔª±³°üÖÐ.
			return
		end
		local isPutIn = 0
		for i = 1,24 do
			if ZhenYuanParcket[i] == 0 and isPutIn == 0 then
				ZhenYuanParcket[i] = NingLianPacket[nIndex]
				NingLianPacket[nIndex] = 0
			end
		end
		x990020_SetZhenYuanPacket(sceneId,selfId,ZhenYuanParcket)
		x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_161}" )--³É¹¦½«ÕæÔª·ÅÈëÕæÔª±³°ü
		local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
		x990020_RefreshLayout(sceneId,selfId,ClientData)
	else
		x990020_NotifyTip( sceneId, selfId, "#{GCBankAddItemHandler_Info_Err_Command}" )
		return
	end
end
--**********************************
-- ¿ì½ÝÒ»¼üÄýÔª
--**********************************
function x990020_QuickNingYuan(sceneId,selfId,g_QuikNiangLian_Sel)
	local needChip = x990020_g_QuikNiangLian_JC[g_QuikNiangLian_Sel]*20
	local nChip = GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI)
	local nNumber = x990020_g_QuikNiangLian_JC[g_QuikNiangLian_Sel]
	if nChip < needChip then
		x990020_NotifyTip( sceneId, selfId, "Chân Nguyên tinh túy thiªu "..needChip.." không th¬ sØ døng tñ ðµng ngßng nguyên nhanh.")
		return
	end
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	local NullNum = 0
	for i = 1,24 do
		if NingLianPacket[i] == 0 then
			NullNum = NullNum + 1
		end
	end
	if NullNum ~= 24 then 
		x990020_NotifyTip( sceneId, selfId, "#{YJNY_170602_05}" )
		return
	end
	--/////////////////////
	local nowJingJie = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE)
	local cuijieExp,IsSuccess = 0,0
	local nOR_Num,nPor_Num = 0,0
	for i = 1,nNumber do
		if nowJingJie < 1 or nowJingJie > 5 then
			nowJingJie = 1
		end
		local randKey = random( 1,100 )
		if nowJingJie == 1 then
			if randKey <= 50 then
				nowJingJie = nowJingJie + 1
			end
		elseif nowJingJie == 2 then
			if randKey <= 40 then
				nowJingJie = nowJingJie + 1
			else
				nowJingJie = 1
			end
		elseif nowJingJie == 3 then
			if randKey <= 20 then
				nowJingJie = nowJingJie + 1
			else
				nowJingJie = 1
			end
		elseif nowJingJie == 4 then
			if randKey <= 8 then
				nowJingJie = nowJingJie + 1
			else
				nowJingJie = 1
			end
		elseif nowJingJie == 5 then
			if randKey <= 2 then
				nowJingJie = 5
			else
				nowJingJie = 1
			end
		end
		if nowJingJie > 6 then
			nowJingJie = 5
		end
		local targetAttr = random(1,19)
		local NewItemID = 38000000 + nowJingJie * 100000 + targetAttr * 1000 + 1
		local targetType = LuaGetPneumaType(NewItemID)
		if targetType == 5 or targetType == 4 then
			local isPutIn = 0
			for i = 1,24 do
				if NingLianPacket[i] == 0 and isPutIn == 0 then
					NingLianPacket[i] = LuaFnGetZhenYuanID(NewItemID)
					isPutIn = 1
					IsSuccess = IsSuccess + 1
				end
			end
			if targetType == 5 then
				nOR_Num = nOR_Num + 1
			end
			if targetType == 4 then
				nPor_Num = nPor_Num + 1
			end
		else
			cuijieExp = cuijieExp + LuaFnGetPneumaProperty(LuaFnGetZhenYuanID(NewItemID),7)
		end
	end
	
	if cuijieExp > 0 then
		local chip_num = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
		chip_num = chip_num + cuijieExp
		SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,chip_num)
	end
	nChip = nChip - needChip
	SetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,nChip)
	if IsSuccess > 0 then
		x990020_NotifyTip( sceneId, selfId, "Tñ ðµng ngßng nguyên nhanh hoàn thành, ngßng xu¤t màu cam ho£c chân nguyên tím ðã ð£t vào ngßng nguyên túi ð°, cái khác Chân Nguyên phân giäi thành "..cuijieExp.." nguyên tinh.")
	else
		x990020_NotifyTip( sceneId, selfId, "Tñ ðµng ngßng nguyên nhanh hoàn thành, chßa ngßng xu¤t màu cam ho£c chân nguyên tím, cái khác Chân Nguyên phân giäi thành "..cuijieExp.." nguyên tinh.")
	end
	local GlobalMsg = "#{_INFOUSR"..GetName(sceneId,selfId).."} #HC¥m v¤t vä thu th§p ðªn #G"..needChip.." #{XYJ_SERVER_00001} "..nNumber.." L¥n ngßng nguyên #Hgiây lát gian ti®n ðã hoàn thành."
	if IsSuccess > 0 then
		if nOR_Num > 0 and nPor_Num == 0 then
			GlobalMsg = GlobalMsg.."Kªt quä, cß nhiên cô ð÷ng xu¤t #G"..nOR_Num.." #Hcái #Y chân nguyên cam #Hcùng v¾i #G"..cuijieExp.." #Ynguyên tinh #H, th§t sñ là th§t ðáng m×ng."
		elseif nOR_Num == 0 and nPor_Num > 0 then
			GlobalMsg = GlobalMsg.."Kªt quä, cß nhiên cô ð÷ng xu¤t #G"..nPor_Num.." #Hcái #Y chân nguyên tím #Hcùng v¾i #G"..cuijieExp.." #Ynguyên tinh #H, th§t sñ là th§t ðáng m×ng."
		elseif nOR_Num > 0 and nPor_Num > 0 then
			GlobalMsg = GlobalMsg.."Kªt quä, cß nhiên cô ð÷ng xu¤t #G"..nOR_Num.." #Hcái #Y chân nguyên cam#H, #G"..nPor_Num.." #Hcái #Y chân nguyên tím #Hcùng v¾i #G"..cuijieExp.."#Ynguyên tinh #H, th§t sñ là th§t ðáng m×ng."
		end
	else
		GlobalMsg = GlobalMsg.."Kªt quä cô ð÷ng xu¤t #G"..cuijieExp.." #Ynguyên tinh #H, th§t sñ là th§t ðáng m×ng."
	end
	AddGlobalCountNews( sceneId,GlobalMsg)
	x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
	local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
	x990020_RefreshLayout(sceneId,selfId,ClientData)
	--x990020_NotifyTip( sceneId, selfId, "cuijieExp "..cuijieExp )
end
--**********************************
-- ÕæÔª×Ô¶¯´â½â[´Ë´¦ÓÉ¿Í»§¶Ëµ÷ÓÃ]
--**********************************
function x990020_SmeltAllItem_WithCuijie(sceneId,selfId,iAutoCuiJie)
	local nYuanJing = 0
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	NingLianPacket,nYuanJing = LuaFnAutoCuiJie(sceneId,selfId,iAutoCuiJie,NingLianPacket)
	if nYuanJing > 0 then
		local chip_num = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
		chip_num = chip_num + nYuanJing
		SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,chip_num)
		x990020_NotifyTip( sceneId, selfId, "Phân giäi thành công, ðÕt ðßþc nguyên tinh "..nYuanJing)
		x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
		local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
		x990020_RefreshLayout(sceneId,selfId,ClientData)
	else
		x990020_NINGLAINALL_CUIJIECONFIRM_CANCEL(sceneId,selfId)
		return
	end
	--///////////////
end
--**********************************
-- ÕæÔª×Ô¶¯´â½â
-- ret NingLianPacket , nYuanJing
--**********************************
function LuaFnAutoCuiJie(sceneId,selfId,iAutoCuiJie,NingLianPacket)
	local nYuanJing = 0
	
	for i = 1,24 do
		if NingLianPacket[i] ~= nil and NingLianPacket[i] ~= 0 then
			if LuaGetPneumaType(LuaFnGetZhenYuanID(NingLianPacket[i])) < iAutoCuiJie + 1 then
				nYuanJing = nYuanJing + LuaFnGetPneumaProperty(NingLianPacket[i],7)
				NingLianPacket[i] = 0
			end
		end
	end
	--x990020_NotifyTip( sceneId, selfId, "DEBUG nYuanJing "..nYuanJing )
	return NingLianPacket,nYuanJing
end
--**********************************
-- ÕæÔªÄýÁ·¡¾×Ô¶¯°üº¬´â½â¡¿
--**********************************
function x990020_ApplyNiangLian_Auto(sceneId,selfId,iAutoCuiJie)
	if iAutoCuiJie == nil then
		return
	end
	--MD_PNEUMA_JINGJIE Ä¿Ç°¾³½çµÄMD
	local nYuanJing = 0
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	local NullNum = 0
	for i = 1,24 do
		if NingLianPacket[i] == 0 then
			NullNum = NullNum + 1
		end
	end
	if NullNum <= 0 then --Ö±½Ó½øÐÐ´â½â
		--x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_129}" )--ÄýÔª±³°üÒÑÂú£¬Ò»¼üÄýÔª½áÊø.
		--x990020_NINGLAINALL_CUIJIECONFIRM_CANCEL(sceneId,selfId)
		x990020_SmeltAllItem_WithCuijie(sceneId,selfId,iAutoCuiJie)
		return
	end
	--ÕæÔª¾«´â¿Û³ý²¿·Ö
	local nJingCui = GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI)
	if nJingCui < 20 then --Ö±½Ó½øÐÐ´â½â
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_128}" )--ÄãµÄÕæÔª¾«´âÊýÁ¿²»×ã£¬Ò»¼üÄýÔª½áÊø.
		x990020_NINGLAINALL_CUIJIECONFIRM_CANCEL(sceneId,selfId)
		x990020_SmeltAllItem_WithCuijie(sceneId,selfId,iAutoCuiJie)
		return
	end
	--//////////////////////Ë¢ÐÂ¾³½ç
	local nowJingJie = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE)
	local oldJingJie = nowJingJie
	if nowJingJie < 1 or nowJingJie > 5 then
		nowJingJie = 1
	end
	local randKey = random( 1,100 )
	if nowJingJie == 1 then
		if randKey <= 50 then
			nowJingJie = nowJingJie + 1
		end
	elseif nowJingJie == 2 then
		if randKey <= 40 then
			nowJingJie = nowJingJie + 1
		else
			nowJingJie = 1
		end
	elseif nowJingJie == 3 then
		if randKey <= 20 then
			nowJingJie = nowJingJie + 1
		else
			nowJingJie = 1
		end
	elseif nowJingJie == 4 then
		if randKey <= 8 then
			nowJingJie = nowJingJie + 1
		else
			nowJingJie = 1
		end
	elseif nowJingJie == 5 then
		if randKey <= 2 then
			nowJingJie = 5
		else
			nowJingJie = 1
		end
	end
	if nowJingJie > 6 then
		nowJingJie = 5
	end
	local targetAttr = random(1,19)
	local NewItemID = 38000000 + nowJingJie * 100000 + targetAttr * 1000 + 1
	local isPutIn = 0
	for i = 1,24 do
		if NingLianPacket[i] == 0 and isPutIn == 0 then
			NingLianPacket[i] = LuaFnGetZhenYuanID(NewItemID)
			isPutIn = 1
		end
	end
	nJingCui = nJingCui - 20
	--//////////////////////
	local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))--g_exp nguyên tinh
		UICommand_AddInt( sceneId, nJingCui)--g_chip --ÕæÔª¾«´â
		--//mission flag pass
		UICommand_AddInt( sceneId, 0)--ËÄ¼«¹éÕæ¾³
		UICommand_AddInt( sceneId, 0)--ÎåÆø³¯Ôª¾³
		if nowJingJie == 1 then
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 2 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 3 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 4 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 5 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
		end
		UICommand_AddString(sceneId,ClientData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019040106)
	--************************************************************************************************************
	SetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,nJingCui) --¸üÐÂÕæÔª¾«´âÊýÁ¿
	SetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE,nowJingJie)
	if oldJingJie < nowJingJie then
		if nowJingJie == 2 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_62}" )
		elseif nowJingJie == 3 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_63}" )
		elseif nowJingJie == 4 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_139}" )
		elseif nowJingJie == 5 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_61}" )
		end
	end
	
	x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
--	local ItemName = ""
--	_,ItemName,_ = GetItemInfoByItemId(NewItemID)
	x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_59}"..GetItemName(sceneId,NewItemID) )
	x990020_NotifyTip( sceneId, selfId, "Ngßng nguyên thành công, tiêu hao Chân Nguyên tinh túy 20#H." )
end
--**********************************
-- ÕæÔª´â½â
--**********************************
function x990020_CuiJieZhenYuan_Packet(sceneId,selfId,nIndex)
	local ZhenYuanPacket = x990020_GetZhenYuanPacket(sceneId,selfId)
	if ZhenYuanPacket[nIndex] == nil or ZhenYuanPacket[nIndex] == 0 then
		x990020_NotifyTip( sceneId, selfId, "Chân Nguyên dæ li®u d¸ thß¶ng! Vui lòng ð×ng phi pháp chïnh sØa Client!" )
		return
	end
	--/////////È¡µÃnguyên tinhÊýÁ¿
	local nChip = LuaFnGetPneumaProperty(ZhenYuanPacket[nIndex],7)
	local chip_num = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
	chip_num = chip_num + nChip
	--/////////
	--///////////////////½ðÉ«ÕæÔª·Ö½âµÃ¡¾³ÈÔªÖý½ð·û¡¿
	local quality   = LuaFnGetPneumaProperty( ZhenYuanPacket[nIndex], 2 )
	if quality == 6 then
		if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x990020_NotifyTip( sceneId, selfId, "#{CYZJ_150212_26}" )--±³°üµÀ¾ßÀ¸¿Õ¼ä²»×ã1¸ñ£¬ÎÞ·¨½øÐÐ´ã½â!
			return
		end
		TryRecieveItem(sceneId,selfId,x990020_g_CYZJF[1],1)
		x990020_NotifyTip( sceneId, selfId, "#{CYZJ_150212_29}" )--»ñµÃ1¸ö³ÈÔªÖý½ð·û.
	end
	--///////////////////
	ZhenYuanPacket[nIndex] = 0
	x990020_SetZhenYuanPacket(sceneId,selfId,ZhenYuanPacket)
	SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,chip_num)
	
--	x990020_RefreshZhenYuanItem(sceneId,selfId)
	x990020_OpenPneumaLayout(sceneId,selfId)
	
	x990020_NotifyTip( sceneId, selfId, "Phân giäi thành công, ðÕt ðßþc nguyên tinh "..nChip )
end
function x990020_CuiJieZhenYuan_All(sceneId,selfId)
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	local AllChip = 0
	for i = 1,24 do
		if NingLianPacket[i] ~= 0 then
			AllChip = AllChip + LuaFnGetPneumaProperty(NingLianPacket[i],7)
			NingLianPacket[i] = 0
		end
	end
	--/////////È¡µÃnguyên tinhÊýÁ¿
	local chip_num = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
	chip_num = chip_num + AllChip
	--/////////
	x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
	SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,chip_num)
	local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
	x990020_RefreshLayout(sceneId,selfId,ClientData)
	x990020_NotifyTip( sceneId, selfId, "Phân giäi thành công, ðÕt ðßþc nguyên tinh "..AllChip )
end
function x990020_CuiJieZhenYuan(sceneId,selfId,nIndex)
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	if NingLianPacket[nIndex] == nil or NingLianPacket[nIndex] == 0 then
		x990020_NotifyTip( sceneId, selfId, "Chân Nguyên dæ li®u d¸ thß¶ng! Vui lòng ð×ng phi pháp chïnh sØa Client!" )
		return
	end
	--/////////È¡µÃnguyên tinhÊýÁ¿
	local nChip = LuaFnGetPneumaProperty(NingLianPacket[nIndex],7)
	local chip_num = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
	chip_num = chip_num + nChip
	--/////////
	NingLianPacket[nIndex] = 0
	x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
	SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,chip_num)
	local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
	
	x990020_RefreshLayout(sceneId,selfId,ClientData)
	
	x990020_NotifyTip( sceneId, selfId, "Phân giäi thành công, ðÕt ðßþc nguyên tinh "..nChip )
end
function x990020_RefreshLayout(sceneId,selfId,ClientData)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))--g_exp nguyên tinh
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI))--g_chip ÕæÔª¾«´â
		--//mission flag pass
		UICommand_AddInt( sceneId, 0)--ËÄ¼«¹éÕæ¾³
		UICommand_AddInt( sceneId, 0)--ÎåÆø³¯Ôª¾³
		local nowJingJie = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE)
		if nowJingJie == 1 then
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 2 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 3 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 4 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 5 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
		end
		UICommand_AddString(sceneId,ClientData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019040106)
end
--**********************************
-- ÕæÔªÄýÁ·
--**********************************
function x990020_ApplyNiangLian(sceneId,selfId)
	--MD_PNEUMA_JINGJIE Ä¿Ç°¾³½çµÄMD
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	local NullNum = 0
	for i = 1,24 do
		if NingLianPacket[i] == 0 then
			NullNum = NullNum + 1
		end
	end
	if NullNum <= 0 then
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_57}" )
		return
	end
	--ÕæÔª¾«´â¿Û³ý²¿·Ö
	local nJingCui = GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI)
	if nJingCui < 20 then
		x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_56}" )
		return
	end
	local nowJingJie = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE)
	local oldJingJie = nowJingJie
	if nowJingJie < 1 or nowJingJie > 5 then
		nowJingJie = 1
	end
	local randKey = random( 1,100 )
	if nowJingJie == 1 then
		if randKey <= 50 then
			nowJingJie = nowJingJie + 1
		end
	elseif nowJingJie == 2 then
		if randKey <= 40 then
			nowJingJie = nowJingJie + 1
		else
			nowJingJie = 1
		end
	elseif nowJingJie == 3 then
		if randKey <= 20 then
			nowJingJie = nowJingJie + 1
		else
			nowJingJie = 1
		end
	elseif nowJingJie == 4 then
		if randKey <= 8 then
			nowJingJie = nowJingJie + 1
		else
			nowJingJie = 1
		end
	elseif nowJingJie == 5 then
		if randKey <= 2 then
			nowJingJie = 5
		else
			nowJingJie = 1
		end
	end
	if nowJingJie > 6 then
		nowJingJie = 5
	end
	local targetAttr = random(1,19)
	local NewItemID = 38000000 + nowJingJie * 100000 + targetAttr * 1000 + 1
	local isPutIn = 0
	for i = 1,24 do
		if NingLianPacket[i] == 0 and isPutIn == 0 then
			NingLianPacket[i] = LuaFnGetZhenYuanID(NewItemID)
			isPutIn = 1
		end
	end
	nJingCui = nJingCui - 20
	--/////////////////////////////////////
	local ClientData = x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, 0)
		UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))--g_exp nguyên tinh
		UICommand_AddInt( sceneId, nJingCui)--g_chip ÕæÔª¾«´â
		--//mission flag pass
		UICommand_AddInt( sceneId, 0)--ËÄ¼«¹éÕæ¾³
		UICommand_AddInt( sceneId, 0)--ÎåÆø³¯Ôª¾³
		if nowJingJie == 1 then
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 2 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 3 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 4 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 0)
		elseif nowJingJie == 5 then
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 1)
		end
		UICommand_AddString(sceneId,ClientData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 88990001)
	--/////////////////////////////////////
--	AddGlobalCountNews( sceneId,"nJingCui "..nJingCui)
	SetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,nJingCui) --¸üÐÂÕæÔª¾«´âÊýÁ¿
	SetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE,nowJingJie)
	if oldJingJie < nowJingJie then
		if nowJingJie == 2 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_62}" )
		elseif nowJingJie == 3 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_63}" )
		elseif nowJingJie == 4 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_139}" )
		elseif nowJingJie == 5 then
			x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_61}" )
		end
	end
	
	x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
	x990020_NotifyTip( sceneId, selfId, "#{ZYXT_120528_59}"..GetItemName(sceneId,NewItemID) )
	x990020_NotifyTip( sceneId, selfId, "Ngßng nguyên thành công, tiêu hao Chân Nguyên tinh túy 20#H." )
	if nowJingJie >= 4 then
		local msg = "Thiên giáng h°ng phúc #{_INFOUSR"..GetName(sceneId,selfId).."} #HC¥m v¤t vä thu th§p ðªn #YChân Nguyên tinh túy #Hðªn #GTô Châu (350,229)#Y Trß½ng Sî Tâm #H ð¬, thïnh c¥u Trß½ng Sî Tâm ðem chi ngßng luy®n là #Y Chân Nguyên #H. Kªt quä, cß nhiên ngßng luy®n ra "..GetItemName(sceneId,NewItemID).." #HTh§t là ngoài ý mu¯n vui m×ng."
		AddGlobalCountNews(sceneId,msg)
	end
end
function x990020_GetNingLianPacket_Client(sceneId,selfId,NingLianPacket)
	local FinalData = ""
	for i=1,24 do
		if i ~= 24 then
			FinalData = FinalData..tostring(NingLianPacket[i])..","
		else
			FinalData = FinalData..tostring(NingLianPacket[i])
		end
	end
	return FinalData
end
--**********************************
-- ÕæÔªÅÌ±³°üÊý¾Ý¿â
--**********************************
function x990020_GetZhenYuanPacket_Client(sceneId,selfId)
	local ZhenYuanPacket = x990020_GetZhenYuanPacket(sceneId,selfId)
	local FinalData = ""
	for i=1,24 do
		if i ~= 24 then
			FinalData = FinalData..tostring(ZhenYuanPacket[i])..","
		else
			FinalData = FinalData..tostring(ZhenYuanPacket[i])
		end
	end
	return FinalData
end
function x990020_SetZhenYuanPacket(sceneId,selfId,ZhenYuanPacket)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local FinalData = ""
	for i=1,24 do
		FinalData = FinalData..tostring(ZhenYuanPacket[i]).."\n"
	end
	local handle = openfile("./XYD_DataBase/PneumaData/ZY"..tostring(myGuid)..".txt", "w")
	if handle ~= nil then
		if FinalData ~= nil and FinalData ~= "" then
			write(handle, FinalData)
		end
		closefile(handle)
	end
end
function x990020_GetZhenYuanPacket(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local ZhenYuanPacket = {}
	local handle = openfile("./XYD_DataBase/PneumaData/ZY"..tostring(myGuid)..".txt", "r")
	if handle ~= nil then
		for i=1,24 do
			local Data_Line = read(handle, "*l")
			if Data_Line == nil then
				ZhenYuanPacket[i] = 0
			else
				ZhenYuanPacket[i] = tonumber(Data_Line)
			end
		end
		closefile(handle)
	else
		for i=1,24 do
			ZhenYuanPacket[i] = 0
		end
	end
	return ZhenYuanPacket
end
--**********************************
-- ÄýÔª±³°üÊý¾Ý¿â
--**********************************
function x990020_GetZhenYuanNingLianPacket_Client(sceneId,selfId)
	local NingLianPacket = x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	local FinalData = ""
	for i=1,24 do
		if i ~= 24 then
			FinalData = FinalData..tostring(NingLianPacket[i])..","
		else
			FinalData = FinalData..tostring(NingLianPacket[i])
		end
	end
	return FinalData
end
function x990020_SetZhenYuanNingLianPacket(sceneId,selfId,NingLianPacket)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local FinalData = ""
	for i=1,24 do
		FinalData = FinalData..tostring(NingLianPacket[i]).."\n"
	end
	local handle = openfile("./XYD_DataBase/PneumaData/PD"..tostring(myGuid)..".txt", "w")
	if handle ~= nil then
		if FinalData ~= nil and FinalData ~= "" then
			write(handle, FinalData)
		end
		closefile(handle)
	end
end
function x990020_GetZhenYuanNingLianPacket(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local NingLianPacket = {}
	local handle = openfile("./XYD_DataBase/PneumaData/PD"..tostring(myGuid)..".txt", "r")
	if handle ~= nil then
		for i=1,24 do
			local Data_Line = read(handle, "*l")
			if Data_Line == nil then
				NingLianPacket[i] = 0;
			else
				NingLianPacket[i] = tonumber(Data_Line)
			end
		end
		closefile(handle)
	else
		for i=1,24 do
			NingLianPacket[i] = 0;
		end
	end
	return NingLianPacket
end
--**********************************
-- »ñÈ¡ÕæÔªµÈ½×
--**********************************
function LuaGetPneumaType(nIndex)
	if nIndex ~= nil and nIndex ~= 0 then
		return mod(floor(nIndex / 100000),10)
	else
		return 9
	end
end

--**********************************
-- »ñÈ¡ÕæÔª×îµÍÐÅÏ¢
--**********************************
function LuaFnGetMinLvlQualityInLabel(PneumaData,nTab)
	--nTab 0 1 
	local minlvl = 9
	local minqua = 5
	for idx =1, 6 do
		if(PneumaData[idx+6*nTab]==0) then
			minlvl=0
			minqua=0
			break
		end
		local curLevel = GetPneumaItemProperty(PneumaData[idx+6*nTab],6)
		local curQua = GetPneumaItemProperty(PneumaData[idx+6*nTab],4)
		if( curLevel < minlvl) then
			minlvl = curLevel
		end
		if(curQua < minqua) then
			minqua = curQua
		end
	end
	return minlvl, minqua
end
function GetPneumaItemProperty(nIndex,type_ZY)
	local TempPneumaData = LuaFnGetZhenYuanID(nIndex)
	if type_ZY == 6 then
		local nLevel_ZhenYuan = mod(TempPneumaData,10)
		return nLevel_ZhenYuan
	end
	if type_ZY == 4 then
		local curQua = LuaFnGetPneumaProperty(nIndex,2)
		return curQua
	end
	return 0
end
--**********************************
-- »ñÈ¡×ª»»ÕæÔªÐÅÏ¢
--**********************************
function Lua_GetConvertPneuma(ItemIndex)
	local Key_Z = mod(floor(ItemIndex/10000),10)
	if Key_Z < 5 then --ÕæÔª
		Key_Z = Key_Z + 5
	else
		Key_Z = Key_Z - 5
	end
	local nLevel_ZhenYuan = mod(ItemIndex,10)
	local GlobalData = (floor(ItemIndex/100000) * 100000) + (Key_Z * 10000) + (mod(ItemIndex,10000)) --»ñÈ¡Ä¿±ê
	return GlobalData
end
--**********************************
-- »ñÈ¡ÕæÔªSetÊý¾Ý
--**********************************
function LuaFnGetPneumaSet(TabIndex,nIndexType)
	local PneumaSet = {
		[1] = {"Khôn ð¸a chân nguyên lam bàn thuµc tính",1,3,3,500,-1,-1,4,150,-1,-1,6,10,-1,-1,5,30,-1,-1,2,1000},
		[2] = {"Khôn ð¸a chân nguyên tím bàn thuµc tính",1,4,3,800,-1,-1,4,240,-1,-1,6,30,-1,-1,5,50,-1,-1,2,3000},
		[3] = {"Khôn ð¸a chân nguyên cam bàn thuµc tính",1,5,3,1000,-1,-1,4,300,-1,-1,6,60,-1,-1,5,80,-1,-1,2,5000},
		[4] = {"Càn Thiên chân nguyên lam bàn thuµc tính",0,3,3,500,-1,-1,4,150,-1,-1,6,10,-1,-1,5,30,-1,-1,2,1000},
		[5] = {"Càn Thiên chân nguyên tím bàn thuµc tính",0,4,3,800,-1,-1,4,240,-1,-1,6,30,-1,-1,5,50,-1,-1,2,3000},
		[6] = {"Càn Thiên chân nguyên cam bàn thuµc tính",0,5,3,1000,-1,-1,4,300,-1,-1,6,60,-1,-1,5,80,-1,-1,2,5000},
	}
	for i = 1,6 do
		if PneumaSet[i][2] == TabIndex and PneumaSet[i][3] == nIndexType then
			return PneumaSet[i][4],PneumaSet[i][5],PneumaSet[i][6],PneumaSet[i][7],PneumaSet[i][8],PneumaSet[i][9],PneumaSet[i][10],PneumaSet[i][11],PneumaSet[i][12],PneumaSet[i][13],PneumaSet[i][14],PneumaSet[i][15],PneumaSet[i][16],PneumaSet[i][17],PneumaSet[i][18],PneumaSet[i][19],PneumaSet[i][20],PneumaSet[i][21]
		end
	end
end
--**********************************
-- ¸üÐÂÕæÔª¾«´âÐÅÏ¢
--**********************************
function x990020_PNEUMA_EXPCHIP_CHANGED(sceneId,selfId,exp,chip)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, exp)
		UICommand_AddInt( sceneId, chip)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019040101)
end
--**********************************
-- Í£Ö¹×Ô¶¯ÄýÁ·
--**********************************
function x990020_NINGLAINALL_CUIJIECONFIRM_CANCEL(sceneId,selfId)
	DispatchUICommand(sceneId,selfId, 2019040104)
end
--**********************************
-- ¿ªÊ¼×Ô¶¯ÄýÁ·
--**********************************
function x990020_NINGLAINALL_CUIJIECONFIRM_OK(sceneId,selfId)
	DispatchUICommand(sceneId,selfId, 2019040105)
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x990020_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
