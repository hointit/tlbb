--³ÇÊÐNPC
--·À¾ß

x805011_g_scriptId=805011
x805011_g_BuildingID5 = 4

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x805011_OnDefaultEvent( sceneId, selfId,targetId )

	local guildid 		= GetHumanGuildID(sceneId,selfId)
	local cityguildid = GetCityGuildID(sceneId, selfId, sceneId)
	local strText
	
	if(guildid ~= cityguildid) then
		BeginEvent(sceneId)
			strText = "    Nªu không phäi Bang Chúng, t¤t cä nhæng trang b¸ t¯t không bán ra ngoài."
			AddText(sceneId,strText)
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	BeginEvent(sceneId)
		strText = "    Ta là phòng cø cØa ti®m ðÕi chß·ng qu¥y, có gì chï giáo? có chuy®n liên quan ðªn phòng cø, tìm ta Châu Vô KÜ khÆng ð¸nh ðúng v§y."
		AddText(sceneId,strText);
		AddNumText(sceneId,x805011_g_scriptId,"CØa ti®m Th¥n bí",7,7)
		AddNumText(sceneId,x805011_g_scriptId,"œy thác chª tÕo",6,8)
		AddNumText(sceneId,x805011_g_scriptId,"Bang Hµi trang b¸",6,9)
		AddNumText(sceneId,x805011_g_scriptId,"Phòng cø phß¶ng gi¾i thi®u",11,6)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x805011_OnEventRequest( sceneId, selfId, targetId, eventId )
	
	if GetNumText() == 1 then
		CityBuildingChange(sceneId, selfId, x805011_g_BuildingID5, 0)
	elseif GetNumText() == 2 then
		CityBuildingChange(sceneId, selfId, x805011_g_BuildingID5, 1)
	elseif GetNumText() == 3 then
		CityBuildingChange(sceneId, selfId, x805011_g_BuildingID5, 2)
	elseif GetNumText() == 4 then
		CityBuildingChange(sceneId, selfId, x805011_g_BuildingID5, 3)
	elseif GetNumText() == 5 then
		CityBuildingChange(sceneId, selfId, x805011_g_BuildingID5, 4)
	elseif GetNumText() == 6 then
		BeginEvent(sceneId)
		AddText( sceneId, "#{City_Intro_FangJuFang}" )		
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 7 then
		BeginEvent(sceneId)
		AddText( sceneId, "ChÑc nång này s¡p m·" )		
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 8 then
		BeginEvent(sceneId)
		AddText( sceneId, "ChÑc nång này s¡p m·" )		
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 9 then
		BeginEvent(sceneId)
		AddText( sceneId, "ChÑc nång này s¡p m·" )		
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	
end
