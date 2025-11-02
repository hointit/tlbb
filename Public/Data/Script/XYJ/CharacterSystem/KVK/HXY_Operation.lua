--ºÀÏÀÓ¡²Ù×÷
--2019-11-8 16:07:18 åÐÒ£×ÓÉè¼Æ

x880006_g_ScriptId = 880006
x880006_g_HXYName = {"Thanh long Hào Hi®p „n","BÕch h± Hào Hi®p „n","Chu Tß¾c Hào Hi®p „n","Huy«n Vû Hào Hi®p „n"}
x880006_g_LongQuanWat_UnLock = 38001113;
x880006_g_LongQuanWat_Lock = 38001114
x880006_g_HXXunZhang_UnLock = 38001087;
x880006_g_HXXunZhang_Lock = 38001088
x880006_g_HXYSign = "&XY(%w%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)"
x880006_g_DWIndex = {"A01", "A02", "A03", "A04", "A05", "A06", "A07", "A08", "A09", "A10", "B01", "B02", "B03", "B04", "B05", "B06", "B07", "B08", "B09", "B10", "D01", "D02", "D03", "D04", "D05", "D06", "D07", "D08", "D09", "D10", "E01", "E02", "E03", "E04", "E05", "E06", "E07", "E08", "E09", "E10", "C01", "C02", "C03", "C04", "C05", "C06", "C07", "C08", "C09", "C10", "F01", "F02", "F03", "F04", "F05", "F06", "F07", "F08", "F09", "F10", "G01", "G02", "G03", "G04", "G05", "G06", "G07", "G08", "G09", "G10", "H01", "H02", "H03", "H04", "H05", "H06", "H07", "H08", "H09", "H10", "I01", "I02", "I03", "I04", "I05", "I06", "I07", "I08", "I09", "I10", "N01", "N02", "N03", "N04", "N05", "N06", "N07", "N08", "N09", "N10", "O01", "O02", "O03", "O04", "O05", "O06", "O07", "O08", "O09", "O10", "P01", "P02", "P03", "P04", "P05", "P06", "P07", "P08", "P09", "P10", "Q01", "Q02", "Q03", "Q04", "Q05", "Q06", "Q07", "Q08", "Q09", "Q10", "J01", "J02", "J03", "J04", "J05", "J06", "J07", "J08", "J09", "J10", "K01", "K02", "K03", "K04", "K05", "K06", "K07", "K08", "K09", "K10", "L01", "L02", "L03", "L04", "L05", "L06", "L07", "L08", "L09", "L10", "M01", "M02", "M03", "M04", "M05", "M06", "M07", "M08", "M09", "M10", }
x880006_g_HXYEffectName = {
	[ 1 ] = "Tän Công",		-- É¢¹¦
	[ 2 ] = "Phong „n",		-- ·âÓ¡
	[ 3 ] = "Vây kh¯n",		-- Î§À§
	[ 4 ] = "Th¤t Minh",		-- Ê§Ã÷
	[ 5 ] = "Ma Tí",		-- Âé±Ô
	[ 6 ] = "Phong Huy®t",		-- ·âÑ¨
	[ 7 ] = "Hôn Mê",		-- »èË¯
}
--**********************************
-- ºÀÏÀÓ¡ÍÑÂä
--**********************************
function x880006_HXY_TakeOut(sceneId,selfId,nIsCancel)
	local nHXYBaseData = GetMissionData(sceneId,selfId,HXY_EQUIPID);
	if nHXYBaseData == 0 then
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x880006_NotifyTip( sceneId, selfId, "#{ResultText_15}" )
		return
	end
	local nHXYID = 10159000 + floor(nHXYBaseData/1000000);
	
	local nLevel = LuaFnEnumHXYBaseData(sceneId,nHXYID,1);
	if nLevel == -1 then
		return
	end	
	local nNewPos = LuaFnTryRecieveItemIgnoreFatigueState(sceneId,selfId,nHXYID,1);
	local nHXYEnhacneAndDW = GetMissionData(sceneId,selfId,HXY_EQUIPDATA_1); --»ñÈ¡´¢´æµÄÈ«¾Ö±äÁ¿ :ºÀÏÀÓ¡µÄµñÎÄÐÅÏ¢
	local nHXYGemData = {345,346,347,348}
	local nHXYGemID = {0,0,0,0}
	local nHXYHoleNum = mod(nHXYEnhacneAndDW,10);
	LuaFnSetEquipSlot(sceneId,selfId,nNewPos,nHXYHoleNum);
	for i=1,4 do
		nHXYGemID[i] = GetMissionData(sceneId,selfId,nHXYGemData[i]);
		if LuaFnGetGemGradeInfo(nHXYGemID[i]) > 0 then
			LuaFnAddNewGemToItem(sceneId,selfId,nNewPos,nHXYGemID[i])
		end
	end
	--Ç¿»¯ÉèÖÃ
	local nStrongLevel = mod(floor(nHXYEnhacneAndDW/10),100)
	if nStrongLevel > 0 and nStrongLevel <= 99 then
		LuaFnSetEquipEnhanceLevel(sceneId,selfId,nNewPos,nStrongLevel);
	end
	--¼ø¶¨ÉèÖÃ
	local JudgeData = GetMissionData(sceneId,selfId,HXY_EQUIP_APT_DATA);
	local nIsJudge = mod(floor(nHXYBaseData/100000),10)
	if nIsJudge == 1 then
		LuaFnJudgeApt(sceneId,selfId,nNewPos)
		local nJudge_1 = mod(floor(JudgeData/1000000),1000)
		local nJudge_2 = mod(floor(JudgeData/1000),1000)
		LuaFnSetEquipAptitude(sceneId, selfId, nNewPos, 0,nJudge_1)
		LuaFnSetEquipAptitude(sceneId, selfId, nNewPos, 1,nJudge_2)
	end
	--¿ÌÃúÉèÖÃ
	local nIsKM = mod(floor(nHXYBaseData/10000),10)
	if nIsKM == 1 then
		LuaFnEquipLock(sceneId,selfId,nNewPos)
	end
	--ÎÄ±¾ÉèÖÃ
	local nEquipLevel = mod(nHXYBaseData,1000);
	nEquipLevel = format("%03d",nEquipLevel)
	local nHXYCreator = "&XY"..nEquipLevel;
	local nHXYEffect_1 = GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1);
	local nHXYEffect_2 = GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2);
	local nHXYEffectTab1 = MathCilCompute_4_In(nHXYEffect_1);
	for i=1,4 do
		if nHXYEffectTab1[i] < 10 then
			nHXYEffectTab1[i] = "0"..nHXYEffectTab1[i];
		end
		nHXYCreator = nHXYCreator..nHXYEffectTab1[i];
	end
	local nHXYEffectTab2 = MathCilCompute_4_In(nHXYEffect_2);
	for i=1,3 do
		if nHXYEffectTab2[i] < 10 then
			nHXYEffectTab2[i] = "0"..nHXYEffectTab2[i];
		end
		nHXYCreator = nHXYCreator..nHXYEffectTab2[i];
	end
	
	--µñÎÆÐÅÏ¢
	--ÀýÈç 21051000 -- 21/051000
	local nHXYDW_1 = mod(floor(nHXYEnhacneAndDW/1000000),1000)
	local nHXYDW_2 = mod(floor(nHXYEnhacneAndDW/1000),1000)
--	x880006_NotifyTip( sceneId, selfId, "nHXYDW_1 :"..nHXYDW_1.."     nHXYDW_2:"..nHXYDW_2)
	
	local nDWData = ""
	if nHXYDW_1 ~= 0 or nHXYDW_2 ~= 0 then
		if nHXYDW_1 ~= 0 then
			nDWData = "&DW"..x880006_g_DWIndex[nHXYDW_1]
		end
		if nHXYDW_2 ~= 0 then
			nDWData = nDWData..x880006_g_DWIndex[nHXYDW_2]
		else 
			nDWData = nDWData.."000"
		end
	end
	
--	x880006_NotifyTip( sceneId, selfId, "µñÎÄÐÅÏ¢ HXY_EQUIPDATA_1 :"..nHXYEnhacneAndDW)
--	x880006_NotifyTip( sceneId, selfId, "´´½¨ÐÅÏ¢ nDWData :"..nDWData)
	LuaFnSetItemCreator(sceneId,selfId,nNewPos,nHXYCreator..nDWData);--ÉèÖÃ×°±¸´´½¨ÕßÐÅÏ¢ ***ÖØÒª***
	--Êý¾Ý¸´Ô­
	for i = 343,351 do
		SetMissionData(sceneId,selfId,i,0)
	end
	--½»»»ÌØÐ´
	if nIsCancel == nil then
		LuaFnCancelSpecificImpact(sceneId,selfId,7517)
		LuaFnRefreshEngine(sceneId,selfId)
		DispatchUICommand( sceneId, selfId, 1000000130 )
	end
	--LuaFnRefreshHumanData(sceneId,selfId)--Ë¢ÐÂÈËÎïÈ«²¿Êý¾Ý  byÒ×ÇàÆÁ±ÎÊÔÊÔ£¬»á²»»á¼õÇá·þÎñ¶ËÑ¹Á¦
end
--**********************************
-- ºÀÏÀÓ¡´©´÷
--**********************************
function x880006_UseHXY(sceneId,selfId,nPos)
	if nPos == nil then
		return
	end
	-- local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )--Í¨¹ý±³°ü¸ñ×Ó²éµ½¸ÃÎïÆ·ÊÇÄÄÖÖ×°±¸£¨Èç¹û²»ÊÇ×°±¸£¬Ôò·µ»Ø -1£©
	-- if nEquipPoint ~= 21 then
		-- return
	-- end
	local nHXYId = LuaFnGetItemTableIndexByIndex(sceneId,selfId,nPos)--È¡µ±Ç°Î»ÖÃµÄÎïÆ·ÖÖÀà£¬¾ÍÊÇ×°±¸ID
	
	if nHXYId == 0 then
		return
	end
	--ÑéÖ¤ºÏ·¨ÐÔ
	local nLevel = LuaFnEnumHXYBaseData(sceneId,nHXYId,1);
	if nLevel == -1 then
		return
	end
	--ÅÐ¶Ïµ±Ç°ÈÝÆ÷ÓÐÎÞ×°±¸
	local nHXYBaseData = GetMissionData(sceneId,selfId,HXY_EQUIPID);--»ñÈ¡È«¾Ö±äÁ¿:ÒÑ×°±¸ºÀÏÀÓ¡ID
	if nHXYBaseData ~= 0 then
		--´æÔÚ×°±¸£¬½»»»ÈÝÆ÷Êý¾Ý
		--ÏÈ¶ÁÈ¡È«²¿Êý¾Ý
		local nHXYSign = mod(nHXYId,100);
		local nIsJudge = LuaFnIsJudgeApt(sceneId, selfId, nPos);
		--´Ë´¦¼ø¶¨ÖµÌØÐ´
		local n351Data = 0
		local nJudgeLev1,nJudgeLev2 = 0,0
		if nIsJudge == 1 then --000 000
			nJudgeLev1 = LuaFnGetEquipAptitude(sceneId, selfId, nPos, 0)
			nJudgeLev2 = LuaFnGetEquipAptitude(sceneId, selfId, nPos, 1)
			n351Data = nJudgeLev1 * 1000000 + nJudgeLev2 * 1000
		end
		--ÄÍ¾Ã»ñÈ¡
		local nDur = GetBagItemDur(sceneId,selfId,nPos)
		--¿ÌÃú¼ì²é
		local nIsEquipLock = LuaFnIsEquipLock(sceneId, selfId, nPos);
		--ÃÜÂë¼ÓËø¼ì²é
		local nIsEquipPWLock = LuaFnGetItemPLock(sceneId,selfId,nPos);
		--³É³¤µÈ¼¶
		local nGrowLevel = 1;
		local nEffect = {0,0,0,0,0,0,0}
		local _,szAuthor =  LuaFnGetItemCreator(sceneId, selfId, nPos);  --´©´÷Ê±£¬»ñÈ¡×°±¸ÖÐ´¢´æµÄÊýÖµ
		if szAuthor ~= nil then
		-- &XY(%w%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w) 
		 --&XY   030    01    01    00    00    00    00    00
			local Pos1,Pos2,nGrowLevelS,nEffect_1,nEffect_2,nEffect_3,nEffect_4,nEffect_5,nEffect_6,nEffect_7 = strfind(szAuthor,x880006_g_HXYSign)
			if Pos1 ~= nil and Pos2 ~= nil then
				nGrowLevel = tonumber(nGrowLevelS);
				nEffect[1] = tonumber(nEffect_1)
				nEffect[2] = tonumber(nEffect_2)
				nEffect[3] = tonumber(nEffect_3)
				nEffect[4] = tonumber(nEffect_4)
				nEffect[5] = tonumber(nEffect_5)
				nEffect[6] = tonumber(nEffect_6)
				nEffect[7] = tonumber(nEffect_7)
			end
		end
		--343
		local n343Data = nHXYSign * 1000000 + nIsJudge * 100000 + nIsEquipLock * 10000 + nIsEquipPWLock * 1000 + nGrowLevel
		--Ç¿»¯»ñÈ¡
		local nEnchanceLev = LuaFnGetEquipEnhanceLevel(sceneId,selfId,nPos);

		--344 µñÎÆÊý¾Ý
		local nDWIndex_1,nDWIndex_2 = 0,0
		if szAuthor ~= nil then
			local pos1,pos2,nDW_1,nDW_2 = strfind( szAuthor,"&DW(%w%w%w)(%w%w%w)")
			if pos1 ~= nil and pos2 ~= nil then
				for i = 1,getn(x880006_g_DWIndex) do
					if x880006_g_DWIndex[i] == nDW_1 then
						nDWIndex_1 = i;
					end
					if x880006_g_DWIndex[i] == nDW_2 then
						nDWIndex_2 = i;
					end
				end
			end
		end
		local hole_count = GetBagGemCount(sceneId,selfId,nPos);
		local n344Data = nDWIndex_1 * 1000000 + nDWIndex_2 * 1000 + nEnchanceLev * 10 + hole_count

		
		local n344Data = nDWIndex_1 * 1000000 + nDWIndex_2 * 1000 + nEnchanceLev * 10 + hole_count
		local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nPos);
		local nGemData = {nGem1,nGem2,nGem3,nGem4}
		--349
		local n349Data = MathCilCompute_4_Out({nEffect[1],nEffect[2],nEffect[3],nEffect[4]})
		--350
		local n350Data = MathCilCompute_4_Out({nEffect[5],nEffect[6],nEffect[7],0})
		--×°±¸Ïú»Ù
		LuaFnEraseItem(sceneId,selfId,nPos)
		--ÍÑÂäµ±Ç°×°±¸
		x880006_HXY_TakeOut(sceneId,selfId,0)
		--Êý¾Ý±£´æ
		SetMissionData(sceneId,selfId,HXY_EQUIP_APT_DATA,n351Data)
		SetMissionData(sceneId,selfId,HXY_EQUIPID,n343Data)
		SetMissionData(sceneId,selfId,HXY_EQUIPDATA_1,n344Data)--000 000 00 0  ´¢´æÉèÖÃµñÎÄÐÅÏ¢
		for i = 1,4 do
			SetMissionData(sceneId,selfId,344 + i,nGemData[i])
		end
		SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1,n349Data)
		SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2,n350Data)
		LuaFnRefreshEngine(sceneId,selfId)
		DispatchUICommand( sceneId, selfId, 1000000130 )
		return
	end
	--½»»»´úÂëÖ´ÐÐÍê±Ï END --
	
	local nHXYSign = mod(nHXYId,100); --ÎïÆ·IDÈ¡Ä££¬ ÀýÈç10159001/100 =10159
	local nIsJudge = LuaFnIsJudgeApt(sceneId, selfId, nPos); --»ñÈ¡¼ø¶¨Öµ 0Î´¼ø¶¨ 1ÒÑ¼ø¶¨
	--´Ë´¦¼ø¶¨ÖµÌØÐ´
	local n351Data = 0
	local nJudgeLev1,nJudgeLev2 = 0,0
	if nIsJudge == 1 then --000 000
		nJudgeLev1 = LuaFnGetEquipAptitude(sceneId, selfId, nPos, 0) --»ñÈ¡×°±¸×ÊÖÊ1
		nJudgeLev2 = LuaFnGetEquipAptitude(sceneId, selfId, nPos, 1) --»ñÈ¡×°±¸×ÊÖÊ2
		--x880006_NotifyTip( sceneId, selfId, "nJudgeLev1 "..nJudgeLev1.."nJudgeLev2"..nJudgeLev2 ) ----²âÊÔÊä³ö
		n351Data = nJudgeLev1 * 1000000 + nJudgeLev2 * 1000
	end
	SetMissionData(sceneId,selfId,HXY_EQUIP_APT_DATA,n351Data) --´¢´æºÀÏÀÓ¡×°±¸×ÊÖÊÊýÖµ
	--ÄÍ¾Ã»ñÈ¡
	local nDur = GetBagItemDur(sceneId,selfId,nPos)
	--¿ÌÃú¼ì²é
	local nIsEquipLock = LuaFnIsEquipLock(sceneId, selfId, nPos);
	--ÃÜÂë¼ÓËø¼ì²é
	local nIsEquipPWLock = LuaFnGetItemPLock(sceneId,selfId,nPos);
	--³É³¤µÈ¼¶
	local nGrowLevel = 1;
	local nEffect = {0,0,0,0,0,0,0}
	local _,szAuthor =  LuaFnGetItemCreator(sceneId, selfId, nPos); 
--	x880006_NotifyTip( sceneId, selfId, "szAuthor "..szAuthor ) ----²âÊÔÊä³ö
	if szAuthor ~= nil then
		-- nGrowLevelS  nEffect_1        ...          nEffect_7
		-- &XY(%w%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)
		-- &XY   030    01    01    00    00    00    00    00
		local Pos1,Pos2,nGrowLevelS,nEffect_1,nEffect_2,nEffect_3,nEffect_4,nEffect_5,nEffect_6,nEffect_7 = strfind(szAuthor,x880006_g_HXYSign)
		--x880006_NotifyTip( sceneId, selfId, "Pos1 :"..Pos1.."Pos2:"..Pos2.."nGrowLevelS:"..nGrowLevelS.."nEffect_1:"..nEffect_1.."nEffect_2"..nEffect_2.."nEffect_3"..nEffect_3 )
		if Pos1 ~= nil and Pos2 ~= nil then
			nGrowLevel = tonumber(nGrowLevelS);
			nEffect[1] = tonumber(nEffect_1)
			nEffect[2] = tonumber(nEffect_2)
			nEffect[3] = tonumber(nEffect_3)
			nEffect[4] = tonumber(nEffect_4)
			nEffect[5] = tonumber(nEffect_5)
			nEffect[6] = tonumber(nEffect_6)
			nEffect[7] = tonumber(nEffect_7)
		end
	end
	
	--ºÀÏÀÓ¡ID £¨343£©
	local n343Data = nHXYSign * 1000000 + nIsJudge * 100000 + nIsEquipLock * 10000 + nIsEquipPWLock * 1000 + nGrowLevel
	SetMissionData(sceneId,selfId,HXY_EQUIPID,n343Data) --´¢´æºÀÏÀÓ¡µÄID
	
	--Ç¿»¯»ñÈ¡
	local nEnchanceLev = LuaFnGetEquipEnhanceLevel(sceneId,selfId,nPos); --µñÎÆÇ¿»¯µÈ¼¶
	--x880006_NotifyTip( sceneId, selfId, "nEnchanceLev "..nEnchanceLev ) ----²âÊÔÊä³ö
	
	--µñÎÆÊý¾Ý£¨344£©
	local nDWIndex_1,nDWIndex_2 = 0,0
	if szAuthor ~= nil then
		--´ÓµÀ¾ß´´½¨ÕßÐÅÏ¢ÖÐ¶ÁÈ¡µñÎÄÐÅÏ¢ &DWD01F01(Ë«¼«µñÎÄ)
		local pos1,pos2,nDW_1,nDW_2 = strfind( szAuthor,"&DW(%w%w%w)(%w%w%w)")
		if pos1 ~= nil and pos2 ~= nil then
			--x880006_g_DWIndex
			--x880006_NotifyTip( sceneId, selfId, "µñÎÄÐÅÏ¢»ñÈ¡¡¤¡¤nDW_1 :"..nDW_1.."  nDW_2:"..nDW_2 ) ----²âÊÔÊä³ö
			for i = 1,getn(x880006_g_DWIndex) do 		--²éÑ¯Ò»¼¶µñÎÆÀàÐÍ£¬ÖµÎªÊý×éµÄµÚ¼¸Î»
				if x880006_g_DWIndex[i] == nDW_1 then
					nDWIndex_1 = i;						
				end
				if x880006_g_DWIndex[i] == nDW_2 then	--²éÑ¯¶þ¼¶µñÎÄÀàÐÍ£¬ÖµÎªÊý×éµÄµÚ¼¸Î»
					nDWIndex_2 = i;
				end
			end
		end
	end
--	x880006_NotifyTip( sceneId, selfId, "µñÎÄÐÅÏ¢×ª»»ÕûÊý¡¤¡¤nDW_1£¨nDWIndex_1£© :"..nDWIndex_1.."  nDW_2£¨nDWIndex_2£©:"..nDWIndex_2 ) ----²âÊÔÊä³ö
	--¼ÆËãÀýÈçD01 F01
	--D01*1000000 + F01*1000 + 0 + 0  = 21 * 1000000 + 51 * 1000 + 0 + 0 =21051000
	local hole_count = GetBagGemCount(sceneId,selfId,nPos); --¿×Êý
	--x880006_NotifyTip( sceneId, selfId, "hole_count "..hole_count ) ----²âÊÔÊä³ö

	
	local n344Data = nDWIndex_1 * 1000000 + nDWIndex_2 * 1000 + nEnchanceLev * 10 + hole_count

	--x880006_NotifyTip( sceneId, selfId, "´¢´æÖÐn344Data:HXY_EQUIPDATA_1 "..n344Data ) ----²âÊÔÊä³ö
	SetMissionData(sceneId,selfId,HXY_EQUIPDATA_1,n344Data) --´¢´æºÀÏÀÓ¡µñÎÄÐÅÏ¢

	--¿×Êý»ñÈ¡ 345
	local nGem1,nGem2,nGem3,nGem4 = LuaFnGetGemInfoInEquip(sceneId,selfId,nPos);
	local nGemData = {nGem1,nGem2,nGem3,nGem4}
	for i = 1,4 do
		SetMissionData(sceneId,selfId,344 + i,nGemData[i])
	end
	--349
	local n349Data = MathCilCompute_4_Out({nEffect[1],nEffect[2],nEffect[3],nEffect[4]})
	SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1,n349Data)
	--350
	local n350Data = MathCilCompute_4_Out({nEffect[5],nEffect[6],nEffect[7],0})
	SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2,n350Data)
	--×°±¸Ïú»Ù
	LuaFnEraseItem(sceneId,selfId,nPos)
	--×°±¸³£×¤ ±ØÐë¸³Óè£¬·ñÔò²»Óè½áËãÊôÐÔ
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,7517, 0)
	--ÊôÐÔ½áËã
	LuaFnRefreshEngine(sceneId,selfId)
	DispatchUICommand( sceneId, selfId, 1000000130 )
	--LuaFnRefreshHumanData(sceneId,selfId)--Ë¢ÐÂÈËÎïÈ«²¿Êý¾Ý byÒ×ÇàÆÁ±ÎÊÔÊÔ£¬»á²»»á¼õÇá·þÎñ¶ËÑ¹Á¦
end
--**********************************
-- ºÀÏÀÓ¡ÖØÖý
--**********************************
function x880006_HXY_SwitchType(sceneId,selfId,nPos,nSelectType)
	if nPos == nil or nSelectType == nil then
		return
	end
	local guildid 	= GetHumanGuildID(sceneId,selfId)
	local cityguildid = GetCityGuildID(sceneId, selfId, sceneId)
	--ÅÐ¶ÏÊÇ²»ÊÇ°ï»á³ÉÔ±
	if guildid ~= cityguildid then
		x880006_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_166}" )
		return
	end
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 21 then
		x880006_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_167}" )
		return
	end
	if nSelectType < 1 or nSelectType > 4 then
		x880006_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_168}" )
		return
	end
	local nHXYId = LuaFnGetItemTableIndexByIndex(sceneId,selfId,nPos)
	local nType = LuaFnEnumHXYBaseData(sceneId,nHXYId,2);
	if nType == -1 then
		x880006_NotifyTip( sceneId, selfId, StringTable_GetData(335))
		return
	end
	if nType == nSelectType then
		x880006_NotifyTip( sceneId, selfId, format("Hào Hi®p „n cüa bÕn hi®n tÕi là:%s , không c¥n ðúc lÕi.",x880006_g_HXYName[nType]))
		return
	end
	--ÅÐ¶Ï¼ÓËø
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x880006_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_170}" )
		return
	end
	local nItemNum = LuaFnMtl_GetCostNum(sceneId,selfId,x880006_g_LongQuanWat_Lock,x880006_g_LongQuanWat_UnLock);
	if nItemNum < 1 then
		x880006_NotifyTip( sceneId, selfId, "#{HXYSJ_141031_171}" )
		return
	end
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < 10000 then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_172}" )
		return
	end
	--²ÄÁÏÏûºÄ
	LuaFnCostMoneyWithPriority( sceneId, selfId, 10000);
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x880006_g_LongQuanWat_Lock,x880006_g_LongQuanWat_UnLock);
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--¿ªÊ¼ÖØÖý
	local nResetItemId = LuaFnGetHXYSwitchType(sceneId,nHXYId,nSelectType);
	if nResetItemId == -1 then
		x880006_NotifyTip( sceneId, selfId, StringTable_GetData(335))
		return
	end
	LuaFnEquipTransToNew(sceneId,selfId,nPos,nResetItemId);
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 149, 0)
	x880006_NotifyTip( sceneId, selfId, format("bÕn hoàn thành ðúc lÕi thao tác, Hào Hi®p „n cüa bÕn ðúc lÕi là:%s.",x880006_g_HXYName[nSelectType]))
end
--**********************************
-- ºÀÏÀÓ¡Éý¼¶
--**********************************
function x880006_HXY_LevelUp(sceneId,selfId)
	local nHXYBaseData = GetMissionData(sceneId,selfId,HXY_EQUIPID);
	if nHXYBaseData == 0 then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_103}" )
		return
	end
	local nEquipLevel = mod(nHXYBaseData,1000);
	if nEquipLevel == 100 then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_104}" )
		return
	end
	local nNeedXunZhang = LuaFnGetHXYCostData(sceneId,nEquipLevel)
	local nItemNum = LuaFnMtl_GetCostNum(sceneId,selfId,x880006_g_HXXunZhang_Lock,x880006_g_HXXunZhang_UnLock);
	if nItemNum < nNeedXunZhang then
		x880006_NotifyTip( sceneId, selfId, format("#Hthñc xin l²i, Tång lên hi®n tÕi Hào Hi®p „n C¤p trß·ng thành c¥n %s cái Hào Hi®p huân chß½ng, bÕn hi®n tÕi ðÕo cø s¯ lßþng thiªu.",nNeedXunZhang) )
		return
	end
	--IDÉý¼¶²Ù×÷
	local nFinalBaseData = nHXYBaseData
	local nHXYID = 10159000 + floor(nHXYBaseData/1000000);
	local nHXYLevel = LuaFnEnumHXYBaseData(sceneId,nHXYID,1);
	local nHXYType = LuaFnEnumHXYBaseData(sceneId,nHXYID,2);
	local nNewHXYItemId = LuaFnGetHXYNewId(sceneId,nHXYLevel,nHXYType,nEquipLevel)
--	if nNewHXYItemId == -1 then
--		x880006_NotifyTip( sceneId, selfId, StringTable_GetData(335))
--		return
--	end
	nEquipLevel = nEquipLevel + 1
--	AddGlobalCountNews(sceneId,"nNewHXYItemId "..nNewHXYItemId)
	if nNewHXYItemId ~= nHXYID and nNewHXYItemId ~= -1 then
		--Éý½×
		local nHXYSign = mod(nNewHXYItemId,100);
		nFinalBaseData = nHXYSign * 1000000 + mod(nHXYBaseData,1000000);
	end
	--ç·Ó¡¶îÍâÐ§¹û±ä»¯
	local nHXYOldEffectNum = LuaFnEnumHXYBaseData(sceneId,nHXYID,5);
	local nHXYEffectNum = LuaFnEnumHXYBaseData(sceneId,nNewHXYItemId,5);
	if nHXYEffectNum > nHXYOldEffectNum and nHXYOldEffectNum < 7 then
		local nEffectData_1 = MathCilCompute_4_In(GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1))
		local nEffectData_2 = MathCilCompute_4_In(GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2))
		if nHXYEffectNum < 5 then
			nEffectData_1[nHXYEffectNum] = 1
		else
			nEffectData_2[nHXYEffectNum - 4] = 1
		end
		--349
		local n349Data = MathCilCompute_4_Out(nEffectData_1)
		SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1,n349Data)
		--350
		local n350Data = MathCilCompute_4_Out(nEffectData_2)
		SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2,n350Data)
	end
	--µÈ¼¶±ä»¯
	nFinalBaseData = nFinalBaseData + 1
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nNeedXunZhang,x880006_g_HXXunZhang_Lock,x880006_g_HXXunZhang_UnLock);
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	SetMissionData(sceneId,selfId,HXY_EQUIPID,nFinalBaseData)
	x880006_NotifyTip( sceneId, selfId,format("#HbÕn tiêu hao  %s cái Hào Hi®p huân chß½ng ðem Hào Hi®p „n C¤p trß·ng thành Tång lên ðªn c¤p %s.",nNeedXunZhang,nEquipLevel))
	--ÊôÐÔ½áËã
	LuaFnRefreshEngine(sceneId,selfId)
	DispatchUICommand( sceneId, selfId, 1000000130 )
	return
end
--**********************************
-- ºÀÏÀÓ¡Ð§¹ûÉý¼¶
--**********************************
function x880006_HXY_EffectLevelUp(sceneId,selfId,nIndex)
	if nIndex < 1 or nIndex > 7 then
		return
	end
	local nHXYBaseData = GetMissionData(sceneId,selfId,HXY_EQUIPID);
	if nHXYBaseData == 0 then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_112}" )
		return
	end
	local nNowEffectLev = 0
	local nEffectData_1 = MathCilCompute_4_In(GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1))
	local nEffectData_2 = MathCilCompute_4_In(GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2))
	if nIndex < 5 then
		nNowEffectLev = nEffectData_1[nIndex];
	else
		nNowEffectLev = nEffectData_2[nIndex - 4];
	end
		
	local nHXYID = 10159000 + floor(nHXYBaseData/1000000);
	local nNeedGongXun,nLevelLimt,nSubTime = LuaFnEnumHXYEffect(sceneId,nIndex - 1,nNowEffectLev);
	if nNeedGongXun == -1 then
		x880006_NotifyTip( sceneId, selfId, StringTable_GetData(335))
		return
	end
	local nGongXun = GetMissionData(sceneId,selfId,HXY_MILITARYXIUWEI);
	if nGongXun < nNeedGongXun then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_113}" )
		return
	end
	local nEquipLevel = mod(nHXYBaseData,1000);
	if nEquipLevel < nLevelLimt then
		x880006_NotifyTip( sceneId, selfId, format("thñc xin l²i, chï có cüa bÕn Hào Hi®p „n C¤p trß·ng thành ðÕt c¤p %s, m¾i có th¬ tiªp tøc Tång lên Hào Hi®p thø ¤n hi®u quä này.",nLevelLimt) )
		return
	end
	local nOperationLev = 0;
	if nIndex < 5 then
		nEffectData_1[nIndex] = nEffectData_1[nIndex] + 1;
		nOperationLev = nEffectData_1[nIndex]
	else
		nEffectData_2[nIndex - 4] = nEffectData_2[nIndex - 4] + 1;
		nOperationLev = nEffectData_2[nIndex - 4]
	end
	--»ñÈ¡µ±Ç°ÒÑÓÐµÄÐ§¹ûÊýÁ¿
	local nHXYHaveEffect = 0;
	for i = 1,7 do
		if i < 5 then
			if nEffectData_1[i] > 0 then
				nHXYHaveEffect = nHXYHaveEffect + 1;
			end
		else
			if nEffectData_2[i - 4] > 0 then
				nHXYHaveEffect = nHXYHaveEffect + 1;
			end
		end
	end
	local nHXYLevel = LuaFnEnumHXYBaseData(sceneId,nHXYID,1);
	local nHXYEffectNum = LuaFnEnumHXYBaseData(sceneId,nHXYID,5);
	if nHXYHaveEffect > nHXYEffectNum then
		x880006_NotifyTip( sceneId, selfId, format("thñc xin l²i, bÕn hi®n tÕi chï có th¬ kích hoÕt %s cái Hào Hi®p thø ¤n hi®u quä.",nHXYEffectNum) )
		x880006_NotifyTip( sceneId, selfId, format("Hào Hi®p „n c¤p trß·ng thành Tång lên ðªn c¤p %s sau ðó m¾i có th¬ kích hoÕt kª tiªp Hào Hi®p thø ¤n hi®u quä.",nHXYLevel + 1) )
		return
	end
	--¹¦Ñ«¿Û³ý
	SetMissionData(sceneId,selfId,HXY_MILITARYXIUWEI,nGongXun - nNeedGongXun);
	--Êý¾Ý´æµµ
	--349
	local n349Data = MathCilCompute_4_Out(nEffectData_1)
	SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1,n349Data)
	--350
	local n350Data = MathCilCompute_4_Out(nEffectData_2)
	SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2,n350Data)
	if nOperationLev == 1 then
		--x880006_g_HXYEffectName
		x880006_NotifyTip( sceneId, selfId, format("bÕn thành công kích hoÕt Hào Hi®p thø ¤n hi®u quä: Giäm mi­n %s trÕng thái.",x880006_g_HXYEffectName[nIndex]) )
		x880006_NotifyTip( sceneId, selfId, format("hi®n tÕi Hào Hi®p thø ¤n hi®u quä: Giäm mi­n %s trÕng thái c¤p là c¤p 1.",x880006_g_HXYEffectName[nIndex]) )
	elseif (nOperationLev > 1 and nOperationLev < 30) then
		x880006_NotifyTip( sceneId, selfId, format("bÕn thành công thång c¤p Hào Hi®p thø ¤n hi®u quä này, bÕn thuµc vào %s trÕng thái th¶i, giäm mi­n th¶i gian kh¯ng chª %s giây.",x880006_g_HXYEffectName[nIndex],tostring(nSubTime/1000)) )
		x880006_NotifyTip( sceneId, selfId, format("hi®n tÕi Hào Hi®p thø ¤n hi®u quä: Giäm mi­n %s trÕng thái c¤p là c¤p 1.",x880006_g_HXYEffectName[nIndex]) )
	elseif (nOperationLev == 30) then
		x880006_NotifyTip( sceneId, selfId, format("chúc m×ng cüa bÕn Hào Hi®p thø ¤n hi®u quä: Giäm mi­n %s th¶i gian kh¯ng chª ðã Tång lên ðªn c¤p cao nh¤t!",x880006_g_HXYEffectName[nIndex]) )
	end
	--½çÃæË¢ÐÂ
	DispatchUICommand( sceneId, selfId, 1000000130 )
end
--**********************************
-- ºÀÏÀÓ¡Ð§¹ûÖØÖÃ
--**********************************
function x880006_ResetHXYEffect(sceneId,selfId,nPos)
	if nPos < 0 or nPos > 29 then
		return
	end
	local nHXYBaseData = GetMissionData(sceneId,selfId,HXY_EQUIPID);
	if nHXYBaseData == 0 then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_125}" )
		return
	end
	local nEffect_1 = GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1)
	local nEffect_2 = GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2)
	if nEffect_1 == 0 and nEffect_2 == 0 then
		x880006_NotifyTip( sceneId, selfId,  "#{HXYSJ_141031_126}" )
		return
	end
	local nHXYId = LuaFnGetItemTableIndexByIndex(sceneId,selfId,nPos)
	local nDel = LuaFnDelAvailableItem(sceneId,selfId,nHXYId,1);
	if nDel == 1 then
		--ÖØÖÃ´úÂë
		local nEffectData_1 = MathCilCompute_4_In(GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1))
		local nEffectData_2 = MathCilCompute_4_In(GetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2))
		local nAllGongXun = 0;
		for i = 1,7 do
			local nOperationLev = 0;
			if i < 5 then
				nOperationLev = nEffectData_1[i]
			else
				nOperationLev = nEffectData_2[i - 4]
			end
			if nOperationLev > 0 and nOperationLev <= 20 then
				for j = 0,nOperationLev do
					nAllGongXun = nAllGongXun + LuaFnEnumHXYEffect(sceneId,i - 1,j);
				end
			end
		end
--		x880006_NotifyTip( sceneId,selfId,"Success "..nAllGongXun);
		SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_1,0)
		SetMissionData(sceneId,selfId,HXY_EQUIP_EFFECT_2,0)
		SetMissionData(sceneId,selfId,HXY_MILITARYXIUWEI,GetMissionData(sceneId,selfId,HXY_MILITARYXIUWEI) + nAllGongXun);
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 149, 0)
		x880006_NotifyTip( sceneId,selfId,"#{HXYSJ_141031_128}");
	else
		x880006_NotifyTip( sceneId,selfId,"#{HXYSJ_141031_123}" );
	end
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x880006_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end