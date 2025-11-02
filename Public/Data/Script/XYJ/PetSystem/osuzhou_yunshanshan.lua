--ÔÆæ©æ©
--ÕäÊÞ×°±¸·»
--build 2019-7-29 20:08:07 åÐÒ£×Ó

--½Å±¾ºÅ
x001088_g_scriptId = 001088

x001088_g_shoptableindex = 1

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x001088_g_eventList = {}

x001088_g_EquipList = {
	[3] = {39990045,39991045,39992045,39993045,39994045},
	[4] = {39990050,39991050,39992050,39993050,39994050},
	[5] = {39990055,39991055,39992055,39993055,39994055},
	[6] = {39990060,39991060,39992060,39993060,39994060},
	[7] = {39990065,39991065,39992065,39993065,39994065},
	[8] = {39990070,39991070,39992070,39993070,39994070},
	[9] = {39990075,39991075,39992075,39993075,39994075},
	[10] = {39990080,39991080,39992080,39993080,39994080},
	[11] = {39990085,39991085,39992085,39993085,39994085},
	-------------------------------------------------------
	[13] = {39990090,39991090,39992090,39993090,39994090},
	[14] = {39990095,39991095,39992095,39993095,39994095},
	[15] = {39990100,39991100,39992100,39993100,39994100},
	[16] = {39990105,39991105,39992105,39993105,39994105},
	[17] = {39990110,39991110,39992110,39993110,39994110},
	[18] = {39990115,39991115,39992115,39993115,39994115},
	[19] = {39990120,39991120,39992120,39993120,39994120},
	[20] = {39990125,39991125,39992125,39993125,39994125},
	[21] = {39990130,39991130,39992130,39993130,39994130},
}

x001088_g_StoneList  = {id = 20301009,num = 30,str = "Thánh thú lân"}

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x001088_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{ZSZB_090421_09}")
		AddNumText(sceneId,x001088_g_scriptId,"Trân Thú trang phøc sao Tång lên",6,1)
		AddNumText(sceneId,x001088_g_scriptId,"Trân Thú trang phøc hóa giäi",6,2)
		AddNumText(sceneId,x001088_g_scriptId,"Trân Thú trang phøc ð±i",6,3)
		AddNumText(sceneId,x001088_g_scriptId,"Trân Thú trang phøc sao Tång lên gi¾i thi®u",11,4)
		AddNumText(sceneId,x001088_g_scriptId,"Trân Thú trang phøc hóa giäi gi¾i thi®u",11,5)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x001088_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 0  then
		-- ¹Ø±Õ´°¿Ú
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000)
		return
	end

	if GetNumText() == 1 then
		BeginUICommand(sceneId);
			UICommand_AddInt(sceneId, targetId);
			UICommand_AddInt(sceneId, 1);
		EndUICommand(sceneId);
		DispatchUICommand(sceneId, selfId, 19831204);
	end

	if GetNumText() == 2 then
		BeginUICommand(sceneId);
			UICommand_AddInt(sceneId, targetId)
			UICommand_AddInt(sceneId, 30)
		EndUICommand(sceneId);
		DispatchUICommand(sceneId, selfId, 19831205);
	end


	if GetNumText() == 3 then
		BeginEvent(sceneId)
            AddText(sceneId,"#{ZSZBDH_090806_1}")
		    AddNumText( sceneId, x001088_g_scriptId, "#{ZSZBDH_XML_1}", 6, 1000 )
		    AddNumText( sceneId, x001088_g_scriptId, "#{ZSZBDH_XML_2}", 6, 1001 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	if GetNumText() == 4 then
		BeginEvent(sceneId)
            AddText(sceneId,"#{ZSZBSJ_090706_14}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	if GetNumText() == 5 then
		BeginEvent(sceneId)
            AddText(sceneId,"#{ZSZBSJ_090706_16}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end


	if GetNumText() == 1000 then
		BeginEvent(sceneId)
			AddText(sceneId, "#{ZSZBDH_090806_2}")
			for i = 3,11 do
				AddNumText( sceneId, x001088_g_scriptId, "#{ZSZBDH_XML_"..i.."}", 6,2000 + i )
			end
			AddNumText( sceneId, x001088_g_scriptId, "tr· v«", 0, 0 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end

	if GetNumText() == 1001 then
		BeginEvent(sceneId)
			AddText(sceneId, "#{ZSZBDH_090806_3}")
			for i = 13,21 do
				AddNumText( sceneId, x001088_g_scriptId, "#{ZSZBDH_XML_"..i.."}", 6,2000 + i )
			end
			AddNumText( sceneId, x001088_g_scriptId, "tr· v«", 0, 0 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end


	if GetNumText() > 2000 and GetNumText() < 2100 then
		BeginEvent(sceneId)
			local nIndex = mod(GetNumText(),100)
			local szStr = "#{ZSZBDH_XML_"..nIndex.."}#{ZSZBDH_090806_4}".."#G30".."#W#{ZSZBDH_090806_5}"
			AddText(sceneId, szStr)
			for i = 1,5 do
				AddRadioItemBonus( sceneId, x001088_g_EquipList[nIndex][i], 4 )
			end
        EndEvent(sceneId)
        DispatchMissionContinueInfo(sceneId,selfId,targetId, x001088_g_scriptId, 0)	
	end

	for i, findId in x001088_g_eventList do
		if eventId == findId then			
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		end
	end
end

--*************************************************
--ÆÁÄ»ÖÐ¼ä¶Ô»°ÌáÊ¾
--*************************************************
function x001088_Tips( sceneId, selfId,msg )
BeginEvent( sceneId )
		AddText( sceneId, msg)
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x001088_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001088_g_eventList do
		if missionScriptId == findId then
			ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId )
			if ret > 0 then
				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
			end
			return
		end
	end
	for i, findId in g_eventListTest do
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
function x001088_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--¾Ü¾øÖ®ºó£¬Òªtr· v«NPCµÄÊÂ¼þÁÐ±í
	for i, findId in x001088_g_eventList do
		if missionScriptId == findId then
			x001088_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			x001088_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--¼ÌÐø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x001088_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001088_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x001088_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )

	--´¦ÀíÌá½»ºóµÄÏÔÊ¾Çé¿ö
	--ÎªÁË°²È«£¬ÕâÀïÒª×ÐÏ¸£¬²»ÄÜ³ö´í
	local nItemIndex = -1
	
	for i = 3,21 do
		if x001088_g_EquipList[i] ~= nil then
			for j = 1,5 do
				if x001088_g_EquipList[i][j] == selectRadioId then
					nItemIndex = selectRadioId
					break
				end
			end
		end
	end
	
	if nItemIndex == -1  then
		return
	end
	
	local bStoneOk = 0
	if GetItemCount(sceneId, selfId, x001088_g_StoneList.id) >= x001088_g_StoneList.num  then
		bStoneOk = 1
	end
	
	if  bStoneOk == 0 then
		BeginEvent(sceneId)
			strText = "#{ZSZBDH_090806_7}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	-- ¼ì²éÊÇ²»ÊÇÓÐ×ã¹»µÄÊ¯Í·¿ÉÒÔ¿Û³ý
	if LuaFnGetAvailableItemCount(sceneId, selfId, x001088_g_StoneList.id) < x001088_g_StoneList.num   then
		BeginEvent(sceneId)
			strText = "#{ZSZBDH_090806_7}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
		
	end
	
	-- ¼ì²é±³°ü¿Õ¼ä
	BeginAddItem(sceneId)
		AddItem(sceneId, selectRadioId, 1)
	local bBagOk = EndAddItem(sceneId, selfId)
	
	if bBagOk < 1 then
		BeginEvent(sceneId)
			strText = "#{ZSZBDH_090806_8}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	local nItemBagIndexStone = GetBagPosByItemSn(sceneId, selfId, x001088_g_StoneList.id)
	local szTransferStone = GetBagItemTransfer(sceneId,selfId, nItemBagIndexStone)
	
	-- É¾³ýÏà¹ØµÄÊ¯Í·
	local bDelOk = LuaFnDelAvailableItem(sceneId,selfId, x001088_g_StoneList.id, x001088_g_StoneList.num)
	
	if bDelOk < 1  then
		BeginEvent(sceneId)
			strText = "#{ZSZBDH_090806_7}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	else
		--¸øÍæ¼Ò¶«Î÷£¬Íê³É
		AddItemListToHuman(sceneId,selfId)
		--		
		BeginEvent(sceneId)
			strText = "#{ZSZBDH_090806_9}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
		return
	end

	for i, findId in x001088_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end


