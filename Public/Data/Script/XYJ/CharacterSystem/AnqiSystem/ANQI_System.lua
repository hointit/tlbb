--**********************************
--°µÆ÷ÏµÍ³
--BUILD 2019-7-7 17:08:04 XYZ QQ857904341
--**********************************
x900015_g_ScriptId = 900015
x900015_g_LianDuMatrial = {
    [1] = {20800039,20800040},
	[2] = {20800041,20800041},
	[3] = {20800043,20800044},
}
x900015_g_DarkJCLY_Element = {
	"#{AQJJ_160127_86}", --ÇéÈË»¨
	"#{AQJJ_160127_87}",
	"#{AQJJ_160127_88}",
	"#{AQJJ_160127_89}",
}
x900015_g_LingYuProStr = {"#{equip_attr_attack_cold}","#{equip_attr_attack_fire}","#{equip_attr_attack_light}","#{equip_attr_attack_poison}"};
x900015_g_StarUpCost = {500000,500000,500000,500000,500000,1000000,2000000,4000000}
x900015_g_StarUpCostItem = {20800045,20800046}
x900015_g_StarUpCostItemCount = {15,15,15,15,15,50,100,200}
x900015_g_SkillWashCost = {20800037,20800038}
x900015_g_SkillWashCostMoney = 50000
x900015_g_proDes = {"Bång công", "Höa công", "Huy«n công", "Ðµc công", "Xuyên Thích"}
--**********************************
--»ñÈ¡°µÆ÷ÊôÐÔ¼Ó³É
--**********************************
function x900015_GetDarkEquipAttr(sceneId,selfId)
	local nBlood,nHit,nIceAttr,nFireAttr,nLightAttr,nPosionAttr = 0,0,0,0,0,0
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 117) == 10155008 then
		local addMaxHP,addPro,addHit,addProType = Lua_GetLYDarkCuiDuData(sceneId,selfId,117)
		local _,cuiduPersent = Lua_GetLYDarkStarAddDataInBag(Lua_GetLYDarkQual(sceneId,selfId))
		nBlood = ceil(addMaxHP * (1 + (cuiduPersent/100)))
		nHit = ceil(addHit * (1 + (cuiduPersent/100)))
		addPro = ceil(addPro * (1 + (cuiduPersent/100)))
		if addProType == 0 then
			nIceAttr = addPro
		elseif addProType == 1 then
			nFireAttr = addPro
		elseif addProType == 2 then
			nLightAttr = addPro
		elseif addProType == 3 then
			nPosionAttr = addPro
		end
	end
	return nBlood,nHit,nIceAttr,nFireAttr,nLightAttr,nPosionAttr
end
--**********************************
--½ð³áôáÓðsao¼¶Ó°Ïì
--**********************************
function Lua_GetLYDarkStarAddDataInBag(nStarNum)
	local skillPersent,cuiduPersent = 0,0
	if nStarNum ~= nil and nStarNum >= 1 and nStarNum <= 9 then
		local nDarkStarAdd = {0,0,0,0,10,20,30,50,50};
		skillPersent = nDarkStarAdd[nStarNum]
		cuiduPersent = nDarkStarAdd[nStarNum]
	end
	return skillPersent,cuiduPersent
end
--**********************************
--²×äéÎåÊ½¼¼ÄÜÖØÏ´Ìæ»»
--**********************************
function x900015_LingyuSkillSave(sceneId,selfId,nPos)
	if nPos == nil then
		return
	end
	local nItemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos)
	if nItemIndex ~= 10155008 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_180}" )	
		return
	end

	if GetMissionData(sceneId,selfId,MD_CANGMINGWUSHI_REWASH_6) ~= nPos then
		x900015_NotifyTip( sceneId, selfId, "Dæ li®u d¸ thß¶ng, l¥n này t¦y lÕi th¤t bÕi E-01 ")
		return
	end
	if GetMissionData(sceneId,selfId,MD_CANGMINGWUSHI_REWASH_1) == 0 then
	 	x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_52}" )	
	 	return
	end
	local isIlligal = 0;
	local nSkillTab = {0,0,0,0,0}
	local MissionData = {MD_CANGMINGWUSHI_REWASH_1,MD_CANGMINGWUSHI_REWASH_2,MD_CANGMINGWUSHI_REWASH_3,MD_CANGMINGWUSHI_REWASH_4,MD_CANGMINGWUSHI_REWASH_5}
	for i = 1,5 do
		nSkillTab[i] = GetMissionData(sceneId,selfId,MissionData[i]);
		
		if nSkillTab[i] <= 0 or nSkillTab[i] > 5 then
			isIlligal = isIlligal + 1
		end
	end
	if isIlligal ~= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_53}" )	
		return
	end
	local nFinalData = 0
	for i = 1,5 do
		nFinalData = nFinalData + nSkillTab[i] * (10 ^ (i - 1))
	end
	--x900015_NotifyTip( sceneId, selfId, "nFinalData "..nFinalData )
	SetMissionData(sceneId,selfId,EQUIP_ANQI_DATA_2,nFinalData)
	DispatchUICommand( sceneId, selfId,  1000000023)
	x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_54}" )
end
--**********************************
--²×äéÎåÊ½¼¼ÄÜ×Ô¶¯ÖØÏ´
--**********************************
function x900015_LingyuSkillAutoReset(sceneId,selfId,nPos,nIndex,nAutoSkillCount)
	if nPos == nil or nIndex == nil or nAutoSkillCount == nil then
		DispatchUICommand(sceneId,selfId, 8000342)
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		DispatchUICommand(sceneId,selfId, 8000342)
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	local nItemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos)
	if nItemIndex ~= 10155008 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_180}" )	
		return
	end
	local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	if (nHaveMoney < x900015_g_SkillWashCostMoney) then
		DispatchUICommand(sceneId,selfId, 8000342)
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_192}");
		return 
	end
	if LuaFnMtl_GetCostNum(sceneId, selfId,x900015_g_SkillWashCost[1],x900015_g_SkillWashCost[2]) < 1 then
		DispatchUICommand(sceneId,selfId, 8000342)
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_193}");
		return 
	end
	nIndex = nIndex + 1
	--ÎïÆ·ÏûºÄ²¿·Ö
	LuaFnCostMoneyWithPriority(sceneId, selfId, x900015_g_SkillWashCostMoney);
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900015_g_SkillWashCost[1],x900015_g_SkillWashCost[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--Êý¾Ý´¦Àí¡¢Éú³É²¿·Ö
	local nIsSame = 0;
	BeginUICommand(sceneId)
	for i = 1,5 do
		local nRandSkill = random(1,5);
		local MissionData = {MD_CANGMINGWUSHI_REWASH_1,MD_CANGMINGWUSHI_REWASH_2,MD_CANGMINGWUSHI_REWASH_3,MD_CANGMINGWUSHI_REWASH_4,MD_CANGMINGWUSHI_REWASH_5}
		SetMissionData(sceneId,selfId,MissionData[i],nRandSkill);
		UICommand_AddInt( sceneId, nRandSkill );
		if nRandSkill == nIndex then
			nIsSame = nIsSame + 1;
		end
	end
	
	SetMissionData(sceneId,selfId,MD_CANGMINGWUSHI_REWASH_6,nPos);
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000000022)
	if nIsSame == 5 then
		x900015_NotifyTip(sceneId, selfId, "Chúc m×ng bÕn, ðem Kim Sí Linh Vû Ám Khí kÛ nång Liên Kích [Thß½ng Minh Ngû ThÑc] t¦y lÕi thành "..nIsSame.." "..x900015_g_proDes[nIndex].."!");
		DispatchUICommand(sceneId,selfId, 8000342)
	end
end
--**********************************
--²×äéÎåÊ½¼¼ÄÜ×Ô¶¯ÖØÏ´ÇëÇó
--**********************************
function x900015_AskLingyuSkillAutoReset(sceneId,selfId,nPos,nIndex,nAutoSkillCount)
	if nPos == nil or nIndex == nil or nAutoSkillCount == nil then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	DispatchUICommand(sceneId,selfId, 8000343)
end
--**********************************
--²×äéÎåÊ½¼¼ÄÜÖØÏ´
--**********************************
function x900015_LingyuSkillReset(sceneId,selfId,nPos,nCheck)
	if nPos == nil or nCheck == nil then
		return
	end
	if nCheck ~= 0 and nCheck ~= 1 then
		return
	end
	if HaveSkill( sceneId, selfId, 120 ) < 1 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_47}" )	
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	local nItemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos)
	if nItemIndex ~= 10155008 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_180}" )	
		return
	end
	local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	if (nHaveMoney < x900015_g_SkillWashCostMoney) then
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_50}");
		return 
	end
	if LuaFnMtl_GetCostNum(sceneId, selfId,x900015_g_SkillWashCost[1],x900015_g_SkillWashCost[2]) < 1 then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,x900015_g_SkillWashCost[1],1,nCheck)
		return 
	end
	--ÎïÆ·ÏûºÄ²¿·Ö
	if LuaFnCostMoneyWithPriority(sceneId, selfId, x900015_g_SkillWashCostMoney) ~= 0 then
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_49}");
		return
	end
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900015_g_SkillWashCost[1],x900015_g_SkillWashCost[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--Êý¾Ý´¦Àí¡¢Éú³É²¿·Ö
	local addMaxHP,addPro,addHit,addProType = Lua_GetLYDarkCuiDuData(sceneId,selfId,117)
	BeginUICommand(sceneId)
	for i = 1,5 do
		local nRandSkill = random(1,5);
		--SetMissionData(sceneId,selfId,189 + i,nRandSkill); ------[BUG 97]
		local MissionData = {MD_CANGMINGWUSHI_REWASH_1,MD_CANGMINGWUSHI_REWASH_2,MD_CANGMINGWUSHI_REWASH_3,MD_CANGMINGWUSHI_REWASH_4,MD_CANGMINGWUSHI_REWASH_5}
		SetMissionData(sceneId,selfId,MissionData[i],nRandSkill);
		UICommand_AddInt( sceneId, nRandSkill );
	end
	SetMissionData(sceneId,selfId,MD_CANGMINGWUSHI_REWASH_6,nPos);
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000000022)
	x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_51}"..addPro);
end
--**********************************
--½ð³áôáÓðÉýsao
--**********************************
function x900015_LingyuStarUp(sceneId,selfId,nPos)
	if nPos == nil then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	local nItemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos)
	if nItemIndex ~= 10155008 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_117}" )	
		return
	end
	local darkStar = Lua_GetLYDarkQual(sceneId,selfId)
	if darkStar == nil or darkStar == -1 or darkStar >= 8 then
		x900015_NotifyTip( sceneId, selfId,"#{AQJJ_160127_118}")
		return
	end
	local nCostMoney = x900015_g_StarUpCost[darkStar + 1]
	local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	if (nHaveMoney < nCostMoney) then
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_121}");
		return 
	end
	local itemCount = x900015_g_StarUpCostItemCount[darkStar + 1]
	if LuaFnMtl_GetCostNum(sceneId, selfId,x900015_g_StarUpCostItem[1],x900015_g_StarUpCostItem[2]) < itemCount then
		x900015_NotifyTip(sceneId, selfId, "Nguyên li®u thiªu, không th¬ tiªp tøc tång c¤p sao!");
		return 
	end
	--ÎïÆ·ÏûºÄ²¿·Ö
	LuaFnCostMoneyWithPriority(sceneId, selfId, nCostMoney);
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,itemCount,x900015_g_StarUpCostItem[1],x900015_g_StarUpCostItem[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--Êý¾Ý´¦Àí²¿·Ö
	local nDarkData = GetMissionData(sceneId,selfId,336);
	darkStar = darkStar + 1
	nDarkData = mod(nDarkData,10000000)
	nDarkData = darkStar * 10000000 + nDarkData
	SetMissionData(sceneId,selfId,336,nDarkData);
	LuaFnRefreshItemInfo(sceneId,selfId,nPos);
	--¹«¸æ²¿·Ö
	x900015_NotifyTip(sceneId, selfId, "Kim Sí Linh Vû cüa bÕn tång lên "..tostring(darkStar).." sao!");
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
	if darkStar >= 5 then
		local nShow = format("#G#{_INFOUSR%s} #PTñ thu hoÕch #{_ITEMINFO20800045} sau khi, ti®n d¯c lòng nghiên cÑu #YKim Sí Linh Vû #Ptång sao phß½ng pháp, cu¯i cùng tÕi #GLÕc Dß½ng (208,346)#YVu Tình Vû #Pð¬, thành công ðem #GKim Sí Linh Vû #Ptång lên #G"..darkStar.." sao#P!",
				GetName(sceneId,selfId));
		AddGlobalCountNews(sceneId,nShow);
	end
end
--**********************************
--½ð³áôáÓðÁ¶¶¾
--**********************************
function x900015_LingyuLianDu(sceneId,selfId,nPos,nIndex)
	if nPos == nil or nIndex == nil or nIndex < 0 or nIndex >= 3 then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	nIndex = nIndex + 1
	local nItemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos)
	if nItemIndex ~= 10155008 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_99}" )	
		return
	end
	local addMaxHP,addPro,addHit,addProType = Lua_GetLYDarkCuiDuData(sceneId,selfId,i_index)
	if addMaxHP <= 0 or addPro <= 0 or addHit <= 0 or addProType < 0 or addProType > 3 then
		x900015_NotifyTip( sceneId, selfId,"#{AQJJ_160127_151}")
		return
	end
	local nAttr,nLevel = Lua_GetDarkLYCuiDuLevelUp(sceneId,selfId,nIndex)
	if nLevel >= 20 then
		x900015_NotifyTip( sceneId, selfId,"#{AQJJ_160127_103}")
		return
	end
	local needItemCount,needJz = Lua_GetLYDarkLianduCostDataInBag(sceneId,selfId,nIndex - 1)
	local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	if (nHaveMoney < needJz) then
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_105}");
		return 
	end
	local nNeedItemName = GetItemName(sceneId,x900015_g_LianDuMatrial[nIndex][1])
	if LuaFnMtl_GetCostNum(sceneId, selfId,x900015_g_LianDuMatrial[nIndex][1],x900015_g_LianDuMatrial[nIndex][2]) < needItemCount then
		x900015_NotifyTip(sceneId, selfId, "Thiªu "..nNeedItemName.." ho£c là "..nNeedItemName.." ðã khóa.");
		return 
	end
	--ÏûºÄ²¿·Ö
	LuaFnCostMoneyWithPriority(sceneId, selfId, needJz);
	--x900015_NotifyTip(sceneId, selfId, "nIndex "..needItemCount);
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,needItemCount,x900015_g_LianDuMatrial[nIndex][1],x900015_g_LianDuMatrial[nIndex][2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347))
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--Êý¾Ý´¦Àí²¿·Ö
	local nDarkData = GetMissionData(sceneId,selfId,336);
	local nDarkLevelData = {0,0,0};
	for i = 1,3 do
		nDarkLevelData[i] = mod(floor(nDarkData/(10 * (100^(i - 1)))),100);
	end
	nDarkLevelData[nIndex] = nDarkLevelData[nIndex] + 1;
	local nFinalData = 0;
	for i = 1,3 do
		nFinalData = nFinalData + nDarkLevelData[i] * (10 * (100^(i - 1)))
	end
	nFinalData = nFinalData + mod(nDarkData,10)
	local nStar = floor(nDarkData/10000000);
	nFinalData = nStar * 10000000 + nFinalData
	--x900015_NotifyTip(sceneId, selfId, "nFinalData "..nFinalData);
	SetMissionData(sceneId,selfId,336,nFinalData);
	--ÌáÊ¾²¿·Ö
	nAttr = Lua_GetDarkLYCuiDuLevelUp(sceneId,selfId,nIndex) - nAttr
	local nElementIndex = mod(nDarkData,10);
	local nAttrName = "";
	if nIndex == 1 then
		nAttrName = "#{equip_attr_maxhp}";
	elseif nIndex == 2 then
		nAttrName = x900015_g_LingYuProStr[nElementIndex];
	elseif nIndex == 3 then
		nAttrName = "#{equip_attr_hit}";
	end
	x900015_NotifyTip(sceneId, selfId, "Ðµc t¯ thuµc tính thång c¤p thành công "..nAttrName.." tång "..nAttr.." ði¬m!");
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
end
--**********************************
--»ñÈ¡°µÆ÷sao¼¶
--**********************************
function Lua_GetLYDarkQual(sceneId,selfId)
	return floor(GetMissionData(sceneId,selfId,336)/10000000);
end
--**********************************
--»ñÈ¡°µÆ÷´ã¶¾ÏûºÄ
--**********************************
function Lua_GetLYDarkLianduCostDataInBag(sceneId,selfId,nIndex)
	local needItemCount,needJz = 0,0
	local _,nLevel = Lua_GetDarkLYCuiDuLevelUp(sceneId,selfId,nIndex + 1);
	local nCostData = {2,4,4,4,6,6,6,8,8,8,10,10,10,13,13,13,16,16,18,20,0}
	if nCostData[nLevel] ~= nil then
		needItemCount = nCostData[nLevel]
		needJz = nCostData[nLevel]
	end
	return needItemCount,needJz
end
--**********************************
--»ñÈ¡°µÆ÷´ã¶¾Êý¾Ý
--**********************************
function Lua_GetLYDarkCuiDuData(sceneId,selfId,nPos)
	local addMaxHP,addPro,addHit,addProType = 0,0,0,0
	if mod(GetMissionData(sceneId,selfId,336),10) ~= 0 then
		local nDarkLYAttr = {0,0,0}
		for i = 1,3 do
			nDarkLYAttr[i] = Lua_GetDarkLYCuiDuLevelUp(sceneId,selfId,i)
		end
		addMaxHP = nDarkLYAttr[1]
		addPro = nDarkLYAttr[2]
		addHit = nDarkLYAttr[3]
		addProType = mod(GetMissionData(sceneId,selfId,336),10) - 1 --ÎÞÓïÁË
	end
	return addMaxHP,addPro,addHit,addProType
end
function Lua_GetDarkLYCuiDuLevelUp(sceneId,selfId,nType)
	local nDarkLYCuiDuLevel = {
		{478,11,95},
		{638,16,125},
		{903,21,180},
		{1168,26,235},
		{1538,31,310},
		{1908,36,385},
		{2333,41,470},
		{2758,46,555},
		{3288,56,665},
		{3818,66,775},
		{4398,76,895},
		{4978,86,1015},
		{5613,96,1145},
		{6248,106,1275},
		{6933,116,1415},
		{7618,126,1555},
		{8358,136,1705},
		{9098,146,1855},
		{9893,161,2015},
		{10688,176,2175},
	}
	if nType == nil or nType < 1 or nType > 3 then
		return -1;
	end
	local nRet = 0;
	local nLevel = 1;
	local nDarkData = GetMissionData(sceneId,selfId,336);
	nLevel = mod(floor(nDarkData/(10 * (100^(nType - 1)))),100);
	if nLevel == 0 then
		nLevel = 1
	end
	if nLevel ~= nil and nDarkLYCuiDuLevel[nLevel][nType] ~= nil then
		nRet = nDarkLYCuiDuLevel[nLevel][nType];
	end
	return nRet,nLevel;
end

--**********************************
--½ð³áôáÓð´ã¶¾
--**********************************
function x900015_LingyuCuiduConfim(sceneId,selfId,nPos,nIndex)
	if nIndex == nil or nIndex < 0 or nIndex > 3 or nPos == nil then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	local nElementIndex = nIndex + 1
	local nDarkItemData = GetMissionData(sceneId,selfId,EQUIP_ANQI_DATA_1)
	--ÊÇ·ñÏàÍ¬µÄÅÐ¶Ï·ÅÔÚ¿Í»§¶Ë
	if mod(nDarkItemData,10) == nElementIndex then
		x900015_NotifyTip( sceneId, selfId, "Hi®n tÕi Ám Khí ðã tôi ðµc ["..x900015_g_DarkJCLY_Element[nElementIndex].."] chi ðµc, không c¥n tôi ðµc lÕi!" )	
		return
	end
	local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	if (nHaveMoney < 1000000) then
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_80}");
		return 
	end
	LuaFnCostMoneyWithPriority(sceneId, selfId, 1000000);
	nDarkItemData = (floor(nDarkItemData/10) * 10) + nElementIndex
	SetMissionData(sceneId,selfId,EQUIP_ANQI_DATA_1,nDarkItemData);
	x900015_NotifyTip( sceneId, selfId, "Thành công ðem ["..x900015_g_DarkJCLY_Element[nElementIndex].."] tôi luy®n ðªn Kim Sí Linh Vû!");
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
end
--**********************************
--½ø½×½ð³áôáÓð
--**********************************
function x900015_Shenzhen2LingyuConfim(sceneId, selfId ,arg1,arg2)
	if not arg1 or not arg2 then 
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	if GetName(sceneId,arg2) ~= "Vu Tình Vû" then
		return
	end
    local nItemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, arg1)
	if nItemIndex ~= 10155002 then
		x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_17}" )	
		return
	end
	local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	if (nHaveMoney < 4000000) then
		x900015_NotifyTip(sceneId, selfId, "#{AQJJ_160127_18}");
		return 
	end
	if GetMissionFlag(sceneId,selfId,MF_EQUIP_DARKLY) == 1 then
		x900015_NotifyTip(sceneId, selfId, "Các hÕ ðã tiªn hành quá mµt l¥n Ám Khí tiªn c¤p, không th¬ tiªn hành lÕi!");
		return 
	end
	LuaFnCostMoneyWithPriority(sceneId, selfId, 4000000);
	SetMissionData(sceneId,selfId,EQUIP_ANQI_DATA_1,40101010); --ÕâÊÇ³õÊ¼Êý¾Ý
	SetMissionFlag(sceneId,selfId,MF_EQUIP_DARKLY,1);--ÕâÀï¼ÇµÃÏÞ¶¨£¬Ö»ÄÜ½ø½×Ò»´Î£¬²»È»¾ÍÍêµ°ÁË
	LuaFnEquipTransToNew(sceneId,selfId,arg1,10155008)
	x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_21}")
	x900015_NotifyTip( sceneId, selfId, "#{AQJJ_160127_22}")
	local str = ""
	str = format( "#PKim dñc thùy thiên tuy®t mây trôi, gió l¯c cØu vÕn phø thanh thiên.#{_INFOUSR%s}#P tÕi #GLÕc Dß½ng (208,346)#Y Vu Tình Vû #Pð¬ ðem #Gbång phách Th¥n Châm #Ptiªn c¤p là #GKim Sí Linh Vû #P, võ lâm tuy®t thª Ám Khí nhß v§y sinh ra!", GetName(sceneId,selfId))
	BroadMsgByChatPipe( sceneId, selfId, str, 4 )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
end
--**********************************
--¶ÍÔì±ùÆÇÉñÕë
--**********************************
function x900015_DZBPSZ(sceneId, selfId ,nPos,nMaterial)
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900015_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	local nAnqiItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
    local nMaterialID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nMaterial)	
    if  not nAnqiItemID or nAnqiItemID == nil or not nMaterialID or nMaterialID == nil then
        return
    end
    if nAnqiItemID ~= 10155003 and nAnqiItemID ~= 10155005 then
        x900015_NotifyTip( sceneId, selfId, "#{AQSJ_090709_23}" )
        return
    end
    if nMaterialID ~= 30008069 and nMaterialID ~= 30008070 then
        x900015_NotifyTip( sceneId, selfId, "#{AQSJ_090709_24}" )
        return
    end
    if LuaFnGetAvailableItemCount(sceneId, selfId, nMaterialID) < 1 then
        x900015_NotifyTip( sceneId, selfId, "#{AQSJ_090709_24}" )	
        return
    end
	local nNewBPSZID = 0
	if nAnqiItemID == 10155003 or nAnqiItemID == 10155005 then
		nNewBPSZID = 10155002
	end	
	if nNewBPSZID ==0 then 
		x900015_NotifyTip( sceneId, selfId, "Chßa biªt l²i" )
		return
	end
	local HumanMoney = LuaFnGetMoney( sceneId, selfId )
	local HumanMoneyJZ = GetMoneyJZ( sceneId, selfId );	
	if HumanMoney + HumanMoneyJZ < 500000  then
		x900015_NotifyTip( sceneId, selfId, "#{AQSJ_090709_11}" )
		return
	end
	if  LuaFnDelAvailableItem(sceneId,selfId,nMaterialID, 1) ~= 1 then
		x900015_NotifyTip( sceneId, selfId, "V§t ph¦m kh¤u tr× th¤t bÕi" )
		return
	end
    local nDelJZ, nDelMoney = LuaFnCostMoneyWithPriority(sceneId, selfId, 500000);
    LuaFnEquipTransToNew(sceneId,selfId,nPos,nNewBPSZID)
	x900015_NotifyTip( sceneId, selfId, "#{AQSJ_090709_12}" )
--    local str = format("#ccc33cc#{_INFOUSR%s}", GetName(sceneId,selfId)).."#{AQSJ_090709_20}"..GetItemName(sceneId,nMaterialID).."#{AQSJ_090709_21}"..GetItemName(sceneId,nNewBPSZID).."#{AQSJ_090709_22}"
--	BroadMsgByChatPipe( sceneId, selfId, str, 4 )
    LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
end

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900015_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end