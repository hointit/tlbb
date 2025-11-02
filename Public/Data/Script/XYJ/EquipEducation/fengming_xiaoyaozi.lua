--NPC-åÐÒ£×Ó
--[BUILD 2019-6-13 20:46:32 XYZ QQ857904341]
x760116_g_scriptId = 760116
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x760116_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{JXSQ_170804_01}")
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_02}", 6, 1 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_03}", 6, 2 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_04}", 6, 3 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_07}", 6, 4 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170810_154}", 6, 5 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170829_284}", 6, 6 )
		--
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_08}", 11, 100 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_09}", 11, 101 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXRW_170905_100}", 11, 102 )
		AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170829_288}", 11, 103 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x760116_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nOperaiton = GetNumText()
	if nOperaiton == 1 then
		--ÉñÆ÷¿ªÃÉ
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 1 )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 7020061 )
		return
	end
	if nOperaiton == 2 then
		--ÉÏ¹ÅÉñÆ÷ÓýÁé
		local nMaterialNum = LuaFnMtl_GetCostNum(sceneId, selfId,38002048,38002049)
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 1 )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt(sceneId,nMaterialNum)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 7020062 )
		return
	end
	if nOperaiton == 3 then
		--ÉÏ¹ÅÉñÆ÷ÉýÐÇ
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 1 )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 7020066 )
		return
	end
	if nOperaiton == 4 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{JXSQ_170804_131}")
			AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_132}", 6, 200 )
			AddNumText( sceneId, x760116_g_scriptId, "#{JXSQ_170804_133}", 6, 201 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nOperaiton == 5 then
		--Ì«¹ÅÉñÆ÷¸ü»»ÍâÐÎ
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 1 )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 7020065 )
		return
	end
	if nOperaiton == 6 then
		--ÉñÆ÷½âÃÉ
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 1 )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 920171116 )
		return
	end
	if nOperaiton == 100 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXSQ_170815_180}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 101 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXSQ_170815_181}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 102 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXRW_170905_145}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 103 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXSQ_170829_285}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 200 then
		--µØ»êÓñºÏ³É
		if LuaFnMtl_GetCostNum(sceneId, selfId,38002040,38002041) < 5 then
			x760116_NotifysTip(sceneId,selfId,"M®nh H°n Ng÷c cüa bÕn s¯ lßþng thiªu, ho£c ðã b¸ khóa.")
			return
		end
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,5,38002040,38002041)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		x760116_NotifysTip(sceneId,selfId,"Thành công hþp thành 1 cái Ð¸a H°n Ng÷c")
		TryRecieveItem(sceneId,selfId,38002042,1)
		return
	end
	if nOperaiton == 201 then
		--Ìì»êÓñºÏ³É
		if LuaFnMtl_GetCostNum(sceneId, selfId,38002042,38002043) < 5 then
			x760116_NotifysTip(sceneId,selfId,"Ð¸a H°n Ng÷c cüa bÕn s¯ lßþng thiªu, ho£c ðã b¸ khóa.")
			return
		end
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,5,38002042,38002043)
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		x760116_NotifysTip(sceneId,selfId,"Thành công hþp thành 1 cái Thiên H°n Ng÷c")
		TryRecieveItem(sceneId,selfId,38002044,1)
		return
	end
end
--**********************************
-- ÌáÊ¾´°¿Ú
--**********************************
function x760116_NotifyWind(sceneId,selfId,targetId,Msg)
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x760116_NotifysTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end