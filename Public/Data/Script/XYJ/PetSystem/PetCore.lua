--ÕäÊÞÏµÍ³
--build 2019-7-26 09:03:38 åÐÒ£×Ó
--MD_PET_TEMP_HID = 512 --µ±Ç°ÕäÊÞhid
--MD_PET_TEMP_LID = 513 --µ±Ç°ÕäÊÞlid
--LuaFnSetPetData(sceneId,selfId,hid,nid,index,value)º¯ÊýËµÃ÷
--index 0 »ù´¡Á¦Á¿
--index 1 »ù´¡ÁéÆø
--index 2 »ù´¡ÌåÁ¦
--index 3 »ù´¡¶¨Á¦
--index 4 »ù´¡Éí·¨
--index 5 DataIDÕäÊÞÍâ¹Û
--index 6 »ù´¡Á¦Á¿×ÊÖÊ
--index 7 »ù´¡ÁéÆø×ÊÖÊ
--index 8 »ù´¡ÌåÁ¦×ÊÖÊ
--index 9 »ù´¡¶¨Á¦×ÊÖÊ
--index 10 »ù´¡Éí·¨×ÊÖÊ
--index 11 ¸ù¹Ç
--index 12 Ç±ÄÜµã
--**********************************
x900009_g_ScriptId = 900009
x900009_g_UseUnit = {400,800,1400,1600}
x900009_g_HHD = {30502005,30502006} --ÕäÊÞ»Ã»¯µ¤
x900009_g_HYD = {30502007,30502008} --ÕäÊÞ»»ÑÕµ¤
x900009_g_m_money = { 10000 , 12000 , 14400 ,17280 , 20736,  24883 , 29860 , 35832 ,42998 , 51598}
--ÁéÊÞ¾«»ê
x900009_g_PetJingHun = {20310116,20310160,20310175}
--ÕäÊÞÁéÐÔ¼Ó³É /1000.0
x900009_g_LingXingAttr = {10,20,50,70,110,140,180,220,260,310}
-- ÁéÐÔµÈ¼¶¶ÔÓ¦Ôª±¦
x900009_g_YuanBaoCosts = {
	[0] = 29880,
	[1] = 29760,
	[2] = 29560,
	[3] = 29220,
	[4] = 28620,
	[5] = 27600,
	[6] = 26040,
	[7] = 23560,
	[8] = 19340,
	[9] = 12960,
}
--ÕäÊÞÑªÀû×Ó
x900009_g_XueLiZi = 38000418
x900009_g_XueLiZiMoney = 50000
--Ò»ÏÂÎªÕäÊÞ¸½Ìå¼¼ÄÜÊôÐÔÅä±í
--¼¼ÄÜID	Ó°ÏìÈËÎïÊôÐÔÀàÐÍ	¿¼ÂÇ×ÊÖÊÀàÐÍ	¼¼ÄÜÏµÊý	×ÊÖÊÏµÊý	×ÊÖÊÓ°ÏìÏµÊý	³É³¤ÂÊÓ°ÏìÏµÊý
x900009_g_PetCurrentSkill = {
	[1305] = {6,6,26,2,110,290},
	[1306] = {6,6,34,2,110,290},
	[1307] = {6,6,44,2,110,290},
	[1308] = {6,6,58,2,110,290},
	[1309] = {6,6,75,2,110,290},
	[1310] = {6,6,98,2,110,290},
	[1311] = {6,6,128,2,110,290},
	[1312] = {6,6,166,2,110,290},
	[1313] = {9,6,26,2,110,290},
	[1314] = {9,6,34,2,110,290},
	[1315] = {9,6,44,2,110,290},
	[1316] = {9,6,58,2,110,290},
	[1317] = {9,6,75,2,110,290},
	[1318] = {9,6,98,2,110,290},
	[1319] = {9,6,128,2,110,290},
	[1320] = {9,6,166,2,110,290},
	[1321] = {12,6,26,2,110,290},
	[1322] = {12,6,34,2,110,290},
	[1323] = {12,6,44,2,110,290},
	[1324] = {12,6,58,2,110,290},
	[1325] = {12,6,75,2,110,290},
	[1326] = {12,6,98,2,110,290},
	[1327] = {12,6,128,2,110,290},
	[1328] = {12,6,166,2,110,290},
	[1329] = {15,6,26,2,110,290},
	[1330] = {15,6,34,2,110,290},
	[1331] = {15,6,44,2,110,290},
	[1332] = {15,6,58,2,110,290},
	[1333] = {15,6,75,2,110,290},
	[1334] = {15,6,98,2,110,290},
	[1335] = {15,6,128,2,110,290},
	[1336] = {15,6,166,2,110,290},
	[1337] = {7,1,16,2,110,290},
	[1338] = {7,1,20,2,110,290},
	[1339] = {7,1,27,2,110,290},
	[1340] = {7,1,35,2,110,290},
	[1341] = {7,1,46,2,110,290},
	[1342] = {7,1,59,2,110,290},
	[1343] = {7,1,77,2,110,290},
	[1344] = {7,1,101,2,110,290},
	[1345] = {10,1,16,2,110,290},
	[1346] = {10,1,20,2,110,290},
	[1347] = {10,1,27,2,110,290},
	[1348] = {10,1,35,2,110,290},
	[1349] = {10,1,46,2,110,290},
	[1350] = {10,1,59,2,110,290},
	[1351] = {10,1,77,2,110,290},
	[1352] = {10,1,101,2,110,290},
	[1353] = {13,1,16,2,110,290},
	[1354] = {13,1,20,2,110,290},
	[1355] = {13,1,27,2,110,290},
	[1356] = {13,1,35,2,110,290},
	[1357] = {13,1,46,2,110,290},
	[1358] = {13,1,59,2,110,290},
	[1359] = {13,1,77,2,110,290},
	[1360] = {13,1,101,2,110,290},
	[1361] = {16,1,16,2,110,290},
	[1362] = {16,1,20,2,110,290},
	[1363] = {16,1,27,2,110,290},
	[1364] = {16,1,35,2,110,290},
	[1365] = {16,1,46,2,110,290},
	[1366] = {16,1,59,2,110,290},
	[1367] = {16,1,77,2,110,290},
	[1368] = {16,1,101,2,110,290},
	[1393] = {22,3,297,2,108,288},
	[1394] = {22,3,386,2,108,288},
	[1395] = {22,3,502,2,108,288},
	[1396] = {22,3,652,2,108,288},
	[1397] = {22,3,848,2,108,288},
	[1398] = {22,3,1102,2,108,288},
	[1399] = {22,3,1433,2,108,288},
	[1400] = {22,3,1864,2,108,288},
	[1401] = {29,3,297,2,108,288},
	[1402] = {29,3,386,2,108,288},
	[1403] = {29,3,502,2,108,288},
	[1404] = {29,3,652,2,108,288},
	[1405] = {29,3,848,2,108,288},
	[1406] = {29,3,1102,2,108,288},
	[1407] = {29,3,1433,2,108,288},
	[1408] = {29,3,1864,2,108,288},
	[1369] = {0,3,899,2,180,600},
	[1370] = {0,3,1169,2,180,600},
	[1371] = {0,3,1520,2,180,600},
	[1372] = {0,3,1976,2,180,600},
	[1373] = {0,3,2569,2,180,600},
	[1374] = {0,3,3340,2,180,600},
	[1375] = {0,3,4342,2,180,600},
	[1376] = {0,3,5645,2,180,600},
	[1377] = {35,5,1295,2,26,78},
	[1378] = {35,5,1684,2,26,78},
	[1379] = {35,5,2189,2,26,78},
	[1380] = {35,5,2846,2,26,78},
	[1381] = {35,5,3700,2,26,78},
	[1382] = {35,5,4810,2,26,78},
	[1383] = {35,5,6254,2,26,78},
	[1384] = {35,5,8130,2,26,78},
	[1385] = {36,5,246,2,86,26},
	[1386] = {36,5,320,2,86,26},
	[1387] = {36,5,417,2,86,26},
	[1388] = {36,5,542,2,86,26},
	[1389] = {36,5,704,2,86,26},
	[1390] = {36,5,916,2,86,26},
	[1391] = {36,5,1191,2,86,26},
	[1392] = {36,5,1548,2,86,26},

}
--ÕäÊÞÈÚºÏ¶ÈÏûºÄ
x900009_moneyCosts = {
	[0] = 100,
	[1] = 115,
	[2] = 132,
	[3] = 151,
	[4] = 173,
	[5] = 199,
	[6] = 228,
	[7] = 261,
	[8] = 300,
	[9] = 339,
}
-- ÈÚºÏ¶ÈÌáÉý¿ÉÄÜÐÔ
x900009_RHD_succOdds = {
	[0] = 900,
	[1] = 750,
	[2] = 600,
	[3] = 450,
	[4] = 300,
	[5] = 300,
	[6] = 300,
	[7] = 150,
	[8] = 100,
	[9] = 200,
}
-- ÈÚºÏ¶È¶ÔÓ¦Ôª±¦
x900009_RHD_YuanBaoCosts = {
	[0] = 29260,
	[1] = 29200,
	[2] = 29100,
	[3] = 28920,
	[4] = 28380,
	[5] = 28140,
	[6] = 26960,
	[7] = 17160,
	[8] = 16620,
	[9] = 300,
}
--**********************************
--ÕäÊÞÊý¾ÝÐÞÕý-
--ÁÙÊ±²¹¾È´ëÊ©
--**********************************
function x900009_FixPetData(sceneId,selfId)
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nPetIndex = -1
	local petGUID_H, petGUID_L = 0,0
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i);
		--»ù´¡ÊôÐÔÐÞÕý
		for j = 0,4 do
			local nCheck = LuaFnGetPet_AttrLevel1(sceneId,selfId,i,j);
			if nCheck > 500 then
				LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,j,500);
			end
		end
		--×ÊÖÊÐÞÕý
		local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,i);
		if nStrPer > 8000 then
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,6,8000)
		end
		local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,i);
		if nSprPer > 8000 then
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,7,8000)
		end
		local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,i);	
		if nConPer > 8000 then
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,8,8000)
		end
		local nIntPer = LuaFnGetPet_IntPerception(sceneId,selfId,i);
		if nIntPer > 8000 then
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,8000)
		end
		local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,i);
		if nDexPer > 8000 then
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,10,8000)
		end
	end
end
--**********************************
--ÕäÊÞÌáÉýÈÚºÏ¶È
--**********************************
function x900009_PetAddRHD_Quick(sceneId,selfId,hid,lid)
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_13}" )
		return
	end
	--¿´¿´ÊÇ²»ÊÇÔÚ¸½Ìå
	if x900009_IsInPossessionEx(sceneId,selfId,hid,lid) == 1 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_19}" )
		return
	end
	--ÅÐ¶ÏÎòÐÔ
	local nSayy = GetPetSavvy(sceneId,selfId,petGUID_H,petGUID_L)
	if nSayy ~= 10 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_15}" )
		return
	end
	--»ñÈ¡ÈÚºÏ¶ÈÊý¾Ý
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L);
	if nPetData[14] ~= 10 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_15}" )
		return
	end
	--¿´¿´ÊÇ²»ÊÇ·â¶¥ÁË
	if nPetData[13] > 9 then
		x900009_NotifyTip( sceneId, selfId,  "#{ZSKJT_130428_16}" )
        return
	end
	local nCostYuanBao = x900009_RHD_YuanBaoCosts[nPetData[13]]
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < nCostYuanBao then
		x900009_NotifyTip( sceneId, selfId,  "BÕn mang theo s¯ lßþng kim nguyên bäo thiªu, không th¬ Tång lên Trân Thú ðµ dung hþp" )
        return
	end
	LuaFnCostYuanBao(sceneId,selfId,nCostYuanBao);
	nPetData[13] = 10
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	--Êý¾Ýµ÷Õû²¿·Ö
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	x900009_NotifyTip( sceneId, selfId,  "#{ZSKJT_130428_20}")
end
function x900009_PetAddRHD(sceneId,selfId,hid,lid)
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_13}" )
		return
	end
	--¿´¿´ÊÇ²»ÊÇÔÚ¸½Ìå
	if x900009_IsInPossessionEx(sceneId,selfId,hid,lid) == 1 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_19}" )
		return
	end
	--»ñÈ¡ÈÚºÏ¶ÈÊý¾Ý
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L);
	if nPetData[13] > 9 then
		x900009_NotifyTip( sceneId, selfId,  "#{ZSKJT_130428_16}" )
        return
	end
	local nNeedMoney = x900009_moneyCosts[nPetData[13]]
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < nNeedMoney then
        x900009_NotifyTip( sceneId, selfId,  "#{ZSHT_100809_13}" )
        return
	end
	--²ÄÁÏ¡¢½ð±Ò¿Û³ý
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,30503182,30503189)
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId, nNeedMoney)
	--¼ÆËã³É¹¦Óë·ñ
	local nOdds = x900009_RHD_succOdds[nPetData[13]]
	local nRandID = random(1,1000);
	if nRandID <= nOdds then
		nPetData[13] = nPetData[13] + 1;
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		--Êý¾Ýµ÷Õû²¿·Ö
		x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
		x900009_NotifyTip( sceneId, selfId,  "Chúc m×ng bÕn, ðµ dung hþp Tång lên thành công, Trân Thú ðµ dung hþp hi®n tÕi cüa bÕn là"..nPetData[13] )
	else
		x900009_NotifyTip( sceneId, selfId,  "Ðµ dung hþp Tång lên th¤t bÕi, Trân Thú ðµ dung hþp hi®n tÕi cüa bÕn là"..nPetData[13] )
	end
	return
end
--**********************************
--»ñÈ¡ÕäÊÞ¸½ÌåÐ§¹ûÊý¾Ý
--**********************************
function x900009_GetCurrentEffectData(sceneId,selfId)
	local nAttrTable = {
		[0] = 0,  --ÑªÉÏÏÞ
		[6] = 0, --±ù¹¥»÷
		[7] = 0, --±ù¿¹
		[9] = 0, --»ð¹¥»÷
		[10] = 0, --»ð¿¹
		[12] = 0, --Ðþ¹¥»÷
		[13] = 0, --Ðþ¿¹
		[15] = 0, --¶¾¹¥»÷
		[16] = 0, --¶¾¿¹
		[22] = 0, --Íâ¹¦·ÀÓù
		[29] = 0, --ÄÚ¹¦·ÀÓù
		[35] = 0, --ÃüÖÐ
		[36] = 0, --ÉÁ±Ü
	}
	local nAttrTable_JueXing = {
		[0] = 0,  --ÑªÉÏÏÞ
		[6] = 0, --±ù¹¥»÷
		[7] = 0, --±ù¿¹
		[9] = 0, --»ð¹¥»÷
		[10] = 0, --»ð¿¹
		[12] = 0, --Ðþ¹¥»÷
		[13] = 0, --Ðþ¿¹
		[15] = 0, --¶¾¹¥»÷
		[16] = 0, --¶¾¿¹
		[22] = 0, --Íâ¹¦·ÀÓù
		[29] = 0, --ÄÚ¹¦·ÀÓù
		[35] = 0, --ÃüÖÐ
		[36] = 0, --ÉÁ±Ü
	}
	--ÈËÎïÊôÐÔ´¦Àí
	--¼¼ÄÜID	{Ó°ÏìÈËÎïÊôÐÔÀàÐÍ	¿¼ÂÇ×ÊÖÊÀàÐÍ	¼¼ÄÜÏµÊý	×ÊÖÊÏµÊý	×ÊÖÊÓ°ÏìÏµÊý	³É³¤ÂÊÓ°ÏìÏµÊý}
	--x900009_g_PetCurrentSkill
	local HetiPet = GetMissionData(sceneId, selfId, PET_HETI)
	if HetiPet == 0 then
		return nAttrTable[0],nAttrTable[6],nAttrTable[7],nAttrTable[9],nAttrTable[10],nAttrTable[12],nAttrTable[13],nAttrTable[15],nAttrTable[16],nAttrTable[22],nAttrTable[29],nAttrTable[35],nAttrTable[36]
	end
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nPetIndex = -1
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if HetiPet == petGUID_L then
			nPetIndex = i
			break;
		end
	end
	if nPetIndex == -1 then
		return nAttrTable[0],nAttrTable[6],nAttrTable[7],nAttrTable[9],nAttrTable[10],nAttrTable[12],nAttrTable[13],nAttrTable[15],nAttrTable[16],nAttrTable[22],nAttrTable[29],nAttrTable[35],nAttrTable[36]
	end
	for i = 1,12 do
		local nSkillID = LuaFnGetPet_Skill(sceneId,selfId,nPetIndex,i)
		if x900009_g_PetCurrentSkill[nSkillID] ~= nil then
			local nFinalAdd = 0
			local nOriginalEffect = x900009_g_PetCurrentSkill[nSkillID][3]
			local nPerceptionType = x900009_g_PetCurrentSkill[nSkillID][2]
			--ÕäÊÞµÈ¼¶
			local nLevel = LuaFnGetPet_Level(sceneId,selfId,nPetIndex)
			--ÕäÊÞ³É³¤ÂÊ "ÆÕÍ¨","ÓÅÐã","½Ü³ö","×¿Ô½","ÍêÃÀ"
			local t_growLevel = LuaFnGetPetGrowRateByGUID(sceneId, selfId, petGUID_H, petGUID_L);
			if t_growLevel < 1 then
				t_growLevel = 1
			end
			--×ÊÖÊÊôÐÔÈ¡µÃ
			local nPerceptionPer = 0
			if nPerceptionType == 1 then
				local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nPetIndex);
				nPerceptionPer = nStrPer
			elseif nPerceptionType == 3 then
				local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,nPetIndex);
				nPerceptionPer = nConPer
			elseif nPerceptionType == 5 then
				local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,nPetIndex);
				nPerceptionPer = nDexPer
			elseif nPerceptionType == 6 then
				local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nPetIndex);
				local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,nPetIndex);
				nPerceptionPer = max(nStrPer,nSprPer)
			end
			--ÕäÊÞ½ø½×Ó°Ïì
			local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L);
			local nJinJieGrade,nJinJieLevel,nCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
			--×îºó¼ÆËã
			local nGrowAdd = x900009_g_PetCurrentSkill[nSkillID][6] --³É³¤ÂÊÏµÊý
			local nPerceptionAdd = x900009_g_PetCurrentSkill[nSkillID][5] --³É³¤ÂÊÏµÊý
			nFinalAdd = nOriginalEffect + ((nGrowAdd * (t_growLevel - 1))/10) + (((nPerceptionPer/1000) * nPerceptionAdd)/10)
			nFinalAdd = floor(nFinalAdd)
			--ÒÔÏÂÊÇ¾õÐÑÊôÐÔÌØÐ´
			local nJueXinAdd = nFinalAdd * (((nJinJieGrade * 10) + nJinJieLevel)/100)
			nJueXinAdd = 2000
			nAttrTable_JueXing[x900009_g_PetCurrentSkill[nSkillID][1]] = nAttrTable_JueXing[x900009_g_PetCurrentSkill[nSkillID][1]] + nJueXinAdd
			nAttrTable[x900009_g_PetCurrentSkill[nSkillID][1]] = nAttrTable[x900009_g_PetCurrentSkill[nSkillID][1]] + nFinalAdd + nJueXinAdd
		end
	end
	--Í¨Öª¿Í»§¶ËBUFFÏÔÊ¾
	if nAttrTable[0] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,66,nAttrTable[0])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,66,0)
	end
	if nAttrTable[6] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,56,nAttrTable[6])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,56,0)
	end
	if nAttrTable[7] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,60,nAttrTable[7])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,60,0)
	end
	if nAttrTable[9] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,57,nAttrTable[9])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,57,0)
	end
	if nAttrTable[10] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,61,nAttrTable[10])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,61,0)
	end
	if nAttrTable[12] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,58,nAttrTable[12])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,58,0)
	end
	if nAttrTable[13] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,62,nAttrTable[13])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,62,0)
	end
	if nAttrTable[15] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,59,nAttrTable[15])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,59,0)
	end
	if nAttrTable[16] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,63,nAttrTable[16])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,63,0)
	end
	if nAttrTable[22] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,64,nAttrTable[22])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,64,0)
	end
	if nAttrTable[29] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,65,nAttrTable[29])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,65,0)
	end
	if nAttrTable[35] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,67,nAttrTable[35])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,67,0)
	end
	if nAttrTable[36] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,68,nAttrTable[36])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,68,0)
	end
	--ÏÂ±ßÊÇ½ø½×²¿·ÖµÄ
	if nAttrTable_JueXing[0] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,79,nAttrTable_JueXing[0])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,79,0)
	end
	if nAttrTable_JueXing[6] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,69,nAttrTable_JueXing[6])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,69,0)
	end
	if nAttrTable_JueXing[7] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,73,nAttrTable_JueXing[7])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,73,0)
	end
	if nAttrTable_JueXing[9] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,70,nAttrTable_JueXing[9])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,70,0)
	end
	if nAttrTable_JueXing[10] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,74,nAttrTable_JueXing[10])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,74,0)
	end
	if nAttrTable_JueXing[12] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,71,nAttrTable_JueXing[12])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,71,0)
	end
	if nAttrTable_JueXing[13] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,75,nAttrTable_JueXing[13])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,75,0)
	end
	if nAttrTable_JueXing[15] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,72,nAttrTable_JueXing[15])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,72,0)
	end
	if nAttrTable_JueXing[16] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,76,nAttrTable_JueXing[16])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,76,0)
	end
	if nAttrTable_JueXing[22] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,77,nAttrTable_JueXing[22])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,77,0)
	end
	if nAttrTable_JueXing[29] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,78,nAttrTable_JueXing[29])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,78,0)
	end
	if nAttrTable_JueXing[35] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,80,nAttrTable_JueXing[35])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,80,0)
	end
	if nAttrTable_JueXing[36] > 0 then
		LuaFnUpdateMissionDataToClient(sceneId,selfId,81,nAttrTable_JueXing[36])
	else
		LuaFnUpdateMissionDataToClient(sceneId,selfId,81,0)
	end
	return nAttrTable[0],nAttrTable[6],nAttrTable[7],nAttrTable[9],nAttrTable[10],nAttrTable[12],nAttrTable[13],nAttrTable[15],nAttrTable[16],nAttrTable[22],nAttrTable[29],nAttrTable[35],nAttrTable[36]
	--
end
--**********************************
--»ñÈ¡»ÃÁéÊý¾Ý±í
--2019-9-10 21:45:03 åÐÒ£×Ó
--**********************************
function x900009_GetHuanLingDataId(sceneId,selfId)
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nPetHuanLinDataId = {}
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L)
		LuaFnUpdateMissionDataToClient(sceneId,selfId,35 + i,nPetData[15])
	end
end
--**********************************
--ÕäÊÞ»ÃÁéÈ¡Ïû
--**********************************
function x900009_CancelPetHuanLing(sceneId,selfId,petGUID_H, petGUID_L)
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L)
	if nPetData[15] == 0 then
		local PetName = LuaFnGetPetNameByGUID( sceneId, selfId, petGUID_H, petGUID_L )
		x900009_NotifyTip( sceneId, selfId, PetName.."Chßa tiªn hành huy­n linh, không c¥n hüy bö." )
		return 0
	end
--	x900009_NotifyTip( sceneId, selfId,"nPetData[17]"..nPetData[17] )
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,5,nPetData[17]) --ÉèÖÃÕäÊÞÍâ¹Û
	nPetData[17] = 0 --±£´æ»ÃÁéÇ°µÄ¾ÉÍâ¹Û
	local nHLIndex = nPetData[15]
	nPetData[15] = 0 --»ÃÁé±àºÅ»¹Ô­
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	x900009_NotifyTip( sceneId, selfId,"#{ZSHP_180814_58}" )
	return 1,nHLIndex
end
--**********************************
--ÕäÊÞ»ÃÁéÆô¶¯
--**********************************
function x900009_PetHuanLing(sceneId,selfId,petGUID_H, petGUID_L,nModelID,nIndex)
	nIndex = nIndex + 1
	--¼ì²é»ÃÁéµÄ»ù´¡Íâ¹ÛÊÇ²»ÊÇºÍ»ÃÁéÒ»Ñù
	local petDataID = LuaFnGetPetDataIDByGUID(sceneId, selfId, petGUID_H, petGUID_L);
	if petDataID == nModelID then
		x900009_NotifyTip( sceneId, selfId, "#{ZSHP_180814_48}" )
		return 0
	end
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L)
	--ÏÈ¿´¿´ÏÖÔÚÊÇ²»ÊÇ»ÃÁéµÄ
	if nPetData[15] ~= 0 then
		x900009_NotifyTip( sceneId, selfId,"#{ZSHP_180814_131}" )
		return 0
	end
	if nPetData[15] == nIndex then
		local PetName = LuaFnGetPetNameByGUID( sceneId, selfId, petGUID_H, petGUID_L )
		x900009_NotifyTip( sceneId, selfId, PetName.."Ðã huy­n linh ngoÕi hình này, không c¥n huy­n linh lÕi." )
		return 0
	end
	nPetData[17] = petDataID --±£´æ»ÃÁéÇ°µÄ¾ÉÍâ¹Û
	nPetData[15] = nIndex	 --»ÃÁé±àºÅ±£´æ
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,5,nModelID) --ÉèÖÃÕäÊÞÍâ¹Û
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	x900009_NotifyTip( sceneId, selfId,"#{ZSHP_180814_52}" )
	return 1
end
--**********************************
--ÕäÊÞÑªÀû×ÓÊ¹ÓÃ
--**********************************
function x900009_PetUseXuelizi(sceneId,selfId,petGUID_H, petGUID_L,nIndex,nExp)
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L);
	if nPetData[7] == 1 then
		x900009_NotifyTip( sceneId, selfId, "#{JJKHD_120808_51}" )
		return
	end
	local nJinJieGrade,nJinJieLevel,nCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
	nPetData[6] = nPetData[6] + nExp;
	local nNewJinJieGrade,nNewJinJieLevel,nNewCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
	local isLevelUp = 0;
	if nNewJinJieLevel ~= nJinJieLevel then
		isLevelUp = 2
	end
	if nNewJinJieGrade ~= nJinJieGrade then
		isLevelUp = 1
	end
	nJinJieGradeE = nNewJinJieGrade
	nJinJieLevelE = nNewJinJieLevel
--		x900009_NotifyTip( sceneId, selfId, "isLevelUp "..isLevelUp)
	--Èç¹ûÉý¼¶ÁË£¬¾ÍÒª¸Ä¶¯ÊôÐÔÁË
	if isLevelUp ~= 0 then
		local nJinJieAttr = {1,1,2,2,3,3,4,4,5,5,6}
		local nStr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIndex,0);
		local nSpr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIndex,1);
		local nCon = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIndex,2);	
		local nInt = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIndex,3);
		local nDex = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIndex,4);
		local nJinJieAdd = nJinJieAttr[nNewJinJieGrade]/100
		local nFinalAddStr = random(ceil(nStr * nJinJieAdd),ceil(nStr * nJinJieAdd + 5))
		local nFinalAddSpr = random(ceil(nSpr * nJinJieAdd),ceil(nSpr * nJinJieAdd + 5))
		local nFinalAddCon = random(ceil(nCon * nJinJieAdd),ceil(nCon * nJinJieAdd + 5))
		local nFinalAddInt = random(ceil(nInt * nJinJieAdd),ceil(nInt * nJinJieAdd + 5))
		local nFinalAddDex = random(ceil(nDex * nJinJieAdd),ceil(nDex * nJinJieAdd + 5))
		nPetData[8] = nPetData[8] + nFinalAddStr;
		nPetData[9] = nPetData[9] + nFinalAddSpr;
		nPetData[10] = nPetData[10] + nFinalAddCon;
		nPetData[11] = nPetData[11] + nFinalAddInt;
		nPetData[12] = nPetData[12] + nFinalAddDex;
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,0,nStr + nFinalAddStr)
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,1,nSpr + nFinalAddSpr)
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,2,nCon + nFinalAddCon)
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,3,nInt + nFinalAddInt)
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,4,nDex + nFinalAddDex)
		--Ê¹ÓÃ¼ÇÂ¼
		nPetData[7] = 1
	end
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	local PetName = LuaFnGetPetNameByGUID( sceneId, selfId, petGUID_H, petGUID_L )
	local nMsg = format("#IThiªu hi®p #{_INFOUSR%s}#I là âu yªm Trân Thú %s sØ døng mµt viên %s, ðem Giác tïnh c¤p Tång lên ðªn #G%s b§c c¤p %s #I, ¦n n¤p tÕi Trân Thú linh h°n · ch² sâu trong vi­n c± huyªt mÕch nh¤t th¶i Giác tïnh, mµt tiªng rít gào, vang v÷ng phía chân tr¶i.",GetName(sceneId,selfId),PetName,GetItemName(sceneId,x900009_g_XueLiZi),nNewJinJieGrade,nNewJinJieLevel)
	AddGlobalCountNews( sceneId,nMsg)
end
--**********************************
--ÕäÊÞÑªÀû×ÓÁ¶ÖÆ
--**********************************
function x900009_PetXuelizi_Done(sceneId,selfId,hid, lid)
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	if lid == pgL then
		x900009_NotifyTip( sceneId, selfId, "#{JJKHD_120808_42}" )
		return
	end
	--¸½Ìå¼ì²é
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,lid);
	if nPetData[7] == 1 then
		x900009_NotifyTip( sceneId, selfId, "#{JJKHD_120808_44}" )
		return
	end
	local nJinJieGrade,nJinJieLevel,nCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
	if nJinJieGrade <= 0 and nJinJieLevel <= 0 then
		x900009_NotifyTip(sceneId,selfId,"#{JJKHD_120808_40}")
		return
	else
		if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
			x900009_NotifyTip(sceneId,selfId,"#{JJKHD_120808_47}")
			return
		end
		local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
		if nMoneySelf < x900009_g_XueLiZiMoney then
			x900009_NotifyTip( sceneId, selfId,  "#{JJKHD_120808_45}" )
			return
		end
		local nPos = TryRecieveItem(sceneId,selfId,x900009_g_XueLiZi,1)
		SetBagItemParam	(sceneId, selfId,nPos,4,2,nPetData[6])
		nPetData[6] = 0
		--ÕäÊÞÊôÐÔµ÷Õû
		local petGUID_H, petGUID_L = 0,0
		local nPetNum = LuaFnGetPetCount( sceneId, selfId )
		local nIsExist = -1;
		for i = 0,nPetNum -1 do
			petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
			if petGUID_H == hid and lid == petGUID_L then
				nIsExist = i;
				break;
			end
		end
		local nStr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,0);
		local nSpr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,1);
		local nCon = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,2);	
		local nInt = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,3);
		local nDex = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,4);
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,0,nStr - nPetData[8])
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,1,nSpr - nPetData[9])
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,2,nCon - nPetData[10])
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,3,nInt - nPetData[11])
		LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,4,nDex - nPetData[12])
		nPetData[8] = 0
		nPetData[9] = 0
		nPetData[10] = 0
		nPetData[11] = 0
		nPetData[12] = 0
		--Á¶ÖÆ¼ÇÂ¼
		nPetData[7] = 1
		--ÕäÊÞÊôÐÔµ÷Õû
		x900009_SetPetDataBase(sceneId,selfId,hid,lid,nPetData)
		LuaFnRefreshItemInfo( sceneId, selfId, nPos )
		x900009_NotifyTip( sceneId, selfId,  "#{JJKHD_120808_46}" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
end
--**********************************
--ÕäÊÞÑªÀû×ÓÁ¶ÖÆ¼ì²é
--**********************************
function x900009_PetXuelizi_Select(sceneId,selfId,hid, lid)
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,lid);
	local nJinJieGrade,nJinJieLevel,nCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
	BeginUICommand(sceneId);
		UICommand_AddInt(sceneId, nJinJieGrade);
		UICommand_AddInt(sceneId, nJinJieLevel);
	EndUICommand(sceneId);
	DispatchUICommand(sceneId, selfId, 889965);
end
--**********************************
--ÕäÊÞ¾õÐÑ
--**********************************
function x900009_OnPetAwake(sceneId,selfId,nLid_1,nLid_2,nLid_3,nLid_4,nLid_5,nMoney,nExp)
--	x900009_NotifyTip( sceneId, selfId, "nMoney "..nMoney.." nExp "..nExp )
	local nPetTempLidGroup = {nLid_1,nLid_2,nLid_3,nLid_4,nLid_5}
	local nPetidGroup = {}
	for i = 1,5 do
		if nPetTempLidGroup[i] ~= nil and nPetTempLidGroup[i] ~= -1 then
			tinsert(nPetidGroup,nPetTempLidGroup[i]);
		end
	end
	local nJinJieGradeE,nJinJieLevelE = 0,0
	for i = 1,getn(nPetidGroup) do
		local petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,nPetidGroup[i]);
		local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L);
		local nJinJieGrade,nJinJieLevel,nCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
		nPetData[6] = nPetData[6] + nExp;
		local nNewJinJieGrade,nNewJinJieLevel,nNewCurNeedExp = Lua_GetPetJinJieData(nPetData[6]);
		local isLevelUp = 0;
		if nNewJinJieLevel ~= nJinJieLevel then
			isLevelUp = 2
		end
		if nNewJinJieGrade ~= nJinJieGrade then
			isLevelUp = 1
		end
		nJinJieGradeE = nNewJinJieGrade
		nJinJieLevelE = nNewJinJieLevel
--		x900009_NotifyTip( sceneId, selfId, "isLevelUp "..isLevelUp)
		--Èç¹ûÉý¼¶ÁË£¬¾ÍÒª¸Ä¶¯ÊôÐÔÁË
		if isLevelUp ~= 0 then
			local nJinJieAttr = {1,1,2,2,3,3,4,4,5,5,6}
			local nStr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nPetidGroup[i],0);
			local nSpr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nPetidGroup[i],1);
			local nCon = LuaFnGetPet_AttrLevel1(sceneId,selfId,nPetidGroup[i],2);	
			local nInt = LuaFnGetPet_AttrLevel1(sceneId,selfId,nPetidGroup[i],3);
			local nDex = LuaFnGetPet_AttrLevel1(sceneId,selfId,nPetidGroup[i],4);
			local nJinJieAdd = nJinJieAttr[nNewJinJieGrade]/400
			local nFinalAddStr = random(floor(nStr * nJinJieAdd),floor(nStr * nJinJieAdd + 5))
			local nFinalAddSpr = random(floor(nSpr * nJinJieAdd),floor(nSpr * nJinJieAdd + 5))
			local nFinalAddCon = random(floor(nCon * nJinJieAdd),floor(nCon * nJinJieAdd + 5))
			local nFinalAddInt = random(floor(nInt * nJinJieAdd),floor(nInt * nJinJieAdd + 5))
			local nFinalAddDex = random(floor(nDex * nJinJieAdd),floor(nDex * nJinJieAdd + 5))
			nPetData[8] = nPetData[8] + nFinalAddStr;
			nPetData[9] = nPetData[9] + nFinalAddSpr;
			nPetData[10] = nPetData[10] + nFinalAddCon;
			nPetData[11] = nPetData[11] + nFinalAddInt;
			nPetData[12] = nPetData[12] + nFinalAddDex;
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,0,nStr + nFinalAddStr)
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,1,nSpr + nFinalAddSpr)
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,2,nCon + nFinalAddCon)
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,3,nInt + nFinalAddInt)
			LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,4,nDex + nFinalAddDex)
		end
		x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	end
	x900009_PetJinJieInit(sceneId,selfId)
	x900009_NotifyTip( sceneId, selfId,  "Trân Thú huyªt mÕch Giác tïnh thành công, tiªn hành huyªt mÕch Giác tïnh Trân Thú ðÕt ðßþc Giác tïnh kinh nghi®m"..nExp.."." )
	BeginUICommand(sceneId);
		UICommand_AddInt(sceneId, 3);
	EndUICommand(sceneId);
	DispatchUICommand(sceneId, selfId, 920160901);
	
	SetMissionFlag(sceneId,selfId,MF_JUEXINGPET_DAY,1);
	LuaFnCostMoneyWithPriority( sceneId, selfId, nMoney);
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	return nJinJieGradeE,nJinJieLevelE
end
--**********************************
--ÕäÊÞ¾õÐÑÊý¾Ý³õÊ¼»¯
--**********************************
function x900009_PetJinJieInit(sceneId,selfId)
	local nMDindex = {25,26,27,28,29,30,31,32,33,34}
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L)
		LuaFnUpdateMissionDataToClient(sceneId, selfId,nMDindex[i + 1],nPetData[6])
	end
end
--**********************************
--ÕäÊÞÑªÂö¾õÐÑ¾­Ñé
--**********************************
function Lua_GetPetJinJieData(nExp)
	local nHomePetExpt = {
		{0,0,24,24},
		{0,1,44,68},
		{0,2,56,124},
		{0,3,89,213},
		{0,4,104,317},
		{0,5,147,464},
		{0,6,147,611},
		{0,7,198,809},
		{0,8,260,1069},
		{0,9,415,1484},
		{1,0,510,1994},
		{1,1,617,2611},
		{1,2,738,3349},
		{1,3,872,4221},
		{1,4,1020,5241},
		{1,5,1183,6424},
		{1,6,1360,7784},
		{1,7,1553,9337},
		{1,8,1762,11099},
		{1,9,1987,13086},
		{2,0,2229,15315},
		{2,1,2489,17804},
		{2,2,2765,20569},
		{2,3,3060,23629},
		{2,4,3374,27003},
		{2,5,3705,30708},
		{2,6,4056,34764},
		{2,7,4427,39191},
		{2,8,4817,44008},
		{2,9,5228,49236},
		{3,0,5659,54895},
		{3,1,6111,61006},
		{3,2,6584,67590},
		{3,3,7079,74669},
		{3,4,7596,82265},
		{3,5,8134,90399},
		{3,6,8696,99095},
		{3,7,9280,108375},
		{3,8,9887,118262},
		{3,9,10518,128780},
		{4,0,11172,139952},
		{4,1,11851,151803},
		{4,2,12553,164356},
		{4,3,13280,177636},
		{4,4,14033,191669},
		{4,5,14810,206479},
		{4,6,15613,222092},
		{4,7,16441,238533},
		{4,8,17296,255829},
		{4,9,18176,274005},
		{5,0,19083,293088},
		{5,1,20017,313105},
		{5,2,20978,334083},
		{5,3,21967,356050},
		{5,4,22983,379033},
		{5,5,24026,403059},
		{5,6,25098,428157},
		{5,7,26198,454355},
		{5,8,27327,481682},
		{5,9,28484,510166},
		{6,0,29670,539836},
		{6,1,30886,570722},
		{6,2,32131,602853},
		{6,3,33407,636260},
		{6,4,34712,670972},
		{6,5,36047,707019},
		{6,6,37413,744432},
		{6,7,38809,783241},
		{6,8,40236,823477},
		{6,9,41695,865172},
		{7,0,43185,908357},
		{7,1,44706,953063},
		{7,2,46259,999322},
		{7,3,47845,1047167},
		{7,4,49462,1096629},
		{7,5,51113,1147742},
		{7,6,52795,1200537},
		{7,7,54511,1255048},
		{7,8,56260,1311308},
		{7,9,58042,1369350},
		{8,0,59858,1429208},
		{8,1,61707,1490915},
		{8,2,63590,1554505},
		{8,3,65508,1620013},
		{8,4,67460,1687473},
		{8,5,69446,1756919},
		{8,6,71467,1828386},
		{8,7,73524,1901910},
		{8,8,75615,1977525},
		{8,9,77742,2055267},
		{9,0,79904,2135171},
		{9,1,82102,2217273},
		{9,2,84336,2301609},
		{9,3,86607,2388216},
		{9,4,88913,2477129},
		{9,5,91256,2568385},
		{9,6,93636,2662021},
		{9,7,96053,2758074},
		{9,8,98507,2856581},
		{9,9,99999,2956580},
		{10,0,0,2956580},
	}
	--nExp
	local nGrade,nLevel,nNextExp = 0,0,0
	local nIndex = 0;
	if nExp == nil or nExp < 24 then
		return 0,0,24
	end
	if nExp >= 2956580 then
		return 10,0,0
	end
	for i = 1,getn(nHomePetExpt) do
		if nHomePetExpt[i][4] < nExp and nHomePetExpt[i + 1][4] >= nExp then
			nIndex = i + 1;
			break;
		end
	end
	if nIndex ~= 0 then
		nGrade = nHomePetExpt[nIndex][1]
		nLevel = nHomePetExpt[nIndex][2]
		nNextExp = nHomePetExpt[nIndex][3]
	end
	return nGrade,nLevel,nNextExp
end
--**********************************
--ÕäÊÞÁéÐÔ¿ì½ÝÌáÉý
--**********************************
function x900009_Pet_LXUP_Quick(sceneId,selfId,hid, lid)
	--Ê×ÏÈ¿´¿´ÊÇ²»ÊÇÒÑ¾­»Ã»¯ÁË
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,lid)
	if nPetData[14] < 0 then
		x900009_NotifyTip( sceneId, selfId, "#{RXZS_090804_13}" )
		return
	end
	--·â¶¥ÁË
	if nPetData[14] >= 10 then
		x900009_NotifyTip( sceneId, selfId, "#{RXZS_090804_14}" )
		return
	end
	local nNeedYuanbao = x900009_g_YuanBaoCosts[nPetData[14]]
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < nNeedYuanbao then
		x900009_NotifyTip( sceneId, selfId, "#{ZSKJT_130428_6}")
		return
	end
	LuaFnCostYuanBao(sceneId,selfId,nNeedYuanbao);
	--ÒýÇæµ÷Õû²¿·Ö
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = -1;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = i;
			break;
		end
	end
	local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nIsExist);
	local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,nIsExist);
	local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,nIsExist);	
	local nIntPer = LuaFnGetPet_IntPerception(sceneId,selfId,nIsExist);
	local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,nIsExist);	
	--×¢Òâ£¬ÕâÀï´æÔÚÎòÐÔÐÞÕý£¬ËùÒÔÕâÀïÒª¶ÔÎòÐÔÓ°Ïì½øÐÐÏû³ý
	local nSayy = GetPetSavvy(sceneId,selfId,petGUID_H,petGUID_L)
	local nSayyAdd = {10,15,21,30,80,110,145,235,300,393}
	--****************
	local nBaseStrPer = nStrPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseStrPer = floor(nBaseStrPer)
	--****************
	local nBaseSprPer = nSprPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseSprPer = floor(nBaseSprPer)
	--****************
	local nBaseConPer = nConPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseConPer = floor(nBaseConPer)
	--****************
	local nBaseIntPer = nIntPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseIntPer = floor(nBaseIntPer)
	--****************
	local nBaseDexPer = nDexPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseDexPer = floor(nBaseDexPer)
	--****************
	--ÁéÐÔ¼Ó³ÉºóµÄ¼ÆËã
	nPetData[14] = 10;
	local nLingXing = x900009_g_LingXingAttr[nPetData[14]]/1000
	nStrPer = floor(nStrPer * nLingXing)
	nSprPer = floor(nSprPer * nLingXing)
	nConPer = floor(nConPer * nLingXing)
	nIntPer = floor(nIntPer * nLingXing)
	nDexPer = floor(nDexPer * nLingXing)
	--´æ´¢»ù´¡ÁéÐÔÊý¾Ý
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,6,nBaseStrPer + nStrPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,7,nBaseSprPer + nSprPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,8,nBaseConPer + nConPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,nBaseIntPer + nIntPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,10,nBaseDexPer + nDexPer)
	x900009_NotifyTip( sceneId, selfId,  "#{ZSKJT_130428_11}" );
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	--Êý¾Ýµ÷Õû²¿·Ö
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	x900009_AskExtraPetData(sceneId,selfId,petGUID_H,petGUID_L)
--	if nPetData[14] >= 2 then
		--ÉÏÐ¡µçÊÓ
		local PetName = LuaFnGetPetTransferByGUID( sceneId, selfId, petGUID_H, petGUID_L )
		local nMsg = format("#{_INFOMSG%s}",PetName).."#{RC_14}#G"..GetItemName(sceneId,x900009_g_PetJingHun[1]).."#{RC_15}"..nPetData[14].."#{RC_16}"
		AddGlobalCountNews( sceneId,nMsg)
--	end
end
--**********************************
--ÕäÊÞÁéÐÔÌáÉý
--**********************************
function x900009_Pet_LXUP(sceneId,selfId,hid, lid)
	--Ê×ÏÈ¿´¿´ÊÇ²»ÊÇÒÑ¾­»Ã»¯ÁË
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,lid)
	if nPetData[14] < 0 then
		x900009_NotifyTip( sceneId, selfId, "#{RXZS_090804_13}" )
		return
	end
	--·â¶¥ÁË
	if nPetData[14] >= 10 then
		x900009_NotifyTip( sceneId, selfId, "#{RXZS_090804_14}" )
		return
	end
	local nNeedMoney = x900009_g_m_money[nPetData[14] + 1]
	if nNeedMoney == nil then
		nNeedMoney = x900009_g_m_money[10]
	end
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < nNeedMoney then
        x900009_NotifyTip( sceneId, selfId,  "#{WH_090729_18}" )
        return
	end
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900009_g_PetJingHun[1],x900009_g_PetJingHun[2],x900009_g_PetJingHun[3])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId, nNeedMoney);
	--¼¸ÂÊ¼ÆËã
	local nSuccessRate = {100,60,36,20,12,8,5,3,2,1}
	local nNowRate = nSuccessRate[nPetData[14] + 1]
	local nRand = random(1,100)
	if nRand > nNowRate then
		--Å¶»í
		x900009_NotifyTip( sceneId, selfId,  "#{RXZS_090804_17}" )
        return
	end
	--ÒýÇæµ÷Õû²¿·Ö
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = -1;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = i;
			break;
		end
	end
	local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nIsExist);
	local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,nIsExist);
	local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,nIsExist);	
	local nIntPer = LuaFnGetPet_IntPerception(sceneId,selfId,nIsExist);
	local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,nIsExist);	
	--×¢Òâ£¬ÕâÀï´æÔÚÎòÐÔÐÞÕý£¬ËùÒÔÕâÀïÒª¶ÔÎòÐÔÓ°Ïì½øÐÐÏû³ý
	local nSayy = GetPetSavvy(sceneId,selfId,petGUID_H,petGUID_L)
	local nSayyAdd = {10,15,21,30,80,110,145,235,300,393}
	--****************
	local nBaseStrPer = nStrPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseStrPer = floor(nBaseStrPer)
	--****************
	local nBaseSprPer = nSprPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseSprPer = floor(nBaseSprPer)
	--****************
	local nBaseConPer = nConPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseConPer = floor(nBaseConPer)
	--****************
	local nBaseIntPer = nIntPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseIntPer = floor(nBaseIntPer)
	--****************
	local nBaseDexPer = nDexPer / (1 + (nSayyAdd[nSayy]/1000))
	nBaseDexPer = floor(nBaseDexPer)
	--****************
	--ÁéÐÔ¼Ó³ÉºóµÄ¼ÆËã
	nPetData[14] = nPetData[14] + 1
	local nLingXing = x900009_g_LingXingAttr[nPetData[14]]/1000
	nStrPer = floor(nStrPer * nLingXing)
	nSprPer = floor(nSprPer * nLingXing)
	nConPer = floor(nConPer * nLingXing)
	nIntPer = floor(nIntPer * nLingXing)
	nDexPer = floor(nDexPer * nLingXing)
	--´æ´¢»ù´¡ÁéÐÔÊý¾Ý
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,6,nBaseStrPer + nStrPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,7,nBaseSprPer + nSprPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,8,nBaseConPer + nConPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,nBaseIntPer + nIntPer)
	LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,10,nBaseDexPer + nDexPer)
	x900009_NotifyTip( sceneId, selfId,  "#{RXZS_090804_18}"..nPetData[14].."#{RXZS_090804_19}" );
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	--Êý¾Ýµ÷Õû²¿·Ö
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,petGUID_L,nPetData)
	x900009_AskExtraPetData(sceneId,selfId,petGUID_H,petGUID_L)
--	if nPetData[14] >= 2 then
		--ÉÏÐ¡µçÊÓ
		local PetName = LuaFnGetPetTransferByGUID( sceneId, selfId, petGUID_H, petGUID_L )
		local nMsg = format("#{_INFOMSG%s}",PetName).."#{RC_14}#G"..GetItemName(sceneId,x900009_g_PetJingHun[1]).."#{RC_15}"..nPetData[14].."#{RC_16}"
		AddGlobalCountNews( sceneId,nMsg)
--	end
end
--**********************************
--¼ì²éÊÇ·ñÎª¸½Ìå×´Ì¬
--**********************************
function x900009_IsInPossession(sceneId,selfId)
	--1 Îª¸½Ìå
	local HetiPet = GetMissionData(sceneId, selfId, PET_HETI)
	if HetiPet ~= 0 then
		return 1
	end
	return 0
end
function x900009_IsInPossessionEx(sceneId,selfId,hid,nid)
	--1 Îª¸½Ìå
	local HetiPet = GetMissionData(sceneId, selfId, PET_HETI)
	if HetiPet == nid then
		return 1
	end
	return 0
end
--**********************************
--Ë¢ÐÂÊý¾Ý»ØÖ´
--**********************************
function x900009_PET_REFRESH(sceneId,selfId)
	DispatchUICommand(sceneId,selfId,201810283)
end
--**********************************
--¿Í»§¶ËÇëÇóË¢ÐÂÊý¾Ý
--**********************************
function x900009_AskExtraPetData(sceneId,selfId,hid,nid)
--	x900009_NotifyTip( sceneId, selfId, "x900009_AskExtraPetData hid "..hid.." nid "..nid)
--	local ObjId = LuaFnGetPetObjIdByGUID( sceneId, selfId, hid, nid )
--	local nPetType = LuaFnGetPetTypeByGUID(sceneId,selfId,hid, nid);
--	x900009_NotifyTip( sceneId, selfId, "ret "..nPetType)
--	x900009_NotifyTip( sceneId, selfId, "ret "..LuaFnGetPet_AttrLevel1(sceneId,selfId,1,1))
	
	local petGUID_H, petGUID_L = 0,0--LuaFnGetPetGUID(sceneId,selfId,0)
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and nid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		x900009_NotifyTip( sceneId, selfId, "Trân Thú dæ li®u d¸ thß¶ng, không th¬ tiªn hành thêm thao tác!" )
		SetMissionData(sceneId,selfId,MD_PET_TEMP_HID,0);
		SetMissionData(sceneId,selfId,MD_PET_TEMP_LID,0);
		return
	end
	SetMissionData(sceneId,selfId,MD_PET_TEMP_HID,hid);
	SetMissionData(sceneId,selfId,MD_PET_TEMP_LID,nid);
	--ÕäÊÞÊý¾ÝË¢ÐÂ
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,nid)	--»ñÈ¡ÕäÊÞÊý¾Ý
	local nPetAdptMD_1 = {5,7,9,11,13}
	local nPetAdptMD_2 = {6,8,10,12,14}
	for i = 1,5 do
		LuaFnUpdateMissionDataToClient(sceneId, selfId, i - 1, nPetData[i][1]) --¸üÐÂMissionDataµ½¿Í»§¶Ë
		LuaFnUpdateMissionDataToClient(sceneId, selfId, nPetAdptMD_1[i], nPetData[i][2])
		LuaFnUpdateMissionDataToClient(sceneId, selfId, nPetAdptMD_2[i], nPetData[i][3])
	end
--	ÕäÊÞ½ø½×¾­Ñé
--	ÕäÊÞÊÇ·ñÁ¶ÖÆ¹ýÑªÀû×Ó»òÊ¹ÓÃ¹ý
--	ÕäÊÞ½ø½×Á¦Á¿
--	ÕäÊÞ½ø½×ÁéÆø
--	ÕäÊÞ½ø½×Éí·¨
--	ÕäÊÞ½ø½×ÌåÁ¦
--	ÕäÊÞ½ø½×¶¨Á¦
--	ÕäÊÞÈÚºÏ¶È
--	ÕäÊÞÁéÐÔ -1Î´»Ã»¯ 0+ »Ã»¯
--	ÕäÊÞ»ÃÁéindex
--	Ô­ÓÐÍâ¹ÛÊý¾Ý
	local nMDData = {15,16,17,18,19,20,21,22,23,24}
	--»Ã»¯Íâ¹ÛÐÞÕý
	if nPetData[14] < 0 then
		nPetData[14] = 999
	end
	for i = 1,10 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,nMDData[i],nPetData[i + 5])
	end
	x900009_PET_REFRESH(sceneId,selfId)
end

--**********************************
--ÇëÇóË¢ÐÂ³èÎï
--**********************************
function x900009_AskRefreshPet(sceneId,selfId)
	--°ÙÊÞ¾«Í¨¼ì²é
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	local ObjId = 0
	if pgH ~= nil or pgL ~= nil then
	    ObjId = LuaFnGetPetObjIdByGUID( sceneId, selfId, pgH, pgL )
	end
	if x900009_IsInPossessionEx(sceneId,selfId,pgH,pgL) == 1 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_06}" )
		RecallPet(sceneId,selfId)
	end
	if ObjId ~= 0 then
		local nPetLevel = GetLevel(sceneId,ObjId)
		local nPetMAXLevel = GetLevel(sceneId,selfId) + 10
		if GetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG) ~= 0 then --°ÙÊÞ¾«Í¨¿ªÆô
			nPetMAXLevel = nPetMAXLevel + 20
		end
		if nPetLevel > nPetMAXLevel then
			x900009_NotifyTip( sceneId, selfId, "#{GMActionSystem_Item_Info_Level_Not_Enough}" )
			RecallPet(sceneId,selfId)
		end
	end
end
--**********************************
--ÕäÊÞÍâ¹Û¸ü»»Ö´ÐÐ
--**********************************
function x900009_PetChangeModel(sceneId,selfId,pgH, pgL,nModelIndex,needMoney)
	local nFinalData = 0;
	--Ê×ÏÈ¿´¿´ÊÇ²»ÊÇÒÑ¾­»Ã»¯ÁË
	local petDataID = LuaFnGetPetDataIDByGUID(sceneId, selfId, pgH, pgL);
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,pgH,pgL)
	if nPetData[14] < 0 then
		x900009_NotifyTip( sceneId, selfId, "#{RXZSBC_101028_10}" )
		return
	end
	--»ÃÁé¼ì²é
	if nPetData[15] ~= 0 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSHP_180814_51}" )
		return
	end
	local nID_1,nID_2 = CallScriptFunction(800124,"Lua_GetHuanHuaData",sceneId,selfId,nPetData[16])
	local nVisualID = 0;
	if nModelIndex == 0 then
		--ÕâÖÖÊÇ¸ü»»ÎªÔ­Íâ¹Û
		nVisualID = nPetData[16]
	elseif nModelIndex == 1 then
		nVisualID = nID_1
	elseif nModelIndex == 2 then
		nVisualID = nID_2
	end
	if nVisualID == nil or nVisualID == 0 or nVisualID == -1 then
		--Ñ¡ÔñµÄÍâ¹Û²»´æÔÚ£¬»ò¿ÕµÄ
		x900009_NotifyTip( sceneId, selfId, "#{RXZSBC_101028_12}" )
		return
	end
	if petDataID == nVisualID then
		--Ñ¡ÔñµÄÍâ¹ÛÊÇµ±Ç°µÄ
		x900009_NotifyTip( sceneId, selfId, "#{RXZSBC_101028_13}" )
		return
	end
--	x900009_NotifyTip( sceneId, selfId, "nVisualID "..nVisualID )
	LuaFnSetPetData(sceneId,selfId,pgH,pgL,5,nVisualID)
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900009_g_HYD[1],x900009_g_HYD[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId, needMoney);
	--ÉÏÐ¡µçÊÓ
	local PetName = LuaFnGetPetNameByGUID( sceneId, selfId, pgH, pgL )
	local nMsg = format("#{_INFOUSR%s}#HTÕi #G%s#H ð¬, sØ døng  %s#H sau ðó,#ccc33cc%s#H nhanh chóng biªn hóa, thay ð±i di®n mÕo m¾i",GetName(sceneId,selfId),"#{RXZSBC_101028_24}",GetItemName(sceneId,x900009_g_HYD[1]),PetName)
	AddGlobalCountNews( sceneId,nMsg)
end
--**********************************
--ÕäÊÞ»Ã»¯Ö´ÐÐ
--**********************************
function x900009_PetHH(sceneId,selfId,pgH, pgL,nNewModel,needMoney)
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,pgH,pgL)
	--Ê×ÏÈ¿´¿´ÊÇ²»ÊÇÒÑ¾­»Ã»¯ÁË
	if nPetData[14] > -1 then
		x900009_NotifyTip( sceneId, selfId, "#{RXZS_090804_3}" )
		return
	end
	--»ÃÁé¼ì²é
	if nPetData[15] ~= 0 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSHP_180814_51}" )
		return
	end
	--¿ªÊ¼ÕýÊ½»Ã»¯
	local petDataID = LuaFnGetPetDataIDByGUID(sceneId, selfId, pgH, pgL);
	nPetData[14] = 0;
	if nPetData[16] == 0 then
		nPetData[16] = petDataID
	else
		--»Ã»¯ÕäÊÞ±£ÁôÔ­Íâ¹Û
		if nPetData[16] ~= nNewModel and nNewModel == petDataID then
			
		end
	end
	x900009_SetPetDataBase(sceneId,selfId,pgH,pgL,nPetData)
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900009_g_HHD[1],x900009_g_HHD[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId, needMoney)
	x900009_NotifyTip( sceneId, selfId, "#{RXZS_090804_8}" )
	local isChageID = 0;
	if nNewModel ~= petDataID then
		LuaFnSetPetData(sceneId,selfId,pgH,pgL,5,nNewModel)
		isChageID = 1
	end
	--ÉÏÐ¡µçÊÓ
	local PetName = LuaFnGetPetTransferByGUID( sceneId, selfId, pgH, pgL )
	local nMsg = format("#{_INFOUSR%s}",GetName(sceneId,selfId)).."#{RC_5}#G"..GetItemName(sceneId,x900009_g_HHD[1]).."#{RC_6}"..format("#{_INFOMSG%s}",PetName).."#{RC_8}"
	AddGlobalCountNews( sceneId,nMsg)
end
--**********************************
--×°±¸´©´÷
--**********************************
function x900009_PetEquipOn(sceneId,selfId,nPos,nPoint)

	------nPos ±³°üÎ»ÖÃ£¨0-29£©  nPoint ×°±¸µãÎ»ÖÃ£¨0-4£©
	--x900009_NotifyTip(sceneId, selfId, "nPos "..nPos.." nPoint "..nPoint) 
	if nPos == nil or nPoint == nil then --Èç¹ûÓÐÒ»¸öÖµÎª¿ÕÔòÖÐÖ¹
		return
	end
	nPoint = nPoint + 1; --×° ±¸ µã Öµ ¼Ó 1
	local hid = GetMissionData(sceneId,selfId,MD_PET_TEMP_HID); 	--µ±Ç°ÕäÊÞhid
	local nid = GetMissionData(sceneId,selfId,MD_PET_TEMP_LID); 	--µ±Ç°ÕäÊÞlid ÓÃÓÚtxtÎÄ¼þ´¢´æµÄID
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,nid) --¶ÁÈ¡ÕäÊÞÊý¾Ý
	
	--ÏÈ»ñÈ¡ÐÂ×°±¸µÄÐÅÏ¢
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )  --È¡µ±Ç°Î»ÖÃµÄÎïÆ·¡¾×°±¸ID¡¿
	local _,nEquipData = LuaFnGetItemCreator(sceneId, selfId, nPos)				--¸ù¾Ý×°±¸IDÀ´»ñÈ¡ÎïÆ·´´½¨ÕßÐÅÏ¢£¬¸ñÊ½Îª&PET(%w%w)(%w%w)
	--x900009_NotifyTip(sceneId, selfId, "nEquipIndex(×°±¸ID): "..nEquipIndex)  ----¡¾¡¾µ÷ÊÔÊä³ö×°±¸ID¡¿¡¿
	
	--°Ñ¾É×°±¸¿Û³ýµô
	LuaFnEraseItem(sceneId,selfId,nPos) --É¾³ýµ±Ç°Íæ¼Ò±³°üÕäÊÞ×°±¸ÄÇÒ»¸ñµÄµÀ¾ß
	
	if nPetData[nPoint][1] ~= 0 then
		local nNewPos = TryRecieveItem(sceneId,selfId,nPetData[nPoint][1] + 10000,1)--°Ñ³èÎïÉíÉÏµÄ×°±¸·Åµ½±³°üÀïÃæ
		if nPetData[nPoint][2] > 0 then
			--ÓÐ×ÊÖÊ
			local nAdpt_1 = nPetData[nPoint][2] --µÚ1¸ö×ÊÖÊ
			local nAdpt_2 = nPetData[nPoint][3]	--µÚ2¸ö×ÊÖÊ
			--x900009_NotifyTip(sceneId, selfId, "nAdpt_1:"..nAdpt_1.."nAdpt_2:"..nAdpt_2)  		----¡¾¡¾µ÷ÊÔÊä³ö.nPetDataÎªÀÏ×°±¸µÄID¡¿¡¿
			local nAdptData = "&PET"
			if nAdpt_1 < 10 then
				nAdpt_1 = "0"..nAdpt_1 --Ê×Î»¼Ó0
			end
			if nAdpt_2 < 10 then
				nAdpt_2 = "0"..nAdpt_2 --Ê×Î»¼Ó0
			end
			nAdptData = nAdptData..nAdpt_1..nAdpt_2						--Êý¾ÝÕûºÏºÏ²¢£¬·½±ã´¢´æ
			--x900009_NotifyTip(sceneId, selfId, "nAdptDataºÏ²¢:"..nAdptData)  		----¡¾¡¾µ÷ÊÔÊä³ö.nPetDataÎªÀÏ×°±¸µÄID¡¿¡¿
			LuaFnSetItemCreator( sceneId, selfId, nNewPos,nAdptData) 	--¸øÌæ»»µ½±³°üµÄÀÏ×°±¸£¬ÖØÐÂ¸³ÖµÉÏ×ÊÖÊÊôÐÔ
		end
		
		else
			-- ----------------------------------------²âÊÔ ´©ÉÏ-----------------------------

			-- --ÓùÊÞ¼Ó³É
			-- local i = 0
			-- local v = { } 		--ÕäÊÞÊôÐÔ°Ù·Ö±È
			-- v[0] = 0
			-- v[1] = 0
			-- v[2] = 0
			-- v[3] = 0
			-- v[4] = 0
			-- v[5] = 0
			-- v[6] = 0
			-- v[7] = 0
			-- v[8] = 0
			-- v[9] = 0
			-- v[10] = 0
			-- v[11] = 0
			-- v[12] = 0
			-- v[13] = 0
			-- v[14] = 0
			-- v[15] = 0
			-- v[16] = 0
			-- v[17] = 0
			-- v[18] = 0
			-- v[19] = 0
			-- v[20] = 0
			-- v[21] = 0
			-- v[22] = 0
			-- v[23] = 0
			-- v[24] = 0
			-- v[25] = 0
			-- v[26] = 0
			-- v[27] = 0
			-- v[28] = 0-- µÚÒ»±¾
			-- v[29] = 0
			-- v[	30	] = 0
			-- v[	31	] = 0
			-- v[	32	] = 0
			-- v[	33	] = 0
			-- v[	34	] = 0
			-- v[	35	] = 0
			-- v[	36	] = 0
			-- v[	37	] = 0
			-- v[	38	] = 0
			-- v[	39	] = 0
			-- v[	40	] = 0
			-- v[	41	] = 0
			-- v[	42	] = 0
			-- v[	43	] = 0
			-- v[	44	] = 0
			-- v[	45	] = 0
			-- v[	46	] = 0
			-- v[	47	] = 0
			-- v[	48	] = 0
			-- v[	49	] = 0
			-- v[	50	] = 0
			-- v[	51	] = 0
			-- v[	52	] = 0
			-- v[	53	] = 0
			-- v[	54	] = 0
			-- v[	55	] = 0
			-- v[	56	] = 0
			-- v[	57	] = 0-- µÚ2±¾
			-- v[	58	] = 0
			-- v[	59	] = 0
			-- v[	60	] = 0
			-- v[	61	] = 0
			-- v[	62	] = 0
			-- v[	63	] = 0
			-- v[	64	] = 0
			-- v[	65	] = 0
			-- v[	66	] = 0
			-- v[	67	] = 0
			-- v[	68	] = 0
			-- v[	69	] = 0
			-- v[	70	] = 0
			-- v[	71	] = 0
			-- v[	72	] = 0
			-- v[	73	] = 0
			-- v[	74	] = 0
			-- v[	75	] = 0
			-- v[	76	] = 0
			-- v[	77	] = 0
			-- v[	78	] = 0
			-- v[	79	] = 0
			-- v[	80	] = 0
			-- v[	81	] = 0
			-- v[	82	] = 0
			-- v[	83	] = 0
			-- v[	84	] = 0
			-- v[	85	] = 0
			-- v[	86	] = 0-- µÚÈý±¾
			-- v[	87	] = 0
			-- v[	88	] = 0
			-- v[	89	] = 0
			-- v[	90	] = 0
			-- v[	91	] = 0
			-- v[	92	] = 0
			-- v[	93	] = 0
			-- v[	94	] = 0
			-- v[	95	] = 0
			-- v[	96	] = 0
			-- v[	97	] = 0
			-- v[	98	] = 0
			-- v[	99	] = 0
			-- v[	100	] = 0
			-- v[	101	] = 0
			-- v[	102	] = 0
			-- v[	103	] = 0
			-- v[	104	] = 0
			-- v[	105	] = 0
			-- v[	106	] = 0
			-- v[	107	] = 0
			-- v[	108	] = 0
			-- v[	109	] = 0
			-- v[	110	] = 0
			-- v[	111	] = 0
			-- v[	112	] = 0
			-- v[	113	] = 0
			-- v[	114	] = 0
			-- v[	115	] = 0-- µÚ4±¾

			-- local LV1 = 4 --¼Ó³É°Ù·Ö±È
			-- local LV2 = 8
			-- local LV3 = 12
			-- local LV4 = 16
			-- local LVMAX = 20 --Ã¿±¾µÄ×îºóÒ»ÏÂ

			-- local input = GetMissionData(sceneId,selfId,YISHOU_POINT)--ÓùÊÞµãµÄ¼¤»î×´¿ö	--Ä£ÄâÊäÈëÓùÊÞµÄµãÎ»
			-- for i=0,input do
				-- if  i < 29 then
					-- if i ~= 28 then
						-- v[i] = v[i] + LV1
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
					
				-- end
				
				-- if i > 28 and i < 58 then 
					-- if i ~= 57 then 
						-- v[i] = v[i] + LV2
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
				-- end

				-- if  i > 57 and i < 87 then 
					-- if i ~= 86 then 
						-- v[i] = v[i] + LV3
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
				-- end

				-- if  i > 86 and i < 116 then 
					-- if i ~= 115 then 
						-- v[i] = v[i] + LV4
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
				-- end
				
				-- local g = 0
			-- print ("ÓùÊÞÎÒÖ´ÐÐÁËi"..i+1)
			-- end

			-- local qMaxHP=1+	v[	0	]+v[	29	]+v[	58	]+v[	87	]+v[	14	]+v[	43	]+v[	72	]+v[	101	]+v[	28	]+v[	86	]																																												
			-- local qStr=1+	v[	1	]+v[	30	]+v[	59	]+v[	88	]+v[	15	]+v[	44	]+v[	73	]+v[	102	]																																																
			-- local qSpr=1+	v[	2	]+v[	31	]+v[	60	]+v[	89	]+v[	16	]+v[	45	]+v[	74	]+v[	103	]																																																
			-- local qCon=1+	v[	3	]+v[	32	]+v[	61	]+v[	90	]+v[	17	]+v[	46	]+v[	75	]+v[	104	]																																																
			-- local qInt=1+	v[	4	]+v[	33	]+v[	62	]+v[	91	]+v[	18	]+v[	47	]+v[	76	]+v[	105	]																																																
			-- local qDex=1+	v[	5	]+v[	34	]+v[	63	]+v[	92	]+v[	19	]+v[	48	]+v[	77	]+v[	106	]+v[	6	]+v[	35	]+v[	64	]+v[	93	]+v[	20	]+v[	49	]+v[	78	]+v[	107	]+v[	8	]+v[	37	]+v[	66	]+v[	95	]+v[	22	]+v[	51	]+v[	80	]+v[	109	]+v[	7	]+v[	36	]+v[	65	]+v[	94	]+v[	21	]+v[	50	]+v[	79	]+v[	108	]
			-- local qStrp=1+	v[	9	]+v[	38	]+v[	67	]+v[	96	]+v[	23	]+v[	52	]+v[	81	]+v[	110	]+v[	115	]																																														
			-- local qSprp=1+	v[	10	]+v[	39	]+v[	68	]+v[	97	]+v[	24	]+v[	53	]+v[	82	]+v[	111	]+v[	115	]																																														
			-- local qConp=1+	v[	11	]+v[	40	]+v[	69	]+v[	98	]+v[	25	]+v[	54	]+v[	83	]+v[	112	]																																																
			-- local qIntp=1+	v[	12	]+v[	41	]+v[	70	]+v[	99	]+v[	26	]+v[	55	]+v[	84	]+v[	113	]																																																
			-- local qDexp=1+	v[	13	]+v[	42	]+v[	71	]+v[	100	]+v[	27	]+v[	56	]+v[	85	]+v[	114	]																																																
			-- -- print(	"	ÑªÉÏÏÞ"	..	MaxHP	)
			-- -- print(	"	Á¦"	..	Str	)
			-- -- print(	"	Áé"	..	Spr	)
			-- -- print(	"	Ìå"	..	Con	)
			-- -- print(	"	¶¨"	..	Int	)
			-- -- print(	"	Éí"	..	Dex	)
			-- -- print(	"	Á¦»ù"	..	Strp	)
			-- -- print(	"	Áé»ù"	..	Sprp	)
			-- -- print(	"	¶¨»ù´¡"	..	Conp	)
			-- -- print(	"	¶¨»ù"	..	Intp	)
			-- -- print(	"	Éí»ù"	..	Dexp	)

			-- local petGUID_H, petGUID_L = 0,0
			-- local nPetNum = LuaFnGetPetCount( sceneId, selfId )
			-- local nIsExist = -1;
			-- for i = 0,nPetNum -1 do
				-- petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
				-- if petGUID_H == hid and nid == petGUID_L then
					-- nIsExist = i;
					-- break;
				-- end
			-- end
			-- local nPetLevel = LuaFnGetPet_Level(sceneId, selfId, nIsExist)	--È¡µÃ³èÎïµÈ¼¶
			-- ----»ù´¡ÊôÐÔ
			-- local MaxHP = LuaFnGetPet_MaxHP( sceneId, selfId, nIsExist )  --È¡µÃ³èÎïÑªÉÏÏÞ
			-- local nStr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,0); --Á¦Á¿
			-- local nSpr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,1); --ÁéÆø
			-- local nCon = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,2);	--ÌåÁ¦
			-- local nInt = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,3);	--¶¨Á¦
			-- local nDex = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,4); --Éí·¨
			
			-- -- --»ù´¡×ÊÖÊ
			-- -- local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nIsExist);
			-- -- local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,nIsExist);
			-- -- local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,nIsExist);	
			-- -- local nIntPer = LuaFnGetPet_IntPerception(sceneId,selfId,nIsExist);
			-- -- local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,nIsExist);	

			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Á¦Á¿:"..nStr)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÁéÆø:"..nSpr)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÌåÁ¦:"..nCon)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡¶¨Á¦:"..nInt)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Éí·¨:"..nDex)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Á¦Á¿×ÊÖÊ:"..nStrPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÁéÆø×ÊÖÊ:"..nSprPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÌåÁ¦×ÊÖÊ:"..nConPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡¶¨Á¦×ÊÖÊ:"..nIntPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Éí·¨×ÊÖÊ:"..nDexPer)
			-- LuaFnSetPetMaxHP( sceneId, selfId, PetID_H, PetID_L, MaxHP +  5000 * qMaxHP )  --ÉèÖÃ³èÎïÑªÉÏÏÞ
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,0,nStr +  qStr)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,1,nSpr +  qSpr)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,2,nCon +  qCon)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,3,nInt +	 qInt)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,4,nDex +	 qDex)
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,6,nStrPer + (2000 * 0.02))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,7,nSprPer + (2000 * 0.02))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,8,nConPer + (2000 * 0.25))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,nIntPer + (2000 * 0.02))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,nDexPer + (2000 * 0.02))																																																							
	-- ----------------------------------------²âÊÔ ´©ÉÏÓùÊÞ¼Ó³É-----------------------------
	end
	nPetData[nPoint][1] = nEquipIndex - 10000
	if nEquipData ~= nil then --Èç¹ûÎïÆ·´´½¨Êý¾Ý²»Îª¿Õ
		local nPos1,nPos2,nAdpt1,nAdpt2 = strfind(nEquipData,"&PET(%w%w)(%w%w)");	--ÔÚÒ»¸öÖ¸¶¨µÄÄ¿±ê×Ö·û´®ÖÐËÑË÷Ö¸¶¨µÄÄÚÈÝ  Èç&PET1001
		if nPos1 ~= nil and nPos2 ~= nil then
			nPetData[nPoint][2] = tonumber(nAdpt1) --¸øÐÂ×°±¸ÉèÖÃµÚ1¸ö×ÊÖÊ
			nPetData[nPoint][3] = tonumber(nAdpt2) --¸øÐÂ×°±¸ÉèÖÃµÚ2¸ö×ÊÖÊ
		end
	end
	--ÕäÊÞÊôÐÔ´¦Àí
	x900009_SetPetDataBase(sceneId,selfId,hid,nid,nPetData) --´¢´æÕäÊÞÊý¾Ý
	x900009_AskExtraPetData(sceneId,selfId,hid,nid)			--¿Í»§¶ËÇëÇóË¢ÐÂÊý¾Ý
	

end
--**********************************
--ÕäÊÞ×°±¸´©Ð¶Ò»¼ü
--**********************************
function x900009_PetEquipOnOutOneKey(sceneId,selfId,lid)
	if lid == nil then
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 5 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSZB_090211_7}" )
		return
	end
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		return
	end
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	if lid == pgL then
		x900009_NotifyTip( sceneId, selfId, "#{ZSZB_090211_3}" )
		return
	end
	--ÏÈ¼ì²é»º´æÊý¾Ý
	local hid = GetMissionData(sceneId,selfId,MD_PET_TEMP_HID);
	local nid = GetMissionData(sceneId,selfId,MD_PET_TEMP_LID);
	if petGUID_H ~= hid or petGUID_L ~= nid then
		return
	end
--	local nNullNum = 0
--	for  i = 1,5 do
--		local nCache = GetMissionData(sceneId, selfId, 536 + i)
--		if nCache == 0 or nCache > 39994162 then
--			nNullNum = nNullNum + 1
--		end
--	end
--	if nNullNum >= 5 then
--		return
--	end
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,petGUID_H,lid)
	for i = 1,5 do
		if nPetData[i][1] ~= 0 and nPetData[i][1] >= 39980000 then
			nPetData[i][1] = nPetData[i][1] + 10000
			local nNewPos = TryRecieveItem(sceneId,selfId,nPetData[i][1],1)
			if nPetData[i][2] > 0 then
				--ÓÐ×ÊÖÊ
				local nAdpt_1 = nPetData[i][2]
				local nAdpt_2 = nPetData[i][3]
				local nAdptData = "&PET"
				if nAdpt_1 < 10 then
					nAdpt_1 = "0"..nAdpt_1
				end
				if nAdpt_2 < 10 then
					nAdpt_2 = "0"..nAdpt_2
				end
				nAdptData = nAdptData..nAdpt_1..nAdpt_2
				LuaFnSetItemCreator( sceneId, selfId, nNewPos,nAdptData)
				
			end
			for j = 1,3 do
				nPetData[i][j] = 0;
			end
		end
	end
	--ÕäÊÞÊôÐÔ´¦Àí
	--
	x900009_SetPetDataBase(sceneId,selfId,petGUID_H,lid,nPetData)
	x900009_AskExtraPetData(sceneId,selfId,petGUID_H,lid)
end
--**********************************
--ÕäÊÞ×°±¸´©Ð¶
--**********************************
function x900009_PetEquipOnOut(sceneId,selfId,hid,lid,nIndex)

--	x900009_NotifyTip( sceneId, selfId, hid.." "..lid.." "..nIndex )
	if nIndex == nil or hid == nil or lid == nil then
		return
	end
	if nIndex < 1 or nIndex >  5 then
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId,selfId) <= 0 then
		x900009_NotifyTip( sceneId, selfId, "#{ZSZB_090211_7}" )
		return
	end
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		return
	end
	
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	if hid == pgH and lid == pgL then
		x900009_NotifyTip( sceneId, selfId, "#{ZSZB_090211_3}" )
		return
	end
	
	--ÏÈ¼ì²é»º´æÊý¾Ý
	local hid = GetMissionData(sceneId,selfId,MD_PET_TEMP_HID);
	local nid = GetMissionData(sceneId,selfId,MD_PET_TEMP_LID);
	if petGUID_H ~= hid or petGUID_L ~= nid then
		return
	end
--	x900009_NotifyTip( sceneId, selfId, hid.." "..lid.." "..nIndex )
	local nPetData = x900009_GetPetDataBase(sceneId,selfId,hid,lid)
	if nPetData[nIndex][1] == 0 then
		return
	end
	nPetData[nIndex][1] = nPetData[nIndex][1] + 10000
	local nNewPos = TryRecieveItem(sceneId,selfId,nPetData[nIndex][1],1)
	if nPetData[nIndex][2] > 0 then
		--ÓÐ×ÊÖÊ
		local nAdpt_1 = nPetData[nIndex][2]
		local nAdpt_2 = nPetData[nIndex][3]
		local nAdptData = "&PET"
		if nAdpt_1 < 10 then
			nAdpt_1 = "0"..nAdpt_1
		end
		if nAdpt_2 < 10 then
			nAdpt_2 = "0"..nAdpt_2
		end
		nAdptData = nAdptData..nAdpt_1..nAdpt_2
		LuaFnSetItemCreator( sceneId, selfId, nNewPos,nAdptData)
	end
	for i = 1,3 do
		nPetData[nIndex][i] = 0;
	end
	--ÕäÊÞÊôÐÔ´¦Àí
	--
	x900009_SetPetDataBase(sceneId,selfId,hid,lid,nPetData)
	x900009_AskExtraPetData(sceneId,selfId,hid,lid)
				-- ----------------------------------------²âÊÔ ÍÑµô-----------------------------

			-- --ÓùÊÞ¼Ó³É
			-- local i = 0
			-- local v = { } 		--ÕäÊÞÊôÐÔ°Ù·Ö±È
			-- v[0] = 0
			-- v[1] = 0
			-- v[2] = 0
			-- v[3] = 0
			-- v[4] = 0
			-- v[5] = 0
			-- v[6] = 0
			-- v[7] = 0
			-- v[8] = 0
			-- v[9] = 0
			-- v[10] = 0
			-- v[11] = 0
			-- v[12] = 0
			-- v[13] = 0
			-- v[14] = 0
			-- v[15] = 0
			-- v[16] = 0
			-- v[17] = 0
			-- v[18] = 0
			-- v[19] = 0
			-- v[20] = 0
			-- v[21] = 0
			-- v[22] = 0
			-- v[23] = 0
			-- v[24] = 0
			-- v[25] = 0
			-- v[26] = 0
			-- v[27] = 0
			-- v[28] = 0-- µÚÒ»±¾
			-- v[29] = 0
			-- v[	30	] = 0
			-- v[	31	] = 0
			-- v[	32	] = 0
			-- v[	33	] = 0
			-- v[	34	] = 0
			-- v[	35	] = 0
			-- v[	36	] = 0
			-- v[	37	] = 0
			-- v[	38	] = 0
			-- v[	39	] = 0
			-- v[	40	] = 0
			-- v[	41	] = 0
			-- v[	42	] = 0
			-- v[	43	] = 0
			-- v[	44	] = 0
			-- v[	45	] = 0
			-- v[	46	] = 0
			-- v[	47	] = 0
			-- v[	48	] = 0
			-- v[	49	] = 0
			-- v[	50	] = 0
			-- v[	51	] = 0
			-- v[	52	] = 0
			-- v[	53	] = 0
			-- v[	54	] = 0
			-- v[	55	] = 0
			-- v[	56	] = 0
			-- v[	57	] = 0-- µÚ2±¾
			-- v[	58	] = 0
			-- v[	59	] = 0
			-- v[	60	] = 0
			-- v[	61	] = 0
			-- v[	62	] = 0
			-- v[	63	] = 0
			-- v[	64	] = 0
			-- v[	65	] = 0
			-- v[	66	] = 0
			-- v[	67	] = 0
			-- v[	68	] = 0
			-- v[	69	] = 0
			-- v[	70	] = 0
			-- v[	71	] = 0
			-- v[	72	] = 0
			-- v[	73	] = 0
			-- v[	74	] = 0
			-- v[	75	] = 0
			-- v[	76	] = 0
			-- v[	77	] = 0
			-- v[	78	] = 0
			-- v[	79	] = 0
			-- v[	80	] = 0
			-- v[	81	] = 0
			-- v[	82	] = 0
			-- v[	83	] = 0
			-- v[	84	] = 0
			-- v[	85	] = 0
			-- v[	86	] = 0-- µÚÈý±¾
			-- v[	87	] = 0
			-- v[	88	] = 0
			-- v[	89	] = 0
			-- v[	90	] = 0
			-- v[	91	] = 0
			-- v[	92	] = 0
			-- v[	93	] = 0
			-- v[	94	] = 0
			-- v[	95	] = 0
			-- v[	96	] = 0
			-- v[	97	] = 0
			-- v[	98	] = 0
			-- v[	99	] = 0
			-- v[	100	] = 0
			-- v[	101	] = 0
			-- v[	102	] = 0
			-- v[	103	] = 0
			-- v[	104	] = 0
			-- v[	105	] = 0
			-- v[	106	] = 0
			-- v[	107	] = 0
			-- v[	108	] = 0
			-- v[	109	] = 0
			-- v[	110	] = 0
			-- v[	111	] = 0
			-- v[	112	] = 0
			-- v[	113	] = 0
			-- v[	114	] = 0
			-- v[	115	] = 0-- µÚ4±¾

			-- local LV1 = 4 --¼Ó³É°Ù·Ö±È
			-- local LV2 = 8
			-- local LV3 = 12
			-- local LV4 = 16
			-- local LVMAX = 20 --Ã¿±¾µÄ×îºóÒ»ÏÂ

			-- local input = GetMissionData(sceneId,selfId,YISHOU_POINT)--ÓùÊÞµãµÄ¼¤»î×´¿ö	--Ä£ÄâÊäÈëÓùÊÞµÄµãÎ»
			-- for i=0,input do
				-- if  i < 29 then
					-- if i ~= 28 then
						-- v[i] = v[i] + LV1
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
					
				-- end
				
				-- if i > 28 and i < 58 then 
					-- if i ~= 57 then 
						-- v[i] = v[i] + LV2
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
				-- end

				-- if  i > 57 and i < 87 then 
					-- if i ~= 86 then 
						-- v[i] = v[i] + LV3
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
				-- end

				-- if  i > 86 and i < 116 then 
					-- if i ~= 115 then 
						-- v[i] = v[i] + LV4
					-- else
						-- v[i] = v[i] + LVMAX
					-- end
				-- end
				
				-- local g = 0
			-- print ("ÓùÊÞÎÒÖ´ÐÐÁËi"..i+1)
			-- end
				-- -- for g=0,input do
					-- -- print (v[g])
				-- -- end
			-- local qMaxHP=1+	v[	0	]+v[	29	]+v[	58	]+v[	87	]+v[	14	]+v[	43	]+v[	72	]+v[	101	]+v[	28	]+v[	86	]																																												
			-- local qStr=1+	v[	1	]+v[	30	]+v[	59	]+v[	88	]+v[	15	]+v[	44	]+v[	73	]+v[	102	]																																																
			-- local qSpr=1+	v[	2	]+v[	31	]+v[	60	]+v[	89	]+v[	16	]+v[	45	]+v[	74	]+v[	103	]																																																
			-- local qCon=1+	v[	3	]+v[	32	]+v[	61	]+v[	90	]+v[	17	]+v[	46	]+v[	75	]+v[	104	]																																																
			-- local qInt=1+	v[	4	]+v[	33	]+v[	62	]+v[	91	]+v[	18	]+v[	47	]+v[	76	]+v[	105	]																																																
			-- local qDex=1+	v[	5	]+v[	34	]+v[	63	]+v[	92	]+v[	19	]+v[	48	]+v[	77	]+v[	106	]+v[	6	]+v[	35	]+v[	64	]+v[	93	]+v[	20	]+v[	49	]+v[	78	]+v[	107	]+v[	8	]+v[	37	]+v[	66	]+v[	95	]+v[	22	]+v[	51	]+v[	80	]+v[	109	]+v[	7	]+v[	36	]+v[	65	]+v[	94	]+v[	21	]+v[	50	]+v[	79	]+v[	108	]
			-- local qStrp=1+	v[	9	]+v[	38	]+v[	67	]+v[	96	]+v[	23	]+v[	52	]+v[	81	]+v[	110	]+v[	115	]																																														
			-- local qSprp=1+	v[	10	]+v[	39	]+v[	68	]+v[	97	]+v[	24	]+v[	53	]+v[	82	]+v[	111	]+v[	115	]																																														
			-- local qConp=1+	v[	11	]+v[	40	]+v[	69	]+v[	98	]+v[	25	]+v[	54	]+v[	83	]+v[	112	]																																																
			-- local qIntp=1+	v[	12	]+v[	41	]+v[	70	]+v[	99	]+v[	26	]+v[	55	]+v[	84	]+v[	113	]																																																
			-- local qDexp=1+	v[	13	]+v[	42	]+v[	71	]+v[	100	]+v[	27	]+v[	56	]+v[	85	]+v[	114	]																																																
			-- -- print(	"	ÑªÉÏÏÞ"	..	MaxHP	)
			-- -- print(	"	Á¦"	..	Str	)
			-- -- print(	"	Áé"	..	Spr	)
			-- -- print(	"	Ìå"	..	Con	)
			-- -- print(	"	¶¨"	..	Int	)
			-- -- print(	"	Éí"	..	Dex	)
			-- -- print(	"	Á¦»ù"	..	Strp	)
			-- -- print(	"	Áé»ù"	..	Sprp	)
			-- -- print(	"	¶¨»ù´¡"	..	Conp	)
			-- -- print(	"	¶¨»ù"	..	Intp	)
			-- -- print(	"	Éí»ù"	..	Dexp	)
			-- local petGUID_H, petGUID_L = 0,0
			-- local nPetNum = LuaFnGetPetCount( sceneId, selfId )
			-- local nIsExist = -1;
			-- for i = 0,nPetNum -1 do
				-- petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
				-- if petGUID_H == hid and nid == petGUID_L then
					-- nIsExist = i;
					-- break;
				-- end
			-- end
			-- local nPetLevel = LuaFnGetPet_Level(sceneId, selfId, nIsExist)	--È¡µÃ³èÎïµÈ¼¶
			-- ----»ù´¡ÊôÐÔ
			-- local MaxHP = LuaFnGetPet_MaxHP( sceneId, selfId, nIsExist )  --È¡µÃ³èÎïÑªÉÏÏÞ
			-- local nStr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,0); --Á¦Á¿
			-- local nSpr = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,1); --ÁéÆø
			-- local nCon = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,2);	--ÌåÁ¦
			-- local nInt = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,3);	--¶¨Á¦
			-- local nDex = LuaFnGetPet_AttrLevel1(sceneId,selfId,nIsExist,4); --Éí·¨
			
			-- -- --»ù´¡×ÊÖÊ
			-- -- local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nIsExist);
			-- -- local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,nIsExist);
			-- -- local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,nIsExist);	
			-- -- local nIntPer = LuaFnGetPet_IntPerception(sceneId,selfId,nIsExist);
			-- -- local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,nIsExist);	

			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Á¦Á¿:"..nStr)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÁéÆø:"..nSpr)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÌåÁ¦:"..nCon)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡¶¨Á¦:"..nInt)
			-- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Éí·¨:"..nDex)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Á¦Á¿×ÊÖÊ:"..nStrPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÁéÆø×ÊÖÊ:"..nSprPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡ÌåÁ¦×ÊÖÊ:"..nConPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡¶¨Á¦×ÊÖÊ:"..nIntPer)
			-- -- -- x900009_NotifyTip(sceneId, selfId, "»ù´¡Éí·¨×ÊÖÊ:"..nDexPer)
			-- LuaFnSetPetMaxHP( sceneId, selfId, PetID_H, PetID_L, MaxHP - 5000 * qMaxHP )  --ÉèÖÃ³èÎïÑªÉÏÏÞ
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,0,nStr - qStr)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,1,nSpr - qSpr)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,2,nCon - qCon)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,3,nInt - qInt)
			-- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,4,nDex -	qDex)
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,6,nStrPer + (2000 * 0.02))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,7,nSprPer + (2000 * 0.02))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,8,nConPer + (2000 * 0.25))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,nIntPer + (2000 * 0.02))
			-- -- LuaFnSetPetData(sceneId,selfId,petGUID_H,petGUID_L,9,nDexPer + (2000 * 0.02))																																																							
	-- ----------------------------------------²âÊÔ ÍÑµô-----------------------------
	

end
--**********************************
--¼¼ÄÜ´¥·¢
--**********************************
function x900009_OnImpactFadeOut( sceneId, selfId, ImpactId )
    if GetLevel(sceneId, selfId) < 45 then
        x900009_NotifyTip(sceneId, selfId, "#{FTWX_110511_13}")
        return
    end
    if ImpactId == 1399 then
		--¼ì²éÊÇ²»ÊÇÔÚ¸½ÌåÖÐ
		if x900009_IsInPossession(sceneId,selfId) == 1 then
			x900009_PetCurrent(sceneId,selfId,3,0)
			return
		end
		local IDTemp = GetMissionDataEx(sceneId,selfId,MD_PET_CURRENT_TEMP_GUID);
        if IDTemp ~= nil and IDTemp > 0 then
			x900009_PetCurrent(sceneId,selfId,1,IDTemp)
        else
			x900009_NotifyTip(sceneId, selfId, "#{ZSHT_BC_1008_02}")
        end
    else
       x900009_NotifyTip(sceneId, selfId, "#{ZSHT_BC_1008_02}")
    end
end
--**********************************
--ÕäÊÞ¸½Ìå¡¤Òýµ¼
--**********************************
function x900009_PetCurrent(sceneId,selfId,Index,PetGUID)
	if GetLevel(sceneId, selfId) < 45 then
		x900009_NotifyTip( sceneId, selfId, "#{FTWX_110511_13}" )
		return
	end
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nPetIndex = -1
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if PetGUID == petGUID_L then
			nPetIndex = i
			break;
		end
	end
	--MD_PET_CURRENT_GUID ÉÏ´Î¸½ÌåµÄÕäÊÞID
	local HetiPet = GetMissionData(sceneId, selfId, PET_HETI)
	if Index == 0 then
		--ÕýÔÚ¸½Ìå
		if HetiPet ~= 0 and PetGUID == HetiPet then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_06}" )
			return
		end
		--¼ì²é³öÕ½
		local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
		if PetGUID == pgL then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_02}" )
			return
		end
		--¼ì²éÊÙÃü
		local nPetLife = LuaFnGetPetLife(sceneId,selfId,petGUID_H, petGUID_L)
		if nPetLife == 0 then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_05}" )
			return
		end
		--ÌáÐÑÑÓÊÙ
		if nPetLife < 1000 then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_03}" )
		end
		SetMissionDataEx(sceneId,selfId,MD_PET_CURRENT_TEMP_GUID,PetGUID);
		--¼¼ÄÜÌ½²â
		if HaveSkill(sceneId,selfId,147) < 0 then
			AddSkill(sceneId,selfId,147);
		end
		LuaFnHumanUseSkill(sceneId,selfId,147,-1,-1,-1,-1)
	end
	if Index == 1 then --¸½Ìå³É¹¦
--		x900009_NotifyTip( sceneId, selfId, "PetGUID "..PetGUID )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, GMDATA_PETCURRENT, 0);
        SetMissionData(sceneId, selfId,PET_HETI,PetGUID )
		SetMissionDataEx(sceneId,selfId,MD_PET_CURRENT_GUID,PetGUID); --ÉÏ´ÎµÄID´æ´¢
        x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_04} ")
        SetMissionDataEx(sceneId,selfId,MD_PET_CURRENT_TEMP_GUID,0);
        DispatchUICommand( sceneId, selfId, 201810282 )--Ë¢ÐÂÕäÊÞ½çÃæ
		--ÏÔÊ¾¸½Ìå 2019-9-29 15:53:21 åÐÒ£×Ó
		CallScriptFunction(889383,"CallUpPoss",sceneId,selfId,0)
		LuaFnRefreshHumanData(sceneId,selfId);
	end
	if Index == 2 then --·ÖÀë²Ù×÷
	    local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
		if PetGUID == pgL then
			x900009_NotifyTip( sceneId, selfId, "An toàn h® th¯ng ki¬m tra ðªn cüa bÕn dæ li®u d¸ thß¶ng, vui lòng mµt l¥n næa ðång nh§p!" )
			x900009_NotifyTip( sceneId, selfId, "Nªu ðã ðång nh§p sau ðó v¤n ð« nhßng không th¬ giäi quyªt, vui lòng liên h® Túy Giang S½n!" )
			return
		end
		if HetiPet == nil or HetiPet == 0 then
	        x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_15}" )
			return
		end
		if HetiPet ~= PetGUID then
			x900009_NotifyTip( sceneId, selfId, "Trân Thú vçn chßa phø th¬" )
			return
	    end
		LuaFnCancelSpecificImpact(sceneId,selfId,GMDATA_PETCURRENT)
		SetMissionData(sceneId, selfId, PET_HETI, 0 )
		x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_03}" )
        DispatchUICommand( sceneId, selfId, 201810282 )--Ë¢ÐÂÕäÊÞ½çÃæ
		--¹Ø±Õ¸½Ìå 2019-9-29 15:53:21 åÐÒ£×Ó
		CallScriptFunction(889383,"CallUpPoss",sceneId,selfId,1)
		LuaFnRefreshHumanData(sceneId,selfId)
	end
	--¼¼ÄÜ·ÖÀë²Ù×÷
	if Index == 3 then
		if HetiPet == nil or HetiPet == 0 then
	        x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_15}" )
			return
		end
		LuaFnCancelSpecificImpact(sceneId,selfId,GMDATA_PETCURRENT)
		SetMissionData(sceneId, selfId, PET_HETI, 0 )
		x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_03}" )
        DispatchUICommand( sceneId, selfId, 201810282 )--Ë¢ÐÂÕäÊÞ½çÃæ
		--¹Ø±Õ¸½Ìå 2019-9-29 15:53:21 åÐÒ£×Ó
		CallScriptFunction(889383,"CallUpPoss",sceneId,selfId,1)
		LuaFnRefreshHumanData(sceneId,selfId)
	end
	--¼¼ÄÜ¸½Ìå²Ù×÷ 2019-9-22 13:22:15 åÐÒ£×Ó
	if Index == 4 then
		local nLastCurrGUID = GetMissionDataEx(sceneId,selfId,MD_PET_CURRENT_GUID);
		if nLastCurrGUID == nil or nLastCurrGUID == 0 then
	        x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_12}" )
			return
		end
		--±éÀú¼ì²éÕäÊÞÊÇ·ñ´æÔÚ
		local petGUID_H, petGUID_L = 0,0
		local nPetNum = LuaFnGetPetCount( sceneId, selfId )
		local nPetIndex = -1
		for i = 0,nPetNum -1 do
			petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
			if nLastCurrGUID == petGUID_L then
				nPetIndex = i
				break;
			end
		end
		if nPetIndex == -1 then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_12}" )
			return
		end
		--ÕýÔÚ¸½Ìå
		if x900009_IsInPossession(sceneId,selfId) == 1 then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_BC_1008_06}" )
			return
		end
		--¼ì²é³öÕ½
		local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
		if nLastCurrGUID == pgL then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_02}" )
			return
		end
		--¼ì²éÊÙÃü
		local nPetLife = LuaFnGetPetLife(sceneId,selfId,petGUID_H, petGUID_L)
		if nPetLife == 0 then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_05}" )
			return
		end
		--ÌáÐÑÑÓÊÙ
		if nPetLife < 1000 then
			x900009_NotifyTip( sceneId, selfId, "#{ZSHT_100809_03}" )
		end
	end
end

--**********************************
--´æ´¢ÕäÊÞÊý¾Ý
--**********************************
function x900009_SetPetDataBase(sceneId,selfId,hid,nid,nPetData)
	--x900009_NotifyTip( sceneId, selfId, "nid "..nid )
	local DataStr = ""
	local nPetEquip = ""
	for i = 1,5 do
		nPetEquip = nPetEquip..nPetData[i][1].."\t"..nPetData[i][2].."\t"..nPetData[i][3].."\n"
	end
	for i = 6,17 do
		DataStr = DataStr..nPetData[i].."\n"
	end
	DataStr = nPetEquip..DataStr
	local handle = openfile("./XYD_DataBase/PetSystem/LID"..tostring(nid)..".txt", "wb")
	if nil ~= handle  then
		write(handle,tostring(DataStr))
		closefile(handle)
	end
end
--**********************************
--¶ÁÈ¡ÕäÊÞÊý¾Ý
--**********************************
function x900009_GetPetDataBase(sceneId,selfId,hid,nid)
	local handle = openfile("./XYD_DataBase/PetSystem/LID"..tostring(nid)..".txt", "r")
	local nPetData = {}
	if handle and nil ~= handle then
		local nLineData = ""
		for i = 1,17 do
			nLineData = read(handle, "*l")
			if nLineData == nil then
				nLineData = 0 --ÕâÀï·ÀÖ¹Òì³£´íÎó
			end
			--ÕäÊÞ×°±¸Êý¾Ý
			if i >= 1 and i <= 5 then
				local pos1,pos2,nEquipID,nEquipAdpt_1,nEquipAdpt_2 = strfind(nLineData,"(.*)\t(.*)\t(.*)")
				if pos1 ~= nil and pos2 ~=nil then
					nPetData[i] = {tonumber(nEquipID),tonumber(nEquipAdpt_1),tonumber(nEquipAdpt_2)}
				else
					nPetData[i] = {0,0,0}
				end
			else
				--ÆäËû¶îÍâÊý¾Ý
				nPetData[i] = tonumber(nLineData);
			end
		end
		closefile(handle)
	else
		for i = 1,17 do
			if i >= 1 and i <= 5 then
				nPetData[i] = {0,0,0}
			else
				nPetData[i] = 0;
			end
		end
	end
	--ÖØÖÃÊý¾Ý
	return nPetData
end
--ÕäÊÞÊý¾Ý¿â
--max is 17
--	ÕäÊÞ×°±¸1	×°±¸×ÊÖÊ1	×°±¸×ÊÖÊ2
--	ÕäÊÞ×°±¸2	×°±¸×ÊÖÊ1	×°±¸×ÊÖÊ2
--	ÕäÊÞ×°±¸3	×°±¸×ÊÖÊ1	×°±¸×ÊÖÊ2
--	ÕäÊÞ×°±¸4	×°±¸×ÊÖÊ1	×°±¸×ÊÖÊ2
--	ÕäÊÞ×°±¸5	×°±¸×ÊÖÊ1	×°±¸×ÊÖÊ2
--	ÕäÊÞ½ø½×¾­Ñé
--	ÕäÊÞÊÇ·ñÁ¶ÖÆ¹ýÑªÀû×Ó»òÊ¹ÓÃ¹ý
--	ÕäÊÞ½ø½×Á¦Á¿
--	ÕäÊÞ½ø½×ÁéÆø
--	ÕäÊÞ½ø½×Éí·¨
--	ÕäÊÞ½ø½×ÌåÁ¦
--	ÕäÊÞ½ø½×¶¨Á¦
--	ÕäÊÞÈÚºÏ¶È
--	ÕäÊÞÁéÐÔ -1Î´»Ã»¯ 0+ »Ã»¯
--	ÕäÊÞ»ÃÁéindex
--	Ô­ÓÐÍâ¹ÛÊý¾Ý
--  »ÃÁéÇ°µÄÍâ¹ÛÊý¾Ý

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900009_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end