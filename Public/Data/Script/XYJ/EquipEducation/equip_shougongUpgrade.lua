--ÊÖ¹¤½ø½×
--build 2019-7-18 16:03:42 åÐÒ£×Ó
x890088_g_scriptId = 890088
x890088_g_LihuoItemID = 20700063 --Àë»ð¡¾°ó¶¨¡¿
x890088_g_LihuoItemID_2 = 20700062 --Àë»ð¡¾²»°ó¶¨¡¿
x890088_g_ChongLouStart = 10553100 --ÖØÂ¥¿ªÊ¼
x890088_g_ChongLouEnd = 10553118 --ÖØÂ¥½áÊø
x890088_g_JJStoneItemID = 20700055 --¾«½ðÊ¯¡¾°ó¶¨¡¿
x890088_g_JJStoneItemID_2 = 20700054 --¾«½ðÊ¯¡¾²»°ó¶¨¡¿
x890088_g_EquipUpgradeTab = {
	["A"] = {21,29,43,53,71,96,129,177,238},
	["B"] = {21,29,43,53,71,96,129,177,238},
	["C"] = {21,29,43,53,71,96,129,177,238},
	["D"] = {21,29,43,53,71,96,129,177,238},
	["E"] = {694,945,1385,1702,2268,3087,4096,5670,6237},
	["F"] = {238,324,475,584,778,1059,1416,1945,2140},
	["G"] = {238,324,475,584,778,1059,1416,1945,2140},
	["H"] = {132,180,264,325,433,589,781,1082,1190},
	["I"] = {2,2,3,4,5,6,8,11,13},
	["J"] = {6,9,13,16,21,29,39,54,60},
	["K"] = {12,16,24,30,40,55,73,101,111},
	["L"] = {1647,1812,2471,3624,4776,5930,8071,10706,13341},
	["M"] = {237,322,473,581,774,1054,1409,1936,2130},
	["N"] = {237,322,473,581,774,1054,1409,1936,2130},
	["O"] = {12,16,24,30,40,55,73,101,111},
	["P"] = {12,16,24,30,40,55,73,101,111},
	["Q"] = {12,16,24,30,40,55,73,101,111},
	["R"] = {44,60,88,108,144,196,260,360,396},
	["S"] = {2,2,3,4,5,6,8,11,13},
	["T"] = {2,3,4,5,7,10,13,18,20},
}
x890088_g_WujuEquip = {7,14,6,11,12,13}
x890088_g_FangjuEquip = {16,1,15,3,4,5}
x890088_g_EquipUpgradeTabRand = {
	[0] = {"K","L","M","N","O","P","Q","R","S","T"},
	[1] = {"A","B","C","D","E","F","J"}
}
x890088_g_JT_Sign = "&JT(%w)(%w%w%w)(%w)(%w%w%w)(%w)(%w%w%w)"
x890088_g_UpGradeCostNum = {1,1,1,1,1,1,1,1,1,6,6,6,6,6,6,6,6,6,6,12,12,12,12,12,12,12,12,12,12,14,14,14,14,14,14,14,14,14,14,16,16,16,16,16,16,16,16,16,16,18,18,18,18,18,18,18,18,18,18,20,20,20,20,20,20,20,20,20,20,22,22,22,22,22,22,22,22,22,22,24,24,24,24,24,24,24,24,24,24,25,25,25,25,25,25,25,25,25,25,25}
x890088_g_UpGradeCostMoney = 15000
x890088_g_UpGradeJingJinShi = {20700054,20700055}
x890088_g_UpGradeTypeName = {
	["A"] = "Bång công",
	["B"] = "Höa công",
	["C"] = "Huy«n công",
	["D"] = "Ðµc công",
	["E"] = "Gi¾i hÕn khí",
	["F"] = "NgoÕi Công",
	["G"] = "Nµi Công",
	["H"] = "Chính Xác",
	["I"] = "Chí mÕng",
	["J"] = "Thân Pháp",
	["K"] = "Th¬ Lñc",
	["L"] = "Gi¾i hÕn SL",
	["M"] = "NgoÕi Thü",
	["N"] = "Nµi Thü",
	["O"] = "Trí Lñc",
	["P"] = "Cß¶ng Lñc",
	["Q"] = "Nµi Lñc",
	["R"] = "Né Tránh",
	["S"] = "Kháng chí mÕng",
	["T"] = "T¤t cä thuµc tính",
}
x890088_g_Transfur_NeedMoney = 100000
x890088_g_FuKeWuxiangshi = {38001521,38001522}		--ÎÞÏàÊ¯
x890088_g_FuKeWuxianglingshi = {38001523,38001524}	--ÎÞÏàÁéÊ¯
--**********************************
--»ñÈ¡È«²¿¾«Í¨ÊôÐÔ
--**********************************
function x890088_GetAllEquipAtta(sceneId,selfId)
	local nIceAttr,nFireAttr,nLightAttr,nPosionAttr = 0,0,0,0
	local nHP,nMP = 0,0
	local nStr,nSpr,nCon,nInt,nDex,nAll = 0,0,0,0,0,0
	local nPhyAttr,nPhyDec,nMaigcAttr,nMaigcDec = 0,0,0,0
	local nHit,nMiss = 0,0
	local nCriticalAttr,nCriticalDef = 0,0
	local nScarnPoint = {1,3,4,5,6,7,11,12,13,14,15,16}
	for i = 1,12 do
		local _,nEquipData = LuaFnGetItemCreator(sceneId,selfId,100 + nScarnPoint[i])
		if nEquipData ~= nil then
			local nPos1,nPos2,nType_1,nData_1,nType_2,nData_2,nType_3,nData_3 = strfind(nEquipData,x890088_g_JT_Sign)
			if nPos1 ~= nil and nPos2 ~= nil then
				local nEquipQual = LuaFnGetItemQual(sceneId,selfId,100 + nScarnPoint[i])
				--µÚÒ»²¿·Ö
				if x890088_g_EquipUpgradeTab[nType_1] ~= nil and x890088_g_EquipUpgradeTab[nType_1][nEquipQual] ~= nil then
					local nAttr = ceil(x890088_g_EquipUpgradeTab[nType_1][nEquipQual] * (tonumber(nData_1)/100))
					if nType_1 == "A" then
						nIceAttr = nIceAttr + nAttr
					end
					if nType_1 == "B" then
						nFireAttr = nFireAttr + nAttr
					end
					if nType_1 == "C" then
						nLightAttr = nLightAttr + nAttr
					end
					if nType_1 == "D" then
						nPosionAttr = nPosionAttr + nAttr
					end
					if nType_1 == "E" then
						nMP = nMP + nAttr
					end
					if nType_1 == "F" then
						nPhyAttr = nPhyAttr + nAttr
					end
					if nType_1 == "G" then
						nMaigcAttr = nMaigcAttr + nAttr
					end
					if nType_1 == "H" then
						nHit = nHit + nAttr
					end
					if nType_1 == "I" then
						nCriticalAttr = nCriticalAttr + nAttr
					end
					if nType_1 == "J" then
						nDex = nDex + nAttr
					end
					if nType_1 == "K" then
						nCon = nCon + nAttr
					end
					if nType_1 == "L" then
						nHP = nHP + nAttr
					end
					if nType_1 == "M" then
						nPhyDec = nPhyDec + nAttr
					end
					if nType_1 == "N" then
						nMaigcDec = nMaigcDec + nAttr
					end
					if nType_1 == "O" then
						nInt = nInt + nAttr
					end
					if nType_1 == "P" then
						nStr = nStr + nAttr
					end
					if nType_1 == "Q" then
						nSpr = nSpr + nAttr
					end
					if nType_1 == "R" then
						nMiss = nMiss + nAttr
					end
					if nType_1 == "S" then
						nCriticalDef = nCriticalDef + nAttr
					end
					if nType_1 == "T" then
						nAll = nAll + nAttr
					end
				end
				--µÚ¶þ²¿·Ö
				if x890088_g_EquipUpgradeTab[nType_2] ~= nil and x890088_g_EquipUpgradeTab[nType_2][nEquipQual] ~= nil then
					local nAttr = ceil(x890088_g_EquipUpgradeTab[nType_2][nEquipQual] * (tonumber(nData_2)/100))
					if nType_2 == "A" then
						nIceAttr = nIceAttr + nAttr
					end
					if nType_2 == "B" then
						nFireAttr = nFireAttr + nAttr
					end
					if nType_2 == "C" then
						nLightAttr = nLightAttr + nAttr
					end
					if nType_2 == "D" then
						nPosionAttr = nPosionAttr + nAttr
					end
					if nType_2 == "E" then
						nMP = nMP + nAttr
					end
					if nType_2 == "F" then
						nPhyAttr = nPhyAttr + nAttr
					end
					if nType_2 == "G" then
						nMaigcAttr = nMaigcAttr + nAttr
					end
					if nType_2 == "H" then
						nHit = nHit + nAttr
					end
					if nType_2 == "I" then
						nCriticalAttr = nCriticalAttr + nAttr
					end
					if nType_2 == "J" then
						nDex = nDex + nAttr
					end
					if nType_2 == "K" then
						nCon = nCon + nAttr
					end
					if nType_2 == "L" then
						nHP = nHP + nAttr
					end
					if nType_2 == "M" then
						nPhyDec = nPhyDec + nAttr
					end
					if nType_2 == "N" then
						nMaigcDec = nMaigcDec + nAttr
					end
					if nType_2 == "O" then
						nInt = nInt + nAttr
					end
					if nType_2 == "P" then
						nStr = nStr + nAttr
					end
					if nType_2 == "Q" then
						nSpr = nSpr + nAttr
					end
					if nType_2 == "R" then
						nMiss = nMiss + nAttr
					end
					if nType_2 == "S" then
						nCriticalDef = nCriticalDef + nAttr
					end
					if nType_2 == "T" then
						nAll = nAll + nAttr
					end
				end
				--µÚÈý²¿·Ö
				if x890088_g_EquipUpgradeTab[nType_3] ~= nil and x890088_g_EquipUpgradeTab[nType_3][nEquipQual] ~= nil then
					local nAttr = ceil(x890088_g_EquipUpgradeTab[nType_3][nEquipQual] * (tonumber(nData_3)/100))
					if nType_3 == "A" then
						nIceAttr = nIceAttr + nAttr
					end
					if nType_3 == "B" then
						nFireAttr = nFireAttr + nAttr
					end
					if nType_3 == "C" then
						nLightAttr = nLightAttr + nAttr
					end
					if nType_3 == "D" then
						nPosionAttr = nPosionAttr + nAttr
					end
					if nType_3 == "E" then
						nMP = nMP + nAttr
					end
					if nType_3 == "F" then
						nPhyAttr = nPhyAttr + nAttr
					end
					if nType_3 == "G" then
						nMaigcAttr = nMaigcAttr + nAttr
					end
					if nType_3 == "H" then
						nHit = nHit + nAttr
					end
					if nType_3 == "I" then
						nCriticalAttr = nCriticalAttr + nAttr
					end
					if nType_3 == "J" then
						nDex = nDex + nAttr
					end
					if nType_3 == "K" then
						nCon = nCon + nAttr
					end
					if nType_3 == "L" then
						nHP = nHP + nAttr
					end
					if nType_3 == "M" then
						nPhyDec = nPhyDec + nAttr
					end
					if nType_3 == "N" then
						nMaigcDec = nMaigcDec + nAttr
					end
					if nType_3 == "O" then
						nInt = nInt + nAttr
					end
					if nType_3 == "P" then
						nStr = nStr + nAttr
					end
					if nType_3 == "Q" then
						nSpr = nSpr + nAttr
					end
					if nType_3 == "R" then
						nMiss = nMiss + nAttr
					end
					if nType_3 == "S" then
						nCriticalDef = nCriticalDef + nAttr
					end
					if nType_3 == "T" then
						nAll = nAll + nAttr
					end
				end
			end
		end
	end
--	x890088_NotifyTips(sceneId,selfId,"nMiss "..nMiss)
	return nHP,nMP,nIceAttr,nFireAttr,nLightAttr,nPosionAttr,nStr,nSpr,nCon,nInt,nDex,nAll,nPhyAttr,nPhyDec,nMaigcAttr,nMaigcDec,nHit,nMiss,nCriticalAttr,nCriticalDef
end
--**********************************
--ÊÖ¹¤×°±¸¾«Í¨¸´¿Ì
--**********************************
function x890088_EquipAttaFuke(sceneId,selfId,nPos,nBeforCheckIndex,nAfterCkeckNum,nAfterIndex_1,nAfterIndex_2)
--	x890088_NotifyTips( sceneId, selfId,"nPos "..nPos.." nBeforCheckIndex "..nBeforCheckIndex.." nAfterCkeckNum "..nAfterCkeckNum )
--	x890088_NotifyTips( sceneId, selfId,"nAfterIndex_1 "..nAfterIndex_1.." nAfterIndex_2 "..nAfterIndex_2)
	if nPos == nil or nBeforCheckIndex == nil or nAfterCkeckNum == nil or nAfterIndex_1 == nil or nAfterIndex_2 == nil then
		return
	end
	if nBeforCheckIndex < 0 or nBeforCheckIndex > 2 then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_25}" )
		return
	end
	if (nAfterIndex_1 < 0 or nAfterIndex_1 > 2) and nAfterIndex_1 ~= -1 then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_27}" )
		return
	end
	if (nAfterIndex_2 < 0 or nAfterIndex_2 > 2) and nAfterIndex_2 ~= -1 then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_27}" )
		return
	end
	--°²È«Ê±¼äÅÐ¶Ï
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x890088_NotifyTips( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	--¿´¿´ÓÐÃ»ÓÐ¾«Í¨£¬´Ë´¦ÎÞÐè¹ý¶àÐ£Ñé
	local _,nEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
	if nEquipData == nil then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_17}" )
		return
	end
	local nPos1,nPos2,nType_1,nData_1,nType_2,nData_2,nType_3,nData_3 = strfind(nEquipData,x890088_g_JT_Sign)
	if nPos1 == nil or nPos2 == nil then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_17}" )
		return
	end
	if nType_1 == nType_2 and nType_2 == nType_3 and nType_1 == nType_3 then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_18}" )
		return
	end
	if nAfterCkeckNum > 2 then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_26}" )
		return
	end
	--¼ì²éÑ¡ÏîÊÇ²»ÊÇ·Ç·¨
	if nAfterCkeckNum ~= 1 and nAfterCkeckNum ~= 2 then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_28}" )
		return
	end
	local nCkeckNum = 0
	local nButtonIndex = {nAfterIndex_1,nAfterIndex_2}
	for i = 1,2 do
		if nButtonIndex[i] ~= -1 then
			nCkeckNum = nCkeckNum + 1
		end
	end
	if nCkeckNum ~= nAfterCkeckNum then
		x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_26}" )
		return
	end
	--¿ªÊ¼½øÐÐÎïÆ·ÏûºÄ
	if nAfterCkeckNum == 1 then
		if LuaFnMtl_GetCostNum(sceneId,selfId,x890088_g_FuKeWuxiangshi[1],x890088_g_FuKeWuxiangshi[1]) < 1 then
			x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_29}" )
			return
		end
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x890088_g_FuKeWuxiangshi[1],x890088_g_FuKeWuxiangshi[2])
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
	elseif nAfterCkeckNum == 2 then
		if LuaFnMtl_GetCostNum(sceneId,selfId,x890088_g_FuKeWuxiangshi[1],x890088_g_FuKeWuxiangshi[1]) < 1 or LuaFnMtl_GetCostNum(sceneId,selfId,x890088_g_FuKeWuxianglingshi[1],x890088_g_FuKeWuxianglingshi[2]) < 1 then
			x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_30}" )
			return
		end
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x890088_g_FuKeWuxiangshi[1],x890088_g_FuKeWuxiangshi[2])
		if nRet ~= 1 or LuaFnMtl_CostMaterial(sceneId,selfId,1,x890088_g_FuKeWuxianglingshi[1],x890088_g_FuKeWuxianglingshi[2]) ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
	end
	--¿ªÊ¼ÕýÊ½²Ù×÷
	local nOldUpgradeData = {nType_1,nType_2,nType_3}
	if nAfterIndex_1 ~= -1 then
		nOldUpgradeData[nAfterIndex_1 + 1] = nOldUpgradeData[nBeforCheckIndex + 1]
	end
	if nAfterIndex_2 ~= -1 then
		nOldUpgradeData[nAfterIndex_2 + 1] = nOldUpgradeData[nBeforCheckIndex + 1]
	end
	local nOldUpgradeDataLevel = {nData_1,nData_2,nData_3}
	local nFinalData = "&JT"
	for i = 1,3 do
		nFinalData = nFinalData..nOldUpgradeData[i]..nOldUpgradeDataLevel[i]
	end
	nFinalData = gsub(nEquipData,x890088_g_JT_Sign,nFinalData)
	LuaFnSetItemCreator(sceneId,selfId,nPos,nFinalData)
	x890088_NotifyTips( sceneId, selfId,"#{JTFK_1117_34}" )
	local nMessage = ""
	if nAfterCkeckNum == 1 then
		nMessage = format("#Hko có vô tß¾ng thÕch, tích lûy ngàn vÕn,#G#{_INFOUSR%s}#H tÕi #G Tô Châu #{_INFOAIM363,243,1, Mµ BÕch }#R Mµ BÕch #Htông sß ð¬ dâng lên mµt viên trân quý  #Yvô tß¾ng thÕch #Hsau ðó, cu¯i cùng ðem cái này #G%s#H bên trong #G%s#H phøc kh¡c thành công.",
						GetName(sceneId,selfId),
						GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)),
						x890088_g_UpGradeTypeName[nOldUpgradeData[nBeforCheckIndex + 1]])
	elseif nAfterCkeckNum == 2 then
		nMessage = format("#GTô Châu #{_INFOAIM363,243,1, Mµ BÕch }#RMµ BÕch #Htông sß ð¬ lßu quang b¯n phía,#G#{_INFOUSR%s}#H ðßa lên mµt viên #Y vô tß¾ng linh thÕch #H sau ðó, trong tay #G%s#H¦n chÑa tinh thông thuµc tính toàn bµ biªn hóa tr· thành #G%s#H thuµc tính.",
						GetName(sceneId,selfId),
						GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)),
						x890088_g_UpGradeTypeName[nOldUpgradeData[nBeforCheckIndex + 1]])		
	end
	AddGlobalCountNews( sceneId,nMessage)
	--Ôö¼ÓÌØÐ§
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,nPos)
	BeginUICommand( sceneId )
		UICommand_AddString( sceneId,nFinalData)
		UICommand_AddInt( sceneId,nPos)
		UICommand_AddInt( sceneId,nEquipQual)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,20151123)
end
--**********************************
--ÊÖ¹¤×°±¸¾«Í¨×ªÒÆ
--**********************************
function x890088_EquipAttaZhuanyi(sceneId,selfId,nPos,nAfterPos,isVIP)
	if nPos == nil or nAfterPos == nil or isVIP == nil then
		return
	end
	--¼ÓËø×´Ì¬ÅÐ¶Ï
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_117}" )
		return	
	end
	if LuaFnIsItemLocked(sceneId, selfId, nAfterPos) ~= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_119}" )
		return	
	end
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	local nEquipPoint_2 = LuaFnGetBagEquipType( sceneId, selfId, nAfterPos )
	if nEquipPoint_2 == 0 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_110}" )
		return
	end
	if nEquipPoint ~= nEquipPoint_2 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_109}" )
		return
	end
	--¿´¿´Ç®¹»²»¹»
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < x890088_g_Transfur_NeedMoney then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_76}")
		return
	end
	--**********************************¶ÔÄ¿±ê×°±¸µÄ¼ì²é
	--ÏÈ¿´¿´ÊÇ²»ÊÇÖØÂ¥×°±¸
	local isChongLou = 0;
	local nEquipIndex = LuaFnGetItemTableIndexByIndex(sceneId,selfId,nAfterPos)
	-- if nEquipIndex >= 10553100 and nEquipIndex <= x890088_g_ChongLouEnd then
		-- isChongLou = 1;
	-- end
	if nEquipIndex >= 10553050 and nEquipIndex <= 10553059 then
		isChongLou = 1;
	end
	if nEquipIndex >= 10159133 and nEquipIndex <= 10159135 then
		isChongLou = 1;
	end
	
	--¿´¿´ÊÇ²»ÊÇÁù²©×°±¸
	local isLiuBo = 0;
	local isLiuboEquip = CallScriptFunction(502024,"LuaFnGetLiuboEquipInfo",nEquipIndex)
	if isLiuboEquip ~= nil and isLiuboEquip == 1 then
		isLiuBo = 1;
	end
	local nEquipLevel = GetBagItemLevel(sceneId,selfId,nAfterPos)
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,nAfterPos)
	if isLiuBo == 1 then
		if nEquipLevel < 80 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_109}" )
			return
		end
		if nEquipQual < 6 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_109}" )
			return
		end
	end
	--ÏÖÔÚ¿ªÊ¼ÅÐ¶ÏÊÖ¹¤×°±¸
	if isChongLou ~= 1 and isLiuBo ~= 1 then
		local isIdent = GetBagItemIdent(sceneId,selfId,nAfterPos)
		if isIdent ~= 1 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_112}")
			return
		end
		if nEquipLevel < 80 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_113}" )
			return
		end
	end
	--**********************************¶ÔÄ¿±ê×°±¸µÄ¼ì²é
	--¿´¿´Ô´×°±¸ÓÐÃ»ÓÐ¾«Í¨£¬´Ë´¦ÎÞÐè¹ý¶àÐ£Ñé
	local _,nEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
	if nEquipData == nil then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_114}" )
		return
	end
	local nPos1,nPos2,nType_1,nData_1,nType_2,nData_2,nType_3,nData_3 = strfind(nEquipData,x890088_g_JT_Sign)
	local nOldUpgradeData = "&JT"..nType_1..nData_1..nType_2..nData_2..nType_3..nData_3
	local nOldEquipData = gsub(nEquipData,x890088_g_JT_Sign,"") --É¾³ýÔ­ÓÐ×°±¸µÄÐÅÏ¢
	--²É¼¯ÐÂ×°±¸ÐÅÏ¢
	local nFinalData = ""
	local _,nNewEquipData = LuaFnGetItemCreator(sceneId,selfId,nAfterPos)
	if nNewEquipData == nil then
		nFinalData = nOldUpgradeData
	else
		nPos1,nPos2 = strfind(nNewEquipData,x890088_g_JT_Sign)
		if nPos1 == nil or nPos2 == nil then
			nFinalData = nNewEquipData..nOldUpgradeData
		else
			nFinalData = gsub(nNewEquipData,x890088_g_JT_Sign,nOldUpgradeData) --É¾³ýÐÂ×°±¸µÄ¾«Í¨ÐÅÏ¢
		end
	end
	--Ë«·½×°±¸ÐÅÏ¢±£´æ
	LuaFnSetItemCreator(sceneId,selfId,nPos,nOldEquipData)
	LuaFnSetItemCreator(sceneId,selfId,nAfterPos,nFinalData)
	--×°±¸°ó¶¨
	LuaFnItemBind(sceneId,selfId,nAfterPos)
	
	LuaFnCostMoneyWithPriority(sceneId,selfId,x890088_g_Transfur_NeedMoney);
	x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_122}")
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	BeginUICommand( sceneId )
		UICommand_AddString( sceneId,nOldEquipData)
		UICommand_AddString( sceneId,nFinalData)
		UICommand_AddInt( sceneId,nPos)
		UICommand_AddInt( sceneId,nAfterPos)
		UICommand_AddInt( sceneId,nEquipQual)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,20130731)
end
--**********************************
--ÊÖ¹¤×°±¸´ãÁ¶Éý¼¶
--**********************************
function x890088_EquipLevelupAtta(sceneId,selfId,nPos,nSelect,nMaterialPos,aEnable)
	if nPos == nil or nSelect == nil or nMaterialPos == nil then
		return
	end
	
	if nSelect < 1 or nSelect > 3 then
		x890088_NotifyTips(sceneId,selfId,"#{ZBSX_130625_99}")
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_95}" )
		return	
	end
	--¿´¿´ÓÐÃ»ÓÐ¾«Í¨£¬´Ë´¦ÎÞÐè¹ý¶àÐ£Ñé
	local _,nEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
	if nEquipData == nil then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_98}" )
		return
	end
	local nPos1,nPos2,nType_1,nData_1,nType_2,nData_2,nType_3,nData_3 = strfind(nEquipData,x890088_g_JT_Sign)
	if nPos1 == nil or nPos2 == nil then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_98}" )
		return
	end
	local nOldUpgradeData = {nType_1,nType_2,nType_3}
	local nOldUpgradeDataLevel = {nData_1,nData_2,nData_3} --ÕâÀï²»ÒªÖ±½Ó×ª»»Îªnumber£¬²»È»²»·½±ã
	--¿´¿´ÊÇ²»ÊÇÂú¼¶ÁË
	if tonumber(nOldUpgradeDataLevel[nSelect]) >= 100 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_101}" )
		return
	end
	--¿´¿´ÎïÆ·ÊýÁ¿
	local nNeedItemNum = x890088_g_UpGradeCostNum[tonumber(nOldUpgradeDataLevel[nSelect])]
	if LuaFnMtl_GetCostNum(sceneId, selfId,x890088_g_UpGradeJingJinShi[1],x890088_g_UpGradeJingJinShi[2]) < nNeedItemNum then
		x890088_NotifyTips( sceneId, selfId,"Thiªu Kim Tinh ThÕch, ho£c là Kim Tinh ThÕch ðã khóa." )
		return
	end
	--ÔÙ¿´¿´Ç®¹»²»¹»
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < x890088_g_UpGradeCostMoney then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_76}")
		return
	end
	local count  = 0 
	if aEnable == nil or aEnable == -1 then
	count = 1
	else
	local nNowLevel = tonumber(nOldUpgradeDataLevel[nSelect])
	count = 100-nNowLevel
	end
	if count <=0 then
		return
	end
	for a = 1,count do
	nOldUpgradeDataLevel[nSelect] = tonumber(nOldUpgradeDataLevel[nSelect]) + 1
	if nOldUpgradeDataLevel[nSelect] < 10 then
		nOldUpgradeDataLevel[nSelect] = "00"..tostring(nOldUpgradeDataLevel[nSelect])
	elseif nOldUpgradeDataLevel[nSelect] >= 10 and nOldUpgradeDataLevel[nSelect] < 100 then
		nOldUpgradeDataLevel[nSelect] = "0"..nOldUpgradeDataLevel[nSelect]
	end
	local nFinalData = "&JT"
	for i = 1,3 do
		nFinalData = nFinalData..nOldUpgradeData[i]..nOldUpgradeDataLevel[i]
	end
	nFinalData = gsub(nEquipData,x890088_g_JT_Sign,nFinalData);
	LuaFnSetItemCreator(sceneId,selfId,nPos,nFinalData)
	--¾«½ðÊ¯°ó¶¨×´Ì¬
	nMaterialPos = GetBagPosByItemSn(sceneId, selfId,x890088_g_UpGradeJingJinShi[2]);
	if nMaterialPos < 0 or nMaterialPos > 99 then
		nMaterialPos = GetBagPosByItemSn(sceneId, selfId,x890088_g_UpGradeJingJinShi[1]);
	end
	local nBindState = LuaFnGetItemBindStatus(sceneId,selfId,nMaterialPos);
	--
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nNeedItemNum,x890088_g_UpGradeJingJinShi[1],x890088_g_UpGradeJingJinShi[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnCostMoneyWithPriority(sceneId,selfId,x890088_g_UpGradeCostMoney);
	--×°±¸°ó¶¨ 2019-10-25 15:57:34 åÐÒ£×Ó
	if nBindState == 1 then
		LuaFnItemBind(sceneId,selfId,nPos)
	end
	--
	x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_104}")
	--¿´¿´ÊÇ²»ÊÇÄÜÉÏµçÊÓ
	local nNowLevel = tonumber(nOldUpgradeDataLevel[nSelect])
	local nMessage = ""
	if nNowLevel == 20 then
		nMessage = format("#Ht× #G Tô Châu #{_INFOAIM363,243,1, Mµ BÕch }#Y Mµ BÕch #H tông sß ðªn Trung Nguyên,#{_INFOUSR%s}#H ðã xem xäo ðoÕt thiên công chi thu§t luy®n ðªn lô höa thu¥n thanh, và tùy tay ðem %s#H  mµt cái #Y%s#H tinh thông thuµc tính c¤p Tång lên ðªn c¤p #Y20#H.",
						GetName(sceneId,selfId),
						GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)),
						x890088_g_UpGradeTypeName[nOldUpgradeData[nSelect]])
						   AddGlobalCountNews( sceneId,nMessage)
	elseif nNowLevel == 50 then
		nMessage = format("#Hkinh thiên th· dài, träi qua vô s¯ ngày ðêm c¯ g¡ng,#{_INFOUSR%s}#H tÕi #G Tô Châu #{_INFOAIM363,243,1, Mµ BÕch }#Y Mµ BÕch #H tông sß chï ðÕo, chung quy là ðem giá %s#H ¦n chÑa #Y%s#H tinh thông thuµc tính c¤p Tång lên ðªn c¤p #Y50#H.",
						GetName(sceneId,selfId),
						GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)),
						x890088_g_UpGradeTypeName[nOldUpgradeData[nSelect]])
							AddGlobalCountNews( sceneId,nMessage)
	elseif nNowLevel == 100 then
		nMessage = format("#Hphong vân b¡t ð¥u kh·i ðµng, r°ng ngâm tri®t ! TÕi #G Tô Châu #{_INFOAIM363,243,1, Mµ BÕch }#Y Mµ BÕch #H tông sß cùng v¾i m÷i ngß¶i nhìn chåm chú hÕ,%s#H  mµt cái ðñng #Y%s#H tinh thông thuµc tính tÕi Kim Tinh ThÕch chª tÕo thành công tång lên c¤p #Y100#H!",
						GetName(sceneId,selfId),
						GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)),
						x890088_g_UpGradeTypeName[nOldUpgradeData[nSelect]])	
							AddGlobalCountNews( sceneId,nMessage)						
	end
	--Ôö¼ÓÌØÐ§
	if  count == 1 then
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
	if nNowLevel == 100 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,nPos)
		UICommand_AddString( sceneId,nFinalData)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,20130728)
	end
end
------------------------------------------------------
--**********************************
--ÊÖ¹¤×°±¸´ãÁ¶
--**********************************
function x890088_EquipCuiLian(sceneId,selfId,nPos,nLock1,nLock2,nLock3)
	if nPos == nil or nLock1 == nil or nLock2 == nil or nLock3 == nil then
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_95}" )
		return	
	end
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint == 0 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_85}" )
		return
	end
	--ÏÈ¿´¿´ÊÇ²»ÊÇÖØÂ¥×°±¸
	local isChongLou = 0;
	local nEquipIndex = LuaFnGetItemTableIndexByIndex(sceneId,selfId,nPos)
	-- if nEquipIndex >= 10553100 and nEquipIndex <= x890088_g_ChongLouEnd then
		-- isChongLou = 1;
	-- end
	if nEquipIndex >= 10553050 and nEquipIndex <= 10553059 then
		isChongLou = 1;
	end
	if nEquipIndex >= 10159133 and nEquipIndex <= 10159135 then
		isChongLou = 1;
	end	
	--¿´¿´ÊÇ²»ÊÇÁù²©×°±¸
	local isLiuBo = 0;
	local isLiuboEquip = CallScriptFunction(502024,"LuaFnGetLiuboEquipInfo",nEquipIndex)
	if isLiuboEquip ~= nil and isLiuboEquip == 1 then
		isLiuBo = 1;
	end
	local nEquipLevel = GetBagItemLevel(sceneId,selfId,nPos)
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,nPos)
	if isLiuBo == 1 then
		if nEquipLevel < 80 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_84}" )
			return
		end
		if nEquipQual < 6 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_84}" )
			return
		end
	end
	--ÏÖÔÚ¿ªÊ¼ÅÐ¶ÏÊÖ¹¤×°±¸
	if isChongLou ~= 1 and isLiuBo ~= 1 then
		local isIdent = GetBagItemIdent(sceneId,selfId,nPos)
		if isIdent ~= 1 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_84}")
			return
		end
		if nEquipLevel < 80 then
			x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_84}" )
			return
		end
	end
	--¿ªÊ¼ÅÐ¶ÏÊÇÎä¾ß»¹ÊÇ·À¾ß
	local nEquipType = -1;
	for i = 1,getn(x890088_g_FangjuEquip) do
		if x890088_g_FangjuEquip[i] == nEquipPoint then
			nEquipType = 0;
			break
		end
	end
	if nEquipType == -1 then
		for i = 1,getn(x890088_g_WujuEquip) do
			if x890088_g_WujuEquip[i] == nEquipPoint then
				nEquipType = 1;
				break
			end
		end
	end
	if nEquipType == -1 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_87}" ) --ÇëÏÈ·ÅÈëÖØÂ¥×°±¸»ò×°±¸µÈ¼¶´ïµ½80¼¶µÄÊÖ¹¤×°±¸.
		return	
	end
	if x890088_g_EquipUpgradeTabRand[nEquipType] ~= nil then
		local nEquipUpgradeData = {}
--		local nTestShow = ""
		for i = 1,3 do
			nEquipUpgradeData[i] = x890088_g_EquipUpgradeTabRand[nEquipType][random(1,getn(x890088_g_EquipUpgradeTabRand[nEquipType]))]
--			nTestShow = nTestShow..nEquipUpgradeData[i]
		end
--		x890088_NotifyTips( sceneId, selfId,"nTestShow "..nTestShow )
		local nClientLock = {nLock1,nLock2,nLock3};
		local nLockNum = 0;
		for i = 1,3 do
			if nClientLock[i] == 1 then
				nLockNum = nLockNum + 1;
			end
		end
		if nLockNum == 3 then
			x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_88}" )
			return
		end
		local nNeedItem,nNeedMoney = Lua_GetEquipChangerate(nLockNum)
		--ÏÈ¿´¿´Àë»ð¹»²»¹»
		if LuaFnMtl_GetCostNum(sceneId,selfId,x890088_g_LihuoItemID,x890088_g_LihuoItemID_2) < nNeedItem then
			x890088_NotifyTips( sceneId, selfId,"Thiªu ly höa, ho£c ly höa ðã khóa!" )
			return
		end
		--ÔÙ¿´¿´Ç®¹»²»¹»
		local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		if nMoneySelf < nNeedMoney then
			x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_76}")
			return
		end
		--Mtl_CostMaterial
		local _,nEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
		local nFinalData = "";
		local nIsHaveStr = 0;
		if nEquipData == nil or nEquipData == "" then
			nFinalData = "&JT"
			for i = 1,3 do
				nFinalData = nFinalData..nEquipUpgradeData[i].."001"
			end
		else
			local nPos1,nPos2,nType_1,nData_1,nType_2,nData_2,nType_3,nData_3 = strfind(nEquipData,x890088_g_JT_Sign)
			if nPos1 == nil or nPos2 == nil then
				nFinalData = "&JT"
				for i = 1,3 do
					nFinalData = nFinalData..nEquipUpgradeData[i].."001"
				end
				nIsHaveStr = 1;
			else
				local nOldUpgradeData = {nType_1,nType_2,nType_3}
				local nOldUpgradeDataLevel = {nData_1,nData_2,nData_3}
				nFinalData = "&JT"
				for i = 1,3 do
					if nClientLock[i] == 1 then --Ëø¶¨×´Ì¬
						nFinalData = nFinalData..nOldUpgradeData[i]..nOldUpgradeDataLevel[i]
					else
						nFinalData = nFinalData..nEquipUpgradeData[i]..nOldUpgradeDataLevel[i]
					end
				end
				nIsHaveStr = 2;
			end
		end
		if nIsHaveStr == 0 then
			LuaFnSetItemCreator(sceneId,selfId,nPos,nFinalData)
		elseif nIsHaveStr == 1 then
			LuaFnSetItemCreator(sceneId,selfId,nPos,nEquipData..nFinalData)
		elseif nIsHaveStr == 2 then
			nFinalData = gsub(nEquipData,x890088_g_JT_Sign,nFinalData)	
			LuaFnSetItemCreator(sceneId,selfId,nPos,nFinalData)
		end
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nNeedItem,x890088_g_LihuoItemID,x890088_g_LihuoItemID_2)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		LuaFnCostMoneyWithPriority(sceneId,selfId,nNeedMoney);
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_92}")
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId,nPos)
			UICommand_AddString( sceneId,nFinalData)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,20130724)
	else
		x890088_NotifyTips( sceneId, selfId,"d¸ch vø dæ li®u d¸ thß¶ng, vui lòng liên h® Túy Giang S½n E-EquipShouGongUpgrade-01" )
		return
	end
end
--**********************************
--»ñÈ¡×°±¸´ãÁ¶ÏûºÄÐÅÏ¢
--**********************************
function Lua_GetEquipChangerate(nLockNum)
	local nEquipChangerate = {
		[0] = {10,20000},
		[1] = {15,30000},
		[2] = {20,50000},
	}
	local nNeedItem,nNeedMoney = 0,0
	if nEquipChangerate[nLockNum] ~= nil then
		nNeedItem = nEquipChangerate[nLockNum][1]
		nNeedMoney = nEquipChangerate[nLockNum][2]
	end
	return nNeedItem,nNeedMoney
end
--**********************************
--ÊÖ¹¤×°±¸²ð½âÐÅÏ¢»ØÀ¡
--**********************************
function x890088_AskEquipTojinshi(sceneId,selfId,nPos)
	if nPos == nil then
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_61}" )
		return	
	end
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint == 0 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_58}" )
		return
	end
	--¿´¿´ÊÇ²»ÊÇ¼ø¶¨ÁË
	local isIdent = GetBagItemIdent(sceneId,selfId,nPos)
	if isIdent ~= 1 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_59}")
		x890088_NotifyLiHuoNum(sceneId,selfId,0);
		return
	end
	--¼ì²éµÈ¼¶
	local nEquipLevel = GetBagItemLevel(sceneId,selfId,nPos)
	if nEquipLevel < 80 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_57}" )
		x890088_NotifyLiHuoNum(sceneId,selfId,0);
		return
	end
	--¼ì²éÐÇ¼¶
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,nPos)
	if nEquipQual == nil or nEquipQual < 6 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_57}" )
		x890088_NotifyLiHuoNum(sceneId,selfId,0);
		return
	end
	--ÇëÇóÐÅÏ¢ÕâÐ©¾Í¹»ÁË£¬¿ªÊ¼²é±í¿´¿´¸ø¶àÉÙ¶«Î÷
	local nMaterialNum = x890088_GetEquipDecompose(nEquipLevel,nEquipQual)
	--2019-10-20 16:25:24 ¾«½ðÊ¯ÊÎÆ··Ö½â
	local nJinJinStone = 0;
	local nFangju = {6,12,7}
	for i = 1,getn(nFangju) do
		if nEquipPoint == nFangju[i] then
			if nEquipQual == 7 then
				nJinJinStone = 5;
			elseif nEquipQual == 8 then
				nJinJinStone = 10;
			end
			break;
		end
	end
	x890088_NotifyLiHuoNum(sceneId,selfId,nMaterialNum,nJinJinStone);
end
--**********************************
--ÊÖ¹¤×°±¸ÐÅÏ¢¸üÐÂ
--**********************************
function x890088_NotifyLiHuoNum(sceneId,selfId,nNum,nJinJinShi)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,nNum)
		--2019-10-20 16:22:40 ÊÎÆ·¾«½ðÊ¯Ôö¼Ó
		if nJinJinShi ~= nil then
			UICommand_AddInt( sceneId,nJinJinShi)
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,1000000042)
end
--**********************************
--ÊÖ¹¤×°±¸²ð½â
--**********************************
function x890088_EquipTojingshi(sceneId,selfId,nPos,isSecond)
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_62}" )	
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_61}" )
		return	
	end
	--¿´¿´ÊÇ²»ÊÇ¼ø¶¨ÁË
	local isIdent = GetBagItemIdent(sceneId,selfId,nPos)
	if isIdent ~= 1 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_59}")
		return
	end
	--¼ì²éµÈ¼¶
	local nEquipLevel = GetBagItemLevel(sceneId,selfId,nPos)
	if nEquipLevel < 80 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_66}" )
		return
	end
	--¼ì²éÐÇ¼¶
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,nPos)
	if nEquipQual == nil or nEquipQual < 6 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_60}" )
		return
	end
	--¼ì²é±¦Ê¯
	if GetGemEmbededCount(sceneId,selfId,nPos) > 0 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_67}" )
		return
	end
	--¼ì²éµñÎÆ
	local nDwLevel_1,nDwLevel_2 = CallScriptFunction(900014,"DWShikeJC",sceneId,selfId,nPos)
	if nDwLevel_1 ~= 0 or nDwLevel_2 ~= 0 then
		x890088_NotifyTips( sceneId, selfId, "#{ZBSX_130625_68}" )
		return
	end
	if isSecond == 0 then
		--²»ÊÇ¶þ´ÎÈ·ÈÏ
		local equiplock = 0;
		local StrengthenLevel = 0;
		local IsHaveAttaProperty = 0;
		local nIsHaveSL = 0;
		--¿ÌÃú¼ì²é
		local nLock = LuaFnLockCheck(sceneId,selfId,nPos,0)
		if nLock == -3 then
			equiplock = 1;
		end
		--Ç¿»¯¼ì²é
		local nEnhanceLevel = LuaFnGetEquipEnhanceLevel(sceneId,selfId,nPos)
		if nEnhanceLevel > 0 then
			StrengthenLevel = 1;
		end
		--¾«Í¨×´Ì¬¼ì²é
		local _,nEquipData = LuaFnGetItemCreator(sceneId,selfId,nPos)
		if nEquipData ~= nil then
			local nPos1,nPos2 = strfind(nEquipData,x890088_g_JT_Sign)
			if nPos1 ~= nil and nPos2 ~= nil then
				IsHaveAttaProperty = 1;
			end
		end
		--ÊÇ·ñÉýÁé
		local nSlLevel = CallScriptFunction(900013,"Lua_CheckEquipHandMake",sceneId,selfId,nPos)
		if nSlLevel ~= 0 then
			nIsHaveSL = 1;
		end
		if equiplock ~= 0 or StrengthenLevel ~= 0 or IsHaveAttaProperty ~= 0 or nIsHaveSL ~= 0 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId,equiplock)
				UICommand_AddInt( sceneId,StrengthenLevel)
				UICommand_AddInt( sceneId,IsHaveAttaProperty)
				UICommand_AddInt( sceneId,nIsHaveSL)
				UICommand_AddInt( sceneId,nPos)
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId,1000000043)
			return
		end
	end
	local nMaterialNum,needMoney = x890088_GetEquipDecompose(nEquipLevel,nEquipQual)
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < needMoney then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_76}")
		return
	end
	--2019-10-20 16:25:24 ¾«½ðÊ¯ÊÎÆ··Ö½â
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	local nJinJinStone = 0;
	local nFangju = {6,12,7}
	for i = 1,getn(nFangju) do
		if nEquipPoint == nFangju[i] then
			if nEquipQual == 7 then
				nJinJinStone = 5;
			elseif nEquipQual == 8 then
				nJinJinStone = 10;
			end
			break;
		end
	end
	--¾«½ðÊ¯ÌØÐ´ 2019-10-20 16:30:59 åÐÒ£×Ó
	BeginAddItem(sceneId);
	if LuaFnGetItemBindStatus(sceneId,selfId,nPos) == 1 then
		--°ó¶¨¾«½ðÊ¯
		AddItem( sceneId,x890088_g_JJStoneItemID,nJinJinStone);
		--°ó¶¨¾«½ðÊ¯
		AddItem( sceneId,x890088_g_LihuoItemID,nMaterialNum);
	else
		AddItem( sceneId,x890088_g_JJStoneItemID_2,nJinJinStone);
		AddItem( sceneId,x890088_g_LihuoItemID_2,nMaterialNum);
	end
	if EndAddItem(sceneId,selfId) <= 0 then
		x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_79}");
		return
	end
	AddItemListToHuman(sceneId,selfId);
	
	LuaFnCostMoneyWithPriority(sceneId,selfId,needMoney);
	LuaFnEraseItem(sceneId,selfId,nPos);
	x890088_NotifyTips( sceneId, selfId,"#{ZBSX_130625_77}");
	x890088_NotifyTips( sceneId, selfId,"ðÕt ðßþc "..nMaterialNum.." cái "..GetItemName(sceneId,x890088_g_LihuoItemID));
	if nJinJinStone > 0 then
		x890088_NotifyTips( sceneId, selfId,"ðÕt ðßþc "..nJinJinStone.." cái "..GetItemName(sceneId,x890088_g_JJStoneItemID));
	end
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0); --À´ßÙÁ¨ßÙÁ¨ÏÂ
end
--**********************************
--ÊÖ¹¤×°±¸²ð½âÐÅÏ¢²éÑ¯
--**********************************
function x890088_GetEquipDecompose(nLevel,nQual)
	local nEquipDecompose = {
		{8,6,20000,4},
		{8,7,20000,8},
		{8,8,20000,12},
		{9,6,20000,5},
		{9,7,20000,10},
		{9,8,20000,15},
	}
	local nMaterialNum,nMoney = 0,0
	if nLevel ~= nil and nQual ~= nil then
		for i = 1,getn(nEquipDecompose) do
			if nEquipDecompose[i][1] == floor(nLevel/10) and nEquipDecompose[i][2] == nQual then
				nMoney = nEquipDecompose[i][3]
				nMaterialNum = nEquipDecompose[i][4]
				break;
			end
		end
	end
	return nMaterialNum,nMoney
end
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x890088_NotifyTips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end