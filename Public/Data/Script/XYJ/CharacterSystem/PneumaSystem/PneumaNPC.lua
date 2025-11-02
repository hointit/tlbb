--**********************************
-- 真元系统
-- 逍遥子 FOR XYJ
-- NPC
-- QQ 857904341
--**********************************
--脚本号
x990021_g_ScriptId = 990021
--**********************************
--事件列表
--**********************************
function x990021_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "#{ZYXT_120528_01}" )
		AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_03}", 6, 0 ) --凝元
		AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_02}", 6, 1 )
		AddNumText( sceneId, x990021_g_ScriptId, "#{CYZJ_150212_01}", 6, 2 )
		AddNumText( sceneId, x990021_g_ScriptId, "#{ZYZH_140618_01}", 6, 3 )
		--help
		AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_05}", 11,4 )
		AddNumText( sceneId, x990021_g_ScriptId, "#{CYZJ_150212_02}", 11,5 )
		AddNumText( sceneId, x990021_g_ScriptId, "#{ZYZH_140618_03}", 11,6 )
--		AddNumText( sceneId, x990021_g_ScriptId, "#G测试", 16, 888 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件列表选中一项
--**********************************
function x990021_OnEventRequest( sceneId, selfId, targetId, eventId )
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
--		x990021_NotifyTip( sceneId, selfId, Data )
--		SetMissionDataEx(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,99999)
	end
	if Operation == 0 then
		local nowJingJie = GetMissionDataEx(sceneId,selfId,MD_PNEUMA_JINGJIE)
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId, targetId)
			UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING))--g_exp 元晶
			UICommand_AddInt( sceneId, GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI))--g_chip 真元精粹
			--//mission flag pass
			UICommand_AddInt( sceneId, 0)--四极归真境
			UICommand_AddInt( sceneId, 0)--五气朝元境
			if nowJingJie == 1 then
				UICommand_AddInt( sceneId, 0)
				UICommand_AddInt( sceneId, 0)
				UICommand_AddInt( sceneId, 0)
				UICommand_AddInt( sceneId, 0)
			elseif nowJingJie == 2 then
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 0)
				UICommand_AddInt( sceneId, 0)
				UICommand_AddInt( sceneId, 0)
			elseif nowJingJie == 3 then
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 0)
				UICommand_AddInt( sceneId, 0)
			elseif nowJingJie == 4 then
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 0)
			elseif nowJingJie == 5 then
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 1)
				UICommand_AddInt( sceneId, 1)
			end
			UICommand_AddString(sceneId,CallScriptFunction( 990020, "GetZhenYuanNingLianPacket_Client",sceneId,selfId))
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 88990001)
	end
	if Operation == 1 then
		CallScriptFunction( 990020, "OpenZhenYuanActivation",sceneId,selfId)
		return
	end
	if Operation == 2 then
		CallScriptFunction( 990020, "OpenZhenYuanGold",sceneId,selfId)
		return
	end
	if Operation == 3 then
		CallScriptFunction( 990020, "OpenZhenYuanConvert",sceneId,selfId)
		return
	end
	if Operation == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{CYZJ_150212_03}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 4 then
		BeginEvent(sceneId)
			AddText( sceneId, "#{ZYXT_120528_06}" )
			AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_150}", 11, 100 )
			AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_151}", 11, 101 )
			AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_07}", 11, 102 )
			AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_08}", 11, 103 )
			AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_09}", 11, 104 )
			AddNumText( sceneId, x990021_g_ScriptId, "#{ZYXT_120528_10}", 11, 105 )
			AddNumText( sceneId, x990021_g_ScriptId, "Trang 馥u", 0, 106 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)	
		return
	end
	if Operation == 6 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYZH_140618_04}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	--/////////////////////////////////////////////
	if Operation == 100 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYXT_120528_152}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 101 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYXT_120528_153}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 102 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYXT_120528_11}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 103 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYXT_120528_12}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 104 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYXT_120528_13}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 105 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZYXT_120528_14}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 106 then
		x990021_UpdateEventList( sceneId, selfId,targetId )
		return
	end
end

--**********************************
--事件交互入口
--**********************************
function x990021_OnDefaultEvent( sceneId, selfId,targetId )
	x990021_UpdateEventList( sceneId, selfId, targetId )
end
--**********************************
-- 屏幕中间信息提示
--**********************************
function x990021_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end