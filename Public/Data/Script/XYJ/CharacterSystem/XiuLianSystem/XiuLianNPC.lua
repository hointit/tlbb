--**********************************
-- ÐÞÁ¶ÏµÍ³
-- åÐÒ£×Ó FOR XYJ
-- NPC
-- QQ 857904341
--**********************************
--½Å±¾ºÅ
x900008_g_ScriptId = 900008
x900008_g_ChangShenCaoItem = {38000639,40004689}
--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x900008_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "#{XL_090707_01}" )
		--Ôì»¯µ¤¿ª·Å
		AddNumText( sceneId, x900008_g_ScriptId, "#{LZZHD_130520_01}", 6, 4 )
		--
		AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_35}", 6, 0 ) --ÐÞÁ¶
		AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_36}", 6, 1 )
		AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_37}", 6, 2 )
		--help
		AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_38}", 11,3 )
		--Ôì»¯µ¤¿ª·Å
		AddNumText( sceneId, x900008_g_ScriptId, "#{LZZHD_130520_02}", 11, 5 )
		--
--		AddNumText( sceneId, x900008_g_ScriptId, "#G²âÊÔ", 16, 888 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x900008_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Operation = GetNumText()
	if Operation == 888 then
		--for i = 38000396,38000401 do
--			TryRecieveItem( sceneId, selfId, 10114000, 1)
--			TryRecieveItem( sceneId, selfId, 38000398, 1)
		--end
--		local Data = ""
--		for i = 1,12 do
--			local Factor = 1 * 10 ^ (i - 1)
--			local ElementsType = mod(floor(0 / Factor),10)
--			Data = Data..tonumber(ElementsType)
--		end
--		
--		x900008_NotifyTip( sceneId, selfId, Data )
--		SetMissionDataEx(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,99999)
	end
	if Operation == 0 then
		if GetLevel(sceneId,selfId) < 70 then
			x900008_NotifyTip( sceneId, selfId,"#{XL_090707_61}")
			return
		end
		if GetMissionData(sceneId,selfId,XIULIAN_JINGJIE_1) == 0 then
			SetMissionData(sceneId,selfId,XIULIAN_JINGJIE_1,11111111)
		end
		if GetMissionData(sceneId,selfId,XIULIAN_JINGJIE_2) == 0 then
			SetMissionData(sceneId,selfId,XIULIAN_JINGJIE_2,1111111)
		end
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			UICommand_AddInt(sceneId,1)--1ÐÞÁ¶2ÌáÉýÐÞÁ¶¾³½ç
			UICommand_AddInt(sceneId,0)--g_IsSpecialState
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 171717)
		return
	end
	if Operation == 1 then
		if GetLevel(sceneId,selfId) < 70 then
			x900008_NotifyTip( sceneId, selfId,"#{XL_090707_61}")
			return
		end
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			UICommand_AddInt(sceneId,2)--1ÐÞÁ¶2ÌáÉýÐÞÁ¶¾³½ç
			UICommand_AddInt(sceneId,0)--g_IsSpecialState
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 171717)
		return
	end
	if Operation == 2 then
		--ÕâÀï²Ý²ÝµÄÐ´Ò»ÏÂ£¬ÒÔºóÓÐ¿ÕÁËÔÚÓÅ»¯
		CallScriptFunction(990025,"AwardXiuLianTitle",sceneId,selfId,targetId)
		return
	end
	if Operation == 3 then
		BeginEvent(sceneId)
			AddText( sceneId, "#{XL_090707_46}" )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_60}", 11, 100 )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XLZY_120330_19}", 11, 101 )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_69}", 11, 102 )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_61}", 11, 103 )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_63}", 11, 104 )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XL_XML_64}", 11, 105 )
			AddNumText( sceneId, x900008_g_ScriptId, "#{XLPF_110520_01}", 11, 106 )
			AddNumText( sceneId, x900008_g_ScriptId, "Tr· v« trang ð¥u", 0, 107 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)	
		return
	end
	if Operation == 4 then
		BeginEvent(sceneId)
			AddText( sceneId, "#{LZZHD_130520_12}" )
			AddNumText( sceneId, x900008_g_ScriptId, "#{LZZHD_1300703_01}", 6, 108 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)	
		return
	end
	if Operation == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LZZHD_130520_03}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	--/////////////////////////////////////////////
	if Operation == 100 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XL_090707_48}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 101 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XLZY_120330_20}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 102 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XL_090707_52}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 103 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XL_090707_53}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 104 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XL_090707_55}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 105 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XL_090707_56}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 106 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XLPF_110520_02}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 107 then
		x900008_UpdateEventList( sceneId, selfId,targetId )
		return
	end
	--Á¶ÖÆÔì»¯µ¤
	if Operation == 108 then
		if GetLevel(sceneId,selfId) < 70 then
			x900008_NotifyTip( sceneId, selfId, "#{LZZHD_1300703_02}" )
			return
		end
		--½ñÈÕÁ¶ÖÆµÄ´ÎÊý
		local nTodayLianZhi = GetMissionDataEx(sceneId,selfId,MD_ZAOHUADAN_NUM)
		if nTodayLianZhi >= 3 then
			x900008_NotifyTip( sceneId, selfId, "#{LZZHD_1300703_03}" )
			return
		end
		--
		if LuaFnMtl_GetCostNum(sceneId,selfId,x900008_g_ChangShenCaoItem[1],x900008_g_ChangShenCaoItem[2]) < 10 then
			x900008_NotifyTip( sceneId, selfId, "#{LZZHD_1300703_04}" )
			return
		end
		if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x900008_NotifyTip( sceneId, selfId, "#{LZZHD_1300703_05}" )
			return
		end
		--¿ªÊ¼Á¶ÖÆÔì»¯µ¤
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,10,x900008_g_ChangShenCaoItem[1],x900008_g_ChangShenCaoItem[2])
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		TryRecieveItem(sceneId,selfId,38000640,1) --¸øÓèÔì»¯µ¤
		nTodayLianZhi = nTodayLianZhi + 1
		SetMissionDataEx(sceneId,selfId,MD_ZAOHUADAN_NUM,nTodayLianZhi)
		x900008_NotifyTip( sceneId, selfId, "#{LZZHD_1300703_06}" )
		x900008_NotifyTip( sceneId, selfId, "#{LZZHD_1300703_07}" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		return
	end
end

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x900008_OnDefaultEvent( sceneId, selfId,targetId )
	x900008_UpdateEventList( sceneId, selfId, targetId )
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x900008_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end