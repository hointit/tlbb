--ËÕÖÝNPC 
--Âu Dã TØ
--ÆÕÍ¨

--½Å±¾ºÅ
x001066_g_ScriptId = 001066
x001066_g_ShenBingScriptId = 500503			-- ÑªÓûÉñ±øÈÎÎñ½Å±¾
x001066_g_ChongZhuScriptId = 500504			-- Rèn Th¥n KhíºÍÐÞÀí½Å±¾
x001066_g_LeveUpScriptId = 500506			-- ÉñÆ÷Éý¼¶½Å±¾
x001066_g_Name			= "Âu Dã TØ"

x001066_g_eventList={}
--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x001066_UpdateEventList( sceneId, selfId,targetId )
end

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x001066_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent( sceneId )
		AddText(sceneId,"#{OBJ_suzhou_0020}")
		
		for i, eventId in x001066_g_eventList do
			CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
		end
		
		if LuaFnGetName( sceneId, targetId ) == x001066_g_Name then
			AddNumText(sceneId,x001066_g_ScriptId,"Huyªt Døc Th¥n Binh",3,105)
		end
		AddNumText(sceneId,x001066_g_ScriptId,"Trang B¸ Giám Ð¸nh Tß Ch¤t",6,4)
		AddNumText(sceneId,x001066_g_ScriptId,"Trang B¸ Cß¶ng Hóa",6,5)

		AddNumText(sceneId,x001066_g_ScriptId,"Tång S¯ L¥n SØa",6,8)
		AddNumText(sceneId,x001066_g_ScriptId,"Trang B¸ Kh¡c Danh",6,9)
		AddNumText(sceneId,x001066_g_ScriptId,"Tái Giám Ð¸nh Tß Ch¤t Trang B¸",6,19)
		if LuaFnGetName( sceneId, targetId ) == x001066_g_Name then
			AddNumText(sceneId,x001066_g_ScriptId,"Rèn Th¥n Khí",11,106)
		end
		
		AddNumText( sceneId, x001066_g_ScriptId, "Trang b¸ Tång Cß¶ng Gi¾i thi®u", 11, 10 )
		
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x001066_OnEventRequest( sceneId, selfId, targetId, eventId )
    --if GetNumText() == 999 then
		--TryRecieveItem( sceneId, selfId, 38000555, 1 )	
		--TryRecieveItem( sceneId, selfId, 38001106, 1 )	
		--TryRecieveItem( sceneId, selfId, 38001111, 1 )
	--end
--------------------------- Gi¾i thi®u-------------------------------------------------
		if GetNumText() == 10 then
			BeginEvent(sceneId)	
				AddText(sceneId,"#{function_help_055}#r")
				
				AddNumText(sceneId, x001066_g_ScriptId,"Trang B¸ Kh¡c Danh Gi¾i thi®u",11,11);
				AddNumText(sceneId, x001066_g_ScriptId,"Trang B¸ Cß¶ng Hóa Gi¾i thi®u",11,12);
				AddNumText(sceneId, x001066_g_ScriptId,"Trang B¸ Giám Ð¸nh Tß Ch¤t Gi¾i thi®u",11,13);
				--AddNumText(sceneId, x001066_g_ScriptId,"¸Ä±ä×°±¸ÍâÐÎ Gi¾i thi®u",11,14);				
				AddNumText(sceneId, x001066_g_ScriptId,"Tái Giám Ð¸nh Tß Ch¤t Trang B¸ Gi¾i thi®u",11,29);

			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
	
		if GetNumText() == 11 then
			BeginEvent(sceneId)						
				AddText(sceneId,"#{function_help_044}#r")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		if GetNumText() == 12 then
			BeginEvent(sceneId)						
					AddText(sceneId,"#{ZBQHJ_130508_5}#r")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		if GetNumText() == 13 then
			BeginEvent(sceneId)						
					AddText(sceneId,"#{function_help_046}#r")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		if GetNumText() == 14 then
			BeginEvent(sceneId)						
					AddText(sceneId,"#{function_help_047}#r")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		if GetNumText() == 15 then
			BeginEvent(sceneId)						
					AddText(sceneId,"#{ZBQH_130521_04}#r")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		if GetNumText() == 29 then
			BeginEvent(sceneId)						
					AddText(sceneId,"#{function_help_097}")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		
		--------------------------------------------------------------------------
		
		-- Trang B¸ Giám Ð¸nh Tß Ch¤t
		if GetNumText() == 4 then
			BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 1001 )
			return
		end

		-- Trang B¸ Cß¶ng Hóa
		if	GetNumText()==5	then
			BeginEvent(sceneId)	
				AddText(sceneId,"#{ZBQHJ_130508_1}#r")
				AddNumText(sceneId,x001066_g_ScriptId,"#cfff263SØ døng #GCß¶ng hóa ÐÕo cø #cfff263Cß¶ng hóa Trang b¸",6,100)
				AddNumText(sceneId,x001066_g_ScriptId,"#cfff263SØ døng #GCß¶ng hóa Quy¬n trøc #cfff263Cß¶ng hóa Trang b¸",6,101)
				AddNumText(sceneId,x001066_g_ScriptId,"Di Chuy¬n Cß¶ng Hóa",6,102)
                AddNumText(sceneId, x001066_g_ScriptId,"Trang B¸ Cß¶ng Hóa Gi¾i thi®u",11,12);
				AddNumText(sceneId, x001066_g_ScriptId,"Cß¶ng hóa Di chuy¬n Gi¾i thi®u",11,15);
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		if GetNumText()== 100 then
			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 1002)
			return
		end
		if GetNumText()== 101 then
			BeginUICommand( sceneId )
			    UICommand_AddInt( sceneId, targetId )
		        EndUICommand( sceneId )
		    DispatchUICommand( sceneId,selfId,20130510)
			return
		end
		if GetNumText()== 102 then
			BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId);
		    EndUICommand(sceneId )
		    DispatchUICommand(sceneId,selfId, 20130521  )
            return
		end

		if	GetNumText()==7	then

			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 1010)
			return

		end

		-- Tång S¯ L¥n SØa
		if	GetNumText()==8	then

			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 1004)
			return

		end

		-- Trang B¸ Kh¡c Danh
		if	GetNumText()==9	then

			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 1005)
			return

		end
		
		-- ×°±¸³ýÃú
--		if	GetNumText()==22	then
--
--			BeginUICommand(sceneId)
--			UICommand_AddInt(sceneId,targetId)
--			EndUICommand(sceneId)
--			DispatchUICommand(sceneId,selfId, 1006)
--			return
--
--		end
		
		-- Tái Giám Ð¸nh Tß Ch¤t Trang B¸
		if	GetNumText()==19	then

			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 112233)
			return

		end
		
		-- ÑªÔ¡Éñ±ø
		if GetNumText() == 105 then
			BeginEvent(sceneId)						
				AddText(sceneId,"#{XYSB_20070928_001}")				
				CallScriptFunction( x001066_g_ShenBingScriptId, "OnEnumerate",sceneId, selfId, targetId )
				CallScriptFunction( x001066_g_ChongZhuScriptId, "OnEnumerate",sceneId, selfId, targetId )
				CallScriptFunction( x001066_g_LeveUpScriptId, "OnEnumerate",sceneId, selfId, targetId )
				
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		
		if GetNumText() == 106 then
			BeginEvent(sceneId)						
				AddText( sceneId, "#{XYSB_20070928_011}" )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end	
		
		if eventId == x001066_g_ShenBingScriptId then
			CallScriptFunction( eventId, "OnDefaultEvent", sceneId, selfId, targetId )
			return
		end	
		
		if eventId == x001066_g_LeveUpScriptId then
			CallScriptFunction( eventId, "OnDefaultEvent", sceneId, selfId, targetId )
			return
		end	
		
		if eventId == x001066_g_ChongZhuScriptId then
			CallScriptFunction( eventId, "OnDefaultEvent", sceneId, selfId, targetId )
			return
		end	
		
		for i, findId in x001066_g_eventList do
			if eventId == findId then
				CallScriptFunction( eventId, "OnDefaultEvent", sceneId, selfId, targetId )
				return
			end
		end
		
end

--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x001066_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )

	if missionScriptId == x001066_g_ShenBingScriptId then
		CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId, targetId )
	end
	
--	local i				= 1
--	local findId	= 0
--	for i, findId in x001066_g_eventList do
--		if missionScriptId == findId then
--			local ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId, targetId )
--			if ret > 0 then
--				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId, targetId )
--			end
--			return
--		end
--	end

end

--**********************************
--¾Ü¾ø´ËNPCµÄÈÎÎñ
--**********************************
function x001066_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	
	--¾Ü¾øÖ®ºó£¬Òª·µ»ØNPCµÄÊÂ¼þÁÐ±í
	
	if missionScriptId == x001066_g_ShenBingScriptId then
		x001066_UpdateEventList( sceneId, selfId, targetId )
		return
	end	

end

--**********************************
--¼ÌÐø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x001066_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	
	if missionScriptId == x001066_g_ShenBingScriptId then
		CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
		return
	end	

end

--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x001066_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	
	if missionScriptId == x001066_g_ShenBingScriptId then
		CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
		return
	end	

end

--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x001066_OnDie( sceneId, selfId, killerId )
end

--**********************************
--Ìá½»ÎïÆ·
--**********************************
function x001066_OnMissionCheck( sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
	
	if scriptId == x001066_g_ShenBingScriptId or scriptId == x001066_g_ChongZhuScriptId then
		CallScriptFunction( scriptId, "OnMissionCheck", sceneId, selfId, npcid, scriptId, index1, index2, index3, indexpet )
		return
	end
	
end
