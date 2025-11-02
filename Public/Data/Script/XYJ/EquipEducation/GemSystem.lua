--============================================
--±¦Ê¯ÏµÍ³
--Author:Sunyan
--Q:857904341
--============================================
x900011_g_scriptId = 900011
x900011_g_RuleTable = {
	[1] = { SpecialStuff = 30900015, MoneyCost = 5000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[2] = { SpecialStuff = 30900015, MoneyCost = 6000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[3] = { SpecialStuff = 30900015, MoneyCost = 7000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[4] = { SpecialStuff = 30900016, MoneyCost = 8000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[5] = { SpecialStuff = 30900016, MoneyCost = 9000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[6] = { SpecialStuff = 30900016, MoneyCost = 10000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[7] = { SpecialStuff = 30900128, MoneyCost = 11000, CountTable = { [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	[8] = { SpecialStuff = 30900016, MoneyCost = 12000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },

}
--²ÄÁÏºÏ³ÉÊý¾Ý±í
x900011_CaiLiaoCompound_Data = 
{
	-- level1ÎªËéÆ¬£¬level4Îª3¼¶²ÄÁÏ£¬ÕâÑù
	[1] = { newlevel = 2, needlevel = 1, needcount = 5, needmoney = 500, },
	[2] = { newlevel = 3, needlevel = 2, needcount = 5, needmoney = 1000, },
	[3] = { newlevel = 4, needlevel = 3, needcount = 5, needmoney = 1500, },
	[4] = { newlevel = 5, needlevel = 4, needcount = 5, needmoney = 5000, },
}

x900011_CaiLiaoCompound_Item = 
{
	[1]=
	{
		{nItemID = 20502000, strShowName = "Bí Ngân toái phiªn"},	--ÃØÒøËéÆ¬
		{nItemID = 20502001, strShowName = "Bí Ngân c¤p 1"},	--1¼¶ÃØÒø
		{nItemID = 20502002, strShowName = "Bí Ngân c¤p 2"},	--2¼¶ÃØÒø
		{nItemID = 20502003, strShowName = "Bí Ngân c¤p 3"},	--3¼¶ÃØÒø
		{nItemID = 20502004, strShowName = "Bí Ngân c¤p 4"},	--4¼¶ÃØÒø
	},
	
	[2]=
	{
		{nItemID = 20501000, strShowName = "Väi Bông toái phiªn"},	--ÃÞ²¼ËéÆ¬
		{nItemID = 20501001, strShowName = "Väi Bông c¤p 1"},	--1¼¶ÃÞ²¼
		{nItemID = 20501002, strShowName = "Väi Bông c¤p 2"},	--2¼¶ÃÞ²¼
		{nItemID = 20501003, strShowName = "Väi Bông c¤p 3"},	--3¼¶ÃÞ²¼
		{nItemID = 20501004, strShowName = "Väi Bông c¤p 4"},	--4¼¶ÃÞ²¼
	},
	
	[3]=
	{
		{nItemID = 20500000, strShowName = "Tinh Thiªt toái phiªn"},	--¾«ÌúËéÆ¬
		{nItemID = 20500001, strShowName = "Tinh Thiªt c¤p 1"},	--1¼¶¾«Ìú
		{nItemID = 20500002, strShowName = "Tinh Thiªt c¤p 2"},	--2¼¶¾«Ìú
		{nItemID = 20500003, strShowName = "Tinh Thiªt c¤p 3"},	--3¼¶¾«Ìú
		{nItemID = 20500004, strShowName = "Tinh Thiªt c¤p 4"},	--4¼¶¾«Ìú
	},
	--Ò×ÇàÐÂÔö°ó¶¨²ÄÁÏºÏ³É [BUG 30]
	[4]=
	{
		{nItemID = 20502000, strShowName = "Bí Ngân toái phiªn"},	--ÃØÒøËéÆ¬
		{nItemID = 20502006, strShowName = "Bí Ngân c¤p 1"},	--1¼¶ÃØÒø
		{nItemID = 20502007, strShowName = "Bí Ngân c¤p 2"},	--2¼¶ÃØÒø
		{nItemID = 20502008, strShowName = "Bí Ngân c¤p 3"},	--3¼¶ÃØÒø
		--{nItemID = 20502004, strShowName = "4¼¶ÃØÒø"},	--4¼¶ÃØÒø
	},
	[5]=
	{
		{nItemID = 20502000, strShowName = "Väi Bông toái phiªn"},	--ÃØÒøËéÆ¬
		{nItemID = 20501006, strShowName = "Väi Bông c¤p 1"},	--1¼¶ÃØÒø
		{nItemID = 20501007, strShowName = "Väi Bông c¤p 2"},	--2¼¶ÃØÒø
		{nItemID = 20501008, strShowName = "Väi Bông c¤p 3"},	--3¼¶ÃØÒø
		--{nItemID = 20501004, strShowName = "4¼¶ÃÞ²¼"},	--4¼¶ÃØÒø
	},
	
}

x900011_g_DoubleMoney = 50000
x900011_g_SJ_CaiLiaoQiangHua_needJiaoZi = 50000 --µã½ðËùÐè½ð±Ò
--±¦Ê¯Ç¬À¤ÒÆ åÐÒ£×Ó 2019-9-2 11:13:25
x900011_g_EquipGemTable = {}
x900011_g_EquipGemTable[0] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
x900011_g_EquipGemTable[1] = { 11, 12, 13, 14, 16, 17, 18, 19 }
x900011_g_EquipGemTable[2] = { 31, 32, 33 } --20190226ÐÞÕý
x900011_g_EquipGemTable[3] = { 11, 12, 13, 14, 16, 17, 18, 19 }
x900011_g_EquipGemTable[4] = { 11, 12, 13, 14, 16, 17, 18, 19 }
x900011_g_EquipGemTable[5] = { 11, 12, 13, 14, 16, 17, 18, 19 }
x900011_g_EquipGemTable[6] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
x900011_g_EquipGemTable[7] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
x900011_g_EquipGemTable[11] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
x900011_g_EquipGemTable[12] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
x900011_g_EquipGemTable[13] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
x900011_g_EquipGemTable[14] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
x900011_g_EquipGemTable[15] = { 11, 12, 13, 14, 16, 17, 18, 19 }
x900011_g_EquipGemTable[16] = { 11, 12, 13, 14, 16, 17, 18, 19 }
x900011_g_EquipGemTable[17] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
x900011_g_EquipGemTable[18] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
x900011_g_EquipGemTable[19] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
x900011_g_EquipGemTable[20] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 }
x900011_g_EquipGemTable[21] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }--[BUG 164]Ö§³ÖºÀÏÀÓ¡±¦Ê¯ÏâÇ¶
--============================================
--±¦Ê¯Éý¼¶
--============================================
function x900011_OnAskGemLevelup(sceneId,selfId,nPos,nSel,nSubSel)
	local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nPos)
	local nItemIDDest = {nGem1,nGem2,nGem3,nGem4}
	local kk
	local GemOldID = nItemIDDest[nSel]
	local GemOldName = GetItemName(sceneId,GemOldID)
	local NumID = strlen(GemOldName)
	local GemNewID = GemOldID + 100000
	--Ú¤¾§Ê¯ÌØÊâID´¦Àí
	if floor(mod(GemOldID,1000)/100) > 0 then
		GemNewID = GemNewID+ 1
		kk = strsub(GemOldName,NumID-13,NumID-10)
	else
		kk = strsub(GemOldName,NumID-8,NumID-5)
	end
	--ÅÅ³ýµôºìÀû±¦Ê¯
	if kk == "ºìÀû" then
		x900011_NotifyTips( sceneId, selfId, "Bäo ThÕch Thông Bäo không th¬ thång c¤p!" )
		return
	end
	--ÒÑÖªÌØÊâ±¦Ê¯:Ê¯ÁñÊ¯
	--ÌØÊâ±¦Ê¯µÈ¼¶ÏÞÖÆ£¬²»ÄÜÈ¡Ïû·ñÔòÉý¼¶¾ÍÏûÊ§ÁË.²¢ÇÒ×°±¸»áËð»µ!!!
	if floor(mod(GemOldID,10000)/1000) >= 6 and mod(floor(GemOldID/100000),10) > 6  then
		x900011_NotifyTips( sceneId, selfId, "Bäo ThÕch nhi«u nh¤t thång c¤p ðªn c¤p 7, vui lòng tháo xu¯ng hþp thành mµt l¥n sau khi thØ lÕi")
		return
	end
	--ÅÐ¶Ï±¦Ê¯µÈ¼¶³¬ÏÞÃ»ÓÐ
	if mod(floor(GemOldID/100000),10) > 8 then --±ð¸Ä¶¯£¬³¬¹ý8¼¶¾ÍÏûÊ§ÁË.²¢ÇÒ×°±¸»áËð»µ!!!
		x900011_NotifyTips( sceneId, selfId, "Bäo ThÕch ðã ðÕt t¾i c¤p cao nh¤t!")
		return
	end
	
	-- ÂÌÚ¤¾§14 ºìÚ¤¾§13 À¶Ú¤¾§12 »ÆÚ¤¾§11
	-- Ú¤Ê¯10 
	-- ×æÄ¸ÂÌ40
	local GemMStour = 1
	local GemTapy = 0
	local needyuanbaonum = 0
	GemTapy = floor(mod(GemOldID,10000)/100)
	if GemTapy == 10 or GemTapy == 60 then
		GemMStour = 3	--Ú¤Ê¯±¶Êý
	end
	if GemTapy == 11 or GemTapy == 12 or GemTapy == 13 or GemTapy == 14 then	
		GemMStour = 7	--Ú¤¾§Ê¯±¶Êý
	end
	-- x900011_NotifyTips( sceneId, selfId, "·þÎñ¶Ë GemTapy: "..GemTapy)
	-- x900011_NotifyTips( sceneId, selfId, "·þÎñ¶Ë ±¶Êý: "..GemMStour)
	local YuanBaonum = {2200,11900,48000,193000,965000} --ÕâÀï¶¨ÒåµÄÊÇÄã×Ô¼ºÔª±¦µêµ¥Ò»µÈ¼¶Ôª±¦µÄ¼Û¸ñ£¬×Ô¼º¸Ä¶¯
	local Gem_Level = mod(floor(GemOldID/100000),10)
	needyuanbaonum = YuanBaonum[Gem_Level-3]*4
	--ËùÐèÔª±¦·þÎñ¶ËÔÙ´Î¼ì²â[·ÀÖ¹·þÎñ¶Ë±»´Û¸Ä]
	if needyuanbaonum ~= nSubSel then
		x900011_NotifyTips( sceneId, selfId, "Cänh cáo, vui lòng ð×ng phi pháp sØa ð±i Client!! Nhß có th¡c m¡c vui lòng liên h® d¸ch thanh chü nhóm!")
		x900011_NotifyTips( sceneId, selfId, "Thång c¤p th¤t bÕi! L²i m§t mã vui lòng gØi ði d¸ch thanh chü nhóm! ERROR-BSSJ-FWD-"..needyuanbaonum.."-KHD-nSubSel")
		return
	end 
	
	needyuanbaonum = needyuanbaonum * GemMStour --Ú¤Ê¯ºÍÚ¤¾§±¦Ê¯±¶Êý
	--x900011_NotifyTips( sceneId, selfId, "×îÖÕ¼Û¸ñ: "..needyuanbaonum)
	LuaFnRemoveGemFromItem(sceneId,selfId,nPos,nSel-1)
	LuaFnAddNewGemToItem(sceneId,selfId,nPos,GemNewID,nSel-1)
	YuanBao(sceneId,selfId,-1,2,needyuanbaonum)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	--ÔùËÍ¸£Â»µã: ±ÈÀý100Ôª±¦:1¸£Â»µã
	XiaoYaoZhi(sceneId,selfId,0,needyuanbaonum/100)	--[BUG 167]
	x900011_NotifyTips( sceneId, selfId, "Chúc m×ng bÕn Bäo ThÕch thång c¤p thành công!!" )
	--////////////////Ë¢ÐÂ±¦Ê¯ÆÀ·Ö
	CallScriptFunction(900011, "RefreshEquipGemGrade", sceneId, selfId,nPos) --[BUG 167]
	--////////////////Ë¢ÐÂ±¦Ê¯ÆÀ·Ö
	local str = format( "#H#{_INFOUSR%s}Tiêu phí "..needyuanbaonum.." Kim nguyên bäo, thành công ðem [#{_ITEM"..GemOldID.."}] Thång c¤p là [#{_ITEM"..GemNewID.."}] ", GetName(sceneId,selfId))
	if str ~= nil then
	     BroadMsgByChatPipe( sceneId, selfId, str, 4 )
	end
		x900011_OnAskGemLevelupNum(sceneId,selfId)
	end
--============================================
--±¦Ê¯Éý¼¶Ë¢ÐÂ½çÃæ
--============================================
function x900011_OnAskGemLevelupNum(sceneId,selfId)
	BeginUICommand( sceneId )
	UICommand_AddInt( sceneId, targetId )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  201408140)
end
--============================================
--±¦Ê¯Ç¬À¤ÒÆ
--============================================
function x900011_XYJ_Do_Displace(sceneId,selfId,nScorePos,nDetPos,nType)
	if nScorePos == -1 then
		x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_04}")
		return
	end
	if nDetPos == -1 then
		x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_08}")
		return
	end
	--¼ì²â±³°ü²ÄÁÏÀ¸
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 1 then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_20}" )
	    return
	end
	local equippointSrc = LuaFnGetBagEquipType(sceneId,selfId, nScorePos)
	if (not x900011_g_EquipGemTable[equippointSrc]) or (equippointSrc == 2) then
		x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_30}")
		return
	end
	local equippointDst = LuaFnGetBagEquipType(sceneId,selfId, nDetPos)
	if (not x900011_g_EquipGemTable[equippointDst]) or (equippointDst == 2) then
		x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_30}")
		return
	end
	--¼ì²â½ð±Ò
	if GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId) < 100000 then
		x900011_NotifyTips( sceneId, selfId, "#{BSQKY_20110506_21}" )
	    return
	end
	local gem_count = GetGemEmbededCount(sceneId,selfId,nScorePos);
	if gem_count > 4 then
		return
	end
	local hole_count = GetBagGemCount(sceneId,selfId,nDetPos);
	local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nScorePos)
	local nItemIDSrc = {nGem1,nGem2,nGem3,nGem4}
	nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nDetPos)
	local nItemIDDest = {nGem1,nGem2,nGem3,nGem4}
	for i = 1,4 do
		if (nItemIDSrc[i] ~= 0) then
			if (i > hole_count) then
				x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_16}")
				return
			end
			if nItemIDDest[i] ~= 0 then
				x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_17}")
				return
			end
			-- ÕâÀïÐèÒªµ÷ÕûÒ»ÏÂ, Ö»ÐèÒªÅÐ¶ÏEquipSrcµÄÇ°ÈýCái¿×ºÍEquipDestµÄÇ°ÈýCái¿×ÊÇ·ñÓÐÖØ¸´
			local gemType = Lua_GetGemTypeByIndex(nItemIDSrc[i])
			if ( i < 4 ) then
				-- µÃ¿¼ÂÇÄ¿±ê×°±¸Êµ¼Ê´ò¿×ÊýÁ¿, ¿ÉÄÜÃ»ÓÐ´ò¹»Ç°3Cái
				local nMaxSlot = min( 3, hole_count );
				for k=1, nMaxSlot do
					local gemTypeDst = Lua_GetGemTypeByIndex(nItemIDDest[i])
					if gemTypeDst ~= -1 and gemTypeDst == gemType then
						x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_19}")
						return
					end
				end
				local passFlag = 0
				for i, gt in x900011_g_EquipGemTable[equippointDst] do
					if gt == gemType then
						passFlag = 1
						break
					end
				end
				if passFlag == 0 then
					x900011_NotifyTips( sceneId, selfId,"#{BSQKY_20110506_18}")
					return
				end
			end
		end
	end
	--¿ªÊ¼Ö´ÐÐÇ¬À¤ÒÆ
	--2019-10-2 00:08:49 ¸ü»»ÐÂµÄÖ´ÐÐÂß¼­ åÐÒ£×Ó
	local nNullTable = {}
	local nGemTable_Final = {0,0,0,0}; --Ä¿±ê×°±¸µÄ×îÖÕ±¦Ê¯ÐÅÏ¢
	local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nScorePos)
	local IsBind = LuaFnGetItemBindStatus( sceneId, selfId, nScorePos );
	local nScoreIndex = {nGem1,nGem2,nGem3,nGem4}
	nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nDetPos)
	local nDetIndex = {nGem1,nGem2,nGem3,nGem4}
	for i = 1,4 do
		if nDetIndex[i] <= 0 then
			nGemTable_Final[i] = nScoreIndex[i];
		end
	end
	--Çå³ýÔ­×°±¸±¦Ê¯ÐÅÏ¢
	for i = 0,3 do
		LuaFnRemoveGemFromItem(sceneId,selfId,nScorePos,i);
		if nGemTable_Final[i + 1] > 0 then
			LuaFnAddNewGemToItem(sceneId,selfId,nDetPos,nGemTable_Final[i + 1]);
		end
	end
	if IsBind == 1 then
		if LuaFnGetItemBindStatus( sceneId, selfId, nDetPos ) ~= 1 then
			LuaFnItemBind( sceneId, selfId, nDetPos );
		end
	end
	--±¦Ê¯ÆÀ·ÖË¢ÐÂ
	x900011_RefreshEquipGemGrade(sceneId,selfId,nScorePos)
	x900011_RefreshEquipGemGrade(sceneId,selfId,nDetPos)
	
	x900011_NotifyTips( sceneId, selfId, "#{BSQKY_20110506_23}")
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	local PlayerName = GetName(sceneId,selfId)
	local nDetInfo = GetBagItemTransfer( sceneId, selfId, nDetPos )
	local str = format( "#{_INFOUSR%s} #HSØ døng bäo thÕch càn khôn di d¶i chÑc nång còn nguyên ð¸a ðem trang b¸ Bäo ThÕch cû chuy¬n d¶i ðªn  #{_INFOMSG%s}#H , th§t sñ là không c¥n t¯n nhi«u sÑc.",PlayerName,nDetInfo)
	AddGlobalCountNews(sceneId, str)
end
--**********************************
--ÇëÇó±¦Ê¯ÐÅÏ¢--Ç¬À¤ÒÆ×¨ÓÃ
--**********************************
function x900011_XYJ_AskDisplaceGem(sceneId,selfId,nPos,nType)
	local nUiCommandID = 0
	--·Ç·¨Ìá½»º¯Êý»áµ¼ÖÂµôÒýÇæ£¬½â¾öµôÒýÇæÐèÒª¼ÓÇviênÐ¶Ï¡¶Î´²âÊÔ¡· 2021-2-22 22:29:17 BYÒ×Çà
	if nPos < 0 or nPos > 29 or nPos == nil then --¼ì²â±³°ü¸ñ×ÓÎ»ÖÃÊÇ·ñÔÚºÏÀí·¶Î§ÄÚ
		x900011_NotifyTips( sceneId, selfId,"Bäo thÕch càn khôn di d¶i giám sát ðªn dæ li®u l²i, vui lòng gØi ði chü nhóm d¸ch thanh:Error-num-nPos-"..nPos)
		return
	end
	if nType == nil then
		x900011_NotifyTips( sceneId, selfId,"Bäo thÕch càn khôn di d¶i giám sát ðªn dæ li®u l²i, vui lòng gØi ði chü nhóm d¸ch thanh:Error-nil-nType-01")
		return
	end
	if nType ~= 0 and nType ~= 1 then --¿Í»§¶ËÖ»»á´«µÝ0»òÕß1£¬ÆäËû¾ùÎª´Û¸ÄµÄ¶ñÒâÊý¾Ý.²»ÖªµÀ´«µÝ¿ÕÖµnil»áÊ²Ã´Çé¿ö
		x900011_NotifyTips( sceneId, selfId,"Bäo thÕch càn khôn di d¶i giám sát ðªn dæ li®u l²i, vui lòng gØi ði chü nhóm d¸ch thanh:Error-num-nType-"..nType)
		return
	end
	--Ô´×°±¸
	if nType == 0 then
		nUiCommandID = 1000000109
	else
		nUiCommandID = 1000000108
	end
	local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nPos)
	local nGemData = {nGem1,nGem2,nGem3,nGem4}
	BeginUICommand(sceneId)
	for i = 1,4 do
		UICommand_AddInt(sceneId,nGemData[i]);
	end
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,nUiCommandID)
end
--**********************************
--¸ù¾ÝÎïÆ·ÐòÁÐºÅÀ´»ñµÃÎïÆ·µÄÀàÐÍ
--**********************************
function Lua_GetGemTypeByIndex( itemTblIdx )
    if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = mod( itemTblIdx, 100000 )
    local itemType = floor( tmpValue / 1000 )
    return itemType
end
--============================================
--±¦Ê¯Õª³ý½Ó¿Ú
--·µ»ØÖµ 0:³É¹¦£¨µÍ¼¶±¦Ê¯Õª³ý·û£© 1:ÎÞ´Ë×°±¸ 2:±¦Ê¯Î»ÖÃ´íÎó 3:×°±¸ÉÏÃ»ÓÐ±¦Ê¯ 4:×°±¸·Ç·¨ 8:ÐèÒª±¦Ê¯Õª³ý·û 9:³É¹¦£¨¸ß¼¶±¦Ê¯Õª³ý·û£©
--============================================
function x900011_ReomveProc(sceneId,selfId, EquipIndex, GemIndex, MatIndex)	
	
	--Õª³ý·´À¡ÌØÐ´
	if GetMissionFlag(sceneId,selfId,MF_SEPCIALGEM_MODEL) == 1 then
		return 9
	end
	local equip_point = LuaFnGetBagEquipType(sceneId,selfId, EquipIndex)
	if equip_point == -1 then
		return 1
	elseif equip_point == 2 then --Ô­ÓÐÊ±×°ÒÑÌæ»»Îª 2ºÅÎ» ÁôÏÂ´Ë´úÂë
		return 4
	end
	
	local gem_type = GetGemEmbededType(sceneId,selfId, EquipIndex, GemIndex)
--	AddGlobalCountNews( sceneId,"gem_type "..gem_type)
	if gem_type == 0 then
		return 3
	end
	if gem_type == -1 then
		return 4
	end
	local gem_index = LuaFnGetItemTableIndexByIndex( sceneId, selfId, MatIndex )
--	if equip_point == 16 then --Ê±×°ÌØÐ´ SUNYAN 20181218  Ô­ÓÐÊ±×°ÒÑÌæ»»Îª 2ºÅÎ» ´Ë´¦´úÂë·ÏÆú
--		if LuaFnGetAvailableItemCount(sceneId, selfId,30503136) < 1then
--		    return 8
--		end
--	    LuaFnDelAvailableItem(sceneId,selfId,30503136,1)
--	    return 9
--	end
	if gem_index == 30900012 then  --µÍ¼¶±¦Ê¯Õª³ý·û
		return 0
	elseif (gem_index >= 30900036 and gem_index <= 30900044) then  --¸ß¼¶±¦Ê¯Õª³ý·û
		return 9
	else
		return 8
	end
end
--============================================
--±¦Ê¯Õª³ý½Ó¿Ú
--±¦Ê¯Õª³ýºóµÄÏà¹Ø´¦Àí£¨·¢ËÍÊÀ½ç¹«¸æ£©
--============================================
function x900011_SplitGemSucceed(sceneId,selfId, EquipPos, GemPos, MatPos)
	
	--Õª³ý·´À¡ÌØÐ´
	if GetMissionFlag(sceneId,selfId,MF_SEPCIALGEM_MODEL) == 1 then
		LuaFnEraseItem(sceneId,selfId,GemPos)
		return
	end
    --Ôö¼ÓÌØÐ§
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
    local CharmId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, MatPos )
	local CharmId2 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, GemPos ) --ÐÂÔö byÒ×Çà
    --´óÓÚµÈÓÚ3¼¶ÒÔÉÏ¸ß¼¶±¦Ê¯Õª³ý·ûÊ¹ÓÃÕª³ý³É¹¦·¢³öÊÀ½ç¹«¸æ
    if (CharmId >= 30900038 and CharmId <= 30900044) then  --¸ß¼¶±¦Ê¯Õª³ý·û
		   local PlayerName = GetName(sceneId,selfId)
		   local GemInfo = GetBagItemTransfer( sceneId, selfId, GemPos )
		   local MatInfo = GetBagItemTransfer( sceneId, selfId, MatPos )
	    str = format( "#H#{_INFOUSR%s}C¥m #{_INFOMSG%s} mi®ng l¦m b¦m, chï th¤y #{_INFOMSG%s} ch§m rãi bóc ra, không h« t±n thß½ng, th§t sñ là cñc ph¦m chi phù!", PlayerName, MatInfo, GemInfo)
	    AddGlobalCountNews(sceneId,str)
	end
	x900011_RefreshEquipGemGrade(sceneId,selfId,EquipPos,GemPos) --±¦Ê¯ÆÀ·ÖË¢ÐÂ
end
--============================================
--²ÄÁÏµã½ð
--============================================
function x900011_MaterialLeveUpEx(sceneId,selfId,nPos1,nPos2)
	local nLevel = GetLevel(sceneId,selfId)
	if nLevel < 80 then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_24}" )
	    return
	end
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 1 then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_20}" )
	    return
	end
	local nMaterialItem = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos1 )
	if nMaterialItem ~= 20501003 and nMaterialItem ~= 20501008 and nMaterialItem ~= 20502003 and nMaterialItem ~= 20502008 then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_15}" )
	    return
	end
	local nMaterialItem_DJS = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos2 )
	if nMaterialItem_DJS ~= 38002573 and nMaterialItem_DJS ~= 38002595 then --[BUG 25] ÐÂÔö°ó¶¨µã½ðÓñ BY Ò×Çà
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_14}" ) --ÎÄ±¾:ÄúÉÐÎ´·ÅÈëµã½ðÓñ£¬ÎÞ·¨½øÐÐµã½ð.
	    return
	end
	if GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId) < x900011_g_SJ_CaiLiaoQiangHua_needJiaoZi then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_25}" )
	    return
	end
	local nDJSNum = LuaFnGetAvailableItemCount(sceneId, selfId,nMaterialItem_DJS)
	if nDJSNum < 1 then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_18}" )
	    return
	end
	local nDayNum = GetMissionDataEx(sceneId,selfId,MD_DIANJING_NUM_WEEK)
	if nDayNum >= 5 then
		x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_19}" )
		return
	end
	local nFinalItem = 0
	local nMaterialItemNum = LuaFnGetAvailableItemCount(sceneId, selfId,nMaterialItem)
	if nMaterialItem == 20501003 or nMaterialItem == 20501008 then --ÃÞ²¼
		if nMaterialItemNum < 1 then
			x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_16}" )
			return
		end
		--nFinalItem = 20501009 
		nFinalItem = 20501005 --[BUG 25 ¸üÐÂÖÁ×ðID]
	else
		if nMaterialItemNum < 1 then
			x900011_NotifyTips( sceneId, selfId, "#{ZZQH_180929_17}" )
			return
		end
		--nFinalItem = 20502015
		nFinalItem = 20502005 --[BUG 25 ¸üÐÂÖÁ×ðID]
	end
	SetMissionDataEx(sceneId,selfId,MD_DIANJING_NUM_WEEK,tonumber(nDayNum + 1))
	LuaFnDelAvailableItem(sceneId,selfId,nMaterialItem,1) --²ÄÁÏ¿Û³ý
	LuaFnDelAvailableItem(sceneId,selfId,nMaterialItem_DJS,1) --²ÄÁÏ¿Û³ý
	LuaFnCostMoneyWithPriority( sceneId, selfId,x900011_g_SJ_CaiLiaoQiangHua_needJiaoZi) --¿ÛÇ®
	TryRecieveItem( sceneId, selfId,nFinalItem, 1 )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x900011_NotifyTips( sceneId, selfId, "BÕn ðã ðÕt ðßþc 1 cái "..GetItemName(sceneId,nFinalItem).."." )	
	local strText = format("#Pði¬m thÕch thành kim, chí tôn di®u thª!#{_INFOUSR%s}#P di®u thü sinh hoa, ðem 1 cái %s#P ði¬m kim thành 1 cái %s.",
					GetName(sceneId,selfId),
					GetItemName(sceneId,nMaterialItem),
					GetItemName(sceneId,nFinalItem)) 
	AddGlobalCountNews(sceneId,strText);
end
--============================================
--Ë¢ÐÂ±¦Ê¯ÆÀ·ÖÊý¾Ý
--============================================
function x900011_RefreshEquipGemGrade_Core(sceneId,selfId)
	local Grade = 0
    for i = 100,118 do
	    if i ~= 102 and i ~= 108 and i ~= 117 then 
			local _,Data = LuaFnGetItemCreator(sceneId, selfId, i)
			if Data ~= nil and Data ~= "" then
			    local pos1,pos2,Data = strfind(Data,"&BS(%d%d%d)") 
				if pos1 ~= nil and pos2 ~= nil then 
					if Data ~= nil then 
						Grade = Grade + tonumber(Data)
					end
				end
			end
		end
	end
	--°µÆ÷ÆÀ·ÖÌØÐ´ 2019-10-31 16:50:59 åÐÒ£×Ó
	local nDarkId = LuaFnGetItemTableIndexByIndex( sceneId, selfId,117)
	if nDarkId ~= 0 then
		local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,117)
		local nGemGrade = {nGem1,nGem2,nGem3,nGem4}
		for i = 1,4 do
			if nGemGrade[i] ~= 0 then
				Grade = Grade + LuaFnGetGemGradeInfo(nGemGrade[i]);
			end
		end
	end
	SetMissionData(sceneId,selfId,GEM_GRADE,Grade)
end
--============================================
--¸üÐÂ×°±¸±¦Ê¯Ïà¹ØÆÀ·Ö
--×¢Òâ:´Ë´¦´úÂëÐèÔÚ±¦Ê¯ÏâÇ¶¡¢Õª³ý³É¹¦ºóÊ¹ÓÃ
--EquipBagIndex bagpos01
--GemID ±¦Ê¯±àºÅ
--GemPos ±¦Ê¯Î» ½öÏÞÕª³ýÊ±Ê¹ÓÃ!!!
--============================================
function x900011_RefreshEquipGemGrade(sceneId,selfId,EquipBagIndex,GemPos)
	--x900011_NotifyTips( sceneId, selfId,"EquipBagIndex "..EquipBagIndex )
	local NowGemInfo = {} --±¦Ê¯ÐÅÏ¢×é
	local FinalData = ""
	local GemXiulian,GemJingJie = 0,0
	local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,EquipBagIndex)
	local nGemData = {nGem1,nGem2,nGem3,nGem4}
	for i = 1,4 do
		if nGemData[i] ~= -1 and nGemData[i] ~= 0 then
			tinsert(NowGemInfo,nGemData[i])
		end
	end
	
	for i = 1,getn(NowGemInfo) do --¼ÆËãÔ­ÓÐÆÀ·Ö
		local nGrade_1,nGrade_2 = LuaFnGetGemGradeInfo(NowGemInfo[i]);
		GemXiulian = GemXiulian + nGrade_1
		GemJingJie = GemJingJie + nGrade_2
	end
	if GemPos ~= nil then --´¦ÀíÕª³ýÊ±µÄÌØÊâÇé¿ö!!!
	    local Gem_SplitID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, GemPos )
		local nGrade_1,nGrade_2 = LuaFnGetGemGradeInfo(Gem_SplitID);
		GemXiulian = GemXiulian - nGrade_1
		GemJingJie = GemJingJie - nGrade_2
	end
	--*************************************************
	local _,Data = LuaFnGetItemCreator(sceneId, selfId, EquipBagIndex)
    local FinalGrade = ""
	if GemXiulian > 1 and GemXiulian < 100 then --ÌØÊâÇé¿ö
		FinalGrade = "0"..tostring(GemXiulian)
	end
	if GemXiulian >= 100 and GemXiulian < 1000 then
		FinalGrade = tostring(GemXiulian)
	end
	if GemXiulian == 0 or GemXiulian < 0 then --×öÒ»´Î¼«¶ËÇé¿ö´¦Àí
	    FinalData = ""
    else 
		FinalData = "&BS"..tostring(FinalGrade)
	end
	--x900011_NotifyTips( sceneId, selfId, "FinalData "..FinalData )
	if Data ~= nil and Data ~= "" then
		if strfind(Data,"&BS") ~=nil then
			if getn(NowGemInfo) == 0 then --Ã»ÓÐ±¦Ê¯
			    FinalData = gsub(Data,"&BS(%w%w%w)","")
		    else
				FinalData = gsub(Data,"&BS(%w%w%w)",FinalData)
			end
		else
			FinalData = Data..FinalData
		end
		LuaFnSetItemCreator( sceneId, selfId, EquipBagIndex, FinalData )
	else
		LuaFnSetItemCreator( sceneId, selfId, EquipBagIndex, FinalData )
	end
	--*************************************************
end
--============================================
--Ê±×°ÏâÇ¶Õª³ýÏµÍ³
--190520µã×ºÓÅ»¯
--============================================
function x900011_Cloth_SplitGem(sceneId,selfId,ClothPos,nSelect)
	--ADD 20190226 Ã»ÓÐ¿Õ¼ä½«»áËÀÑ­»·
	local EquipPoint = LuaFnGetBagEquipType( sceneId, selfId, ClothPos )
	if EquipPoint ~= 2 then
		x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_45}" )
		return
	end
	local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)  -----µÃµ½²ÄÁÏÀ¸¿Õ¼ä
	if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
		x900011_NotifyTips( sceneId, selfId,"Cµt ðÕo cø cùng v¾i cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
		return 		 
	end
	--ADD 20190226
	if nSelect < 0 or nSelect > 3 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u l²i, vui lòng không nên tùy ý chïnh sØa Client, nªu không chúng ta s¨ áp døng liên quan thi th¯!" )
	    return
	end
	local Available1 = LuaFnIsItemAvailable(sceneId, selfId, ClothPos)
	if Available1 < 1 then
		x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_45}" )
	    return
	end
	if LuaFnGetAvailableItemCount(sceneId, selfId,30503136) < 1 then
	    x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_80}" )
	    return
	end
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 1 then
	    x900011_NotifyTips( sceneId, selfId, "#HTúi ð° cµt nguyên li®u ch² tr¯ng thiªu 1 cái, không th¬ tiªn hành ph¯i sÑc thanh tr×." )
	    return
	end
	local ClothItem = GetItemTableIndexByIndex(sceneId, selfId, ClothPos)
	
	local equipEmbededGemCount = 0
	local nSign = "&DZ("..strrep("%d",8)..")".."(%w)".."("..strrep("%d",8)..")".."(%w)".."("..strrep("%d",8)..")"
	local GemMsg = {0,0,0}
	local _,GemMsg_Data = LuaFnGetItemCreator( sceneId, selfId, ClothPos)--È¡µÃµ±Ç°ÏâÇ¶ÐÅÏ¢
	if GemMsg_Data ~= nil and GemMsg_Data ~= "" then
		local nGemPos_1,nGemPos_2,nGemID_1,_,nGemID_2,_,nGemID_3 = strfind(GemMsg_Data,nSign)
		if nGemPos_1 ~= nil and nGemPos_2 ~= nil then
			GemMsg[1] = tonumber(nGemID_1)
			GemMsg[2] = tonumber(nGemID_2)
			GemMsg[3] = tonumber(nGemID_3)
		end
		for i = 1,getn(GemMsg) do
			if GemMsg[i] ~= nil and tonumber(GemMsg[i]) ~= 0 then
				equipEmbededGemCount = equipEmbededGemCount + 1
			end
		end
	else
		equipEmbededGemCount = 0
	end
	--´´½¨µã×ºÊý¾Ý×é
	local Gem_Group = {}
	for i = 1,getn(GemMsg) do
		if tonumber(GemMsg[i]) ~= 0 and tonumber(GemMsg[i]) ~= nil then
		    NowGem_ID = tonumber(GemMsg[i])
			tinsert(Gem_Group,NowGem_ID) --ÏÖÓÐµÄ±¦Ê¯Èë×é
		end
	end
	local GemID_Sel = Gem_Group[nSelect]--»ñµÃµã×ºÄÚÈÝ
	--×îºóÒ»viên±¦Ê¯ÌØÐ´
	if equipEmbededGemCount == 1 then
		--Õª³ý¾ÉÏÔÊ¾Ê¯
		LuaFnRemoveGemFromItem(sceneId,selfId,ClothPos,0);
		LuaFnSetItemCreator( sceneId, selfId, ClothPos, gsub(GemMsg_Data,nSign,"") )--Ê±×°Ð´ÈëÊý¾Ý
		local szTransferEquip = GetBagItemTransfer( sceneId, selfId, ClothPos )
		local PosGem_2 = TryRecieveItem(sceneId,selfId,GemID_Sel,1)--¸ø²ðÏÂÀ´µÄµã×º
		local szTransferItem = GetBagItemTransfer( sceneId, selfId, PosGem_2 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		LuaFnDelAvailableItem(sceneId, selfId,30503136,1)
		x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_81}"  )
		local name = GetName( sceneId, selfId )
		local message = format("#W#{_INFOUSR%s}#HTh§t c¦n th§n ðem #W#{_INFOMSG%s}#H cüa #W#{_INFOMSG%s}#H tháo xu¯ng, ð¥y ðü bóc ra, c¥m trên tay th§t sñ là chói l÷i!", name, szTransferEquip, szTransferItem);
		if (message ~= nil) then
			AddGlobalCountNews(sceneId,message)
		end
		return
	end
	tremove(Gem_Group,nSelect)--ÒÆ³ýµã×ºÐÅÏ¢
	--
	local FinalGem_Group = {}
	for i = 1,getn(Gem_Group) do
	    if Gem_Group[i] > 0 then
		    tinsert(FinalGem_Group,Gem_Group[i]) --»ñµÃÕª³ýºó»¹ÓÐÄÇ¼¸Cái±¦Ê¯
		end
	end
	local FinalItemID = 59000000 --×îÖÕ±¦Ê¯ÐÅÏ¢
	if getn(FinalGem_Group) == 2 then
	    local type1,id1 = GetClothGemType(Gem_Group[1])
		local type2,id2 = GetClothGemType(Gem_Group[2])
		--////////////////AÀàÓÅÏÈ¼¶×î¸ß
		if type1 == 1 then
			id1 = id1 * 100
		elseif type2 == 1 then
			id2 = id2 * 100			
		end
		if id1 < 100 and id2 < 100 then --Ã»ÓÐAÀà±¦Ê¯³öÏÖ
			if type1 == 2 then
				id1 = id1 * 100
			elseif type2 == 2 then
				id2 = id2 * 100			
			end
		end
		--////////////////
		FinalItemID = FinalItemID + id1 + id2 --Ó¦¸ÃÃ»ÎÊÌâÁË
	elseif getn(FinalGem_Group) == 1 then --Ö»ÓÐÒ»viên±¦Ê¯µÄÇé¿öÌØÊâ
		FinalItemID = FinalGem_Group[1]
	end
	--*****ÐÂÂß¼­ åÐÒ£×Ó 2019-9-2 09:02:36
	LuaFnRemoveGemFromItem(sceneId,selfId,ClothPos,0);
	LuaFnAddNewGemToItem(sceneId,selfId,ClothPos,FinalItemID);
	--*****
	local Data = ""
	local nNullNum = 0
	for i = 1,3 do
		if FinalGem_Group[i] == nil or FinalGem_Group[i] == "" then
			FinalGem_Group[i] = "00000000"
			nNullNum = nNullNum + 1
		end
		if i ~= 3 then
			Data = Data..tostring(FinalGem_Group[i]).."X"
		else
			Data = Data..tostring(FinalGem_Group[i])
		end
	end
	Data = "&DZ"..Data
	local FinalData = ""
	if nNullNum ~= 3 then
		FinalData = gsub(GemMsg_Data,nSign,Data)
	else
		FinalData = gsub(GemMsg_Data,nSign,"")--ÃÛÓï½ðË¿µÄÔ­Òò£¬ÐÞÕý190520
	end
	LuaFnSetItemCreator( sceneId, selfId, ClothPos, FinalData )--Ê±×°Ð´ÈëÊý¾Ý
	--////////////
	local szTransferEquip = GetBagItemTransfer( sceneId, selfId, ClothPos )
	local PosGem_2 = TryRecieveItem(sceneId,selfId,GemID_Sel,1) --¸ø²ðÏÂÀ´µÄµã×º
	local szTransferItem = GetBagItemTransfer( sceneId, selfId, PosGem_2 )
	--////////////
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	LuaFnDelAvailableItem(sceneId, selfId,30503136,1)
	x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_81}"  )
	local name = GetName( sceneId, selfId )
	local message = format("#W#{_INFOUSR%s}#HTh§t c¦n th§n ðem #W#{_INFOMSG%s}#H cüa #W#{_INFOMSG%s}#H tháo xu¯ng, ð¥y ðü bóc ra, c¥m trên tay th§t sñ là chói l÷i!", name, szTransferEquip, szTransferItem);
	if (message ~= nil) then
		AddGlobalCountNews(sceneId,message)
	end
end
--============================================
--Ê±×°ÏâÇ¶ÏµÍ³
--20190227ÐÞÕý£¬Ôö¼Ó×éÆ¥Åä×öµ½ÍêÃÀµã×º
--============================================
function GetClothGemType(GemID)
    local GemType = mod(GemID,100)
	if GemType >=1 and GemType <= 11 then
	    return 1,GemType
	elseif GemType >=12 and GemType <= 22 then
		return 2,GemType
	elseif GemType >=23 and GemType <= 33 then
		return 3,GemType
	else
		return 0,0
	end
end
function x900011_SetNewClothGem(sceneId,selfId,ClothPos,GemPos)
	
	local FinalItemID = 59000000 --×îÖÕ±¦Ê¯ÐÅÏ¢
	local NowGem_ID = -1
	local Gem_Group = {}
	local NewGenID = GetItemTableIndexByIndex(sceneId, selfId, GemPos)
--	if x900011_g_GemGrade[NewGenID] ~= nil then
--		x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_48}" )
--		return
--	end
	local check1 = 0	
	--//////////////////////»ñÈ¡µ±Ç°Ê¯Í·ÐÅÏ¢
	local GemNum = 0
	local nSign = "&DZ("..strrep("%d",8)..")".."(%w)".."("..strrep("%d",8)..")".."(%w)".."("..strrep("%d",8)..")"
	local _,GemMsg_Data = LuaFnGetItemCreator( sceneId, selfId, ClothPos)--È¡µÃµ±Ç°ÏâÇ¶ÐÅÏ¢
	local GemMsg = {0,0,0}
	if GemMsg_Data ~= nil or GemMsg_Data ~= "" then
		local nGemPos_1,nGemPos_2,nGemID_1,_,nGemID_2,_,nGemID_3 = strfind(GemMsg_Data,nSign)
		if nGemPos_1 ~= nil and nGemPos_2 ~= nil then
			GemMsg[1] = tonumber(nGemID_1)
			GemMsg[2] = tonumber(nGemID_2)
			GemMsg[3] = tonumber(nGemID_3)
		end
		for i = 1,3 do
			if GemMsg[i] ~= nil and tonumber(GemMsg[i]) ~= 0 then
				GemNum = GemNum + 1
			end
		end
	else
		x900011_NotifyTips( sceneId, selfId, "Th¶i Trang dæ li®u d¸ thß¶ng, vui lòng liên h® Túy Giang S½n!E-SETNEWGEM-16" )
		return
	end
	for i = 1,3 do
		if tonumber(GemMsg[i]) ~= 0 then
		    NowGem_ID = tonumber(GemMsg[i])
			if GetClothGemType(NowGem_ID) == GetClothGemType(NewGenID) then
				check1 = check1 + 1
			end
			tinsert(Gem_Group,NowGem_ID) --ÏÖÓÐµÄ±¦Ê¯Èë×é
		end
	end
	
	if check1 > 0 then --ÏÈÀ¹½Ø
	    x900011_NotifyTips( sceneId, selfId, "Không th¬ cùng hi®n có tô ði¬m loÕi hình gi¯ng nhau!" )
	    return	  
	end
	--//////////////////////»ñÈ¡µ±Ç°Ê¯Í·ÐÅÏ¢
	local ClothItem_ID = GetItemTableIndexByIndex(sceneId, selfId, ClothPos)
	
    if GemNum == 1 then --ÕâÀïÊÇµÚ¶þCái±¦Ê¯µÄÏâÇ¶	
	    if GetBagGemCount( sceneId, selfId, ClothPos ) < 2 then
		    x900011_NotifyTips( sceneId, selfId, "An toàn h® th¯ng ki¬m tra ðªn cüa bÕn trò ch½i dæ li®u d¸ thß¶ng! Vui lòng ð×ng phi pháp sØa ð±i Client!" )
			return
		end
		local type1,id1 = GetClothGemType(Gem_Group[1])
		local type2,id2 = GetClothGemType(NewGenID)
		--////////////////AÀàÓÅÏÈ¼¶×î¸ß
        if type1 == 1 then
		    id1 = id1 * 100
		elseif type2 == 1 then
			id2 = id2 * 100			
		end
		if id1 < 100 and id2 < 100 then --Ã»ÓÐAÀà±¦Ê¯³öÏÖ
		    if type1 == 2 then
				id1 = id1 * 100
			elseif type2 == 2 then
				id2 = id2 * 100			
			end
		end
		--////////////////
		FinalItemID = FinalItemID + id1 + id2 --Ó¦¸ÃÃ»ÎÊÌâÁË
		
--		if FinalItemID ~= 0 then
--			x900011_NotifyTips( sceneId, selfId, "FinalID"..FinalItemID )
--		    x900011_NotifyTips( sceneId, selfId, "ID 1 "..id1.."ID 2 "..id2 )
--			return
--		end
        

		local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)
		if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x900011_NotifyTips( sceneId, selfId,"HTúi ð° cµt nguyên li®u ch² tr¯ng thiªu 1 cái, không th¬ tiªp tøc tiªn hành ph¯i sÑc tô ði¬m." )
            return 		 
	    end
		
		local delitem1 = LuaFnDelAvailableItem(sceneId,selfId,30503135,1)
		if delitem1 ~= 1 then
			x900011_NotifyTips( sceneId, selfId, "Th¶i Trang ph¯i sÑc tô ði¬m phù kh¤u tr× th¤t bÕi, ho£c là vui lòng ki¬m tra túi ð° cüa ngß½i có hay không b¸ thêm khóa!" )
			return
		end
		
		--ÐÂÂß¼­ 2019-9-2 09:15:06 åÐÒ£×Ó
		LuaFnRemoveGemFromItem(sceneId,selfId,ClothPos,0);
		LuaFnAddNewGemToItem(sceneId,selfId,ClothPos,FinalItemID);
		--////////////20190227 ADD
		Gem_Group[GemNum + 1] = NewGenID
		local Data = ""
		for i = 1,3 do
			if Gem_Group[i] == nil or Gem_Group[i] == "" then
				Gem_Group[i] = "00000000"
			end
			if i ~= 3 then
				Data = Data..Gem_Group[i].."X"
			else
				Data = Data..Gem_Group[i]
			end
		end
		Data = "&DZ"..Data
		local FinalData = ""
		FinalData = gsub(GemMsg_Data,nSign,Data)
		LuaFnSetItemCreator( sceneId, selfId, ClothPos, FinalData )--ÐÂÊ±×°Ð´ÈëÊý¾Ý
		--////////////
		local szTransferEquip = GetBagItemTransfer( sceneId, selfId, ClothPos )
		local szTransferItem = GetBagItemTransfer( sceneId, selfId, GemPos )
		--////////////
		local ret_de2 = LuaFnEraseItem( sceneId, selfId, GemPos )	--É¾³ýµã×º
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x900011_NotifyTips( sceneId, selfId, "Chúc m×ng bÕn, Th¶i Trang tô ði¬m thành công!"  )
		
		local name = GetName( sceneId, selfId )
		local message = format("#W#{_INFOUSR%s}#HHß¾ng #W#{_INFOMSG%s}#H tô ði¬m ph¯i sÑc #W#{_INFOMSG%s}#H Th¶i Trang nháy m¡t tr· nên s£c sÞ loá m¡t.", name, szTransferEquip, szTransferItem);
		if (message ~= nil) then
			BroadMsgByChatPipe( sceneId, selfId, message, 4 )
		end
	end
	
	if GemNum == 2 then --ÕâÀïÊÇµÚÈýCái±¦Ê¯µÄÏâÇ¶
		if GetBagGemCount( sceneId, selfId, ClothPos ) < 3 then
		    x900011_NotifyTips( sceneId, selfId, "An toàn h® th¯ng ki¬m tra ðªn cüa bÕn trò ch½i dæ li®u d¸ thß¶ng! Vui lòng ð×ng phi pháp sØa ð±i Client!" )
			return
		end
	    local type1,id1 = GetClothGemType(Gem_Group[1])
		local type2,id2 = GetClothGemType(Gem_Group[2])
		local type3,id3 = GetClothGemType(NewGenID)
		--////////////////AÀàÓÅÏÈ¼¶×î¸ß
        if type1 == 1 then
		    id1 = id1 * 10000
		elseif type2 == 1 then
			id2 = id2 * 10000
	    elseif type3 == 1 then
			id3 = id3 * 10000		
		end
		
		if type1 == 2 then
		    id1 = id1 * 100
	    elseif type2 == 2 then
			id2 = id2 * 100
	    elseif type3 == 2 then
			id3 = id3 * 100		
		end
		--////////////////
		FinalItemID = FinalItemID + id1 + id2 + id3 --Ó¦¸ÃÃ»ÎÊÌâÁË
		--x900011_NotifyTips( sceneId, selfId, "FinalID "..FinalItemID )
		
		local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)
		if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x900011_NotifyTips( sceneId, selfId,"HTúi ð° cµt nguyên li®u ch² tr¯ng thiªu 1 cái, không th¬ tiªp tøc tiªn hành ph¯i sÑc tô ði¬m." )
            return 		 
	    end
		
		local delitem1 = LuaFnDelAvailableItem(sceneId,selfId,30503135,1)
		if delitem1 ~= 1 then
			x900011_NotifyTips( sceneId, selfId, "Th¶i Trang ph¯i sÑc tô ði¬m phù kh¤u tr× th¤t bÕi, ho£c là vui lòng ki¬m tra túi ð° cüa ngß½i có hay không b¸ thêm khóa!" )
			return
		end
		
		--ÐÂÂß¼­ 2019-9-2 09:15:06 åÐÒ£×Ó
		LuaFnRemoveGemFromItem(sceneId,selfId,ClothPos,0);
		LuaFnAddNewGemToItem(sceneId,selfId,ClothPos,FinalItemID);
		--////////////20190227 ADD
		Gem_Group[GemNum + 1] = NewGenID
		local Data = ""
		for i = 1,3 do
			if Gem_Group[i] == nil or Gem_Group[i] == "" then
				Gem_Group[i] = "00000000"
			end
			if i ~= 3 then
				Data = Data..Gem_Group[i].."X"
			else
				Data = Data..Gem_Group[i]
			end
		end
		Data = "&DZ"..Data
		local FinalData = ""
		FinalData = gsub(GemMsg_Data,nSign,Data)
		LuaFnSetItemCreator( sceneId, selfId, ClothPos, FinalData )--ÐÂÊ±×°Ð´ÈëÊý¾Ý
		--////////////
		local szTransferEquip = GetBagItemTransfer( sceneId, selfId, ClothPos )
		local szTransferItem = GetBagItemTransfer( sceneId, selfId, GemPos )
		--////////////
		local ret_de2 = LuaFnEraseItem( sceneId, selfId, GemPos )	--É¾³ýµã×º
		local name = GetName( sceneId, selfId )
		local message = format("#W#{_INFOUSR%s}#HHß¾ng #W#{_INFOMSG%s}#H tô ði¬m ph¯i sÑc #W#{_INFOMSG%s}#H Th¶i Trang nháy m¡t tr· nên s£c sÞ loá m¡t.", name, szTransferEquip, szTransferItem);
		if (message ~= nil) then
			BroadMsgByChatPipe( sceneId, selfId, message, 4 )
		end
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x900011_NotifyTips( sceneId, selfId, "Chúc m×ng bÕn, Th¶i Trang tô ði¬m thành công!"  )
	end
end
function x900011_Cloth_Enchase(sceneId,selfId,pos1,pos2)--,pos3,pos4)
	--pos1Ê±×°
	--pos2-4Ê¯Í·
	local EquipPoint = LuaFnGetBagEquipType( sceneId, selfId, pos1 )
	if EquipPoint ~= 2 then
		x900011_NotifyTips( sceneId, selfId, "Các hÕ ð£t vào không phäi Th¶i Trang" )
		return
	end
	local equipEmbededGemCount = 0
	local nSign = "&DZ("..strrep("%d",8)..")".."(%w)".."("..strrep("%d",8)..")".."(%w)".."("..strrep("%d",8)..")"
	local _,GemMsg_Data = LuaFnGetItemCreator( sceneId, selfId, pos1)--È¡µÃµ±Ç°ÏâÇ¶ÐÅÏ¢
	if GemMsg_Data ~= nil and GemMsg_Data ~= "" then
		local nGemPos_1,nGemPos_2,nGemID_1,_,nGemID_2,_,nGemID_3 = strfind(GemMsg_Data,nSign)
		local GemMsg = {}--LuaSplit(GemMsg_Data,",")
		if nGemPos_1 ~= nil and nGemPos_2 ~= nil then
			GemMsg[1] = nGemID_1
			GemMsg[2] = nGemID_2
			GemMsg[3] = nGemID_3
		end
		for i = 1,getn(GemMsg) do
			if GemMsg[i] ~= nil and GemMsg[i] ~= "" then
				if tonumber(GemMsg[i]) ~= 0 then
					equipEmbededGemCount = equipEmbededGemCount + 1
				end
			end
		end
	else
		equipEmbededGemCount = 0
	end
	--local equipEmbededGemCount = GetGemEmbededCount( sceneId, selfId, pos1 ) --ÐÂÐ´·¨
	local GemPos = pos2
--	if equipEmbededGemCount == 0 then --Ö±½Ó×ßÄ¬ÈÏÁ÷³Ì
--	    GemPos = pos2
--	end
--	if equipEmbededGemCount == 1 then
--	    GemPos = pos3
--	end
--	if equipEmbededGemCount == 2 then
--	    GemPos = pos4
--	end
	--////////////ADD 20190227 ÕâÑù·½±ãÐÞÕý
	--x900011_NotifyTips( sceneId, selfId, equipEmbededGemCount )
	if equipEmbededGemCount >= 1 then--Ö±½ÓÐÂÏµÍ³×ßÆð
	    x900011_SetNewClothGem(sceneId,selfId,pos1,GemPos)
		return
	end
	--////////////
	local Available1 = LuaFnIsItemAvailable(sceneId, selfId, pos1)
	local Available2 = LuaFnIsItemAvailable(sceneId, selfId, GemPos)
	if Available1 < 1  or Available2 < 1 then
		x900011_NotifyTips( sceneId, selfId, "N½i này chï có th¬ ð£t vào Th¶i Trang!" )
	    return
	end
	local ClothItem = GetItemTableIndexByIndex(sceneId, selfId, pos1)
	local GemItem = GetItemTableIndexByIndex(sceneId, selfId, GemPos)
	if LuaFnIsItemLocked(sceneId, selfId, pos1) ~= 0 or LuaFnIsItemLocked(sceneId, selfId, GemPos) ~= 0 then
		x900011_NotifyTips( sceneId, selfId, "Th¶i Trang tô ði¬m nguyên li®u ho£c Th¶i Trang ðã bö thêm khóa" )
		return
	end
	local EquipPoint = GetItemEquipPoint( ClothItem )
	local equipType = LuaFnGetBagEquipType( sceneId, selfId, pos1 )
	if EquipPoint~=2 or equipType ~= 2 then--20190226ÐÞÕý
		x900011_NotifyTips( sceneId, selfId, "N½i này chï có th¬ ð£t vào Th¶i Trang½øÐÐµã×º!" )
		return
	end
	--¼ì²é°ó¶¨×´Ì¬
	local GemIsBind = 0
	local nItemIdBind = LuaFnGetItemBindStatus(sceneId, selfId, pos1)
	local nItemIdBind2 = LuaFnGetItemBindStatus(sceneId, selfId, GemPos)
	if nItemIdBind == 1 or nItemIdBind2 == 1 then
		GemIsBind = 1;
	end
	local equipMaxGemCount = GetBagGemCount( sceneId, selfId, pos1 )
	if equipMaxGemCount < 1 then
		x900011_NotifyTips( sceneId, selfId, "Th¶i Trang còn chßa tÕi LÕc Dß½ng (345,270) Y Thiên Thái ð¬ c¡t may" )
		return
	end
	if equipMaxGemCount > equipEmbededGemCount and equipEmbededGemCount >= 3 then
        x900011_NotifyTips( sceneId, selfId, "Th¶i Trang tô ði¬m ðã gi¾i hÕn, không th¬ tái tiªp tøc tô ði¬m"  )  
		return
	end
	
	if equipMaxGemCount <= equipEmbededGemCount or equipEmbededGemCount >= 3 then
	    x900011_NotifyTips( sceneId, selfId, "Th¶i Trang tô ði¬m ðã gi¾i hÕn, không th¬ tái tiªp tøc tô ði¬m"   ) 
		return
	end
	
	local gemType = LuaFnGetItemType( GemItem )
	if not x900011_g_EquipGemTable[equipType] then
	    x900011_NotifyTips( sceneId, selfId, "Th¶i trang này không th¬ tô ði¬m"  )
		return
	end
	local passFlag = 0
	for i, gt in x900011_g_EquipGemTable[equipType] do
		if gt == gemType then
			passFlag = 1
			break
		end
	end
	
--	if passFlag == 0 then
--	    x900011_NotifyTips( sceneId, selfId, "´ËÅäÊÎ²»ÄÜµã×ºÔÚÊ±×°ÉÏ" )
--		return
--	end
    local gemIdx = LuaFnGetItemTableIndexByIndex( sceneId, selfId, GemPos )
--	if x900011_g_GemGrade[gemIdx] ~= nil then
--		x900011_NotifyTips( sceneId, selfId, "#{SZPR_091023_48}" )
--		return
--	end
	local szTransferItem = GetBagItemTransfer(sceneId,selfId,GemPos)
	local delitem1 = LuaFnDelAvailableItem(sceneId,selfId,30503135,1)
	if delitem1 ~= 1 then
		x900011_NotifyTips( sceneId, selfId, "Th¶i Trang ph¯i sÑc tô ði¬m phù kh¤u tr× th¤t bÕi, ho£c là vui lòng ki¬m tra túi ð° cüa ngß½i có hay không b¸ thêm khóa!" )
		return
	end
	local ret = GemEnchasing( sceneId, selfId, GemPos, pos1 )
	if ret and ret == 0 then
		if(GemIsBind == 1 ) then
			LuaFnItemBind( sceneId, selfId, pos1);
		end
		--////////////20190227 ADD
		--190520ÐÞÕý£¬ÒòÎªÃÛÓï½ðË¿µÄÔµ¹Ê£¬ÕâÀïÄ¬ÈÏµÄÊý¾ÝÈ«²¿ÖÃÇ°´¦Àí
		local nFinalData = ""
		if GemMsg_Data == nil then
			nFinalData = "&DZ"..tostring(gemIdx).."X00000000X00000000"
		else
			nFinalData = "&DZ"..tostring(gemIdx).."X00000000X00000000"..GemMsg_Data--gsub(GemMsg_Data,nSign,"&DZ"..tostring(gemIdx).."X00000000X00000000")
		end
		LuaFnSetItemCreator( sceneId, selfId, pos1, nFinalData)
		--////////////
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		local name = GetName( sceneId, selfId )
		local szTransferEquip = GetBagItemTransfer( sceneId, selfId, pos1 )
		
		local NeedMoney = 8000  --BY Ò×Çà¸ù¾Ý¿Í»§¶ËÉè¶¨µÄ½ð±Ò
		if GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId, selfId) < NeedMoney then  --ÐÂÔö½ð±Ò¼ì²â byÒ×Çà [BUG 131-2]
			x900011_NotifyTips( sceneId, selfId,"Ti«n vàng thiªu.")
			return
		else
			LuaFnCostMoneyWithPriority(sceneId,selfId,NeedMoney)
		end
		
		local message = format("#W#{_INFOUSR%s}#HHß¾ng #W#{_INFOMSG%s}#H tô ði¬m ph¯i sÑc #W#{_INFOMSG%s}#H Th¶i Trang nháy m¡t tr· nên s£c sÞ loá m¡t.", name, szTransferEquip, szTransferItem);
		if (message ~= nil) then
			BroadMsgByChatPipe( sceneId, selfId, message, 4 )
		end
		x900011_NotifyTips( sceneId, selfId, "Chúc m×ng bÕn, Th¶i Trang tô ði¬m thành công!"  )
    else
        x900011_NotifyTips( sceneId, selfId, "Th¶i trang tô ði¬m xu¤t hi®n l²i!"  )
		return
	end
end
--============================================
--Ê±×°´ò¿×ÏµÍ³
--============================================
function x900011_Cloth_Split(sceneId,selfId,pos)
	local nItemId = GetItemTableIndexByIndex(sceneId, selfId, pos)
	local EquipPoint = LuaFnGetBagEquipType( sceneId, selfId, pos )
	if EquipPoint ~= 2 then --20190226ÐÞÕý
		x900011_NotifyTips( sceneId, selfId, "Các hÕ ð£t vào không phäi Th¶i Trang" )
		return
	end
	local Bore_Count = GetBagGemCount( sceneId, selfId, pos )
	if 	Bore_Count >= 3 then
		x900011_NotifyTips( sceneId, selfId, "Th¶i Trang tô ði¬m v¸ trí s¯ ðã ðÕt nhi«u nh¤t" )
		return
	end
	local item1 = LuaFnGetAvailableItemCount(sceneId, selfId, 30503134)
	if item1 < 1 then
		x900011_NotifyTips( sceneId, selfId, "Trên ngß¶i các hÕ thiªu Kim Thoa, ho£c ðã thêm khóa" )
		return
	end
	local delitem1 = LuaFnDelAvailableItem(sceneId,selfId,30503134,1)
		if delitem1 < 1 then
		x900011_NotifyTips( sceneId, selfId, "Kh¤u tr× nguyên li®u th¤t bÕi" )
		return
	end

	-- if AddMoney(sceneId,selfId, -NeedMoney) ~= 1 then
		-- x900011_NotifyTips( sceneId, selfId,"Ti«n vàng thiªu.")
		-- return
	-- end
	local NeedMoney = 0  --BY Ò×Çà¸ù¾Ý¿Í»§¶ËÉè¶¨µÄ½ð±Ò
	if Bore_Count == 0 then
		NeedMoney = 3000
	elseif Bore_Count == 1 then
		NeedMoney = 3600
	elseif Bore_Count == 2 then 
		NeedMoney = 4200
	end
	if GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId, selfId) < NeedMoney then  --ÓÅ»¯ÌáÊ¾ºÍ½ð±Ò¼ì²â byÒ×Çà [BUG 131-1]
		x900011_NotifyTips( sceneId, selfId,"Ti«n vàng thiªu.")
		return
	else
		LuaFnCostMoneyWithPriority(sceneId,selfId,NeedMoney)
	end
	AddBagItemSlot( sceneId, selfId, pos )
	local nowBore_Count =  GetBagGemCount( sceneId, selfId, pos )
	while nowBore_Count - Bore_Count ~= 1 do
		AddBagItemSlot( sceneId, selfId, pos )
		nowBore_Count =  GetBagGemCount( sceneId, selfId, pos )
	end
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	local name = GetName( sceneId, selfId )
	local szTransferEquip = GetBagItemTransfer( sceneId, selfId, pos )
	local message = format("#W#{_INFOUSR%s}#HTiêu hao mµt cái #W#{_ITEM30503134}#H là #W#{_INFOMSG%s}#H tång tô ði¬m v¸ trí s¯", name,szTransferEquip );
	if (message ~= nil) then
		BroadMsgByChatPipe( sceneId, selfId, message, 4 )
	end
	x900011_NotifyTips( sceneId, selfId, "Chúc m×ng bÕn, c¡t may Th¶i Trang thành công!"  )
	BeginUICommand( sceneId )
	UICommand_AddInt( sceneId, selfId ) --ÕâÀïÎªtargetÕ¼Î»
	UICommand_AddInt( sceneId, 1 )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  20091027)
	return
end
--============================================
--×°±¸ÐÅÏ¢¼Ì³ÐÏµÍ³
--åÐÒ£×Ó
--2019-7-13 18:10:17ÒýÇæÐÞÕý£¬ÀÏ´úÂëÉ¾³ý£¬ÕâÀï½öÃæÏòÊ±×°
--============================================
function x900011_EQUIP_UPDATE(sceneId,selfId,nPos,nItemID)
	LuaFnEquipTransToNew(sceneId, selfId,nPos,nItemID)
	--È¾É«¸´Ô­
	local _,nNowCharacter =  LuaFnGetItemCreator(sceneId, selfId, nPos)
	if nNowCharacter ~= nil and nNowCharacter ~= "" then
		local nPos1,nPos2,nColorId = strfind(nNowCharacter,"&CO(%w%w%w%w)")
		if nPos1 ~= nil and nPos2 ~= nil then
			LuaFnSetEquipVisual(sceneId,selfId,nPos,tonumber(nColorId))
		end
	end
	return nPos
end
--============================================
--Ú¤¾§Ê¯·ÖÀëÏµÍ³
--============================================
function x900011_OnDoubleGemfenli( sceneId, selfId, g_GemItemPos, g_fenlifuPos)
	if g_GemItemPos == nil or g_GemItemPos == -1 or g_fenlifuPos == nil or  g_fenlifuPos == -1 then
		return
	end
	local nMaterialID = GetItemTableIndexByIndex(sceneId, selfId, g_fenlifuPos)
	if nMaterialID ~= 38000447 and nMaterialID ~= 38000448 then
		x900011_NotifyTips( sceneId, selfId,"#{BSZK_121012_57}" )
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, g_GemItemPos) ~= 0 then
		x900011_NotifyTips( sceneId, selfId,"#{BSZK_121012_17}" )
		return	
	end
	local nGemItemID = GetItemTableIndexByIndex(sceneId, selfId, g_GemItemPos)
	local nMainID, nAssistID, nAssistCount = LuaFnGetDoubleGemInfobyID(nGemItemID)
	if nMainID == 0 then
		x900011_NotifyTips( sceneId, selfId,"#{BSZK_121012_37}" )
		return	
	end
	local nNeedSpaceMater = 1 + nAssistCount
    if LuaFnGetMaterialBagSpace( sceneId, selfId ) < nNeedSpaceMater then
		x900011_NotifyTips( sceneId, selfId,"Túi ð° cüa bÕn thiªu không gian, vui lòng ít nh¤t giæ lÕi"..nNeedSpaceMater.."Cái cµt nguyên li®u cùng v¾i 1 cái cµt ðÕo cø ch² tr¯ng." )
		return	
    end
    if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
		x900011_NotifyTips( sceneId, selfId,"Túi ð° cüa bÕn thiªu không gian, vui lòng ít nh¤t giæ lÕi"..nNeedSpaceMater.."Cái cµt nguyên li®u cùng v¾i 1 cái cµt ðÕo cø ch² tr¯ng." )
		return	
    end
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < x900011_g_DoubleMoney then
        x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_39}" )
        return
	end
	local nIsBind = 0 --¿´¿´ÊÇ²»ÊÇ¸Ã°ó¶¨ÆðÀ´
	if LuaFnGetItemBindStatus(sceneId,selfId,g_fenlifuPos) == 1 or LuaFnGetItemBindStatus(sceneId,selfId,g_GemItemPos) == 1 then
		nIsBind = 1
	end
	--¿ªÊ¼ÕýÊ½Á÷³ÌÁË
	local nOldTrans = GetBagItemTransfer(sceneId,selfId,g_GemItemPos)
	LuaFnCostMoneyWithPriority( sceneId, selfId, x900011_g_DoubleMoney)
	LuaFnDelAvailableItem(sceneId,selfId,nMaterialID,1)--¿Û³ý·ÖÀë·û
	--LuaFnDelAvailableItem(sceneId,selfId,nGemItemID,1)--¿Û³ýÚ¤¾§Ê¯
	LuaFnEraseItem( sceneId, selfId, g_GemItemPos )
	--·¢½±
	local nNewPos_M = TryRecieveItem(sceneId,selfId,nMainID,1)
	local nNewPos_A = 0
	for i = 1,nAssistCount do
		nNewPos_A = TryRecieveItem(sceneId,selfId,nAssistID,1)
		if nIsBind == 1 then
			LuaFnItemBind(sceneId,selfId,nNewPos_A)
		end
	end
	local nNewPos_C = TryRecieveItem(sceneId,selfId,38000446,1)
	if nIsBind == 1 then
		LuaFnItemBind(sceneId,selfId,nNewPos_M)
		LuaFnItemBind(sceneId,selfId,nNewPos_C)
	end
	x900011_NotifyTips( sceneId, selfId,  "Thành công phân ly, ðã ðÕt ðßþc "..nAssistCount.." viên "..GetItemName(sceneId,nAssistID).."." )
	x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_41}" )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	local nMessage = ""
	nMessage = format("#{_INFOUSR%s}#HTh§t c¦n th§n tuân theo #{_INFOMSG%s}#H ðem lên #Y%s#H phân ly xu¯ng dß¾i, và hoàn häo không t±n hao gì  ðã ðÕt ðßþc #Y%s#H viên #Y%s#H cùng mµt cái #Y Bäo ThÕch Trác Kh¡c Phù#H.",
						GetName(sceneId,selfId),
						nOldTrans,
						GetItemName(sceneId,nMainID),
						nAssistCount,
						GetItemName(sceneId,nAssistID))
	BroadMsgByChatPipe(sceneId, selfId, nMessage, 4)
end
--============================================
--Ú¤¾§Ê¯×Á¿ÌÏµÍ³
--20190519ÖØÐ´ºÏ³É·½·¨
--============================================
function x900011_OnDoubleGemzhuoke( sceneId, selfId, Gemzhuoke_MainID, Gemzhuoke_AssistID, Gemzhuoke_MaterPos)
	if not Gemzhuoke_MainID or not Gemzhuoke_AssistID  or not Gemzhuoke_MaterPos then
		return
	end
	--x900011_NotifyTips(sceneId, selfId, "Gemzhuoke_MainID "..Gemzhuoke_MainID.." Gemzhuoke_AssistID "..Gemzhuoke_AssistID.." Gemzhuoke_MaterPos "..Gemzhuoke_MaterPos)
	if LuaFnIsItemLocked(sceneId, selfId, Gemzhuoke_MaterPos) ~= 0 then
		x900011_NotifyTips( sceneId, selfId,"#{BSZK_121012_17}" )
		return	
	end
	local nMaterialID = GetItemTableIndexByIndex(sceneId, selfId, Gemzhuoke_MaterPos)
	if nMaterialID ~= 38000446 and nMaterialID ~= 38000445 then
		x900011_NotifyTips( sceneId, selfId,"#{BSZK_121012_24}" )
		return	
	end
	local nMoneyJZ = GetMoneyJZ(sceneId,selfId)
	local nMoneyJB = GetMoney(sceneId,selfId)
	local nMoneySelf = nMoneyJZ + nMoneyJB
	if nMoneySelf < x900011_g_DoubleMoney then
        x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_29}" )
        return
	end
	local nAssistGemCount, nProductID = LuaFnGetDoubleGemInfo(Gemzhuoke_MainID, Gemzhuoke_AssistID)
	if nAssistGemCount == -1 then
		x900011_NotifyTips( sceneId, selfId,  "Dæ li®u phi pháp!!" )
        return
	end
	if nProductID == 0 then
		x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_23}" )
        return
	end
	local nHaveCount = LuaFnGetAvailableItemCount(sceneId, selfId,Gemzhuoke_AssistID)
	if nHaveCount < nAssistGemCount then
		x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_27}" )
        return
	end
	if LuaFnGetAvailableItemCount(sceneId, selfId,Gemzhuoke_MainID) < 1 then
		x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_18}" )
        return
	end
	local nIsBind = 0 --¿´¿´ÊÇ²»ÊÇ¸Ã°ó¶¨ÆðÀ´
	if LuaFnGetItemBindStatus(sceneId,selfId,Gemzhuoke_MaterPos) == 1 then
		nIsBind = 1
	end
	--¿ªÊ¼ÕýÊ½Á÷³Ì
	LuaFnCostMoneyWithPriority( sceneId, selfId, x900011_g_DoubleMoney)
	LuaFnDelAvailableItem(sceneId,selfId,nMaterialID,1)--¿Û³ý×Á¿Ì·û
	LuaFnDelAvailableItem(sceneId,selfId,Gemzhuoke_MainID,1)--¿Û³ý¿¹ÐÔ±¦Ê¯
	LuaFnDelAvailableItem(sceneId,selfId,Gemzhuoke_AssistID,nAssistGemCount)--¿Û³ýÊôÐÔ±¦Ê¯
	local nNewPos = TryRecieveItem(sceneId,selfId,nProductID,1)
	if nIsBind == 1 then
		LuaFnItemBind(sceneId,selfId,nNewPos)
	end
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_30}" )
	local nMessage = ""
	if nAssistGemCount == 3 then
		nMessage = format("#{_INFOUSR%s}#HCñc là c¦n th§n ðem 3 viên %s#H trác kh¡c ðªn %s#H nµi, quang änh lßu chuy¬n, chßa t×ng dñ ðoán ðßþc vài mänh Bäo ThÕch thª nhßng Nµi Lñc tß½ng dung, hóa thành kì trân#{_INFOMSG%s}#H.",
						GetName(sceneId,selfId),
						GetItemName(sceneId,Gemzhuoke_AssistID),
						GetItemName(sceneId,Gemzhuoke_MainID),
						GetBagItemTransfer(sceneId,selfId,nNewPos))
	elseif nAssistGemCount == 4 then
		nMessage = format("#{_INFOUSR%s}#HCñc là c¦n th§n ðem 4 viên %s#H trác kh¡c ðªn %s#H nµi, quang änh lßu chuy¬n, chßa t×ng dñ ðoán ðßþc vài mänh Bäo ThÕch thª nhßng Nµi Lñc tß½ng dung, hóa thành kì trân#{_INFOMSG%s}#H.",
						GetName(sceneId,selfId),
						GetItemName(sceneId,Gemzhuoke_AssistID),
						GetItemName(sceneId,Gemzhuoke_MainID),
						GetBagItemTransfer(sceneId,selfId,nNewPos))
	end
	BroadMsgByChatPipe(sceneId, selfId, nMessage, 4)
end
--============================================
--²ÄÁÏºÏ³ÉÏµÍ³
--============================================
function x900011_MatirCompose(sceneId,selfId,g_CurNum_PerTime,nIndex,nSubIndex)
--	x900011_NotifyTips( sceneId, selfId, g_CurNum_PerTime.."  "..nIndex.."  "..nSubIndex )
	--if nIndex < 0 or nIndex > 3 then 
	if nIndex < 0 or nIndex > 5 then --[BUG 30] ÐÂÔöÁ½Cái°ó¶¨Ñ¡Ïî BYÒ×Çà 2021-1-8 23:42:11
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-1" )
	end
	if nSubIndex < 0 or nSubIndex > 4 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-2" )
	end
	--ÕûÀíºÏ³ÉÊý¾Ý
	local tSubData = x900011_CaiLiaoCompound_Data[nSubIndex]
	if tSubData == nil then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-3" )
		return
	end	
	local tItem = x900011_CaiLiaoCompound_Item[nIndex]
	if tItem == nil then
	    x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-4" )
		return
	end	
	local needCount = tSubData.needcount
	if needCount == nil or needCount <= 0 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-5" )
		return
	end
	local needMoney = tSubData.needmoney
	if needMoney == nil or needMoney <= 0 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-6" )
		return
	end
	local needLevel = tSubData.needlevel
	if needLevel == nil or needLevel <= 0 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-7" )
		return
	end
	local needItemId = tItem[needLevel].nItemID
	if needItemId == nil or needItemId <= 0 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-8 " )
		return
	end
	local newLevel = tSubData.newlevel
	if newLevel == nil or newLevel <= 0 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-9" )
		return
	end
	local newItemId = tItem[newLevel].nItemID
	if newItemId == nil or newItemId <= 0 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!-10" )
		return
	end
	local nHaveCount = LuaFnGetAvailableItemCount(sceneId, selfId,needItemId)
	if nHaveCount < needCount then
		x900011_NotifyTips( sceneId, selfId,  "Thñc xin l²i, trên ngß¶i các hÕ"..tItem[needLevel].strShowName.."Thiªu"..needCount.."Cái, không th¬ tiªp tøc tiªn hành" )
        return
	end
	local nCanCompoundNum = floor(nHaveCount / 5)
	if g_CurNum_PerTime > nCanCompoundNum then
		x900011_NotifyTips( sceneId, selfId,  "Thñc xin l²i, trên ngß¶i các hÕ"..tItem[needLevel].strShowName.."Không ðü ð¬ hþp thành"..g_CurNum_PerTime.."Cái"..GetItemName(sceneId,newItemId))
        return
	end
	local nMoneyJZ = GetMoneyJZ(sceneId,selfId)
	local nMoneyJB = GetMoney(sceneId,selfId)
	local nMoneySelf = nMoneyJZ + nMoneyJB
	if nMoneySelf < tonumber(tSubData.needmoney) * g_CurNum_PerTime then
        x900011_NotifyTips( sceneId, selfId,  "Thñc xin l²i, trên ngß¶i các hÕ ti«n vàng thiªu, không th¬ tiªp tøc tiªn hành" )
        return
	end
	for i = 1,g_CurNum_PerTime do
        TryRecieveItem( sceneId, selfId, newItemId, 1 )	
	end
	LuaFnDelAvailableItem(sceneId,selfId,needItemId,needCount * g_CurNum_PerTime)
	LuaFnCostMoneyWithPriority( sceneId, selfId, needMoney * g_CurNum_PerTime)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x900011_NotifyTips( sceneId, selfId,  "#HThành công hþp thành "..g_CurNum_PerTime.." Cái "..GetItemName(sceneId,newItemId).."." )
	if newLevel >= 3 then
		local strText = format("#{_INFOUSR%s}#HTräi qua mµt phen c¯ g¡ng, r¯t cøc hþp thành ra"..g_CurNum_PerTime.."Cái"..GetItemName(sceneId,newItemId)..".",GetName(sceneId,selfId)) 
		BroadMsgByChatPipe(sceneId, selfId, strText, 4)
	end
end
--============================================
--±¦Ê¯ºÏ³ÉÏµÍ³
--============================================
function x900011_GemCompose(sceneId,selfId,g_GemTablePos,g_ItemBagIndex,nSel,g_CurrentOdds)
	if g_ItemBagIndex == nil or g_ItemBagIndex == -1 then
		x900011_NotifyTips(sceneId,selfId,"#{KXYH_170608_03}")
		return
	end
	if g_GemTablePos == nil or g_GemTablePos == -1 then
		return
	end
	--g_GemTablePos
	--g_ItemBagIndex item
	--g_CurrentOdds ¸ÅÂÊ£¬¿ÉÒª¿É²»Òª
	if nSel < 0 or nSel > 2 then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp! Vui lòng không nên phi pháp chïnh sØa Client!" )
		return
	end
	local nBindState = LuaFnGetItemBindStatus(sceneId, selfId, g_GemTablePos)
	local itemId1 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, g_GemTablePos )
	local itemId2 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, g_ItemBagIndex )
	
	if itemId1 < 50101001 or itemId1 > 50921409  then
        x900011_NotifyTips( sceneId, selfId,  "Vui lòng trß¾c ð£t vào c¥n Bäo ThÕch hþp thành, tái tiªn hành thao tác." )
		return
    end
	if itemId2 ~= 30900015 and itemId2 ~= 30900016 and itemId2 ~= 30900128  then
		x900011_NotifyTips( sceneId, selfId,  "ERROR "..g_ItemBagIndex )
		x900011_NotifyTips( sceneId, selfId,  "Vui lòng trß¾c ð£t vào c¥n dùng làm hþp thành nguyên li®u Bäo ThÕch hþp thành phù, tái tiªn hành thao tác." )
		return
	end
	local ret = LuaFnIsItemAvailable( sceneId, selfId, g_GemTablePos )
	if ret ~= 1 then
        x900011_NotifyTips( sceneId, selfId,  "c¥n Bäo ThÕch hþp thành không th¬ sØ døng, vui lòng ki¬m tra túi ð°!" )
		return
    end
	ret = LuaFnIsItemAvailable( sceneId, selfId, g_ItemBagIndex )
	if ret ~= 1 then
		x900011_NotifyTips( sceneId, selfId,  "c¥n dùng làm hþp thành nguyên li®u Bäo ThÕch hþp thành phù không th¬ sØ døng, vui lòng ki¬m tra túi ð°!" )
		return
	end
	local GemLevel = GetGemLevel(itemId1)
	--x900011_NotifyTips( sceneId, selfId,GemLevel)
	if GemLevel == 9 and itemId2 ~= 30900128 then --7¼¶±¦Ê¯ºÏ³ÉµÄÏÞÖÆ
		x900011_NotifyTips( sceneId, selfId,  "#{BSHC_090313_1}" )
		return
	end
	if GemLevel >= 9 then --Ä¿Ç°ÉÏÏÞÎª8¼¶
		x900011_NotifyTips( sceneId, selfId,  "#{BSQHB_120830_04}" )
		return
	end
	if x900011_g_RuleTable[GemLevel] == nil then
		x900011_NotifyTips( sceneId, selfId, "Dæ li®u phi pháp!" )
		return
	end
	local nMoneyJZ = GetMoneyJZ(sceneId,selfId)
	local nMoneyJB = GetMoney(sceneId,selfId)
	local nMoneySelf = nMoneyJZ + nMoneyJB
	if nMoneySelf < tonumber(x900011_g_RuleTable[GemLevel].MoneyCost) then
        x900011_NotifyTips( sceneId, selfId,  "Thñc xin l²i, trên ngß¶i các hÕ ti«n vàng thiªu, không th¬ tiªp tøc tiªn hành" )
        return
	end
	local nOdds = 0
	if nSel == 0 and x900011_g_RuleTable[GemLevel] ~= nil and x900011_g_RuleTable[GemLevel].CountTable[5] ~= nil then
		nOdds = x900011_g_RuleTable[GemLevel].CountTable[5].SuccOdds
		if g_ItemBagIndex ~= -1 then
			nOdds = x900011_g_RuleTable[GemLevel].CountTable[5].SuccOddsWithSpecStuff
		end	
	elseif nSel == 1 and x900011_g_RuleTable[GemLevel].CountTable[4] ~= nil  then
		nOdds = x900011_g_RuleTable[GemLevel].CountTable[4].SuccOdds
		if g_ItemBagIndex ~= -1 then
			nOdds = x900011_g_RuleTable[GemLevel].CountTable[4].SuccOddsWithSpecStuff
		end
	elseif nSel == 2 and x900011_g_RuleTable[GemLevel].CountTable[3] ~= nil then
		nOdds = x900011_g_RuleTable[GemLevel].CountTable[3].SuccOdds
		if g_ItemBagIndex ~= -1 then
			nOdds = x900011_g_RuleTable[GemLevel].CountTable[3].SuccOddsWithSpecStuff
		end
	end
    --x900011_NotifyTips( sceneId, selfId,nOdds)
	--0 1 2 5 4 3
	local GemNumber = LuaFnGetAvailableItemCount(sceneId, selfId,itemId1)
	local GemNeedNumber = 0
	if nSel == 0 then
		GemNeedNumber = 5
	elseif nSel == 1 then
		GemNeedNumber = 4
	elseif nSel == 2 then
		GemNeedNumber = 3
	end
	if GemNumber < GemNeedNumber then
		x900011_NotifyTips( sceneId, selfId,format("Bäo ThÕch s¯ lßþng thiªu %s viên, vui lòng xác nh§n sau khi tái thØ.",tostring(GemNeedNumber)))
		return
	end
	local nGemTransfur = GetBagItemTransfer( sceneId, selfId, g_GemTablePos ) --±¦Ê¯trans
	local nItemTransfur = GetBagItemTransfer( sceneId, selfId, g_ItemBagIndex ) --ºÏ³É·ûtrans
	if nOdds == 100 then
		LuaFnDelAvailableItem(sceneId,selfId,itemId1,GemNeedNumber)
		if g_ItemBagIndex ~= -1 then
		    LuaFnDelAvailableItem(sceneId,selfId,itemId2,1)
		end --ÏÈÉ¾³ý£¬ÕâÑù¾Í²»¼ì²é±³°ü¿Õ¼äÁË
        local nGemItemID = itemId1 + 100000
		if mod(floor(itemId1/1000),100) == 21  then
			if mod(itemId1,1000)>10 then --äìÏæQQ1400003003
				nGemItemID = itemId1 + 100000 + 1
			end
		end 
		local nNewPos = TryRecieveItem( sceneId, selfId, nGemItemID , 1 )
		if nBindState == 1 then
			LuaFnItemBind( sceneId, selfId, nNewPos);
		end
		LuaFnCostMoneyWithPriority( sceneId, selfId, tonumber(x900011_g_RuleTable[GemLevel].MoneyCost));
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x900011_NotifyTips( sceneId, selfId, "Hþp thành thành công" )
		x900011_NotifyTips( sceneId, selfId, "Các hÕ hþp thành mµt cái "..GetItemName(sceneId,nGemItemID) )
		if GemLevel >= 3 then
			local strText = format("#{_INFOUSR%s} #HÐem #G"..GemNeedNumber.." Viên #{_INFOMSG%s}#H cùng v¾i 1 miªng #{_INFOMSG%s}#H giao cho Bäo ThÕch công tßþng sau khi, chï th¤y công tßþng v§n ðao nhß th¥n, chï khoäng nØa kh¡c ti®n ðem 1 viên lòe lòe sáng lên  #{_INFOMSG%s}#H trä lÕi cho #{_INFOUSR%s}#H, th§t sñ là ghen t¸ ngß¶i bên ngoài."
							,GetName(sceneId,selfId)
							,nGemTransfur
							,nItemTransfur
							,GetBagItemTransfer(sceneId,selfId,nNewPos)
							,GetName(sceneId,selfId)) 
	        BroadMsgByChatPipe(sceneId, selfId, strText, 4)
		end
	else
		local t1 = random(1,100)
		if t1 <= nOdds then
			LuaFnDelAvailableItem(sceneId,selfId,itemId1,GemNeedNumber)
			if g_ItemBagIndex ~= -1 then
		        LuaFnDelAvailableItem(sceneId,selfId,itemId2,1)
		    end--ÏÈÉ¾³ý£¬ÕâÑù¾Í²»¼ì²é±³°ü¿Õ¼äÁË
            local nGemItemID = itemId1 + 100000
		    if mod(floor(itemId1/1000),100) == 21  then
				if mod(itemId1,1000)>10 then --äìÏæQQ1400003003
					nGemItemID = itemId1 + 100000 + 1
				end
		    end 			
			local nNewPos = TryRecieveItem( sceneId, selfId, nGemItemID , 1 )
			if nBindState == 1 then
				LuaFnItemBind( sceneId, selfId, nNewPos);
			end
			LuaFnCostMoneyWithPriority( sceneId, selfId, tonumber(x900011_g_RuleTable[GemLevel].MoneyCost));
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
			x900011_NotifyTips( sceneId, selfId, "Hþp thành thành công" )
			x900011_NotifyTips( sceneId, selfId, format("Các hÕ hþp thành mµt cái %s","#{_ITEM"..tostring(nGemItemID).."}") )
			if GemLevel >= 3 then
				local strText = format("#{_INFOUSR%s}# HÐem #G"..GemNeedNumber.." Viên #{_INFOMSG%s}#H cùng v¾i 1 miªng #{_INFOMSG%s}#H giao cho Bäo ThÕch công tßþng sau khi, chï th¤y công tßþng v§n ðao nhß th¥n, chï khoäng nØa kh¡c ti®n ðem 1 viên lòe lòe sáng lên  #{_INFOMSG%s}#H trä lÕi cho #{_INFOUSR%s}#H, th§t sñ là ghen t¸ ngß¶i bên ngoài."
							,GetName(sceneId,selfId)
							,nGemTransfur
							,nItemTransfur
							,GetBagItemTransfer(sceneId,selfId,nNewPos)
							,GetName(sceneId,selfId)) 
				BroadMsgByChatPipe(sceneId, selfId, strText, 4)
            end
		else
			LuaFnDelAvailableItem(sceneId,selfId,itemId1,GemNeedNumber)
			if g_ItemBagIndex ~= -1 then
				LuaFnDelAvailableItem(sceneId,selfId,itemId2,1)
		    end
			LuaFnCostMoneyWithPriority( sceneId, selfId, tonumber(x900011_g_RuleTable[GemLevel].MoneyCost));
			x900011_NotifyTips( sceneId, selfId, "Hþp thành th¤t bÕi" )
			if GemLevel >= 3 then
				local strText = format("#{_INFOUSR%s}#HTräi qua mµt phen c¯ g¡ng, chÆng nhæng ko có thành công hþp thành ".."#{_ITEM"..tostring(nGemItemID).."}".." Ngßþc lÕi t±n th¤t vô ích "..GemNeedNumber.." viên#{_ITEM"..tostring(itemId1).."} Ðáng tiªc ðáng tiªc!",GetName(sceneId,selfId)) 
				BroadMsgByChatPipe(sceneId, selfId, strText, 4)
		    end
		end
	end
end
--**********************************
--»ñÈ¡±¦Ê¯µÈ¼¶
--**********************************
function GetGemLevel(ID)
	local GemLevel = floor(mod(ID,10000000) / 100000)
	return GemLevel
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900011_NotifyTips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end