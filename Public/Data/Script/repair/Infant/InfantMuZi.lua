--×ÓÅ®ÏµÍ³Ïà¹Ø¹¦ÄÜµ÷ÓÃ£¬Ò»¸ö½Å±¾´¦Àí¶à¹¦ÄÜ
x229028_g_scriptId = 229028

function x229028_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
	AddText(sceneId,"    Ð×ng nhìn vào c¤p tu±i cüa ta, ð¯i v¾i giáo døc ti¬u hài tØ ta có mµt bµ, các hÕ tÕi dßÞng còn trong quá trình, có v¤n ð« gì v« con cái có th¬ tìm ta.")
	AddNumText(sceneId, x229028_g_scriptId, "#{ZNJCS_130825_1}", 6, 1) --¸ü»»º¢×Ó¼¼ÄÜ
	AddNumText(sceneId, x229028_g_scriptId, "#{ZNJCS_130825_2}", 6, 2) --ÌáÉýº¢×Ó¼¼ÄÜ
	--AddNumText(sceneId, x229028_g_scriptId, "#{SXPY_130826_1}", 6, 3) --×ÛºÏËØÑøÌáÉý
	AddNumText(sceneId, x229028_g_scriptId, "#{ZNJCS_130825_3}", 11, 4) 
	AddNumText(sceneId, x229028_g_scriptId, "#{ZNJCS_130825_4}", 11, 5) 
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x229028_OnEventRequest( sceneId, selfId, targetId, eventId )
        if GetNumText() == 4 then
	       BeginEvent(sceneId)
	       AddText(sceneId,"#{ZNJCS_130825_5}")
	       EndEvent(sceneId)
	       DispatchEventList(sceneId,selfId,targetId)		
		end
        if GetNumText() == 5 then
	       BeginEvent(sceneId)
	       AddText(sceneId,"#{ZNJCS_130825_6}")
	       EndEvent(sceneId)
	       DispatchEventList(sceneId,selfId,targetId)		
		end
        if GetNumText() == 2 then
		 local ret,nData = x229028_GetInfantData(sceneId,selfId)
		 if ret == 1 then
		    x229028_NotifyTip( sceneId, selfId, "Chßa có ðßþc con cái ho£c chßa lînh ngµ con cái kÛ nång" )
		    return
		 end
		 BeginUICommand(sceneId)
		 UICommand_AddInt(sceneId,targetId);
		 UICommand_AddString(sceneId,nData);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 89062)	
		end
        if GetNumText() == 1 then
		 local ret,nData = x229028_GetInfantData(sceneId,selfId)
		 if ret == 1 then
		    x229028_NotifyTip( sceneId, selfId, "Chßa có ðßþc con cái ho£c chßa lînh ngµ con cái kÛ nång" )
		    return
		 end
		 BeginUICommand(sceneId)
		 UICommand_AddInt(sceneId,targetId);
		 UICommand_AddString(sceneId,nData);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 100089061)	
		end		
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x229028_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end


---//////µ±Ç°×ÓÅ®Êý¾Ý¶ÁÈ¡
function x229028_GetInfantData(sceneId,selfId)
         local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
		 local Table = {}
		 if handle == nil then
		     return 1,nil
		 else
		   for i = 1,6 do
		      local LineData = read(handle, "*l")
			  if LineData == nil then
			     break
			  end
			  if i == 1 then
			     local _,_,name,sex = strfind(LineData,"(.*)\t(.*)")
				 Table[6] = name				 
				 Table[7] = sex				 
			  end			  
			  if i == 5 then
			     local _,_,skill1,skill2,skill3,skill4 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)")
				 Table[1] = skill1
				 Table[2] = skill2
				 Table[3] = skill3
				 Table[4] = skill4
			  end
			  if i == 6 then
			     local _,_,_,jieduan = strfind(LineData,"(.*)\t(.*)")
				 Table[5] = jieduan
			  end			  
           end	
            closefile(handle)		   
		 end
	local nStr = ""	 
   for i = 1,7 do
     nStr = nStr ..Table[i] ..","
   end
   if Table[1] == "0" then
      return 1,nil
   end
   return 0,nStr
end