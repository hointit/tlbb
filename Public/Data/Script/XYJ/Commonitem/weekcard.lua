--[BUILD 2019-6-15 00:10:17 åÐÒ£×Ó QQ857904341]
--ÔÂ¿¨ÏµÍ³
x889678_g_scriptId = 889678
x889678_g_ZiJingYouLong = 38000361
x889678_g_LiangYingYouLong = 38000360
x889678_g_CommonCard = 38000338
x889678_g_CardName = {
[38000338] = "Thë du long",
[38000360] = "Thë du long bÕch ngân",
[38000361] = "Thë du long tØ kim"}
x889678_g_CardName_ID = {
[38000361] = 3,
[38000360] = 2,
[38000338] = 1,
}
x889678_g_ZiJingYuanBao = 136888 --Thë du long tØ kim¼Û¸ñ
--Ë«±¶¾­ÑéBUFF
x889678_g_BuffPalyer_25 = 60
x889678_g_BuffAll_15 = 62
x889678_g_PetShop = 17
--**********************************
--µ÷ÊÔ
--**********************************
function x889678_Debug(sceneId,selfId)
	SetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG,0)
	SetMissionDataEx(sceneId,selfId,MD_WEEK_CARD,0)
	SetMissionDataEx(sceneId,selfId,MD_WEEK_TIME,0)
	x889678_RefreshClient(sceneId,selfId)
end
--**********************************
--ÔÂ¿¨¼¤»î
--**********************************
function x889678_OnActiveCard(sceneId,selfId,nPos)
	if GetLevel(sceneId,selfId) < 15 then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_01}")
		return
	end
	--1 ÖÜ¿¨ 2 ÁÁÒø 3 ×Ï½ð
	local nCardId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	local nCardTime = GetMissionDataEx(sceneId,selfId,MD_WEEK_TIME)
	local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	--ÏÖÔÚÓÐÒÑ¾­¼¤»îµÄ·þÎñ
	local nCardMsg = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nCardTime > nCurrentTime and x889678_g_CardName_ID[nCardId] <= x889678_g_CardName_ID[nCardMsg] then
		x889678_NotifyTips( sceneId, selfId,"BÕn ðã sØ døng"..x889678_g_CardName[nCardMsg].."#Hðã kích hoÕt d¸ch vø nhanh g÷n, tÕm th¶i d¸ch vø chßa kªt thúc, lúc này không c¥n sØ døng ðÕo cø.")
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_04}")
		return
	end
	local nStart = 0
	if nCardTime ~= 0 then
		nStart = 1
	end
	if nCardId == x889678_g_CommonCard then --ÆÕÍ¨ÖÜ¿¨
		x889678_NotifyTips(sceneId,selfId,"Thë này chßa m·, vui lòng tñ mình tiêu hüy!")
		return
	end
	if nCardId == x889678_g_LiangYingYouLong then --Thë du long bÕch ngân
		if nCardMsg == 0 or x889678_g_CardName_ID[nCardMsg] <= x889678_g_CardName_ID[nCardId]  then
			BeginUICommand( sceneId )
			UICommand_AddString( sceneId, "OnActiveMonthCard" )
			UICommand_AddInt( sceneId, x889678_g_scriptId )
			UICommand_AddInt( sceneId, nPos )
			UICommand_AddInt( sceneId, nCardId )
			UICommand_AddInt( sceneId, nStart ) --0Î´¿ªÆô 1¿ªÆô
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 201205141 )
			return
		else
			x889678_NotifyTips( sceneId, selfId,"BÕn ðã sØ døng"..x889678_g_CardName[nCardMsg].."#Hðã kích hoÕt d¸ch vø nhanh g÷n, tÕm th¶i d¸ch vø chßa kªt thúc, lúc này không c¥n sØ døng ðÕo cø.")
			return
		end
	end
	if x889678_g_ZiJingYouLong == nCardId then
		BeginUICommand( sceneId )
		UICommand_AddString( sceneId, "OnActiveMonthCardEx" )
		UICommand_AddInt( sceneId, x889678_g_scriptId )
		UICommand_AddInt( sceneId, nPos )
		UICommand_AddInt( sceneId, nCardId )
		UICommand_AddInt( sceneId, nStart ) --0Î´¿ªÆô 1¿ªÆô
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201205141 )
		return
	end
	x889678_RefreshClient(sceneId,selfId)
end
--**********************************
--Thë du long bÕch ngân¼¤»î»Øµ÷
--**********************************
function x889678_OnActiveMonthCard(sceneId,selfId,nPos)
	local nCardId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if nCardId ~= x889678_g_LiangYingYouLong then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_09}")
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_09}")
		return
	end
	if LuaFnEraseItem(sceneId,selfId,nPos) < 1 then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_09}")
		return
	end
	local nTime = LuaFnDayTime2DateTime(sceneId,selfId,getNewDate(sceneId,GetDayTime(),30))
	SetMissionDataEx(sceneId,selfId,MD_WEEK_CARD,nCardId) --¿¨ÐÅÏ¢
	SetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG,0) --°Ù±ø¾«Í¨
	SetMissionDataEx(sceneId,selfId,MD_WEEK_TIME,nTime) --¿¨Ê±¼ä
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_10}")
	x889678_RefreshClient(sceneId,selfId)
end
--**********************************
--ÖÜ¿¨¿Í»§¶Ë¼¤»î»Øµ÷
--**********************************
function x889678_OnActiveWeekCard(sceneId,selfId)
	--ÔÝÊ±·ÏÆú
end
--**********************************
--ÔÂ¿¨Éý¼¶È·ÈÏ
--**********************************
function x889678_OnLevelUpMonthCard(sceneId,selfId)
	x889678_IsUsedCard(sceneId,selfId)
	local nCardId = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nCardId == 0 then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_79}")
		return
	end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < x889678_g_ZiJingYuanBao then
		x890509_NotifyTip( sceneId, selfId, "#{GJYLK_120517_80}")
		return
	end
	LuaFnCostYuanBao(sceneId,selfId,x889678_g_ZiJingYuanBao)--¿Û³ýÔª±¦
	local nTime = LuaFnDayTime2DateTime(sceneId,selfId,getNewDate(sceneId,GetDayTime(),30))
	SetMissionDataEx(sceneId,selfId,MD_WEEK_CARD,x889678_g_ZiJingYouLong) --¿¨ÐÅÏ¢
	SetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG,3) --°Ù±ø¾«Í¨
	SetMissionDataEx(sceneId,selfId,MD_WEEK_TIME,nTime) --¿¨Ê±¼ä
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x889678_NotifyTips(sceneId,selfId,"D¸ch vø cüa bÕn ðã thành công thång c¤p ðªn thë du long tØ kim d¸ch vø nhanh g÷n!")
	x889678_RefreshClient(sceneId,selfId)
end
--**********************************
--ÔÂ¿¨Éý¼¶ÇëÇó
--**********************************
function x889678_IsCanLevelUp(sceneId,selfId)
	x889678_IsUsedCard(sceneId,selfId)
	local nCardId = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nCardId == x889678_g_ZiJingYouLong then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_75}")
		return
	end
	BeginUICommand( sceneId )
	UICommand_AddString( sceneId, "OnLevelUpMonthCard" )
	UICommand_AddInt( sceneId, x889678_g_scriptId )
	UICommand_AddString( sceneId, "    #cfff263B·i vì bÕn hi®n tÕi sØ døng #G thë du long bÕch ngân #cfff263 mà thu hoÕch ð¡c  d¸ch vø nhanh g÷n còn có còn lÕi, bÕn có hay không xác nh§n tiêu phí#G"..x889678_g_ZiJingYuanBao.."Kim nguyên bäo #cfff263tiªn hành d¸ch vø thång c¤p, tÕi th¶i gian m¾i ðoÕn nµi nh§n ðßþc r¤t cao c¤p b§c  #Gthë du long tØ kim d¸ch vø nhanh g÷n." )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 201205148 )
	return
end
--**********************************
--Thë du long tØ kim¼¤»î»Øµ÷
--**********************************
function x889678_OnActiveMonthCardEx(sceneId,selfId,nPos)
	local nCardId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if nCardId ~= x889678_g_ZiJingYouLong then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_06}")
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_06}")
		return
	end
	if LuaFnEraseItem(sceneId,selfId,nPos) < 1 then
		x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_06}")
		return
	end
	local nTime = LuaFnDayTime2DateTime(sceneId,selfId,getNewDate(sceneId,GetDayTime(),30))
	SetMissionDataEx(sceneId,selfId,MD_WEEK_CARD,nCardId) --¿¨ÐÅÏ¢
	SetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG,3) --°Ù±ø¾«Í¨
	SetMissionDataEx(sceneId,selfId,MD_WEEK_TIME,nTime) --¿¨Ê±¼ä
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x889678_NotifyTips(sceneId,selfId,"#{GJYLK_120517_07}")
	x889678_RefreshClient(sceneId,selfId)
end
--**********************************
--»ñÈ¡ÔÂ¿¨ÐÅÏ¢
--**********************************
function x889678_GetMonthCardInfo(sceneId,selfId)
	--1000000008
	local nType = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nType == 0 then
		x889678_NotifyTips( sceneId, selfId, "#{YLK_120307_26}" )
		return
	end
	local nCurrentTime = GetMissionDataEx(sceneId,selfId,MD_WEEK_TIME)
	local nCardId = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	BeginUICommand( sceneId )
	UICommand_AddInt( sceneId, 1 )
	UICommand_AddInt( sceneId, nCurrentTime )
	UICommand_AddInt( sceneId, nCurrentTime )
	UICommand_AddInt(sceneId,nCardId)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 201205144 )
end
--**********************************
--ÔÂ¿¨×¢ÏúÇëÇó
--**********************************
function x889678_IsCanDeleteService(sceneId,selfId)
	x889678_IsUsedCard(sceneId,selfId)
	local nCardTime = GetMissionDataEx(sceneId,selfId,MD_WEEK_TIME)
	BeginUICommand(sceneId)
	UICommand_AddInt(sceneId,x889678_g_scriptId)
	UICommand_AddInt(sceneId,nCardTime)
	UICommand_AddString(sceneId,"DeleteService")
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201205149)
	return
end
--**********************************
--ÔÂ¿¨×¢ÏúÈ·ÈÏ
--**********************************
function x889678_DeleteService(sceneId,selfId)
	x889678_IsUsedCard(sceneId,selfId)
	local nCardMsg = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	--nCardMsgµÄÊýÖµÓÐÊ±ºò»áÒì³££¬×¢ÒâÒ»ÏÂ£¬byÒ×Çà£¬Òì³£Ê±»ØÈ¥Ôì³ÉÎÞ·¨×¢Ïú¿¨
	if nCardMsg > 38000361 then --[BUG 161]ÐÞ¸´Thë du longID
		x889678_NotifyTips( sceneId, selfId,"Thu hoÕch thë du long thông tin l²i BUGID:ID-ERROR-"..nCardMsg.."  H® th¯ng thØ phøc h°i... Nªu tñ ðµng phøc h°i th¤t bÕi vui lòng liên h® d¸ch thanh chü nhóm")
		nCardMsg = nCardMsg/10 --ÓÐÊ±ºòÎÞÔµÎÞ¹Ê¶àÒ»¸öÊý×Ö£¬³ýµô¾ÍºÃÁË
	end 
	LuaFnSendSystemMail( sceneId, GetName( sceneId, selfId ), "    BÕn v×a m¾i thành công gÕch bö ðang nh§n ðßþc#G"..x889678_g_CardName[nCardMsg].."Nhanh và ti®n d¸ch vø #W.#r nªu bÕn hy v÷ng mµt l¥n næa ðÕt ðßþc nµi dung phong phú  chÑc nång d¸ch vø, có th¬ mµt l¥n næa ch÷n lña #G thë du long #W tiªn hành sØ døng, l¤y #G mµt l¥n næa kích hoÕt thë du long d¸ch vø nhanh g÷n#W." )
	x889678_NotifyTips( sceneId, selfId,"#{GJYLK_120517_98}")
	SetMissionDataEx(sceneId,selfId,MD_WEEK_CARD,0) --¿¨ÐÅÏ¢
	SetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG,0) --°Ù±ø¾«Í¨
	SetMissionDataEx(sceneId,selfId,MD_WEEK_TIME,0) --¿¨Ê±¼ä
	return
end
--**********************************
--ÔÂ¿¨Ê¹ÓÃ
--**********************************
function x889678_OnUseMonthCard(sceneId,selfId,nIndex)
	x889678_IsUsedCard(sceneId,selfId)
	if IsTeamFollow( sceneId, selfId ) == 1 then --ÊÇ²»ÊÇ×é¶Ó¸úËæ
		x889678_NotifyTips( sceneId, selfId, "#{VIPTQ_110908_23}")
		return
	end
	if LuaFnIsStalling( sceneId, selfId ) == 1 then --ÊÇ²»ÊÇ°ÚÌ¯
		x889678_NotifyTips( sceneId, selfId, "#{VIPTQ_110908_25}")
		return
	end
	if IsHaveMission(sceneId,selfId,4021) > 0 then --äîÔË
		x889678_NotifyTips( sceneId, selfId, "#{VIPTQ_110908_23}")
		return
	end
	if nIndex == 1 then
		local nCurHave = DEGetFreeTime(sceneId, selfId)
		nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
		if nCurHave <= 0 then
			x889678_NotifyTips( sceneId, selfId, "#{GJYLK_120517_27}" )
			return
		end
		-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
		local nTrueTime = nCurHave;
		if nTrueTime < 0 then
			nTrueTime = 0
		end
		--¶³½á½â¶³Ë«±¶Ê±¼ä
		if DEIsLock(sceneId, selfId) > 0 then
			x889678_OnClodDoubleTime(sceneId,selfId,selfId)
		else
			x889678_OnClodDoubleTime(sceneId,selfId,selfId)
		end
	elseif nIndex == 2 then
		DispatchNoNpcShopItem( sceneId, selfId, x889678_g_PetShop )
	elseif nIndex == 3 then
		--ËæÉíÒøÐÐ
		BankBegin(sceneId, selfId, selfId)
	elseif nIndex == 4 then
		--Ìì»ú½õÄÒ
		DispatchUICommand( sceneId, selfId, 1000000010 )
	elseif nIndex == 5 then
		--ËæÉíÉñÆ÷ÐÞÀí
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, -1 )
		UICommand_AddInt( sceneId, -1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 101526358 )
		return
	end
	BeginUICommand( sceneId )
	UICommand_AddInt( sceneId, 0 )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 201205144 )
end
--**********************************
--¶³½á½â¶³Ë«±¶Ê±¼ä
--**********************************
function x889678_OnClodDoubleTime(sceneId,selfId,nTargetID,nTime)
	if selfId ~= nTargetID then
		return
	end
	x889678_IsUsedCard(sceneId,selfId)
	local nCurHave = DEGetFreeTime(sceneId, selfId)
	nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
	if nCurHave <= 0 then
		x889678_NotifyTips( sceneId, selfId, "#{GJYLK_120517_27}" )
		return
	end
	-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
	local nTrueTime = nCurHave;
	if nTrueTime < 0 then
		nTrueTime = 0
	end
	
	if DEIsLock(sceneId, selfId) > 0 then
		--½â¶³×´Ì¬
		DESetLock(sceneId, selfId, 0)
		x889678_NotifyTips( sceneId, selfId, "Các hÕ ðã thành công giäi ðông"..tostring(floor(nTrueTime/60)).."phút g¤p ðôi th¶i gian." )
		SendDoubleExpToClient(sceneId,selfId)
	else
		--¶³½á×´Ì¬
		DESetLock(sceneId, selfId, 1)
		x889678_NotifyTips( sceneId, selfId, "Các hÕ ðã thành công ðóng bång" .. tostring(floor(nTrueTime/60)) .. "phút g¤p ðôi th¶i gian." )
		-- Í¬²½Êý¾Ýµ½¿Í»§¶Ë
		SendDoubleExpToClient(sceneId,selfId)
	end
end
--**********************************
--Ê¹ÓÃË«±¶Ê±¼ä
--**********************************
function x889678_OnUseDoubleTime(sceneId,selfId)
	
end
--**********************************
--Thë du longÈ¨ÏÞ¼ì²â
--**********************************
function x889678_IsUsedCard(sceneId,selfId)
	local nType = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nType == 0 then
		x889678_NotifyTips( sceneId, selfId, "#{YLK_120307_26}" )
		return
	end
end
--**********************************
--Ë¢ÐÂ¿Í»§¶ËÏÔÊ¾
--**********************************
function x889678_RefreshClient(sceneId,selfId)
	local nCardTime = GetMissionDataEx(sceneId,selfId,MD_WEEK_TIME)
	local nCardMsg = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nCardMsg == 0 then
		return
	end
	local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	if nCurrentTime > nCardTime then
		SetMissionDataEx(sceneId,selfId,MD_WEEK_CARD,0) --¿¨ÐÅÏ¢
		SetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG,0) --°Ù±ø¾«Í¨
		SetMissionDataEx(sceneId,selfId,MD_WEEK_TIME,0) --¿¨Ê±¼ä
		if x889678_g_CardName[nCardMsg] ~= nil then
			LuaFnSendSystemMail( sceneId, GetName( sceneId, selfId ), "    B·i vì bÕn sØ døng#G"..x889678_g_CardName[nCardMsg].."#WKích hoÕt #G30ngày #Wd¸ch vø nhanh g÷n ðã ðªn kÏ hÕn. Nªu bÕn hy v÷ng tiªp tøc hß·ng d¸ch vø mang ðªn chu ðáo ti®n lþi, có th¬ thông qua #GlÕi sØ døng #Wthë du long l¤y mµt l¥n næa kích hoÕt d¸ch vø nhanh g÷n.")
		end
	end
	local nType = GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD)
	if nType > 0 then
		DispatchUICommand( sceneId, selfId, 1000000008)
		return
	end
end
--**********************************
--ÆÁÄ»ÖÐ¼äÌáÊ¾
--**********************************
function x889678_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end