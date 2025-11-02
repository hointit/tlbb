--ËÕÖÝNPC
--Å·Ò±ÓÚ
--ÉñÆ÷Á¶»ê
--ÆÕÍ¨
x001085_g_ScriptId = 001085
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x001085_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{SQSJ_0708_08}")
		AddNumText(sceneId,x001085_g_ScriptId,"Th¥n Khí Luy®n H°n",6,1)
		AddNumText(sceneId, x001085_g_ScriptId,"v« th¥n khí luy®n h°n",11,22);
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x001085_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 1 then
		BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,targetId);
		UICommand_AddInt(sceneId,0);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 19831114 )
	end
	if GetNumText() == 22 then
		BeginEvent(sceneId)
		   AddText(sceneId,"#{SQSJ_0708_01}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end