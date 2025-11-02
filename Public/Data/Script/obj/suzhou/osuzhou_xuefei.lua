--ËÕÖÝNPC		¸ß¼¶×°±¸ÐÞÀí
--Ñ¦·Æ
--½Å±¾ºÅ

x001056_g_ScriptId = 001056

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x001056_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{SQXL_20071011}")
		AddNumText(sceneId,x001056_g_ScriptId,"Ta Mu¯n SØa Trang B¸",6,1)
		AddNumText(sceneId, x001056_g_ScriptId,"Trang B¸ SØa Chæa Gi¾i Thi®u",11,12);
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x001056_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 1 then
		--PrintNum(sceneId )
		--PrintNum(targetId )

		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		UICommand_AddInt( sceneId, -1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 19810313 )
	end
	
	if GetNumText() == 12 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{function_help_043}#r")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
end
