
--脚本号
x990019_g_ScriptId = 990019

--**********************************
--事件列表
--**********************************
function x990019_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "#{FMYZ_180529_5}" )
		AddNumText( sceneId, x990019_g_ScriptId, "#{FMYZ_180529_6}", 6, 0 )
		AddNumText( sceneId, x990019_g_ScriptId, "#{FMYZ_180529_7}", 6, 1 )
		AddNumText( sceneId, x990019_g_ScriptId, "#{FMYZ_180529_8}", 6, 2 )
		AddNumText( sceneId, x990019_g_ScriptId, "#{FMYZ_180529_9}", 11, 3 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件列表选中一项
--**********************************
function x990019_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Operation = GetNumText()
	if Operation == 0 then
		BeginUICommand(sceneId)
	        --UICommand_AddInt( sceneId,targetId)
	        EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032702)
	end
	if Operation == 1 then
		BeginEvent(sceneId)
			AddText( sceneId, "#{ZZZB_150811_297}" )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_97}", 6, 100 )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_98}", 6, 101 )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_99}", 6, 102 )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_100}", 6, 103 )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_101}", 6, 104 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if Operation == 2 then
		BeginEvent(sceneId)
			AddText( sceneId, "#{ZZZB_150811_298}" )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_271}", 6, 105 )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_272}", 6, 106 )
			AddNumText( sceneId, x990019_g_ScriptId, "#{ZZZB_150811_273}", 6, 107 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if Operation == 3 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{FMYZ_180529_10}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	--/////////////////////////////////////////////
	if Operation == 100 then
		BeginUICommand(sceneId)
	        UICommand_AddInt( sceneId,1)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032710)
		return
	end
	if Operation == 101 then
		BeginUICommand(sceneId)
	        UICommand_AddInt( sceneId,2)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032710)
		return
	end
	if Operation == 102 then
		BeginUICommand(sceneId)
	        UICommand_AddInt( sceneId,3)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032710)
		return
	end
	if Operation == 103 then
		BeginUICommand(sceneId)
	        UICommand_AddInt( sceneId,4)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032710)
		return
	end
	if Operation == 104 then
		BeginUICommand(sceneId)
	        UICommand_AddInt( sceneId,5)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032710)
		return
	end
	if Operation == 105 then
		BeginUICommand(sceneId)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032704)
		return
	end
	if Operation == 106 then
		BeginUICommand(sceneId)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032706)
		return
	end
	if Operation == 107 then
		BeginUICommand(sceneId)
	    EndUICommand( sceneId )
	    DispatchUICommand( sceneId, selfId,  2019032708)
		return
	end
end

--**********************************
--事件交互入口
--**********************************
function x990019_OnDefaultEvent( sceneId, selfId,targetId )
	x990019_UpdateEventList( sceneId, selfId, targetId )
end
--**********************************
-- 屏幕中间信息提示
--**********************************
function x990019_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end