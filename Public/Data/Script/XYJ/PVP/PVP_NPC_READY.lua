--ÊÔ½£ÌìÏÂÐÝÏ¢ÊÒ NPC
--åÐÒ£×ÓÔ­´´
--QQ857904341
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
x980008_g_ScriptId = 980008;
function x980008_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		local nCheck = CallScriptFunction(980000,"CheckIsActivityTime",sceneId,selfId)
		if nCheck ~= 1 then --½áÊøÇé¿ö
			AddText(sceneId,"#{BWDH_180804_68}")
			AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_69}", 6, 1 )	--Ö÷½Ç»Ö¸´   
			AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_70}", 6, 2 )	--ÕäÊÞ»Ö¸´
			AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_71}", 6, 4 )	--Àë¿ªÐÝÏ¢ÊÒ
			return
		end
		if sceneId == 441 then 	--Ó¥Ñï¼¶
			AddText(sceneId,"    #WBÕn Hi®n tÕi Ðang ðÑng · Thí kiªm Thiên hÕ #G¿ng dß½ng c¤p Phòng nghï #W, H® th¯ng S¨ tÕi #G%s:#G%s #WÐµi ngû #GTñ ðµng Ghép ðµi v¾i #WÐµ ngû khác Tiªn hành Ð¯i chiªn. BÕn Có th¬ Lúc này #Nhân v§t #W,#GTrân thú #WTiªn hành #GMi­n phí h°i phøc.")
		end
		if sceneId == 442 then 	--»¢Ð¥¼¶
			AddText(sceneId,"    #WBÕn Hi®n tÕi Ðang ðÑng · Thí kiªm Thiên hÕ #GH± khiªu c¤p Phòng nghï #W, H® th¯ng S¨ tÕi #G%s:#G%s #WÐµi ngû #GTñ ðµng Ghép ðµi v¾i #WÐµ ngû khác Tiªn hành Ð¯i chiªn. BÕn Có th¬ Lúc này #GNhân v§t #W,#GTrân thú #WTiªn hành #GMi­n phí h°i phøc.")
		end
		if sceneId == 443 then 	--ÁúÌÚ¼¶
			AddText(sceneId,"    #WBÕn Hi®n tÕi Ðang ðÑng · Thí kiªm Thiên hÕ #GC¤p Long Ð¢ng Phòng nghï #W, H® th¯ng S¨ tÕi #G%s:#G%s #WÐµi ngû #GTñ ðµng Ghép ðµi v¾i #WÐµ ngû khác Tiªn hành Ð¯i chiªn. BÕn Có th¬ Lúc này #GNhân v§t #W,#GTrân thú #WTiªn hành #GMi­n phí h°i phøc.")
		end
		AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_69}", 6, 1 )	--Ö÷½Ç»Ö¸´   
		AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_70}", 6, 2 )	--ÕäÊÞ»Ö¸´
		AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_71}", 6, 3 )	--Àë¿ªÐÝÏ¢ÊÒ
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x980008_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Num = GetNumText()
	if Num == 1 then
		RestoreHp( sceneId, selfId )
		RestoreMp( sceneId, selfId )
		RestoreRage( sceneId, selfId )
		x980008_NotifyTips_W( sceneId, selfId,targetId, "    Máu cüa ngß½i, khí, nµ Ðã Hoàn toàn Khôi phøc." )
	end
	if Num == 2 then
		CallScriptFunction(335000, "IncPetHP", sceneId,selfId,99999999)
		x980008_NotifyTips_W( sceneId, selfId,targetId, "    Trân thú huyªt, khí Ðã Hoàn toàn Khôi phøc." )
	end
	if Num == 3 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_72}")
			AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_73}", 6, 100 ) 
    	EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 4 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_72}")
			AddNumText( sceneId, x980008_g_ScriptId, "#{BWDH_180804_73}", 6, 101 ) 
    	EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 101 then
		local nGlobalScene = 0
		local nGlobalScene_X,nGlobalScene_Z = 0,0
		if sceneId == 441 then
			nGlobalScene = 2
			nGlobalScene_X = 185
			nGlobalScene_Z = 102
		elseif sceneId == 442 then
			nGlobalScene = 1
			nGlobalScene_X = 289
			nGlobalScene_Z = 229
		elseif sceneId == 443 then
			nGlobalScene = 0
			nGlobalScene_X = 297
			nGlobalScene_Z = 226
		end
		NewWorld( sceneId, selfId, nGlobalScene, nGlobalScene_X,nGlobalScene_Z )
		return
	end
	if Num == 100 then
		--¶Ó³¤´ø¶ÓÔ±×ß
		local nGlobalScene = 0
		local nGlobalScene_X,nGlobalScene_Z = 0,0
		if sceneId == 441 then
			nGlobalScene = 2
			nGlobalScene_X = 185
			nGlobalScene_Z = 102
		elseif sceneId == 442 then
			nGlobalScene = 1
			nGlobalScene_X = 289
			nGlobalScene_Z = 229
		elseif sceneId == 443 then
			nGlobalScene = 0
			nGlobalScene_X = 297
			nGlobalScene_Z = 226
		end
		if GetTeamLeader(sceneId,selfId) ~= selfId then
			--²»ÊÇ¶Ó³¤,¾ÍÒª±»Àë¿ª¶ÓÎé
			LeaveTeam(sceneId,selfId)
			NewWorld( sceneId, selfId, nGlobalScene, nGlobalScene_X,nGlobalScene_Z )
			return
		else
			local nTeamSize = GetTeamSize(sceneId,selfId);
			for i = 0,nTeamSize - 1 do
				local nTeamObjID = GetNearTeamMember( sceneId, selfId, i );
				if LuaFnIsObjValid( sceneId, nTeamObjID ) == 1 and LuaFnIsCanDoScriptLogic( sceneId, nTeamObjID ) == 1 then
					NewWorld(sceneId,nTeamObjID,nGlobalScene,nGlobalScene_X,nGlobalScene_Z);
				end
			end
		end
	end
end
--**********************************
--´°¿ÚÌáÊ¾
--**********************************
function x980008_NotifyTips_W( sceneId, selfId,targetId, Msg )
	BeginEvent( sceneId )
		AddText(sceneId,Msg)
		EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x980008_NotifyTips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
