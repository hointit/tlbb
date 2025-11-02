--½ðÀ¼Õó·¨
--2019-8-28 09:50:16 åÐÒ£×Ó
x900025_g_scriptId = 900025
x900025_g_MD_index = {235,236,299,300}
x900025_g_SkillIndex = {761,762,763,764}
x900025_g_ImpactIndex = {12907,12908,12909,12910} --³£×¤×´Ì¬
x900025_g_SkillName = {"Quy Nguyên Tr§n","Thiên Phúc Tr§n","Ð¸a Sát Tr§n","Phong Dß½ng Tr§n"}
x900025_g_JieBaiZF_AttrStr = {}
x900025_g_JieBaiZF_AttrStr[1] = {jifen=1500,attrtype = 1,attr = 100}
x900025_g_JieBaiZF_AttrStr[2] = {jifen=3000,attrtype = 2,attr = 35}
x900025_g_JieBaiZF_AttrStr[3] = {jifen=4500,attrtype = 3,attr = 95}
x900025_g_JieBaiZF_AttrStr[4] = {jifen=6000,attrtype = 4,attr = 500}
x900025_g_JieBaiZF_AttrStr[5] = {jifen=9000,attrtype = 1,attr = 200}
x900025_g_JieBaiZF_AttrStr[6] = {jifen=13500,attrtype = 2,attr = 70}
x900025_g_JieBaiZF_AttrStr[7] = {jifen=18000,attrtype = 3,attr = 190}
x900025_g_JieBaiZF_AttrStr[8] = {jifen=24000,attrtype = 4,attr = 1000}
x900025_g_JieBaiZF_AttrStr[9] = {jifen=30000,attrtype = 1,attr = 200}
x900025_g_JieBaiZF_AttrStr[10] = {jifen=37500,attrtype = 2,attr = 70}
x900025_g_JieBaiZF_AttrStr[11] = {jifen=45000,attrtype = 3,attr = 190}
x900025_g_JieBaiZF_AttrStr[12] = {jifen=54000,attrtype = 4,attr = 1000}
x900025_g_JieBaiZF_AttrStr[13] = {jifen=63000,attrtype = 1,attr = 400}
x900025_g_JieBaiZF_AttrStr[14] = {jifen=73500,attrtype = 2,attr = 140}
x900025_g_JieBaiZF_AttrStr[15] = {jifen=84000,attrtype = 3,attr = 380}
x900025_g_JieBaiZF_AttrStr[16] = {jifen=96000,attrtype = 4,attr = 2000}
x900025_g_JieBaiZF_AttrStr[17] = {jifen=108000,attrtype = 1,attr = 400}
x900025_g_JieBaiZF_AttrStr[18] = {jifen=121500,attrtype = 2,attr = 140}
x900025_g_JieBaiZF_AttrStr[19] = {jifen=135000,attrtype = 3,attr = 380}
x900025_g_JieBaiZF_AttrStr[20] = {jifen=150000,attrtype = 4,attr = 2000}
--**********************************
--»ñÈ¡Õó·¨¼Ó³ÉÊý¾Ý
--**********************************
function x900025_GetZhenFaAttr(sceneId,selfId)
	local nBloodAdd,nPhyAttrAdd,nMagicAttrAdd,nHitAdd,nMissAdd,nCurrentAttrAdd,nChuanCiAttrAdd,nChuanCiDefAdd = 0,0,0,0,0,0,0,0
	--Õó·¨Êý¾Ý»ñÈ¡
	local nZhenFaCurrentIndex = 0
	for i = x900025_g_ImpactIndex[1],x900025_g_ImpactIndex[4] do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then 
			nZhenFaCurrentIndex = i - x900025_g_ImpactIndex[1] + 1
			break
		end
	end
	
	--ÕâÀïÔÝÊ±Ä¬ÈÏÊôÐÔËæ»ú°É
	if nZhenFaCurrentIndex >= 1 and nZhenFaCurrentIndex <= 4 then
		
		local nZhenFaInfo = GetMissionData(sceneId,selfId,x900025_g_MD_index[nZhenFaCurrentIndex])
		local level, advance = Lua_DecoZhenFaInfo(nZhenFaInfo)
		local nBlood,nBloodMax,nChuanCiAttr,nChuanCiAttrMax,nChuanCiDef,nChuanCiDefMax,nHit,nHitMax,nCurrentAttr = Lua_GetZhenFaImpact(level)
		if nZhenFaCurrentIndex == 1 then
			--nBlood
			nBloodAdd = nBloodAdd + random(nBlood,nBloodMax)
			LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_XYJ_ZHENFA_IMPACT_1,nBloodAdd)
		elseif nZhenFaCurrentIndex == 2 then
			--nChuanCiAttr
			nChuanCiAttrAdd = nChuanCiAttrAdd + random(nChuanCiAttr,nChuanCiAttrMax)
			LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_XYJ_ZHENFA_IMPACT_1,nChuanCiAttrAdd)
		elseif nZhenFaCurrentIndex == 3 then
			--nChuanCiDef
			nChuanCiDefAdd = nChuanCiDefAdd + random(nChuanCiDef,nChuanCiDefMax)
			LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_XYJ_ZHENFA_IMPACT_1,nChuanCiDefAdd)
		elseif nZhenFaCurrentIndex == 4 then
			--nHit
			nHitAdd = nHitAdd + random(nHit,nHitMax)
			LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_XYJ_ZHENFA_IMPACT_1,nHitAdd)
			--nCurrentAttr
			nCurrentAttrAdd = nCurrentAttr
			LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_XYJ_ZHENFA_IMPACT_2,nCurrentAttrAdd)
		end
	end
	--Õó·¨ÐÞÎªÊý¾Ý»ñÈ¡
	local nZhenFaTotal = GetMissionData(sceneId,selfId,XYJ_ZHENFA_TOTAL_POINT)
	if nZhenFaTotal >= 1500 then
		local nAttrTab = {}
		nAttrTab[1] = 0 --ÃüÖÐ
		nAttrTab[2] = 0 --ÉÁ±Ü
		nAttrTab[3] = 0 --ÄÚÍâ¹¥»÷
		nAttrTab[4] = 0 --ÑªÉÏÏÞ
		for i = 1,20 do
			if nZhenFaTotal >= x900025_g_JieBaiZF_AttrStr[i].jifen then
				nAttrTab[x900025_g_JieBaiZF_AttrStr[i].attrtype] = nAttrTab[x900025_g_JieBaiZF_AttrStr[i].attrtype] + x900025_g_JieBaiZF_AttrStr[i].attr
			end
		end
		nHitAdd = nHitAdd + nAttrTab[1]
		nMissAdd = nMissAdd + nAttrTab[2]
		nPhyAttrAdd = nPhyAttrAdd + nAttrTab[3]
		nMagicAttrAdd = nMagicAttrAdd + nAttrTab[3]
		nBloodAdd = nBloodAdd + nAttrTab[4]
	end
	DispatchUICommand(sceneId,selfId,1000000106)
	return nBloodAdd,nPhyAttrAdd,nMagicAttrAdd,nHitAdd,nMissAdd,nCurrentAttrAdd,nChuanCiAttrAdd,nChuanCiDefAdd
end
--**********************************
--»ñÈ¡ði¬m tình nghîa
--LuaFnAddQingYiZhi
--**********************************
function x900025_AddQingYiZhi(sceneId,selfId,nValue)
	local nWeekQingYi = GetMissionDataEx(sceneId,selfId,MD_QINGYIZHI_WEEK)
	if nWeekQingYi > 1500 then
		x900025_Tips( sceneId, selfId,"Các hÕ ðã ðÕt ðßþc"..nValue.."ði¬m tình nghîa, các hÕ tu¥n này thu hoÕch tình nghîa giá tr¸ ðã ðÕt gi¾i hÕn!")
		return
	end
	local nNowQingYiZhi = GetMissionData(sceneId,selfId,XYJ_QINGYIZHI)
	if nNowQingYiZhi >= 99999999 then
		x900025_Tips( sceneId, selfId,"Các hÕ ðã ðÕt ðßþc"..nValue.."ði¬m tình nghîa, ði¬m tình nghîa cüa ngß½i ðã ðÕt gi¾i hÕn!")
		return
	end
	nNowQingYiZhi = nNowQingYiZhi + nValue
	SetMissionData(sceneId,selfId,XYJ_QINGYIZHI,nNowQingYiZhi)
	x900025_Tips( sceneId, selfId,"Các hÕ ðã ðÕt ðßþc"..nValue.."ði¬m tình nghîa.")
end
--**********************************
--¿Í»§¶ËÇëÇóË¢ÐÂÕó·¨ÐÅÏ¢
--**********************************
function x900025_AskRefreshZhenFaData(sceneId,selfId)
	if LuaFnIsSweared(sceneId,selfId) <= 0 then
		x900025_Tips( sceneId, selfId,"#{JBGXW_150526_29}")
		return
	end
	DispatchUICommand(sceneId,selfId, 1000000097)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_XYJ_WeekBrotherShip,0)
	DispatchUICommand(sceneId,selfId, 1000000100)
end
--**********************************
--Õó·¨¼¤»î
--**********************************
function x900025_OnImpactFadeOut( sceneId, selfId, nImpactID )
	if LuaFnIsSweared(sceneId,selfId) <= 0 then
		x900025_Tips( sceneId, selfId,"#{JBGXW_150526_29}")
		return
	end
	local nIndex = nImpactID - 12902;
	if nIndex < 1 or nIndex > 4 then
		return
	end
	for i = x900025_g_ImpactIndex[1],x900025_g_ImpactIndex[4] do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then 
			LuaFnCancelSpecificImpact(sceneId,selfId,i)
		end
	end
	--MPÏûºÄ
	SetMp(sceneId,selfId,GetMp(sceneId,selfId) - 500)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,x900025_g_ImpactIndex[nIndex],0)
	LuaFnRefreshHumanData(sceneId,selfId)--Ë¢ÐÂÊý¾Ý
--	x900025_Tips( sceneId, selfId,"Success")
end
function x900025_ClientAcceptMission(sceneId,selfId,nIndex)
	
end
--**********************************
--Õó·¨Éý¼¶
--**********************************
function x900025_QueryLevel(sceneId,selfId,nIndex)
	if LuaFnIsSweared(sceneId,selfId) <= 0 then
		x900025_Tips( sceneId, selfId,"#{JBGXW_150526_29}")
		return
	end
	nIndex = nIndex + 1
	if nIndex < 1 or nIndex > 4 then
		return
	end
	local nZhenFaInfo = GetMissionData(sceneId,selfId,x900025_g_MD_index[nIndex])
	local level, advance = Lua_DecoZhenFaInfo(nZhenFaInfo)
	if level == 100 then
		x900025_Tips( sceneId, selfId,"#{JBGXW_150526_26}")
		return
	end
	local nExp, nMoney, nqingyi = Lua_GetZhenFaDemand(level)
	local badvance = mod(tonumber(level),10)
	local nQingYiZhi = GetMissionData(sceneId,selfId,XYJ_QINGYIZHI)
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < nMoney then
		x900025_Tips( sceneId, selfId,"#{JBGXW_150526_25}")
		return
	end
	if badvance ~= 9 then
		if nQingYiZhi < nqingyi then
			x900025_Tips( sceneId, selfId,"#{JBGXW_150526_24}")
			return
		end
	end
	--ÐÂ¼¼ÄÜÐèÒªÑ§Ï°
	if level == 0 then
		if HaveSkill(sceneId,selfId,x900025_g_SkillIndex[nIndex]) ~= 1 then
			AddSkill(sceneId,selfId,x900025_g_SkillIndex[nIndex])
		end
	end
	--½×¼¶ºÍµÈ¼¶±ä¶¯
	level = level + 1
	advance = floor(level/10)
	local nFinalData = (advance * 1000) + level
	SetMissionData(sceneId,selfId,x900025_g_MD_index[nIndex],nFinalData)
	--ði¬m tình nghîa±ä¶¯
	nQingYiZhi = nQingYiZhi - nqingyi
	SetMissionData(sceneId,selfId,XYJ_QINGYIZHI,nQingYiZhi)
	--Õó·¨ÐÞÎªÌáÉý
	SetMissionData(sceneId,selfId,XYJ_ZHENFA_TOTAL_POINT,GetMissionData(sceneId,selfId,XYJ_ZHENFA_TOTAL_POINT) + nqingyi)
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,18,0)
	LuaFnCostMoneyWithPriority(sceneId, selfId,nMoney);
	x900025_Tips( sceneId, selfId,"#{JBGXW_150526_23}")
	LuaFnRefreshHumanData(sceneId,selfId)
	DispatchUICommand(sceneId,selfId,1000000100)
	DispatchUICommand(sceneId,selfId,1000000101)
end
--**********************************
--Õó·¨ÒÅÍü
--**********************************
function x900025_ForgetZF(sceneId,selfId,nIndex)
	if LuaFnIsSweared(sceneId,selfId) <= 0 then
		x900025_Tips( sceneId, selfId,"#{JBGXW_150526_29}")
		return
	end
	nIndex = nIndex + 1
	if nIndex < 1 or nIndex > 4 then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900025_Tips( sceneId, selfId, "#{JLZFYW_151123_2}" )	
		return
	end
	--ÏÈ¿´¿´ÓÐÃ»ÓÐÑ§Ï°
	if HaveSkill(sceneId,selfId,x900025_g_SkillIndex[nIndex]) ~= 1 then
		x900025_Tips( sceneId, selfId, "BÕn chßa h÷c"..x900025_g_SkillName[nIndex].."#H, không c¥n tiªn hành quên ði." )	
		return
	end
	--¼ÆËã¹é»¹ði¬m tình nghîa
	local nZhenFaInfo = GetMissionData(sceneId,selfId,x900025_g_MD_index[nIndex])
	local level, advance = Lua_DecoZhenFaInfo(nZhenFaInfo)
	local nTurnBackQingyi = 0
	for i = 0,level - 1 do
		local _,_,nqingyi = Lua_GetZhenFaDemand(i)
		nTurnBackQingyi = nTurnBackQingyi + nqingyi
	end
	--ÔùÓèði¬m tình nghîa
	SetMissionData(sceneId,selfId,XYJ_QINGYIZHI,GetMissionData(sceneId,selfId,XYJ_QINGYIZHI) + nTurnBackQingyi)
	--¿Û³ýÕó·¨ÐÞÎªÌáÉý
	SetMissionData(sceneId,selfId,XYJ_ZHENFA_TOTAL_POINT,GetMissionData(sceneId,selfId,XYJ_ZHENFA_TOTAL_POINT) - nTurnBackQingyi)
	x900025_Tips( sceneId, selfId,"Thành công quên ði"..x900025_g_SkillName[nIndex].."!")
	x900025_Tips( sceneId, selfId,"Trä lÕi"..nTurnBackQingyi.."ði¬m ði¬m tình nghîa")
	--¿´¿´ÓÐÃ»ÓÐÆôÓÃµ±Ç°µÄÕó·¨
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId,x900025_g_ImpactIndex[nIndex]) == 1 then 
		LuaFnCancelSpecificImpact(sceneId,selfId,x900025_g_ImpactIndex[nIndex])
	end
	--Ë¢ÐÂ×ÜÊôÐÔ
	LuaFnRefreshHumanData(sceneId,selfId)
	DispatchUICommand(sceneId,selfId,1000000100)
	DispatchUICommand(sceneId,selfId,1000000101)
end
--**********************************
--Õó·¨ÐÅÏ¢»ñÈ¡
--**********************************
function Lua_DecoZhenFaInfo(info)
	advance = floor(info/1000)
	level = mod(info,1000)
	return level, advance
end
--**********************************
--Õó·¨ÏûºÄ²é±í
--**********************************
function Lua_GetZhenFaDemand(nLevel)
	local nZhenFaDemand = {
	[0] = {40000,150},
	[1] = {40000,150},
	[2] = {40000,150},
	[3] = {40000,150},
	[4] = {40000,150},
	[5] = {40000,150},
	[6] = {40000,150},
	[7] = {40000,150},
	[8] = {40000,150},
	[9] = {100000,0},
	[10] = {60000,200},
	[11] = {60000,200},
	[12] = {60000,200},
	[13] = {60000,200},
	[14] = {60000,200},
	[15] = {60000,200},
	[16] = {60000,200},
	[17] = {60000,200},
	[18] = {60000,200},
	[19] = {200000,0},
	[20] = {80000,250},
	[21] = {80000,250},
	[22] = {80000,250},
	[23] = {80000,250},
	[24] = {80000,250},
	[25] = {80000,250},
	[26] = {80000,250},
	[27] = {80000,250},
	[28] = {80000,250},
	[29] = {300000,0},
	[30] = {100000,300},
	[31] = {100000,300},
	[32] = {100000,300},
	[33] = {100000,300},
	[34] = {100000,300},
	[35] = {100000,300},
	[36] = {100000,300},
	[37] = {100000,300},
	[38] = {100000,300},
	[39] = {400000,0},
	[40] = {120000,350},
	[41] = {120000,350},
	[42] = {120000,350},
	[43] = {120000,350},
	[44] = {120000,350},
	[45] = {120000,350},
	[46] = {120000,350},
	[47] = {120000,350},
	[48] = {120000,350},
	[49] = {500000,0},
	[50] = {140000,400},
	[51] = {140000,400},
	[52] = {140000,400},
	[53] = {140000,400},
	[54] = {140000,400},
	[55] = {140000,400},
	[56] = {140000,400},
	[57] = {140000,400},
	[58] = {140000,400},
	[59] = {600000,0},
	[60] = {180000,500},
	[61] = {180000,500},
	[62] = {180000,500},
	[63] = {180000,500},
	[64] = {180000,500},
	[65] = {180000,500},
	[66] = {180000,500},
	[67] = {180000,500},
	[68] = {180000,500},
	[69] = {700000,0},
	[70] = {220000,600},
	[71] = {220000,600},
	[72] = {220000,600},
	[73] = {220000,600},
	[74] = {220000,600},
	[75] = {220000,600},
	[76] = {220000,600},
	[77] = {220000,600},
	[78] = {220000,600},
	[79] = {800000,0},
	[80] = {260000,700},
	[81] = {260000,700},
	[82] = {260000,700},
	[83] = {260000,700},
	[84] = {260000,700},
	[85] = {260000,700},
	[86] = {260000,700},
	[87] = {260000,700},
	[88] = {260000,700},
	[89] = {900000,0},
	[90] = {300000,800},
	[91] = {300000,800},
	[92] = {300000,800},
	[93] = {300000,800},
	[94] = {300000,800},
	[95] = {300000,800},
	[96] = {300000,800},
	[97] = {300000,800},
	[98] = {300000,800},
	[99] = {1000000,0},
	}
	local nExp, nMoney, nqingyi = 0,0,0
	if nZhenFaDemand[nLevel] ~= nil then
		nMoney = nZhenFaDemand[nLevel][1]
		nqingyi = nZhenFaDemand[nLevel][2]
	end
	return nExp, nMoney, nqingyi
end
--**********************************
--Õó·¨Ð§¹û²é±í
--**********************************
function Lua_GetZhenFaImpact(nLevel)
	local nZhenFaImpactTab = {
	{348,522,8,12,12,18,125,188,3},
	{358,536,8,13,13,19,130,196,3},
	{368,550,9,14,14,21,135,204,3},
	{378,564,10,15,15,22,141,212,3},
	{388,578,10,16,16,24,146,220,3},
	{398,592,11,17,17,25,151,228,3},
	{408,606,12,18,18,27,157,236,3},
	{418,620,12,19,19,28,162,244,3},
	{428,634,13,20,20,30,167,252,3},
	{697,1037,20,30,30,45,209,314,4},
	{714,1062,20,31,31,46,215,323,4},
	{731,1087,21,32,32,48,221,332,4},
	{748,1112,22,33,33,49,227,341,4},
	{765,1137,22,34,34,51,233,350,4},
	{782,1162,23,35,35,52,239,359,4},
	{799,1187,24,36,36,54,245,368,4},
	{816,1212,24,37,37,55,251,377,4},
	{833,1237,25,38,38,57,257,386,4},
	{850,1262,26,39,39,58,263,395,4},
	{1259,1876,32,49,49,73,310,465,5},
	{1283,1912,32,50,50,75,316,475,5},
	{1307,1948,33,51,51,76,323,485,5},
	{1331,1984,34,52,52,78,330,495,5},
	{1355,2020,34,53,53,79,336,505,5},
	{1379,2056,35,54,54,81,343,515,5},
	{1403,2092,36,55,55,82,350,525,5},
	{1427,2128,36,56,56,84,356,535,5},
	{1451,2164,37,57,57,85,363,545,5},
	{1475,2200,38,58,58,87,370,555,5},
	{2034,3039,45,68,68,102,422,633,6},
	{2067,3088,45,69,69,103,429,644,6},
	{2100,3137,46,70,70,105,436,655,6},
	{2133,3186,47,71,71,106,444,666,6},
	{2166,3235,47,72,72,108,451,677,6},
	{2199,3284,48,73,73,109,458,688,6},
	{2232,3333,49,74,74,111,466,699,6},
	{2265,3382,49,75,75,112,473,710,6},
	{2298,3431,50,76,76,114,480,721,6},
	{2331,3480,51,77,77,115,488,732,6},
	{2997,4478,58,87,87,130,545,818,7},
	{3038,4540,58,88,88,132,553,830,7},
	{3079,4602,59,89,89,133,561,842,7},
	{3120,4664,60,90,90,135,569,854,7},
	{3161,4726,60,91,91,136,577,866,7},
	{3202,4788,61,92,92,138,585,878,7},
	{3243,4850,62,93,93,139,593,890,7},
	{3284,4912,62,94,94,141,601,902,7},
	{3325,4974,63,95,95,142,609,914,7},
	{3366,5036,64,96,96,144,617,926,7},
	{4166,6237,70,106,106,159,680,1020,8},
	{4218,6314,70,107,107,160,688,1033,8},
	{4270,6391,71,108,108,162,697,1046,8},
	{4322,6468,72,109,109,163,706,1059,8},
	{4374,6545,72,110,110,165,714,1072,8},
	{4426,6622,73,111,111,166,723,1085,8},
	{4478,6699,74,112,112,168,732,1098,8},
	{4530,6776,74,113,113,169,740,1111,8},
	{4582,6853,75,114,114,171,749,1124,8},
	{4634,6930,76,115,115,172,758,1137,8},
	{5566,8328,83,125,125,187,826,1239,9},
	{5628,8420,83,126,126,189,835,1253,9},
	{5690,8512,84,127,127,190,844,1267,9},
	{5752,8604,85,128,128,192,854,1281,9},
	{5814,8696,85,129,129,193,863,1295,9},
	{5876,8788,86,130,130,195,872,1309,9},
	{5938,8880,87,131,131,196,882,1323,9},
	{6000,8972,87,132,132,198,891,1337,9},
	{6062,9064,88,133,133,199,900,1351,9},
	{6124,9156,89,134,134,201,910,1365,9},
	{7166,10718,96,144,144,216,983,1475,10},
	{7238,10827,96,145,145,217,993,1490,10},
	{7310,10936,97,146,146,219,1003,1505,10},
	{7382,11045,98,147,147,220,1013,1520,10},
	{7454,11154,98,148,148,222,1023,1535,10},
	{7526,11263,99,149,149,223,1033,1550,10},
	{7598,11372,100,150,150,225,1043,1565,10},
	{7670,11481,100,151,151,226,1053,1580,10},
	{7742,11590,101,152,152,228,1063,1595,10},
	{7814,11699,102,153,153,229,1073,1610,10},
	{8984,13454,108,163,163,244,1152,1728,11},
	{9068,13580,108,164,164,246,1162,1744,11},
	{9152,13706,109,165,165,247,1173,1760,11},
	{9236,13832,110,166,166,249,1184,1776,11},
	{9320,13958,110,167,167,250,1194,1792,11},
	{9404,14084,111,168,168,252,1205,1808,11},
	{9488,14210,112,169,169,253,1216,1824,11},
	{9572,14336,112,170,170,255,1226,1840,11},
	{9656,14462,113,171,171,256,1237,1856,11},
	{9740,14588,114,172,172,258,1248,1872,11},
	{11029,16522,121,182,182,273,1332,1998,12},
	{11126,16667,121,183,183,274,1343,2015,12},
	{11223,16812,122,184,184,276,1354,2032,12},
	{11320,16957,123,185,185,277,1366,2049,12},
	{11417,17102,123,186,186,279,1377,2066,12},
	{11514,17247,124,187,187,280,1388,2083,12},
	{11611,17392,125,188,188,282,1400,2100,12},
	{11708,17537,125,189,189,283,1411,2117,12},
	{11805,17682,126,190,190,285,1422,2134,12},
	{11902,17827,127,191,191,286,1434,2151,12},
	{13359,20013,134,201,201,301,1523,2285,13},
	}
	local nBlood,nBloodMax,nChuanCiAttr,nChuanCiAttrMax,nChuanCiDef,nChuanCiDefMax,nHit,nHitMax,nCurrentAttr = 0,0,0,0,0,0,0,0,0
	if nZhenFaImpactTab[nLevel] ~= nil then
		nBlood = nZhenFaImpactTab[nLevel][1]
		nBloodMax = nZhenFaImpactTab[nLevel][2]
		nChuanCiAttr = nZhenFaImpactTab[nLevel][3]	
		nChuanCiAttrMax = nZhenFaImpactTab[nLevel][4] 
		nChuanCiDef = nZhenFaImpactTab[nLevel][5]	
		nChuanCiDefMax = nZhenFaImpactTab[nLevel][6] 
		nHit = nZhenFaImpactTab[nLevel][7] 
		nHitMax = nZhenFaImpactTab[nLevel][8] 
		nCurrentAttr = nZhenFaImpactTab[nLevel][9]
	end
	return nBlood,nBloodMax,nChuanCiAttr,nChuanCiAttrMax,nChuanCiDef,nChuanCiDefMax,nHit,nHitMax,nCurrentAttr
end
--**********************************
--Íæ¼ÒÆÁÄ»ÖÐ¼äÌáÊ¾
--**********************************
function x900025_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
--¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x900025_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end
