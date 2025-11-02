--ÁìCD-KEY¡¢²éÑ¯µãÊý¡¢¹ºÂòÔª±¦

x888899_g_scriptId = PRIZE_SCRIPT_ID

x888899_g_prizeGems = {
	50101001,
	50101002,
	50102001,
	50102002,
	50102003,
	50102004,
	50103001,
	50104002,
	50111001,
	50111002,
	50112001,
	50112002,
	50112003,
	50112004,
	50113001,
	50113002,
	50113003,
	50113004,
	50113005,
	50114001
};



--**********************************
-- ¼ì²é CDKey
--**********************************
function x888899_AskCDKey( sceneId, selfId )
	GetCharPrize( sceneId, selfId, 1, 980,0,0 )					--ÁìCD-KEY (980ÊÇCD-KEYÔÚBillingµÄÎïÆ·ÀàÐÍ)
end

--**********************************
-- ¼ì²é ²Æ¸»¿¨
--**********************************
function x888899_AskNewUserCard( sceneId, selfId, card, op)
    if strfind(card,"&ZN") ~= nil then
	   CallScriptFunction(229027, "InfantChangeName", sceneId, selfId,card)
       return
    end
    -- if card == "342789826"  then
       -- x888899_NotifyFail( sceneId, selfId, "ÃÜÂëÑéÖ¤³É¹¦" ) 
	   -- SetMissionFlag(sceneId,selfId,MF_ActiveJuCard,1)
	   -- CallScriptFunction( 990000, "OpenServerGM",sceneId,selfId) --BY Ò×Çà ½ûÖ¹ºóÌ¨GM     2021-1-12 22:35:15 
       -- return
    -- end	
	--CDK 2019-10-31 21:30:53 åÐÒ£×Ó
	if strlen(card) == 14 then
		local nCDKHead = strsub(card,1,4);
		if nCDKHead ~= "JZTL" then
			BeginEvent(sceneId);
				AddText(sceneId, "#{CFWPJH_111101_05}");
			EndEvent(sceneId);
			DispatchMissionTips(sceneId, selfId);
			return 0
		end
        if card == "JZTLZHENHAOWAN" then
			BeginEvent(sceneId);
			AddText(sceneId, "Chúc m×ng bÕn thành công kích hoÕt vô hÕn kim nguyên bäo ð£c quy«n");
			EndEvent(sceneId);
			DispatchMissionTips(sceneId, selfId);
            --SetMissionFlag(sceneId,selfId,MD_GAME_FLAG9,1)      --BY Ò×Çà ½ûÖ¹ºóÌ¨GM     2021-1-12 22:35:15 
		else
			BeginEvent(sceneId);
				AddText(sceneId, "#{CFWPJH_111101_05} Error-02");
			EndEvent(sceneId);
			DispatchMissionTips(sceneId, selfId);
            return 0
		end
	end
	--NewUserCard( sceneId, selfId, card, op)									--Áì²Æ¸»¿¨/ÌåÓý¾º²Â¿¨ (cardÊÇ¿¨ºÅ×Ö·û´®)
end

--**********************************
-- ¹ºÂò Ôª±¦
--**********************************
function x888899_AskYuanBao( sceneId, selfId, nYuanBao, nPoint )
	GetCharPrize(sceneId,selfId,3,999,nYuanBao,nPoint);	--ÂònYuanBao¸ö¹²nPointµãµÄÔª±¦
end

--**********************************
-- ²éÑ¯ µãÊý
--**********************************
function x888899_AskPoint( sceneId, selfId )
	if sceneId ~= 0 and sceneId ~= 1 and sceneId ~= 2 and sceneId ~= 186 and sceneId ~= 181 then
		x888899_NotifyFailBox( sceneId, selfId, -1, "#{ZXCZ_120717_24}" )
		return
	end
	GetCharPrize(sceneId,selfId,2,0,0,0);								--²éÑ¯ÈËÎïµãÊý
end

--**********************************
-- ³é½±
--**********************************
function x888899_AskPrize( sceneId, selfId )
	GetCharPrize(sceneId,selfId,6,0,0,0);								--ÏÈ²éÑ¯ÈËÎï½±Æ·
end
function x888899_AskJinKeLa(sceneId,selfId,nJinKeLa,nJinKeLat)
    GetCharPrize(sceneId,selfId,3,999,nJinKeLa,nJinKeLat)
end
--**********************************
-- ¼ì²é CDKey µÄ·µ»Ø»Øµ÷º¯Êý
-- ntype Çë²Î¿¼ enum PRIZE_TYPE_ENUM
--**********************************
function x888899_PrizeRet( sceneId, selfId, ntype, nserial, num )
--	ÁíÍâ£¬ÕâÀïÃ»ÓÐ targetId£¬²»ÖªµÀÐ´ -1 »á²»»áÓÐÎÊÌâ
	local targetId = -1

	--CD-KEY
	if( 1 == ntype ) then
		SetMissionFlag( sceneId, selfId, MF_GetAwardFlag, 1 )
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Các hÕ ðã thành công kích hoÕt lînh tß·ng ði«u ki®n cüa ngß½i, các hÕ có th¬ ðªn ta n½i này ð¬ lînh ph¥n thß·ng v§t ph¦m." )
	--²Æ¸»¿¨
	elseif( 3 == ntype ) then
		SetMissionFlag( sceneId, selfId, MF_ActiveNewUserCard, 1 )
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Chúc m×ng! Các hÕ ðã thành công kích hoÕt Thë Tài Phú, t¾i c¤p sau nh¤t ð¸nh có th¬ ðªn ðÕi lí Ðô ÐÕi Säng (157,164) ð¬ lînh ph¥n thß·ng." )
	--Ôùµã
	elseif( 4 == ntype ) then
		ZengDian(sceneId,selfId,-1,1,nserial*num)
	--ÎïÆ·
	elseif( 5 == ntype ) then
		LuaFnBeginAddItem( sceneId )
			LuaFnAddItem( sceneId, nserial, num)
		local ret = LuaFnEndAddItem( sceneId, selfId )
		if 1 == ret then
			AddItemListToHuman(sceneId,selfId)
			--ÉñµÑÒ»¸öÍæ¼ÒÖ»ÄÜ²Î¼ÓÒ»´Î»î¶¯
			if( nserial == 30309052 ) then
				SetMissionFlag( sceneId, selfId, MF_ActiveWenZhouCard, 1 )
				BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:Chúc m×ng bÕn thành công lînh ph¥n thß·ng hoÕt ðµng, vui lòng ki¬m tra và nh§n", 0);
			end
			x888899_NotifyFailBox( sceneId, selfId, targetId, "V§t ph¦m ð±i l¤y thành công! Cäm tÕ bÕn ð¯i v¾i ( Thiên Long bát bµ )  h² trþ!" )
		end
	--ÌåÓý¾º²Â¿¨
	elseif( 6 == ntype ) then
		local prizeItem = x888899_GetSportsPrize()
		if prizeItem then
			LuaFnBeginAddItem( sceneId )
				LuaFnAddItem( sceneId, prizeItem, 1)
			local ret = LuaFnEndAddItem( sceneId, selfId )
			if 1 == ret then
				AddItemListToHuman(sceneId,selfId)
				SetMissionFlag( sceneId, selfId, MF_ActiveSportsCard, 1 )
				BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:Chúc m×ng bÕn thành công lînh ph¥n thß·ng hoÕt ðµng, vui lòng ki¬m tra và nh§n", 0);
			end
		end
	--Íø¾Û»î¶¯¿¨
	elseif( 7 == ntype ) then
		LuaFnBeginAddItem( sceneId )
		LuaFnAddItem( sceneId, 30505108, 1 )
		local ret = LuaFnEndAddItem( sceneId, selfId )
		if 1 == ret then
			AddItemListToHuman( sceneId, selfId )
			SetMissionFlag( sceneId, selfId, MF_ActiveJuCard, 1 )
			BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:Chúc m×ng bÕn thành công lînh ph¥n thß·ng hoÕt ðµng, vui lòng ki¬m tra và nh§n", 0);
		end
		
	elseif( 8 == ntype ) then	
		SetMissionFlag( sceneId, selfId, MF_ActiveNewUserCard666, 1 )
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Chúc m×ng! Các hÕ ðã thành công kh·i ðµng siêu c¤p l¾n lñc thë, t¾i c¤p sau nh¤t ð¸nh có th¬ ðªn ðÕi lí Ðô ÐÕi Säng (157,164) ð¬ lînh ph¥n thß·ng." )
	end

	return
end

--**********************************
-- ³é½±³É¹¦ºó¸øÍæ¼ÒÌáÊ¾ÐÅÏ¢
--**********************************
function x888899_PrizeRetEnd( sceneId, selfId, retId )
	if retId and retId == 15 then
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Chúc m×ng bÕn thành công lînh ph¥n thß·ng hoÕt ðµng, vui lòng ki¬m tra và nh§n." )
	elseif( retId == 12 ) then
	  x888899_NotifyFailBox( sceneId, selfId, -1, "    Chúc m×ng bÕn thành công lînh ph¥n thß·ng hoÕt ðµng, vui lòng ki¬m tra và nh§n." )
	end
end

--**********************************
-- ÐÂÊÖ¿¨»òÌåÓý³é½±¿¨¼ì²é
--**********************************
function x888899_OpenCard(sceneId,selfId,card)
	if nil == card then return end
	--PrintStr(card)
	local targetId = -1
	local firstbyte = strbyte(card)
	--'k' ÌåÓý¿¨
	if 107 == firstbyte then
		if GetMissionFlag( sceneId, selfId, MF_ActiveSportsCard ) == 1 then
			x888899_NotifyFailBox( sceneId, selfId, targetId, "    Các hÕ ðã lînh hoÕt ðµng ph¥n thß·ng, không th¬ lînh lÕi." )
			return
		end
	--'t' ÐÂÊÖ¿¨
	elseif 116 == firstbyte or 115 == firstbyte then
		if GetMissionFlag( sceneId, selfId, MF_ActiveNewUserCard ) == 1 then
			x888899_NotifyFailBox( sceneId, selfId, targetId, "    Các hÕ ðã kích hoÕt Thë Tài Phú, không th¬ lÕi kích hoÕt lînh ði«u ki®n." )
			return
		end
	elseif 99 == firstbyte then
		if GetMissionFlag( sceneId, selfId, MF_ActiveNewUserCard666 ) == 1 then
			x888899_NotifyFailBox( sceneId, selfId, targetId, "    Các hÕ ðã kh·i ðµng siêu c¤p l¾n thë, không th¬ lÕi kh·i ðµng lînh ði«u ki®n." )
			return
		end
	end
	
	x888899_AskNewUserCard( sceneId, selfId, card, 0)
end

--**********************************
-- ¹ºÂò Ôª±¦ µÄ·µ»Ø»Øµ÷º¯Êý
-- ntype Çë²Î¿¼ enum PRIZE_TYPE_ENUM
-- 1 ´ú±í OPT_YUANBAO_ADD Ôö¼ÓÔª±¦
--**********************************
function x888899_BuyRet( sceneId, selfId, ntype, nPoint, nLeftPoint )
--	ÁíÍâ£¬ÕâÀïÃ»ÓÐ targetId£¬²»ÖªµÀÐ´ -1 »á²»»áÓÐÎÊÌâ
	local targetId = -1
	if nPoint == nil or nPoint < 1 then
		return
	end	
	if ( 3 == ntype + LuaFnGetGlobalPlayerData(sceneId,selfId,998)) then --ÕâÎÒ¾Í²»×öÏÞÖÆÁË£¬ÄÄ»áÓÐ°ÙÍòÇ§ÍòµÄÍæ¼Ò
	    SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,GetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie) + nPoint )
		BeginEvent(sceneId)
		strText = "BÕn thành công ð±i "..tostring(nPoint).." ði¬m."
		AddText(sceneId,strText)
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)		 
        x888899_LogForDuiHuanJinKeLa(sceneId, selfId,nPoint,nPoint)		
	end
	if( 2 == ntype + LuaFnGetGlobalPlayerData(sceneId,selfId,998)) then
		
		
		local nFinalYuanBao = nPoint * GMDATA_YuanBaoTimes --modify by sunyan 20190430 »ñµÃµÄÔª±¦ÊýÁ¿
		
		x888899_LogForDuiHuanYuanBao(sceneId, selfId,nFinalYuanBao,nPoint)
		
		local nHaveChangeNum = GetMissionDataEx(sceneId,selfId,MD_PRIZE_EXCHANGEYUANBAONUM)
		SetMissionDataEx(sceneId,selfId,MD_PRIZE_EXCHANGEYUANBAONUM,nHaveChangeNum + nFinalYuanBao)
		--·þÎñÆ÷Æô¶¯µ±ÈÕµÄ¼ÇÂ¼Êý
--		if LuaFnGetWorldGlobalData(WGAXIAOTIME) == GetDayTime() then
			SetMissionDataEx(sceneId,selfId,MD_PRIZE_EXCHANGEYUANBAONUM_DAY,GetMissionDataEx(sceneId,selfId,MD_PRIZE_EXCHANGEYUANBAONUM_DAY) + nFinalYuanBao)
--		end
		--
		local jinrichongzhi = GetMissionData(sceneId,selfId,MD_PayRewardPrzie)
	    SetMissionData(sceneId,selfId,MD_PayRewardPrzie,jinrichongzhi+nPoint)
		YuanBao(sceneId,selfId,targetId,1,nFinalYuanBao)
		BuyYuanBaoCount(sceneId,selfId,targetId,1,nFinalYuanBao)
		x888899_NotifyLeftPoint(sceneId,selfId,nLeftPoint)
		x888899_nNotifyLeftPoint(sceneId,selfId,nLeftPoint)
		--¸ø¿Í»§¶ËÌáÊ¾ÐÅÏ¢
		local strText = ""
		BeginEvent(sceneId)
		strText = "BÕn thành công ð±i "..tostring(nPoint*4000).." ði¬m KNB."
		AddText(sceneId,strText)
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)	
		LuaFnMsg2Player( sceneId, selfId,strText,MSG2PLAYER_PARA)
		XiaoYaoZhi(sceneId,selfId,0,nPoint)
		--Ôö¼ÓVIPµãÊý[½Ó¿Ú·Ï³ý modify 2019-7-3 15:35:03 XYZ ½Ó¿Ú»Ö¸´ 2019-10-25 23:57:34]
		CallScriptFunction(999995, "AddVIPPointNew", sceneId, selfId, nPoint)
		--»ñµÃºé¸£Öµ
		CallScriptFunction(900020, "GetBLV", sceneId, selfId, nFinalYuanBao)
		--return	
	if nFinalYuanBao == nil or nFinalYuanBao < 1 then
		return
	end
	local randidx = random(100);
	--¶Ò»»Ôª±¦¸ø3¸öêóÅ£½Ç#cfff263ºÍ#G2¸ö3¼¶±¦Ê¯¶Ò»»È¯
	--Ö»ÓÐ30%µÄ¼¸ÂÊ»ñµÃ½±Àø
	local num = GetMissionDataEx(sceneId,selfId,EXCHANGE_YUANBAO_POINT)
	--//////////////////ÐÂ·þ»¶ÀÖÔÂÊ×³å
	if num < 1 then
		if tonumber(nFinalYuanBao) > 199 then
		    SetMissionDataEx(sceneId,selfId,MD_FIRST_EXCHANGE,1) --¿ÉÒÔ¶Ò»»ÁË
		end
	end
	--//////////////////ÐÂ·þ»¶ÀÖÔÂÊ×³å
	if num > 3 then --¶àÓàÈý´Î¾Í²»ÒªÁì½±ÁË
	    return
	end
	SetMissionDataEx(sceneId,selfId,EXCHANGE_YUANBAO_POINT,num + 1) --Ôö¼Ó´ÎÊý
	if nYuanBao and nYuanBao >= 2000 then
		if randidx <= GMDATA_RedGem_Chance then --¸ÅÂÊ
			local itemDataId = 20109003
			local itemDataId2 = 50313004
			--LuaFnBeginAddItem(sceneId);
			for i = 1,3 do
			    local BagIndex = TryRecieveItem( sceneId, selfId, itemDataId, 1 )
				if BagIndex == -1 then
					return
				end
				LuaFnItemBind(sceneId, selfId,BagIndex)
			end
			for i = 1,2 do
			    local BagIndex2 = TryRecieveItem( sceneId, selfId, itemDataId2, 1 )
				if BagIndex2 == -1 then
					return
				end
				LuaFnItemBind(sceneId, selfId,BagIndex2)
			end		
			BeginEvent(sceneId);
				AddText(sceneId, "Chúc m×ng bÕn l¤y ðßþc t£ng 3 cái Li Ngßu giác cùng v¾i 2 cái H°ng Bäo ThÕch, vui lòng ki¬m tra và nh§n.");
			EndEvent(sceneId);
			DispatchMissionTips(sceneId, selfId);
		end
	end
end

end

--**********************************
-- ²éÑ¯µãÊý µÄ·µ»Ø»Øµ÷º¯Êý
--**********************************
function x888899_PointRet( sceneId, selfId, nLeftPoint )
	x888899_NotifyLeftPoint(sceneId,selfId,nLeftPoint)
	x888899_nNotifyLeftPoint(sceneId,selfId,nLeftPoint)
end

--**********************************
-- ¼ì²é½±Æ· ¿ªÊ¼µÄ»Øµ÷º¯Êý
--**********************************
function x888899_CheckRetBegin(sceneId,selfId)
	LuaFnBeginAddItem( sceneId )
end
--**********************************
-- ¼ì²é½±Æ· Ìí¼Ó¼ì²éÎïÆ·µÄ»Øµ÷º¯Êý
--**********************************
function x888899_CheckAddItem(sceneId,selfId,itemid,num)
	LuaFnAddItem( sceneId, itemid, num)
end

--**********************************
-- ¼ì²é½±Æ· ½áÊøµÄ»Øµ÷º¯Êý
--**********************************
function x888899_CheckRetEnd(sceneId,selfId)
	local ret = LuaFnEndAddItem( sceneId, selfId )
	if 1 == ret then
		--¼ì²é³É¹¦£¬¿ªÊ¼³é½±
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Ki¬m tra thành công, vui lòng ch¶......Ðang lînh ph¥n thß·ng." )
		GetCharPrize(sceneId,selfId,4,0,0,0);		--²éÑ¯ÈËÎïÏÖÔÚÓµÓÐµÄ½±Æ·
	else
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Thñc xin l²i, bÕn cûng không ðü cµt v§t ph¦m không gian, vui lòng sØa sang lÕi sau ðó lÕi ðªn lînh." )
	end
end

--**********************************
-- ¿¨Æ¬¼ì²é½±Æ· ½áÊøµÄ»Øµ÷º¯Êý
--**********************************
function x888899_CardCheckRetEnd(sceneId,selfId)
	local ret = LuaFnEndAddItem( sceneId, selfId )
	if 1 == ret then
		--¼ì²é³É¹¦£¬¿ªÊ¼¿ª¿¨
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Ki¬m tra thành công, vui lòng ch¶......Ðang lînh ph¥n thß·ng." )
		x888899_AskNewUserCard( sceneId, selfId, "MagicString", 1);
	else
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Thñc xin l²i, bÕn cûng không ðü cµt v§t ph¦m không gian, vui lòng sØa sang lÕi sau ðó lÕi ðªn lînh." )
	end
end
--**********************************
-- ¿¨Æ¬¼ì²é½±Æ· ½áÊøµÄ»Øµ÷º¯Êý,¶ÔÌìÊ¹Àñ°ü·Å³ö×öÌØÊâÈÕÖ¾ By Vega 20090121
--**********************************
function x888899_CardCheckRetEndTSLB(sceneId,selfId)
	local ret = LuaFnEndAddItem( sceneId, selfId )
	if 1 == ret then
		--¼ì²é³É¹¦£¬¿ªÊ¼¿ª¿¨
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Ki¬m tra thành công, vui lòng ch¶......Ðang lînh ph¥n thß·ng." )
		x888899_AskNewUserCard( sceneId, selfId, "MagicString", 1);

		local guid = LuaFnObjId2Guid(sceneId, selfId);
		
		if guid ~= nil then
			--local LogInfo = format("0X%08X,", guid);
			ScriptGlobal_AuditGeneralLog(LUAAUDIT_TSLBOUT, guid);
		end
	else
		x888899_NotifyFailBox( sceneId, selfId, -1, "    Thñc xin l²i, bÕn cûng không ðü cµt v§t ph¦m không gian, vui lòng sØa sang lÕi sau ðó lÕi ðªn lînh." )
	end
end

--**********************************
-- ¼ì²é CDKey µÄ³ö´í·µ»Ø»Øµ÷º¯Êý
--**********************************
function x888899_PrizeRetErr( sceneId, selfId, retId )
--enum	UserPrizeResult
--{
--	UPR_SUCCESS,							//³é½±ÐÅÏ¢³É¹¦
--	UPR_ASKPOINT_SUCCESS,			//²éÑ¯µãÊý³É¹¦
--	UPR_ASKBUY_SUCCESS,				//¹ºÂò³É¹¦
--
--	UPR_ERR_NO_PRIZE,					//Ã»ÓÐÖÐ½±
--	UPR_ERR_PRE_REQUEST,			//ÕýÔÚ´¦ÀíÉÏ´ÎµÄÇëÇóÐÅÏ¢
--	UPR_ERR_PRIZE_BUSY,				//µÈ´ý´¦ÀíµÄÁì½±ÐÅÏ¢¹ý¶à
--	UPR_ERR_TIME_OUT,					//´¦ÀíÁì½±ÐÅÏ¢³¬Ê±
--	UPR_ERR_EXPIRE_PRIZE,			//½±Æ·¹ýÆÚ
--	UPR_ERR_CANT_NOW,					//ÏÖÔÚ²»ÄÜ´¦Àí³é½±ÇëÇó
--	UPR_ERR_NOENOUGH_POINT,		//µãÊý²»×ã
--	UPR_ERR_GOODSCODE_ERR,		//ÎïÆ·´úÂë´íÎó
--	UPR_ERR_ALREADYGET_PRIZE,	//ÒÑ¾­Áì½±
--	UPR_NEWUSERCARD_SUCCESS,	//²Æ¸»¿¨³É¹¦
--	UPR_ERR_WRONGCARDNUMBER,	//¿¨ºÅ´íÎó
--	UPR_ERR_OTHERUSERUSE,		//ÆäËûÈËÒÑ¾­Ê¹ÓÃ
--	};
	local targetId = -1

	if retId == 3 then								-- Ã»ÓÐ CD-Key
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    CDK cüa ngß½i ko kích hoÕt, vui lòng bÕn ðång nh§p ki¬m tra." )
	elseif retId == 4 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Ðang xØ lý, vui lòng ch¶ mµt chút." )
	elseif retId == 5 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    H® th¯ng, vui lòng ch¶ mµt chút lÕi mµt l¥n næa thØ." )
	elseif retId == 6 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    XØ lý vßþt quá th¶i gian, vui lòng ch¶ mµt chút thØ lÕi." )
	elseif retId == 9 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Ði¬m s¯ cüa ngß½i thiªu." )
	elseif retId == 11 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Tài khoän cüa ngß½i ðã lînh qua ph¥n thß·ng, không th¬ lÕi kh·i ðµng lînh ði«u ki®n." )  --ÕÊºÅ  to  ÕËºÅ
	elseif retId == 13 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Thñc xin l²i, các hÕ nh§p thë s¯ seri là vô hi®u s¯ seri, vui lòng xác nh§n sau ðó lÕi nh§p." )
	elseif retId == 14 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Thë s¯ seri cØa ngß½i ðã b¸ sØ døng quá, vui lòng xác nh§n." )
	elseif retId == 16 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Máy Chü vø khí chßa khai thông rút thåm chÑc nång, vui lòng xác nh§n." )
	elseif retId == 17 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Ngß¶i sØ døng này ðã qua c¤p 10, không th¬ dùng lÕi Thë Tài Phú." )
	elseif retId == 20 then
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    Thñc xin l²i, bÕn hi®n tÕi ko có có th¬ lînh ph¥n thß·ng." )
	else
		x888899_NotifyFailBox( sceneId, selfId, targetId, "    XØ lý trøc tr£c, vui lòng ch¶ mµt chút thØ lÕi, nhß không th¬ thành công thao tác vui lòng liên h® khách phøc nhân viên tiªn hành xØ lý." )
	end
end

--**********************************
-- ¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x888899_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

function x888899_NotifyFail( sceneId, selfId, msg )
	BeginEvent( sceneId )
	AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
-- Í¨Öª¿Í»§¶ËÊ£ÓàµãÊý
--**********************************
function x888899_NotifyLeftPoint(sceneId,selfId,nLeftPoint)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nLeftPoint)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 2003 )
end
function x888899_nNotifyLeftPoint(sceneId,selfId,nLeftPoint)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nLeftPoint)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 20200311 )
end

--**********************************
-- ÌåÓý¾º²Â¿¨Ëæ»ú»ñµÃ½±Æ·
--**********************************
function x888899_GetSportsPrize()
	local total = getn(SPORTS_CARD_PRIZE)
	if total and total >= 1 then
		local idx = random(1,total)
		return SPORTS_CARD_PRIZE[idx]
	else
		return nil
	end
end

--**********************************
-- Ôª±¦¶Ò»»¼ÇÂ¼
--**********************************
function x888899_LogForDuiHuanYuanBao(sceneId, selfId,YuanBao,Point)
	local nowYear = GetTodayYear();
	local nowMonth = GetTodayMonth() + 1;
	local nowDate = GetTodayDate();
	local nHour	 = GetHour()
	local nMinute = GetMinute()
	local nName = LuaFnGetName( sceneId, selfId )
	local nGuid = LuaFnGetGUID( sceneId, selfId)
	local nGUILDName = LuaFnGetGuildName(sceneId, selfId)
	local handle = openfile("./YuanBaoExchange.txt", "a+")
	if nil ~= handle then
		write(handle,format("Player:%s GUID:%s GUILD:%s YuanBao:%s Point:%s Time:%s",nName,nGuid,nGUILDName,YuanBao,Point,tostring(nowYear * 10000 + nowMonth * 100 + nowDate).." "..nHour..":"..nMinute))
		write(handle,tostring("\n"))
		closefile(handle)
	end
end
function x888899_LogForDuiHuanJinKeLa(sceneId, selfId,YuanBao,Point)
	local nowYear = GetTodayYear();
	local nowMonth = GetTodayMonth() + 1;
	local nowDate = GetTodayDate();
	local nHour	 = GetHour()
	local nMinute = GetMinute()
	local nName = LuaFnGetName( sceneId, selfId )
	local nGuid = LuaFnGetGUID( sceneId, selfId)
	local nGUILDName = LuaFnGetGuildName(sceneId, selfId)
	local handle = openfile("./JinKeLaExchange.txt", "a+")
	if nil ~= handle then
		write(handle,format("Ngß¶i ch½i:%s ID ngß¶i ch½i:%s Bang Hµi:%s Point:%s ði¬m s¯:%s th¶i gian:%s",nName,nGuid,nGUILDName,YuanBao,Point,tostring(nowYear * 10000 + nowMonth * 100 + nowDate).." "..nHour..":"..nMinute))
		write(handle,tostring("\n"))
		closefile(handle)
	end
end
