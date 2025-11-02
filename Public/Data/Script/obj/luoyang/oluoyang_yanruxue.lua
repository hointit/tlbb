--½Å±¾ºÅ
x000088_g_scriptId = 000088

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x000088_g_eventList = { 801010 }

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000088_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  Hoa tñ phiêu linh thüy tñ chäy, thän nhiên tóc ðen tñ ngôn s¥u, xuân noãn thu sß½ng liên nhân tø, trång tròn bán huy«n nguy®t nhß câu. Nªu không ch² ngôn s¥u, sao không ð±i cái ki¬u tóc nào? ")
		
		AddNumText( sceneId, x000088_g_scriptId, "Chïnh sØa ki¬u tóc gi¾i thi®u", 11, 10 )
		
		AddNumText(sceneId,x000088_g_scriptId,"Chïnh sØa ki¬u tóc",6,1)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x000088_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 10 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{function_help_061}" )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
	end
	
	if GetNumText() == 1 then
		-- ÐÞ¸Ä·¢ÐÍ
		CallScriptFunction( 801010, "OnEnumerate",sceneId, selfId, targetId )
		return
	end

end
