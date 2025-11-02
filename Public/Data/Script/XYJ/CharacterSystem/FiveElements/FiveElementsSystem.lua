---===================================================
--ÎåÐÐ±¦¼ø-Ö÷ÏµÍ³
--Author£ºåÐÒ£×Ó
--QQ:857904341
---===================================================
---Êý¾Ý½á¹¹
-- [0] [0] [0] [0] [0] [000] SIGN_LEVLE1 - 5 LEVEL
--UI CODE
--2019032701 ÎåÐÐ±¦¼øÖ÷½çÃæ
--2019032702 ÎåÐÐ±¦¼øÄý¾Û
--2019032703 ð½½ð±¦ÓñÊôÐÔÑ¡Ôñ     0
--2019032704 ð½½ð±¦Óñ´ãÏ´ÊôÐÔÑ¡Ôñ
--2019032705 ÔÆË®±¦ÓñÊôÐÔÑ¡Ôñ     1
--2019032706 ÔÆË®±¦Óñ´ãÏ´ÊôÐÔÑ¡Ôñ
--2019032707 ÔÆË®±¦ÓñÊôÐÔÑ¡Ôñ     3
--2019032708 ÔÆË®±¦Óñ´ãÏ´ÊôÐÔÑ¡Ôñ
--2019032709 ÎåÐÐ±¦¼øÄý¾Û¸üÐÂ
--2019032710 ÎåÐÐ±¦¼ø´ãÏ´
--2019032711 ÎåÐÐ±¦¼ø´ãÏ´ÁÙÊ±½á¹û 5args 0-4
--2019032812 ÎåÐÐ±¦¼ø×Ô¶¯´ãÏ´Í£Ö¹
--2019032813 ±¦Óñ´ãÏ´ÊôÐÔÑ¡ÔñË¢ÐÂ
x990018_g_scriptId = 990018
x990018_g_YHLQ_Cost = 150
x990018_g_CostMoney = {  2000 , 5000 , 8000 ,12000 ,16000 , 20000 , 25000 , 30000 , 40000 ,50000}
x990018_g_CostItemCount = {  2 , 5 , 8 ,12 ,16 , 20 , 25 , 30 , 40 ,50}
x990018_g_ElementsName =  {"Loan Kim Bäo Ng÷c"  ,"Vân Thüy Bäo Ng÷c" ,"Kiªn Mµc Bäo Ng÷c","Thiên Höa Bäo Ng÷c" ,"TÑc Th± Bäo Ng÷c" }
x990018_g_ElementsValueName = {
	[ 1 ] = {
		"Bång công",
		"Höa công",
		"Huy«n công",
		"Ðµc công",
	},
	[ 2 ] = {
		"#{ZZZB_150811_172}",
		"#{ZZZB_150811_173}",
		"#{ZZZB_150811_174}",
		"#{ZZZB_150811_175}",
		"#{ZZZB_150811_176}",
		"#{ZZZB_150811_177}",
		"#{ZZZB_150811_178}",
		"#{ZZZB_150811_179}",
	},
	[ 3 ] = {
		"#{ZYYH_120824_19}",
	},
	[ 4 ] = {
		"#{ZZZB_150811_182}",
		"#{ZZZB_150811_183}",
	},
	[ 5 ] = {
		"#{ZYYH_120824_18}",
	},
}

--**********************************
--µ÷ÊÔ½Ó¿Ú
--**********************************
function x990018_Debug(sceneId,selfId)
--	local CanCohesion = JZGetFiveElementsIndexCanDoCohesion(sceneId,selfId)
--	x990018_NotifyTip( sceneId, selfId, "CanCohesion "..CanCohesion )
--	for i = 456,191  do
--		SetMissionData(sceneId,selfId,i,0)
--	end
--	SetMissionData(sceneId,selfId,Five_Elements_Type,0)
--	for i = 1,50 do
--		TryRecieveItem( sceneId, selfId, 38001454 , 1 )
--	end
	
end
--**********************************
--ÎåÐÐ±¦¼øÊôÐÔÍ³¼Æ½Ó¿Ú
--**********************************
function x990018_GetFiveElementsData(sceneId,selfId)
	local FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR = 0,0,0,0
	local FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR = 0,0,0,0
	local FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF = 0,0,0,0
	local FE_CC_AT,FE_CC_DE,FE_BLOOD,FE_MINGZHONG = 0,0,0,0
	local DataGroup_A = {FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR}
	local DataGroup_B = {FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR,FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF}
	local DataGroup_C = {FE_CC_AT,FE_CC_DE}
	for i = 1,5 do
		local bElementsValue =JZLua_GetFiveElementsValueWithEquipAndJade(sceneId,selfId,i - 1)
					

		if bElementsValue == nil or bElementsValue < 0 then
			bElementsValue = 0
		end
		local bElementsType	= JZGetFiveElements_ElementsType(sceneId, selfId, i - 1 )
		--BroadMsgByChatPipe(sceneId, selfId,"iÐòºÅ£º"..i.."  bElementsType:"  ..bElementsType.."    bElementsValue²âÊÔ" ..bElementsValue	, 4	);		
		if i == 3 or i == 5 then --ÃüÖÐºÍÑªÉÏÏÞ
			if i == 3 then
				FE_MINGZHONG = bElementsValue --ÃüÖÐ
			elseif i == 5 then
				FE_BLOOD = bElementsValue --ÑªÉÏÏÞ
			end
		end
		if i == 1 or i == 2 or i == 4 then
			if i == 1 then
				if bElementsType == 1 then
					FE_ICE_ATTR = bElementsValue
				elseif bElementsType == 2 then
					FE_FIRE_ATTR = bElementsValue
				elseif bElementsType == 3 then
					FE_LIGHT_ATTR = bElementsValue
				elseif bElementsType == 4 then
					FE_POISION_ATTR = bElementsValue
				end
			end
			if i == 2 then
				if bElementsType == 1 then
					FE_DEC_ICE_ATTR = bElementsValue
				elseif bElementsType == 2 then
					FE_DEC_FIRE_ATTR = bElementsValue
				elseif bElementsType == 3 then
					FE_DEC_LIGHT_ATTR = bElementsValue
				elseif bElementsType == 4 then
					FE_DEC_POISION_ATTR = bElementsValue
				elseif bElementsType == 5 then
					FE_ICE_DEF = bElementsValue
				elseif bElementsType == 6 then
					FE_FIRE_DEF = bElementsValue
				elseif bElementsType == 7 then
					FE_LIGHT_DEF = bElementsValue
				elseif bElementsType == 8 then
					FE_POISION_DEF = bElementsValue	--¼õ¶¾¿¹ÐÔ [BUG 171]
				end
			end
			if i == 4 then
				if bElementsType == 1 then
					FE_CC_AT = bElementsValue
				elseif bElementsType == 2 then
					FE_CC_DE = bElementsValue
				end
			end
		end
	end
	return FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR,FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR,FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF,FE_CC_AT,FE_CC_DE,FE_BLOOD,FE_MINGZHONG
end
--**********************************
--ÎåÐÐ±¦¼ø½Ó¿Ú
--**********************************
function x990018_Operation(sceneId,selfId,A, B, C, D, E, F)
	if GetLevel(sceneId,selfId) < 85 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_114}" )
		return
	end
	if A == 1 then --Äý¾Û
		x990018_FiveElementsCohesion(sceneId,selfId)
		return
	end
	if A == 2 then --Äý¾ÛÊôÐÔÑ¡Ôñ
		x990018_FiveElementsCohesion_Select(sceneId,selfId,B,C)
	end
	if A == 3 then --Äý¾ÛÖØÏ´ÊôÐÔÑ¡Ôñ
		x990018_FiveElementsCohesion_Rewash(sceneId,selfId,B,C,D)
	end
	if A == 4 then --´ãÏ´Ìá½»
		x990018_FiveElementsCohesion_Wash(sceneId,selfId,B,C)
	end
	if A == 5 then --´ãÏ´Ìæ»»
		x990018_FiveElementsCohesion_Wash_OK(sceneId,selfId,B)
	end
end
--**********************************
--ÎåÐÐ±¦¼ø´ãÏ´
--**********************************
function x990018_FiveElementsCohesion_Wash_Tihuan(sceneId,selfId,nIndex)
	
	if nIndex < 0 or nIndex > 4 then
		return
	end
	local TargetGr = {}
	local MissionData = {MD_FIVE_ELEMENTS_ATTR_1,MD_FIVE_ELEMENTS_ATTR_2,MD_FIVE_ELEMENTS_ATTR_3,MD_FIVE_ELEMENTS_ATTR_4,MD_FIVE_ELEMENTS_ATTR_5}
	for i = 1,5 do
		----------------------------------------
		TargetGr[i] = GetMissionData(sceneId,selfId,MissionData[i])
		---------------------------------------	
	end
	if TargetGr == {0,0,0,0,0} then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_227}" )
		return
	end
	local nLevel = JZGetFiveElements_ElementsLevel(sceneId,selfId,nIndex)
	if nLevel <= 0 then
		x990018_NotifyTip( sceneId, selfId, "#{GCBankAddItemHandler_Info_Err_Command}" )
		return
	end
	local FinalData = 0
	for i = 1,5 do
		local Factor = 1000 * 10 ^ (i-1)
		FinalData = FinalData + Factor * TargetGr[i]
	end
	FinalData = FinalData + nLevel
	--x990018_NotifyTip( sceneId, selfId, FinalData )
	SetMissionData(sceneId,selfId,456 + tonumber(nIndex),FinalData)
	x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_229}" )
	LuaFnRefreshEngine(sceneId,selfId)
end
function x990018_FiveElementsCohesion_Wash_OK(sceneId,selfId,nIndex)
	--Ìæ»»ºó
	if nIndex < 0 or nIndex > 4 then
		return
	end
	local TargetGr = {}
	local MissionData = {MD_FIVE_ELEMENTS_ATTR_1,MD_FIVE_ELEMENTS_ATTR_2,MD_FIVE_ELEMENTS_ATTR_3,MD_FIVE_ELEMENTS_ATTR_4,MD_FIVE_ELEMENTS_ATTR_5}
	for i = 1,5 do
		----------------------------------------
		TargetGr[i] = GetMissionData(sceneId,selfId,MissionData[i])
		---------------------------------------
	end
	if TargetGr == {0,0,0,0,0} then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_227}" )
		return
	end
	local nAllJadeExtend_After = 0
	for i = 1 , 5 do
		if TargetGr[ i ] >= 0 and TargetGr[ i ]  < 5 then				
			local nExtendValue = JZGetFiveElements_JadeExtend( nIndex, TargetGr[ i ] )				
			nAllJadeExtend_After = nAllJadeExtend_After + nExtendValue
		end
	end
	local bElementsActive = JZIsFiveElements_ElementsActive(sceneId,selfId, nIndex )
	local nAllJadeExtend_Befor = 0
	if bElementsActive == 1 then
		for i = 1 , 5 do
			local bJadeType = JZGetFiveElements_JadeType(sceneId,selfId, nIndex  , i  - 1)				
			if bJadeType >= 0 and bJadeType < 5 then
				local nExtendValue = JZGetFiveElements_JadeExtend( nIndex ,  bJadeType)			
				nAllJadeExtend_Befor = nAllJadeExtend_Befor + nExtendValue
			end
		end
	end
	if nAllJadeExtend_Befor < nAllJadeExtend_After then
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,"#cfff263Thay ð±i xác nh§n")
			UICommand_AddString(sceneId,"#{ZZZB_151105_03}")
			UICommand_AddInt(sceneId,1033)
			UICommand_AddInt(sceneId,nIndex)  --ÐÂÔö½Ó¿Ú
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,201812311)
		return
	else
		x990018_NotifyTip( sceneId, selfId, "Sau khi tôi luy®n ngû hành nguyên khí t±ng tång thêm hi®u quä th¤p h½n tôi luy®n ti«n hi®u quä, không cho phép thay!" )
		return
	end
end
function x990018_BuyMaterial_Wash(sceneId,selfId,nIndex)
	local HaveMaterial1 = LuaFnGetAvailableItemCount(sceneId, selfId,20800035)
	local HaveMaterial2 = LuaFnGetAvailableItemCount(sceneId, selfId,20800036)
	local BuyNum = 5-(HaveMaterial1 + HaveMaterial2)
	local NeedCost = BuyNum * x990018_g_YHLQ_Cost
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < NeedCost then
		x990018_NotifyTip( sceneId, selfId, "#{JXPVP_170814_48}" )
		return
	end
	if LuaFnGetMaterialBagSpace( sceneId, selfId) < 1  then
		x990018_NotifyTip( sceneId, selfId,"Cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
		return 		 
	end
	for i = 1,BuyNum do
		TryRecieveItem(sceneId,selfId,20800035,1)
	end
	LuaFnCostYuanBao(sceneId,selfId,NeedCost)
	x990018_FiveElementsCohesion_Wash(sceneId,selfId,nIndex,1)
end
function x990018_FiveElementsCohesion_Wash(sceneId,selfId,nIndex,nYuanBao)
	if nIndex < 0 or nIndex > 4 then
		return
	end
	
	local bElementsActive = JZIsFiveElements_ElementsActive(sceneId,selfId, nIndex )
	local nAllJadeExtend_Befor = 0
	if bElementsActive == 1 then
		for i = 1 , 5 do
			local bJadeType = JZGetFiveElements_JadeType(sceneId,selfId, nIndex  , i  - 1)				
			if bJadeType >= 0 and bJadeType < 5 then
				local nExtendValue = JZGetFiveElements_JadeExtend( nIndex ,  bJadeType)			
				nAllJadeExtend_Befor = nAllJadeExtend_Befor + nExtendValue
			end
		end
	end
	if nAllJadeExtend_Befor >= 100 then
		x990018_NotifyTip( sceneId, selfId,"#{ZZZB_151105_02}" )
		return 	
	end
	
	--Ìæ»»Ç°
	local HaveMaterial1 = LuaFnGetAvailableItemCount(sceneId, selfId,20800035)
	local HaveMaterial2 = LuaFnGetAvailableItemCount(sceneId, selfId,20800036)
	local BuyNum = 5-(HaveMaterial1 + HaveMaterial2)
	local NeedCost = BuyNum * x990018_g_YHLQ_Cost
	if (HaveMaterial1 + HaveMaterial2) < 5 then
		if nYuanBao == 1 then --kim nguyên bäo xác nh§n mua
			BeginUICommand(sceneId)
				UICommand_AddString(sceneId,"#cfff263Kim nguyên bäo xác nh§n mua")
				UICommand_AddString(sceneId,"#cfff263Trên ngß¶i bÕn Thiªu ng÷c hoa linh tuy«n, h® th¯ng s¨ tñ ðµng kh¤u tr× cüa bÕn #G"..tostring((5-(HaveMaterial1 + HaveMaterial2)) * x990018_g_YHLQ_Cost).." kim nguyên bäo #cfff263ðªn tiªn hành tôi luy®n, bÕn xác nh§n sao")
				UICommand_AddInt(sceneId,1032)
				UICommand_AddInt(sceneId,nIndex)  --ÐÂÔö½Ó¿Ú
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId,201812311)
			return
		elseif nYuanBao == 2 then--×Ô¶¯´ãÏ´
			x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_224}" )
			BeginUICommand(sceneId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 2019032812)
			return
		else
			local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
			if nYuanBao < NeedCost then
				x990018_NotifyTip( sceneId, selfId, "#{JXPVP_170814_48}" )
				return
			end
			if LuaFnGetMaterialBagSpace( sceneId, selfId) < 1  then
				x990018_NotifyTip( sceneId, selfId,"Cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
				return 		 
			end
			for i = 1,BuyNum do
				TryRecieveItem(sceneId,selfId,20800035,1)
			end
			LuaFnCostYuanBao(sceneId,selfId,NeedCost)
		end
--		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_224}" )
--		return
	end
	
	if x990018_CostMaterial(sceneId,selfId,5,10000,20800035,20800036) == 0 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_224}" )
		return
	end
	local target = {random(0,4),random(0,4),random(0,4),random(0,4),random(0,4)}
	if nYuanBao == 2 then --×Ô¶¯´ãÏ´×´Ì¬
		local nAllJadeExtend_After = 0
		for i = 1 , 5 do
			if target[ i ] >= 0 and target[ i ]  < 5 then				
				local nExtendValue = JZGetFiveElements_JadeExtend( nIndex, target[ i ] )				
				nAllJadeExtend_After = nAllJadeExtend_After + nExtendValue
			end
		end
		--/////////////////»ñÈ¡¾É×´Ì¬
		if nAllJadeExtend_After == 100 then
			local MissionData = {MD_FIVE_ELEMENTS_ATTR_1,MD_FIVE_ELEMENTS_ATTR_2,MD_FIVE_ELEMENTS_ATTR_3,MD_FIVE_ELEMENTS_ATTR_4,MD_FIVE_ELEMENTS_ATTR_5}
			for i = 1,5 do
			-------------------------------------------
				SetMissionData(sceneId,selfId,MissionData[i],target[i])
			----------------------------------------------
			end
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, target[1])
				UICommand_AddInt( sceneId, target[2])
				UICommand_AddInt( sceneId, target[3])
				UICommand_AddInt( sceneId, target[4])
				UICommand_AddInt( sceneId, target[5])
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 2019032711 )
			BeginUICommand(sceneId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 2019032812)
			x990018_FiveElementsCohesion_Wash_Tihuan(sceneId,selfId,nIndex)
			return
		end
		if nAllJadeExtend_Befor < nAllJadeExtend_After then
			local MissionData = {MD_FIVE_ELEMENTS_ATTR_1,MD_FIVE_ELEMENTS_ATTR_2,MD_FIVE_ELEMENTS_ATTR_3,MD_FIVE_ELEMENTS_ATTR_4,MD_FIVE_ELEMENTS_ATTR_5}
			for i = 1,5 do
			-------------------------------------------
				SetMissionData(sceneId,selfId,MissionData[i],target[i])
			----------------------------------------------
			end
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, target[1])
				UICommand_AddInt( sceneId, target[2])
				UICommand_AddInt( sceneId, target[3])
				UICommand_AddInt( sceneId, target[4])
				UICommand_AddInt( sceneId, target[5])
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 2019032711 )
			x990018_FiveElementsCohesion_Wash_Tihuan(sceneId,selfId,nIndex)
			BeginUICommand(sceneId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 2019032812)
			return
		end
	end
	local MissionData = {MD_FIVE_ELEMENTS_ATTR_1,MD_FIVE_ELEMENTS_ATTR_2,MD_FIVE_ELEMENTS_ATTR_3,MD_FIVE_ELEMENTS_ATTR_4,MD_FIVE_ELEMENTS_ATTR_5}
	for i = 1,5 do
			-------------------------------------------
				SetMissionData(sceneId,selfId,MissionData[i],target[i])
			----------------------------------------------
	end
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, target[1])
		UICommand_AddInt( sceneId, target[2])
		UICommand_AddInt( sceneId, target[3])
		UICommand_AddInt( sceneId, target[4])
		UICommand_AddInt( sceneId, target[5])
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 2019032711 )
	--LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	return
end
--**********************************
--ÎåÐÐ±¦¼øÖØÏ´
--**********************************
function x990018_FiveElementsCohesion_Rewash(sceneId,selfId,nIndex,nType,nCheck)
	if nType ~= 0 and nType ~= 1 and nType ~= 3 then
		x990018_NotifyTip( sceneId, selfId, "#{GCBankAddItemHandler_Info_Err_Command}" )
		return
	end
	local NowElementsType = JZGetFiveElements_ElementsType(sceneId, selfId,nType)
	if NowElementsType == 0 then
		x990018_NotifyTip( sceneId, selfId,x990018_g_ElementsName[nType + 1].."Chßa ngßng tø lña ch÷n thuµc tính, không th¬ tiªn hành ngßng tø lÕi thuµc tính.")
		return
	end
	if NowElementsType == nIndex then
		x990018_NotifyTip( sceneId, selfId,x990018_g_ElementsName[nType + 1].."Hi®n tÕi thuµc tính ðã vì "..x990018_g_ElementsValueName[nType + 1][nIndex].." không c¥n tiªn hành ngßng tø lÕi.")
		return
	end
	
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,"#cfff263"..x990018_g_ElementsName[nType + 1].." ngßng tø lÕi thuµc tính xác nh§n")
		UICommand_AddString(sceneId,"    #cfff263 BÕn xác nh§n mu¯n ðem #G"..x990018_g_ElementsName[nType + 1].." #G"..x990018_g_ElementsValueName[nType + 1][NowElementsType].." #cfff263thay ð±i là #G"..x990018_g_ElementsValueName[nType + 1][nIndex].." #cfff263nªu nhß xác nh§n, nh¤p chuµt #Gxác nh§n nút b¤m #cfff263sau ðó có th¬ hoàn thành thay ð±i.")
		UICommand_AddInt(sceneId,1034)
		UICommand_AddInt(sceneId,nIndex)
		UICommand_AddInt(sceneId,nType)  --ÐÂÔö½Ó¿Ú
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
end
function x990018_FiveElementsCohesion_Rewash_OK(sceneId,selfId,nIndex,nType)
	if nType < 0 or nType > 4 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_185}" )
		return
	end
	if x990018_g_ElementsValueName[nType + 1][nIndex] == nil then
		x990018_NotifyTip( sceneId, selfId, "#{GCBankAddItemHandler_Info_Err_Command}" )
		return
	end
	local NowElementsType = JZGetFiveElements_ElementsType(sceneId, selfId,nType)
	if NowElementsType == 0 then
		x990018_NotifyTip( sceneId, selfId,x990018_g_ElementsName[nType + 1].." chßa ngßng tø lña ch÷n thuµc tính, không th¬ tiªn hành ngßng tø lÕi thuµc tính.")
		return
	end
	if NowElementsType == nIndex then
		x990018_NotifyTip( sceneId, selfId,x990018_g_ElementsName[nType + 1].." hi®n tÕi thuµc tính ðã vì "..x990018_g_ElementsValueName[nType + 1][NowElementsType].." không c¥n tiªn hành ngßng tø lÕi.")
		return
	end
	local needMaterial = 1
	local HaveMaterial1 = LuaFnGetAvailableItemCount(sceneId, selfId,38001454)
	local HaveMaterial2 = LuaFnGetAvailableItemCount(sceneId, selfId,38001455)
	if (HaveMaterial1 + HaveMaterial2) < needMaterial then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_206}" )
		return
	end
	local ElementsTypes = GetMissionData(sceneId, selfId,Five_Elements_Type)
	local DataGroup = {0,0,0,0,0}
	for i = 0,4 do
		local Factor = 1 * 10 ^ i
		DataGroup[i + 1] = mod(floor(ElementsTypes / Factor),10)
	end
	DataGroup[nType + 1] = nIndex --¸ü¸Ä
	local FinalData = 0
	for i = 1,5 do
		local Factor = 1 * 10 ^ (i-1)
		FinalData = FinalData + Factor * DataGroup[i]
	end
	if x990018_CostMaterial(sceneId,selfId,needMaterial,0,38001454,38001455) == 0 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_206}" )
		return
	end
	--x990018_NotifyTip( sceneId, selfId,FinalData)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	SetMissionData(sceneId,selfId,Five_Elements_Type,FinalData)
	x990018_NotifyTip( sceneId, selfId,x990018_g_ElementsName[nType + 1].." ngßng tø lÕi thuµc tính thành công!")
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019032813)
end
--**********************************
--ÎåÐÐ±¦¼øÄý¾ÛÊôÐÔÑ¡Ôñ
--**********************************
function x990018_FiveElementsCohesion_Select(sceneId,selfId,nIndex,nType)
	if nType ~= 0 and nType ~= 1 and nType ~= 3 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_185}" )
		return
	end
	if x990018_g_ElementsValueName[nType + 1][nIndex] == nil then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_185}" )
		return
	end
	local bElementsLevel = JZGetFiveElements_ElementsLevel( sceneId,selfId,nType )
	if bElementsLevel >= 100 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_186}" )
		return
	end
	local nLevelGrade = floor ( bElementsLevel / 10 )
	local needMaterial,needMoney = 0,0
	if nLevelGrade >= 0 and nLevelGrade <= 9 then
		needMaterial = x990018_g_CostItemCount[  nLevelGrade + 1 ]
		needMoney = x990018_g_CostMoney[  nLevelGrade + 1 ]
	end
	local HaveMaterial1 = LuaFnGetAvailableItemCount(sceneId, selfId,20800033)
	local HaveMaterial2 = LuaFnGetAvailableItemCount(sceneId, selfId,20800034)
	if (HaveMaterial1 + HaveMaterial2) < needMaterial then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_187}" )
		return
	end
	if x990018_CostMaterial(sceneId,selfId,needMaterial,needMoney,20800033,20800034) == 0 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_187}" )
		return
	end
	--Five_Elements_Type
	SetMissionData(sceneId,selfId,456 + tonumber(nType),1)
	SetMissionData(sceneId,selfId,Five_Elements_Type,GetMissionData(sceneId,selfId,Five_Elements_Type) + (nIndex  * 10^nType))
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	--×¢Òâ£º¹«¸æÎª50»ò100¼¶²Å·¢
	x990018_NotifyTip( sceneId, selfId, x990018_g_ElementsName[nType + 1].." ngßng tø thành công!" )
	x990018_UpdateCohensionLayout(sceneId,selfId)
end
--**********************************
--ÎåÐÐ±¦¼øÄý¾Û
--**********************************
function x990018_FiveElementsCohesion(sceneId,selfId)
	local CanCohesion = JZGetFiveElementsIndexCanDoCohesion(sceneId,selfId)
	local bElementsLevel = JZGetFiveElements_ElementsLevel( sceneId,selfId,CanCohesion )
	if bElementsLevel >= 100 then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_186}" )
		return
	end
	local nLevelGrade = floor ( bElementsLevel / 10 )
	local needMaterial,needMoney = 0,0
	if nLevelGrade >= 0 and nLevelGrade <= 9 then
		needMaterial = x990018_g_CostItemCount[  nLevelGrade + 1 ]
		needMoney = x990018_g_CostMoney[  nLevelGrade + 1 ]
	end
	local HaveMaterial1 = LuaFnGetAvailableItemCount(sceneId, selfId,20800033)
	local HaveMaterial2 = LuaFnGetAvailableItemCount(sceneId, selfId,20800034)
	if (HaveMaterial1 + HaveMaterial2) < needMaterial then
		x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_187}" )
		return
	end
--	x990018_NotifyTip( sceneId, selfId, "CanCohesion "..CanCohesion.." bElementsLevel"..bElementsLevel )
	--//////////////////////////////////ÊôÐÔÑ¡Ôñ
	if CanCohesion == 0 and bElementsLevel == 0 then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 2019032703)
		return
	end
	if CanCohesion == 1 and bElementsLevel == 0 then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 2019032705)
		return
	end
	if CanCohesion == 3 and bElementsLevel == 0 then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 2019032707)
		return
	end
	--//////////////////////////////////ÊôÐÔÑ¡Ôñ
	if bElementsLevel == 0 and CanCohesion ~= 0 and CanCohesion ~= 1 and CanCohesion ~= 3 then
		--0¼¶¿ªÊ¼´ãÏ´
		if x990018_CostMaterial(sceneId,selfId,needMaterial,needMoney,20800033,20800034) == 0 then
			x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_187}" )
			return
		end
		--Five_Elements_Type
		SetMissionData(sceneId,selfId,456 + tonumber(CanCohesion),1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		--×¢Òâ£º¹«¸æÎª50»ò100¼¶²Å·¢
		x990018_NotifyTip( sceneId, selfId, x990018_g_ElementsName[CanCohesion + 1].." ngßng tø thành công!" )
		x990018_UpdateCohensionLayout(sceneId,selfId)
	end
	if bElementsLevel >= 1 then
		if x990018_CostMaterial(sceneId,selfId,needMaterial,needMoney,20800033,20800034) == 0 then
			x990018_NotifyTip( sceneId, selfId, "#{ZZZB_150811_187}" )
			return
		end
		local OldLevel = GetMissionData(sceneId,selfId,456 + tonumber(CanCohesion))
		SetMissionData(sceneId,selfId,456 + tonumber(CanCohesion),OldLevel + 1)
		CanCohesion = JZGetFiveElementsIndexCanDoCohesion(sceneId,selfId) --ÖØÐÂ¸üÐÂÒ»ÏÂ
		if (OldLevel + 1) == 50 and CanCohesion == 0 then
			local msg = format("#HHà Quang vÕn trßþng, bách hoa t« trán! #{_INFOUSR%s} tÕi Phøng Minh Tr¤n #{_INFOAIM122,201,580, Ð² Xuyªn Linh } #YÐ² Xuyªn Linh #Hchï ðÕo hÕ, tø ngû hành chi lñc, ðem #Y toàn bµ ngû hành bäo ng÷c #H ngßng ðªn c¤p #Y%s#H.",GetName(sceneId,selfId),tostring(50))
			if (msg ~= nil) then
				BroadMsgByChatPipe( sceneId, selfId, msg, 4 )
			end
			elseif (OldLevel + 1) == 100 and CanCohesion == 0 then
			local msg = format("#HHà Quang vÕn trßþng, bách hoa t« trán! #{_INFOUSR%s} tÕi Phøng Minh Tr¤n #{_INFOAIM122,201,580, Ð² Xuyªn Linh } #YÐ² Xuyªn Linh #Hchï ðÕo hÕ, tø ngû hành chi lñc, ðem #Y toàn bµ ngû hành bäo ng÷c #H ngßng ðªn c¤p #Y%s#H.",GetName(sceneId,selfId),tostring(100))
			if (msg ~= nil) then
				BroadMsgByChatPipe( sceneId, selfId, msg, 4 )
			end
		end
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x990018_NotifyTip( sceneId, selfId, x990018_g_ElementsName[CanCohesion + 1].." ngßng tø thành công!" )
		x990018_UpdateCohensionLayout(sceneId,selfId)
	end
	LuaFnRefreshEngine(sceneId,selfId)
end
--******************************************************************************************************
--ÄÚ²¿º¯Êý¡¾£..¡´Ë´¦ÅäºÏ¿Í»§¶Ë£¬²»ÒªÐÞ¸Ä£..¡¡¿
--******************************************************************************************************
--**********************************
--Ë¢ÐÂÄý¾Û½çÃæ
--**********************************
function x990018_UpdateCohensionLayout(sceneId,selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019032709)
end
function JZLua_GetFiveElementsValueWithEquipAndJade(sceneId,selfId,nIndex)
	--¾­¹ýÔ´Æø»¥³âºócüa×îºóÊôÐÔ¼Ó³É
	--nIndex 0 4
	local FiveElementBaseValue = Lua_GetFiveElementsBaseValue(sceneId,selfId,nIndex)
--	x990018_NotifyTip(sceneId,selfId,"FiveElementBaseValue "..FiveElementBaseValue)
	local bElementsActive = JZIsFiveElements_ElementsActive(sceneId,selfId,nIndex)
	if bElementsActive == 1 then
		local nAllExtendValue = 0
		for j = 0 , 4 do
			local bJadeType = JZGetFiveElements_JadeType(sceneId,selfId,nIndex, j )
			local nExtendValue = JZGetFiveElements_JadeExtend(nIndex,bJadeType)
			if nExtendValue then
				nAllExtendValue = nAllExtendValue + nExtendValue
			end
		end
		local nEquipExtend_1 = JZLua_GetEquipZhiZunExtend(sceneId,selfId,1)
		local nEquipExtend_2 = JZLua_GetEquipZhiZunExtend(sceneId,selfId,2)
		if nAllExtendValue > 0 then
			if tonumber(nEquipExtend_1 + nEquipExtend_2) > 0 then
				return FiveElementBaseValue + ceil(FiveElementBaseValue * (nAllExtendValue + tonumber(nEquipExtend_1 + nEquipExtend_2) / 100))
			else
				return FiveElementBaseValue + ceil(FiveElementBaseValue * (nAllExtendValue / 100))
			end
		else
			return 0
		end
	else
		return FiveElementBaseValue
	end
end
function Lua_GetFiveElementsBaseValue(sceneId,selfId,nIndex,nLevel)
	--0 - 4
	if nIndex < 0 or nIndex > 4 then
		return 0
	end
	local DataTable = {
		[0] = {0,0,0,0,0}, --add by sunyan 20190422 fix
		[1] = {9,2,106,6,542},
		[2] = {11,2,122,7,624},
		[3] = {13,2,138,8,706},
		[4] = {15,3,154,9,788},
		[5] = {17,3,170,10,870},
		[6] = {19,3,186,11,952},
		[7] = {21,4,202,12,1034},
		[8] = {23,4,218,13,1116},
		[9] = {25,4,234,14,1198},
		[10] = {27,5,250,15,1280},
		[11] = {30,5,277,16,1416},
		[12] = {33,5,304,17,1552},
		[13] = {36,6,331,18,1688},
		[14] = {39,6,358,19,1824},
		[15] = {42,6,385,20,1960},
		[16] = {45,7,412,21,2096},
		[17] = {48,7,439,22,2232},
		[18] = {51,7,466,23,2368},
		[19] = {54,8,493,24,2504},
		[20] = {57,8,195,25,2640},
		[21] = {60,8,558,27,2830},
		[22] = {63,9,596,29,3020},
		[23] = {66,9,634,31,3210},
		[24] = {69,9,672,33,3400},
		[25] = {72,10,710,35,3590},
		[26] = {75,10,748,37,3780},
		[27] = {78,10,786,39,3970},
		[28] = {81,11,824,41,4160},
		[29] = {84,11,862,43,4350},
		[30] = {87,11,900,45,4540},
		[31] = {91,12,943,47,4757},
		[32] = {95,12,986,49,4974},
		[33] = {99,12,1029,51,5191},
		[34] = {103,13,1072,53,5408},
		[35] = {107,13,1115,55,5625},
		[36] = {111,13,1158,57,5842},
		[37] = {115,14,1201,59,6059},
		[38] = {119,14,1244,61,6276},
		[39] = {123,14,1287,63,6493},
		[40] = {127,15,1330,65,6710},
		[41] = {132,15,1384,67,6981},
		[42] = {137,15,1438,69,7252},
		[43] = {142,16,1492,71,7523},
		[44] = {147,16,1546,73,7794},
		[45] = {152,17,1600,75,8065},
		[46] = {157,17,1654,77,8336},
		[47] = {162,18,1708,79,8607},
		[48] = {167,18,1762,81,8878},
		[49] = {172,19,1816,83,9149},
		[50] = {177,19,4560,85,9420},
		[51] = {182,20,1929,88,9718},
		[52] = {456,20,1988,91,10016},
		[53] = {192,21,2047,94,10314},
		[54] = {197,21,2106,97,10612},
		[55] = {202,22,2165,100,10910},
		[56] = {207,22,2224,103,11208},
		[57] = {212,23,2283,106,11506},
		[58] = {217,23,2342,109,11804},
		[59] = {222,24,2401,112,12102},
		[60] = {227,24,2460,115,12400},
		[61] = {232,25,2524,119,12725},
		[62] = {237,25,2588,123,13050},
		[63] = {242,26,2652,127,13375},
		[64] = {247,26,2716,131,13700},
		[65] = {252,27,2780,135,14025},
		[66] = {257,27,2844,139,14350},
		[67] = {262,28,2908,143,14675},
		[68] = {267,28,2972,147,15000},
		[69] = {272,29,3036,151,15325},
		[70] = {277,29,3100,155,15650},
		[71] = {283,30,3170,159,16002},
		[72] = {289,30,3240,163,16354},
		[73] = {295,31,3310,167,16706},
		[74] = {301,32,3380,171,17058},
		[75] = {307,33,3450,175,17410},
		[76] = {313,34,3520,179,17762},
		[77] = {319,35,3590,183,18114},
		[78] = {325,36,3660,456,18466},
		[79] = {331,37,3730,191,18818},
		[80] = {337,38,3800,195,19170},
		[81] = {343,39,3875,199,19549},
		[82] = {349,40,3950,203,19928},
		[83] = {355,41,4025,207,20307},
		[84] = {361,42,4100,211,20686},
		[85] = {367,43,4175,215,21065},
		[86] = {373,44,4250,219,21444},
		[87] = {379,45,4325,223,21823},
		[88] = {385,46,4400,227,22202},
		[89] = {391,47,4475,231,22581},
		[90] = {397,48,4550,235,22960},
		[91] = {404,49,4630,240,23366},
		[92] = {411,50,4710,245,23772},
		[93] = {418,51,4790,250,24178},
		[94] = {425,52,4870,255,24584},
		[95] = {432,53,4950,260,24990},
		[96] = {439,54,5030,265,25396},
		[97] = {446,55,5110,270,25802},
		[98] = {453,56,5190,275,26208},
		[99] = {460,57,5270,280,26614},
		[100] = {467,58,5350,285,27020},
	}
	local bElementsLevel = 0
	if nLevel ~= nil then
		bElementsLevel = nLevel
	else
		bElementsLevel = JZGetFiveElements_ElementsLevel(sceneId,selfId,nIndex)
	end
	if DataTable[bElementsLevel][nIndex + 1] ~= nil then
		return DataTable[bElementsLevel][nIndex + 1]
	end
	return 0
end
function JZLua_GetEquipZhiZunExtendLevel(sceneId,selfId,nIndex)
	--1 ÍõÈ¨ 2 ÌìµÀ
	if nIndex ~= 1 and nIndex ~= 2 then
		return 0
	end
	local ZhiZunData = GetMissionData(sceneId,selfId,297)
	if ZhiZunData == 0 then
		return 0
	end
	local WangQianNum = floor(ZhiZunData/100)
	local TianDaoNum = mod(ZhiZunData,100)
	if nIndex == 1 then
		local nAllData = WangQianNum + TianDaoNum
		if nAllData >= 4 and nAllData < 6 then
			return 1
		end
		if nAllData >= 6 and nAllData < 8 then
			return 2
		end
		if nAllData >= 8 then
			return 3
		end
	end
	if nIndex == 2 then
		if TianDaoNum >= 4 and TianDaoNum < 6 then
			return 1
		end
		if TianDaoNum >= 6 and TianDaoNum < 8 then
			return 2
		end
		if TianDaoNum >= 8 then
			return 3
		end
	end
	return 0
end

function JZLua_GetEquipZhiZunExtend(sceneId,selfId,nIndex)
	--1 ÍõÈ¨ 2 ÌìµÀ
	if nIndex ~= 1 and nIndex ~= 2 then
		return 0
	end
	local ZhiZunLevel = JZLua_GetEquipZhiZunExtendLevel(sceneId,selfId,nIndex)
	if ZhiZunLevel == 1 then
		return 5
	end
	if ZhiZunLevel == 2 then
		return 10
	end
	if ZhiZunLevel == 3 then
		return 20
	end
	return 0
end
function JZGetFiveElements_JadeType(sceneId,selfId,nIndex,nIndexEx)
	--Ã¿¿é±¦Óñcüa¾ßÌåÔ´Æø
	--nIndex 0 4 main frame
	--nIndexEx 0 - 4 small frame
	--return 0 - 4
	--this part of md is 456 188 189 190 191
	local ElementsData = GetMissionData(sceneId,selfId,456 + tonumber(nIndex))
	local Factor = 1000 * 10 ^ nIndexEx
	local ElementsType = mod(floor(ElementsData / Factor),10)
	if ElementsType ~= nil and tonumber(ElementsType) >= 0 and ElementsType < 5 then
		return ElementsType
	end
	return -1
end
function x990018_CostMaterial(sceneId,selfId,needMaterial,needMoney,ItemID1,ItemID2)
	local HaveMaterial1 = LuaFnGetAvailableItemCount(sceneId, selfId,ItemID1)
	if HaveMaterial1 < needMaterial then
		local NeedMaterial2 = needMaterial - HaveMaterial1
		local ret = LuaFnDelAvailableItem(sceneId, selfId,ItemID1,HaveMaterial1)
		if ret ~= 1 then
			return 0
		end
		ret = LuaFnDelAvailableItem(sceneId, selfId,ItemID2,NeedMaterial2)
		if ret ~= 1 then
			return 0
		end
	else
		local ret = LuaFnDelAvailableItem(sceneId, selfId,ItemID1,needMaterial)
		if ret ~= 1 then
			return 0
		end
	end
	if needMoney ~= 0 then
		if LuaFnCostMoneyWithPriority(sceneId, selfId, needMoney) == -1 then
			return 0
		end
	end
end
function JZGetFiveElements_ElementsType(sceneId, selfId,nIndex)
	--0 - 4
	local ElementsTypes = GetMissionData(sceneId, selfId,Five_Elements_Type)
	local Factor = 1 * 10 ^ nIndex
	local ElementsType = mod(floor(ElementsTypes / Factor),10)
	if ElementsType ~= nil and ElementsType ~= 0 then
		return ElementsType
	end
	return 0
end
function JZGetFiveElements_JadeExtend(nIndex,bJadeType)
	--nIndex 0 - 4
	--bJadeType 0 - 4
	if nIndex < 0 or nIndex > 4 then
		return 0
	end
	if bJadeType < 0 or bJadeType > 4 then
		return 0
	end
	local DataTable = {
		[0] = {5,0,0,-20,20},
		[1] = {20,5,0,0,-20},
		[2] = {-20,20,5,0,0},
		[3] = {0,-20,20,5,0},
		[4] = {0,0,-20,20,5},
	}
	if DataTable[nIndex][bJadeType + 1] ~= nil then
		return DataTable[nIndex][bJadeType + 1]
	end
	return 0
end
function JZGetFiveElementsIndexCanDoCohesion(sceneId,selfId)
	local LevelList = {0,0,0,0,0}
	for i = 1 , 5 do
		local bElementsActive_A = JZGetFiveElements_ElementsLevel(sceneId,selfId, i - 1 )
		LevelList[i] = bElementsActive_A
	end
	--////////////Î´Äý¾Û
	for i = 0,4 do
		if LevelList[i + 1] == 0 then
			return i
		end
	end
	--////////////Î´Äý¾Û
    for i = 2,5 do
		if LevelList[1] ~= LevelList[i] then
			return i - 1
		end
	end
	return 0
end
function JZIsFiveElements_ElementsActive(sceneId,selfId,nIndex)
	local ElementsData = GetMissionData(sceneId,selfId,456 + tonumber(nIndex))
	if ElementsData > 1000 then
		return 1
	else
		return 0
	end
end
function JZGetFiveElements_ElementsLevel(sceneId,selfId,nIndex)
	local ElementsData = GetMissionData(sceneId,selfId,456 + tonumber(nIndex))
	if ElementsData > 0 then
		local nLevel = mod(ElementsData,1000)
		return nLevel
	else
		return 0
	end
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x990018_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end