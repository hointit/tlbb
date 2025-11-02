--Áõ½¡Ã÷

--½Å±¾ºÅ
x311002_g_scriptId = 311002

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x311002_g_eventList={}--250036

x311002_g_eventDETime_1 = 0;
x311002_g_eventDETime_2 = 1;
x311002_g_eventDETime_4 = 2;
x311002_g_eventDETime_Lock = 3;
x311002_g_eventDETime_Unlock = 4;
x311002_g_eventDETime_Ask = 5;
x311002_g_Do_Unlock = 6;
x311002_g_Abandon_Unlock  = 7;

x311002_g_eventUpdateList = 100;
x311002_g_eventAddDETimeBegin = 200;

x311002_g_NpcSceneId = 0

-- 2000Äê1ÔÂ3ÈÕÁè³¿0µãµÄÊ±¼ä,Ë«±¶¾­ÑéÊ±¼äµÄ»ù×¼
TIME_2000_01_03_	=		946828868


x311002_g_BuffPalyer_25 = 60
x311002_g_BuffAll_15 = 62
x311002_g_BuffPet_25 = 61
x311002_g_BuffPet_2 = 53

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x311002_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)

		AddText(sceneId,"  #{LS_20080303}");
		
		AddNumText(sceneId, x311002_g_scriptId, "Ta mu¯n lînh 1 gi¶ g¤p ðôi kinh nghi®m", 6,x311002_g_eventDETime_1 )
		AddNumText(sceneId, x311002_g_scriptId, "Ta mu¯n lînh 2 gi¶ g¤p ðôi kinh nghi®m", 6,x311002_g_eventDETime_2 )
		AddNumText(sceneId, x311002_g_scriptId, "Ta mu¯n lînh 4 gi¶ g¤p ðôi kinh nghi®m", 6,x311002_g_eventDETime_4 )
		AddNumText(sceneId, x311002_g_scriptId, "#cfff263Ta mu¯n #Gðóng bång #cfff263th¶i gian g¤p ðôi kinh nghi®m", 6,x311002_g_eventDETime_Lock )
		AddNumText(sceneId, x311002_g_scriptId, "#cfff263Ta mu¯n #Ggiäi ðông #cfff263th¶i gian g¤p ðôi kinh nghi®m", 6,x311002_g_eventDETime_Unlock )
		AddNumText(sceneId, x311002_g_scriptId, "Ta mu¯n ki¬m tra th¶i gian g¤p ðôi kinh nghi®m tu¥n này", 6,x311002_g_eventDETime_Ask )
		AddNumText( sceneId, x311002_g_scriptId, "Lînh song gi¾i thi®u", 11, 10 )
			
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end	

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x311002_OnDefaultEvent( sceneId, selfId, targetId )
	x311002_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x311002_OnEventRequest( sceneId, selfId, targetId, eventId )
	
	if GetNumText() == 10 then
			BeginEvent(sceneId)	
				AddText( sceneId, "#{function_help_079}" )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
	end

	-- ÅÐ¶ÏÍæ¼ÒµÄµÈ¼¶£¬Ð¡ÓÚ10¾Í·µ»Ø
	if GetLevel(sceneId, selfId) < 10  then
		BeginEvent(sceneId)
			AddText(sceneId,"  c¤p cüa ngß½i còn không ðªn c¤p 10, có l¨ luy®n næa luy®n nào.")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return 
	end
	
	-- ¼ì²âÊÇ²»ÊÇÐèÒª´ÓÐÂË¢ÐÂÊý¾Ý
	-- ÏÖÔÚÊ±¼ä
	local nCurTime = LuaFnGetCurrentTime()
	-- ÉÏ´ÎË¢ÐÂÊý¾ÝµÄÊ±¼ä
	local nPreTime = DEGetPreTime(sceneId, selfId)

	if (nCurTime - nPreTime  >= 3600*24*7)  or
		 (floor((nCurTime-TIME_2000_01_03_)/(3600*24*7)) ~= floor((nPreTime-TIME_2000_01_03_)/(3600*24*7)))   then
		DEResetWeeklyFreeTime(sceneId, selfId)
	end
	
	local nNowGetTime = 0
	
	if GetNumText() == x311002_g_eventDETime_1	then
		nNowGetTime	= 1
		x311002_AddDETime(sceneId, selfId, targetId, 1, nCurTime, nPreTime)
		
	elseif GetNumText() == x311002_g_eventDETime_2	then
		nNowGetTime	= 2
		x311002_AddDETime(sceneId, selfId, targetId, 2, nCurTime, nPreTime)
		
	elseif GetNumText() == x311002_g_eventDETime_4	then
		nNowGetTime	= 4
		x311002_AddDETime(sceneId, selfId, targetId, 4, nCurTime, nPreTime)
		
	elseif GetNumText() == x311002_g_eventDETime_Lock	then
		
		-- ÏÈ¼ì²âÒ»ÏÂÊÇ²»ÊÇ¶³½á×´Ì¬£¬Èç¹ûÊÇ£¬¾Í·µ»Ø£¬²¢Ö±½ÓÌáÊ¾
		if DEIsLock(sceneId, selfId) > 0   then
			BeginEvent(sceneId)
				AddText(sceneId,"  th¶i gian g¤p ðôi kinh nghi®m cüa ngß½i ðã thuµc vào ðóng bång trÕng thái")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return			
		end
	
		-- ¶³½áµÄÊ±ºò£¬
		local nCurHave = DEGetFreeTime(sceneId, selfId)
		nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)

		-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
		local nTrueTime = nCurHave;
		
		if nTrueTime <= 0 then 
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ hi®n tÕi ko có lînh g¤p ðôi th¶i gian")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			
			nTrueTime = 0
			return
		end
		
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,x311002_g_scriptId);
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt(sceneId,50)
			UICommand_AddString(sceneId,"LockTime");
			local str = format("các hÕ hi®n tÕi có %d phút g¤p ðôi th¶i gian, các hÕ xác nh§n mu¯n ðóng bång sao",floor(nTrueTime/60) ) 
			UICommand_AddString(sceneId,str);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 24)		

	elseif GetNumText() == x311002_g_eventDETime_Unlock	then
		-- ½â¶³µÄÊ±ºò£¬
		-- ÏÈÅÐ¶ÏÊÇ²»ÊÇÓÐË«±¶¾­ÑéÊ±¼ä¿ÉÒÔ½â³ý
		local bLock = DEIsLock(sceneId, selfId)
		if bLock <= 0    then
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ ko có tÕi n½i này ðóng bång th¶i gian g¤p ðôi kinh nghi®m")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		-- Èç¹ûÍæ¼ÒÉíÉÏÓÐÒ©Ë®µÄBUFF£¬ÐèÒª¸øÍæ¼ÒÒ»¸öÌáÊ¾
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x311002_g_BuffPalyer_25) == 1   
				or  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x311002_g_BuffAll_15) == 1
				then
			BeginEvent(sceneId)
				AddText(sceneId,"  trên ngß¶i bÕn ðã t°n tÕi nhi«u l¥n kinh nghi®m th¶i gian, có hay không xác nh§n giäi ðông")
				AddNumText(sceneId, x311002_g_scriptId, "Xác nh§n giäi ðông", 6,x311002_g_Do_Unlock )
				AddNumText(sceneId, x311002_g_scriptId, "T× bö giäi ðông", 6,x311002_g_eventUpdateList )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		DESetLock(sceneId, selfId, 0)
		--DESetBeginTime(sceneId, selfId, nCurTime)
		BeginEvent(sceneId)
			AddText(sceneId,"  các hÕ ðóng bång th¶i gian g¤p ðôi kinh nghi®m ðã giäi ðông.")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)

		-- Í¬²½Êý¾Ýµ½¿Í»§¶Ë
		SendDoubleExpToClient(sceneId,selfId)
	
	elseif GetNumText() == x311002_g_Do_Unlock	then
		DESetLock(sceneId, selfId, 0)
		--DESetBeginTime(sceneId, selfId, nCurTime)
		BeginEvent(sceneId)
			AddText(sceneId,"  các hÕ ðóng bång th¶i gian g¤p ðôi kinh nghi®m ðã giäi ðông.")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)

		-- Í¬²½Êý¾Ýµ½¿Í»§¶Ë
		SendDoubleExpToClient(sceneId,selfId)
	
	elseif GetNumText() == x311002_g_Abandon_Unlock	then
		return
		
	elseif GetNumText() == x311002_g_eventDETime_Ask	then
			
		local nCount = DEGetCount(sceneId, selfId)
	
		BeginEvent(sceneId)
			if nCount and nCount > 0 then
				AddText(sceneId,"có th¬ tÕi ta n½i này lînh các hÕ tu¥n này th¶i gian g¤p ðôi kinh nghi®m là #R"..tostring(floor(nCount)).." gi¶ #W, khoái t¯t sØ døng nào.")
			else
				AddText(sceneId,"th§t sñ là tiªc nu¯i, ta có th¬ cung c¤p các hÕ tu¥n này th¶i gian g¤p ðôi kinh nghi®m là #r0 gi¶#W.")
			end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)

	elseif GetNumText() == x311002_g_eventUpdateList	then
		x311002_UpdateEventList( sceneId, selfId,targetId )
	
	elseif GetNumText() >= x311002_g_eventAddDETimeBegin	then
		--ÑéÖ¤²¢ÇÒÔö¼Ó
		local nPoint = GetNumText()-x311002_g_eventAddDETimeBegin;
		
		local nCount = DEGetCount(sceneId, selfId)
		if nCount < nPoint    then
			return
		end
		
		local nCurHave = DEGetFreeTime(sceneId, selfId)
		nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
		-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
		local nTrueTime = nCurHave;
		
		if nTrueTime < 0 then 
			nTrueTime = 0
		end
		
		WithDrawFreeDoubleExpTime(sceneId, selfId, nPoint, 0, 0 )
		
		BeginEvent(sceneId)
			AddText(sceneId,"  các hÕ ðã thành công lînh #R".. nPoint .." gi¶ #Wth¶i gian g¤p ðôi kinh nghi®m. Hi®n tÕi các hÕ t±ng cµng có ðßþc #Y".. tostring(floor((nTrueTime + nPoint*3600)/60)) .. " phút #Wth¶i gian g¤p ðôi kinh nghi®m")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)

		BeginEvent(sceneId)
			AddText(sceneId,"  các hÕ ðã thành công lînh #R".. nPoint .." gi¶ #Wth¶i gian g¤p ðôi kinh nghi®m. Hi®n tÕi các hÕ t±ng cµng có ðßþc #Y".. tostring(floor((nTrueTime + nPoint*3600)/60)) .. " phút #Wth¶i gian g¤p ðôi kinh nghi®m")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		
		-- Í¬²½Êý¾Ýµ½¿Í»§¶Ë
		SendDoubleExpToClient(sceneId,selfId)

	end

end

function x311002_AddDETime(sceneId, selfId, targetId, nPoint, nCurTime, nPreTime)
		local nCurHave = DEGetFreeTime(sceneId, selfId)
		nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
		
		local nFreeTime = DEGetFreeTime(sceneId, selfId)
		-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
		local nTrueTime = nCurHave;
		
		if nTrueTime < 0 then 
			nTrueTime = 0
		end
		
		-- ¿´»¹ÓÐÃ»ÓÐÊ±¼ä¿ÉÒÔÁìÈ¡
		local nCount = DEGetCount(sceneId, selfId)
		
		if(nCount <= 0)   then
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ tu¥n này tuân theo ta n½i này có th¬ lînh th¶i gian g¤p ðôi kinh nghi®m, ðã hªt r°i.")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return 
		end
		
		if nCount < nPoint   then
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ ko có nhi«u nhß v§y th¶i gian có th¬ lînh")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return 
		end
		
		-- ¿´ÉíÉÏÊÇ²»ÊÇÒÑ¾­ÓÐ±È½Ï¶àµÄÊ±¼äÁË£¬2Ð¡Ê±
		if nFreeTime >= 120*60   then
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ tÕi 3 ðÕi thành th¸ cùng v¾i tñ tÕo thành th¸ trung ðÕt ðßþc th¶i gian g¤p ðôi kinh nghi®m ðã ðÕt t¾i có th¬ lînh gi¾i hÕn")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return 
		end
		
		-- ¼ì²âÍæ¼Ò²»ÄÜÓµÓÐ³¬¹ý4¸öÐ¡Ê±µÄÊ±¼ä
		if nFreeTime + nPoint*3600 > 3600*4   then
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ tÕi 3 ðÕi thành th¸ cùng v¾i tñ tÕo thành th¸ trung ðÕt ðßþc th¶i gian g¤p ðôi kinh nghi®m ðã ðÕt t¾i có th¬ lînh gi¾i hÕn")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return 
		end
		
		-- ¿´ÉíÉÏÊÇ²»ÊÇÓÐ¶³½áÁËµÄÊ±¼ä
		if DEIsLock(sceneId,selfId)  > 0    then
			BeginEvent(sceneId)
				AddText(sceneId,"  các hÕ còn có ðóng bång th¶i gian g¤p ðôi kinh nghi®m, có l¨ trß¾c giäi ðông tái lînh m¾i th¶i gian g¤p ðôi kinh nghi®m nào.")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return 
		end
	
		BeginEvent(sceneId)
			if (nTrueTime/60) > 0 then
				AddText(sceneId,"các hÕ tu¥n này th¶i gian g¤p ðôi kinh nghi®m còn lÕi #R" .. tostring(floor(nCount)) .. " gi¶ #W, hi®n tÕi ðã có th¶i gian g¤p ðôi kinh nghi®m #Y" .. tostring(floor(nTrueTime/60)) .. " phút #W, các hÕ xác nh§n yªu lînh thü #Y" .. tostring(floor(nPoint*60)) .. " phút #Wth¶i gian g¤p ðôi kinh nghi®m sao");
			else
				AddText(sceneId,"các hÕ tu¥n này th¶i gian g¤p ðôi kinh nghi®m còn lÕi #R" .. tostring(floor(nCount)) .. " gi¶ #W,các hÕ xác nh§n yªu lînh thü #Y" .. tostring(floor(nPoint*60)) .. " phút #Wth¶i gian g¤p ðôi kinh nghi®m sao");
			end
			
			-- Èç¹ûÕâ¸öÊ±ºòÍæ¼ÒÉíÉÏÓÐË«±¶¾­ÑéÒ©Ë®Ð§¹û£¬ÐèÒª¸øÍæ¼ÒÌáÊ¾
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x311002_g_BuffPalyer_25) == 1   
					or  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x311002_g_BuffAll_15) == 1
					then
				AddText(sceneId,"  #r  #Rvui lòng chú ý: Trên ngß¶i bÕn ðã t°n tÕi nhi«u l¥n kinh nghi®m th¶i gian, có hay không xác nh§n lînh");
			end
			
			AddNumText(sceneId, x311002_g_scriptId, "ðúng v§y, ta mu¯n lînh.", -1,x311002_g_eventAddDETimeBegin+nPoint )
			AddNumText(sceneId, x311002_g_scriptId, "không ðßþc, ta ði¬m sai l¥m r°i.", -1,x311002_g_eventUpdateList )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		
end

--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x311002_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x311002_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
		end
	end
end

--**********************************
--¾Ü¾ø´ËNPCµÄÈÎÎñ
--**********************************
function x311002_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--¾Ü¾øÖ®ºó£¬Òª·µ»ØNPCµÄÊÂ¼þÁÐ±í
	for i, findId in x311002_g_eventList do
		if missionScriptId == findId then
			x311002_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--¼ÌÐø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x311002_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x311002_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x311002_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	for i, findId in x311002_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end

--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x311002_OnDie( sceneId, selfId, killerId )

end

function x311002_LockTime( sceneId, selfId, targetId, nTime )
	if nTime < 0 then
		return 
	end
	
	-- Ö»ÓÐÔÚ ÂåÑô£¬ËÕÖÝ£¬´óÀí£¬Â¥À¼£¬ÊøºÓ¹ÅÕò Õâ¼¸¸ö³¡¾°ÄÜ¹»¶³½áË«±¶¾­Ñé
	if sceneId~=0 and sceneId~=1 and sceneId~=2 and sceneId~=186 and sceneId~=420 
			and sceneId ~= 193 and sceneId ~= 418 and sceneId ~= 419 and sceneId ~= 518  then	 -- zchw
		return
	end

	-- »ñµÃ·þÎñÆ÷¼ÇÂ¼µÄÊµ¼ÊµÄÕæÊµÊ±¼ä
	local nCurTime = LuaFnGetCurrentTime()
	local nCurHave = DEGetFreeTime(sceneId, selfId)
	nCurHave = nCurHave + DEGetMoneyTime(sceneId, selfId)
	-- ÏÈ¼ÆËãÏÂµ±Ç°Íæ¼ÒÉíÉÏÊ£ÏÂµÄÊ±¼ä
	local nTrueTime = nCurHave;
	
	if nTrueTime < 0 then 
		nTrueTime = 0
	end

	DESetLock(sceneId, selfId, 1)
	--DESetFreeTime(sceneId, selfId, nTrueTime)
	
	BeginEvent(sceneId)
		AddText(sceneId,"  ðã ðóng bång " .. tostring(floor(nTrueTime/60)) .. " phút th¶i gian g¤p ðôi kinh nghi®m")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)

	BeginEvent(sceneId)
		AddText(sceneId,"  ðã ðóng bång " .. tostring(floor(nTrueTime/60)) .. " phút th¶i gian g¤p ðôi kinh nghi®m")
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)

	-- Í¬²½Êý¾Ýµ½¿Í»§¶Ë
	SendDoubleExpToClient(sceneId,selfId)

end


