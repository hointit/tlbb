--Ðé¿Õ»Ã¾µNPC
--2019-11-3 16:38:50 åÐÒ£×Ó
x893085_g_scriptId=893085
x893085_DanrenFB_Ticket_NoBind=38000527
x893085_DanrenFB_Ticket_Bind=38000528
x893085_g_DanrenFB_ComboList=
{
	[1]={text="#{DRFB_130111_212}", tooltip="#{DRFB_130111_49}",rate=1,message="#{DRFB_130111_52}"},
	[2]={text="#{DRFB_130111_213}", tooltip="#{DRFB_130111_50}",rate=2,message="#{DRFB_130111_53}"},
	[3]={text="#{DRFB_130111_214}", tooltip="#{DRFB_130111_51}",rate=5,message="#{DRFB_130111_54}"},
	[4]={text="#{DRFB_130111_220}", tooltip="#{DRFB_130111_222}",rate=10,message="#{DRFB_130111_249}"},
	[5]={text="#{DRFB_130111_221}", tooltip="#{DRFB_130111_223}",rate=25,message="#{DRFB_130111_250}"},
}
x893085_g_MijiBook = {
	 { NumText = 100  , item = 30311001,itemnum=50},
	 { NumText = 100  , item = 30311002,itemnum=50},
	 { NumText = 100  , item = 30311003,itemnum=50},
	 { NumText = 100  , item = 30311004,itemnum=50},
	 { NumText = 100  , item = 30311005,itemnum=50},
	 { NumText = 101  , item = 30311006,itemnum=100 },
	 { NumText = 101  , item = 30311007,itemnum=100 },
	 { NumText = 101  , item = 30311008,itemnum=100 },
	 { NumText = 101  , item = 30311009,itemnum=100 },
	 { NumText = 101  , item = 30311010,itemnum=100 },
	 { NumText = 102  , item = 30311011,itemnum=300 },
	 { NumText = 102  , item = 30311012,itemnum=300 },
	 { NumText = 102  , item = 30311013,itemnum=300 },
	 { NumText = 103 , item = 30311014,itemnum=500},
	 { NumText = 103 , item = 30311015,itemnum=500},
	 { NumText = 103 , item = 30311016,itemnum=500},
}
x893085_DanrenFB_CanYe_NoBind=38000529
x893085_DanrenFB_CanYe_Bind=38000530
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x893085_OnDefaultEvent( sceneId, selfId,targetId )
--	SetMissionDataEx(sceneId,selfId,MD_CHARTER_LOGIN_TIME,GetMissionDataEx(sceneId,selfId,MD_CHARTER_LOGIN_TIME) + 1)
	BeginEvent(sceneId)
		if sceneId == 1 then
			AddText(sceneId,"#{DRFB_130111_84}")
		elseif sceneId == 2 then
			AddText(sceneId,"#{DRFB_130111_06}")
		else
			AddText(sceneId,"#{DRFB_130111_85}")
		end
		AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_07}",10,0)
		AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_08}",6,1)
		AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_196}",6,5)--¶Ò»»
		AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_252}",6,4) --ÁìÈ¡
		AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_09}",11,2)
		AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_208}",11,3)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--»ñµÃ·¨Ìû
--**********************************
function x893085_GetFaTie(sceneId,selfId,nIsOk)
	local nDayCanGet = GetMissionDataEx(sceneId,selfId,MD_DANRENFB_GETTIME)
	--10 0 1 2 3 4
	local nCostMoney = 0;
	local nSaveData = 4;
	if nDayCanGet == 0 then
		nSaveData = 1
		nCostMoney = 10
	elseif nDayCanGet == 1 then
		nSaveData = 2
		nCostMoney = 10
	elseif nDayCanGet == 2 then
		nSaveData = 3
		nCostMoney = 15
	elseif nDayCanGet == 3 then
		nSaveData = 4
		nCostMoney = 20	
	elseif nDayCanGet == 10 then
		nSaveData = 0
	else
		x893085_NotifyMsg(sceneId,selfId,"#{DRFB_130111_254} "..nDayCanGet)
		return
	end
	local nMoneyJZ = GetMoneyJZ(sceneId,selfId)
	local nMoneyJB = GetMoney(sceneId,selfId)
	if nCostMoney > nMoneyJZ + nMoneyJB then
		x893085_NotifyMsg(sceneId,selfId,"Vàng khóa cüa bÕn thiªu, không th¬ ð±i!")
		return
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId, nCostMoney * 10000)
	SetMissionDataEx(sceneId,selfId,MD_DANRENFB_GETTIME,nSaveData)
	BeginAddItem(sceneId)
	AddItem( sceneId,x893085_DanrenFB_Ticket_Bind, 50 )
	if EndAddItem(sceneId,selfId) <= 0 then
		x893085_NotifyMsg(sceneId,selfId,"#{DRFB_130111_255}")
		return
	end
	AddItemListToHuman(sceneId,selfId)
	x893085_NotifyMsg(sceneId,selfId,format("BÕn ðã ðÕt ðßþc %s!",50,GetItemName(sceneId,x893085_DanrenFB_Ticket_Bind)))
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, nSaveData)
		UICommand_AddInt( sceneId, 0)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,20151207)
	return
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x893085_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nOperation = GetNumText()
	if nOperation == 0 then
		if GetLevel(sceneId,selfId) < 75 then
			BeginEvent( sceneId )
				AddText( sceneId, "#{DRFB_130111_38}" )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		local  nTodayTime = mod(GetMissionDataEx( sceneId, selfId, MD_DANRENFB_DAYTIME ),100)
		local  nLineData = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )
		local  ItemUseNum = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_ITEMTIME )
		local  nowdata = GetDayTime()
		local  missdata = floor(ItemUseNum/1000)
		if nowdata ~= missdata then
			SetMissionDataEx( sceneId, selfId, MD_DANRENFB_ITEMTIME,0 )
			ItemUseNum = 0
		end
		if nLineData < 0 then
			nLineData = 0
		elseif nLineData > 4 then
			nLineData = 4
		end
		local cennustimes = (x893085_g_DanrenFB_ComboList[nLineData + 1].rate - nTodayTime) + 25 - mod(ItemUseNum,1000)
		if cennustimes < 0 then
			cennustimes = 0
		end
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,nLineData + 1);--ÏÔÊ¾¹ÖÎï¼¸ÐÐ
			if nTodayTime < x893085_g_DanrenFB_ComboList[nLineData + 1].rate then
				UICommand_AddInt(sceneId,1)--Ãâ·Ñ¿ª·ÅµÚ¼¸¸ö½±ÀøµÈ¼¶ »ù´¡½±Àø£¬2±¶½±Àø¡­¡­×¢Òâ×î´óÎª5
			else
				UICommand_AddInt(sceneId,0)--Ãâ·Ñ¿ª·ÅµÚ¼¸¸ö½±ÀøµÈ¼¶ »ù´¡½±Àø£¬2±¶½±Àø¡­¡­×¢Òâ×î´óÎª5
			end
			UICommand_AddInt(sceneId,cennustimes)--¿ÉÊ¹ÓÃµÄÎåÐÐ·¨ÌûÊýÁ¿*10
			UICommand_AddInt(sceneId,targetId);--½ÓÈÎÎñµÄNPC ID
			UICommand_AddInt(sceneId,(GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )*5));-- Äúµ±Ç°ÒÑ³É¹¦ÌôÕ½#G"..tostring(math.floor(g_DanrenFB_MaxBossKilled/5)).."²ã#cfff263
			UICommand_AddInt(sceneId,((GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )*5)+5));--»÷É±ÈÎÒâ¶ÔÊÖÊ±¾ù¿É»ñµÃ#G"..tostring(g_DanrenFB_LilianBase).."µã#cfff263ÎäÑ§ÐÄµÃ¡£
			UICommand_AddInt( sceneId, 1)--lastawardType	ÉÏ´ÎµÄ±¶Êý
			UICommand_AddInt(sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,x893085_DanrenFB_Ticket_NoBind,x893085_DanrenFB_Ticket_Bind))
			EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,20130225)

	end
	--³ÆºÅ¶Ò»»
	if nOperation == 1 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{DRFB_130111_86}")
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_10}",6,10)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_11}",6,11)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_12}",6,12)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_13}",6,13)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_14}",6,14)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if nOperation == 2 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{DRFB_130111_23}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperation == 3 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{WLMJ_130121_73}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperation == 4 then
--		SetMissionDataEx(sceneId,selfId,MD_DANRENFB_GETTIME,10)
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId, GetMissionDataEx(sceneId,selfId,MD_DANRENFB_GETTIME))
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,20151207)
--		TryRecieveItem( sceneId, selfId, 38000527, 1)
	end
	if nOperation == 5 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{DRFB_130111_197}")
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_198}",6,100)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_199}",6,101)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_200}",6,102)
			AddNumText(sceneId,x893085_g_scriptId,"#{DRFB_130111_201}",6,103)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nOperation >= 10 and nOperation <= 14 then
		nOperation = nOperation - 9
		local nAgnameData = {
			{1114,"#{DRFB_130111_16}","#{DRFB_130111_21}"},
			{1115,"#{DRFB_130111_17}","#{DRFB_130111_94}"},
			{1116,"#{DRFB_130111_18}","#{DRFB_130111_95}"},
			{1117,"#{DRFB_130111_19}","#{DRFB_130111_96}"},
			{1118,"#{DRFB_130111_20}","#{DRFB_130111_97}"},
		}
		local nIsHave = LuaFnCheckIsHaveTitleByIndex(sceneId, selfId,nAgnameData[nOperation][1])
		if nIsHave == 1 then
			x893085_NotifyMsg(sceneId,selfId,"#{DRFB_130111_15}")
			return
		end
		--¼ì²é¹ÖÎï
		local nLineData = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )
		if nLineData > 5 then
			nLineData = 5
		end
		if nOperation > nLineData then
			x893085_NotifyMsg(sceneId,selfId,nAgnameData[nOperation][2])
			return
		end
		--³ÆºÅ¸³Óè
		LuaFnAwardTitleEx(sceneId, selfId,nAgnameData[nOperation][1],-1)
		LuaFnSetCurTitleEx(sceneId,selfId,nAgnameData[nOperation][1])
		x893085_NotifyMsg(sceneId,selfId,nAgnameData[nOperation][3])
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 152, 0)
		if nOperation == 5 then
			local PlayerName = GetName(sceneId,selfId)
			AddGlobalCountNews( sceneId, format("#{_INFOUSR%s}#PÐÕi hi®p träi qua ngàn vÕn ðau kh±, cu¯i cùng chiªn th¡ng tâm ma, ðem Hß Không Huy­n Cänh ðánh bÕi t¤t cä ð¯i thü bên trong. Không chï có thành công làm công lñc tiªn thêm mµt bß¾c, vçn ðã ðÕt ðßþc #Ytr· lÕi nguyên trÕng #Pdanh hào tÕi trong ch¯n giang h° quäng là tán dß½ng!",PlayerName) )       
		end
	end
	if nOperation >= 100 and nOperation <= 103 then
		BeginEvent(sceneId)
		AddText(sceneId,"#{DRFB_130111_202}")
		for i, eventId in x893085_g_MijiBook do
            if nOperation == eventId.NumText then
				AddRadioItemBonus( sceneId, eventId.item, 4 )
            end
        end
		EndEvent(sceneId)
        DispatchMissionContinueInfo(sceneId,selfId,targetId, 88908, 0)
	end
end
--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x893085_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	--´¦ÀíÌá½»ºóµÄÏÔÊ¾Çé¿ö
	--ÎªÁË°²È«£¬ÕâÀïÒª×ÐÏ¸£¬²»ÄÜ³ö´í
	local nItemIndex = -1
		for i, eventId in x893085_g_MijiBook do
		if eventId.item == selectRadioId  then
			nItemIndex = i
		end
	end
	if nItemIndex == -1  then
		x893085_NotifyMsg( sceneId, selfId,"#{DRFB_130111_203}")
		return
	end
	if LuaFnMtl_GetCostNum(sceneId,selfId,x893085_DanrenFB_CanYe_NoBind,x893085_DanrenFB_CanYe_Bind) < x893085_g_MijiBook[nItemIndex].itemnum then
		x893085_NotifyMsg( sceneId, selfId,format("Vui lòng bäo ðäm trong túi ð° cüa bÕn có chÑa %s cái bí t¸ch tàn di®p chßa khóa",x893085_g_MijiBook[nItemIndex].itemnum))
		return
	end
    if LuaFnGetPropertyBagSpace(sceneId, selfId) < 1  then
		x893085_NotifyMsg( sceneId, selfId,"#{DRFB_130111_205}")
		return
	end
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x893085_g_MijiBook[nItemIndex].itemnum,x893085_DanrenFB_CanYe_NoBind,x893085_DanrenFB_CanYe_Bind)
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	local nPos = TryRecieveItem( sceneId, selfId, selectRadioId, 1)
	local szTransferEquip = GetBagItemTransfer( sceneId, selfId, nPos )
    LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 152, 0)
    x893085_NotifyMsg( sceneId, selfId,format("BÕn ðã ðÕt ðßþc mµt cái %s",GetItemName(sceneId,selectRadioId)))
    local PlayerName = GetName(sceneId,selfId)
    AddGlobalCountNews( sceneId, format("#{_INFOUSR%s}#PThông qua #GHß Không Huy­n Cänh #Ptrong ngày qua ngày ma luy®n, r¯t cøc ðem tuy®t thª bí t¸ch #{_INFOMSG%s}#Pt¤t cä#{_ITEMINFO38000529}#Pthu th§p hoàn t¤t, ðem b±n tuy®t thª bí t¸ch thu vào trong túi!",PlayerName,szTransferEquip) )       
end
--**********************************
--ÌáÊ¾ÐÅÏ¢
--**********************************
function x893085_NotifyMsg(sceneId,selfId,Str)
	BeginEvent( sceneId )
		AddText( sceneId, Str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
