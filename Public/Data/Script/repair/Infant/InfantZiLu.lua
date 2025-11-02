--子女系统相关功能调用，一个脚本处理多功能
x229030_g_scriptId = 229030

function x229030_OnDefaultEvent( sceneId, selfId,targetId )
	
    --LuaFnSetItemQual(sceneId,selfId,0,2)
	--LuaFnSetEquipEnhanceLevel( sceneId, selfId,0,12)
  -- TryRecieveItem(sceneId,selfId,10233011,1)
	BeginEvent(sceneId)
	AddText(sceneId,"#{YXPY_20131118_1}")
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_2}", 6, 1) --更换孩子技能
	AddNumText(sceneId, x229030_g_scriptId, "#{KPWFS_131112_8}", 6, 2) --提升孩子技能
	AddNumText(sceneId, x229030_g_scriptId, "#{KPWFS_131112_33}", 6, 3) --综合素养提升
	AddNumText(sceneId, x229030_g_scriptId, "#{KPWFS_131112_51}", 11, 4) 
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_3}", 11, 5) 
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_4}", 11, 6) 
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x229030_OnEventRequest( sceneId, selfId, targetId, eventId )
  if GetNumText() == 1 then--//选择英雄志向
         local nData = x229030_GetInfantData(sceneId,selfId) 
		 BeginUICommand(sceneId)
		 UICommand_AddInt(sceneId,targetId);
		 UICommand_AddInt(sceneId,tonumber(nData[1]));
		 UICommand_AddInt(sceneId,tonumber(nData[2]));
		 UICommand_AddInt(sceneId,tonumber(nData[3]));
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 20131111)    
  end
  if GetNumText() == 2 then--//典籍合成
		 BeginUICommand(sceneId)
		 UICommand_AddInt(sceneId,targetId);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 2013111801)    
  end
  if GetNumText() == 3 then--//典籍研习
		 BeginUICommand(sceneId)
		 UICommand_AddInt(sceneId,targetId);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 2013111802)    
  end
  
  
  if GetNumText() == 6 then
	BeginEvent(sceneId)
	AddText(sceneId,"#{YXPY_20131118_6}")
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_7}", 6, 1) --更换孩子技能
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_8}", 6, 2) --提升孩子技能
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_9}", 6, 3) --综合素养提升
	AddNumText(sceneId, x229030_g_scriptId, "#{YXPY_20131118_10}", 11, 4) 
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)	   
  end
end
--**********************************
--醒目提示
--**********************************
function x229030_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

function x229030_GetInfantData(sceneId,selfId)
         local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
		 local nstr = {}
		 if handle ~= nil then
		    for i = 1,6 do
			  local LineData = read(handle, "*l")
			  if LineData == nil then
			     break
			  end
			   if i == 1 then
			   local _,_,name,sex = strfind(LineData,"(.*)\t(.*)")
			   nstr[1] = sex
			   end
			   if i == 2 then
			   local _,_,level,Exp = strfind(LineData,"(.*)\t(.*)")
			   nstr[2] = level
			   end			   
			   if i == 6 then
			   local _,_,zhixiang,jieduan = strfind(LineData,"(.*)\t(.*)")
			   nstr[3] = zhixiang
			   end			   
			end
			closefile(handle)
		 end
   return nstr		 
end