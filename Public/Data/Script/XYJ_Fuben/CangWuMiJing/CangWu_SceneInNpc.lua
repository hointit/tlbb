--五方境入口NPC
--2019-10-24 16:31:39 逍遥子
x893086_g_scriptId = 893086
--**********************************
--事件交互入口
--**********************************
function x893086_OnDefaultEvent( sceneId, selfId, targetId )
	if GetLevel( sceneId, selfId ) < 92 then
		x893086_NotifyFailBox( sceneId, selfId, targetId, "#{JXPVP_170814_160}" )	
		return
	else 
		BeginEvent(sceneId)
			AddText( sceneId, "#{JXPVP_170814_04}" )				
			AddNumText( sceneId, x893086_g_scriptId, "#{JXPVP_170814_05}", 6, 1 )
			AddNumText( sceneId, x893086_g_scriptId, "#{JXPVP_170814_06}", 11, 2 )					
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
end
--**********************************
--事件列表选中一项
--**********************************
function x893086_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 1 then
		if CallScriptFunction(893087, "CheckTime",sceneId,selfId) == 0 then
			x893086_NotifyFailBox( sceneId, selfId, targetId, "#{JXPVP_170814_159}" )	
			return
		end
		CallScriptFunction((400900), "TransferFunc",sceneId, selfId, 711, 91, 91,85)--传送
    end
	if GetNumText() == 2 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXPVP_170814_07}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
end

--**********************************
-- 对话窗口信息提示
--**********************************
function x893086_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- 屏幕中间信息提示
--**********************************
function x893086_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
