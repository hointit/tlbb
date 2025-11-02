--ÈÈÂôÔª±¦ NPC
--×¢Òâ±¾½Å±¾º¬ÓÐËæÉíÔª±¦Ïà¹Ø¹¦ÄÜ£¬ÇëÒ»¶¨²ÎÕÕÏÖÓÐµÄÀý×Ó½øÐÐÐÞ¸Ä¡£
--[MODIFY 2019-6-26 13:46:57 XYZ QQ857904341 Ôö¼ÓÅúÁ¿¶Ò»»ÏµÍ³]
x181002_g_scriptId 	= 181002
x181002_g_buyrate 	= 0.5

x181002_g_shoptableindex=151 --ÒÑ¾­·ÏÆúÁË£¬ÏÖÔÚÓÃ188ºÍ189
x181002_g_goodact		= 1		--ÈÈÂôÔª±¦ÉÌµê
x181002_g_YuanBaoIntro	= 18	--Ôª±¦½éÉÜ
x181002_g_eventList = {}

--ÒÔÏÂÊÇÅúÁ¿¶Ò»»ÏµÍ³
x181002_g_ExchangeItem = {
	[200] = {needItem = 39901012,needItemNum = 100,nPrizeItem = 10141865,nPrizeItemNum = 1}, --Ï¼ÉÏÏÉ
	[201] = {needItem = 39901012,needItemNum = 400,nPrizeItem = 10553108,nPrizeItemNum = 1}, --ÖØÂ¥¼ç
	[202] = {needItem = 39901012,needItemNum = 1200,nPrizeItem = 10553109,nPrizeItemNum = 1}, --ÕæÖØÂ¥¼ç
	--
	[300] = {needItem = 39901013,needItemNum = 1,nPrizeItem = 30008002,nPrizeItemNum = 1}, --ÌìÁéµ¤
	[301] = {needItem = 39901013,needItemNum = 2,nPrizeItem = 30008117,nPrizeItemNum = 1}, --ÐþÁéµ¤
	[302] = {needItem = 39901013,needItemNum = 5,nPrizeItem = 20310166,nPrizeItemNum = 70}, --½ð²ÏË¿*70
	[303] = {needItem = 39901013,needItemNum = 20,nPrizeItem = 38000637,nPrizeItemNum = 1}, --ÕæÔª×ÏÌå·û
}
x181002_g_ExchangeMaterial = {
	[10141865] = {needItem = 39901012,needItemNum = 100,nPrizeItemNum = 1},
	[10553108] = {needItem = 39901012,needItemNum = 400,nPrizeItemNum = 1},
	[10553109] = {needItem = 39901012,needItemNum = 1200,nPrizeItemNum = 1},
	[30008002] = {needItem = 39901013,needItemNum = 1,nPrizeItemNum = 1},
	[30008117] = {needItem = 39901013,needItemNum = 2,nPrizeItemNum = 1},
	[20310166] = {needItem = 39901013,needItemNum = 5,nPrizeItemNum = 70},
	[38000637] = {needItem = 39901013,needItemNum = 20,nPrizeItemNum = 1},	
}
--±¦Ê¯¶Ò»»È¯ÒªÇó
x181002_g_GemExchange = {
	[4] = 30900130,
	[5] = 30900131,
	[6] = 30900132,
	[7] = 30900133,
}
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x181002_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )
		strText = "    Mau ðªn xem xét nhé, toàn thành thß½ng ph¦m bán chÕy, giá cä thích hþp, khách quan nhanh mua vài món nào, tuy®t ð¯i siêu giá tr¸, bao bÕn mua sau ðó tr· v« t¯i nay n¢m m½ ð«u ðã tiªu ni"
		AddText( sceneId, strText )
		
		--20190626¿ª·ÅÁðÁ§Ã÷Öé¡¢ÔÂ°×Ã÷Öé¶Ò»»ÏµÍ³
		AddNumText( sceneId, x181002_g_scriptId, "#G#{TJMZYCL_130322_02}", 6, 100)
--		AddNumText( sceneId, x181002_g_scriptId, "#GÊ¹ÓÃÔÂ°×ÕäÖé¶Ò»»½±Àø", 6, 101)
		--20190626¿ª·Å±¦Ê¯¶Ò»»
		AddNumText( sceneId, x181002_g_scriptId, "#{BSDHQ_140327_02}", 6, 102)
		
		AddNumText( sceneId, x181002_g_scriptId, "Mua nhi®t mÕi thß½ng ph¦m", 7, x181002_g_goodact)
		AddNumText( sceneId, x181002_g_scriptId, "Kim nguyên bäo gi¾i thi®u", 11, x181002_g_YuanBaoIntro)
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x181002_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nOperation = GetNumText()
	if nOperation == x181002_g_goodact then
	--ÐÂµÄÔª±¦ÉÌµê
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, 1)
			UICommand_AddInt( sceneId, 2 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 888902)
	elseif nOperation == x181002_g_YuanBaoIntro	then
		BeginEvent( sceneId )
			AddText( sceneId, "#{INTRO_YUANBAO}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif nOperation == 100 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{TJMZYCL_130322_16}" )
			AddNumText( sceneId, x181002_g_scriptId, "Lßu Ly Minh Châu ð±i Hà Thßþng Tiên", 6, 200) --Ï¼ÉÏÏÉ
			AddNumText( sceneId, x181002_g_scriptId, "#{TJMZYCL_130322_18}", 6, 201) --ÖØÂ¥¼ç
			AddNumText( sceneId, x181002_g_scriptId, "#{TJMZYCL_130322_19}", 6, 202) --ÕæÖØÂ¥¼ç
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif nOperation == 101 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{TJMZYCL_130322_03}" )
			AddNumText( sceneId, x181002_g_scriptId, "#{TJMZYCL_130322_04}", 6, 300) --ÌìÁéµ¤
			AddNumText( sceneId, x181002_g_scriptId, "#{TJMZYCL_130322_05}", 6, 301) --ÐþÁéµ¤
			AddNumText( sceneId, x181002_g_scriptId, "#{TJMZYCL_130322_06}", 6, 302) --½ð²ÏË¿*70
			--AddNumText( sceneId, x181002_g_scriptId, "#{TJMZYCL_130322_07}", 6, 303) --ÕæÔª×ÏÌå·û
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif nOperation == 102 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{BSDHQ_140327_03}" )
			AddNumText( sceneId, x181002_g_scriptId, "#{BSDHQ_140327_05}", 6, 999) --4
			AddNumText( sceneId, x181002_g_scriptId, "#{BSDHQ_140327_06}", 6, 998) --5
			AddNumText( sceneId, x181002_g_scriptId, "#{BSDHQ_140327_07}", 6, 997) --6
			AddNumText( sceneId, x181002_g_scriptId, "#{BSDHQ_140327_08}", 6, 996) --7
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	--ÅúÁ¿¶Ò»»ÏµÍ³
	if x181002_g_ExchangeItem[nOperation] ~= nil then
		BeginEvent(sceneId)	
			local c_Str = format("    V¸ thiªu hi®p này, nªu bÕn có ðßþc #G%s#W viên #Y%s#W, ti®n có th¬ lúc này ð±i #G%s#W cái #Y%s#W .#r#G chú ý: BÕn ð±i ph¥n thß·ng cä hai là v§t ph¦m c¯ ð¸nh.#W",x181002_g_ExchangeItem[nOperation].needItemNum,
								GetItemName(sceneId,x181002_g_ExchangeItem[nOperation].needItem),
								x181002_g_ExchangeItem[nOperation].nPrizeItemNum,
								GetItemName(sceneId,x181002_g_ExchangeItem[nOperation].nPrizeItem))
		AddText(sceneId,c_Str)
			AddRadioItemBonus( sceneId, x181002_g_ExchangeItem[nOperation].nPrizeItem, 4 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		DispatchMissionContinueInfo(sceneId,selfId,targetId, x181002_g_scriptId, 0)
		return
	end
	--±¦Ê¯¶Ò»»ÏµÍ³
	if nOperation >= 996 and nOperation <= 999 then
		--ÕâÀïÎªÁËÅäºÏ×Öµä£¬ÉÏÍ·µÄÐ´·¨
		local nStrDictionary = {
			[999] = {str = "#{BSDHQ_140327_10}",start = 15},
			[998] = {str = "#{BSDHQ_140327_11}",start = 16},
			[997] = {str = "#{BSDHQ_140327_12}",start = 17},
			[996] = {str = "#{BSDHQ_140327_13}",start = 18},
		}
		BeginEvent( sceneId )
			AddText( sceneId, nStrDictionary[nOperation].str )
			for i = 0,11 do
				AddNumText( sceneId, x181002_g_scriptId, "#{BSDHQ_140327_"..tostring(nStrDictionary[nOperation].start + i * 5).."}", 6, 1000 + (nStrDictionary[nOperation].start + i * 5)) --4
			end
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	--´Ë´¦Çø¶ÎÖ»¸ø±¦Ê¯¶Ò»»ÏµÍ³ÓÃ£¬ÆäËû²»ÒªÕ¼ÓÃ
	if nOperation >= 1000 and nOperation <= 2000 then
		local nGemTable = {[14] =50301001,[15] =50401001,[16] =50501001,[17] =50601001,[18] =50701001,[19] =50301002,[20] =50401002,[21] =50501002,[22] =50601002,[23] =50701002,[24] =50302001,[25] =50402001,[26] =50502001,[27] =50602001,[28] =50702001,[29] =50302002,[30] =50402002,[31] =50502002,[32] =50602002,[33] =50702002,[34] =50302003,[35] =50402003,[36] =50502003,[37] =50602003,[38] =50702003,[39] =50302004,[40] =50402004,[41] =50502004,[42] =50602004,[43] =50702004,[44] =50303001,[45] =50403001,[46] =50503001,[47] =50603001,[48] =50703001,[49] =50312001,[50] =50412001,[51] =50512001,[52] =50612001,[53] =50712001,[54] =50312002,[55] =50412002,[56] =50512002,[57] =50612002,[58] =50712002,[59] =50312003,[60] =50412003,[61] =50512003,[62] =50612003,[63] =50712003,[64] =50312004,[65] =50412004,[66] =50512004,[67] =50612004,[68] =50712004,[69] =50313004,[70] =50413004,[71] =50513004,[72] =50613004,[73] =50713004,}
		local nGemIndex = nGemTable[nOperation - 1000]
		if nGemIndex == nil then
			BeginEvent( sceneId )
				AddText( sceneId, "d¸ch vø ðoan dæ li®u d¸ thß¶ng, tÕm d×ng Bäo ThÕch ð±i" )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		local nGemLevel = mod(floor(nGemIndex/100000),10)
		local nNeedMaterial = x181002_g_GemExchange[nGemLevel]
		if LuaFnGetAvailableItemCount(sceneId,selfId,nNeedMaterial) < 1 then
			BeginEvent( sceneId )
				AddText( sceneId, "#{BSDHQ_140327_74}" )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		if LuaFnGetMaterialBagSpace(sceneId,selfId) < 1 then
			BeginEvent( sceneId )
				AddText( sceneId, "#{BSDHQ_140327_75}" )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,nNeedMaterial,1)
		TryRecieveItem(sceneId,selfId,nGemIndex,1);
		LuaFnAuditExchangeLog(sceneId, selfId,nGemIndex,1) --¼ÇÂ¼Ò»ÏÂ
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		BeginEvent( sceneId )
		AddText( sceneId, "bÕn ð±i mµt cái"..GetItemName(sceneId,nGemIndex) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x181002_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	for i, findId in x181002_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
	if x181002_g_ExchangeMaterial[selectRadioId] ~= nil then
		local nNeedItemID = x181002_g_ExchangeMaterial[selectRadioId].needItem
		local nNeedItemNum = x181002_g_ExchangeMaterial[selectRadioId].needItemNum
		local nPrizeItem = selectRadioId
		local nPrizeItemNum = x181002_g_ExchangeMaterial[selectRadioId].nPrizeItemNum
		if LuaFnGetAvailableItemCount(sceneId,selfId,nNeedItemID) < nNeedItemNum then
			BeginEvent( sceneId )
				AddText( sceneId, "Trong túi ð° cüa bÕn không ðü s¯ lßþng cüa "..GetItemName(sceneId,nNeedItemID).."ho£c mang theo "..GetItemName(sceneId,nNeedItemID).."ðã b¸ khóa, không th¬ tiªn hành ð±i" )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		--ÕâÀïÒòÎªÉæ¼°°ó¶¨ÎÊÌâËùÒÔ±ØÐëÊ¹ÓÃtryreceiveitemÀ´·¢·Å½±Àø
		--¶ÔÓ¦¶à¸öÎïÆ·ÇëÊ¹ÓÃÔÚÎïÆ·ÁÐ±íÖÐÌí¼Ó°ó¶¨ÊôÐÔ
		if nPrizeItemNum > 1 then
			BeginAddItem( sceneId )
			AddItem( sceneId, nPrizeItem, nPrizeItemNum )
			local nSpace = EndAddItem( sceneId, selfId )
			if nSpace <= 0 then 
				BeginEvent( sceneId )
					AddText( sceneId, "#{TJMZYCL_130322_12}" )
				EndEvent( sceneId )
				DispatchMissionTips( sceneId, selfId )
				return
			end
			AddItemListToHuman(sceneId,selfId)
		else
			if LuaFnGetPropertyBagSpace( sceneId, selfId) < 1  then
				BeginEvent( sceneId )
					AddText( sceneId, "#{TJMZYCL_130322_12}" )
				EndEvent( sceneId )
				DispatchMissionTips( sceneId, selfId )
				return
			end
			local nNewPos = TryRecieveItem(sceneId,selfId,nPrizeItem,1);
			if LuaFnGetItemBindStatus(sceneId,selfId,nNewPos) ~= 1 then
			   LuaFnItemBind(sceneId,selfId,nNewPos)
			end
		end
		--ÏÖÔÚ¿ªÊ¼¿Û³ýÎïÆ·
		LuaFnDelAvailableItem(sceneId,selfId,nNeedItemID,nNeedItemNum)
		BeginEvent( sceneId )
			AddText( sceneId, GetItemName(sceneId,nPrizeItem).."#HÐ±i thành công! Vui lòng m· túi ð° tiªn hành ki¬m tra." )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		LuaFnAuditExchangeLog(sceneId, selfId,nPrizeItem,nPrizeItemNum) --¼ÇÂ¼Ò»ÏÂ
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		return
	end
end

--**********************************
--°´ÐèÀ´µ¯³öÉÌµê£¬·ÖÎªËæÉíÉÌµêºÍNPCÉÌµê
--**********************************
function x181002_NewDispatchShopItem(sceneId,selfId,targetId,shopId)
	if targetId >= 0 then
		DispatchShopItem( sceneId, selfId,targetId, shopId )
	else
		DispatchNoNpcShopItem( sceneId, selfId, shopId )
	end
end


--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x181002_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x181002_g_eventList do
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
function x181002_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x181002_g_eventList do
		if missionScriptId == findId then
			x181002_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			x181002_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end
--**********************************
--¼ÌÐø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x181002_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x181002_g_eventList do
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