--ÕäÊÞ×°±¸¼ø¶¨
--build 2019-8-4 11:52:43 åÐÒ£×Ó
x809268_g_ScriptId = 809268
--×ÊÖÊ1 ×ÊÖÊ2
--&PET 00 00
x809268_g_PetEquipAdjustTab = {2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,20,21,22,23,24,25,30,40,50,60,80}
x809268_g_Tjs_idx = 30900061; --Ìì¾§É°
x809268_g_Tjc_idx = 30505267; --Ë®¾§ï±
--LuaFnSetPetAttrByGUID(sceneId,selfId,nType,nValue,nGuid)
--*************************************************
--ÕäÊÞ×°±¸×ÊÖÊÖØÐÂ¼ø¶¨-Ìì¾§É³¹ºÂò
--*************************************************
function x809268_Pet_Equip_BuyTianJingSha(sceneId,selfId,nItem,nCheck)
	if nItem == nil then
		return
	end
	--¿´¿´ÊÇ²»ÊÇÕäÊÞ×°±¸
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nItem )
	if (nEquipIndex < 39990000 or nEquipIndex > 39994162) then
		x809268_Tips(sceneId,selfId,"#{ZSYH_170111_83}");
		return
	end
	if LuaFnGetAvailableItemCount(sceneId, selfId,x809268_g_Tjs_idx) < 1 then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,x809268_g_Tjs_idx,1,nCheck,"#{ZSYH_170111_85}")
		return
	end
end
--*************************************************
--ÕäÊÞ×°±¸×ÊÖÊÖØÐÂ¼ø¶¨-±£´æ
--*************************************************
function x809268_DoRefreshEquipZiZhi(sceneId,selfId,nPos)
	local nTempSign = "PETA"..LuaFnObjId2Guid(sceneId,selfId)
	local nAdptData = LuaFnGetGlobalDataString(sceneId,selfId,nTempSign)
	local nTempDataLen = GetMissionData(sceneId,selfId,MD_TEMPDATA_LONG)
	if nTempDataLen < 1 then
		x809268_Tips( sceneId, selfId, "#{ZSYH_170111_90}" )
		return
	end
	if nAdptData == nil or nAdptData == "" then
		x809268_Tips( sceneId, selfId, "#{ZSYH_170111_90}" )	
		return
	end
	nAdptData = strsub(nAdptData,1,nTempDataLen)
	SetMissionData(sceneId,selfId,MD_TEMPDATA_LONG,0)
	
	local nBagPos = GetMissionDataEx(sceneId,selfId,MD_PETEQUIP_REWASH_POS);
	local nIndexID = GetMissionDataEx(sceneId,selfId,MD_PETEQUIP_REWASH_INDEX);
	if nPos == nil or nPos ~= nBagPos then
		x809268_Tips( sceneId, selfId, "#{ZSYH_170111_89}" )	
		return
	end
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if nEquipIndex ~= nIndexID then
		x809268_Tips( sceneId, selfId, "#{ZSYH_170111_90}" )	
		return
	end
	LuaFnSetItemCreator( sceneId, selfId,nPos,nAdptData)
	x809268_Tips( sceneId, selfId, "#{ZSYH_170111_91}")
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nPos)
		UICommand_AddString( sceneId, nAdptData)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000070)
end
--*************************************************
--ÕäÊÞ×°±¸×ÊÖÊÖØÐÂ¼ø¶¨
--*************************************************
function x809268_FinishReAdjust(sceneId,selfId,nPos)
	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä2019-8-4 11:52:37 åÐÒ£×Ó
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x809268_Tips( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	if nPos == nil then
		x809268_Tips(sceneId,selfId,"#{ZSYH_170111_81}");
		return
	end
	--¿´¿´ÊÇ²»ÊÇÕäÊÞ×°±¸
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if (nEquipIndex < 39990000 or nEquipIndex > 39994162) then
		x809268_Tips(sceneId,selfId,"#{ZSYH_170111_83}");
		return
	end
	--¼ì²éÊÇ·ñ¼ÓËø
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x809268_Tips( sceneId, selfId,"#{ZSYH_170111_82}" )
		return	
	end
	local NeedMoney = GetBagItemLevel(sceneId, selfId, nPos) * 20 + 50;  
	--¿´¿´Ç®ÊÇ²»ÊÇ¹»ÓÃ
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < NeedMoney then
        x809268_Tips( sceneId, selfId,  "#{ZSYH_170111_84}" )
        return
	end
	--¿´¿´ÊÇ²»ÊÇÓÐ×ÊÖÊÁË
	local _,PetEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
	if PetEquipData == nil or strfind(PetEquipData,"&PET") == nil then
		x809268_Tips( sceneId, selfId,  "#{ZSYH_170111_83}" )
        return
	end
	--¿ªÊ¼Çø·ÖÌì¾§É°ºÍË®¾§ï±
	local itemCount = LuaFnGetAvailableItemCount(sceneId, selfId, x809268_g_Tjs_idx)
	local itemCount2 = LuaFnGetAvailableItemCount(sceneId, selfId, x809268_g_Tjc_idx)
	if itemCount < 1 and itemCount2 < 1 then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,x809268_g_Tjs_idx,1,nCheck,"#{ZSYH_170111_85}")
        return
	end
	--¼ì²é×°±¸ÊÇ·ñÊÇ°ó¶¨
	local ret = LuaFnGetItemBindStatus( sceneId, selfId, nPos )
	--¿Û³ý¹æÔòÊÇ£º°ó¶¨ÓÅÏÈ£¬È»ºóÊÇÌì¾§É°ÓÅÏÈ¡£Ò²¾Í¿Û³ý´ÎÐòÊÇ°ó¶¨Ìì¾§É°£¬°ó¶¨Ë®¾§ï±£¬Ìì¾§É°£¬Ë®¾§ï±
	--ÕÒ°ó¶¨Ìì¾§É°
	local ShaPos = GetBagPosByItemSnAvailableBind(sceneId, selfId, x809268_g_Tjs_idx, tonumber(1) )
	local needBind = 0
	if ret == 0 then
		if ShaPos ~= -1 then
			needBind = 1
		end
	end
	local ShaPos2 = -1
	if ShaPos == -1 then --ÕÒ°ó¶¨Ë®¾§ï±
		ShaPos2 = GetBagPosByItemSnAvailableBind(sceneId, selfId, x809268_g_Tjc_idx, tonumber(1))
	end
	if ret == 0 then
		if ShaPos2 ~= -1 then
			needBind = 1
		end
	end
	if ShaPos == -1 and ShaPos2 == -1 then --ÕÒÌì¾§É°
		ShaPos = GetBagPosByItemSnAvailableBind(sceneId, selfId, x809268_g_Tjs_idx, tonumber(0))
	end
	if ShaPos == -1 and ShaPos2 == -1 then --ÕÒË®¾§ï±
		ShaPos2 = GetBagPosByItemSnAvailableBind(sceneId, selfId, x809268_g_Tjc_idx, tonumber(0))
	end
	local ShaInfo = 0
	-- ¿ÛÌì¾§É°»òË®¾§ï±....
	if ShaPos ~= -1 then
		ShaInfo = GetBagItemTransfer( sceneId, selfId, ShaPos )
		ret = LuaFnEraseItem(sceneId, selfId, ShaPos)
		if ret ~= 1 then
			x809268_Tips( sceneId, selfId, "Thiên tinh sa không th¬ sØ døng" )
			return
		end
	elseif ShaPos2 ~= -1 then
		ShaInfo = GetBagItemTransfer( sceneId, selfId, ShaPos2 )
		local r, t = LuaFnEraseItemTimes( sceneId, selfId, ShaPos2, 11 )
		x809268_Tips( sceneId, selfId, format( "Thüy tinh töa s¯ l¥n sØ døng còn lÕi %d/%d", tonumber(t), tonumber(11)))
	end
	--ÖØÐÂ¸øÓèÊôÐÔ
	local nAdpt_1 = random(1,getn(x809268_g_PetEquipAdjustTab))
	local nAdpt_2 = random(1,getn(x809268_g_PetEquipAdjustTab))
	nAdpt_1 = x809268_g_PetEquipAdjustTab[nAdpt_1]
	nAdpt_2 = x809268_g_PetEquipAdjustTab[nAdpt_2]
	if nAdpt_1 < 10 then
		nAdpt_1 = "0"..nAdpt_1
	end
	if nAdpt_2 < 10 then
		nAdpt_2 = "0"..nAdpt_2
	end
	local nFinalData = "&PET"..nAdpt_1..nAdpt_2
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nEquipIndex)
		UICommand_AddString( sceneId, nFinalData)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000067)
	LuaFnCostMoneyWithPriority( sceneId, selfId, NeedMoney ) --zchw
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x809268_Tips( sceneId, selfId, "#{ZSYH_170111_88}" )
	
	--ÐÞÕýÁÙÊ±´æ´¢ 2019-11-14 21:49:05 åÐÒ£×Ó
	local nTempSign = "PETA"..LuaFnObjId2Guid(sceneId,selfId)
	SetMissionData(sceneId,selfId,MD_TEMPDATA_LONG,strlen(nFinalData))
	LuaFnSetGlobalDataString(sceneId,selfId,nTempSign,nFinalData)		
		
	SetMissionDataEx(sceneId,selfId,MD_PETEQUIP_REWASH_POS,nPos);
	SetMissionDataEx(sceneId,selfId,MD_PETEQUIP_REWASH_INDEX,nEquipIndex);
end
--*************************************************
--ÕäÊÞ×°±¸×ÊÖÊ¼ø¶¨
--*************************************************
function x809268_FinishAdjust(sceneId,selfId,nPos)
	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä2019-8-4 11:52:37 åÐÒ£×Ó
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x809268_Tips( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	if nPos == nil then
		x809268_Tips(sceneId,selfId,"#{ZSYH_170111_81}");
		return
	end
	--¿´¿´ÊÇ²»ÊÇÕäÊÞ×°±¸
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if (nEquipIndex < 39990000 or nEquipIndex > 39994162) then
		x809268_Tips(sceneId,selfId,"#{ZSYH_170111_83}");
		return
	end
	--¼ì²éÊÇ·ñ¼ÓËø
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x809268_Tips( sceneId, selfId,"#{ZSYH_170111_82}" )
		return	
	end
	--¼ÆËã½ðÇ®
	local Equip_Level = GetBagItemLevel(sceneId, selfId, nPos);
	local NeedMoney 
	if Equip_Level >= 1 and Equip_Level <= 9 then
		NeedMoney = 10 
	elseif Equip_Level >= 10 and Equip_Level <= 19 then
		NeedMoney = 100 
	elseif Equip_Level >= 20 and Equip_Level <= 29 then
		NeedMoney = 1000 
	elseif Equip_Level >= 30 and Equip_Level <= 39 then
		NeedMoney = 3000 
	elseif Equip_Level >= 40 and Equip_Level <= 49 then
		NeedMoney = 4000 
	elseif Equip_Level >= 50 and Equip_Level <= 59 then
		NeedMoney = 5000 
	elseif Equip_Level >= 60 and Equip_Level <= 69 then
		NeedMoney = 6000 
	elseif Equip_Level >= 70 and Equip_Level <= 79 then
		NeedMoney = 7000 
	elseif Equip_Level >= 80 and Equip_Level <= 89 then
		NeedMoney = 8000 
	elseif Equip_Level >= 90 and Equip_Level <= 99 then
		NeedMoney = 10000 
	elseif Equip_Level < 110 then
		NeedMoney = 20000
	elseif Equip_Level < 120 then
		NeedMoney = 30000
	else
		NeedMoney = 40000
	end
	--¿´¿´Ç®ÊÇ²»ÊÇ¹»ÓÃ
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < NeedMoney then
        x809268_Tips( sceneId, selfId,  "#{ZSYH_170111_84}" )
        return
	end
	--¿´¿´ÊÇ²»ÊÇÓÐ×ÊÖÊÁË
	local _,PetEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
	if PetEquipData ~= nil and strfind(PetEquipData,"&PET") ~= nil then
		x809268_Tips( sceneId, selfId,  "#{ZSZB_090421_23}" )
        return
	end
	--¼ÆËã×ÊÖÊÊý¾Ý
	local nAdpt_1 = random(1,getn(x809268_g_PetEquipAdjustTab))
	local nAdpt_2 = random(1,getn(x809268_g_PetEquipAdjustTab))
	nAdpt_1 = x809268_g_PetEquipAdjustTab[nAdpt_1]
	nAdpt_2 = x809268_g_PetEquipAdjustTab[nAdpt_2]
	if nAdpt_1 < 10 then
		nAdpt_1 = "0"..nAdpt_1
	end
	if nAdpt_2 < 10 then
		nAdpt_2 = "0"..nAdpt_2
	end
	local nFinalData = "&PET"..nAdpt_1..nAdpt_2
	LuaFnSetItemCreator(sceneId,selfId,nPos,nFinalData);
	x809268_Tips( sceneId, selfId,  "#{ZSZB_090421_25}" );
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
end
--*************************************************
--ÆÁÄ»ÖÐ¼ä¶Ô»°ÌáÊ¾
--*************************************************
function x809268_Tips( sceneId, selfId,msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg)
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end