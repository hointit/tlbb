--ËÎÁÉ´óÕ½[ÑªÕ½ÑãÃÅ¹Ø]
--Áõ²©
--åĞÒ£×Ó QQ857904341
x502023_g_ScriptId = 502023
x502023_g_ChessBoxID = 40004570
x502023_liangli_wpid = {10415541,10414541,10421541}
x502023_g_LiuBoItem = { 10415541,10414541,10421541 }      ----¶Ò»»µÄÁù²©×°±¸ID,¼ç£¬Íó£¬´ø
x502023_YBcanshu = 10
x502023_JYcanshu = 100000
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x502023_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "#{SLDZ_100805_01}" )
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_02}", 6, 1 )
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_03}", 6, 2 )
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_04}", 6, 3 )
--		AddNumText( sceneId, x502023_g_ScriptId, "»ı·Ö¶Ò»»½±Àø", 6, 4 ) --ÕâÀï¹¦ÄÜºÍ³ÆºÅºÍ×Ü½±Àø³åÍ»
		--ËÎÁÉ³ÆºÅ¶Ò»»
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_05}", 6, 8 )
		--Áù²©×°±¸
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_80}", 6, 5 )
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_81}", 6, 6 )
		--Áù²©×°±¸
		AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_06}", 11, 7 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼şÁĞ±íÑ¡ÖĞÒ»Ïî
--**********************************
function x502023_OnEventRequest( sceneId, selfId, targetId, eventId)
	local Operation = GetNumText()
	if Operation == 1 then --ËÎÁÉ´óÕ½±¨Ãû
		local nWeek = GetTodayWeek()
		if nWeek ~= 2 and nWeek ~= 5 then
			x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_08}" )--Ê±¼ä²»¶Ô
			--return
		end
		local nHour = mod(GetQuarterTime(),100);
		if nHour < 80 or nHour > 82 then
			x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_08}" )--Ê±¼ä²»¶Ô
			--return
		end
		if GetLevel(sceneId,selfId) < 80 then
			x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_09}" )--ÄãµÄµÈ¼¶²»×ã80¼¶£¬Çë¾¡¿ì´ïµ½80¼¶ºóÔÙÀ´²ÎÓë¡£
			return
		end
		local nHasTeam = LuaFnHasTeam(sceneId, selfId);
		if nHasTeam and nHasTeam == 1 then
			x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_10}" )--±¨ÃûÇ°£¬ÇëÏÈÍË³öµ±Ç°¶ÓÎé»òÍÅ¶Ó¡£
			return
		end
		local nHasRide_Two = LuaFnGetDRideFlag(sceneId, selfId);
		if nHasRide_Two and nHasRide_Two == 1 then
			x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_11}" )--±¨ÃûÇ°£¬ÇëÏÈÍË³ö¶àÈËÆï³Ë×´Ì¬¡£
			return
		end
		local nTime = GetMissionDataEx(sceneId,selfId,MD_SONGLIAO_TIME)
		local nToday = GetTime2Day()
		if nToday == nTime then
			x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_12}" )--Äã½ñÌìÒÑ¾­²Î¼Ó¹ıËÎÁÉ´óÕ½
			--return
		end
		if LuaFnGetAvailableItemCount(sceneId, selfId,x502023_g_ChessBoxID) < 1 then
			if LuaFnGetTaskItemBagSpace(sceneId,selfId) < 2 then --ÊÇ²»ÊÇÓĞ×ã¹»µÄ¿Õ¼ä
				x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_13}" )--ÄãµÄÈÎÎñÀ¸¿Õ¼ä²»×ã
				return
			end
			TryRecieveItem(sceneId,selfId,x502023_g_ChessBoxID,1)
			x502023_NotifyFailTips( sceneId, selfId, "#{SLDZ_100805_14}" )--HÄã»ñµÃµÀ¾ß£ºÁù²©ÆåºĞ¡£µÀ¾ß´æ·ÅÔÚÈÎÎñÀ¸¡£
		end
		SetMissionDataEx(sceneId,selfId,MD_SONGLIAO_TIME,nToday)--¼ÇÂ¼ÏÂ½ñÌìµÄÊ±¼ä
		NewWorld(sceneId,selfId,550,random(28,32),random(28,32))--È¥ĞİÏ¢ÊÒÁË
	end
	if Operation == 7 then
		x502023_NotifyFailBox( sceneId, selfId, targetId, "#{SLDZ_100805_07}" )
		return
	end
	if Operation == 5 then
		--Éı¼¶
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId,targetId)
	    EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId, 5020232)
		return
	end
	if Operation == 6 then
		--ÉıĞÇ
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId,targetId)
	    EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId, 5020231)
		return
	end
	if Operation == 2 then  ----------ÁìÈ¡ËÎÁÉ´óÕ½½±Àø£¬Ä¿Ç°ÄÜÁì¾­Ñé£¬ºóÆÚ¼ÓÈë×ø±ê
		x502023_OnSongLiaojiangli( sceneId, selfId, targetId )		
	elseif  GetNumText() == 4 then ----------ËÎÁÉ»ı·Ö»»½±Àø,Ä¿Ç°ÄÜ»»Ôùµã£¬ºóÆÚ¼ÓÈëÄÜ»»³ÆºÅ
		x502023_OnJiFenjiangli( sceneId, selfId, targetId )
	elseif GetNumText() == 3 then
		BeginEvent(sceneId)
--			AddText(sceneId,"¶Ò»»Áù²©×°±¸ĞèÒªÒ»¸ö#G¼¯ÂúÆå×Ó#WµÄÁù²©ÆåºĞ£¡")
--			AddText(sceneId,"¶Ò»»³öµÄ×°±¸ÊôĞÔËæ»ú£¡")
			AddNumText( sceneId, x502023_g_ScriptId, "Ğ±i løc bác Hµ kiên", 6, 101 )
			AddNumText( sceneId, x502023_g_ScriptId, "Ğ±i løc bác Hµ uy¬n", 6, 102 )
			AddNumText( sceneId, x502023_g_ScriptId, "Ğ±i løc bác Yêu ğai", 6, 103 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	elseif GetNumText() == 101 then
		x502023_DuiHuan( sceneId, selfId,targetId ,x502023_g_LiuBoItem[1] )
	elseif GetNumText() == 102 then
		x502023_DuiHuan( sceneId, selfId,targetId ,x502023_g_LiuBoItem[2] )
	elseif GetNumText() == 103 then
		x502023_DuiHuan( sceneId, selfId,targetId ,x502023_g_LiuBoItem[3] )
	end
	--ËÎÁÉ³ÆºÅ¶Ò»»
	if Operation == 8 then
		BeginEvent(sceneId)
			AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_22}", 6, 201 )
			AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_23}", 6, 202 )
			AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_24}", 6, 203 )
			AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_25}", 6, 204 )
			AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_26}", 6, 205 )
			AddNumText( sceneId, x502023_g_ScriptId, "#{SLDZ_100805_224}", 6, 206 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if Operation >= 201 and Operation <= 206 then
		x502023_ExchangeAgname( sceneId, selfId, targetId,Operation )
		return
	end
end
--**********************************
-- ¶Ô»°´°¿ÚĞÅÏ¢ÌáÊ¾
--**********************************
function x502023_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ÆÁÄ»ÖĞ¼äĞÅÏ¢ÌáÊ¾
--**********************************
function x502023_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
--¶Ò»»Áù²©
--**********************************
function x502023_DuiHuan( sceneId, selfId ,targetId, LiuboNum )
	local LiuBoQiHe = LuaFnGetAvailableItemCount(sceneId,selfId,40004570)
	local nChess_A =GetMissionDataEx(sceneId,selfId,MD_CHESS_SONG)
	local nChess_B=GetMissionDataEx(sceneId,selfId,MD_CHESS_LIAO)
	local DaojuNum = LuaFnGetPropertyBagSpace(sceneId, selfId)
	if LiuBoQiHe < 1  then
		x502023_NotifyFailBox( sceneId, selfId,targetId, "#{SLDZ_100805_19}" )
		return
	end
	if DaojuNum < 2 then
		x502023_NotifyFailBox( sceneId, selfId,targetId, "#{SLDZ_100805_20}" )
		return
	end
	if nChess_A ~= 1222225 or nChess_B ~= 1222225 then
		x502023_NotifyFailBox( sceneId, selfId,targetId, "#{SLDZ_100805_19}" )
		return
	end
	DelItem( sceneId, selfId, 40004570, 1 )
	local NewLiuboNum = LiuboNum+random(0,3)
	SetMissionDataEx(sceneId,selfId,MD_CHESS_SONG,0)
	SetMissionDataEx(sceneId,selfId,MD_CHESS_LIAO,0)
	local pos = TryRecieveItem( sceneId, selfId, NewLiuboNum, 1)
	if pos >=0 then
		x502023_NotifyFailBox( sceneId, selfId,targetId, "  Chúc m×ng Các hÕ, Thành công Ğ±i 1 món #G#{_ITEM"..NewLiuboNum.."}#W." )
	end
end
-----------------------Ê¤ÀûÕóÓª½±ÀøÊÂ¼ş---------------------------
function x502023_OnSongLiaojiangli( sceneId, selfId, targetId )
	local sl_paiming = GetMissionDataEx( sceneId, selfId, MD_SONGLIAO_PAIMING) 
	local winner = GetMissionDataEx( sceneId, selfId, MD_SONGLIAOLQ2)  -----ÁìÈ¡½á¹û
	local nowday = GetTime2Day()
	if winner == nowday then
		--x502023_NotifyFailBox( sceneId, selfId, targetId,"ÄãÉÙÀ´ºöÓÆÎÒ£¬ÄãÒÑ¾­Áì¹ı½±ÀøÁË£¬Áì½±ÈÕÆÚÊÇ#G"..winner.."#W£¬ÎÒ¶¼¼Ç×ÅµÄÄØ£¬ÉÙÀ´ºöÓÆÎÒ£¬±ğÒÔÎªÎÒºÃÆÛ¸º£¬Ğ¡º¢Ò»±ßÍæÈ¥")
		--return
	end
	if sl_paiming == 0 then
		x502023_NotifyFailBox( sceneId, selfId, targetId,"#{SLDZ_100805_15}")
		return
	end
	-------------ÏÈÇå¿Õ--------------
	SetMissionDataEx( sceneId, selfId, MD_SONGLIAO_PAIMING,0)
	local curDayTime = GetTime2Day()
	SetMissionDataEx( sceneId, selfId, MD_SONGLIAOLQ2,curDayTime)
	-------------ÏÈ¸ø¾­Ñé--------------
	local GetExp=GetLevel( sceneId, selfId )*x502023_JYcanshu
	LuaFnAddExp( sceneId,selfId,GetExp)
	--Òª¸ø±ğµÄ½±ÀøÔÚÕâÀï¸ø£¬Ó®·½µÄ
	if sl_paiming < 1 or sl_paiming > 3 then
		x502023_NotifyFailBox( sceneId, selfId, targetId,"Thành công Lînh Ph¥n thß·ng")
		return
	end
	-------------------
	if sl_paiming == 1 or  sl_paiming == 2  or  sl_paiming == 3 then
		if x502023_liangli_wpid[sl_paiming]~=nil  then
			local pos = TryRecieveItem(sceneId,selfId, x502023_liangli_wpid[sl_paiming] , 1 )
			if pos >=0 then
				x502023_NotifyFailBox( sceneId, selfId, targetId,"Lînh thành công, ngoài ra nh§n thêm #G[#{_ITEM"..x502023_liangli_wpid[sl_paiming] .."}]#W.")
				local message = format("#WChúc m×ng Ngß¶i ch½i #{_INFOUSR%s} T¯ng liêu ĞÕi chiªn Tr§n ğ¤u ğÕt ğßşc "..str.." L¥n thÑ "..sl_paiming.." Danh #WHäo Thành tích, ĞÕt ğßşc Thêm Ğ£c bi®t Ph¥n thß·ng.", GetName(sceneId, selfId) );
				BroadMsgByChatPipe(sceneId, selfId, message, 4);
				return
			end
		end
	end
	x502023_NotifyFailBox( sceneId, selfId, targetId,"Lînh Ph¥n thß·ng Thành công")
end


-------------------»ı·Ö½±ÀøÊÂ¼ş-----------------
function x502023_OnJiFenjiangli( sceneId, selfId, targetId )
	local jifen = GetMissionDataEx( sceneId, selfId, MD_SONGLIAO_JIFEN)
	local mykill = GetMissionDataEx( sceneId, selfId, MD_SONGLIAOLQ1)
	if mykill == GetTime2Day() then
		x502023_NotifyFailBox( sceneId, selfId, targetId,"#{SLDZ_100805_15}")
		return
	end
	
	if jifen == 0 then
		x502023_NotifyFailBox( sceneId, selfId, targetId,"Ğã Ğ±i xong Ği¬m tích lûy!")
		return
	end
	
	local jiangliyuanbao = jifen*x502023_YBcanshu
	local curDayTime = GetTime2Day()
	SetMissionDataEx( sceneId, selfId, MD_SONGLIAO_JIFEN,0)
	SetMissionDataEx( sceneId, selfId, MD_SONGLIAOLQ1,curDayTime)
	YuanBao(sceneId,selfId,targetId,1,jiangliyuanbao)
	x502023_NotifyFailBox( sceneId, selfId, targetId,"L¥n này t¯ng liêu ĞÕi chiªn, Ği¬m tích lûy cüa bÕn là:"..jifen.." ph¥n #rLînh #G"..jiangliyuanbao.." Kim nguyên bäo #W, Thu§n ti®n L¶i nói, Ph¥n thß·ng ti«n nhi«u ti«n ít Không có m²i quan h® l¾n, Quan tr÷ng Là M÷i ngß¶i Vui ğùa,#GĞùa Vui vë M¾i là Là quan tr÷ng!")
end
--**********************************
--ËÎÁÉ¶Ò»»³ÆºÅ
--**********************************
function x502023_ExchangeAgname( sceneId, selfId, targetId,nIndex )
	nIndex = nIndex - 200
	--ÒÔÏÂ¸ÏÊ±¼ä£¬¿ìĞ´
	if nIndex >= 1 and nIndex <= 5 then
		local nWinTime = GetMissionDataEx(sceneId,selfId,MD_SONGLIAO_WINNUM) --Ê¤Àû´ÎÊı[ĞÂÔö½Ó¿Ú]
		local nNeedWinTime = 0 --ĞèÒªµÄÊ¤Àû´ÎÊı
		if nIndex == 1 then
			nNeedWinTime = 1
		elseif nIndex == 2 then
			nNeedWinTime = 10
		elseif nIndex == 3 then
			nNeedWinTime = 20
		elseif nIndex == 4 then
			nNeedWinTime = 50
		elseif nIndex == 5 then
			nNeedWinTime = 100
		end
		if nWinTime < nNeedWinTime then
			x502023_NotifyFailBox( sceneId, selfId, targetId,"    Các hÕ Còn c¥n t¯ng liêu ĞÕi chiªn ĞÕt ğßşc "..nNeedWinTime.." L¥n Th¡ng lşi m¾i có th¬ ĞÕt ğßşc Danh hi®u Này!")
			return
		end
		local nIsHave = LuaFnCheckIsHaveTitleByIndex(sceneId, selfId,312 + nIndex)
		if nIsHave == 1 then
			x502023_NotifyFailBox( sceneId, selfId, targetId,"    BÕn Ğã Có ğßşc Danh hi®u Này, Không c¥n Lînh LÕi.")
			return
		end
		LuaFnAwardTitleEx(sceneId, selfId,312 + nIndex,-1)
		LuaFnSetCurTitleEx(sceneId,selfId,312 + nIndex)
	end
	--Õğ°Ë·½ÑãÃÅÎŞË«ÌØĞ´
	if nIndex == 6 then
		local nPaiMing = GetMissionDataEx(sceneId,selfId,MD_SONGLIAO_PAIMING)
		if nPaiMing ~= 1 then
			x502023_NotifyFailBox( sceneId, selfId, targetId,"#{SLDZ_100805_221}")
			return
		end
		local nIsHave = LuaFnCheckIsHaveTitleByIndex(sceneId, selfId,377)
		if nIsHave == 1 then
			x502023_NotifyFailBox( sceneId, selfId, targetId,"#{SLDZ_100805_223}")
			return
		end
		LuaFnAwardTitleEx(sceneId, selfId,377,-1)
		LuaFnSetCurTitleEx(sceneId,selfId,377)
		x502023_NotifyFailBox( sceneId, selfId,targetId, "#{SLDZ_100805_222}" )
	end
end