--By.·Ù¾¡Ç¦»ª
--½ö¹©ÓéÀÖ½»Á÷
--½Å±¾ÄÚÈÝ:Ñ°ÕÒÅ®æ´Ê¯
x196048_g_ScriptId = 196048
x196048_g_MissionId = 1645
x196048_g_MissionItemId = 40004674;
x196048_g_MissionNvwa = 30505827;
--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x196048_OnEnumerate( sceneId, selfId, targetId )
	AddNumText(sceneId, x196048_g_ScriptId, "#{HDYD_120822_171}", 6, 1);				--×·Ñ°Å®æ´Ê¯
end

--LuaFnCheckNuWaStoneMission(sceneId,selfId,nType)
--nType = 0 Å®æ´Ê¯ 1 Å®æ´ÉñÊ¯
--ret 1 ¿É½Ó 0 ²»¿É½Ó


--**********************************
--ÈÎÎñÈë¿Úº¯Êý
--**********************************
function x196048_OnDefaultEvent( sceneId, selfId, targetId )
	local FjqhId = GetNumText();
	if FjqhId == 1 then
		--Î´´ïÁùÐÇÆõºÏ¾Å¼¶ÌáÊ¾  ÕâÀï     HDYD_120822_115
		-- if LuaFnCheckNuWaStoneMission(sceneId,selfId,0) == 1 then
			if IsHaveMission(sceneId, selfId, x196048_g_MissionId) == 1 then
				local misIndex = GetMissionIndexByID(sceneId, selfId, x196048_g_MissionId);
				if GetMissionParam(sceneId, selfId, misIndex, 0) == 0 then
					x196048_Box(sceneId, selfId, targetId, "#{HDYD_120822_123}");
					return 
				else
					BeginEvent(sceneId)
					AddText(sceneId,"#{HDYD_120822_125}")
					AddItemDemand( sceneId, x196048_g_MissionNvwa, 1 )
					EndEvent()
					DispatchMissionContinueInfo(sceneId,selfId,targetId,x196048_g_ScriptId,x196048_g_MissionId)
					return
				end
			else
				BeginEvent(sceneId)
				AddText(sceneId,"#{HDYD_120822_105}")
				AddItemDemand( sceneId, x196048_g_MissionItemId, 1 )
				EndEvent()
				DispatchMissionInfo(sceneId,selfId,targetId,x196048_g_ScriptId,x196048_g_MissionId)
				return
			end
		-- else
			-- x196048_Tip(sceneId, selfId,"#{HDYD_120822_115}" );
			-- return
		-- end
	end
end

--**********************************
--È·¶¨Íê³ÉÈÎÎñ
--**********************************
function x196048_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	if IsHaveMission(sceneId, selfId, x196048_g_MissionId) == 1 then
		local num = LuaFnGetItemCount(sceneId, selfId, x196048_g_MissionItemId);
		if num < 1 then
			local msg = format("Thiªu#{ITEM_%d}",x196048_g_MissionItemId)
			x196048_Tip(sceneId, selfId,msg );
			return
		end
		if LuaFnDelAvailableItem(sceneId,selfId,x196048_g_MissionItemId,1) == 1 then
			BeginAddItem( sceneId )
			AddItem( sceneId, x196048_g_MissionNvwa, 1 )
			local nSpace = EndAddItem( sceneId, selfId )
			if nSpace <= 0 then return end
			AddItemListToHuman(sceneId,selfId)
			DelMission( sceneId, selfId, x196048_g_MissionId );
			x196048_Tip( sceneId,selfId,"#{HDYD_120822_126}" )
			x196048_Tip( sceneId,selfId,"#{HDYD_120822_127}" )
			return
		else
			local msg = format("Kh¤u tr× #{ITEM_%d} th¤t bÕi, vui lòng ki¬m tra có hay không khóa!",x196048_g_MissionItemId)
			x196048_Tip(sceneId, selfId,msg );
			return
		end
	end
end

--**********************************
--·ÅÆú
--**********************************
function x196048_OnAbandon( sceneId, selfId )
  if IsHaveMission(sceneId, selfId, x196048_g_MissionId) == 1 then  	
  	local num = LuaFnGetItemCount(sceneId, selfId, x196048_g_MissionItemId);
	if num > 0 then
		LuaFnDelAvailableItem(sceneId, selfId, x196048_g_MissionItemId, num);
	end
	DelMission( sceneId, selfId, x196048_g_MissionId );
	x196048_Tip(sceneId, selfId, "Các hÕ t× bö nhi®m vø: Truy tìm Næ Oa thÕch.")
  end
	
end

--**********************************
--É±ËÀ¹ÖÎï»òÍæ¼Ò
--**********************************
function x196048_OnKillObject( sceneId, selfId, objdataId )
end

--**********************************
--½øÈëÇøÓòÊÂ¼þ
--**********************************
function x196048_OnEnterArea( sceneId, selfId, zoneId )
end

--**********************************
--µÀ¾ß¸Ä±ä
--**********************************
function x196048_OnItemChanged( sceneId, selfId, itemdataId )
end

--**********************************
--½ÓÊÜ
--**********************************
function x196048_OnAccept( sceneId, selfId )
	if LuaFnGetTaskItemBagSpace(sceneId, selfId) == 0 then
		x196048_Box(sceneId, selfId, targetId, "#{HDYD_120822_119}");
		return		
	end
	if IsMissionFull(sceneId, selfId) == 1 then
		x196048_Box(sceneId, selfId, targetId, "Nhi®m vø ðã ð¥y!");
		return
	end
		--Î´´ïÁùÐÇÆõºÏ¾Å¼¶ÌáÊ¾  ÕâÀï     HDYD_120822_115
	
	-- if LuaFnCheckNuWaStoneMission(sceneId,selfId,0) ~= 1 then
		-- x196048_Box(sceneId, selfId, targetId, "#{HDYD_120822_115}");
		-- return		
	-- end
	
	AddMission( sceneId,selfId, x196048_g_MissionId, x196048_g_ScriptId, 0, 0, 0 );
	TryRecieveItem( sceneId, selfId, x196048_g_MissionItemId, QUALITY_MUST_BE_CHANGE);
	x196048_Tip( sceneId,selfId,"#{HDYD_120822_121}" )
	x196048_Tip( sceneId,selfId,"#{HDYD_120822_122}" )
end

--**********************************
--¼ÌÐø
--**********************************
function x196048_OnContinue( sceneId, selfId, targetId )

end
function x196048_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x196048_Box( sceneId, selfId,targetId, Box )
	BeginEvent( sceneId )
	AddText( sceneId, Box )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

