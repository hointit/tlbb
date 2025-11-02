--ÌìµÀÍõÈ¨
--2019-10-5 14:27:08 åÐÒ£×Ó ÐÂ½á¹¹ÖØÐ´
x900013_g_scriptId = 900013
x900013_g_nZhiZunAddTab = {
	[0] = {1,2,4,6,8,10,13,16,19},
	[1] = {28,31,34,37,40,43,46,50,54},
}
--²ÄÁÏÏûºÄ±í
x900013_g_LevelupNeedItemCount = {
	[ 0 ] = { 5 , 6 ,8 ,10 ,12 ,14 ,16 ,19 ,22} ,
	[ 1 ] = { 25 , 28 ,32 ,36 ,40 ,45 ,50 ,55 ,62} ,
}
--×ÏÞ±Áé»ê
x900013_g_Miaterial_ZiweiSoul = {20800031,20800032}
x900013_g_JinJieMoney = 500000;
x900013_g_TransfurMoney = 2000000;
---******************************************
---×°±¸ÉýÁé×ªÒÆ--VIP
---2019Äê7ÔÂ6ÈÕ16:07:41 XYZ
---******************************************
function x900013_VipTransfer(sceneId,selfId,Pos1,Pos2,nType)
	if nType ~= 1 then
		return
	end
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--if LuaFnGetAccoutVipLevel(sceneId,selfId) < 7 then
	if nVipLevel < 7 then
		return
	end
	x900013_EquipEducation_Transfur(sceneId,selfId,Pos1,Pos2);
end
---******************************************
---×°±¸ÉýÁé×ªÒÆ
---******************************************
function x900013_EquipEducation_Transfur(sceneId,selfId,Pos1,Pos2)
	if GetLevel(sceneId,selfId) < 85 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_77}" )
		return
	end
	local EquipType	= LuaFnGetBagEquipType( sceneId, selfId, Pos2 )
	if EquipType == 0 or EquipType == 2 or EquipType == 17 or EquipType == 8 or EquipType == 18 or EquipType == 9 or EquipType == 10 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_10}" ) --½ö¿É¶Ô80¼¶ÒÔÉÏ¡¢ÐÇ¼¶´ïµ½6ÐÇµÄÊÖ¹¤×°±¸ »ò ÖØÂ¥×°±¸½øÐÐÉýÁé.
		return
	end
	local ItemID = LuaFnGetItemTableIndexByIndex(sceneId, selfId, Pos2)
	local IsChongLou = 0
	if ItemID >= 10553100 and ItemID <= 10553118 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	if ItemID >= 10553050 and ItemID <= 10553059 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	if ItemID >= 10159133 and ItemID <= 10159135 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	--¿´¿´ÊÇ²»ÊÇÁù²©×°±¸
	local isLiuBo = 0;
	local isLiuboEquip = CallScriptFunction(502024,"LuaFnGetLiuboEquipInfo",ItemID)
	if isLiuboEquip ~= nil and isLiuboEquip == 1 then
		isLiuBo = 1;
	end
	local nQual = LuaFnGetItemQual(sceneId,selfId,Pos2)
	local ItemLevel = GetBagItemLevel(sceneId, selfId, Pos2)
	if IsChongLou ~= 1 and isLiuBo ~= 1 then
		if ItemLevel < 80 or nQual < 6 then
			x900013_Tips( sceneId, selfId, "#{ZZZB_150811_10}" )
			return
		end
	end
	--×°±¸Ìõ¼þ±È½Ï
	local nItemId_1 = GetItemTableIndexByIndex(sceneId, selfId, Pos1)
	local nItemId_2 = GetItemTableIndexByIndex(sceneId, selfId, Pos2)
	if GetItemEquipPoint( nItemId_1 ) ~= GetItemEquipPoint( nItemId_2 ) then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_313}")	
		return		
	end
	local ret = LuaFnIsItemAvailable( sceneId, selfId, Pos1 )
	if ret ~= 1 then
        x900013_Tips( sceneId, selfId,  "Trang b¸ không th¬ sØ døng, vui lòng ki¬m tra túi ð°!" )
		return
    end
	local ret = LuaFnIsItemAvailable( sceneId, selfId, Pos2 )
	if ret ~= 1 then
        x900013_Tips( sceneId, selfId,  "Trang b¸ không th¬ sØ døng, vui lòng ki¬m tra túi ð°!" )
		return
    end
	--¼ø¶¨×´Ì¬
	if GetBagItemIdent(sceneId,selfId,Pos1) ~= 1 or GetBagItemIdent(sceneId,selfId,Pos2) ~= 1 then
		x900013_Tips( sceneId, selfId,  "#{ZZZB_150811_12}" )
		return
	end
	local _,nEquipData_1 = LuaFnGetItemCreator(sceneId, selfId, Pos1);
	local sl_type_a,sl_level_a = 0,0,0;
	local sl_addper = 0;
	if nEquipData_1 ~= nil and nEquipData_1 ~= "" then
		sl_type_a,sl_addper,sl_level_a = LuaFnGetEquipZhiZunType(nEquipData_1);
	end
	local _,nEquipData_2 = LuaFnGetItemCreator(sceneId, selfId, Pos2);
	local sl_type_b,sl_level_b = 0,0,0;
	if nEquipData_2 ~= nil and nEquipData_2 ~= "" then
		sl_type_b,_,sl_level_b = LuaFnGetEquipZhiZunType(nEquipData_2);
	end
	--ÉýÁéÀàÐÍ ¸ßÓÚ Ô´×°±¸
	if sl_type_b > sl_type_a then
		x900013_Tips( sceneId, selfId,"#{ZZZB_150811_316}")
		return
	end
	--ÉýÁéÀàÐÍÏàµÈ ÉýÁéµÈ¼¶²»Ð¡ÓÚÔ´×°±¸
	if sl_type_b == sl_type_a then
		if sl_level_b >= sl_level_a then
			x900013_Tips( sceneId, selfId,"#{ZZZB_150811_316}")
			return		
		end
	end
	--½ðÇ®¼ì²â
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x900013_g_TransfurMoney then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_21}" )
		return
	end
	LuaFnCostMoneyWithPriority(sceneId, selfId, x900013_g_TransfurMoney) --¿ÛÇ®
	--¿ªÊ¼×ªÒÆ
	if sl_addper < 10 then
		sl_addper = "0"..sl_addper;
	else
		sl_addper = tostring(sl_addper);
	end
	--Ä¿±ê×°±¸Êý¾Ý´¦Àí
	local nFinalData_Det = "&ZZ"..sl_addper;
	if nEquipData_2 ~= nil and nEquipData_2 ~= "" then
		if strfind(nEquipData_2,"&ZZ(%w%w)") ~= nil then
			nFinalData_Det = gsub(nEquipData_2,"&ZZ(%w%w)",nFinalData_Det);
		else
			nFinalData_Det = nEquipData_2..nFinalData_Det
		end
	end
	--Ô´×°±¸Êý¾Ý´¦Àí
	local nFinalData_Score = gsub(nEquipData_1,"&ZZ(%w%w)","")
	LuaFnSetItemCreator( sceneId, selfId, Pos1, nFinalData_Score );
	LuaFnSetItemCreator( sceneId, selfId, Pos2, nFinalData_Det );
	--Ä¿±ê×°±¸°ó¶¨ 2019-11-18 00:23:52 åÐÒ£×Ó
	LuaFnItemBind(sceneId,selfId,Pos2)
	
	x900013_Tips( sceneId, selfId,"#{ZZZB_150811_330} ")
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
end
---******************************************
---×°±¸ÉýÁé½ø½×
---******************************************
function x900013_EquipEducation_JingJie(sceneId,selfId,Pos)
	if GetLevel(sceneId,selfId) < 85 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_77}" )
		return
	end
	local ret = LuaFnIsItemAvailable( sceneId, selfId, Pos )
	if ret ~= 1 then
        x900013_Tips( sceneId, selfId,  "Trang b¸ không th¬ sØ døng, vui lòng ki¬m tra túi ð°!" )
		return
    end
	local EquipType	= LuaFnGetBagEquipType( sceneId, selfId, Pos )
	if EquipType == 0 or EquipType == 2 or EquipType == 17 or EquipType == 8 or EquipType == 18 or EquipType == 9 or EquipType == 10 then
		x900013_Tips( sceneId, selfId, "#{FMYZ_180529_34}" ) --½ö¿É¶Ô80¼¶ÒÔÉÏ¡¢ÐÇ¼¶´ïµ½6ÐÇµÄÊÖ¹¤×°±¸ »ò ÖØÂ¥×°±¸½øÐÐÉýÁé.
		return
	end
	local ItemID = LuaFnGetItemTableIndexByIndex(sceneId, selfId, Pos)
	local IsChongLou = 0
	if ItemID >= 10553100 and ItemID <= 10553118 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	if ItemID >= 10553050 and ItemID <= 10553059 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	if ItemID >= 10159133 and ItemID <= 10159135 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end	
	--¿´¿´ÊÇ²»ÊÇÁù²©×°±¸
	local isLiuBo = 0;
	local isLiuboEquip = CallScriptFunction(502024,"LuaFnGetLiuboEquipInfo",ItemID)
	if isLiuboEquip ~= nil and isLiuboEquip == 1 then
		isLiuBo = 1;
	end
	local nQual = LuaFnGetItemQual(sceneId,selfId,Pos);
	local ItemLevel = GetBagItemLevel(sceneId, selfId, Pos);
	if IsChongLou ~= 1 and isLiuBo ~= 1 then
		if ItemLevel < 80 or nQual < 6 then
			x900013_Tips( sceneId, selfId, "#{FMYZ_180529_34}" )
			return
		end
	end
	local _,nEquipData = LuaFnGetItemCreator(sceneId, selfId, Pos);
	local nZhiZunType,nZhiZunAddPer,nZhiZunAddLevel = 0,0,0
	if nEquipData ~= nil and nEquipData ~= "" then
		nZhiZunType,nZhiZunAddPer,nZhiZunAddLevel = LuaFnGetEquipZhiZunType(nEquipData);
	end
	--ÌìµÀ×°±¸ÅÅ³ý
	if nZhiZunType == 2 then
		x900013_Tips( sceneId, selfId, "#{FMYZ_180529_37}" )
		return
	end
	--½ðÇ®¼ì²â
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x900013_g_JinJieMoney then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_21}" )
		return
	end
	--²ÄÁÏ¼ì²â
	local nNeedMaterial = 60;
	local nHaveNum = LuaFnMtl_GetCostNum(sceneId,selfId,x900013_g_Miaterial_ZiweiSoul[1],x900013_g_Miaterial_ZiweiSoul[2]);
	if nHaveNum < nNeedMaterial then
		x900013_Tips( sceneId, selfId,"#{ZZZB_150811_17}");
		return
	end
	--¼ì²â½ø½×Ìõ¼þ
	local nNextAdd = 0;
	if nZhiZunType == 0 and nZhiZunAddLevel == 9 then
		--ÍõÈ¨
		nNextAdd = 25;
	elseif nZhiZunType == 1 and nZhiZunAddLevel == 9 then
		--ÌìµÀ
		nNextAdd = 60;
	end
	local nFinalData = "&ZZ"..nNextAdd;
	if nEquipData ~= nil and nEquipData ~= "" then
		nFinalData = gsub(nEquipData,"&ZZ(%w%w)",nFinalData)
	end
	--½ð±Ò¿Û³ý
	LuaFnCostMoneyWithPriority(sceneId, selfId, x900013_g_JinJieMoney) --¿ÛÇ®
	--²ÄÁÏ¿Û³ý
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nNeedMaterial,x900013_g_Miaterial_ZiweiSoul[1],x900013_g_Miaterial_ZiweiSoul[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnSetItemCreator(sceneId,selfId,Pos,nFinalData);
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	--
	local nItemName = GetItemName( sceneId, ItemID );
	local nMessage = ""
	if nNextAdd == 25 then
		x900013_Tips( sceneId, selfId,"#c00ffffBÕn thành công ðem #Y"..nItemName.." #c00ffffTiªn c¤p tr· thành Vß½ng Quy«n trang b¸.");
		nMessage = format(StringTable_GetData(333), GetName(sceneId,selfId),nItemName);
	else
		x900013_Tips( sceneId, selfId,"#c00ffffBÕn thành công ðem #Y"..nItemName.." #c00ffffTiªn c¤p tr· thành Thiên ÐÕo trang b¸.");
		nMessage = format(StringTable_GetData(334), GetName(sceneId,selfId),nItemName);
	end
	AddGlobalCountNews( sceneId,nMessage);
end
---******************************************
---×°±¸ÉýÁé
---******************************************
function x900013_EquipEducation_ShenLing(sceneId,selfId,Pos)
	if GetLevel(sceneId,selfId) < 85 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_77}" )
		return
	end
	local ret = LuaFnIsItemAvailable( sceneId, selfId, Pos )
	if ret ~= 1 then
        x900013_Tips( sceneId, selfId,  "Trang b¸ không th¬ sØ døng, vui lòng ki¬m tra túi ð°!" )
		return
    end
	local EquipType	= LuaFnGetBagEquipType( sceneId, selfId, Pos )
	if EquipType == 0 or EquipType == 2 or EquipType == 17 or EquipType == 8 or EquipType == 18 or EquipType == 9 or EquipType == 10 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_10}" ) --½ö¿É¶Ô80¼¶ÒÔÉÏ¡¢ÐÇ¼¶´ïµ½6ÐÇµÄÊÖ¹¤×°±¸ »ò ÖØÂ¥×°±¸½øÐÐÉýÁé.
		return
	end
	local ItemID = LuaFnGetItemTableIndexByIndex(sceneId, selfId, Pos)
	local IsChongLou = 0
	if ItemID >= 10553100 and ItemID <= 10553118 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	if ItemID >= 10553050 and ItemID <= 10553059 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end
	if ItemID >= 10159133 and ItemID <= 10159135 then --ÅÐ¶ÏÊÇ·ñÎªÖØÂ¥×°±¸
	    IsChongLou = 1
	end	
	--¿´¿´ÊÇ²»ÊÇÁù²©×°±¸
	local isLiuBo = 0;
	local isLiuboEquip = CallScriptFunction(502024,"LuaFnGetLiuboEquipInfo",ItemID)
	if isLiuboEquip ~= nil and isLiuboEquip == 1 then
		isLiuBo = 1;
	end
	local nQual = LuaFnGetItemQual(sceneId,selfId,Pos);
	local ItemLevel = GetBagItemLevel(sceneId, selfId, Pos);
	if IsChongLou ~= 1 and isLiuBo ~= 1 then
		if ItemLevel < 80 or nQual < 6 then
			x900013_Tips( sceneId, selfId, "#{ZZZB_150811_10}" )
			return
		end
	end
	--¼ø¶¨×´Ì¬
	if GetBagItemIdent(sceneId,selfId,Pos) ~= 1 then
		x900013_Tips( sceneId, selfId,  "#{ZZZB_150811_12}" )
		return
	end
	--ÉýÁé¿ªÊ¼
	local _,nEquipData = LuaFnGetItemCreator(sceneId, selfId, Pos);
	local nZhiZunType,nZhiZunAddPer,nZhiZunAddLevel = 0,0,0
	if nEquipData ~= nil and nEquipData ~= "" then
		nZhiZunType,nZhiZunAddPer,nZhiZunAddLevel = LuaFnGetEquipZhiZunType(nEquipData);
	end
	--ÌìµÀ×°±¸ÅÅ³ý
	if nZhiZunType == 2 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_261}" )
		return
	end
	--ÐèÒª½ø½×µÄ×°±¸ÅÅ³ý
	if nZhiZunType == 0 and nZhiZunAddLevel == 9 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_13}" )
		return
	elseif nZhiZunType == 1 and nZhiZunAddLevel == 9 then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_260}" )
		return
	end
	--ÎÞÊôÐÔ×°±¸´¦Àí
	if LuaFnGetEquipAttrDataByIndex(sceneId,selfId,Pos,0) == -1 then
		x900013_Tips( sceneId, selfId, "Trang b¸ ko có thuµc tính có th¬ cµng thêm, vui lòng ki¬m tra túi ð°!" )
		return
	end
	--½ð±Ò¼ì²â
	local nNeedMoney = 0;
	if nZhiZunType == 0 then
		nNeedMoney = 100000;
	elseif nZhiZunType == 1 then
		nNeedMoney = 200000;
	end
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < nNeedMoney then
		x900013_Tips( sceneId, selfId, "#{ZZZB_150811_21}" )
		return
	end
	if x900013_g_LevelupNeedItemCount[nZhiZunType] ~= nil and x900013_g_LevelupNeedItemCount[nZhiZunType][nZhiZunAddLevel + 1] ~= nil then
		local nNeedMaterial = x900013_g_LevelupNeedItemCount[nZhiZunType][nZhiZunAddLevel + 1];
		local nHaveNum = LuaFnMtl_GetCostNum(sceneId,selfId,x900013_g_Miaterial_ZiweiSoul[1],x900013_g_Miaterial_ZiweiSoul[2]);
		if nHaveNum < nNeedMaterial then
			x900013_Tips( sceneId, selfId,"#{ZZZB_150811_17}");
			return
		end
		local nNextAdd = x900013_g_nZhiZunAddTab[nZhiZunType][nZhiZunAddLevel + 1];
		if nNextAdd < 10 then
			nNextAdd = "0"..nNextAdd;
		else
			nNextAdd = tostring(nNextAdd);
		end
		local nFinalData = "&ZZ"..nNextAdd;
		if nEquipData ~= nil and nEquipData ~= "" then
			if strfind(nEquipData,"&ZZ(%w%w)") ~= nil then
				nFinalData = gsub(nEquipData,"&ZZ(%w%w)",nFinalData);
			else
				nFinalData = nEquipData..nFinalData
			end
		end
		--ÎïÆ·°ó¶¨ 2019-10-25 16:03:51 åÐÒ£×Ó
		local nMaterialPos = GetBagPosByItemSn(sceneId, selfId, x900013_g_Miaterial_ZiweiSoul[1])
		if nMaterialPos < 0 then
			nMaterialPos = GetBagPosByItemSn(sceneId, selfId, x900013_g_Miaterial_ZiweiSoul[2])
		end
		if LuaFnGetItemBindStatus(sceneId,selfId,nMaterialPos) == 1 and LuaFnGetItemBindStatus(sceneId,selfId,Pos) ~= 1 then
			LuaFnItemBind(sceneId,selfId,Pos)
		end
		--½ð±Ò¿Û³ý
		LuaFnCostMoneyWithPriority(sceneId, selfId, nNeedMoney)
		--²ÄÁÏ¿Û³ý
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nNeedMaterial,x900013_g_Miaterial_ZiweiSoul[1],x900013_g_Miaterial_ZiweiSoul[2])
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		LuaFnSetItemCreator(sceneId,selfId,Pos,nFinalData);
		--x900013_Tips( sceneId, selfId,"nFinalData "..nFinalData);
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x900013_Tips( sceneId, selfId,"#{ZZZB_150811_22}");
		--ÉÏµçÊÓ
		local nMessage = ""
		if (nZhiZunAddLevel + 1) ~= 9 then
			nMessage = format(StringTable_GetData(331), GetName(sceneId,selfId), GetItemName( sceneId, ItemID ),tostring(nZhiZunAddLevel + 1));
		else
			nMessage = format(StringTable_GetData(332), GetName(sceneId,selfId), GetItemName( sceneId, ItemID ));
		end
		AddGlobalCountNews( sceneId,nMessage);
	end
end
--******************************************
--¼ì²éÊÇ·ñ×°±¸ÓÐÉýÁé¶È
--******************************************
function x900013_Lua_CheckEquipHandMake(sceneId,selfId,nPos)
	local _,Data_1 = LuaFnGetItemCreator( sceneId, selfId,nPos)
	if Data_1 == nil then
		return 0
	end
	local _,nZhiZunAddPer = LuaFnGetEquipZhiZunType(Data_1)
	return nZhiZunAddPer
end
--******************************************
--×°±¸ÉýÁé²éÑ¯
--******************************************
function LuaFnGetEquipZhiZunType(szAuthor)
	local nZhiZunType = 0;
	local nZhiZunAddPer = 0;
	local nZhiZunAddLevel = 0;
	local nZhiZunEquipSign = "&ZZ(%d%d)";
	local nZhiZunAddTab = {
		[0] = {1,2,4,6,8,10,13,16,19},
		[1] = {25,28,31,34,37,40,43,46,50,54},
	}
	local nPos_1,nPos_2,nAddPer = strfind(szAuthor,nZhiZunEquipSign);
	if nPos_1 ~= nil and nPos_2 ~= nil then
		nZhiZunAddPer = tonumber(nAddPer);
		if nZhiZunAddPer > 0 and nZhiZunAddPer <= 19 then
			nZhiZunType = 0;--ÆÕÍ¨ÉýÁé
			for i = 1,getn(nZhiZunAddTab[0]) do
				if nZhiZunAddTab[0][i] == nZhiZunAddPer then
					nZhiZunAddLevel = i;
					break;
				end
			end
		elseif nZhiZunAddPer > 19 and nZhiZunAddPer < 60 then
			nZhiZunType = 1;--ÍõÈ¨×°±¸
			for i = 1,getn(nZhiZunAddTab[1]) do
				if nZhiZunAddTab[1][i] == nZhiZunAddPer then
					nZhiZunAddLevel = i - 1;
					break;
				end
			end
		elseif nZhiZunAddPer >= 60 then
			nZhiZunType = 2;--ÌìµÀ×°±¸
		end
	end
	return nZhiZunType,nZhiZunAddPer,nZhiZunAddLevel
end
--******************************************
--´°¿ÚÌáÊ¾
--******************************************
function x900013_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end