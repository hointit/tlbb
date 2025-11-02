-- 000131
-- 
--½Å±¾ºÅ
x000131_g_scriptId = 000131

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x000131_g_eventList = { 805029, 805030 }

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000131_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  Tøc ngæ nói, tß½ng do tâm sinh, khách quan ð¯i v¾i bän thân cüa dung mÕo có không v×a lòng nào, mu¯n hay không ta thoáng làm thay ð±i? ")
		AddNumText( sceneId, x000131_g_scriptId, "Tu sØa dung mÕo gi¾i thi®u", 11, 10 )
		AddNumText(sceneId,x000131_g_scriptId,"Tu sØa dung mÕo",6,1)
		AddNumText( sceneId, x000131_g_scriptId, "Chïnh sØa hình ðÕi di®n gi¾i thi®u", 11, 14 )
		AddNumText(sceneId,x000131_g_scriptId,"Chïnh sØa hình ðÕi di®n",6,4)
		AddNumText( sceneId, x000131_g_scriptId, "Chïnh sØa khung hình ðÕi di®n gi¾i thi®u", 11, 16 )
		AddNumText(sceneId,x000131_g_scriptId,"Chïnh sØa khung hình ðÕi di®n",6,6)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x000131_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 10 then
		BeginEvent(sceneId)	
			AddText( sceneId, "#{function_help_088}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if GetNumText() == 14 then
		BeginEvent(sceneId)	
			AddText( sceneId, "#{INTERHEAD_XML_008}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if GetNumText() == 16 then
		BeginEvent(sceneId)	
			AddText( sceneId, "#{TXKS_170208_03}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	if GetNumText() == 1 then
		-- ÐÞ¸ÄÁ³ÐÍ
		CallScriptFunction( 805029, "OnEnumerate",sceneId, selfId ,targetId)
		return
	end
	if GetNumText() == 4 then
		-- ÐÞ¸ÄÍ·Ïñ
		CallScriptFunction( 805030, "OnEnumerate",sceneId, selfId, targetId )
		return
	end
	if GetNumText() == 6 then
		CallScriptFunction( 892425, "OpenSelectHeadFrame",sceneId, selfId, targetId )
	    return
	end
	
end
