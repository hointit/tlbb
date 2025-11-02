--子女系统相关功能调用，一个脚本处理多功能
x229031_g_scriptId = 229031

function x229031_OnDefaultEvent( sceneId, selfId,targetId )
--TryRecieveItem( sceneId, selfId, 31001475, 1 )
--TryRecieveItem( sceneId, selfId, 31001476, 1 )
	BeginEvent(sceneId)
	AddText(sceneId,"#{SYZN_130820_2}")
	AddNumText(sceneId, x229031_g_scriptId, "#{SYZN_130820_3}", 6, 1) --更换孩子技能
	AddNumText(sceneId, x229031_g_scriptId, "#{SYZN_130820_8}", 6, 2) --提升孩子技能
	AddNumText(sceneId, x229031_g_scriptId, "#{SXPY_130826_1}", 6, 3) --综合素养提升
	AddNumText(sceneId, x229031_g_scriptId, "#{SYZN_130820_10}", 11, 4) 
	AddNumText(sceneId, x229031_g_scriptId, "#{SYZN_130820_11}", 11, 5) 
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x229031_OnEventRequest( sceneId, selfId, targetId, eventId )
  if GetNumText() == 1 then
	BeginEvent(sceneId)
	AddText(sceneId,"#{SYZN_130820_12}")
	AddNumText(sceneId, x229031_g_scriptId, "#{SYZN_130820_13}", 6, 1) --更换孩子技能
	AddNumText(sceneId, x229031_g_scriptId, "#{SYZN_130820_14}", 6, 2) --提升孩子技能
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)		
  end
  if GetNumText() == 2 then
	BeginEvent(sceneId)
	AddText(sceneId,"#{ZNGM_140314_01}")
	AddNumText(sceneId, x229031_g_scriptId, "#{ZNGM_140314_02}", 6, 1) --更换孩子技能
	AddNumText(sceneId, x229031_g_scriptId, "#{ZNGM_140314_03}", 6, 2) --提升孩子技能
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)		
  end  
end
--**********************************
--醒目提示
--**********************************
function x229031_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
