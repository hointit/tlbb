--×ÓÅ®ÏµÍ³Ïà¹Ø¹¦ÄÜµ÷ÓÃ£¬Ò»¸ö½Å±¾´¦Àí¶à¹¦ÄÜ
x229027_g_scriptId = 229027

function x229027_InfantSystem(sceneId,selfId,arg1,arg2,arg3,arg4,arg5,arg6,arg7)
         if arg1 == 1 then--////´ò¿ª×ÓÅ®½çÃæ
		    x229027_InfantOpenUI(sceneId,selfId)
		    return
		 end
         if arg1 == 2 then--/////×ÓÅ®Ö¾ÏòÑ¡Ôñ
		    x229027_SetInfantHero(sceneId,selfId,arg2)
		    return
		 end
         if arg1 == 3 then--/////µä¼®ºÏ³É
		    x229027_CompositeBooks(sceneId,selfId,arg2,arg3)
		    return
		 end
         if arg1 == 4 then--/////µä¼®ÑÐÏ°
		    x229027_CompositeBooksUpStart(sceneId,selfId,arg2)
		    return
		 end
         if arg1 == 6 then--/////×ÓÅ®µä¼®ÍÏ×§Ïà¹Ø
		    x229027_InfantEuqipOut(sceneId,selfId,arg2)
		    return
		 end
         if arg1 == 7 then--/////×ÓÅ®¼¼ÄÜÉýC¤p
		    x229027_InfantSkillLevelUp(sceneId,selfId,arg2)
		    return
		 end         
		 if arg1 == 8 then--/////×ÓÅ®¼¼ÄÜ¸ü»»
		    x229027_GetNewSkillGroup(sceneId,selfId)
		    return
		 end
		 if arg1 == 9 then--/////Ìæ»»×ÓÅ®¼¼ÄÜ
		    x229027_RefereshNewInfantSkill(sceneId,selfId)
		    return
		 end		 
		 if arg1 == 10 then--/////¸ü»»×ÓÅ®Ä£ÐÍ
		    x229027_Infant_CallSeverSetMod(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 11 then--/////×ÓÅ®Ê±×°²Ã¼ô
		    x229027_OnJianCai_Impl(sceneId,selfId,arg2,arg3)
		    return
		 end

end

function x229027_InfantTakeOutDressEuqip(sceneId,selfId)
         local nPos = TryRecieveItem(sceneId,selfId,GetMissionData(sceneId,selfId,MD_INFANT_DERSS),1)
		 LuaFnItemBind(sceneId,selfId,nPos)
		 LuaFnSetItemCreator( sceneId, selfId,nPos,tostring(GetMissionData(sceneId,selfId,MD_InfantDessMod) ))
         SetMissionData(sceneId,selfId,MD_INFANT_DERSS,0)
		 SetMissionData(sceneId,selfId,MD_InfantDessMod,0)
		 x229027_RestInfantOpenUI(sceneId,selfId,nIndex)
end

function x229027_InfantDressEuqip(sceneId,selfId,nPos)--MD_InfantDessMod 442
        -- local _,InfantIsok = x229027_GetInfantData(sceneId,selfId)
		 local _,InfantIsok = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
		 
         if tonumber(InfantIsok[2]) == 0 then
            return
         end
         local itmidx = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos)
		 local _,GetData = LuaFnGetItemCreator( sceneId, selfId,nPos)--Ê±×°Ä£ÐÍIDÐÅÏ¢
		 if GetData ~= nil then--Ã»ÓÐµÄÊ±ºòÐ´ÈëÊ±×°Ä¬ÈÏµÄ.
            SetMissionData(sceneId,selfId,MD_INFANT_DERSS,itmidx) 
            SetMissionData(sceneId,selfId,MD_InfantDessMod,tonumber(GetData)) 
            LuaFnEraseItem(sceneId,selfId,nPos)
            x229027_RestInfantOpenUI(sceneId,selfId,nIndex)			
			return
		 end
		 local modID = x229027_GetDressConvertInfoModeEx(sceneId,selfId,itmidx,0)
         SetMissionData(sceneId,selfId,MD_INFANT_DERSS,itmidx) 
         SetMissionData(sceneId,selfId,MD_InfantDessMod,modID) 
         LuaFnEraseItem(sceneId,selfId,nPos)
		 x229027_RestInfantOpenUI(sceneId,selfId,nIndex)
end

function x229027_GetDressConvertInfoModeEx(sceneId,selfId,itemTableIndex,nData)
   local nInfantTable ={ --1ÄÐ£¬2Å®
   [1] = {
   [10123016] = {2072,2073,2074,2075,2076,2077,2078,2079,2080},--ÏÉÂÂÇéÔµ
   [10123017] = {2081,2082,2083,2084,2085,2086,2087,2088,2089},--Íò×ÏÇ§ºì
   [10123018] = {2000,2001,2002,2003,2004,2005,2006,2007,2008},--Çå·çâù½­
   [10123019] = {2027,2028,2029,2030,2031,2032,2033,2034,2035},--·ÉÁú³ËÔÆ
   [10123020] = {2009,2010,2011,2012,2013,2014,2015,2016,2017},--ÓñÓðÇà³ñ
   [10123021] = {2173,2174,2175,2176,2177,2178,2179,2180,2181},--ÓôÏãÜ°·¼
   [10123022] = {2182,2183,2184,2185,2186,2187,2188,2189,2190},--Ä«ÓðÇ±ÓÄ
   [10123023] = {2137,2138,2139,2140,2141,2142,2143,2144,2145},--Ò¹½õÌìÀ½
   [10123024] = {2146,2147,2148,2149,2150,2151,2152,2153,2154},--Ç¾Þ±Ö®ÃÎ
   [10123025] = {2045,2046,2047,2048,2049,2050,2051,2052,2053},--ÔÆÅ¯·¼»ª
   [10123026] = {2036,2037,2038,2039,2040,2041,2042,2043,2044},--·Éºç½õ×°
   [10123027] = {2101,2102,2103,2104,2105,2106,2107,2108,2109},--ÁéÎÚÅªÓð
   [10123028] = {2018,2019,2020,2021,2022,2023,2024,2025,2026},--ÔÆÃÎÐÇÉÑ
   [10123039] = {2090,2091,2092,2093,2094,2095,2096,2097,2098},--±ÌÃÎÁ«»ª
   [10123030] = {2110,2111,2112,2113,2114,2115,2116,2117,2118},--µûÎèÁ÷·¼
   [10123031] = {2119,2120,2121,2122,2123,2124,2125,2126,2127},--ÔÆËÖÃÎÉÑ
   [10123032] = {2054,2055,2056,2057,2058,2059,2060,2061,2062},--µ¤Ï¼½õÐå
   [10123033] = {2128,2129,2130,2131,2132,2133,2134,2135,2136},--½õÐåÓÎÏÉ
   },
   [2] = {
   [10123016] = {2072,2073,2074,2075,2076,2077,2078,2079,2080},--ÏÉÂÂÇéÔµ
   [10123017] = {2081,2082,2083,2084,2085,2086,2087,2088,2089},--Íò×ÏÇ§ºì
   [10123018] = {2000,2001,2002,2003,2004,2005,2006,2007,2008},--Çå·çâù½­
   [10123019] = {2027,2028,2029,2030,2031,2032,2033,2034,2035},--·ÉÁú³ËÔÆ
   [10123020] = {2009,2010,2011,2012,2013,2014,2015,2016,2017},--ÓñÓðÇà³ñ
   [10123021] = {2173,2174,2175,2176,2177,2178,2179,2180,2181},--ÓôÏãÜ°·¼
   [10123022] = {2182,2183,2184,2185,2186,2187,2188,2189,2190},--Ä«ÓðÇ±ÓÄ
   [10123023] = {2137,2138,2139,2140,2141,2142,2143,2144,2145},--Ò¹½õÌìÀ½
   [10123024] = {2146,2147,2148,2149,2150,2151,2152,2153,2154},--Ç¾Þ±Ö®ÃÎ
   [10123025] = {2045,2046,2047,2048,2049,2050,2051,2052,2053},--ÔÆÅ¯·¼»ª
   [10123026] = {2036,2037,2038,2039,2040,2041,2042,2043,2044},--·Éºç½õ×°
   [10123027] = {2101,2102,2103,2104,2105,2106,2107,2108,2109},--ÁéÎÚÅªÓð
   [10123028] = {2018,2019,2020,2021,2022,2023,2024,2025,2026},--ÔÆÃÎÐÇÉÑ
   [10123039] = {2090,2091,2092,2093,2094,2095,2096,2097,2098},--±ÌÃÎÁ«»ª
   [10123030] = {2110,2111,2112,2113,2114,2115,2116,2117,2118},--µûÎèÁ÷·¼
   [10123031] = {2119,2120,2121,2122,2123,2124,2125,2126,2127},--ÔÆËÖÃÎÉÑ
   [10123032] = {2054,2055,2056,2057,2058,2059,2060,2061,2062},--µ¤Ï¼½õÐå
   [10123033] = {2128,2129,2130,2131,2132,2133,2134,2135,2136},--½õÐåÓÎÏÉ
   },
   }
        --local _,InfantIsok = x229027_GetInfantData(sceneId,selfId)
		local _,InfantIsok = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
        if nData == 0 then
		   return nInfantTable[tonumber(InfantIsok[2])][itemTableIndex][1]
		end
   return nInfantTable[tonumber(InfantIsok)][itemTableIndex][1] 
end
function x229027_OnJianCai_Impl(sceneId,selfId,arg2,arg3)
         --ÕâÀï¾Í²»Ð´ÄÇÃ´¶àÅÐ¶ÏÁË£¬Ã»±ØÒª ÒòÎª¸ÄÁË²¹¶¡Ò²²»ÄÜ±ä³ÉÊ²Ã´ ÓÖ²»ÄÜ¼ÓÊôÐÔ Ëæ±ãËûÃÇ¿© 
		 local nData = {[10125000]=10123016,[10125020]=10123017,[10125038]=10123018,[10125084]=10123019,[10125112]=10123020,[10125121]=10123021,
		                [10125149]=10123022,[10125159]=10123023,[10125178]=10123024,[10125187]=10123025,[10125214]=10123026,[10125223]=10123027,
						[10125232]=10123028,[10125241]=10123029,[10125250]=10123030,[10125268]=10123031,[10125286]=10123032,[10125295]=10123033,
					   }
         if arg2 == nil then
		    return
         end
         local EquipPoint = LuaFnGetBagEquipType( sceneId, selfId, arg2 )
         if 	EquipPoint ~= 2 then
		    x229027_NotifyTip(sceneId,selfId,"V§t ph¦m không phäi Th¶i Trang không th¬ tiªn hành c¡t may")
		    return
         end
		 local itmidx = LuaFnGetItemTableIndexByIndex( sceneId, selfId, arg2)
		 if nData[itmidx] == nil then---////²¹¶¡ÅÐ¶ÏÌáÊ¾¹ýÁË£¬ÕâÀïÖ±½ÓÓÐÎÊÌâÔÙ¶Ïµô
		     return
		 end 
         local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		 if nMoneySelf < 500000 then		
            x229027_NotifyTip( sceneId, selfId, "Ti«n vàng không ðü." )		 
		    return
		 end
		 if LuaFnMtl_GetCostNum(sceneId, selfId,38001020) < 1 then
		    x229027_NotifyTip( sceneId, selfId, "#{ZNSZ_140718_93}" )--#HÄúµÄÊ±×°²Ã¼ô°üÒÑ¼ÓËø£¬ÎÞ·¨½øÐÐ¸Ã²Ù×÷.
            --TryRecieveItem(sceneId,selfId,38001020,1)			
		    return
		 end 
		 ---//////Ìõ¼þÍ¨¹ý£¬¿Û³ý½ðÇ®ºÍÎïÆ·
		 local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38001020)
	     if nRet ~= 1 then
		      BeginEvent( sceneId )
			  AddText( sceneId, StringTable_GetData(347) )
		      EndEvent( sceneId )
		      DispatchMissionTips( sceneId, selfId )
		     return
	     end
         LuaFnCostMoneyWithPriority( sceneId, selfId,500000)--¿ÛÇ®
         local nPos = TryRecieveItem(sceneId,selfId,nData[itmidx],1)		 
         LuaFnEraseItem( sceneId, selfId, arg2 )
         x229027_NotifyTip( sceneId, selfId, "#HThân tØ trang c¡t qu¥n áo thành công, ðÕt ðßþc 1 ki®n"..GetItemName(sceneId,nData[itmidx]).."." )
         AddGlobalCountNews(sceneId,format("#H#{_INFOUSR%s}TÕi #GLÕc Dß½ng (345,270)#YY Thiên Thái #H ð¬ xäo thü dß¾i sñ trþ giúp, là con cái c¡t qu¥n áo mµt bµ ðáng yêu qu¥n phøc, nh¤t th¶i cäm th¤y con cái lÕi tr· nên ~ manh ~ manh ~",GetName(sceneId,selfId)))
		 
end

function x229027_Infant_CallSeverSetMod(sceneId,selfId,arg2)
         SetMissionData(sceneId,selfId,MD_INFANT_MODE,arg2)
		 --AddGlobalCountNews(sceneId,GetMissionData(sceneId,selfId,MD_INFANT_MODE))

end 
function x229027_InfantChangeName(sceneId,selfId,nData)
         x229027_NotifyTip( sceneId, selfId, "Chïnh sØa thành công" )
         local _,_,NewStr = strfind(nData,"&ZN(.*)")		 
         x229027_SetInfantData(sceneId,selfId,1,NewStr)

end
--/////Setskilltxts
function x229027_InfantSetskilltxt(sceneId,selfId,Sign)
         if Sign == nil then
		    return
		 end
		 --local _,nDataFile = x229027_GetInfantData(sceneId,selfId)
		 local _,nDataFile = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
		 _,_,nDataFile[12],nDataFile[13],nDataFile[14],nDataFile[15] = strfind(Sign,"ZNDJ(.*),(.*),(.*),(.*),")
		 local NewStr = nDataFile[1].."\t"..nDataFile[2].."\n"..nDataFile[3].."\t"..nDataFile[4].."\n"..nDataFile[5].."\t"..nDataFile[6].."\n"..nDataFile[7].."\t"..nDataFile[8].."\t"..nDataFile[9].."\t"..nDataFile[10].."\t"..nDataFile[11].."\n"..nDataFile[12].."\t"..nDataFile[13].."\t"..nDataFile[14].."\t"..nDataFile[15].."\n"..nDataFile[16].."\t"..nDataFile[17].."\n"..nDataFile[18].."\t"..nDataFile[19].."\t"..nDataFile[20].."\t"..nDataFile[21].."\t"..nDataFile[22].."\t"..nDataFile[23].."\t"..nDataFile[24].."\t"..nDataFile[25].."\t"..nDataFile[26].."\n"..nDataFile[27].."\t"..nDataFile[28].."\t"..nDataFile[29].."\t"..nDataFile[30].."\t"..nDataFile[31].."\t"..nDataFile[32].."\t"..nDataFile[33].."\t"..nDataFile[34].."\t"..nDataFile[35].."\n"..nDataFile[36].."\t"..nDataFile[37].."\t"..nDataFile[38].."\t"..nDataFile[39].."\t"..nDataFile[40].."\t"..nDataFile[41].."\n"..nDataFile[42].."\t"..nDataFile[43].."\t"..nDataFile[44].."\t"..nDataFile[45].."\t"..nDataFile[46].."\t"..nDataFile[47].."\n"
         local hand = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "w")
		 write(hand,NewStr)
	     closefile(hand) 
end
---////×ÓÅ®¼¼ÄÜÌæ»»±£´æ--emmÇ°Ãæ½¨Á¢¿âÍü¼Ç¿¼ÂÇÕâ¸öÎÊÌâÁË.ÀÁµÃÔÙÈ¥ÖØÅªÁË ÕâÀïÔÙ¼ÓÒ»¸öÐ´Èë°É
function x229027_RefereshNewInfantSkill(sceneId,selfId)
        local nTempSign = "ZNDJ"..LuaFnObjId2Guid(sceneId,selfId)
	    local nLWData = LuaFnGetGlobalDataString(sceneId,selfId,nTempSign)
        x229027_InfantSetskilltxt(sceneId,selfId,nLWData)
		CallScriptFunction(229028,"OnEventRequest",sceneId,selfId,selfId,1);
		x229027_NotifyTip( sceneId, selfId, "#{ZNJCS_130825_75}" )		
end
---////×ÓÅ®¼¼ÄÜÖØÏ´¸ü»»
function x229027_GetNewSkillGroup(sceneId,selfId)
        -- local _,InfantIsok = x229027_GetInfantData(sceneId,selfId)
		 local _,InfantIsok = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
         local nSkill = {InfantIsok[12],InfantIsok[13],InfantIsok[14],InfantIsok[15]}
		 local nSkillLevel = {strsub(nSkill[1],2,3),strsub(nSkill[2],2,3),strsub(nSkill[3],2,3),strsub(nSkill[4],2,3)}
		 local skillTable = {"A","B","C","D","E","F","G","H"}
		 local nSkillData = skillTable[random(1,8)]..nSkillLevel[1]..","..skillTable[random(1,8)]..nSkillLevel[2]..","..skillTable[random(1,8)]..nSkillLevel[3]..","..skillTable[random(1,8)]..nSkillLevel[4]..","
		 ---²ÄÁÏ¼ì²âÍ¨¹ý
		 local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		 if nMoneySelf < 50000 then		
            x229027_NotifyTip( sceneId, selfId, "Ti«n vàng không ðü." )		 
		    return
		 end
		 if LuaFnMtl_GetCostNum(sceneId, selfId,38000658,38000659) < 1 then
		    x229027_NotifyTip( sceneId, selfId, "#{ZNJCS_130825_74}" )--#HHÄã±³°üÖÐÃ»ÓÐÎ´¼ÓËøµÄÎòÁéÖé		
		    return
		 end
		 ---//////Ìõ¼þÍ¨¹ý£¬¿Û³ý½ðÇ®ºÍÎïÆ·
		 local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38000658,38000659)
	     if nRet ~= 1 then
		      BeginEvent( sceneId )
			  AddText( sceneId, StringTable_GetData(347) )
		      EndEvent( sceneId )
		      DispatchMissionTips( sceneId, selfId )
		     return
	     end
		 LuaFnCostMoneyWithPriority( sceneId, selfId,50000)--¿ÛÇ®			 
		 ---ÆôÓÃÁÙÊ±´æ´¢Êý¾Ý
		 local nTempSign = "ZNDJ"..LuaFnObjId2Guid(sceneId,selfId)
		 LuaFnSetGlobalDataString(sceneId,selfId,nTempSign,"ZNDJ"..nSkillData)
		 BeginUICommand(sceneId)
		 UICommand_AddString(sceneId,nSkillData);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 100189061)		 
end
---/////////////////×ÓÅ®¼¼ÄÜÉýC¤p
function x229027_InfantSkillLevelUp(sceneId,selfId,arg2)--12-15
         -- AddGlobalCountNews(sceneId,arg2)
		 if arg2 == nil then
            return
         end
		 
		-- local _,InfantIsok = x229027_GetInfantData(sceneId,selfId)
		 local _,InfantIsok = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
         local nSkill = {InfantIsok[12],InfantIsok[13],InfantIsok[14],InfantIsok[15]}
		 ---//////¼ì²âÏÂ²ÄÁÏ emmmm ÇÐ³ö¼¼ÄÜµÈC¤p
		 local nSkillLevel = tonumber(strsub(nSkill[arg2],2,3))
		 local nSkillType = strsub(nSkill[arg2],1,1)
		 if nSkillLevel >= 9 then
		     x229027_NotifyTip( sceneId, selfId, "#{ZNJCS_130825_87}" )
		     return
		 end
		-- TryRecieveItem(sceneId,selfId,38000656,1)
		 local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		 if nMoneySelf < 50000 then		
            x229027_NotifyTip( sceneId, selfId, "Ti«n vàng không ðü." )		 
		    return
		 end		
		 if LuaFnMtl_GetCostNum(sceneId, selfId,38000656,38000657) < 1 then
		    x229027_NotifyTip( sceneId, selfId, "#{ZNJCS_130825_88}" )--#HHÄã±³°üÖÐÃ»ÓÐÎ´¼ÓËøµÄÎòÁéÖé		
		    return
		 end
		 ---//////Ìõ¼þÍ¨¹ý£¬¿Û³ý½ðÇ®ºÍÎïÆ·
		 local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,38000656,38000657)
	     if nRet ~= 1 then
		      BeginEvent( sceneId )
			  AddText( sceneId, StringTable_GetData(347) )
		      EndEvent( sceneId )
		      DispatchMissionTips( sceneId, selfId )
		     return
	     end
		 LuaFnCostMoneyWithPriority( sceneId, selfId,50000)--¿ÛÇ®		
         --///////´¦Àí¼¼ÄÜÉýC¤p
         local nSkillUpRate = {100,70,60,50,40,30,20,10,5}
         if random(1,100) >	nSkillUpRate[nSkillLevel] then
		    x229027_NotifyTip( sceneId, selfId, "#{ZNJCS_130825_90}" )		 
		    return
		 end
		 local nSkillID = {12,13,14,15}
		 local NowLevel = nSkillType.."0"..nSkillLevel+1
		 x229027_SetInfantData(sceneId,selfId,nSkillID[arg2],NowLevel)
		 x229027_NotifyTip( sceneId, selfId, "#{ZNJCS_130825_89}" )
         CallScriptFunction(229028,"OnEventRequest",sceneId,selfId,selfId,2);			 
end
---///////×ÓÅ®×°±¸È¡ÏÂ
function x229027_InfantEuqipOut(sceneId,selfId,arg2)    
         if arg2 == 7 then
		    x229027_InfantTakeOutDressEuqip(sceneId,selfId)
		    return
		 end
		 --local _,InfantIsok = x229027_GetInfantData(sceneId,selfId)
		 local _,InfantIsok = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
         local SetData = {36,37,38,39,40,41}
		 local EuqipQual = {42,43,44,45,46,47}
		 if tonumber(InfantIsok[SetData[arg2]]) == 0 then
		    return
		 end
		 --42-47×ÓÅ®×°±¸ÐÇC¤p½Ó¿Ú
		 local nPos = TryRecieveItem(sceneId,selfId,tonumber(InfantIsok[SetData[arg2]]),1)
		 LuaFnSetItemCreator(sceneId,selfId,nPos,"&ZNDJ"..tostring(InfantIsok[EuqipQual[arg2]]))
		 LuaFnItemBind(sceneId,selfId,nPos)
		 x229027_SetInfantData(sceneId,selfId,SetData[arg2],0,arg2)
end
---///////×ÓÅ®×°±¸´©´÷
function x229027_InfantEuqip(sceneId,selfId,arg2)--MD_InfantEquipAttr 36-41
         local nQual = 0
		 local _,GetData = LuaFnGetItemCreator( sceneId, selfId,arg2)
		 if GetData == nil then
		    nQual = 0
		 else
         	local _,_,Qual = strfind(GetData,"&ZNDJ(%w)")
			nQual = tonumber(Qual)
		 end
		 local EquipQual = GetMissionDataEx(sceneId,selfId,MD_InfantEquipAttr)
		 local nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, arg2 )
		 local EquipType = mod(floor(nItemId/10),10)--1 2 3 4 5 6
		 local _,InfantIsok = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
		 --local _,InfantIsok = x229027_GetInfantData(sceneId,selfId)
         local SetData = {36,37,38,39,40,41}
		 if tonumber(InfantIsok[1]) == 0 then
		    x229027_NotifyTip( sceneId, selfId, "Chßa có ðßþc con cái, không th¬ trang b¸" )
		    return
		 end
		 if tonumber(InfantIsok[3]) < 91 then
		    x229027_NotifyTip( sceneId, selfId, "Con cái chßa ðÕt t¾i c¤p 91, không th¬ m£c" )
		    return
		 end
		 if tonumber(InfantIsok[SetData[EquipType]]) ~= 0 then
		    x229027_NotifyTip( sceneId, selfId, "v¸ trí ðã có trang b¸, vui lòng c·i trß¾c!" )
		    return
		 end
		 local EquipQualTable = {mod(EquipQual,10),mod(floor(EquipQual/10),10),mod(floor(EquipQual/100),10),mod(floor(EquipQual/1000),10),mod(floor(EquipQual/10000),10),mod(floor(EquipQual/100000),10)}
		 if nQual > 0 then
		    EquipQualTable[EquipType] = nQual
		 end
		 local nData = ""
		 for i = 1,getn(EquipQualTable) do
		    nData = nData..tostring(EquipQualTable[i])
		 end
		 SetMissionData(sceneId,selfId,MD_InfantEquipAttr,tonumber(nData))
		 
		 x229027_SetInfantData(sceneId,selfId,SetData[EquipType],nItemId,nQual)
		 LuaFnEraseItem( sceneId, selfId, arg2 )		 
		 
end
function x229027_CompositeBooksUpStart(sceneId,selfId,arg2)
         local nMaterialID_1 = 38000807
         local nMaterialID_2 = 38000808
		 --TryRecieveItem(sceneId,selfId,38000808,1)
		 local nQual = 1
		 local _,GetData = LuaFnGetItemCreator( sceneId, selfId,arg2)
		 if GetData == nil then
		    GetData = "&ZNDJ1"            			
         else
		    local _,_,nStrFiled = strfind(GetData,"&ZNDJ(%w)")
			if tonumber(nStrFiled) == 9 then
			   x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_43}" )--#H¸Ãµä¼®µÄÑÐÏ°µÈC¤pÒÑ´ïÉÏÏÞ£¬ÎÞ·¨¼ÌÐø½øÐÐÑÐÏ°.
			   return
			end
			GetData = "&ZNDJ"..tonumber(nStrFiled)+1
			nQual = tonumber(nStrFiled)			
		 end
		 if LuaFnMtl_GetCostNum(sceneId, selfId,nMaterialID_1,nMaterialID_2) < 1 then
		    x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_46}" )--#HÄúµÄ±³°üÖÐÃ»ÓÐµä¼®×¢½â£¬»òµä¼®×¢½âÒÑ±»¼ÓËø.		
		    return
		 end
		 local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		 if nMoneySelf < 10000 then		
            x229027_NotifyTip( sceneId, selfId, "Ti«n vàng không ðü." )		 
		    return
		 end
		  ---///µÈC¤p¼ì²âÍ¨¹ý£¬ÎïÆ·¼ì²âÍ¨¹ý£¬¿ªÊ¼¿Û½ðÇ®¿Û³ýÎïÆ·
		 local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,nMaterialID_1,nMaterialID_2)
	     if nRet ~= 1 then
		      BeginEvent( sceneId )
			  AddText( sceneId, StringTable_GetData(347) )
		      EndEvent( sceneId )
		      DispatchMissionTips( sceneId, selfId )
		     return
	     end
		 LuaFnCostMoneyWithPriority( sceneId, selfId,10000)--¿ÛÇ®
		 --////¼¸ÂÊ¼ì²â
		 local rate = {99,70,60,50,40,30,20,10,5}
		 if nQual == 0 then
		    nQual = 1
		 end
		 if random(100) > rate[nQual] then
		    x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_48}" )--#HÑÐÏ°Ê§°Ü£¬ÑÐÏ°µÈC¤pÎ´ÄÜÌáÉý.		
		    return
		 end		 
		 LuaFnSetItemCreator(sceneId,selfId,arg2,GetData)
         x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_47}" )
		 AddGlobalCountNews(sceneId,format("#PTÕi #GLÕc Dß½ng [152,176]#YTØ Lµ Tiên Sinh #Pchï ði¬m#{_INFOUSR"..GetName(sceneId,selfId).."}#Pcon cái kh± tâm nghiên cÑu m¤y ngày, r¯t cøc tÕi h÷c t§p {_INFOMSG%s}#P th¶i ph¥n nào hi¬u ðßþc, ð¯i v¾i bµ ði¬n t¸ch  h÷c t§p ðã ðÕt t¾i#G"..nQual+1 .."C¤p#P.",GetBagItemTransfer( sceneId, selfId, arg2 )))
end

function GetInfantCard_Qual(sceneId,selfId,nPos)
         local ItemID = LuaFnGetItemTableIndexByIndex(sceneId,selfId,nPos)
		 local Qual = mod(ItemID,10)
   return Qual
end
function x229027_CompositeBooks(sceneId,selfId,arg2,arg3)
         local SrcItemID = LuaFnGetItemTableIndexByIndex(sceneId,selfId,arg2)
		 local DesItemID = LuaFnGetItemTableIndexByIndex(sceneId,selfId,arg3)
		 local qual = GetInfantCard_Qual(sceneId,selfId,arg2)
         if SrcItemID < 10230011 or SrcItemID > 10233064 then--³öÏÖÕâÖÖÇé¿ö¿Ï¶¨¸Ä²¹¶¡ÁË£¬²»¸øÌáÊ¾ÁË ÀÁµÃ¸øÉµ±ÆÌáÊ¾
		    return
		 end
         if DesItemID < 10230011 or DesItemID > 10233064 then--³öÏÖÕâÖÖÇé¿ö¿Ï¶¨¸Ä²¹¶¡ÁË£¬²»¸øÌáÊ¾ÁË ÀÁµÃ¸øÉµ±ÆÌáÊ¾
		    return
		 end
		 if GetInfantCard_Qual(sceneId,selfId,arg2) ~= GetInfantCard_Qual(sceneId,selfId,arg3) then--///ÅÐ¶ÏÁ½¸öµä¼®µÄÆ·ÖÊ
		    x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_15}" ) 
		    return
		 end
		 if GetInfantCard_Qual(sceneId,selfId,arg2) >= 4 then ---///ÅÐ¶Ïµä¼®ÊÇ·ñÂúC¤pÁË,ÕâÀï·þÎñ¶ËÅÐ¶Ï¹ýÁË£¬Ò²²»¸øÌáÊ¾ÁËºÍÉÏÃæÒ»Ñù
		    return
		 end
		 local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)---ÆäÊµÕâÀï²¹¶¡ÒÑ¾­ÅÐ¶ÏÁË£¬·ÀÖ¹ÐÞ¸Ä°É.²»¹»Ö±½Ó¶Ïµô£¬²»Ð´ÌáÊ¾ÁË
		 if nMoneySelf < 10000 then		    
		    return
		 end
		 LuaFnCostMoneyWithPriority( sceneId, selfId,10000)--¿ÛÇ®
		 LuaFnEraseItem( sceneId, selfId, arg2 )
		 LuaFnEraseItem( sceneId, selfId, arg3 )		 
         local g_SuccRate = {
	     [1] = 65,
	     [2] = 45,
	     [3] = 35,
	     [4] = 100,
         }	
         --g_SuccRate[qual+1]
         if random(100) > g_SuccRate[qual]	then--Ö±½ÓºÏ³ÉÊ§°Ü°É.²»¸ø²ÐÒ³ÁË.Ë½·þÃ»±ØÒªµÄ¶«Î÷
		    x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_31}" )			
		    return
		 end
		 local Pos = TryRecieveItem(sceneId,selfId,SrcItemID+1,1)--¸ø¶«Î÷
         x229027_NotifyTip( sceneId, selfId, "#{KPWFS_131112_29}" )		--ºÏ³É³É¹¦
         AddGlobalCountNews(sceneId,format("#P#{_INFOUSR"..GetName(sceneId,selfId).."}#PÐem hai quy¬n ði¬n t¸ch con cái giao cho #GLÕc Dß½ng #H[152,176]#Y TØ Lµ Tiên Sinh #P, chï th¤y tiên sinh ð« bút chïnh sØa, chï khoäng nØa kh¡c thª nhßng hþp thành ra tuy®t thª ði¬n t¸ch #{_INFOMSG%s}#P, th§t sñ là ghen t¸ ngß¶i bên ngoài.",GetBagItemTransfer( sceneId, selfId, Pos )))	 
		 
end
function x229027_SetInfantHero(sceneId,selfId,arg2)
         local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		 if nMoneySelf < 1000000 then
		    x229027_NotifyTip( sceneId, selfId, "Ti«n vàng không ðü" )
		    return
		 end
		 local _,nData = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>
		 --local _,nData = x229027_GetInfantData(sceneId,selfId)
		 LuaFnCostMoneyWithPriority( sceneId, selfId,1000000)            
			local g_HeroName = {
	        [1] = "Ki«u Phong",
	        [2] = "Ðoàn Dñ",
	        [3] = "Hß Trúc",
	        [4] = "Vß½ng Ngæ Yên",
            }
			if tonumber(nData[2]) == 0 then
			   x229027_NotifyTip( sceneId, selfId, "#{YXPY_20131118_34}" ) 
			   return
			end
			if tonumber(nData[16]) == arg2 then
			   x229027_NotifyTip( sceneId, selfId, "#HCon cái bÕn hi®n tÕi ðã l¤y"..g_HeroName[arg2].."Làm trß·ng thành chí hß¾ng, không c¥n lña ch÷n lÕi." ) 
			   return
			end			
			if tonumber(nData[3]) < 91 then
			   x229027_NotifyTip( sceneId, selfId, "#{YXPY_20131118_36}" )
			   return
			end
		 x229027_NotifyTip( sceneId, selfId, "#HThành công lña ch÷n"..g_HeroName[arg2].."Làm con cái bÕn trß·ng thành chí hß¾ng!" )
         AddGlobalCountNews(sceneId,"#P#{_INFOUSR"..GetName(sceneId,selfId).."}#PKhông ch¯i t× gian kh± mà dçn d¡t bän thân con cái m· #GLÕc Dß½ng #h[152,176]#Y TØ Lµ Tiên Sinh #P ð¬, lña ch÷n ðß½ng thª nhân ki®t:#G"..g_HeroName[arg2].."#PLàm nhß con cái t¤m gß½ng ð¯i v¾i kì tiªn hành b°i dßÞng, th§t có th¬ nói là døng tâm lß½ng kh±. Tin tß·ng tÕi kì con cái l¾n lên là lúc, ch¡c ch¡n ph¥n nào thành tñu.")
         x229027_SetInfantData(sceneId,selfId,16,arg2)
		 DispatchUICommand(sceneId,selfId, 20131205) 
end
---////////////////////////////×ÓÅ®Êý¾Ý¿â³õÊ¼»¯·´ÕýåÐÒ£×ÓµÄÕâ¸ö°æ±¾ÒÑ¾­ÓÃtxtºÏÇøÎÊÌâºÜÄÑ.ÕâÀïÖ±½ÓÓÃtxt°É ÀÁµÃÈ¥Ð´½Ó¿ÚÁË..½Ó¿ÚÓÃÀ´¼ÇÂ¼±ðµÄÓÃ°É
function x229027_InfantInitialization(sceneId,selfId)       
         ---×ÓÅ®Êý¾Ý¿â½á¹¹
		 ---ÐÕÃû ÐÔ±ð
         ---µÈC¤p   ¾­Ñé
		 ---¸¸Ç×Ãû×Ö Ä¸Ç×Ãû×Ö
		 ---Ê« Êé Àñ ÀÖ Éä
		 ---skill1 skill2 skill3 skill4
		 ---Ö¾ÏòÀà±ð ½×¶Î
		 ---ÌåÁ¦ ÃüÖÐ Éí·¨ ÉÁ±Ü »áÐÄ ±ù »ð Ðþ ¶¾
		 ---¶îÍâÌåÁ¦ ¶îÍâÃüÖÐ ¶îÍâÉí·¨ ¶îÍâÉÁ±Ü ¶îÍâ»áÐÄ ¶îÍâ±ù ¶îÍâ»ð ¶îÍâÐþ ¶îÍâ¶¾ 
		 ---µä¼®1 µä¼®2 µä¼®3 µä¼®4 µä¼®5 µä¼®6
		 ---µä¼®1 µä¼®2 µä¼®3 µä¼®4 µä¼®5 µä¼®6ÐÇÐÇ
         local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
		 if handle == nil then
		    local hand = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "w")
			local nStr = GetName(sceneId,selfId).."\t0".."\n1".."\t0\nCha\tM©\n0\t0\t0\t0\t0\n0\t0\t0\t0\n0\t1\n0\t0\t0\t0\t0\t0\t0\t0\t0\n0\t0\t0\t0\t0\t0\t0\t0\t0\n0\t0\t0\t0\t0\t0\n0\t0\t0\t0\t0\t0\n"
			write(hand,nStr)
	        closefile(hand)
		 else
            closefile(handle)		 
		 end
end
function x229027_GetInFantAttr(sceneId,selfId)
         local nAttr = {}
		 for i =  1,17 do
		     nAttr[i] = 0
		 end
		 local skill = {}--¼¼ÄÜ±í£¬Ò»»áµ¥¶ÀÇÐ³ö
		 local suyang = 0--ËØÑø
		 local cardid = {}
		 local cardstart = {}
		 local jichushuxing = {}
		 for i = 1,9 do
		   jichushuxing[i] = 0
		 end
		 local nzhixiang = 0
         local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
		 if handle == nil then
		    return floor(nAttr[1]),floor(nAttr[2]),floor(nAttr[3]),floor(nAttr[4]),floor(nAttr[5]),floor(nAttr[6]),floor(nAttr[7]),floor(nAttr[8]),floor(nAttr[9]),floor(nAttr[10]),floor(nAttr[11]),floor(nAttr[12]),floor(nAttr[13]),floor(nAttr[14]),floor(nAttr[15]),floor(nAttr[16]),floor(nAttr[17])
		 end
		 for i = 1,10 do
		    local LineData = read(handle, "*l")
			if LineData == nil then
			   break
			end
			if i == 1 then--ÅÐ¶ÏÊÇ·ñÓÐ×ÓÅ®
			   local _,_,name,sex = strfind(LineData,"(.*)\t(.*)") 
			   if tonumber(sex) == 0 then
			      return nAttr[1],nAttr[2],nAttr[3],nAttr[4],nAttr[5],nAttr[6],nAttr[7],nAttr[8],nAttr[9],nAttr[10],nAttr[11],nAttr[12],nAttr[13],nAttr[14],nAttr[15],nAttr[16],nAttr[17]
			   end
			end
			----////ÏÈµÃµ½¼¼ÄÜ´øÀ´µÄÊôÐÔ¼Ó³É
			if i == 4 then--×ÓÅ®ËØÑø
			   local _,_,suyanga,suyangb,suyangc,suyangd,suyange = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
			   suyang = tonumber(suyanga) +tonumber(suyangb) + tonumber(suyangc) + tonumber(suyangd) + tonumber(suyange)
			end
			if i == 5 then--×ÓÅ®¼¼ÄÜ
			   local _,_,skilla,skillb,skillc,skilld = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)")
			   skill[1],skill[2],skill[3],skill[4] = skilla,skillb,skillc,skilld
			end
			if i == 6 then--Ö¾ÏòÀà±ð
			   local _,_,zhixiang,_ = strfind(LineData,"(.*)\t(.*)")
			   nzhixiang = tonumber(zhixiang)
			end
			if i == 7 then--×ÓÅ®ÊôÐÔ
			   local _,_,Attr1,Attr2,Attr3,Attr4,Attr5,Attr6,Attr7,Attr8,Attr9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
			   nAttr[1],nAttr[2],nAttr[3],nAttr[4],nAttr[5],nAttr[6],nAttr[7],nAttr[8],nAttr[9] = tonumber(Attr1),tonumber(Attr2),tonumber(Attr3),tonumber(Attr4),tonumber(Attr5),tonumber(Attr6),tonumber(Attr7),tonumber(Attr8),tonumber(Attr9)
			end
			if i == 8 then--×ÓÅ®¶îÍâÊôÐÔ
			   local _,_,nAttr1,nAttr2,nAttr3,nAttr4,nAttr5,nAttr6,nAttr7,nAttr8,nAttr9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")			   
			   jichushuxing[1],jichushuxing[2],jichushuxing[3],jichushuxing[4],jichushuxing[5],jichushuxing[6],jichushuxing[7],jichushuxing[8],jichushuxing[9] = tonumber(nAttr1),tonumber(nAttr2),tonumber(nAttr3),tonumber(nAttr4),tonumber(nAttr5),tonumber(nAttr6),tonumber(nAttr7),tonumber(nAttr8),tonumber(nAttr9)
			end				
			if i == 9 then--×ÓÅ®×°±¸
			   local _,_,carid1,carid2,carid3,carid4,carid5,carid6= strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
			   cardid[1],cardid[2],cardid[3],cardid[4],cardid[5],cardid[6] = tonumber(carid1),tonumber(carid2),tonumber(carid3),tonumber(carid4),tonumber(carid5),tonumber(carid6)
			end			
			if i == 10 then--×ÓÅ®×°±¸
			   local _,_,cardstart1,cardstart2,cardstart3,cardstart4,cardstart5,cardstart6= strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
			   cardstart[1],cardstart[2],cardstart[3],cardstart[4],cardstart[5],cardstart[6] = tonumber(cardstart1),tonumber(cardstart2),tonumber(cardstart3),tonumber(cardstart4),tonumber(cardstart5),tonumber(cardstart6)
			end					  	 
		 end
		 closefile(handle)	
		 local nskill  = {["A"] = 10,["B"] = 12,["C"] = 14,["D"] = 16,["E"] = 11,["F"] = 13,["G"] = 15,["H"] = 17}
         if skill[1] ~= "0" then
		   for i = 1,4 do
		      local skillstr = strsub(skill[i],1,1)
			  local skilllevle = strsub(skill[i],2,3)			  
			  nAttr[nskill[skillstr]] = nAttr[nskill[skillstr]] + tonumber(skilllevle)*10*(1+suyang/100)
		   end
		 end
		 local zhixiangshuxing = {9,7,6,8}--¶¾»ð±ùÐþ
		 local qiyushuxing = {1,2,5,3,4}
		 local iszhixiangandequip = {[1] =3,[2]=1,[3]=0,[4]=2}
		 local vale = 1
		   for i = 1,6 do
		      if cardid[i] ~= 0 then
			     if mod(floor(cardid[i]/1000),10) == iszhixiangandequip[nzhixiang] then
				    vale = 1.35
				 else
					vale = 1
				 end
			     if i == 1 then
			     nAttr[zhixiangshuxing[nzhixiang]] =nAttr[zhixiangshuxing[nzhixiang]]*vale + jichushuxing[zhixiangshuxing[nzhixiang]]
				 else
				 nAttr[qiyushuxing[i-1]] = nAttr[qiyushuxing[i-1]]*vale + jichushuxing[qiyushuxing[i-1]]
				 end
			  end
		   end
		 

         --ÌåÁ¦     ÃüÖÐ   Éí·¨      ÉÁ±Ü    »áÐÄ       ±ù       »ð       Ðþ      ¶¾      ±ù¿¹     ±ù¼õ¿¹    »ð¿»   »ð¼õ¿¹    Ðþ¿¹     Ðþ¼õ¿¹    ¶¾¿¹    ¶¾¼õ¿¹
  return floor(nAttr[1]),floor(nAttr[2]),floor(nAttr[3]),floor(nAttr[4]),floor(nAttr[5]),floor(nAttr[6]),floor(nAttr[7]),floor(nAttr[8]),floor(nAttr[9]),floor(nAttr[10]),floor(nAttr[11]),floor(nAttr[12]),floor(nAttr[13]),floor(nAttr[14]),floor(nAttr[15]),floor(nAttr[16]),floor(nAttr[17])
end

---////////////////////////////Ð´Èë×ÓÅ®Êý¾Ý
function x229027_SetInfantData(sceneId,selfId,nType,arg1,arg2)
         local g_Infant_LevelExp	={60,66,72,78,84,90,96,102,108,114,120,126,132,138,144,150,156,162,168,174,180,186,192,198,204,210,216,222,228,234,278,322,366,410,454,498,542,586,630,674,718,762,806,850,894,938,982,1026,1070,1114,1202,1246,1290,1334,1378,1422,1466,1510,1554,1641,1728,1815,1902,1989,2076,2163,2250,2337,2424,2511,2598,2685,2772,2859,2946,3033,3120,3207,3294,3381,3468,3555,3642,3729,3816,3903,3990,4077,4164,4600,5400,6400,8600,10800,13000,15200,17200,19400,21600,26000,30400,34600,39000,43400,47600,52000,56400,60800,65000,72200,79600,86800,94000,101200,108400,115800,123000,123000,123000}
		 --local _,nDataFile = x229027_GetInfantData(sceneId,selfId)	
		 local _,nDataFile = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>		 
		--/////////////////¾­Ñé²¿·ÖÌØÐ´Ò»ÏÂ£¬ÕâÀïÒª´¦ÀíÏÂ¾­Ñé¹»¶àÉÙ¾ÍÌáÉý¾­ÑéµÄ
		if nType == 4 then
		    local Exp = 0
			for i = 1,getn(g_Infant_LevelExp) do
			   Exp = Exp + g_Infant_LevelExp[i]
			   if Exp >= tonumber(nDataFile[4])+arg1 then
			      nDataFile[3] = tostring(i)
				   --////ÕâÀïÐèÇó¾­ÑéÊµ¼ÊÏÔÊ¾ÓÉ²¹¶¡ÅÐ¶Ï°É£¬ÕâÀï²»´¦ÀíÁË

			      break
			   end
			end
			if tonumber(nDataFile[3]) >= 31 and nDataFile[12] == "0" then--µÈC¤p³¬³ö31C¤p¿ªÊ¼¸øËæ»ú¼¼ÄÜ
			   local skillTable = {"A","B","C","D","E","F","G","H"}
			   for i = 1,4 do
			      nDataFile[11+i] = skillTable[random(1,8)].."01"
			   end
			end
			local LevelTbale = {{1,30},{31,60},{61,90},{91,119}}
			for i =1,4 do
			   if tonumber(nDataFile[3]) >= LevelTbale[i][1] and tonumber(nDataFile[3]) <= LevelTbale[i][2] then
			      nDataFile[17] = i
			   end
			end
			---18-26
			local nAttrTable = {18,19,20,21,22}--,23,24,25,26
			local nNumAttr = {1.2,13.66,0.63,4.53,0.11}--1.04
			for i = 1,getn(nAttrTable) do
			   nDataFile[nAttrTable[i]] = tostring(ceil(tonumber(nDataFile[3]) * nNumAttr[i]))
			end
			arg1 = tonumber(nDataFile[4])+arg1
			local nHero = {26,24,23,25}--Ó¢ÐÛÖ¾ÏòÊôÐÔËæµÈC¤pÌáÉý
			for i = 1,4 do
			    if tonumber(nDataFile[nHero[i]]) ~= 0 then
				   nDataFile[nHero[i]] = tostring(ceil(tonumber(nDataFile[3]) * 1.04))
				end
			end
		 end		 
        --/////////////////¾­Ñé²¿·ÖÌØÐ´Ò»ÏÂ£¬ÕâÀïÒª´¦ÀíÏÂ¾­Ñé¹»¶àÉÙ¾ÍÌáÉý¾­ÑéµÄ
		 if nType == 16 then-----///////////////////Ó¢ÐÛÖ¾ÏòÌØÐ´
		    local nHero = {26,24,23,25}--Ó¢ÐÛÖ¾ÏòÊôÐÔËæµÈC¤pÌáÉý
			nDataFile[nHero[arg1]] = tostring(ceil(tonumber(nDataFile[3]) * 1.04))
			for i = 1,4 do
			   if i ~= arg1 then
			      nDataFile[nHero[i]] = "0"
			   end
			end
		 end
		 if nType == 7 then---ÎåÒÕÈ«¾í
		    nDataFile[8] = tonumber(nDataFile[8]) + arg1
		    nDataFile[9] = tonumber(nDataFile[9]) + arg1
		    nDataFile[10] = tonumber(nDataFile[10]) + arg1
		    nDataFile[11] = tonumber(nDataFile[11]) + arg1
			arg1 = tonumber(nDataFile[7]) + arg1
		 end
		 --27-35
		 --//////////////×ÓÅ®×°±¸ÊôÐÔÌØÐ´ 27 -35½Ó¿Ú
		 ---ÌåÁ¦ ÃüÖÐ Éí·¨ ÉÁ±Ü »áÐÄ ¶îÍâ±ù ¶îÍâ»ð ¶îÍâÐþ ¶îÍâ¶¾
		 local ShuxingData = {32,33,34,35}
		 local SetData = {[2]=27,[3]=28,[4]=31,[5]=29,[6]=30}
		 if nType >=36 and nType <= 41 then
            if  arg1 > 1000 then	 --´©×°±¸
		      local eWaiAttr,ShuXing = GetInfantCard_Atter(sceneId,selfId,arg1,arg2)--////µÃµ½×°±¸¼Ó³É£¬°üÀ¨ÐÇC¤pÔÚÄÚ
			  if ShuXing ~= 0 then
			     nDataFile[ShuxingData[ShuXing]] = eWaiAttr
			  else
                 nDataFile[SetData[floor(mod(arg1,100)/10)]] = eWaiAttr
			  end
              local EquipQual = {[36]=42,[37]=43,[38]=44,[39]=45,[40]=46,[41]=47}
			  nDataFile[EquipQual[nType]] = arg2			  
			else -- ÍÑ×°±¸
			   --/////4¸öÊôÐÔµÈÓÚ0
			   if arg2 == 1 then--ÍÑÉñ±øµä¼®
			     for i = 1,4 do
			       nDataFile[ShuxingData[i]] = "0"
			     end
			   else
			       nDataFile[SetData[arg2]] = "0" 
			   end
              local EquipQual = {[36]=42,[37]=43,[38]=44,[39]=45,[40]=46,[41]=47}
			  nDataFile[EquipQual[nType]] = "0"	               
			end
		 end
		 --//////////////×ÓÅ®×°±¸ÊôÐÔÌØÐ´ 27 -35½Ó¿Ú
		 nDataFile[nType] = tostring(arg1)
		 local NewStr = nDataFile[1].."\t"..nDataFile[2].."\n"..nDataFile[3].."\t"..nDataFile[4].."\n"..nDataFile[5].."\t"..nDataFile[6].."\n"..nDataFile[7].."\t"..nDataFile[8].."\t"..nDataFile[9].."\t"..nDataFile[10].."\t"..nDataFile[11].."\n"..nDataFile[12].."\t"..nDataFile[13].."\t"..nDataFile[14].."\t"..nDataFile[15].."\n"..nDataFile[16].."\t"..nDataFile[17].."\n"..nDataFile[18].."\t"..nDataFile[19].."\t"..nDataFile[20].."\t"..nDataFile[21].."\t"..nDataFile[22].."\t"..nDataFile[23].."\t"..nDataFile[24].."\t"..nDataFile[25].."\t"..nDataFile[26].."\n"..nDataFile[27].."\t"..nDataFile[28].."\t"..nDataFile[29].."\t"..nDataFile[30].."\t"..nDataFile[31].."\t"..nDataFile[32].."\t"..nDataFile[33].."\t"..nDataFile[34].."\t"..nDataFile[35].."\n"..nDataFile[36].."\t"..nDataFile[37].."\t"..nDataFile[38].."\t"..nDataFile[39].."\t"..nDataFile[40].."\t"..nDataFile[41].."\n"..nDataFile[42].."\t"..nDataFile[43].."\t"..nDataFile[44].."\t"..nDataFile[45].."\t"..nDataFile[46].."\t"..nDataFile[47].."\n"
         local hand = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "w")
		 write(hand,NewStr)
	     closefile(hand)
         x229027_RestInfantOpenUI(sceneId,selfId,nIndex)--Ë¢ÐÂ×ÓÅ®Ãæ°åÐÅÏ¢---ºóÃæÔÙ×öÏÂ×ÓÅ®×°±¸µÄË¢ÐÂÕâÀïÏÈÕâÑù	 
end
---////////////////////////////¶ÁÈ¡×ÓÅ®Êý¾Ý
function x229027_GetInfantData(sceneId,selfId)
        local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
        local Table = {}
		if handle ~= nil then
		   for i = 1,10 do
		      local LineData = read(handle, "*l")
			  if LineData == nil then
			     break
			  end
			  if i == 1 then
			     local _,_,name,sex = strfind(LineData,"(.*)\t(.*)")
				 Table[1] = name				 
				 Table[2] = sex				 
			  end
			  if i == 2 then
			     local _,_,level,Exp = strfind(LineData,"(.*)\t(.*)")
				 Table[3] = level
				 Table[4] = Exp
			  end
			  if i == 3 then
			     local _,_,Fname,Mname = strfind(LineData,"(.*)\t(.*)")
				 Table[5] = Fname
				 Table[6] = Mname
			  end
			  if i == 4 then
			     local _,_,shi,shu,li,yue,she = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				 Table[7] = shi
				 Table[8] = shu
				 Table[9] = li
				 Table[10] = yue
				 Table[11] = she
			  end
			  if i == 5 then
			     local _,_,skill1,skill2,skill3,skill4 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)")
				 Table[12] = skill1
				 Table[13] = skill2
				 Table[14] = skill3
				 Table[15] = skill4
			  end
			  if i == 6 then
			     local _,_,zhixiang,jieduan = strfind(LineData,"(.*)\t(.*)")
				 Table[16] = zhixiang
				 Table[17] = jieduan
			  end			  
			  if i == 7 then
			     local _,_,shuxing1,shuxing2,shuxing3,shuxing4,shuxing5,shuxing6,shuxing7,shuxing8,shuxing9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				 Table[18] = shuxing1
				 Table[19] = shuxing2
				 Table[20] = shuxing3
				 Table[21] = shuxing4
				 Table[22] = shuxing5
				 Table[23] = shuxing6
				 Table[24] = shuxing7
				 Table[25] = shuxing8
				 Table[26] = shuxing9
			  end				  
			  if i == 8 then
			     local _,_,eshuxing1,eshuxing2,eshuxing3,eshuxing4,eshuxing5,eshuxing6,eshuxing7,eshuxing8,eshuxing9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				 Table[27] = eshuxing1
				 Table[28] = eshuxing2
				 Table[29] = eshuxing3
				 Table[30] = eshuxing4
				 Table[31] = eshuxing5
				 Table[32] = eshuxing6
				 Table[33] = eshuxing7
				 Table[34] = eshuxing8
				 Table[35] = eshuxing9
			  end				  
			  if i == 9 then
			     local _,_,card1,card2,card3,card4,card5,card6 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				 Table[36] = card1
				 Table[37] = card2
				 Table[38] = card3
				 Table[39] = card4
				 Table[40] = card5
				 Table[41] = card6
				-- AddGlobalCountNews(sceneId,LineData)
			  end
			  if i == 10 then
			     local _,_,card11,card22,card33,card44,card55,card66 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				 Table[42] = card11
				 Table[43] = card22
				 Table[44] = card33
				 Table[45] = card44
				 Table[46] = card55
				 Table[47] = card66
				-- AddGlobalCountNews(sceneId,LineData)
			  end			  
		   end
		   closefile(handle)
		end
		
		local str = ""
		for i =1,getn(Table) do
		   str = str..Table[i]..","
		end
		local CardNum = ""
		for i = 42,47 do
		   CardNum = CardNum..Table[i]
		end
		LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_InfantHeroType,tonumber(Table[16]))
		LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_InfantEquipAttr,tonumber(CardNum))
   return str,Table
end
---////////////////////////////´ò¿ª×ÓÅ®½çÃæ
function x229027_InfantOpenUI(sceneId,selfId)
         --MD_InfantData
		 if GetMissionDataEx(sceneId,selfId,MD_InfantData) ~= 1 then---ÊÇ·ñ³õÊ¼»¯¹ý×ÓÅ®Êý¾Ý£¬±ÜÃâ¶à´Î´ò¿ªtxt
            x229027_InfantInitialization(sceneId,selfId)
			SetMissionDataEx(sceneId,selfId,MD_InfantData,1) 
		 end 
		 --local nData,_ = x229027_GetInfantData(sceneId,selfId)
		 local nData,_ = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>	
		 BeginUICommand(sceneId)
		 UICommand_AddString(sceneId,tostring(nData));
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 890196)
end

function x229027_RestInfantOpenUI(sceneId,selfId,nIndex)
		 LuaFnRefreshHumanData(sceneId,selfId)  --Ë¢ÐÂÈËÎï½çÃæÊôÐÔ
		 --local nData,_ = x229027_GetInfantData(sceneId,selfId) --¿ªÆô»á±¨´í --¡¾BUG 135¡¿
		 local nData,_ = LuaFnXiaoXiangGetInfantData(sceneId,selfId) --[BUG 54]ÐÞ¸´º¯Êý¶ÁÈ¡Êý¾ÝÎÊÌâ <QQ  Ò×Çà>	
		 BeginUICommand(sceneId)
		 UICommand_AddString(sceneId,tostring(nData));
		 UICommand_AddInt(sceneId,0);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 890197)
		  
end
function GetInfantCard_Atter(sceneId,selfId,nItemID,Qual)
   local ShuXingType = {[0]=1,[1]=2,[2]=3,[3]=4}
   local SetShuXing = ShuXingType[mod(floor(nItemID/1000),10)]
   local nDataTable = {
   --/////ÊôÐÔ
   [11] = 5,
   [12] = 13,
   [13] = 26,
   [14] = 50,
   [21] = 5,
   [22] = 15,
   [23] = 32,
   [24] = 60,
   [31] = 65,
   [32] = 182,
   [33] = 360,
   [34] = 652,
   [41] = 1,
   [42] = 2,
   [43] = 3,
   [44] = 5, 
   [51] = 2,
   [52] = 8,
   [53] = 16,
   [54] = 31,
   [61] = 20,
   [62] = 60,
   [63] = 120,
   [64] = 216,
   }
   if Qual == 0 then
      Qual = 0
   end
   if mod(nItemID,100) < 11 or mod(nItemID,100) > 14 then
      SetShuXing = 0
   end
   return (nDataTable[mod(nItemID,100)] * Qual)+nDataTable[mod(nItemID,100)],SetShuXing
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x229027_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
