--´óÀíNPC
--ÎäÍ©
--Author£ºSunyan
--QQ857904341

--½Å±¾ºÅ
x002106_g_ScriptId = 002106

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x002106_g_eventList={}

x002106_g_GhostItem = {20310117,20310118,20310119,20310120,20310121,20310161,20310162,20310163,20310164,20310165}
--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x002106_UpdateEventList( sceneId, selfId,targetId )

    local  PlayerName=GetName(sceneId,selfId)	
	local  PlayerSex=GetSex(sceneId,selfId)
	if PlayerSex == 0 then
		PlayerSex = "Cô nß½ng"
	else
		PlayerSex = "Thiªu hi®p"
	end
	BeginEvent(sceneId)
		AddText(sceneId,"sß phó mµt ngß¶i trong lúc, ta thß¶ng nhìn ðªn h¡n ð¯i v¾i mµt bÑc h÷a ng¦n ngß¶i, chÆng l¨ nói ðây là b÷n h÷ nói ÐÕi Nhân môn phi«n não.")
		for i, eventId in x002106_g_eventList do
			CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
		end	
		AddNumText(sceneId,x002106_g_ScriptId,"Kéo Dài Võ H°n Th÷ M®nh",6,1)  ---
		AddNumText(sceneId,x002106_g_ScriptId,"Xóa Võ H°n M· Rµng Thuµc Tính",6,2)
		AddNumText(sceneId,x002106_g_ScriptId,"Nhu§n H°n ThÕch Hþp Thành",6,3)
		AddNumText(sceneId,x002106_g_ScriptId,"H°n Bång Châu Hþp Thành",6,4)
		AddNumText(sceneId,x002106_g_ScriptId,"Thay Ð±i Võ H°n C¥m Tinh",6,5)
		AddNumText(sceneId,x002106_g_ScriptId,"T¦y LÕi Võ H°n Tï L® Trß·ng Thành",6,6)
		
		AddNumText(sceneId,x002106_g_ScriptId,"v« kéo dài Võ H°n Th÷ M®nh",11,7)
		AddNumText(sceneId,x002106_g_ScriptId,"v« xóa Võ H°n m· rµng thuµc tính",11,8)
		--AddNumText(sceneId,x002106_g_ScriptId,"v« Võ H°n ðÕo cø  hþp thành",11,9)
		AddNumText(sceneId,x002106_g_ScriptId,"v« thay ð±i Võ H°n c¥m tinh",11,10)
		AddNumText(sceneId,x002106_g_ScriptId,"v« t¦y lÕi Võ H°n tï l® trß·ng thành",11,11)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x002106_OnDefaultEvent( sceneId, selfId,targetId )
	x002106_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x002106_OnEventRequest( sceneId, selfId, targetId, eventId )
	for i, findId in x002106_g_eventList do
		if eventId == findId then
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		end
	end

	if GetNumText() == 1 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
	        UICommand_AddInt(sceneId,3)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090721)
	elseif GetNumText() == 2 then 
	    BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090727)
	elseif GetNumText() == 3 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
	        UICommand_AddInt(sceneId,1)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,201811201)
	elseif GetNumText() == 4 then
		BeginEvent(sceneId)
		local HBZNum = 1
		for i = 1,4 do
			AddNumText(sceneId,x002106_g_ScriptId,"hþp thành h°n bång châu ("..tostring(i + 1).." c¤p)",6,200 + i + 1)
		end
		AddNumText(sceneId,x002106_g_ScriptId,"tr· v« trang ð¥u",8,100)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText() == 5 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
	        UICommand_AddInt(sceneId,3)
			UICommand_AddString(sceneId,"#{WHYH_161121_94}")
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090722)
	elseif GetNumText() == 6 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
	        UICommand_AddInt(sceneId,5)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090722)
	elseif GetNumText() == 7 then--¿ªÊ¼½éÉÜ
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090909_06}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 8 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090909_07}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 10 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WHGBSX_091015_01}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 11 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WHXCZL_091026_02}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 100 then		
		x002106_OnDefaultEvent( sceneId, selfId,targetId )
    elseif GetNumText() >= 200 and GetNumText() <= 205 then
		BeginEvent(sceneId)
		if GetNumText() == 202 then
			AddText(sceneId,"#{WU_090908_05}")
			AddNumText(sceneId,x002106_g_ScriptId,"Ta mu¯n hþp thành",6,206)
		elseif GetNumText() == 203 then
			AddText(sceneId,"#{WU_090908_06}")
			AddNumText(sceneId,x002106_g_ScriptId,"Ta mu¯n hþp thành",6,207)
	    elseif GetNumText() == 204 then
			AddText(sceneId,"#{WU_090908_07}")
			AddNumText(sceneId,x002106_g_ScriptId,"Ta mu¯n hþp thành",6,208)
	    elseif GetNumText() == 205 then
		    AddText(sceneId,"#{WU_090908_08}")
			AddNumText(sceneId,x002106_g_ScriptId,"Ta mu¯n hþp thành",6,209)
		end
		AddNumText(sceneId,x002106_g_ScriptId,"hüy bö",8,100)
	    EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
    elseif GetNumText() == 206 then
		x002106_CombineHunBingZhu(sceneId,selfId,targetId,1)
	elseif GetNumText() == 207 then
		x002106_CombineHunBingZhu(sceneId,selfId,targetId,2)
	elseif GetNumText() == 208 then
		x002106_CombineHunBingZhu(sceneId,selfId,targetId,3)
	elseif GetNumText() == 209 then
		x002106_CombineHunBingZhu(sceneId,selfId,targetId,4)
	end
	
end
--**********************************
--ºÏ³É»ê±ùÖé
--**********************************
function x002106_CombineHunBingZhu(sceneId,selfId,targetId,nIndex)
	--x002106_NotifyTip( sceneId, selfId,  "#Gtrên ngß¶i bÕn thiªu#{_MONEY5000}không th¬ tiªn hành thao tác!" )
	if nIndex < 1 or nIndex > 4 then
	    return
	end
	local needMoney = 0
	if nIndex == 1 or nIndex == 2 then
	    needMoney = 5000
	elseif nIndex == 3 or nIndex == 4 then
		needMoney = 10000
	end
	local nMoneyJB = GetMoney(sceneId,selfId)
	if nMoneyJB < needMoney then
        x002106_NotifyTip( sceneId, selfId,  "#Gtrên ngß¶i bÕn thiªu #{_MONEY"..tostring(needMoney).."} không th¬ tiªn hành thao tác!" )
	    return
	end
	
	local NextConItem,DelItem,ConNum,AddNum,AddNum2,AddNum3 = 0,0,0,0,0,0,0
	local BackItemNum,BackItemNum2 ={},{}
	local ConItem = LuaFnMtl_GetCostNum(sceneId,selfId,x002106_g_GhostItem[nIndex],x002106_g_GhostItem[nIndex + 5])
	if ConItem < 5 then
		x002106_NotifyTip( sceneId, selfId, "thñc xin l²i, trên ngß¶i các hÕ cûng không ðü #{_ITEM"..x002106_g_GhostItem[nIndex].."} ho£c ðÕo cø b¸ khóa.")
		return
	end
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,5,x002106_g_GhostItem[nIndex],x002106_g_GhostItem[nIndex + 5])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	TryRecieveItem( sceneId, selfId, x002106_g_GhostItem[nIndex + 1], 1 )
    LuaFnCostMoney( sceneId, selfId, needMoney );
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
    x002106_NotifyTip( sceneId, selfId, "các hÕ hþp thành mµt cái #{_ITEM"..x002106_g_GhostItem[nIndex + 1].."}!" )
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x002106_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
-- --¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x002106_NotifyFailBox( sceneId, selfId,  msg )
	BeginEvent( sceneId )
		AddText( sceneId,msg)
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end