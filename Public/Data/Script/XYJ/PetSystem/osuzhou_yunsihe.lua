--ÕäÊŞÊŞ»ê¸½ÌåÏµÍ³
--ÔÆËÄºÏ
--build 2019-7-28 15:24:25 åĞÒ£×Ó
--½Å±¾ºÅ
x001092_g_scriptId = 001092

--**********************************
--ÊÂ¼şÁĞ±í
--**********************************
function x001092_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{ZSHT_100809_07}")
	 
		AddNumText(sceneId,x001092_g_scriptId,"Tång lên Trân Thú ğµ dung hşp",6,1)
		AddNumText(sceneId,x001092_g_scriptId,"phø th¬ huy­n s¡c",6,2)
		AddNumText(sceneId,x001092_g_scriptId,"thú h°n phø th¬ gi¾i thi®u",11,4)
		AddNumText(sceneId,x001092_g_scriptId,"phø th¬ huy­n s¡c gi¾i thi®u",11,5)
--		AddNumText(sceneId,x001092_g_scriptId,"hàm s¯ ki¬m tra",11,6)
		EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x001092_OnDefaultEvent( sceneId, selfId,targetId )
	x001092_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼şÁĞ±íÑ¡ÖĞÒ»Ïî
--**********************************
function x001092_OnEventRequest( sceneId, selfId, targetId, eventId )
	
	if GetNumText() == 1 then
		--1001095
		BeginUICommand(sceneId);
			UICommand_AddInt(sceneId, targetId)
		EndUICommand(sceneId);
		DispatchUICommand(sceneId, selfId, 1001095);
	elseif GetNumText() == 2 then
		if GetLevel(sceneId,selfId) < 45 then
			BeginEvent( sceneId )
				AddText( sceneId, "#{ZSHT_100809_11}" )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		CallScriptFunction(889383,"OpenPetHuanSe",sceneId,selfId,targetId)
	elseif GetNumText() == 4 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZSHT_100809_10}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{FTHS_120719_05}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 6 then
		TryRecieveItem(sceneId,selfId,30900123,1)
	end
	
end

--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x001092_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001092_g_eventList do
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
function x001092_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--¾Ü¾øÖ®ºó£¬Òª·µ»ØNPCµÄÊÂ¼şÁĞ±í
	for i, findId in x001092_g_eventList do
		if missionScriptId == findId then
			x001092_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--¼ÌĞø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x001092_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001092_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x001092_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	for i, findId in x001092_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end

--**********************************
--ËÀÍöÊÂ¼ş
--**********************************
function x001092_OnDie( sceneId, selfId, killerId )
end

--**********************************
--Ìá½»ÕäÊŞ
--**********************************
function x001092_OnMissionCheck( sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
--×¢Òâ£¬ÕâÀïÕâÑùĞ´Ê¡ÂÔÁËÔÚeventlistÖĞËÑË÷scriptIdÕâÒ»²¿·Ö£¬¿ÉÄÜ»áÓĞÎÊÌâ
	CallScriptFunction( scriptId, "OnMissionCheck", sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
end
--**********************************
--ĞÑÄ¿ÌáÊ¾
--**********************************
function x001092_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end