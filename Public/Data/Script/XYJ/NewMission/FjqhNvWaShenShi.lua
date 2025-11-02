--By.·Ù¾¡Ç¦»ª
--½ö¹©ÓéÀÖ½»Á÷
--½Å±¾ÄÚÈÝ:×·Ñ°Å®æ´ÉñÊ¯
x196049_g_ScriptId = 196049
x196049_g_MissionId = 1646
x196049_g_MissionItemId = 40004675;
x196049_g_MissionNvwa = 30505829;
--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x196049_OnEnumerate( sceneId, selfId, targetId )
	AddNumText(sceneId, x196049_g_ScriptId, "#{HDYD_120822_172}", 6, 1);				--×·Ñ°Å®æ´ÉñÊ¯
end
--**********************************
--ÈÎÎñÈë¿Úº¯Êý
--**********************************
function x196049_OnDefaultEvent( sceneId, selfId, targetId )
	local FjqhId = GetNumText();
	if FjqhId == 1 then
		--Î´´ïÆßÐÇÆõºÏ¾Å¼¶ÌáÊ¾  ÕâÀï     HDYD_120822_132
		-- if LuaFnCheckNuWaStoneMission(sceneId,selfId,1) == 1 then
			if IsHaveMission(sceneId, selfId, x196049_g_MissionId) == 1 then
				local misIndex = GetMissionIndexByID(sceneId, selfId, x196049_g_MissionId);
				if GetMissionParam(sceneId, selfId, misIndex, 0) == 0 then
					x196049_Box(sceneId, selfId, targetId, "#{HDYD_120822_129}");
					return 
				else
					BeginEvent(sceneId)
					AddText(sceneId,"#{HDYD_120822_130}")
					EndEvent()
					DispatchMissionContinueInfo(sceneId,selfId,targetId,x196049_g_ScriptId,x196049_g_MissionId)
					return
				end
			else
				BeginEvent(sceneId)
				AddText(sceneId,"#{HDYD_120822_128}")
				EndEvent()
				DispatchMissionInfo(sceneId,selfId,targetId,x196049_g_ScriptId,x196049_g_MissionId)
				return
			end
		-- else
			-- x196048_Tip(sceneId, selfId,"#{HDYD_120822_132}" );
			-- return
		-- end
	end
end

--**********************************
--È·¶¨Íê³ÉÈÎÎñ
--**********************************
function x196049_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	if IsHaveMission(sceneId, selfId, x196049_g_MissionId) == 1 then
		local num = LuaFnGetItemCount(sceneId, selfId, x196049_g_MissionItemId);
		if num < 1 then
			local msg = format("Thiªu #{ITEM_%d}",x196049_g_MissionItemId)
			x196049_Tip(sceneId, selfId,msg );
			return
		end
		if LuaFnDelAvailableItem(sceneId,selfId,x196049_g_MissionItemId,1) == 1 then
			BeginAddItem( sceneId )
			AddItem( sceneId, x196049_g_MissionNvwa, 1 )
			local nSpace = EndAddItem( sceneId, selfId )
			if nSpace <= 0 then return end
			AddItemListToHuman(sceneId,selfId)
			DelMission( sceneId, selfId, x196049_g_MissionId );
			x196049_Tip( sceneId,selfId,"#{HDYD_120822_141}" )
			x196049_Tip( sceneId,selfId,"#{HDYD_120822_142}" )
			return
		else
			local msg = format("Kh¤u tr× #{ITEM_%d} th¤t bÕi, vui lòng ki¬m tra có hay không khóa!",x196049_g_MissionItemId)
			x196049_Tip(sceneId, selfId,msg );
			return
		end
	end
end

--**********************************
--·ÅÆú
--**********************************
function x196049_OnAbandon( sceneId, selfId )
  if IsHaveMission(sceneId, selfId, x196049_g_MissionId) == 1 then  	
  	local num = LuaFnGetItemCount(sceneId, selfId, x196049_g_MissionItemId);
	if num > 0 then
		LuaFnDelAvailableItem(sceneId, selfId, x196049_g_MissionItemId, num);
	end
	DelMission( sceneId, selfId, x196049_g_MissionId );
	x196049_Tip(sceneId, selfId, "Các hÕ t× bö nhi®m vø: Truy tìm Næ Oa th¥n thÕch.")
  end
	
end

--**********************************
--É±ËÀ¹ÖÎï»òÍæ¼Ò
--**********************************
function x196049_OnKillObject( sceneId, selfId, objdataId )
end

--**********************************
--½øÈëÇøÓòÊÂ¼þ
--**********************************
function x196049_OnEnterArea( sceneId, selfId, zoneId )
end

--**********************************
--µÀ¾ß¸Ä±ä
--**********************************
function x196049_OnItemChanged( sceneId, selfId, itemdataId )
end

--**********************************
--½ÓÊÜ
--**********************************
function x196049_OnAccept( sceneId, selfId )
	if LuaFnGetTaskItemBagSpace(sceneId, selfId) == 0 then
		x196049_Box(sceneId, selfId, targetId, "#{HDYD_120822_134}");
		return		
	end
	if IsMissionFull(sceneId, selfId) == 1 then
		x196049_Box(sceneId, selfId, targetId, "Nhi®m vø ðã ð¥y!");
		return
	end
		--Î´´ïÁùÐÇÆõºÏ¾Å¼¶ÌáÊ¾  ÕâÀï     HDYD_120822_132
	-- if LuaFnCheckNuWaStoneMission(sceneId,selfId,1) ~= 1 then
		-- x196049_Box(sceneId, selfId, targetId, "#{HDYD_120822_132}");
		-- return		
	-- end
	
	AddMission( sceneId,selfId, x196049_g_MissionId, x196049_g_ScriptId, 0, 0, 0 );
	TryRecieveItem( sceneId, selfId, x196049_g_MissionItemId, QUALITY_MUST_BE_CHANGE);
	x196049_Tip( sceneId,selfId,"#{HDYD_120822_136}" )
	x196049_Tip( sceneId,selfId,"#{HDYD_120822_137}" )
end

--**********************************
--¼ÌÐø
--**********************************
function x196049_OnContinue( sceneId, selfId, targetId )

end
function x196049_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x196049_Box( sceneId, selfId,targetId, Box )
	BeginEvent( sceneId )
	AddText( sceneId, Box )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

