--ÃØ¼®ÏµÍ³
--2019-10-7 15:45:24 åÐÒ£×Ó
---===================================================
--2019041101 ÃØ¼®Ö÷½çÃæ
--2019041102 UPDATE_MIJI

--MD_MIJI_BOOK = 222 --ÃØ¼®µÈ¼¶Êý¾Ý   
--XIUWEI ÖØÒª£¬ÓÃÄÚ´æ´æ´¢Î»´æ´¢         MD_XIUWEI 223
--LILIAN ÎäÑ§ÐÄµÃ £¬ÓÃÊý¾Ý¿â´æ´¢Î»´æ´¢  MD_LILIAN 119
x990023_g_scriptId = 990023
--ÑÐÏ°µÈ¼¶ÉÏÏÞ
x990023_g_YanXiMaxLevel = 99;
--Ñ§Ï°ÃØ¼®»ñÈ¡µÄ»ù´¡ÎäÑ§ÐÄµÃ
x990023_g_BaseWuXueXinDe = 10000;
--Éý¼¶ÃØ¼®»ñÈ¡µÄÎäÑ§ÐÄµÃ-Ã¿Ò»¼¶
x990023_g_LevelUpWuXueXinDe = 3636;
--**********************************
--µ÷×ª½Ó¿Ú
--**********************************
function x990023_MIJI(sceneId,selfId,A, B, C, D, E, F)
	if A == 1 then
		local nLiLian =  GetMissionDataEx(sceneId,selfId,MD_LILIAN)
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,nLiLian)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 2019041101)
		return
	end
end
--**********************************
--ÃØ¼®Éý¼¶
--**********************************
function x990023_AskLevelupComboBook(sceneId,selfId,nIndex)
	nIndex = nIndex + 1;
	if nIndex < 1 or nIndex > 3 then
		return
	end
	if GetLevel(sceneId,selfId) < 75 then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_01}");
		return
	end
	local nMijiBook = GetMissionData(sceneId,selfId,MD_MIJI_BOOK);
	local nMijiBookTab = MathCilCompute_4_In(nMijiBook);
	--ÑÐÏ°×´Ì¬¼ì²é
	if nMijiBookTab[nIndex] <= 0 then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_43}");
		return
	end
	local nMijiBookLevelData = GetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL);
	local nMijiBookLevelTab = MathCilCompute_4_In(nMijiBookLevelData);
	--ÑÐÏ°µÈ¼¶¼ì²é
	if nMijiBookLevelTab[nIndex] == x990023_g_YanXiMaxLevel then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_44}");
		return
	end
	--»ñÈ¡µ±Ç°µÈ¼¶ÐèÒªµÄÎäÑ§ÐÄµÃ
	local nNeedExp = x990023_GetMiJiRateInfo(sceneId,selfId,"nextlevelexp",nMijiBookTab[nIndex],nMijiBookLevelTab[nIndex]);
	local nLiLian = GetMissionDataEx(sceneId,selfId,MD_LILIAN);
	if nNeedExp > nLiLian then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_45}");
		return
	end
	--Éý¼¶²Ù×÷
	nMijiBookLevelTab[nIndex] = nMijiBookLevelTab[nIndex] + 1;
	nLiLian = nLiLian - nNeedExp;
	--ÎäÑ§ÐÄµÃ²Ù×÷
	local nXinde = GetMissionData(sceneId,selfId,MD_XIUWEI);
	nXinde = nXinde + x990023_g_LevelUpWuXueXinDe;
	SetMissionData(sceneId,selfId,MD_XIUWEI,nXinde);
	
	SetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL,MathCilCompute_4_Out(nMijiBookLevelTab));
	SetMissionDataEx(sceneId,selfId,MD_LILIAN,nLiLian);
	local nBookTableIndex = x990023_GetMiJiInfo(sceneId,selfId,2,nMijiBookTab[nIndex]);
	if nMijiBookLevelTab[nIndex] == x990023_g_YanXiMaxLevel then
		x990023_NotifyTip(sceneId,selfId,"Chúc m×ng bÕn, cüa bÕn"..GetItemName(sceneId,nBookTableIndex).."#HÐã h÷c t§p ðªn t¯i cao t¥ng.");
	else
		x990023_NotifyTip(sceneId,selfId,"Chúc m×ng bÕn, thành công ðem"..GetItemName(sceneId,nBookTableIndex).."#HTång c¤p t¾i"..nMijiBookLevelTab[nIndex].."#HT¥ng.");
	end
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nLiLian)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019041101)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
end
--**********************************
--ÃØ¼®É¾³ý
--**********************************
function x990023_CheckDeleteBook(sceneId,selfId,nIndex)
	nIndex = nIndex + 1;
	if nIndex < 1 or nIndex > 3 then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x990023_NotifyTip( sceneId, selfId, "#{WLMJ_130121_51}" )	
		return
	end
	--¼ì²âÑ§Ï°×´Ì¬
	local nMijiBook = GetMissionData(sceneId,selfId,MD_MIJI_BOOK);
	local nMijiBookTab = MathCilCompute_4_In(nMijiBook);
	--ÑÐÏ°×´Ì¬¼ì²é
	if nMijiBookTab[nIndex] <= 0 then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_50}");
		return
	end
	local nMijiBookLevelData = GetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL);
	local nMijiBookLevelTab = MathCilCompute_4_In(nMijiBookLevelData);
	--¼ÆËãTrä lÕiµÄÎäÑ§ÐÄµÃ
	local nBackExp = x990023_GetMiJiRateInfo(sceneId,selfId,"CallBackexp",nMijiBookTab[nIndex],nMijiBookLevelTab[nIndex]);
	local nLiLian = GetMissionDataEx(sceneId,selfId,MD_LILIAN) + nBackExp;
	if nLiLian < 0 then
		nLiLian = nBackExp;
	end
	local nBookTableIndex,_,nSkillID_1,nSkillID_2,nSkillID_3 = x990023_GetMiJiInfo(sceneId,selfId,2,nMijiBookTab[nIndex]);
	--ÎäÑ§ÐÄµÃ²Ù×÷
	local nBookType = x990023_GetMiJiRateInfo(sceneId,selfId,"BookLevel",nMijiBookTab[nIndex]);
	local nXinde = GetMissionData(sceneId,selfId,MD_XIUWEI);
	nXinde = nXinde - (x990023_g_LevelUpWuXueXinDe * nMijiBookLevelTab[nIndex]) - (x990023_g_BaseWuXueXinDe * nBookType);
	SetMissionData(sceneId,selfId,MD_XIUWEI,nXinde);
	--Êý¾ÝÇå³ý
	nMijiBookTab[nIndex] = 0;
	nMijiBookLevelTab[nIndex] = 0;
	
	SetMissionDataEx(sceneId,selfId,MD_LILIAN,nLiLian);
	SetMissionData(sceneId,selfId,MD_MIJI_BOOK,MathCilCompute_4_Out(nMijiBookTab));
	SetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL,MathCilCompute_4_Out(nMijiBookLevelTab));
	--¼¼ÄÜÇåÀí
	if HaveSkill(sceneId,selfId,nSkillID_1) > 0 then
		DelSkill(sceneId,selfId,nSkillID_1);
	end
	if HaveSkill(sceneId,selfId,nSkillID_2) > 0 then
		DelSkill(sceneId,selfId,nSkillID_2);
	end
	if HaveSkill(sceneId,selfId,nSkillID_3) > 0 then
		DelSkill(sceneId,selfId,nSkillID_3);
	end
	x990023_NotifyTip(sceneId,selfId,"Thành công quên ði"..GetItemName(sceneId,nBookTableIndex).."Trä lÕi"..nBackExp.."#HÐi¬m võ h÷c tâm ð¡c");
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nLiLian)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019041101)
end
--**********************************
--ÃØ¼®Ñ§Ï°
--**********************************
function x990023_StudyMiJi(sceneId,selfId,nItemID,nBagPos)
	if GetLevel(sceneId,selfId) < 75 then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_01}");
		return
	end
	--×øÆï×´Ì¬Ì½²â
	if LuaFnIsModelOrMount( sceneId,selfId) == 1 then
		x990023_NotifyTip( sceneId, selfId, "#{WLMJ_130121_06}" )
		return 
	end
	local nMiJiIndex,_,nMiJiSkill_1,nMiJiSkill_2,nMiJiSkill_3 = x990023_GetMiJiInfo(sceneId,selfId,1,nItemID);
	if nMiJiIndex == -1 then
		x990023_NotifyTip(sceneId,selfId,"Dæ li®u d¸ thß¶ng, không th¬ tiªn hành luy®n t§p!");
		return
	end
	local nMijiBook = GetMissionData(sceneId,selfId,MD_MIJI_BOOK);
	local nMijiBookTab = MathCilCompute_4_In(nMijiBook);
	--¿´¿´ÊÇ²»ÊÇÑ§Ï°¹ýÁË
	local nErrorType = 0;
	for i = 1,3 do
		if nMijiBookTab[i] > 0 then
			nErrorType = nErrorType + 1;
			break;
		end
	end
	for i= 1,3 do
		if nMijiBookTab[i] == nMiJiIndex then
			nErrorType = -1;
			break;
		end
	end
	if nErrorType == -1 then
		x990023_NotifyTip(sceneId,selfId,"Thñc xin l²i, bÕn ðã h÷c"..GetItemName(sceneId,nItemID).."#HKhông th¬ lÕi tiªn hành luy®n t§p!");
		return
	end
	if nErrorType >= 3 then
		x990023_NotifyTip(sceneId,selfId,"#{WLMJ_130121_03}");
		return
	end
	--Ñ§Ï°´¦Àí
	local nBookIndex = 0;
	for i = 1,3 do
		if nMijiBookTab[i] <= 0 then
			nMijiBookTab[i] = nMiJiIndex;
			nBookIndex = i
			break;
		end
	end
	--É¾³ýÃØ¼®
	LuaFnEraseItem(sceneId,selfId,nBagPos);
	SetMissionData(sceneId,selfId,MD_MIJI_BOOK,MathCilCompute_4_Out(nMijiBookTab));
	--ÃØ¼®µÈ¼¶ÉèÖÃ
	local nMijiBookLevelData = GetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL);
	local nMijiBookLevelTab = MathCilCompute_4_In(nMijiBookLevelData);
	nMijiBookLevelTab[nBookIndex] = 1;
	SetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL,MathCilCompute_4_Out(nMijiBookLevelTab));
	--ÎäÑ§ÐÄµÃ²Ù×÷
	local nBookType = x990023_GetMiJiRateInfo(sceneId,selfId,"BookLevel",nMiJiIndex);
	local nXinde = GetMissionData(sceneId,selfId,MD_XIUWEI);
	nXinde = nXinde + (x990023_g_BaseWuXueXinDe * nBookType);
	SetMissionData(sceneId,selfId,MD_XIUWEI,nXinde);
	--¼¼ÄÜÌí¼Ó
	AddSkill(sceneId,selfId,nMiJiSkill_1);
	AddSkill(sceneId,selfId,nMiJiSkill_2);
	AddSkill(sceneId,selfId,nMiJiSkill_3);
	
	x990023_NotifyTip(sceneId,selfId,"Chúc m×ng bÕn thành công h÷c"..GetItemName(sceneId,nItemID).."#HVõ h÷c cüa bÕn trình ðµ ðem nâng cao mµt t¥ng!");
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0);
	local nGlobalMsg = ""
	nGlobalMsg = format("#YDÕo ch½i hß không phá tr§n ðªn, tuy®t thª võ h÷c phù trong lòng!#P#{_INFOUSR%s}#P tr¥m tß suy nghî, r¯t cøc thông hi¬u ðÕo lý võ h÷c cån c½ · ch² ðó, lînh ngµ  #H%s#P trong ðó tinh túy, th¶i gian tiªn hành, ch¡c ch¡n tr· thành Nh¤t ÐÕi Tông Sß!",
				GetName(sceneId,selfId),
				GetItemName(sceneId,nItemID))
	AddGlobalCountNews(sceneId,nGlobalMsg);	
	--Ë¢ÐÂ¿Í»§¶Ë½çÃæ
	local nLiLian = GetMissionDataEx(sceneId,selfId,MD_LILIAN);
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nLiLian)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000000121)
end
--**********************************
--»ñÈ¡ÃØ¼®ÑÐÏ°ÐÅÏ¢
--**********************************
function x990023_GetMiJiRateInfo(sceneId,selfId,nDataType,nBookIndex,nBookLevel)
	local ComboBookRate = {
		{100,100,41,61,101,121},
		{200,200,44,64,105,126},
		{300,300,47,68,112,134},
		{400,400,50,74,121,147},
		{500,500,55,81,134,165},
		{600,600,60,90,151,189},
		{700,700,65,100,171,219},
		{800,800,71,111,196,256},
		{900,900,78,124,223,299},
		{1000,1000,85,138,255,350},
		{1100,1100,93,153,291,407},
		{1200,1200,101,170,331,473},
		{1300,1300,109,188,376,546},
		{1400,1400,118,207,424,627},
		{1500,1500,128,228,477,717},
		{1600,1600,138,249,534,815},
		{1700,1700,148,272,596,922},
		{1800,1800,158,296,662,1038},
		{1900,1900,169,322,732,1162},
		{2000,2000,181,348,807,1297},
		{2100,2100,192,376,887,1440},
		{2200,2200,205,405,971,1593},
		{2300,2300,217,435,1060,1756},
		{2400,2400,230,467,1154,1929},
		{2500,2500,243,499,1253,2112},
		{2600,2600,257,533,1356,2305},
		{2700,2700,271,568,1464,2508},
		{2800,2800,285,604,1577,2722},
		{2900,2900,299,641,1695,2947},
		{3000,3000,314,680,1818,3183},
		{3100,3100,329,719,1946,3429},
		{3200,3200,345,760,2079,3686},
		{3300,3300,361,802,2217,3955},
		{3400,3400,377,845,2360,4235},
		{3500,3500,393,889,2508,4526},
		{3600,3600,410,934,2661,4829},
		{3700,3700,427,981,2819,5143},
		{3800,3800,445,1028,2983,5470},
		{3900,3900,462,1077,3151,5808},
		{4000,4000,480,1127,3325,6158},
		{4100,4100,499,1178,3505,6520},
		{4200,4200,517,1230,3689,6895},
		{4300,4300,536,1283,3879,7282},
		{4400,4400,555,1337,4074,7681},
		{4500,4500,575,1393,4274,8093},
		{4600,4600,595,1449,4480,8517},
		{4700,4700,615,1507,4691,8954},
		{4800,4800,635,1566,4908,9404},
		{4900,4900,655,1625,5130,9867},
		{5000,5000,676,1686,5358,10343},
		{5100,5100,697,1748,5591,10832},
		{5200,5200,719,1811,5829,11335},
		{5300,5300,740,1876,6073,11850},
		{5400,5400,762,1941,6323,12379},
		{5500,5500,785,2007,6578,12922},
		{5600,5600,807,2075,6839,13478},
		{5700,5700,830,2143,7105,14048},
		{5800,5800,853,2213,7377,14631},
		{5900,5900,876,2283,7654,15229},
		{6000,6000,899,2355,7938,15840},
		{6100,6100,923,2428,8226,16465},
		{6200,6200,947,2502,8521,17105},
		{6300,6300,971,2577,8821,17758},
		{6400,6400,996,2653,9127,18426},
		{6500,6500,1021,2730,9439,19108},
		{6600,6600,1046,2808,9757,19805},
		{6700,6700,1071,2887,10080,20516},
		{6800,6800,1096,2967,10409,21242},
		{6900,6900,1122,3049,10744,21982},
		{7000,7000,1148,3131,11085,22737},
		{7100,7100,1174,3215,11431,23507},
		{7200,7200,1201,3299,11784,24292},
		{7300,7300,1228,3385,12142,25092},
		{7400,7400,1255,3471,12506,25907},
		{7500,7500,1282,3559,12876,26737},
		{7600,7600,1309,3648,13252,27582},
		{7700,7700,1337,3737,13634,28442},
		{7800,7800,1365,3828,14022,29318},
		{7900,7900,1393,3920,14416,30209},
		{8000,8000,1421,4013,14816,31116},
		{8100,8100,1450,4107,15222,32038},
		{8200,8200,1479,4202,15633,32975},
		{8300,8300,1508,4297,16051,33929},
		{8400,8400,1537,4394,16475,34898},
		{8500,8500,1566,4493,16905,35883},
		{8600,8600,1596,4592,17341,36884},
		{8700,8700,1626,4692,17783,37901},
		{8800,8800,1656,4793,18231,38934},
		{8900,8900,1687,4895,18686,39983},
		{9000,9000,1717,4998,19146,41048},
		{9100,9100,1748,5102,19612,42129},
		{9200,9200,1779,5208,20085,43227},
		{9300,9300,1811,5314,20564,44341},
		{9400,9400,1842,5421,21049,45471},
		{9500,9500,1874,5529,21540,46618},
		{9600,9600,1906,5639,22037,47781},
		{9700,9700,1938,5749,22541,48961},
		{9800,9800,1970,5860,23051,50158},
		{10000,10000,0,0,0,0},
	}
	if nDataType == "nextlevelexp" then --levelupneed
		--ÄÃµ½Êé±¾µÄ½×T¥ng
		local _,nBookType = x990023_GetMiJiInfo(sceneId,selfId,2,nBookIndex);
		--Êé±¾µÄÑÐÏ°µÈ¼¶
		local nNeedExp = 0;
		if ComboBookRate[nBookLevel] ~= nil then
			nNeedExp = ComboBookRate[nBookLevel][2 + nBookType];
		end
		return nNeedExp
	end
	if nDataType == "CallBackexp" then
		local nBackExp = 0;
		--ÄÃµ½Êé±¾µÄ½×T¥ng
		local _,nBookType = x990023_GetMiJiInfo(sceneId,selfId,2,nBookIndex);
		for i = 1,nBookLevel do
			nBackExp = nBackExp + ComboBookRate[i][2 + nBookType];
		end
		return nBackExp;
	end
	if nDataType == "BookLevel" then
		local _,nBookType = x990023_GetMiJiInfo(sceneId,selfId,2,nBookIndex);
		return nBookType;
	end
end
--**********************************
--»ñÈ¡ÃØ¼®ÐÅÏ¢
--**********************************
function x990023_GetMiJiInfo(sceneId,selfId,nType,nParam)
	local nMiJiBookTable = {
		{30311001,781,782,783,1},
		{30311002,784,785,786,1},
		{30311003,787,788,789,1},
		{30311004,790,791,792,1},
		{30311005,793,794,795,1},
		{30311006,796,797,798,2},
		{30311007,799,800,801,2},
		{30311008,802,803,804,2},
		{30311009,805,806,807,2},
		{30311010,808,809,810,2},
		{30311011,811,812,813,3},
		{30311012,814,815,816,3},
		{30311013,817,818,819,3},
		{30311014,820,821,822,4},
		{30311015,823,824,825,4},
		{30311016,826,827,828,4},
	}
	local nSkillID_1 = -1;
	local nSkillID_2 = -1;
	local nSkillID_3 = -1;
	if nType == 1 then
		--max is 00
		local nIndex = -1;
		local nBookType = 1;
		
		for i = 1,getn(nMiJiBookTable) do
			if nMiJiBookTable[i][1] == nParam then
				nIndex = i;
				nBookType = nMiJiBookTable[i][5]
				nSkillID_1 = nMiJiBookTable[i][2]
				nSkillID_2 = nMiJiBookTable[i][3]
				nSkillID_3 = nMiJiBookTable[i][4]
				break;
			end
		end
		return nIndex,nBookType,nSkillID_1,nSkillID_2,nSkillID_3;
	elseif nType == 2 then
		local nBookIndex = -1;
		local nBookType = 1;
		if nMiJiBookTable[nParam] ~= nil then
			nBookIndex = nMiJiBookTable[nParam][1]
			nBookType = nMiJiBookTable[nParam][5]
			nSkillID_1 = nMiJiBookTable[nParam][2]
			nSkillID_2 = nMiJiBookTable[nParam][3]
			nSkillID_3 = nMiJiBookTable[nParam][4]
		end
		return nBookIndex,nBookType,nSkillID_1,nSkillID_2,nSkillID_3;
	end
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x990023_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end