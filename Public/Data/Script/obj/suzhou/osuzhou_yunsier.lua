--ÔÆË¼¶ù

--½Å±¾ºÅ
x001083_g_scriptId = 001083

--ÉÌµê±àºÅ
x001083_g_shoptableindex=102

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x001083_g_eventList={400918, 400963}	--	È¥ÐþÎäµº¡¢È¥Ê¥ÊÞÉ½}	

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x001083_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
	local  PlayerName=GetName(sceneId,selfId)
	AddText(sceneId,"#{YXZ_80917_01}")
	
	for i, eventId in x001083_g_eventList do
		CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
		
	end
	AddNumText(sceneId,x001083_g_scriptId,"Mua Trân Thú Sách KÛ Nång",7,2)
	AddNumText(sceneId,x001083_g_scriptId,"Linh Thú Ðan Hþp Thành",6,4)
	--ÕäÊÞ»Ã»¯¹¦ÄÜÖÆ×÷ SUNYAN 20181026
	AddNumText(sceneId,x001083_g_scriptId,"Trân Thú Huy­n Hóa",6,10)
	AddNumText(sceneId,x001083_g_scriptId,"Trân Thú Huy­n Hóa Ðan Hþp Thành",6,11)
	AddNumText(sceneId,x001083_g_scriptId,"Tång C¤p Trân Thú Linh Tính",6,12)
	AddNumText(sceneId,x001083_g_scriptId,"Thay Ð±i Huy­n Hóa NgoÕi Hình Trân Thú",6,13)
	--ÕäÊÞ»Ã»¯¹¦ÄÜÖÆ×÷ SUNYAN 20181026
	AddNumText(sceneId,x001083_g_scriptId,"#{XXWD_8916_07}",11,5)
	AddNumText(sceneId,x001083_g_scriptId,"Linh thú ðan Hþp thành Gi¾i thi®u",11,6)
	AddNumText(sceneId,x001083_g_scriptId,"Cách cho Trân thú nhanh lên c¤p",11,7)
	AddNumText(sceneId,x001083_g_scriptId,"V« Trân thú Huy­n hóa",11,8)
	AddNumText(sceneId,x001083_g_scriptId,"V« Tång c¤p Trân thú Linh tính",11,9)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x001083_OnDefaultEvent( sceneId, selfId,targetId )
	x001083_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x001083_OnEventRequest( sceneId, selfId, targetId, eventId )
	for i, findId in x001083_g_eventList do
		if eventId == findId then
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		end
	end
	
	if GetNumText() == 2 then
		DispatchShopItem( sceneId, selfId,targetId, x001083_g_shoptableindex )
	elseif GetNumText() == 4 then --ÁéÊÞµ¤ºÏ³É
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 19824 )	--µ÷ÓÃÁéÊÞµ¤ºÏ³É½çÃæ
	elseif GetNumText() == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XXWD_8916_08}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 6 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{JNHC_81015_12}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 7 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZSKSSJ_081126_5}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 8 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{RXZS_090804_23}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 9 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{RXZS_090804_24}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 10 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20090804 )	--ÕäÊÞ»Ã»¯
	elseif GetNumText() == 11 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{RXZS_090804_9}")
			AddNumText(sceneId,x001083_g_scriptId,"Hþp thành",6,20)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText() == 12 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20090805 )	--ÕäÊÞ»Ã»¯ÁéÐÔÌáÉý
	elseif GetNumText() == 13 then
		
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20101029 )	--ÕäÊÞ»Ã»¯Íâ¹Û¸ü»»
	elseif GetNumText() == 20 then
		local Num = LuaFnGetAvailableItemCount ( sceneId, selfId,20310115);
		if Num < 10 then
		    x001083_NotifyTips( sceneId, selfId,"#{RXZS_090804_10}" )
			return
		end
		local money = GetMoney(sceneId, selfId);
		local moneyJZ = GetMoneyJZ(sceneId, selfId);
		if (money+moneyJZ) < 20000 then
		    x001083_NotifyTips( sceneId, selfId,"#{RXZS_090804_11}" )
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,20310115,10)
		TryRecieveItem( sceneId, selfId, 30502005, 1 )	
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		LuaFnCostMoneyWithPriority( sceneId, selfId, 20000 )
		x001083_NotifyTips( sceneId, selfId,"#{RXZS_090804_12}" )
	end
	
end

--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x001083_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001083_g_eventList do
		if missionScriptId == findId then
			ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId )
			if ret > 0 then
				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
			end
			return
		end
	end
end

--**********************************
--¾Ü¾ø´ËNPCµÄÈÎÎñ
--**********************************
function x001083_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--¾Ü¾øÖ®ºó£¬Òª·µ»ØNPCµÄÊÂ¼þÁÐ±í
	for i, findId in x001083_g_eventList do
		if missionScriptId == findId then
			x001083_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--¼ÌÐø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x001083_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001083_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x001083_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	for i, findId in x001083_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end

--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x001083_OnDie( sceneId, selfId, killerId )
end

--**********************************
--Ìá½»ÕäÊÞ
--**********************************
function x001083_OnMissionCheck( sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
--×¢Òâ£¬ÕâÀïÕâÑùÐ´Ê¡ÂÔÁËÔÚeventlistÖÐËÑË÷scriptIdÕâÒ»²¿·Ö£¬¿ÉÄÜ»áÓÐÎÊÌâ
			CallScriptFunction( scriptId, "OnMissionCheck", sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x001083_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
