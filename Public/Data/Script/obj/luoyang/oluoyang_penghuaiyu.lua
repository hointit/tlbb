--ÂåÑôNPC
--Åí»³Óñ
--ÆÕÍ¨

x000110_g_scriptId = 000110
x000110_g_DataGroupName = {"H°ng Bäo ThÕch (c¤p 1)"," Løc Bäo ThÕch (c¤p 1)"," TØ Ng÷c (c¤p 1)"," T± Mçu Løc (c¤p 1)"," Hoàng Tinh ThÕch (c¤p 1)"," Lam Tinh ThÕch (c¤p 1)"," H°ng Tinh ThÕch (c¤p 1)"," Løc Tinh ThÕch (c¤p 1)"," Hoàng Ng÷c (c¤p 1)"," HÕo ThÕch (c¤p 1)"," Nguy®t Quang ThÕch (c¤p 1)"," Bích Tï (c¤p 1)"," Biªn ThÕch (c¤p 1)"}
x000110_g_DataGroupnIndex = {50113004,50113003,50103001,50114001,50102001,50102002,50102003,50102004,50112001,50112002,50112003,50112004,50104002}

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000110_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )

		AddText( sceneId, "#{BSLCYH_130529_02}" )
		
		AddNumText( sceneId, x000110_g_scriptId, "#GTrang b¸ công phß¶ng", 6, 2 )
		AddNumText( sceneId, x000110_g_scriptId, "#GBäo ThÕch công phß¶ng", 6, 1 )
		AddNumText( sceneId, x000110_g_scriptId, "Bäo ThÕch chuy¬n ð±i", 6, 100 )
		AddNumText( sceneId, x000110_g_scriptId, "Nguyên li®u hþp thành", 6, 4 )
		AddNumText( sceneId, x000110_g_scriptId, "#GNguyên li®u ði¬m kim", 6, 102 ) --20190514 add
		AddNumText( sceneId, x000110_g_scriptId, "#{FZYH_170213_7}", 6, 104 ) --20190514 add ¹ÅÀ¼Óñ¶Ò»»
		AddNumText( sceneId, x000110_g_scriptId, "Trang b¸ công phß¶ng gi¾i thi®u", 11, 101 )
		AddNumText( sceneId, x000110_g_scriptId, "Bäo ThÕch công phß¶ng gi¾i thi®u", 11, 0 )
		AddNumText( sceneId, x000110_g_scriptId, "Nguyên li®u hþp thành gi¾i thi®u", 11, 20 )
		AddNumText( sceneId, x000110_g_scriptId, "#{ZZQH_180929_2}", 11, 103 )--20190514 add
		AddNumText( sceneId, x000110_g_scriptId, "#{FZYH_170213_8}", 11, 105 ) --20190514 add ¹ÅÀ¼Óñ¶Ò»»
		AddNumText( sceneId, x000110_g_scriptId, "Bäo ThÕch thång c¤p", 6, 300 )
		--AddNumText( sceneId, x000110_g_scriptId, "Êý¾Ý²âÊÔ", 6, 100 )
		--
		--AddNumText( sceneId, x000110_g_scriptId, "±¦Ê¯µñ×Á", 6, 6 )
		--AddNumText( sceneId, x000110_g_scriptId, "±¦Ê¯ÈÛÁ¶", 6, 7 )

	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end


--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x000110_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nOperation = GetNumText()

	if nOperation == 300 then
 		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,201408140)      
	end
	if nOperation == 100 then
 		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,201302201)      
	end
	if nOperation == 101 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{BSLCYH_130529_06}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	--²ÄÁÏµã½ð 20190514
	if nOperation == 102 then
		local nWeekSJ_Times = GetMissionDataEx(sceneId,selfId,MD_DIANJING_NUM_WEEK)
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, nWeekSJ_Times )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,2018101301)
		return
	end
	if nOperation == 103 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{ZZQH_180929_3}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if nOperation == 104 then
		BeginEvent(sceneId)	
			AddText(sceneId,"#{FZYH_170213_10}")
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170823_36}",6,200);
			--
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_11}",6,201);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_12}",6,202);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_13}",6,203);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_14}",6,204);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_15}",6,205);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_16}",6,206);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_17}",6,207);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_18}",6,208);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_19}",6,209);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_20}",6,210);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_21}",6,211);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_22}",6,212);
			AddNumText(sceneId, x000110_g_scriptId,"#{FZYH_170213_23}",6,213);
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if nOperation == 105 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{FZYH_170213_9}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	--¹ÅÀ¼Óñ¶Ò»»²¿·Ö
	if nOperation == 200 then
		local nWeekExchangeTimes = GetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_WEEK)
		if nWeekExchangeTimes == 0 then
			x000110_NotifyFailTips( sceneId, selfId, "#{FZYH_170825_41}" )
			return
		else
			local nExchangeData = GetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_1)
			local nExchangeData_2 = GetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_2)
			local DataGroup = {0,0,0,0,0,0,0,0,0,0,0,0,0}
			for i = 1,13 do
				if i < 9 then
					local Factor = 1 * 10 ^ (i-1)
					DataGroup[i] = mod(floor(nExchangeData / Factor),10)
				else
					local Factor = 1 * 10 ^ (i-9)
					DataGroup[i] = mod(floor(nExchangeData_2 / Factor),10)
				end
			end
			BeginEvent(sceneId)						
				AddText(sceneId,"#{FZYH_170823_37}")
				AddText(sceneId,"  Tu¥n này #Wt±ng s¯ #Yc¤p 1 Bäo ThÕch ðã ð±i là:#G"..nWeekExchangeTimes.."#W/10#r")
				for i = 1,13 do
					if DataGroup[i] ~= 0 then
						AddText(sceneId,"    #Y"..x000110_g_DataGroupName[i].."#W:#G"..DataGroup[i].."#W/5")
					end
				end
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
	end
	if nOperation >= 201 and nOperation <= 213 then
		local nWeekExchangeTimes = GetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_WEEK)
		if nWeekExchangeTimes >= 10 then
			x000110_NotifyFailTips( sceneId, selfId, "BÕn tu¥n này s¯ lßþng ð±i Bäo ThÕch ðã ðÕt 10 viên, vui lòng cu¯i tu¥n lÕi ðªn nào." )
			return
		end
		if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 1 then
			x000110_NotifyFailTips( sceneId, selfId, "#{FZYH_170213_30}" )
			return
		end
		local nGLYNum = LuaFnGetAvailableItemCount(sceneId, selfId,38001982)
		if nGLYNum < 3 then
			x000110_NotifyFailTips( sceneId, selfId, "Trong túi ð° cüa bÕn c± lan ng÷c chßa khóa thiªu 3 cái, không th¬ ð±i." )
			return
		end
		local nGemIndex = nOperation - 200--mod(nOperation,10)
		local nExchangeData = GetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_1)
		local nExchangeData_2 = GetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_2)
		local DataGroup = {0,0,0,0,0,0,0,0,0,0,0,0,0}
		for i = 1,13 do
			if i < 9 then
				local Factor = 1 * 10 ^ (i-1)
				DataGroup[i] = mod(floor(nExchangeData / Factor),10)
			else
				local Factor = 1 * 10 ^ (i-9)
				DataGroup[i] = mod(floor(nExchangeData_2 / Factor),10)
			end
		end
		if DataGroup[nGemIndex] >= 5 then
			x000110_NotifyFailTips( sceneId, selfId, "BÕn tu¥n này ð±i"..x000110_g_DataGroupName[nGemIndex].."s¯ lßþng ðã ðÕt 5 viên, vui lòng thØ ð±i cái Bäo ThÕch khác." )
			return
		end
		DataGroup[nGemIndex] = DataGroup[nGemIndex] + 1
		local FinalData,FinalData_2 = 0,0
		for i = 1,8 do
			local Factor = 1 * 10 ^ (i-1)
			FinalData = FinalData + Factor * DataGroup[i]
		end
		for i = 9,13 do
			local Factor = 1 * 10 ^ (i-9)
			FinalData_2 = FinalData_2 + Factor * DataGroup[i]
		end
		nWeekExchangeTimes = nWeekExchangeTimes + 1
		SetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_WEEK,nWeekExchangeTimes)
		SetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_1,FinalData)
		SetMissionDataEx(sceneId,selfId,MD_GULANYU_COUNT_DATA_2,FinalData_2)
		LuaFnDelAvailableItem(sceneId,selfId,38001982,3)
		TryRecieveItem( sceneId, selfId,x000110_g_DataGroupnIndex[nGemIndex], 1 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x000110_NotifyFailTips( sceneId, selfId, "Äú»ñµÃÁË1¸ö"..GetItemName(sceneId,x000110_g_DataGroupnIndex[nGemIndex]) )
	end
	--¹ÅÀ¼Óñ¶Ò»»²¿·Ö
	if nOperation == 0 then
		BeginEvent(sceneId)	
		
			AddText(sceneId,"#{function_help_054}#r")
		
			AddNumText(sceneId, x000110_g_scriptId,"Trang b¸ ðøc l² gi¾i thi®u",11,8);
			AddNumText(sceneId, x000110_g_scriptId,"Bäo ThÕch hþp thành gi¾i thi®u",11,9);
			AddNumText(sceneId, x000110_g_scriptId,"Bäo ThÕch khäm nÕm gi¾i thi®u",11,10);
			AddNumText(sceneId, x000110_g_scriptId,"Bäo ThÕch gÞ bö gi¾i thi®u",11,11);
--				AddNumText(sceneId, x000110_g_scriptId,"×°±¸ÐÞÀí½éÉÜ",11,12);
			AddNumText(sceneId, x000110_g_scriptId,"Bäo ThÕch ðiêu trác gi¾i thi®u",11,13);
			AddNumText(sceneId, x000110_g_scriptId,"Bäo ThÕch dung luy®n gi¾i thi®u",11,14);
			AddNumText(sceneId, x000110_g_scriptId,"Th¡ng lþi Bäo ThÕch gi¾i thi®u",11,15);

		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	-- addstart 2008-10-21 add by cuiyinjie
	if nOperation == 20 then  -- add by cuiyinjie ²ÄÁÏºÏ³É½éÉÜ
		BeginEvent(sceneId)			
			AddText(sceneId,"#{SJSJ_081021_001}#r")
			AddNumText(sceneId, x000110_g_scriptId,"Tinh Thiªt thao tác gi¾i thi®u",11,21);
			AddNumText(sceneId, x000110_g_scriptId,"Bí Ngân thao tác gi¾i thi®u",11,22);
			AddNumText(sceneId, x000110_g_scriptId,"Väi Bông thao tác gi¾i thi®u",11,23);					
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	if nOperation == 21 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{SJSJ_081021_004}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 22 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{SJSJ_081021_005}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 23 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{SJSJ_081021_006}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	-- addend 2008-10-21 
	
	if nOperation == 8 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{function_help_039}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 9 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{function_help_040}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 10 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{function_help_041}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 11 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{function_help_042}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 12 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{function_help_043}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 13 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{INTERFACE_XML_GemCarve_6}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if nOperation == 14 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{JKBS_081021_022}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if nOperation == 15 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{JKBS_081021_023}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end

	if nOperation == 1 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 23 )
		return
	end

	if nOperation == 2 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2013060601 )--25
		return
	end
	
	if nOperation == 10 then --²ÄÁÏµã½ð
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 27 )
		return
	end

	if nOperation == 3 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 27 )
		return
	end

--		if nOperation == 4 then
--			BeginUICommand( sceneId )
--			UICommand_AddInt( sceneId, targetId )
--			EndUICommand( sceneId )
--			DispatchUICommand( sceneId, selfId, 19810424 )
--			return
--		end
	if nOperation == 4 then
		--2019-10-29 09:44:00 åÐÒ£×ÓÐÂÐ´²ÄÁÏºÏ³É
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 1 )
			UICommand_AddInt( sceneId, targetId )
			--²ÄÁÏ°üÊý¾Ý
			--ÃØÒø
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502001,20502006))
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502002,20502007))
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502003,20502008))
			-- --ÃÞ²¼
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501001,20501006))
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501002,20501007))
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501003,20501008))
			-- --¾«Ìú
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20500001,20500006))
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20500002,20500007))
			-- UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20500003,20500008))
			--°ó¶¨ºÍ·Ç°ó¶¨·Ö±ðÍ³¼ÆÊýÁ¿¡¢´ËÖµ´«¸ø¿Í»§¶Ë
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502001))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502002))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502003))
			--ÃÞ²¼
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501001))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501002))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501003))
			--¾«Ìú
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20500001))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20500002))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20500003))			
--[BUG 30] Ò×ÇàÐÂÔö°ó¶¨²ÄÁÏÑ¡Ïî 2021-1-9 9:38:41
			--°ó¶¨ÃØÒø
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502006))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502007))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20502008))
			--°ó¶¨ÃÞ²¼
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501006))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501007))
			UICommand_AddInt( sceneId,LuaFnMtl_GetCostNum(sceneId,selfId,20501008))			
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201812031 )--ÐÂ½çÃæ
		return
	end

	if nOperation == 5 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 19830424 )
		return
	end

	if nOperation == 6 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 112236 )
		return
	end

	if nOperation == 7 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 112237 )
		return
	end

end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x000110_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end