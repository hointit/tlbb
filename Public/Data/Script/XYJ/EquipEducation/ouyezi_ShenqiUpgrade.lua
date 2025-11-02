--ÉñÆ÷½ø½×
--[BUILD 2019-6-4 16:23:29 XYZ QQ857904341]
--[MODIFY 2019-6-9 10:50:20 XYZ ĞŞ¸´ÏûºÄÎÊÌâ]
x500505_g_scriptId = 500505
x500505_UpgradeMoney = 50000 --ÉñÆ÷½ø½×ËùĞè½ğ±Ò
--Éñ±ø·û
x500505_ShenBingFu_Need = 5 --Á¶»êËùĞèÉñ±ø·û
--**********************************
--±£ÁôĞÂÊôĞÔ
--**********************************
function x500505_DoRefreshSuperAttr(sceneId,selfId,nEquipPos)
	--ÁÙÊ±Êı¾İÖØ×ö 2019-11-14 21:57:03 åĞÒ£×Ó
	local nTempSign = "SUP"..LuaFnObjId2Guid(sceneId,selfId)
	local nSuperWeaponData = LuaFnGetGlobalDataString(sceneId,selfId,nTempSign)
	local nTempDataLen = GetMissionData(sceneId,selfId,MD_TEMPDATA_LONG)
	if nTempDataLen < 1 then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_46}")
		return
	end
	if nSuperWeaponData == nil or nSuperWeaponData == "" then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_46}")
		return
	end
	nSuperWeaponData = strsub(nSuperWeaponData,1,nTempDataLen)
	SetMissionData(sceneId,selfId,MD_TEMPDATA_LONG,0)
	
--	local nBagPos = GetMissionDataEx(sceneId,selfId,MD_SUPERWEAPON_REWASH_POS);
	local nSuperWeaponID = GetMissionDataEx(sceneId,selfId,MD_SUPERWEAPON_REWASH_INDEX);
--	if nBagPos == nil or nEquipPos ~= nBagPos then
--		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_47}")
--		return
--	end
	local nOldWeaponID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nEquipPos )
	if nSuperWeaponID == nil or nSuperWeaponID ~= nOldWeaponID then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_47}")
		return
	end
	LuaFnSetItemCreator( sceneId, selfId,nEquipPos,nSuperWeaponData)
	--ĞÇ¼¶´¦Àí
	nTempSign = "SUPQ"..LuaFnObjId2Guid(sceneId,selfId)
	local nQual = LuaFnGetGlobalDataInt(sceneId,selfId,nTempSign);
	local nNowQual = LuaFnGetItemQual(sceneId,selfId,nEquipPos);
	if nQual ~= nil and nQual >= 1 and nQual <= 9 then
		--LuaFnSetItemQual(sceneId,selfId,nEquipPos,nQual);
	end
	x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_48}")
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,nEquipPos )
		UICommand_AddString( sceneId,nSuperWeaponData)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,198311141)
end
--**********************************
--ÉñÆ÷Á¶»êÇëÇó-ÊôĞÔ
--**********************************
function x500505_ShenQiConfirm(sceneId,selfId,nEquipPos,nTargetID)
	if nEquipPos == nil or nTargetID == nil then
		return
	end
	local nMenPaiID = GetMenPai(sceneId,selfId)
	--ÕâÖÖÇé¿öÓ¦¸Ã²»»á³öÏÖ£¬µ«ÊÇ»¹ÊÇÒª¼ì²âÏÂ
	if nMenPaiID == -1 or nMenPaiID == 9 then
		x500505_NotifysTip( sceneId, selfId, "Môn phái dæ li®u d¸ thß¶ng, vui lòng ki¬m tra trÕng thái nhân v§t cüa bÕn!")
		return
	end
	local nOldWeaponID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nEquipPos )
	--102¼¶ÎäÆ÷ID¾ÀÕı 2019-11-25 18:42:07 åĞÒ£×Ó
	--´Ë´¦ÊÇÓĞÅä±íÈ±ÏİµÄ£¬ÔÚ´Ë¾ÍÈ«²¿ĞŞÕıÏÂ£¬·ñÔòºó»¼ÎŞÇî
	--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
	local nFixID = x500505_FixIlligalSuperWeaponId(sceneId,nOldWeaponID)
	if nFixID ~= 0 then
		nOldWeaponID = nFixID;
	end
	--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
	--ÎäÆ÷µÈ¼¶ÅĞ¶Ï
	local nNewItemID,nNeedMoney,nMaterial_1,nMaterial_2,nMaterial_3 = LuaFnGetShenqiUpgradeInfo(nOldWeaponID,nMenPaiID)
	--x500505_NotifysTip( sceneId, selfId, "nMaterial_1£º"..nMaterial_1.."nMaterial_2£º"..nMaterial_2.."nMaterial_3£º"..nMaterial_3)

	if nNewItemID == nil or nNewItemID == nil then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_37}")
		return
	end
	--ÅĞ¶Ï½ğ±Ò
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < nNeedMoney then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_40}" )
	    return
	end
	--20190609 add
	local nMaterialNum = 0
	if nMaterial_1 ~= -1 then
		nMaterialNum = LuaFnMtl_GetCostNum(sceneId,selfId,nMaterial_1)
		--x500505_NotifysTip( sceneId, selfId, "nMaterialNum1:"..nMaterialNum)

	end
	if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 then
		nMaterialNum = LuaFnMtl_GetCostNum(sceneId,selfId,nMaterial_1,nMaterial_2)
		--x500505_NotifysTip( sceneId, selfId, "nMaterialNum2£º"..nMaterialNum)
	end
	if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 and nMaterial_3 ~= -1 then
		nMaterialNum = LuaFnMtl_GetCostNum(sceneId,selfId,nMaterial_1,nMaterial_2,nMaterial_3)
		--x500505_NotifysTip( sceneId, selfId, "nMaterialNum3:"..nMaterialNum)
	end
	if nMaterialNum < x500505_ShenBingFu_Need then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_39}")
		return
	end
	--²ÄÁÏ¿Û³ıÊıÁ¿´íÎóBUG  ´úºÅ[BUG 11] by XUEWU 2021-1-5 12:58:11 
	local nRet = 0
	if nRet ~= 1 then
		if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 and nMaterial_3 ~= -1 then
			nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1,nMaterial_2,nMaterial_3)
			--x500505_NotifysTip( sceneId, selfId, "nRet²âÊÔ3:"..nRet)
		end	
	end

	if nRet ~= 1 then
		if tonumber(nMaterial_1) ~= -1 and tonumber(nMaterial_2 )~= -1 then
			--x500505_NotifysTip( sceneId, selfId, "ÎÒÊÇ92ÉñÆ÷£¡")
			nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1,nMaterial_2)
			--x500505_NotifysTip( sceneId, selfId, "nRet²âÊÔ2:"..nRet)
		end
	end
		if nRet ~= 1 then
		if tonumber(nMaterial_1) ~= tonumber(-1) then 
		--	x500505_NotifysTip( sceneId, selfId, "ÎÒÊÇÖ÷²ÄÁÏ£¡")
			nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1)
		--	x500505_NotifysTip( sceneId, selfId, "nRet²âÊÔ1:"..nRet)
		end
	end
	

	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	local nNewAttrData,nQual = CallScriptFunction(890009, "SuperWeaponGetAttr", sceneId,selfId,nEquipPos)
	--ĞŞÕıÁÙÊ±´æ´¢ 2019-11-14 21:49:05 åĞÒ£×Ó
	local nTempSign = "SUP"..LuaFnObjId2Guid(sceneId,selfId)
	SetMissionData(sceneId,selfId,MD_TEMPDATA_LONG,strlen(nNewAttrData))
	LuaFnSetGlobalDataString(sceneId,selfId,nTempSign,nNewAttrData)		
	--ĞÇ¼¶´¦Àí 2019-11-17 17:44:25 
	local nNowQual = LuaFnGetItemQual(sceneId,selfId,nEquipPos);
	if nQual ~= nil and nQual >= 1 and nQual <= 9 then
		--LuaFnSetItemQual(sceneId,selfId,nEquipPos,nQual);
	end
	--102¼¶ÎäÆ÷ID¾ÀÕı 2019-11-25 18:42:07 åĞÒ£×Ó
	--´Ë´¦ÊÇÓĞÅä±íÈ±ÏİµÄ£¬ÔÚ´Ë¾ÍÈ«²¿ĞŞÕıÏÂ£¬·ñÔòºó»¼ÎŞÇî
	--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
	if nFixID ~= 0 then
		LuaFnEquipTransToNew(sceneId,selfId,nEquipPos,nFixID)
	end
	--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
--	SetMissionDataEx(sceneId,selfId,MD_SUPERWEAPON_REWASH_POS,nEquipPos);
	SetMissionDataEx(sceneId,selfId,MD_SUPERWEAPON_REWASH_INDEX,nOldWeaponID);
	
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,nEquipPos )
		UICommand_AddString( sceneId,nNewAttrData)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,1000000036)
end
--**********************************
--ÉñÆ÷Á¶»ê
--**********************************
function x500505_OnShenqiUpgrade(sceneId,selfId,nEquipPos,nTargetID,Is92ShenQi)
	if nEquipPos == nil or nTargetID == nil or Is92ShenQi == nil or nEquipPos < 0 then
		return
	end
	local nOldWeaponID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nEquipPos )
	local nWeaponLevel = GetBagItemLevel(sceneId,selfId,nEquipPos)
	local nMenPaiID = GetMenPai(sceneId,selfId)
	--ÕâÖÖÇé¿öÓ¦¸Ã²»»á³öÏÖ£¬µ«ÊÇ»¹ÊÇÒª¼ì²âÏÂ
	if nMenPaiID == -1 or nMenPaiID == 9 then
		x500505_NotifysTip( sceneId, selfId, "Môn phái dæ li®u d¸ thß¶ng, vui lòng ki¬m tra trÕng thái nhân v§t cüa bÕn!")
		return
	end
	--102¼¶ÎäÆ÷ID¾ÀÕı 2019-11-25 18:42:07 åĞÒ£×Ó
	--´Ë´¦ÊÇÓĞÅä±íÈ±ÏİµÄ£¬ÔÚ´Ë¾ÍÈ«²¿ĞŞÕıÏÂ£¬·ñÔòºó»¼ÎŞÇî
	--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
	local nFixID = x500505_FixIlligalSuperWeaponId(sceneId,nOldWeaponID)
	if nFixID ~= 0 then
		nOldWeaponID = nFixID;
	end
	--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
	--ÎäÆ÷µÈ¼¶ÅĞ¶Ï
	local nNewItemID,nNeedMoney,nMaterial_1,nMaterial_2,nMaterial_3 = LuaFnGetShenqiUpgradeInfo(nOldWeaponID,nMenPaiID)
	if nNewItemID == nil or nNewItemID == nil then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_37}")
		return
	end
	--ÅĞ¶Ï½ğ±Ò
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < nNeedMoney then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_40}" )
	    return
	end
	--20190609 add
	local nMaterialNum = 0
	if nMaterial_1 ~= -1 then
		nMaterialNum = LuaFnMtl_GetCostNum(sceneId,selfId,nMaterial_1)
	end
	if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 then
		nMaterialNum = LuaFnMtl_GetCostNum(sceneId,selfId,nMaterial_1,nMaterial_2)
	end
	if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 and nMaterial_3 ~= -1 then
		nMaterialNum = LuaFnMtl_GetCostNum(sceneId,selfId,nMaterial_1,nMaterial_2,nMaterial_3)
	end
	if nMaterialNum < x500505_ShenBingFu_Need then
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_39}")
		return
	end
	--92¼¶ÉñÆ÷ÌØÊâÇé¿ö´¦Àí
	if nWeaponLevel == 92 and Is92ShenQi == 1 then --ÕâÖÖÊÇÌØÊâÇé¿ö£¬¿ÉÒÔÑ¡Ôñ92/96ÉñÆ÷
		--ÕâÖÖÊÇÑ¡ÔñÁË92¼¶µÄÉñÆ÷£¬¾ÍÊÇ±£ÁôÔ­ÉñÆ÷µÄµÈ¼¶ÇÒÍâ¹Û²»ÔÙ½øĞĞ±ä»»,¹Ê´Ë´¦Ê¹ÓÃ¶ÀÁ¢´úÂë
		LuaFnCostMoneyWithPriority( sceneId, selfId,nNeedMoney) --¿ÛÇ®
		
		local nRet = 0
		if nMaterial_1 ~= -1 then
			nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1)
		end
		if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 then
			nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1,nMaterial_2)
		end
		if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 and nMaterial_3 ~= -1 then
			nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1,nMaterial_2,nMaterial_3)
		end
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		--ÕâÖÖÇé¿öÊÇÖ±½ÓË¢ĞÂÔ­ÓĞ×°±¸¼´¿É
		LuaFnEquipTransToNew(sceneId,selfId,nEquipPos,nOldWeaponID)
		x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_41}")
		return
	else
		if nMaterialNum < x500505_ShenBingFu_Need then
			x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_39}")
			return
		end
	end
	local nRet = 0
	if nMaterial_1 ~= -1 then
		nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1)
	end
	if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 then
		nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1,nMaterial_2)
	end
	if nMaterial_1 ~= -1 and nMaterial_2 ~= -1 and nMaterial_3 ~= -1 then
		nRet = LuaFnMtl_CostMaterial(sceneId,selfId,x500505_ShenBingFu_Need,nMaterial_1,nMaterial_2,nMaterial_3)
	end
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId,nNeedMoney) --¿ÛÇ®
	--ÕâÖÖÇé¿öÊÇÒªÌæ»»Ô­ÓĞ×°±¸µÄ
	--²»ÓÃµ£ĞÄ86/96×°±¸£¬Åä±íÖĞÓĞĞ´
	--ÕâÀï¾ÍÊÇ´¿´âµÄË¢ÊôĞÔÁË
	if nNewItemID == nOldWeaponID then
		local nNewAttrData,nQual = CallScriptFunction(890009, "SuperWeaponGetAttr", sceneId,selfId,nEquipPos)
		--ĞŞÕıÁÙÊ±´æ´¢ 2019-11-14 21:49:05 åĞÒ£×Ó
		local nTempSign = "SUP"..LuaFnObjId2Guid(sceneId,selfId)
		SetMissionData(sceneId,selfId,MD_TEMPDATA_LONG,strlen(nNewAttrData))
		LuaFnSetGlobalDataString(sceneId,selfId,nTempSign,nNewAttrData)
		nTempSign = "SUPQ"..LuaFnObjId2Guid(sceneId,selfId)
		LuaFnSetGlobalDataInt(sceneId,selfId,nTempSign,nQual)
		--102¼¶ÎäÆ÷ID¾ÀÕı 2019-11-25 18:42:07 åĞÒ£×Ó
		--´Ë´¦ÊÇÓĞÅä±íÈ±ÏİµÄ£¬ÔÚ´Ë¾ÍÈ«²¿ĞŞÕıÏÂ£¬·ñÔòºó»¼ÎŞÇî
		--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
		if nFixID ~= 0 then
			LuaFnEquipTransToNew(sceneId,selfId,nEquipPos,nFixID)
		end
		--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
--		SetMissionDataEx(sceneId,selfId,MD_SUPERWEAPON_REWASH_POS,nEquipPos);
		SetMissionDataEx(sceneId,selfId,MD_SUPERWEAPON_REWASH_INDEX,nOldWeaponID);
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId,nEquipPos )
			UICommand_AddString( sceneId,nNewAttrData)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,1000000036)
		return
	else
		LuaFnEquipTransToNew(sceneId,selfId,nEquipPos,nNewItemID)
	end
	x500505_NotifysTip( sceneId, selfId, "#{CXYH_140813_41}")
	return
end
--**********************************
--102¼¶·Ç·¨ÉñÆ÷IDĞŞÕı
--**********************************
function x500505_FixIlligalSuperWeaponId(sceneId,nOldWeaponID)
	local nFixID = 0;
	local nStartSign = floor(nOldWeaponID/10000)
	if nStartSign == 1030 and (nOldWeaponID < 10306000) then
		local nEndSign = mod(nOldWeaponID,10)
		if nEndSign >= 0 and nEndSign <= 2 then
			nFixID = nOldWeaponID + 3
		end
	elseif (nOldWeaponID >= 10306012 and nOldWeaponID <= 10306014 ) 
		or (nOldWeaponID >= 10307012 and nOldWeaponID <= 10307014 )
		or (nOldWeaponID >= 10308012 and nOldWeaponID <= 10308014 ) then
		nFixID = nOldWeaponID + 3
	end
	if nFixID ~= 0 then
		--×öÒ»´ÎĞ£Ñé
		if GetItemName(sceneId,nFixID) ~= GetItemName(sceneId,nOldWeaponID) then
			nFixID = 0;
		end
	end
	return nFixID
end
--**********************************
--ĞÑÄ¿ÌáÊ¾
--**********************************
function x500505_NotifysTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end