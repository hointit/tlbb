--ÂåÑôNPC
--·¶´¿ÈÊ
--½¨Á¢°ï»á
--½Å±¾ºÅ
x000030_g_scriptId = 000030

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x000030_g_eventList={600000}

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000030_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  Mu¯n tÕo Bang Hµi hãy tìm ta nào!")
	
	AddNumText( sceneId, x000030_g_scriptId, "Bang Hµi cùng v¾i lãnh ð¸a gi¾i thi®u", 11, 10 )
	
		AddNumText(sceneId,x000030_g_scriptId,"Ki¬m tra danh sách Bang Hµi",6,2)	
		if IsShutout( sceneId, selfId, ONOFF_T_GUILD ) == 0 then
			AddNumText(sceneId,x000030_g_scriptId,"TÕo Bang Hµi",6,1)
		end
		AddNumText(sceneId,x000030_g_scriptId,"Quän lý Bang Hµi hµi viên thông tin",6,3)
		AddNumText(sceneId,x000030_g_scriptId,"Ki¬m tra b±n Bang thông tin chi tiªt",6,4)
		if(GetHumanGuildID(sceneId, selfId) ~= -1) then
			if IsShutout( sceneId, selfId, ONOFF_T_CITY ) == 0 then
				AddNumText(sceneId,x000030_g_scriptId,"Xin tÕo Thành th¸",6,5)
			end
			if(CityGetSelfCityID(sceneId, selfId) ~= -1) then
				AddNumText(sceneId,x000030_g_scriptId,"Vào thành th¸ b±n Bang",9,6)
			end
		end
		AddNumText(sceneId,x000030_g_scriptId,"V« ðµ ph°n vinh bang phái",11,11)
		AddNumText(sceneId,x000030_g_scriptId,"Ð°ng minh gi¾i thi®u",11,12)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x000030_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 10 then
			BeginEvent(sceneId)	
					
				AddText( sceneId, "#{function_help_069}" )
								
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
	end
	if GetNumText() == 11 then
			BeginEvent(sceneId)	
					
				AddText( sceneId, "#{Guild_Boom_Help}" )
								
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
	end
	if GetNumText() == 12 then
			BeginEvent(sceneId)	
					
				AddText( sceneId, "#{TM_20080331_07}".."#{TM_20080320_02}" )
								
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
	end
	local sel = GetNumText();
	for i, eventId in x000030_g_eventList do
		CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId, sel)
	end
end
