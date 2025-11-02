--ÂåÑôNPC
--ÑàÇà
--ÆÕÍ¨

--½Å±¾ºÅ
x002099_g_ScriptId = 002099

--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x002099_g_eventList={}
--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x002099_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{WH_090729_03}")
		for i, eventId in x002099_g_eventList do
			CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
		end	
		AddNumText(sceneId,x002099_g_ScriptId,"Tång C¤p Võ H°n Hþp Thành",6,1)  ---
		AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n M· Rµng Thuµc Tính",6,2)
		AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n H÷c Thuµc Tính M· Rµng",6,3)
		AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n Thång C¤p Thuµc Tính M· Rµng",6,4)
		AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n Lînh Ngµ KÛ Nång",6,5)
		AddNumText(sceneId,x002099_g_ScriptId,"T¦y LÕi Võ H°n KÛ Nång",6,6)
		AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n KÛ Nång Thång C¤p",6,7)
		AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n Thuyªt Minh",11,8)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x002099_OnDefaultEvent( sceneId, selfId,targetId )
	x002099_UpdateEventList( sceneId, selfId, targetId )
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x002099_OnEventRequest( sceneId, selfId, targetId, eventId )
	for i, findId in x002099_g_eventList do
		if eventId == findId then
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		end
	end
	if GetNumText() == 1 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt( sceneId,2)
		EndUICommand(sceneId )
		DispatchUICommand(sceneId,selfId, 20090721)
	elseif GetNumText() == 2 then 
	    BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt( sceneId,4)
		EndUICommand(sceneId )
		DispatchUICommand(sceneId,selfId, 20090721)
	elseif GetNumText() == 3 then 
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt( sceneId,1)
		EndUICommand(sceneId )
		DispatchUICommand(sceneId,selfId, 20090721)
	elseif GetNumText() == 4 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt( sceneId,1)
		EndUICommand(sceneId )
		DispatchUICommand(sceneId,selfId, 20090720 )
	elseif GetNumText() == 5 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
	        UICommand_AddInt(sceneId,1)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090722)
	elseif GetNumText() == 6 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
	        UICommand_AddInt(sceneId,2)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090722)
	elseif GetNumText() == 7 then
		BeginUICommand(sceneId)
		    UICommand_AddInt(sceneId,targetId)
        EndUICommand(sceneId)
        DispatchUICommand(sceneId,selfId,20090723)
	elseif GetNumText() == 8 then
		BeginEvent(sceneId)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n b¯i cänh gi¾i thi®u",11,9)
			AddNumText(sceneId,x002099_g_ScriptId,"Nhß thª nào ðÕt ðßþc Võ H°n ðÕt t¾i liên quan ðÕo cø",11,10)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n thång c¤p gi¾i thi®u",11,11)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n hþp thành c¤p gi¾i thi®u",11,12)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n m· rµng thuµc tính gi¾i thi®u",11,13)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n kÛ nång gi¾i thi®u",11,14)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n c¥m tinh gi¾i thi®u",11,15)
			AddNumText(sceneId,x002099_g_ScriptId,"Võ H°n  Th÷ M®nh",11,16)
			AddNumText(sceneId,x002099_g_ScriptId,"tr· v« trang ð¥u",8,17)
	    EndEvent(sceneId)
	    DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText() == 9 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090820_01}" )
		--AddNumText(sceneId,x002099_g_ScriptId,"·µ»ØÉÏÒ»Ò³",8,18)
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 10 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090729_59}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 11 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090729_45}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 12 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090729_46}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 13 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090729_47}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 14 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090729_48}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 15 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090729_49}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 16 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WH_090820_02}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 17 then
		x002099_UpdateEventList( sceneId, selfId,targetId )
	elseif GetNumText() == 18 then
		
	end
	
end

--**********************************
-- --¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x002099_NotifyFailBox( sceneId, selfId,  msg )
	BeginEvent(sceneId)
	AddText(sceneId,msg)
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)

end