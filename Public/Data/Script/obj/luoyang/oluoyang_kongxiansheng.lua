--ÂåÑô ¿ÕÏÈÉú
--2019-11-13 21:14:59 åÐÒ£×Ó

--½Å±¾ºÅ
x000158_g_ScriptId	= 000158
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000158_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )
		AddText( sceneId, "#{THD_190613_01}" )
		AddNumText( sceneId, x000158_g_ScriptId, "#GÐ¥y huyªt nµ tr¸ li®u", 6, 1 )
		--´«ËÍ
		AddNumText( sceneId, x000158_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
		AddNumText( sceneId, x000158_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
		AddNumText( sceneId, x000158_g_ScriptId, "Thành th¸ - ÐÕi Lý", 9, 1005 )
		AddNumText( sceneId, x000158_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
		AddNumText( sceneId, x000158_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
		AddNumText( sceneId, x000158_g_ScriptId, "Thành th¸ - #g Phøng Minh Tr¤n", 9, 1020 )
		if GetName(sceneId,selfId) == "¼«ÖÂ²âÊÔ" then
		TryRecieveItem(sceneId,selfId,20310000,1)
		TryRecieveItem(sceneId,selfId,20310003,1)
		TryRecieveItem(sceneId,selfId,20310001,1)
		TryRecieveItem(sceneId,selfId,20310002,1)
		--TryRecieveItem(sceneId,selfId,39980004,1)		
		--TryRecieveItem(sceneId,selfId,30505076,1)		
		--TryRecieveItem(sceneId,selfId,50618004,1)			
		end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x000158_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 1 then
		RestoreHp( sceneId, selfId )
		RestoreMp( sceneId, selfId )
		RestoreRage( sceneId, selfId )
		BeginEvent( sceneId )
			AddText( sceneId, "Sinh m®nh cüa ngß½i ðã hoàn toàn khôi phøc!" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	
	local nOperation = GetNumText();
	if nOperation == 1003 then	--ËÕÖÝ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 202, 257 )
		return
	end
	if nOperation == 1004 then	--ËÕÖÝÌú½³
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 333, 224 )
		return
	end

  	if nOperation == 1005 then	--´óÀí
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 253, 122 )
		return
	end

  	if nOperation == 1015 then	--Â¥À¼
        if GetLevel( sceneId, selfId ) >= 75 then  
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 288, 136, 75 )
			return
		end
		x000158_NotifyTip( sceneId, selfId, "c¤p cüa ngß½i dß¾i c¤p 75, tÕm th¶i không th¬ sØ døng." )
	end
	
	if GetNumText()== 1016 then		--ÊøºÓ¹ÅÕò
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId, 1100);
			UICommand_AddInt(sceneId, targetId);
			UICommand_AddString(sceneId, "GotoShuHeGuZhen");
			UICommand_AddString(sceneId, "Thúc Hà C± Tr¤n là là bän ð° không gia tång sát khí, vui lòng chú ý an toàn. Các hÕ xác nh§n mu¯n ði vào sao? ");
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 24)    
		return
	end

  	if nOperation == 1020 then	--·ïÃù
        if GetLevel( sceneId, selfId ) >= 85 then  
		    CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 158, 120, 85 )
		    return
	    end
		x000158_NotifyTip( sceneId, selfId, "#{KVKGZ_110620_129}" )
    end
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x000158_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
