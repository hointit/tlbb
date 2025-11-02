--ÂåÑôNPC
--ÍõµÂ¹ó
--ÆÕÍ¨

--½Å±¾ºÅ
x000050_g_ScriptId			= 000050

--ÎäÆ÷µê
x000050_g_shoptableindex = 11

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000050_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )
	AddText( sceneId, "  Ðªn xem Nào, Ta N½i này Binh khí Ð«u là T¯t nh¤t Thành LÕc Dß½ng." )
--	AddNumText( sceneId, x000050_g_ScriptId, "¹ºÂò±øÆ÷", 7, 100 )
	AddNumText( sceneId, x000050_g_ScriptId, "Giám Ð¸nh Tß Ch¤t", 6, 101 )
	AddNumText( sceneId, x000050_g_ScriptId, "Tái Giám Ð¸nh Tß Ch¤t", 6, 102 )
	AddNumText( sceneId, x000050_g_ScriptId, "Giám ð¸nh tß ch¤t Gi¾i thi®u", 11, 105 )
	AddNumText( sceneId, x000050_g_ScriptId, "Tái Giám ð¸nh Tß ch¤t Gi¾i thi®u", 11, 106 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x000050_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 105 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{function_help_081}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	
	if GetNumText() == 106 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{function_help_097}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end

	local	key	= GetNumText()
	if key == 100 then
--		DispatchShopItem( sceneId, selfId, targetId, x000050_g_shoptableindex )
	elseif key == 101 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 1001 )
	elseif key == 102 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 112233 )
	end
end
