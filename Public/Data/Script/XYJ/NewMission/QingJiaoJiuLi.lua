--By.·Ù¾¡Ç¦»ª
--½ö¹©ÓéÀÖ½»Á÷
--½Å±¾ÄÚÈÝ:Çå½Ë£º¾ÅÀèÓàÄõ
x196043_g_ScriptId = 196043
x196043_g_MissionId = 1391
x196043_g_MissionItem1 = 38002049;
x196043_g_MissionItem2 = 38002041;
x196043_g_MissionMoney = 200000;
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x196043_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent(sceneId)
	AddText(sceneId,"#{JXPVP_170814_126}")
	AddNumText( sceneId, x196043_g_ScriptId, "V« ngû phß½ng cänh", 11, 100 )	
	AddNumText( sceneId, x196043_g_ScriptId, "V« quét sÕch: CØu lê dß nghi®t nhi®m vø", 11, 200 )
	AddNumText( sceneId, x196043_g_ScriptId, "#{JXMR_171027_06}", 3, 300 )	
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x196043_OnEventRequest( sceneId, selfId, targetId, eventId )
	local FjqhId = GetNumText()

	if FjqhId == 100 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXPVP_170814_07}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if FjqhId == 200 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JXMR_171027_08}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end	
	if FjqhId == 300 then
		local nDayTime = GetDayTime();
		local nJL = GetMissionDataEx(sceneId,selfId,1);
		if nJL ~= nDayTime then
			if IsHaveMission(sceneId, selfId, x196043_g_MissionId) == 1 then
				local misIndex = GetMissionIndexByID(sceneId, selfId, x196043_g_MissionId);
				if GetMissionParam(sceneId, selfId, misIndex, 0) == 0 then
					x196043_Box(sceneId, selfId, targetId, "#{JXMR_171027_02}");
					return 
				else
					BeginEvent(sceneId)
					AddText(sceneId,"#{JXMR_171027_03}")
					AddItemDemand( sceneId, x196043_g_MissionItem1, 10 )
					AddItemDemand( sceneId, x196043_g_MissionItem2, 10 )
					AddMoneyBonus( sceneId, x196043_g_MissionMoney )
					EndEvent()
					DispatchMissionContinueInfo(sceneId,selfId,targetId,x196043_g_ScriptId,x196043_g_MissionId)
					return
				end
			else
				BeginEvent(sceneId)
				AddText(sceneId,"#{JXMR_171027_01}")
					AddItemDemand( sceneId, x196043_g_MissionItem1, 10 )
					AddItemDemand( sceneId, x196043_g_MissionItem2, 10 )
					AddMoneyBonus( sceneId, x196043_g_MissionMoney )
				EndEvent()
				DispatchMissionInfo(sceneId,selfId,targetId,x196043_g_ScriptId,x196043_g_MissionId)
				return
			end
		else
			x196043_Box( sceneId, selfId,targetId, "#{JXMR_171027_10}" )
			return
		end
	end
end
--**********************************
--È·¶¨Íê³ÉÈÎÎñ
--**********************************
function x196043_OnMissionSubmit( sceneId, selfId, targetId, selectRadioId )
	if IsHaveMission(sceneId, selfId, x196043_g_MissionId) == 1 then
		local misIndex = GetMissionIndexByID(sceneId, selfId, x196043_g_MissionId);
		if GetMissionParam(sceneId, selfId, misIndex, 0) == 1 then
			local nDayTime = GetDayTime();
			local nJL = GetMissionDataEx(sceneId,selfId,1);
			if nJL ~= nDayTime then
				BeginAddItem( sceneId )
				AddItem( sceneId, x196043_g_MissionItem1, 10 )
				AddItem( sceneId, x196043_g_MissionItem2, 10 )
				local nSpace = EndAddItem( sceneId, selfId )
				if nSpace <= 0 then return end
				SetMissionDataEx(sceneId,selfId,1,nDayTime);
				DelMission( sceneId, selfId, x196043_g_MissionId );
				AddItemListToHuman(sceneId,selfId)
				AddMoney( sceneId, selfId, x196043_g_MissionMoney );
				x196043_Box( sceneId,selfId,targetId,"#{JXMR_171027_19}" )
				return
			end
		end
	end
end

--**********************************
--·ÅÆú
--**********************************
function x196043_OnAbandon( sceneId, selfId )
  if IsHaveMission(sceneId, selfId, x196043_g_MissionId) == 1 then  	
	DelMission( sceneId, selfId, x196043_g_MissionId );
	x196043_Tip(sceneId, selfId, "Các hÕ t× bö nhi®m vø quét sÕch: CØu lê dß nghi®t")
  end
	
end

--**********************************
--É±ËÀ¹ÖÎï»òÍæ¼Ò
--**********************************
function x196043_OnKillObject( sceneId, selfId, objdataId,ObjId )
	if sceneId >= 711 and sceneId <= 715 then
		local objType = GetCharacterType( sceneId, ObjId );
		if objType == 2 then
			local num = GetMonsterOwnerCount( sceneId, ObjId );
			for i = 0,num - 1 do
				local nselfId = GetMonsterOwnerID( sceneId, ObjId, i );
				if IsHaveMission( sceneId, nselfId, x196043_g_MissionId ) == 1 then
					local misIndex = GetMissionIndexByID(sceneId, nselfId, x196043_g_MissionId);
					local Killnum = GetMissionParam(sceneId, nselfId, misIndex, 1);
					if Killnum < 30 then
						Killnum = Killnum + 1;
						SetMissionByIndex(sceneId, nselfId, misIndex, 1,Killnum);
						local msg = format("Ðã ðánh bÕi cØu lê dß nghi®t %d/30",Killnum);
						x196043_Tip(sceneId, nselfId, msg)
						if Killnum == 30 then
							SetMissionByIndex(sceneId, nselfId, misIndex, 0, 1)
							x196043_Tip( sceneId, nselfId, "#{JXMR_171027_16}" )
						end
					end
				end
			end
		end
	end
end

--**********************************
--½øÈëÇøÓòÊÂ¼þ
--**********************************
function x196043_OnEnterArea( sceneId, selfId, zoneId )
end

--**********************************
--µÀ¾ß¸Ä±ä
--**********************************
function x196043_OnItemChanged( sceneId, selfId, itemdataId )
end

--**********************************
--½ÓÊÜ
--**********************************
function x196043_OnMissionAccept( sceneId, selfId )
	if IsMissionFull(sceneId, selfId) == 1 then
		x196043_Box(sceneId, selfId, targetId, "Nhi®m vø ðã ð¥y!");
		return
	end
    if IsHaveMission(sceneId, selfId, x196043_g_MissionId) == 1 then  	
		x196043_Box(sceneId, selfId, targetId, "#{JXMR_171027_02}");
		return
	end
	local nDayTime = GetDayTime();
	local nJL = GetMissionDataEx(sceneId,selfId,1);
	if nJL == nDayTime then
		x196043_Box(sceneId, selfId, targetId, "#{JXMR_171027_10}");
		return
	end
	AddMission( sceneId,selfId, x196043_g_MissionId, x196043_g_ScriptId, 1, 0, 0 );
end

--**********************************
--¼ÌÐø
--**********************************
function x196043_OnMissionContinue( sceneId, selfId, targetId )

end
--**********************************
--¾Ü¾ø
--**********************************
function x196043_OnMissionRefuse( sceneId, selfId, targetId, Par )
	x196043_OnDefaultEvent( sceneId, selfId, targetId )
end

function x196043_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x196043_Box( sceneId, selfId,targetId, Box )
	BeginEvent( sceneId )
	AddText( sceneId, Box )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end


