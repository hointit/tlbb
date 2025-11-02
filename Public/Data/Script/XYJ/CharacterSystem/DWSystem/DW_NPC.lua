--½Å±¾ºÅ
x391001_g_scriptId = 391001
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x391001_OnDefaultEvent( sceneId, selfId, targetId)
	BeginEvent(sceneId)  
		AddText(sceneId, "#{ZBDW_091105_1}")
        AddNumText(sceneId, x391001_g_scriptId,"Ðiêu Vån Hþp Thành", 6, 1)
		AddNumText(sceneId, x391001_g_scriptId,"Ðiêu Vån Thñc Kh¡c", 6, 2)
		AddNumText(sceneId, x391001_g_scriptId,"#GÐiêu Vån Dung Hþp", 6, 3)
		AddNumText(sceneId, x391001_g_scriptId,"Ðiêu Vån Cß¶ng Hóa", 6, 4)
		AddNumText(sceneId, x391001_g_scriptId,"Di Chuy¬n Ðiêu Vån", 6, 5)
		AddNumText(sceneId, x391001_g_scriptId,"Ðiêu Vån Tháo Bö ", 6, 6)
		AddNumText(sceneId, x391001_g_scriptId,"#GÐiêu Vån Hóa Giäi", 6, 7)
		AddNumText(sceneId, x391001_g_scriptId,"v« trang b¸ ðiêu vån", 11, 8)
		AddNumText(sceneId, x391001_g_scriptId,"v« song cñc ðiêu vån", 11, 9)
		EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x391001_OnEventRequest( sceneId, selfId, targetId, eventId )
	local key=GetNumText()
	if key==9999 then
		x391001_CloseMe(sceneId, selfId)
	elseif key==1 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000156)
	elseif key==2 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 2000156)
	elseif key==3 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20140820)
	elseif key==4 then --µñÎÆÇ¿»¯
		local nMaterialNum = 0
		local nCostMaterial = {20310168, 20310166, 20310167}
		for i = 1,getn(nCostMaterial) do
			nMaterialNum = nMaterialNum + LuaFnGetAvailableItemCount(sceneId, selfId, nCostMaterial[i])
		end
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
			UICommand_AddInt(sceneId,nMaterialNum)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20141204)--3000156 ´Ë´¦¸üÕý£¬Ö±½Ó¿ì½ÝÇ¿»¯
	elseif key==5 then --µñÎÆ×ªÒÆ
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,1)
			UICommand_AddInt(sceneId,targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20141216)--3770156
	elseif key==6 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 4000156)
	elseif key==7 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20140612)
	elseif key==8 then
		BeginEvent(sceneId)     
			AddText(sceneId, "#{ZBDW_091105_21}")
		AddText(sceneId, "    #Gnh¡c nh·: Nh¤p chuµt phäi trang b¸, nguyên li®u tiªn hành thao tác, chï có riêng cao c¤p trang b¸ m¾i có th¬ ðiêu vån.")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif key==9 then
		BeginEvent(sceneId)     
			AddText(sceneId, "#{SSXDW_140819_32}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
end
--**********************************
--¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x391001_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end


--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x391001_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
--¹Ø±Õ¶Ô»°¿ò
--**********************************
function x391001_CloseMe(sceneId, selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)
end