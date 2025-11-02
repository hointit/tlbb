--子女系统相关功能调用，一个脚本处理多功能
x229029_g_scriptId = 229029

function x229029_OnDefaultEvent( sceneId, selfId,targetId )
		 if GetMissionDataEx(sceneId,selfId,MD_InfantData) ~= 1 then---是否初始化过子女数据，避免多次打开txt
            CallScriptFunction(229027, "InfantInitialization", sceneId,selfId)
			SetMissionDataEx(sceneId,selfId,MD_InfantData,1) 
		 end 
	BeginEvent(sceneId)
	AddText(sceneId,"#{SYZN_130820_20}")
	AddNumText(sceneId, x229029_g_scriptId, "#{SYZN_130820_21}", 6, 1) --领养子女
	AddNumText(sceneId, x229029_g_scriptId, "#{SYZN_130820_26}", 6, 2) --购买爱心玩具
	AddNumText(sceneId, x229029_g_scriptId, "#{SYZN_130820_640}", 11, 3) --综合素养提升
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x229029_OnEventRequest( sceneId, selfId, targetId, eventId )
        if GetNumText() == 1 then
	        BeginEvent(sceneId)
	        AddText(sceneId,"#{SYZN_130820_27}")
	        AddNumText(sceneId, x229029_g_scriptId, "#{ZYMYH_130828_24}", 6, 10) --领养子女
	        AddNumText(sceneId, x229029_g_scriptId, "#{SYZN_130820_66}", 6, 13) --提升孩子技能
	        EndEvent(sceneId)
	        DispatchEventList(sceneId,selfId,targetId)		
		   return
		end 
        if GetNumText() == 3 then
	        BeginEvent(sceneId)
	        AddText(sceneId,"#{SYZN_130820_29}")
	        EndEvent(sceneId)
	        DispatchEventList(sceneId,selfId,targetId)			
        end		
        if GetNumText() == 2 then
	        BeginEvent(sceneId)
	        AddText(sceneId,"#{SYZN_130820_28}")
	        AddNumText(sceneId, x229029_g_scriptId, "#{GMMF_160530_19}", 6, 12) --领养子女
	        AddNumText(sceneId, x229029_g_scriptId, "#{SYZN_130820_66}", 6, 13) --提升孩子技能
	        EndEvent(sceneId)
	        DispatchEventList(sceneId,selfId,targetId)		
		   return
		end   
		if GetNumText() == 12 then
		   local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
		   if nMoneySelf < 300000 then
		      x229029_NotifyTip( sceneId, selfId, "Thi猽 ti玭 v鄋g." )
		   	  return
	       end
		   LuaFnCostMoneyWithPriority( sceneId, selfId,300000)
		   TryRecieveItem(sceneId,selfId,38000652,1)
		   x229029_NotifyTip( sceneId, selfId, "#{SYZN_130820_373}" )
		end
		if GetNumText() == 13 then
		   DispatchUICommand(sceneId,selfId, 1000)
		end
		if GetNumText() == 10 then--单身领养，不分性别
		   if GetMissionDataEx(sceneId,selfId,MD_InfantLingQu) ~= 0 then
		      x229029_NotifyTip( sceneId, selfId, "#{SYZN_130820_348}" )
		      --return
		   end
		   local NeedItem = LuaFnGetAvailableItemCount(sceneId,selfId,38000652)
		   if NeedItem < 1 then
		      x229029_NotifyTip( sceneId, selfId, "#{SYZN_130820_388}" )
		      return
		   end
		   LuaFnDelAvailableItem(sceneId,selfId,38000652,1)
		   local iSrandom = random(1,2)
		   CallScriptFunction(229027, "SetInfantData", sceneId,selfId,2,iSrandom)
		   local str = {"#{SYZN_130820_359}","#{SYZN_130820_360}"}
		   SetMissionDataEx(sceneId,selfId,MD_InfantLingQu,1)
		   x229029_NotifyTip( sceneId, selfId, str[iSrandom] )
		end
end
--**********************************
--醒目提示
--**********************************
function x229029_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
