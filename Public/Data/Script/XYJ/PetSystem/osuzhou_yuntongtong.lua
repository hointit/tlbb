--ÔÆÍ«Í«
--build 2019-8-4 12:20:22 åĞÒ£×Ó
--½Å±¾ºÅ
x001091_g_scriptId = 001091

--**********************************
--ÊÂ¼şÁĞ±í
--**********************************
function x001091_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
	local  PlayerName=GetName(sceneId,selfId)
	AddText(sceneId,"#{JJKHD_120808_59}")

	AddNumText(sceneId,x001091_g_scriptId,"Trân Thú huyªt mÕch Giác tïnh",6,1)
	AddNumText(sceneId,x001091_g_scriptId,"Luy®n chª Trân Thú huyªt lşi tØ",6,2)
--	AddNumText(sceneId,x001091_g_scriptId,"Trân Thú Quı luy®n chª Trân Thú huyªt lşi tØ yêu c¥u",6,3)
	AddNumText(sceneId,x001091_g_scriptId,"v« Trân Thú huyªt mÕch Giác tïnh",11,4)
	AddNumText(sceneId,x001091_g_scriptId,"v« luy®n chª Trân Thú huyªt lşi tØ",11,5)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x001091_OnDefaultEvent( sceneId, selfId,targetId )
	x001091_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼şÁĞ±íÑ¡ÖĞÒ»Ïî
--**********************************
function x001091_OnEventRequest( sceneId, selfId, targetId, eventId )
	
	if GetNumText() == 1 then
		CallScriptFunction(900009, "PetJinJieInit", sceneId, selfId )
		local nIsJueXing = GetMissionFlag(sceneId,selfId,MF_JUEXINGPET_DAY)
		BeginUICommand(sceneId);
			UICommand_AddInt(sceneId, 1);
			UICommand_AddInt(sceneId, targetId);
			UICommand_AddInt(sceneId, 5);--¼ÒÔ°ÊŞÀ¸µÈ¼¶
			UICommand_AddInt(sceneId, 0);--NULL
			UICommand_AddInt(sceneId, nIsJueXing);--nIsJueXing);--ÊÇ·ñ¾õĞÑ¹ıÕäÊŞ
		EndUICommand(sceneId);
		DispatchUICommand(sceneId, selfId, 920160901);
	elseif GetNumText() == 2 then 
		
		BeginUICommand(sceneId);
			UICommand_AddInt(sceneId, targetId);
		EndUICommand(sceneId);
		DispatchUICommand(sceneId, selfId, 889966);
	elseif GetNumText() == 3 then
BeginEvent( sceneId )
		AddText( sceneId, "ğşi khai phá" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 4 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{JYSL_160518_210}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{JJKHD_120808_60}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	
end

--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x001091_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001091_g_eventList do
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
function x001091_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--¾Ü¾øÖ®ºó£¬Òª·µ»ØNPCµÄÊÂ¼şÁĞ±í
	for i, findId in x001091_g_eventList do
		if missionScriptId == findId then
			x001091_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--¼ÌĞø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x001091_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001091_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x001091_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	for i, findId in x001091_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end

--**********************************
--ËÀÍöÊÂ¼ş
--**********************************
function x001091_OnDie( sceneId, selfId, killerId )
end

--**********************************
--Ìá½»ÕäÊŞ
--**********************************
function x001091_OnMissionCheck( sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
	--×¢Òâ£¬ÕâÀïÕâÑùĞ´Ê¡ÂÔÁËÔÚeventlistÖĞËÑË÷scriptIdÕâÒ»²¿·Ö£¬¿ÉÄÜ»áÓĞÎÊÌâ
	CallScriptFunction( scriptId, "OnMissionCheck", sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
end
