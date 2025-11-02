--NPC-欧冶青
--[BUILD 2019-6-5 22:39:04 XYZ QQ857904341]
x990027_g_scriptId = 990027
--**********************************
--事件交互入口
--**********************************
function x990027_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{KVKNPCJ_140305_13}")
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_02}", 6, 1 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_03}", 6, 2 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_04}", 6, 3 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_05}", 6, 4 )
--		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_05}", 6, 5 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_64}", 6, 6 )
		AddNumText( sceneId, x990027_g_scriptId, "#{WMZDXG_0831_01}", 6, 7 ) --神器修理
		--help
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_06}", 11, 8 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_07}", 11, 9 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_08}", 11, 10 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_09}", 11, 11 )
		AddNumText( sceneId, x990027_g_scriptId, "#{SQSX_120806_84}", 11, 12 )
		AddNumText( sceneId, x990027_g_scriptId, "#{DSJNPC_110922_19}", 11, 13 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--事件列表选中一项
--**********************************
function x990027_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nOperaiton = GetNumText()
	if nOperaiton == 1 then
		--神器通灵
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201208094 )
		return
	end
	if nOperaiton == 2 then
		--神器契合
		local nMaterialNum_1 = LuaFnMtl_GetCostNum(sceneId, selfId,30505821,30505822)
		local nMaterialNum_2 = LuaFnMtl_GetCostNum(sceneId, selfId,38002049,38002048)
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, nMaterialNum_1 )
			UICommand_AddInt( sceneId, nMaterialNum_2 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201208093 )
		return
	end
	if nOperaiton == 4 then
		--神器外观更换
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201208091 )
		return
	end
	if nOperaiton == 3 then
		--神器进阶
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201208092 )
		return
	end
	if nOperaiton == 6 then
		--神器蜕灵
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, 1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201208098 )
		return
	end
	if nOperaiton == 7 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, -1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 101526358 )
		return
	end
	if nOperaiton == 8 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{SQSX_120806_44}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 9 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{SQSX_120806_45}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 10 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{SQSX_120806_46}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 11 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{SQSX_120806_47}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 12 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{SQSX_120806_83}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if nOperaiton == 13 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{DSJNPC_110922_20}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
end
--**********************************
--醒目提示
--**********************************
function x990027_NotifysTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end