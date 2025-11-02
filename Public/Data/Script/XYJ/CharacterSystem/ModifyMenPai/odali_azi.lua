--ÃÅÅÉ×ª»»-°¢×Ï
--build 2019-8-10 18:08:42 åÐÒ£×Ó
--½Å±¾ºÅ
x900029_g_ScriptId = 900029
x900029_g_ModifyMenpaibookID = 38002562 --×ª»»±¦µä
--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x900029_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "#{MPZH_180719_01}" )
		AddNumText( sceneId, x900029_g_ScriptId, "#{MPZH_180719_02}", 6, 0 )
		--·´»Ú
		local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
		local nLastTime = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_TIME);
		if nCurrentTime < nLastTime then
			local nMenPaiID = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_OLDID);
			if nMenPaiID ~= GetMenPai(sceneId,selfId) and nMenPaiID ~= 9 then
				AddNumText( sceneId, x900029_g_ScriptId, "#{MPZH_180719_03}", 6, 3 )
			end
		end
		--
		--MPZH_180719_03
		AddNumText( sceneId, x900029_g_ScriptId, "#{YDS_180907_01}", 6, 1 )
		AddNumText( sceneId, x900029_g_ScriptId, "#{MPZH_180719_04}", 11, 2 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x900029_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Operation = GetNumText()
	if 999 == Operation then
--		BeginUICommand( sceneId )
--			UICommand_AddInt( sceneId, 44)
--			UICommand_AddInt( sceneId, targetId)
--			UICommand_AddInt( sceneId, GetMenPai(sceneId,selfId))
--			
--			UICommand_AddString( sceneId, "1")
--		EndUICommand( sceneId )
--		DispatchUICommand(sceneId,selfId, 2115)
--		SetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_OLDID,9);
--		SetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_TIME,0);
--		AddGlobalCountNews( sceneId,"#{MPZH_180719_95} ")
--		TryRecieveItem(sceneId,selfId,38002572,1)
	end
	if Operation == 0 then
		
		if GetMenPai == 9 then --[BUG 11] by XUEWU 2021-1-4 22:26:30
		    x900029_NotifyTip( sceneId, selfId, "Chßa gia nh§p môn phái, không th¬ tiªn hành chuy¬n ð±i" )
		    return
		end
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 22)
			UICommand_AddInt( sceneId, GetMenPai(sceneId,selfId))
			UICommand_AddInt( sceneId, targetId)
		EndUICommand( sceneId )
		DispatchUICommand(sceneId,selfId, 2115)
	end
	--ÁìÈ¡±¦µä
	if Operation == 1 then
		local nNum = LuaFnGetAvailableItemCount(sceneId, selfId,x900029_g_ModifyMenpaibookID)
		if nNum >= 1 then
			x900029_NotifyTip( sceneId, selfId, "#{YDS_180907_02}" )
			return
		end
		if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x900029_NotifyTip( sceneId, selfId, "#{YDS_180907_03}" )
			return
		end
		TryRecieveItem(sceneId,selfId,x900029_g_ModifyMenpaibookID,1)

		x900029_NotifyTip( sceneId, selfId, "#{YDS_180907_04}" )
	end
	if Operation == 2 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{MPZH_180719_104}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Operation == 3 then
		CallScriptFunction(900030,"OnRegretCheck",sceneId,selfId,targetId)
		return
	end
end
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x900029_OnDefaultEvent( sceneId, selfId,targetId )
	x900029_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x900029_OnDie( sceneId, selfId, killerId )
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x900029_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end