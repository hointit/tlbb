--**********************************
--ÁîÅÆÏµÍ³
--Author£ºåÐÒ£×Ó
--QQ:857904341
--[BUG 160]Ê¹ÓÃLuaFnSetItemCreatorÃ»ÎÊÌâ£¬Ê¹ÓÃLuaFnSetEquipItemCreatorExµôÏß
--**********************************
--20161110   Í£Ö¹×Ô¶¯Éýsao
--201406284  Ë¢ÐÂÁîÅÆ¼¼ÄÜ½çÃæ
--2019050801 ·¢ËÍµ±Ç°ÁîÅÆsaoc¤pÒÔ¼°Ê§°Ü´ÎÊý£¬²¢Ë¢ÐÂ½çÃæ
--½Å±¾ºÅ
x880010_g_ScriptId = 880010
x880010_g_NeedGcp_RlGradeUp = {200,300,400,500}	--ÁîÅÆÉý½×ÐèÒªµÄ°ï¹±
x880010_g_NeedMoney_Star = 20000 --ÁîÅÆÉýsaoÐèÒªµÄ½ð±Ò
x880010_g_XQ_NeedMoney = 100000 --ÁîÅÆÏâÇ¶ÐèÒªµÄ½ð±Ò
x880010_g_nRS_Data = {
	 {20800001,1,21000,2069,"A"},
	 {20800002,1,200,20,"B"},
	 {20800003,1,200,20,"C"},
	 {20800004,1,200,20,"D"},
	 {20800005,1,200,20,"E"},
	 {20800006,1,200,20,"F"},
	 {20800007,2,300,25,"G"},
	 {20800008,2,300,25,"H"},
	 {20800009,2,300,25,"I"},
	 {20800010,2,300,25,"J"},
	 {20800011,3,100,4,"K"},
	 {20800012,3,100,4,"L"},
	 {20800013,3,100,4,"M"},
	 {20800014,3,100,4,"N"},
	 {20800015,4,2400,148,"O"},
	 {20800016,4,2400,148,"P"},
	 {20800017,4,2800,162,"Q"},
	 {20800018,4,2800,162,"R"},
	 {20800019,4,2600,155,"S"},
	 {20800020,4,1000,42,"T"},
	}

x880010_g_RsLevelUp_NeedItem_Num = {
6,6,6,7,7,7,9,9,9,12,12,12,16,16,16,21,21,21,27,27,27,34,34,34,42,42,42,
51,51,51,61,61,61,72,72,72,84,84,84,97,97,97,111,111,111,126,126,126,126
}--±¦ÖéÉýc¤pÐèÒªµÄôä´äÐÄ¾«ÊýÁ¿
x880010_g_SJ_NeedMoney = 50000 --±¦ÖéÉýc¤pËùÐèµÄ½ð±ÒÊýÁ¿
x880010_g_ZC_NeedMoney = 100000--±¦ÖéÕª³ýËùÐèµÄ½ð±ÒÊýÁ¿
x880010_g_ZC_NeedBangGong = 100 --Õª³ýËùÐè°ï¹±
x880010_g_JS_NeedJiaoZi = 100000; --»÷ËéËùÐèµÄ½»×Ó
x880010_g_GiveXinJingNum = {-- »÷Ëé»ñµÃÐÄ¾«ÊýÁ¿
	0, 6, 12, 18, 25,
	32, 39, 48, 57, 66,
	78, 90, 102, 118, 134,
	150, 171, 192, 213, 240,
	267, 294, 328, 362, 396,
	438, 480, 522, 573, 624,
	675, 736, 797, 858, 930,
	1002, 1074, 1158, 1242, 1326,
	1423, 1520, 1617, 1728, 1839,
	1950, 2076, 2202, 2328, 2454,
	};
x880010_g_nLPExAttr = {--ÍØÕ¹ÊôÐÔ
		["A"]= {5070,5710,6350,6990,7630,8270,8910,9550,10190,"#c009933Gi¾i hÕn SL"},
		["B"]= {4196,4846,5496,6146,6796,7446,8096,8746,9396,"#c009933Gi¾i hÕn khí"},
		["C"]= {18,22,26,20,24,28,32,36,40,"#c009933Giäm kháng bång"},
		["D"]= {18,22,26,20,24,28,32,36,40,"#c009933Giäm kháng höa"},
		["E"]= {18,22,26,20,24,28,32,36,40,"#c009933Giäm kháng huy«n"},
		["F"]= {18,22,26,20,24,28,32,36,40,"#c009933Giäm kháng ðµc"},
		["G"]= {10,14,18,22,26,30,34,38,42,"#c009933T¤t cä thuµc tính"},
		["H"]= {2,3,4,5,6,8,10,11,12,"#c009933Chí MÕng"},
		["I"]= {2,3,4,5,6,7,8,9,10,"#c009933Kháng Chí MÕng"},
		["J"]= {2,3,4,5,6,7,8,9,10,"#c009933NgoÕi công c½ bän"},
		["K"]= {2,3,4,5,6,7,8,9,10,"#c009933Nµi công c½ bän"},
		}
x880010_g_ResetExAttr_NeedMoney = {20000,40000,60000} --ÍØÕ¹ÊôÐÔÖØÏ´ÐèÒª½ð±Ò
x880010_g_SkillQH_NeedMoney = 100000 --ÖØÏ´¼¼ÄÜËùÐèµÄ½ð±Ò
x880010_g_StarExAttr = {0.1,0.14,0.2,0.28,0.4,0.55,0.75,1,1.3} ---saoc¤p¶ÔÓ¦µÄÊôÐÔÏµÊý¼Ó³É
x880010_g_StarSkill = {200,280,400,560,800,1100,1500,2000,2600} ---saoc¤p¶ÔÓ¦¼¼ÄÜµÄÊôÐÔÏµÊý¼Ó³É

--**********************************
-- ¼¼ÄÜÖØÏ´
--**********************************
function x880010_RL_SwitchSkill(sceneId,selfId,nPos,nBuffID)
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_SkillQH_NeedMoney then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_208}" )--HÄúÉíÉÏµÄ½»×Ó»ò½ð±ÒÊýÁ¿²»×ã£¬ÎÞ·¨½øÐÐ±¾´ÎÇÐ»».
		return
	end
	--¿´¿´µÈc¤p
	local nLPID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	local nLP_Level = mod(nLPID,10)
	if nLP_Level ~= 5 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_223}" )
		return
	end
	--BHZB_140521_206	#HÉÐÎ´Ñ§Ï°¸Ã±»¶¯¼¼ÄÜ£¬ÎÞ·¨ÇÐ»».
	--#HÄúËùÑ¡ÔñµÄ±»¶¯¼¼ÄÜÐèÒªÁîÅÆ´ïµ½%ssao·½¿ÉÉúÐ§£¬ÇëÏÈÌáÉý×°±¸saoc¤p.
	local nSkillTable = {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X"}
	if nSkillTable[nBuffID] == nil then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_205}" )
		return
	end
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_223}" )
		return
	end
	local nFinalData = ""
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		if nSkill == nSkillTable[nBuffID] then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_207}" )--HÄúËùÑ¡ÔñµÄÓëµ±Ç°ÁîÅÆµÄ±»¶¯¼¼ÄÜÏàÍ¬£¬ÇëÑ¡ÔñÆäËû±»¶¯¼¼ÄÜ.
			return
		end
		nSkill = nSkillTable[nBuffID]
		nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..nStarNum_LP..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
		LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_SkillQH_NeedMoney)
		LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_209}" )--HÁîÅÆ»ñµÃÁËÐÂµÄ±»¶¯¼¼ÄÜ.
	end
end
function x880010_LP_GetSkill(sceneId,selfId)
		 for i = 13000,13211 do
		    LuaFnCancelSpecificImpact(sceneId,selfId,i)
		 end
		 for i = 20000,20178 do
		    LuaFnCancelSpecificImpact(sceneId,selfId,i)
		 end
         local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, 109);
		 if nCreaterData == nil then
		    return
		 end		 
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
    if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
	     local Buff = {[0] = 13000,
		               [1] = 13019,
					   [2] = 13038,
					   [3] = 13057,
					   [4] = 13076,
					   [5] = 13104,
					   [6] = 13123,
					   [7] = 13133,
					   [8] = 13143,
					   [9] = 13153,
					   [10] = 13163,
					   [11] = 13182,
					   [12] = 13193,

					   [13] = 20000,
					   [14] = 20017,
					   [15] = 20034,
					   [16] = 20091,
					   [17] = 20119,
					   [18] = 20129,
					   [19] = 20149,
					   [20] = 20139,
					   [21] = 20159,
					   [22] = 20169,
					   [23] = 20149,
		 }
	local nSignTable = {["A"] = 0,	["B"] = 1,	["C"] = 2,	["D"] = 3,	["E"] = 4,	["F"] = 5,	["G"] = 6,	["H"] = 7,	["I"] = 8,	["J"] = 9,	["K"] = 10,	["L"] = 11,	["M"] = 12,	["N"] = 13,	["O"] = 14,	["P"] = 15,	["Q"] = 16,	["R"] = 17,	["S"] = 18,	["T"] = 19,	["U"] = 20,	["V"] = 21,	["W"] = 22,	["X"] = 23}
		 for i = 1,13 do
		     if nSignTable[nSkill] ~= nil then			    
			    LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,Buff[nSignTable[nSkill]]-1 + nStarNum_LP,0)
			    break
			 end
		 end
	end
end
--**********************************
-- ÍØÕ¹ÊôÐÔÖØÏ´
--**********************************
function x880010_RlResetExAttr(sceneId,selfId,nPos,Check1,Check2,Check3,YuanBaoCheck)
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		return
	end
	local nLockNum = 0
	if Check1 == 1 then
		nLockNum = nLockNum + 1
	end
	if Check2 == 1 then
		nLockNum = nLockNum + 1
	end
	if Check3 == 1 then
		nLockNum = nLockNum + 1
	end
	if nLockNum >= 3 then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_255}" )
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_ResetExAttr_NeedMoney[nLockNum + 1] then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_131}" )
		return
	end
	if LuaFnMtl_GetCostNum(sceneId, selfId,38000989,38000990) < 1 then
		x880010_NotifyTip( sceneId, selfId,"#HBÕn c¥n 1 cái Thiên Hoang Tinh ThÕch chßa khóa có th¬ tiªn hành ðúc lÕi l¥n này." )
		return
	end
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_253}" )--H¸ÃÁîÅÆÉÐÎ´ÓµÓÐÀ©Õ¹ÊôÐÔ£¬²»¿ÉÖØÖý.
		return
	end
	local nFinalData = ""
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		local nExAttrType,nExAttrData = {},{}
		for i = 1,3 do
			nExAttrType[i] = strsub(nExAttr, (i*2) - 1,(i*2) - 1)
			nExAttrData[i] = tonumber(strsub(nExAttr, i*2,i*2))
		end
		if Check1 ~= 1 then
			local nRetData,nRetData_Level = Lua_GetRandomExAttr(1)
			nExAttrType[1] = nRetData
			nExAttrData[1] = nRetData_Level
		end
		if Check2 ~= 1 then
			local nRetData,nRetData_Level = Lua_GetRandomExAttr(1)
			nExAttrType[2] = nRetData
			nExAttrData[2] = nRetData_Level
		end
		if Check2 ~= 1 then
			local nRetData,nRetData_Level = Lua_GetRandomExAttr(1)
			nExAttrType[3] = nRetData
			nExAttrData[3] = nRetData_Level
		end
		nExAttr = "" --Çå¿Õ¼¼ÄÜÊý¾Ý
		for i = 1,3 do
			nExAttr = nExAttr..nExAttrType[i]..nExAttrData[i]
		end
		--===================================================
		nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..nStarNum_LP..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
		LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_ResetExAttr_NeedMoney[nLockNum + 1])
		--¿Û³ý²ÄÁÏ
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38000989,38000990)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x880010_NotifyTip( sceneId, selfId,"#{ZBCZ_140618_33}" )--HÀ©Õ¹ÊôÐÔÖØÖý³É¹¦!
	else
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_253}" )--H¸ÃÁîÅÆÉÐÎ´ÓµÓÐÀ©Õ¹ÊôÐÔ£¬²»¿ÉÖØÖý.
		return
	end
end
--**********************************
-- ÁîÅÆ±¦Öé»÷Ëé
--**********************************
function x880010_ShreddingGem(sceneId,selfId,nPos)
	local nRSID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if ( nRSID < 20800001 or nRSID > 20800020 ) then
		x880010_NotifyTip( sceneId, selfId,"#{JSBZ_141226_12}" );
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x880010_NotifyTip( sceneId, selfId, "#{JSBZ_141226_16}")
		return
	end
	-- ±¦Ê¯µÈc¤p
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	local nLevel = Lua_GetBagItemRsLevel( nCreaterData );
	if ( nLevel < 2 ) then
		x880010_NotifyTip( sceneId, selfId,"#{JSBZ_141226_17}" );
		return
	end
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_JS_NeedJiaoZi then
		x880010_NotifyTip( sceneId, selfId, "#{JSBZ_141226_18}" )
		return
	end
	local nWillGetNum = x880010_g_GiveXinJingNum[ nLevel ]
	if LuaFnGetPropertyBagSpace( sceneId, selfId) < ceil(nWillGetNum/250) then
		x880010_NotifyTip( sceneId, selfId, "BÕn hi®n tÕi túi ð° cµt ðÕo cø thiªu không gian, vui lòng ít nh¤t giæ lÕi"..tostring(ceil(nWillGetNum/250)).."Cái cµt ðÕo cø ch² tr¯ng." )
		return
	end
	for i = 1,nWillGetNum do
		TryRecieveItem(sceneId,selfId,38000931,1)
	end
	LuaFnEraseItem( sceneId, selfId, nPos ) --É¾³ý±¦Öé
	LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_JS_NeedJiaoZi)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x880010_NotifyTip( sceneId, selfId,"Thành công kích toái 1 cái"..GetItemName(sceneId,nRSID) )
end
function Lua_GetBagItemRsLevel(nData)
	local nRSLevel = 1 --Ä¬ÈÏµÈc¤pÊÇ1
	if nData == nil or nData == "" then
		return nRSLevel
	end
	local nPos_1,nPos_2,nRSLevel_STR = strfind(nData,"&RS(%w%w)")
	if nPos_1 ~= nil and nPos_2 ~= nil then
		nRSLevel = tonumber(nRSLevel_STR)
	end
	return nRSLevel
end
--**********************************
-- ÁîÅÆ±¦ÖéÕª³ý
--**********************************
function x880010_RL_RemoveRs(sceneId,selfId,nPos,nIndex)
	nIndex = nIndex + 1 --±¦ÖéµÄÎ»ÖÃ
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_ZC_NeedMoney then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_131}" )
		return
	end
	--¿´¿´±³°ü¿Õ¼ä¹»²»¹»
	if LuaFnGetMaterialBagSpace( sceneId, selfId) < 1 then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_92}" )
		return
	end
	--¿´¿´°ï¹±ÊÇ²»ÊÇ¹»
	local nContribPoint = CityGetAttr(sceneId, selfId, GUILD_CONTRIB_POINT);
	if nContribPoint < x880010_g_ZC_NeedBangGong then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_93}" )
		return
	end
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_90}" )--HÇëÏÈÑ¡ÖÐÒ»¸öÒÑ¾­·ÅÖÃÁË±¦ÖéµÄ²å²ÛÎ»ºóÔÙ½øÐÐÕª³ý.
		return
	end
	local nFinalData = ""
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		local uLevel,nRS_ID = Lua_GetBagItemRl_Rs(nCreaterData,nIndex)	
		if uLevel == 0 then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_90}" )
			return
		end
		--ÐÅÏ¢Çå¿Õ
		if nIndex == 1 then
			nGemType_1 = "0"
			nGemData_1 = "00"
		elseif nIndex == 2 then
			nGemType_2 = "0"
			nGemData_2 = "00"
		elseif nIndex == 3 then
			nGemType_3 = "0"
			nGemData_3 = "00"
		elseif nIndex == 4 then
			nGemType_4 = "0"
			nGemData_4 = "00"
		end
		--ÏÈ¸ø±¦Öé
		local nRS_Pos_Sys = TryRecieveItem(sceneId,selfId,nRS_ID,1)
		local uLevel_Str = ""
		if uLevel < 10 then
			uLevel_Str = "0"..tostring(uLevel)
		else
			uLevel_Str = tostring(uLevel)
		end
		LuaFnSetItemCreator( sceneId, selfId, nRS_Pos_Sys, "&RS"..uLevel_Str) 
		--
		--===================================================
		--ÍØÕ¹ÊôÐÔ²Ù×÷
		--´Ë´¦²»ÐèÒª£¬ÔÚ×îºó½áËãµÄÊ±ºòÈ¥³ý¾ÍÐÐÁË
		--===================================================
		nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..nStarNum_LP..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
		CityChangeAttr(sceneId, selfId, GUILD_CONTRIB_POINT, (-1)*x880010_g_ZC_NeedBangGong)
		LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_ZC_NeedMoney)
		LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_94}" )--ÄúÕª³ýÁËÕâ¸ö±¦Öé.
	else
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_90}" )
		return
	end
end
--**********************************
-- ÁîÅÆ±¦ÖéÏâÇ¶
--**********************************
function x880010_RL_SetRs(sceneId,selfId,nPos,nIndex,nRS_Pos)
	nIndex = nIndex + 1 --±¦ÖéµÄÎ»ÖÃ
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_XQ_NeedMoney then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_131}" )
		return
	end
	--¿´¿´µÈc¤p
	local nLPID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	local nLP_Level = mod(nLPID,10)
	local nDefRsTable = {-2,-2,-2,-2} --Ä¬ÈÏÈ«ÊÇÎ´¿ªÆô
	for i = 1,nLP_Level do --ÏÔÊ¾Î´ÏâÇ¶µÄÇé¿ö
		nDefRsTable[i] = 0
	end
	if nDefRsTable[nIndex] < 0 then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_129}" ) --²ÛÎ»Ã»´ò¿ª
		return
	end
	--Ê×ÏÈ»ñÈ¡±¦ÖéµÄµÈc¤pÐÅÏ¢
	local nRS_Level,nRS_Level_Data = 1,""
	local _,nRSData = LuaFnGetItemCreator(sceneId, selfId, nRS_Pos);
	if nRSData ~= nil and nRSData ~= "" then
		local nRS_Pos1,nRS_Pos2,nRS_Level_STR = strfind(nRSData,"&RS(%w%w)")
		nRS_Level = tonumber(nRS_Level_STR)
	end
	if nRS_Level < 10 then
		nRS_Level_Data = "0"..tostring(nRS_Level)
	else
		nRS_Level_Data = tostring(nRS_Level)
	end
	local sRS_Code,nStoneColor = "",0
	local nRSID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nRS_Pos )
	for i = 1,getn(x880010_g_nRS_Data) do
		if x880010_g_nRS_Data[i][1] == nRSID then
			sRS_Code = x880010_g_nRS_Data[i][5]
			nStoneColor = x880010_g_nRS_Data[i][2] --Ê¯Í·µÄÑÕÉ«
		end
	end
	
	if sRS_Code == "" then
		x880010_NotifyTip( sceneId, selfId, "D¸ch vø dæ li®u d¸ thß¶ng, không th¬ hoàn thành Bäo Châu khäm nÕm" )
		return
	end
	--ÏÖÔÚ¿ªÊ¼ÐÞ¸ÄÁîÅÆµÄ±¦ÖéÐÅÏ¢
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		nCreaterData = ""
	end
	local nFinalData = ""
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 == nil or nLP_Pos2 == nil then
		nFinalData = nCreaterData.."&LP1"..sRS_Code..nRS_Level_Data.."0000000000000000"
	else
		local isHaveStone = 0
		if nIndex == 1 then
			if nGemType_1 ~= "0" then
				isHaveStone = 1
			end
			nGemType_1 = sRS_Code
			nGemData_1 = nRS_Level_Data
		elseif nIndex == 2 then
			if nGemType_2 ~= "0" then
				isHaveStone = 1
			end
			nGemType_2 = sRS_Code
			nGemData_2 = nRS_Level_Data
		elseif nIndex == 3 then
			if nGemType_3 ~= "0" then
				isHaveStone = 1
			end
			nGemType_3 = sRS_Code
			nGemData_3 = nRS_Level_Data
		elseif nIndex == 4 then
			if nGemType_4 ~= "0" then
				isHaveStone = 1
			end
			nGemType_4 = sRS_Code
			nGemData_4 = nRS_Level_Data
		end
		if isHaveStone == 1 then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_74}" )--Hµ±Ç°Î»ÖÃÒÑ¾­ÏâÇ¶ÁËÒ»¿Å±¦Öé£¬ÇëÑ¡ÔñÆäËûÇøÓòÏâÇ¶.
			return
		end
		local isHaveSameColor = 0
		for c = 1,4 do
			local _,_,nRS_Color = Lua_GetBagItemRl_Rs(nCreaterData,c)	
			if nRS_Color == nStoneColor then 
				isHaveSameColor = isHaveSameColor + 1
			end
		end
		if isHaveSameColor > 0 then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_76}" )--HÇë·ÅÈëÒ»¸öÓëÒÑ¾­ÏâÇ¶µÄËùÓÐ±¦ÖéÑÕÉ«²»ÏàÍ¬µÄ±¦Öé.
			return
		end
		--===================================================
		--ÍØÕ¹ÊôÐÔ²Ù×÷ x880010_g_nLPExAttr
		--×¢Òâ£ºÒòÎªÔÚÉý½×ºó±¦Öé¶ÔÓ¦µÄÎ»ÖÃ²ÅÄÜ½øÐÐÏâÇ¶£¬ËùÒÔ¿ØÖÆ´Ó±¦Öé²¿·Ö¿ØÖÆÍØÕ¹ÊôÐÔ¼´¿É
		local nRS_Num = 0
		if nGemType_1 ~= "0" then
			nRS_Num = nRS_Num + 1
		end
		if nGemType_2 ~= "0" then
			nRS_Num = nRS_Num + 1
		end
		if nGemType_3 ~= "0" then
			nRS_Num = nRS_Num + 1
		end
		if nGemType_4 ~= "0" then
			nRS_Num = nRS_Num + 1
		end
		local nExAttrType,nExAttrData = {},{}
		for i = 1,3 do
			nExAttrType[i] = strsub(nExAttr, (i*2) - 1,(i*2) - 1)
			nExAttrData[i] = tonumber(strsub(nExAttr, i*2,i*2))
		end
		if nRS_Num == 2 then
			local nLPExAttrID = nExAttrType[1]--Lua_GetBagRlExAttr(nLP_Level,nCreaterData,1)
			if nLPExAttrID == "0" then --Ã»ÓÐÍØÕ¹ÊôÐÔ
				local nRetData,nRetData_Level = Lua_GetRandomExAttr(0)
				nExAttrType[1] = nRetData
				nExAttrData[1] = nRetData_Level
			end
		end
		if nRS_Num == 3 then
			local nLPExAttrID = nExAttrType[2]
			if nLPExAttrID == "0" then --Ã»ÓÐÍØÕ¹ÊôÐÔ
				local nRetData,nRetData_Level = Lua_GetRandomExAttr(0)
				nExAttrType[2] = nRetData
				nExAttrData[2] = nRetData_Level
			end
		end
		if nRS_Num == 4 then
			local nLPExAttrID = nExAttrType[3]
			if nLPExAttrID == "0" then --Ã»ÓÐÍØÕ¹ÊôÐÔ
				local nRetData,nRetData_Level = Lua_GetRandomExAttr(0)
				nExAttrType[3] = nRetData
				nExAttrData[3] = nRetData_Level
			end
		end
		nExAttr = "" --Çå¿Õ¼¼ÄÜÊý¾Ý
		for i = 1,3 do
			nExAttr = nExAttr..nExAttrType[i]..nExAttrData[i]
		end
		--===================================================
		nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..nStarNum_LP..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
	end
	LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_XQ_NeedMoney)
	LuaFnEraseItem( sceneId, selfId, nRS_Pos ) --É¾³ý±¦Öé
	LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_132}" )--ÄúÏâÇ¶ÁËÕâ¸ö±¦Öé.
end
--**********************************
-- Éú³ÉÍØÕ¹ÊôÐÔ
--**********************************
function Lua_GetRandomExAttr(nType)
	local nRetData,nRetData_Level = "",0
	local nExAttrIDTable = {"A","B","C","D","E","F","G","H","I","J","K"}
	if nType == 0 then --Ä¬ÈÏÇé¿ö£¬½öÔÚ±¦ÖéÏâÇ¶ºÍÕª³ý´¦Ê¹ÓÃ
		local nRand = random(1,getn(nExAttrIDTable))
		local nRand_Level = random(1,6)
		nRetData = nExAttrIDTable[nRand]
		nRetData_Level = nRand_Level
	elseif nType == 1 then --ÖØÏ´Çé¿ö£¬ÔÚÍØÕ¹ÊôÐÔÖØÏ´ºÍÆäËû¸ß¸ÅÂÊ³¡¾°ÏÂÊ¹ÓÃ
		local nRand = random(1,getn(nExAttrIDTable))
		local nRand_Level = random(2,9)
		nRetData = nExAttrIDTable[nRand]
		nRetData_Level = nRand_Level
	end
	return nRetData,nRetData_Level
end
--**********************************
-- »ñÈ¡ÁîÅÆÍØÕ¹ÊôÐÔÐÅÏ¢
--**********************************
function Lua_GetBagRlExAttr(nLevel,nData,nIndex)
	nIndex = nIndex + 1
	local nExAttrID = -1
	if nIndex == nil or nIndex > 3 or nIndex < 0 then
		return nExAttrID,""
	end
	local sDeferetShow = {"#{BHZB_140521_152}","#{BHZB_140521_154}","#{BHZB_140521_156}"}
	local sNoGemShow = {"#{BHZB_140521_151}","#{BHZB_140521_153}","#{BHZB_140521_155}"}
	if nData == nil or nData == "" then
		return nExAttrID,sDeferetShow[nIndex]
	end
	for i = 1,nLevel - 1 do --ÏÈ°ÑÄ¬ÈÏÇé¿öÈ«²¿ÏÔÊ¾³öÀ´
		sDeferetShow[i] = sNoGemShow[i]
	end
	local nLP_Pos1,nLP_Pos2,nStarNum,nGemData,nExAttr,nSkill = strfind(nData,"&LP(%w)(%w%w%w%w%w%w%w%w%w%w%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		local nExAttrType,nExAttrData = {},{}
		local nExAttrNum = 0
		for i = 1,3 do
			nExAttrType[i] = string.sub(nExAttr, (i*2) - 1,(i*2) - 1);
			if nExAttrType[i] ~= "0" then
				nExAttrNum = nExAttrNum + 1
			end
			nExAttrData[i] = tonumber(gsub(nExAttr, i*2,i*2));
		end
		if nExAttrType[nIndex] ~= "0" and x880010_g_nLPExAttr[nExAttrType[nIndex]] ~= nil then
			sDeferetShow[nIndex] = x880010_g_nLPExAttr[nExAttrType[nIndex]][10].." +"..x880010_g_nLPExAttr[nExAttrType[nIndex]][nExAttrData[nIndex]]
			nExAttrID = nIndex
		end
		return nExAttrID,x880010_g_nLPExAttr[nExAttrType[nIndex]][nExAttrData[nIndex]]
	else
		return nExAttrID,""
	end
end
--**********************************
-- »ñÈ¡ÁîÅÆ±¦ÖéÐÅÏ¢
--**********************************
function Lua_GetBagItemRl_Rs(nData,nIndex)	
	if nData ~= nil and nData ~= "" then
		local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr_Skill = strfind(nData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w%w)")
		if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
			--Êä³öµÈc¤p
			if nIndex == 1 then
				uLevel = tonumber(nGemData_1)
				nRS_Index = nGemType_1
			elseif nIndex == 2 then
				uLevel = tonumber(nGemData_2)
				nRS_Index = nGemType_2
			elseif nIndex == 3 then
				uLevel = tonumber(nGemData_3)
				nRS_Index = nGemType_3
			elseif nIndex == 4 then
				uLevel = tonumber(nGemData_4)
				nRS_Index = nGemType_4
			end
			if nRS_Index ~= "0" then
				for i = 1,getn(x880010_g_nRS_Data) do --·ûÊ¯±àºÅ
					if x880010_g_nRS_Data[i][5] == nRS_Index then
						nRS_ID = x880010_g_nRS_Data[i][1]
						nRS_Color = x880010_g_nRS_Data[i][2]
					end
				end
			end
		end
	end
	return uLevel,nRS_ID,nRS_Color
end
--**********************************
-- ÁîÅÆ±¦ÖéÉýc¤p
--**********************************
function x880010_RsLevelUp_RL(sceneId,selfId,nPos,nIndex)
	nIndex = nIndex + 1
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_69}" )
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_SJ_NeedMoney then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_131}" )
		return
	end
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_77}" )--HÇëÏÈÑ¡ÖÐÒ»¸öÒÑ¾­·ÅÖÃÁË±¦ÖéµÄ²å²ÛÎ»ºóÔÙ½øÐÐÉýc¤p.
		return
	end
	local nFinalData = ""
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		local uLevel,nRS_ID = Lua_GetBagItemRl_Rs(nCreaterData,nIndex)	
		if uLevel == 0 then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_77}" )--HÇëÏÈÑ¡ÖÐÒ»¸öÒÑ¾­·ÅÖÃÁË±¦ÖéµÄ²å²ÛÎ»ºóÔÙ½øÐÐÉýc¤p.
			return
		end
		if uLevel == 50 then
		    x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_78}" )
		    return
		end
		local uNeedItemNum = x880010_g_RsLevelUp_NeedItem_Num[uLevel]		
		if LuaFnMtl_GetCostNum(sceneId, selfId,38000930,38000931) < uNeedItemNum then
			x880010_NotifyTip( sceneId, selfId,"#HBÕn c¥n"..uNeedItemNum.."cái chßa khóa phï thúy tâm tinh có th¬ tiªn hành tång c¤p l¥n này." )
			return
		end
		uLevel = uLevel + 1
		local nFinalLevel = ""
		if uLevel < 10 then
			nFinalLevel = "0"..tostring(uLevel)
		else
			nFinalLevel = tostring(uLevel)
		end
		if nIndex == 1 then
			nGemData_1 = nFinalLevel
		elseif nIndex == 2 then
			nGemData_2 = nFinalLevel
		elseif nIndex == 3 then
			nGemData_3 = nFinalLevel
		elseif nIndex == 4 then
			nGemData_4 = nFinalLevel
		end
		nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..nStarNum_LP..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
		LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_SJ_NeedMoney)
		--¿Û³ý²ÄÁÏ
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,uNeedItemNum,38000930,38000931)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x880010_NotifyTip( sceneId, selfId,"#H"..GetItemName(sceneId,nRS_ID).."C¤p trß·ng thành tång c¤p ðªn"..uLevel.."c¤p." )
		if uLevel == 50 then
			local nGlobalMsg = ""
			nGlobalMsg = format("#P#{_INFOUSR%s}#PÐÕi hi®p tÕi Bang Hµi träi qua thiên tân vÕn kh±, ðem #G%s#Ptång c¤p ðªn  #Gc¤p 50 #P, ðem Bäo Châu nång lñc phát huy ðªn cñc hÕn!",
						GetName(sceneId,selfId),
						GetItemName(sceneId,nRS_ID))
			AddGlobalCountNews(sceneId,nGlobalMsg);		
		end
	else
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_77}" )--HÇëÏÈÑ¡ÖÐÒ»¸öÒÑ¾­·ÅÖÃÁË±¦ÖéµÄ²å²ÛÎ»ºóÔÙ½øÐÐÉýc¤p.
		return
	end
end
--**********************************
-- ÁîÅÆsaoc¤pÌáÉý[×Ô¶¯]
--**********************************
function x880010_RL_StarLevelup_Auto(sceneId,selfId,nPos)
	if nPos < 0 or nPos > 29 then
		return
	end
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		x880010_LeveUpStopToClient(sceneId,selfId)
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_NeedMoney_Star then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_246}" )
		x880010_LeveUpStopToClient(sceneId,selfId)
		return
	end
	--¿´¿´²ÄÁÏ¹»²»¹»
	if LuaFnMtl_GetCostNum(sceneId, selfId,38000932,38000933) < 1 then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_245}" )
		x880010_LeveUpStopToClient(sceneId,selfId)
		return
	end
	
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		nCreaterData = ""
	end
	local nFinalData = ""
	local NewStarNum = 0
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 == nil or nLP_Pos2 == nil then
		--ÐÂÁîÅÆ
		nFinalData = nCreaterData.."&LP20000000000000000000" --°Ù·Ö°Ù³É¹¦
		--¿Û³ý²ÄÁÏ
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38000932,38000933)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		--¿ÛÇ®
		local ret = LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_NeedMoney_Star)
		if ret ==-1 then
			x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_246}" )
			x880010_LeveUpStopToClient(sceneId,selfId)
			return
		end
	else
		if tonumber(nStarNum_LP) >= 8 then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_244}" )
			x880010_LeveUpStopToClient(sceneId,selfId)
			return
		end
		--¿Û³ý²ÄÁÏ
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38000932,38000933)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		--¿ÛÇ®
		local ret = LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_NeedMoney_Star)
		if ret ==-1 then
			x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_246}" )
			x880010_LeveUpStopToClient(sceneId,selfId)
			return
		end
		local  _,strSuccess,nMustSuccessTry = Lua_GetBagItemRl_StarInfo(tonumber(nStarNum_LP))
		local nFailNum = GetBagItemParam(sceneId, selfId,nPos,4,2) --»ñµÃÊ§°Ü´ÎÊý
		local nFailAdd = floor(2 * nFailNum)
		local nRand = random(1,1000)
--		x880010_NotifyTip( sceneId, selfId,strSuccess + nFailAdd )
		if nRand <= (strSuccess + nFailAdd) or nMustSuccessTry == nFailNum then
			--³É¹¦ÁË
			SetBagItemParam(sceneId, selfId,nPos,4,2,0)
			NewStarNum = tostring(tonumber(nStarNum_LP) + 1)
			nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..NewStarNum..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
		else
			--Ê§°ÜÁË
			SetBagItemParam(sceneId, selfId,nPos,4,2,nFailNum + 1)
			--Ôö¼Ó¼¸ÂÊ
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_249}" )
			x880010_LeveUpMsgToClient(sceneId,selfId,tonumber(nStarNum_LP),nFailNum + 1)
			return
		end
	end
	LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x880010_LeveUpMsgToClient(sceneId,selfId,tonumber(nStarNum_LP)+1,0)
	LuaFnSetItemQual(sceneId,selfId,nPos,tonumber(NewStarNum));
	x880010_NotifyTip( sceneId, selfId, "#HL®nh bài cüa bÕn tång c¤p ðªn"..NewStarNum.."sao." )
	if tonumber(nStarNum_LP)+1 == 7 then
		local nGlobalMsg = ""
		nGlobalMsg = format("#P#{_INFOUSR%s}#PÐÕi hi®p tÕi Bang Hµi c¦n th§n h÷c t§p l®nh bài tÑ tßþng chi lñc, phá giäi trong ðó huy«n bí, quân l®nh bài sao tång lên t¾i  #G7 sao #P, chª tÕo ra %s#P!",
					GetName(sceneId,selfId),
					GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )))
		AddGlobalCountNews(sceneId,nGlobalMsg);		
	end
end
--**********************************
-- ÁîÅÆsaoc¤pÌáÉý
--**********************************
function x880010_LP_LeveUpStar(sceneId,selfId,nPos,IsBuy)
	if nPos < 0 or nPos > 29 then
		return
	end
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		return
	end
	--¿´¿´½ð±Ò¹»²»¹»
	local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
	if PlayerMoney < x880010_g_NeedMoney_Star then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_246}" )
		return
	end
    --¿´¿´²ÄÁÏ¹»²»¹»
	if LuaFnMtl_GetCostNum(sceneId, selfId,38000932,38000933) < 1 then
		x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_245}" )
		return
	end
	--¿Û³ý²ÄÁÏ
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38000932,38000933)
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--¿ÛÇ®
	local ret = LuaFnCostMoneyWithPriority(sceneId, selfId, x880010_g_NeedMoney_Star)
    if ret ==-1 then
        x880010_NotifyTip( sceneId, selfId, "#{BHZB_140521_246}" )
        return
    end
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		nCreaterData = ""
	end
	local nFinalData = ""
	local NewStarNum = 0
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 == nil or nLP_Pos2 == nil then
		--ÐÂÁîÅÆ
		nFinalData = nCreaterData.."&LP20000000000000000000" --°Ù·Ö°Ù³É¹¦
	else
		if tonumber(nStarNum_LP) >= 8 then
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_244}" )
			return
		end
		local  _,strSuccess,nMustSuccessTry = Lua_GetBagItemRl_StarInfo(tonumber(nStarNum_LP))
		local nFailNum = GetBagItemParam(sceneId, selfId,nPos,4,2) --»ñµÃÊ§°Ü´ÎÊý
		local nFailAdd = floor(2 * nFailNum)
		local nRand = random(1,1000)
--		x880010_NotifyTip( sceneId, selfId,strSuccess + nFailAdd )
		if nRand <= (strSuccess + nFailAdd) or nMustSuccessTry == nFailNum then
			--³É¹¦ÁË
			SetBagItemParam(sceneId, selfId,nPos,4,2,0)
			NewStarNum = tostring(tonumber(nStarNum_LP) + 1)
			nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..NewStarNum..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill)
		else
			--Ê§°ÜÁË
			SetBagItemParam(sceneId, selfId,nPos,4,2,nFailNum + 1)
			--Ôö¼Ó¼¸ÂÊ
			x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_249}" )
			x880010_LeveUpMsgToClient(sceneId,selfId,tonumber(nStarNum_LP),nFailNum + 1)
			return
		end
	end
	LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x880010_LeveUpMsgToClient(sceneId,selfId,tonumber(nStarNum_LP)+1,0)
	LuaFnSetItemQual(sceneId,selfId,nPos,tonumber(NewStarNum));
	x880010_NotifyTip( sceneId, selfId, "#HL®nh bài cüa bÕn tång c¤p ðªn"..NewStarNum.."sao." )
	if tonumber(nStarNum_LP)+1 == 7 then
		local nGlobalMsg = ""
		nGlobalMsg = format("#P#{_INFOUSR%s}#PÐÕi hi®p tÕi Bang Hµi c¦n th§n h÷c t§p l®nh bài tÑ tßþng chi lñc, phá giäi trong ðó huy«n bí, quân l®nh bài sao tång lên t¾i  #G7 sao #P, chª tÕo ra%s#P!",
					GetName(sceneId,selfId),
					GetItemName(sceneId,LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )))
		AddGlobalCountNews(sceneId,nGlobalMsg);		
	end
end
--**********************************
-- ×Ô¶¯ÉýsaoÖÐÖ¹
--**********************************
function x880010_LeveUpStopToClient(sceneId,selfId)
	BeginUICommand(sceneId)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  20161110)
end
--**********************************
-- ÉýsaoÐÅÏ¢·¢Client
--**********************************
function x880010_LeveUpMsgToClient(sceneId,selfId,nStarNum,nFailData)
	local  _,_,nMustSuccessTry = Lua_GetBagItemRl_StarInfo(nStarNum)
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nStarNum)
		UICommand_AddInt( sceneId,nFailData)
		UICommand_AddInt( sceneId,nMustSuccessTry - nFailData)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  2019050801)
end
--**********************************
-- »ñÈ¡ÉýsaoÐÅÏ¢
--**********************************
function Lua_GetBagItemRl_StarInfo(nStarLevel)
	local nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect = 0,0,0,0
	local nStarLevelData = {{10,50000,1000,5},{14,20000,500,20},{20,10000,100,40},{28,2000,100,100},{40,1000,50,200},{55,500,10,200},{75,100,5,200},{100,0,0,0},{130,0,0,0}}
	if nStarLevelData[nStarLevel] ~= nil then
		nStarEffect = nStarLevelData[nStarLevel][1]
		strSuccess = nStarLevelData[nStarLevel][3]
		nMustSuccessTry = nStarLevelData[nStarLevel][4]
		nNextStarLevel = nStarLevel + 1
		nNextStarEffect = nStarLevelData[nNextStarLevel][1]
	end
	return nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect
end
--**********************************
-- ÁîÅÆÉý½×
--**********************************
function x880010_LP_ShengJie(sceneId,selfId,nPos)
	if nPos < 0 or nPos > 29 then
		return
	end
	--ÏÈÅÐ¶ÏÀàÐÍ
	local nEquipPoint = LuaFnGetBagEquipType( sceneId, selfId, nPos )
	if nEquipPoint ~= 9 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_44}" )
		return
	end
	--¿´¿´µÈc¤p
	local nLPID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	local nLP_Level = mod(nLPID,10)
	if nLP_Level >= 5 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_45}" )
		return
	end
	--¿´¿´Ìì¹¤·»£¨Îä¾ß·»£©µÄµÈc¤p¹»²»¹»
	if CityGetBuildingLevel(sceneId, selfId, sceneId, CITY_BUILDING_WUJUFANG) >= nLP_Level + 1 then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_46}" )
		return
	end
	--¿´¿´°ï¹±¹»²»¹»
	local needBulidExp = x880010_g_NeedGcp_RlGradeUp[nLP_Level]
	local nContribPoint = CityGetAttr(sceneId, selfId, GUILD_CONTRIB_POINT);
	if nContribPoint < needBulidExp then
		x880010_NotifyTip( sceneId, selfId,"#{BHZB_140521_47}" )
		return
	end
	--È«²¿Í¨¹ý¿ªÊ¼Éý½×
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, nPos);
	if nCreaterData == nil then
		nCreaterData = ""
	end
	local nFinalData = ""
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 == nil or nLP_Pos2 == nil then
		--ÐÂÁîÅÆ
		nFinalData = nCreaterData.."&LP10000000000000000000"
	else
		--============================================
		--Îå½×ÁîÅÆ¼¼ÄÜ¸³Óè
		if nLP_Level == 4 then
			local nSkillTable = {"A","B","C","D"}
			nSkill = nSkillTable[1]--nSkillTable[random(1,4)]
		end
		--============================================
		nFinalData = gsub(nCreaterData,"&LP"..strrep("%w",20),"&LP"..nStarNum_LP..nGemType_1..nGemData_1..nGemType_2..nGemData_2..nGemType_3..nGemData_3..nGemType_4..nGemData_4..nExAttr..nSkill) 
	end
	--Ö´ÐÐ½á¹û
	LuaFnEquipTransToNew(sceneId,selfId,nPos,nLPID + 1)
	LuaFnSetItemCreator( sceneId, selfId, nPos, nFinalData)
	CityChangeAttr(sceneId, selfId, GUILD_CONTRIB_POINT, (-1)*needBulidExp)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x880010_NotifyTip( sceneId, selfId, "#HL®nh bài cüa bÕn thång b§c thành công, tr· thành"..GetItemName( sceneId,nLPID + 1).."." )
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x880010_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end