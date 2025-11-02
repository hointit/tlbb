--==========================
--VIPµÈ¼¶ÏµÍ³
--AUTHOR SUNYAN
--QQ 857904341 
--[2021-1-27 0:15:11 °´ÕÕ¶Ò»»µãÊý¼ÆËãµÈ¼¶] [BUG 112] ¡¶BYÒ×Çà ¡·
--Ä¿Ç°¶¨ÒåÈçÏÂ£ºÃ¿¶Ò»» 1µãÊý»ñµÃ 1µãVIPµãÊý ¼´Ã¿³äÖµ1Ôª»ñµÃ1µã
--Æä´Î±¾¿ÉÒÔ²ÉÓÃÎÄ±¾Êý¾Ý¿â£¬µ«ÊÇ¿¼ÂÇµ½ÓÚ¿Í»§¶Ë½»»¥µÄÐ§ÂÊ£¬»¹ÊÇÖ±½ÓÓÃ´æ´¢µãºÃ£¬±ØÐëÊ¹ÓÃGetMissionDataº¯Êý»ñÈ¡
--ÇÐ¼Ç±ØÐëÍ¬²½¿Í»§¶ËÎÄ¼þ VIP_Shop.lua ¡¶Í¬²½³äÖµµãÊý±í¡·ºÍ¡¶µãÊý¶ÔÓ¦VIP¼¶±ð±í¡· Ò×Çà <QQ  > 
--==========================
x999995_VIP_POINTMSG = {
	--ÕâÊÇ³äÖµµãÊý±í ¶ÔÓ¦µÄVIPµÈ¼¶£¬ÓÃÓÚ·¢¹«¸æÅ¶ BY Ò×Çà
	[1]={0,100},
	[2]={10,200},
	[3]={20,300},
	[4]={50,400},
	[5]={200,500},
	[6]={300,600},
	[7]={400,700},
	[8]={500,800},
	[9]={600,1000}
}
x999995_MaxFuncIndex = 11
x999995_VipValue = {
	--ÕâÀïÊÇVIPÈ¨ÏÞ±í
	[1]={1},
	[2]={1,2},
	[3]={1,2,5,10},
	[4]={1,2,5,10,8,6},
	[5]={1,2,5,10,8,6,7},
	[6]={1,2,5,10,8,6,7,9},
	[7]={1,2,5,10,8,6,7,9,11},
	[8]={1,2,5,10,8,6,7,9,11,4},
	[9]={1,2,5,10,8,6,7,9,11,4,3},
}
x999995_g_PetShop = 17
function x999995_TEST(sceneId,selfId)
    local nFirstLevel = 0
	local VIPPOINT = 51202
	--if VIPLEVEL == 0 then

	--end
	x999995_NotifyTip( sceneId, selfId, "nFirstLevel "..nFirstLevel)
	
end
function x999995_VIP_Function(sceneId, selfId ,nIndex)
	x999995_NotifyTip( sceneId, selfId, "VIP_Function "..nIndex)
	return
end
--**********************************
--VIP¹¦ÄÜÃ¿ÈÕÖØÖÃ
--**********************************
function x999995_ResetDay(sceneId,selfId)
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--local nVipLevel = LuaFnGetAccoutVipLevel(sceneId,selfId)
	if nVipLevel >= 4 then --ÕæÔª¾ÛÔªÖØÖÃ
		local nNeedNum = 10 + (nVipLevel - 4)*2
		SetMissionDataEx(sceneId,selfId,MD_PNEUMA_JUYUAN_VIP,nNeedNum)
	end
end
--**********************************
--VIP¹¦ÄÜÃ¿ÔÂÖØÖÃ
--**********************************
function x999995_ResetMonth(sceneId,selfId)
	--local nVipLevel = LuaFnGetAccoutVipLevel(sceneId,selfId)
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	if nVipLevel >= 9 then
		CallScriptFunction(900021, "AddVIPIMShowItem",sceneId,selfId);
	end
end
--**********************************
--¼ì²éVIPÈ¨ÏÞ
--**********************************
function x999995_CheckVIPPower(sceneId,selfId,nIndex)
	--nIndex ¹¦ÄÜ±àºÅ
	local nVIPLevel,VIPPOINT = x999995_GetVIPMsg_NEW(sceneId, selfId)
	--x999995_NotifyTip( sceneId, selfId, "nIndex£º"..nIndex)
	if x999995_VipValue[nVIPLevel] == nil then
		return 0
	end
	local nCheck = 0;
	for i = 1,getn(x999995_VipValue[nVIPLevel]) do
		if x999995_VipValue[nVIPLevel][i] == nIndex then
			nCheck = 1;
			break;
		end
	end
	return nCheck
end
--**********************************
--´ò¿ªVIP×¨Êô¿Í·þ
--**********************************
function x999995_VIPZhuanShuGM(sceneId,selfId)
	x999995_NotifyTip( sceneId, selfId, "x999995_VIPZhuanShuGM")
	return
end
--**********************************
--¹¦ÄÜ°´Å¥ÏìÓ¦Âß¼­
--**********************************
function x999995_OnUseVIP(sceneId,selfId,nVipIndex)
	if nVipIndex < 1 or nVipIndex > x999995_MaxFuncIndex then
		return
	end
	if x999995_CheckVIPPower(sceneId,selfId,nVipIndex) ~= 1 then --ºËÊµVIPÈ¨ÏÞ
		x999995_NotifyTip( sceneId, selfId, "Thñc xin l²i, các hÕ c¤p hi®n tÕi không th¬ sØ døng chÑc nång này.")
		return
	end
	if IsTeamFollow( sceneId, selfId ) == 1 then --ÊÇ²»ÊÇ×é¶Ó¸úËæ
		x999995_NotifyTip( sceneId, selfId, "#{VIPTQ_110908_23}")
		return
	end
	if LuaFnIsStalling( sceneId, selfId ) == 1 then --ÊÇ²»ÊÇ°ÚÌ¯
		x999995_NotifyTip( sceneId, selfId, "#{VIPTQ_110908_25}")
		return
	end
	if IsHaveMission(sceneId,selfId,4021) > 0 then --äîÔË
		x999995_NotifyTip( sceneId, selfId, "#{VIPTQ_110908_23}")
		return
	end
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVIPLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--local nVIPLevel = LuaFnGetAccoutVipLevel(sceneId,selfId)
	if nVipIndex == 1 then 
		x999995_NotifyTip( sceneId, selfId, "#{VIPTQ_110908_90}")
		DispatchNoNpcShopItem( sceneId, selfId, x999995_g_PetShop );
	elseif nVipIndex == 2 then
		x999995_NotifyTip( sceneId, selfId, "Thành công m· ngân kh¯ trên ngß¶i, hi®n tÕi bÕn là VIP"..nVIPLevel.."#HC¤p, tháng này có th¬ vô hÕn s¯ l¥n nh§n ðßþc chÑc nång ngân kh¯ trên ngß¶i ð£c quy«n phøc vø.")
		BankBegin(sceneId, selfId, selfId);
	elseif nVipIndex == 3 then --×¨ÊôìÅ×°
		CallScriptFunction(900021, "OpenVIP_Dress",sceneId,selfId)
	elseif nVipIndex == 4 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 0 )
			UICommand_AddInt( sceneId, selfId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 89263301 )
	elseif nVipIndex == 5 then --×°±¸ÐÞÀí
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, -1 )
			UICommand_AddInt( sceneId, -1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 19810313 )
	elseif nVipIndex == 6 then --Ôö¼ÓÐÞÀí´ÎÊý
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,-1)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1004)
	elseif nVipIndex == 7 then --ËæÉíÉñÆ÷ÐÞÀí
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, -1 )
			UICommand_AddInt( sceneId, -1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 101526358 )
		return
	elseif nVipIndex == 8 then --ËæÉíË«±¶¾­Ñé´¦Àí
		local nCurHave = DEGetFreeTime(sceneId, selfId)
		nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
		if nCurHave <= 0 then 
			x999995_NotifyTip( sceneId, selfId, "#{GJYLK_120517_27}" )
			return
		end
		-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
		local nTrueTime = nCurHave;
		if nTrueTime < 0 then 
			nTrueTime = 0
		end
		--¶³½á½â¶³Ë«±¶Ê±¼ä
		if DEIsLock(sceneId, selfId) > 0 then
			x999995_OnClodDoubleTime(sceneId,selfId,selfId)
		else
			x999995_OnClodDoubleTime(sceneId,selfId,selfId)
		end
	elseif nVipIndex == 9 then --ËæÉíÎä»êÐÞÀí
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,-1)
	        UICommand_AddInt(sceneId,3)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090721)
--		x999995_NotifyTip( sceneId, selfId, "ËæÉíÎä»êÐÞÀíÔÝ²»¿ª·Å£¬¾´ÇëÆÚ´ý£¡")
		return
	elseif nVipIndex == 10 then --ËæÉíÒ×ÈÝ¸ó
		CallScriptFunction(900028, "OpenShopDresser",sceneId,selfId)
		return
	elseif nVipIndex == 11 then
		
		DispatchUICommand( sceneId, selfId, 98760001 )
	end
--	x999995_NotifyTip( sceneId, selfId, "x999995_OnUseVIP "..nVipIndex)
	return
end
--**********************************
--¶³½á½â¶³Ë«±¶Ê±¼ä
--**********************************
function x999995_OnClodDoubleTime(sceneId,selfId,nTargetID,nTime)
	if selfId ~= nTargetID then
		return
	end
	local nCurHave = DEGetFreeTime(sceneId, selfId)
	nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
	if nCurHave <= 0 then 
		x999995_NotifyTip( sceneId, selfId, "#{GJYLK_120517_27}" )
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
		x999995_NotifyTip( sceneId, selfId, "Các hÕ ðã thành công giäi ðông"..tostring(floor(nTrueTime/60)).."phút g¤p ðôi th¶i gian." )
		SendDoubleExpToClient(sceneId,selfId)
	else
		--¶³½á×´Ì¬
		DESetLock(sceneId, selfId, 1)
		x999995_NotifyTip( sceneId, selfId, "Các hÕ ðã thành công ðóng bång" .. tostring(floor(nTrueTime/60)) .. "phút g¤p ðôi th¶i gian." )
		-- Í¬²½Êý¾Ýµ½¿Í»§¶Ë
		SendDoubleExpToClient(sceneId,selfId)
	end
end
--**********************************
--´ò¿ªVIPÌØÈ¨°´Å¥
--**********************************
function x999995_OpenLayout(sceneId, selfId)
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	--BroadMsgByChatPipe( sceneId, selfId, VIPPOINT, 4 )
	if VIPPOINT == nil then
		SetMissionData(sceneId,selfId,VIP_POINT,0)
	end
	local VIPLEVEL= x999995_GetVIPMsg_NEW(sceneId, selfId,VIPPOINT)
	--BroadMsgByChatPipe( sceneId, selfId, VIPLEVEL, 4 )
	if VIPLEVEL < 1  then
	    x999995_NotifyTip( sceneId, selfId, "Thñc xin l²i, bÕn không phäi VIP hµi viên, n½i này tÕm th¶i không th¬ cung c¤p phøc vø!")
		return
	end
--    BeginUICommand( sceneId )
--		UICommand_AddInt( sceneId, 3 )
--		UICommand_AddString( sceneId, "AAA")
--	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 1000000017 )
end
--**********************************
--Ôª±¦ÏûºÄ
--**********************************
function x999995_CostYuanBao(sceneId,selfId,nYuanBao)
	if nYuanBao == 0 then
	    return
	end
	--2019-8-3 09:56:11 åÐÒ£Öµ»ñÈ¡
	if nYuanBao >= GMDATA_YUANBAO_TO_XIAOYAOZHI then
		local nGetXiaoYaoZhi = floor(nYuanBao/GMDATA_YUANBAO_TO_XIAOYAOZHI)
		XiaoYaoZhi(sceneId,selfId,0,nGetXiaoYaoZhi);
	end
end
--**********************************
--Ôö¼ÓVIPµã[ÐÂ]
--ÕâÀï¿ªÊ¼¼ÇÂ¼µÄÊÇÔª±¦Ïû·ÑÊýÁ¿
--2019-10-25 23:55:36 ·ÏÆúÏû·Ñ½Ó¿Ú´Ë´¦¸ÄÎª¶Ò»»ËùµÃ
--**********************************
function x999995_AddVIPPointNew(sceneId, selfId ,nYuanBao)
	if nYuanBao == 0 then
	    return
	end
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)--»ñÈ¡ÒÑÓÐµÄVIPµãÊý
	VIPPOINT = VIPPOINT + nYuanBao
	if VIPPOINT > 999999999 then
	    VIPPOINT = 999999999
	end
	local VIPLEVEL,VIPPOINT = x999995_GetVIPMsg_NEW(sceneId, selfId , VIPPOINT) --»ñÈ¡VIPµÈ¼¶
	if VIPLEVEL == 0 then
		SetMissionData(sceneId,selfId,VIP_POINT,VIPPOINT)
		return
	else
		if VIPPOINT < x999995_VIP_POINTMSG[VIPLEVEL][2] then
			local ret = x999995_VIP_POINTMSG[VIPLEVEL][2] - VIPPOINT
			SetMissionData(sceneId,selfId,VIP_POINT,VIPPOINT)
			return
		else
			SetMissionData(sceneId,selfId,VIP_POINT,VIPPOINT)
			if VIPLEVEL == 9 then  --¹«¸æÌ«¶à£¬Èç¹ûµÈ¼¶9¼¶ÁË£¬¾Í²»ÔÙ·¢¹«¸æÁË
				return
			end
			if VIPLEVEL <= 8 then
				VIPLEVEL = VIPLEVEL + 1 --×î¸ßµÈ¼¶Îª9¼¶
			end 
			local message = format("#G#{_INFOUSR%s}#HC¤p VIP tång lên ðªn"..tostring(VIPLEVEL).."C¤p! T× nay v« sau ðÕt ðßþc càng thêm phong phú vip ð£c quy«n! Nhßþng chúng ta cùng nhau chúc m×ng h¡n!", GetName( sceneId, selfId ));
			if (message ~= nil) then
				BroadMsgByChatPipe( sceneId, selfId, message, 4 )
			end
			return
		end
	end
end
--**********************************
--Ôö¼ÓVIPµã£¬°üÀ¨¸üÐÂ
--**********************************
function x999995_AddVIPPoint(sceneId, selfId ,nYuanBao)
	if sceneId ~= nil then --ÆÁ±Îº¯Êý
		return
	end
	if nYuanBao == 0 then
	    return
	end
	local VIPLEVEL,VIPPOINT = x999995_GetVIPMsg_NEW(sceneId, selfId) --[BUG 112] ÐÞÕýVIPµÈ¼¶»ñÈ¡
	VIPPOINT = VIPPOINT + floor((nYuanBao/10))
	if VIPPOINT > 99999999 then
	    VIPPOINT = 99999999 --ËäËµÄÑÒÔÆó¼°£¬µ«ÊÇÒ²ÒªÐ´ÉÏ
	end
	local nFirstLevel = 0
	if VIPLEVEL == 0 then
		local VIPLEVEL = x999995_GetVIPMsg_NEW(sceneId, selfId , VIPPOINT)
		if VIPLEVEL == 0 then --ÕâÀï¾Í²»ÓÃÌáÊ¾ÁË£¬intÓÐµã¼ÆËãÆ«²î
		    return
		end
		x999995_NotifyTip( sceneId, selfId,"Chúc m×ng bÕn thành công tr· thành VIP"..tostring(VIPLEVEL).."c¤p")
		x999995_NotifyTip( sceneId, selfId,"Cäm tÕ bÕn ð¯i v¾i ðÕi lñc h² trþ!")
		SetMissionData(sceneId,selfId,VIP_POINT,VIPPOINT)
		return
	else
		if VIPPOINT < x999995_VIP_POINTMSG[VIPLEVEL][2] then
			local ret = x999995_VIP_POINTMSG[VIPLEVEL][2] - VIPPOINT
			x999995_NotifyTip( sceneId, selfId, "Chúc m×ng các hÕ, VIP cüa ngß½i ði¬m s¯ tång r°i"..tostring(floor((nYuanBao/10))).."Ði¬m, khoäng cách c¤p tiªp theo còn kém"..tostring(ret).."Ði¬m còn mu¯n tiªp tøc c¯ g¡ng!")
			SetMissionData(sceneId,selfId,VIP_POINT,VIPPOINT)
			return
		else
			x999995_NotifyTip( sceneId, selfId, "Chúc m×ng các hÕ, VIP cüa ngß½i ði¬m s¯ tång r°i"..tostring(floor((nYuanBao/10))).."Ði¬m! c¤p VIP cüa bÕn ð°ng th¶i t¾i"..tostring(VIPLEVEL + 1).."c¤p")
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
			
			if VIPLEVEL == 9 then  --¹«¸æÌ«¶à£¬Èç¹ûµÈ¼¶9¼¶ÁË£¬¾Í²»ÔÙ·¢¹«¸æÁË
				return
			end
			SetMissionData(sceneId,selfId,VIP_POINT,VIPPOINT)
			if VIPLEVEL <= 8 then
				VIPLEVEL = VIPLEVEL + 1 --×î¸ßµÈ¼¶Îª9¼¶
			end 
			local message = format("#G#{_INFOUSR%s}#HC¤p VIP tång lên ðªn"..tostring(VIPLEVEL).."C¤p! T× nay v« sau ðÕt ðßþc càng thêm phong phú vip ð£c quy«n! Nhßþng chúng ta cùng nhau chúc m×ng h¡n!", GetName( sceneId, selfId ));
			if (message ~= nil) then
				BroadMsgByChatPipe( sceneId, selfId, message, 4 )
			end
			return
		end
	end
end

--**********************************
--»ñÈ¡VIPµãÊý¶ÔÓ¦VIP¼¶±ð±í
--**********************************
function x999995_GetVIPMsg_NEW(sceneId, selfId , VIPPOINT)
	--ret viplevel point
	if VIPPOINT == nil then
		VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	end
	if VIPPOINT == nil then
		SetMissionData(sceneId,selfId,VIP_POINT,0)
	end
    if VIPPOINT == 0 then
	    return 0,0
	end
	if VIPPOINT > 0 and VIPPOINT <= 100 then
	    return 1,VIPPOINT
	end
	if VIPPOINT > 100 and VIPPOINT <= 200 then
	    return 2,VIPPOINT
	end
	if VIPPOINT > 200 and VIPPOINT <= 300 then
	    return 3,VIPPOINT
	end
	if VIPPOINT > 300 and VIPPOINT <= 400 then
	    return 4,VIPPOINT
	end
	if VIPPOINT > 400 and VIPPOINT <= 500 then
	    return 5,VIPPOINT
	end
	if VIPPOINT > 500 and VIPPOINT <= 600 then
	    return 6,VIPPOINT
	end
	if VIPPOINT > 600 and VIPPOINT <= 700 then
	    return 7,VIPPOINT
	end
	if VIPPOINT > 700 and VIPPOINT <= 999 then --[BUG 153]·¶Î§ÒÅÂ©
	    return 8,VIPPOINT
	end
	if VIPPOINT >= 1000 then
	    return 9,VIPPOINT
	end
end
--**********************************
--ÆÁÄ»ÖÐÐÄÐÑÄ¿ÌáÊ¾
--**********************************
function x999995_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end