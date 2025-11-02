--ÂåÑôNPC
--ËÕ»À»À
--ÆÕÍ¨
x000157_g_shoptableindex=155
x000110_g_scriptId = 000157
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000157_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent( sceneId )
		AddText( sceneId, "#{GXHDZ_141121_100}" )
		AddNumText( sceneId, x000110_g_scriptId, "V« D¸ Dung Các", 11, 0 )
		AddNumText( sceneId, x000110_g_scriptId, "M· D¸ Dung Các", 6, 1 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x000157_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 0 then
		BeginEvent(sceneId)						
			AddText(sceneId,"#{GXHDZ_141121_103}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end	
	if GetNumText() == 1 then
		CallScriptFunction(900028, "OpenShopDresser",sceneId,selfId,targetId)
	end
end