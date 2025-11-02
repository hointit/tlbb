--ÖýÔìkÛ nångH÷c

--½Å±¾ºÅ
x713505_g_ScriptId = 713505

--H÷c½çÃæÒªËµµÄ»°
x713505_g_MessageStudy = "Nªu các hÕ ðÕt t¾i %d c¤p h½n næa ð°ng ý tiêu phí #{_EXCHG%d} là có th¬ h÷c ðßþc kÛ nång ðúc. Các hÕ quyªt ð¸nh h÷c sao? "

--kÛ nång±àºÅ
x713505_g_AbilityID = ABILITY_ZHUZAO

--kÛ nångÃû³Æ
x713505_g_AbilityName = "Rèn ðúc"

x713505_g_Name1 = "Da Lu§t ÐÕi ThÕch"
--**********************************
--ÈÎÎñÈë¿Úº¯Êý
--**********************************
function x713505_OnDefaultEvent( sceneId, selfId, targetId, ButtomNum,g_Npc_ScriptId,bid )
	--Íæ¼ÒkÛ nångµÄµÈ¼¶
	AbilityLevel = QueryHumanAbilityLevel(sceneId, selfId, x713505_g_AbilityID)
	--Íæ¼ÒÖýÔìkÛ nångµÄÊìÁ·¶È
	ExpPoint = GetAbilityExp(sceneId, selfId, x713505_g_AbilityID)
	--ÈÎÎñÅÐ¶Ï

	--ÅÐ¶ÏÊÇ·ñÒÑ¾­Ñ§»áÁËÖýÔì,Èç¹ûÑ§»áÁË,ÔòÌáÊ¾ÒÑ¾­Ñ§»áÁË
	if AbilityLevel >= 1 then
		BeginEvent(sceneId)
        	AddText(sceneId,"Các hÕ ðã h÷c ðßþc "..x713505_g_AbilityName.." kÛ nång");
        	EndEvent(sceneId)
        DispatchMissionTips(sceneId,selfId)
		return
	end

	--ÔÚ³ÇÊÐÀïH÷cÕâ¸ökÛ nång
	if bid then
		x713505_StudyInCity(sceneId, selfId, targetId, ButtomNum,g_Npc_ScriptId,bid)
		return
	end

	--Èç¹ûµã»÷µÄÊÇ¡°H÷ckÛ nång¡±£¨¼´²ÎÊý=0£©
	if ButtomNum == 0 then
		local ret, demandMoney, demandExp, limitAbilityExp, limitAbilityExpShow, currentLevelAbilityExpTop, limitLevel, extraMoney, extraExp = LuaFnGetAbilityLevelUpConfig2(ABILITY_ZHUZAO, 1);
		if ret and ret == 1 then
		
			BeginEvent(sceneId)

			if GetName(sceneId, targetId) == x713505_g_Name1   then
				demandMoney = extraMoney;
			end

			local addText = format(x713505_g_MessageStudy, limitLevel, demandMoney);
			AddText(sceneId, addText)
			--È·¶¨H÷c°´Å¥
					AddNumText(sceneId,x713505_g_ScriptId,"Ta xác nh§n mu¯n h÷c t§p", 6, 2)
			--È¡ÏûH÷c°´Å¥
					AddNumText(sceneId,x713505_g_ScriptId,"Ta chï là t¾i nhìn xem", 8, 3)
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
	elseif ButtomNum == 2 then			--Èç¹ûµã»÷µÄÊÇ¡°Ta xác nh§n mu¯n h÷c t§p¡±
		local ret, demandMoney, demandExp, limitAbilityExp, limitAbilityExpShow, currentLevelAbilityExpTop, limitLevel, extraMoney, extraExp = LuaFnGetAbilityLevelUpConfig2(ABILITY_ZHUZAO, 1);
		if ret and ret == 1 then
		
			if GetName(sceneId, targetId) == x713505_g_Name1   then
				demandMoney = extraMoney;
			end
		
			--¼ì²éÍæ¼ÒÊÇ·ñÓÐÒ»¸öÒø±ÒµÄÏÖ½ð
			if GetMoney(sceneId,selfId)+GetMoneyJZ(sceneId,selfId) < demandMoney then			
				BeginEvent(sceneId)
					AddText(sceneId,"Ti«n vàng cüa ngß½i thiªu");
					EndEvent(sceneId)
				DispatchMissionTips(sceneId,selfId)
				return
			end
			--¼ì²éÍæ¼ÒµÈ¼¶ÊÇ·ñ´ïµ½ÒªÇó
			if GetLevel(sceneId,selfId) < limitLevel then
				BeginEvent(sceneId)
					AddText(sceneId,"C¤p cüa ngß½i không ðü");
					EndEvent(sceneId)
				DispatchMissionTips(sceneId,selfId)
				return
			end
			--É¾³ý½ðÇ®
			LuaFnCostMoneyWithPriority(sceneId,selfId,demandMoney)
			--kÛ nångÌáÉýµ½1
			SetHumanAbilityLevel(sceneId,selfId,x713505_g_AbilityID,1)
			--ÔÚnpcÁÄÌì´°¿ÚÍ¨ÖªÍæ¼ÒÒÑ¾­Ñ§»áÁË
			BeginEvent(sceneId)
				AddText(sceneId,"Các hÕ h÷c xong "..x713505_g_AbilityName.." kÛ nång")
			EndEvent( )
			LuaFnAuditLearnLifeAbility(sceneId,selfId,x713505_g_AbilityID)
			DispatchEventList(sceneId,selfId,targetId)
		end
	else --Èç¹ûµã»÷¡°Ta chï là t¾i nhìn xem¡±
		CallScriptFunction( g_Npc_ScriptId, "OnDefaultEvent",sceneId, selfId, targetId )
	end
end

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x713505_OnEnumerate( sceneId, selfId, targetId, bid )
		if bid then
			local ret = CallScriptFunction( CITY_BUILDING_ABILITY_SCRIPT, "OnCityCheck",sceneId, selfId, x713505_g_AbilityID, bid, 5)
			if ret > 0 then AddNumText(sceneId,x713505_g_ScriptId,"H÷c "..x713505_g_AbilityName.." kÛ nång", 12, 0) end
			return
		end
		--Èç¹û²»µ½µÈ¼¶Ôò²»ÏÔÊ¾Ñ¡Ïî
		--if GetLevel(sceneId,selfId) >= LEVELUP_ABILITY_ZHUZAO[1].HumanLevelLimit then
		local ret, demandMoney, demandExp, limitAbilityExp, limitAbilityExpShow, currentLevelAbilityExpTop, limitLevel = LuaFnGetAbilityLevelUpConfig(ABILITY_ZHUZAO, 1);
		--if ret and ret == 1 and GetLevel(sceneId,selfId) >= limitLevel then
		if ret and ret == 1 then
			AddNumText(sceneId,x713505_g_ScriptId,"H÷c "..x713505_g_AbilityName.." kÛ nång", 12, 0)
		end
		return
end

--**********************************
--¼ì²â½ÓÊÜÌõ¼þ
--**********************************
function x713505_CheckAccept( sceneId, selfId )
end

--**********************************
--½ÓÊÜ
--**********************************
function x713505_OnAccept( sceneId, selfId, x713505_g_AbilityID )
end

--ÔÚ³ÇÊÐÀïH÷c´ËÉú»îkÛ nångÊ±ÐèÒªÖ´ÐÐµÄº¯Êý
function x713505_StudyInCity(sceneId, selfId, targetId, ButtomNum,g_Npc_ScriptId,bid)
	if bid then
		if 0 == ButtomNum then
			--¼ì²é³ÇÊÐÊÇ·ñ´¦ÓÚµÍÎ¬»¤×´Ì¬
			if CallScriptFunction( CITY_BUILDING_ABILITY_SCRIPT, "CheckCityStatus",sceneId, selfId,targetId) < 0 then
				return
			end
			--Ìí¼ÓÌõ¼þÏÔÊ¾ÄÚÈÝ
			BeginEvent(sceneId)
			local lv,money,con
			lv,money,con = CallScriptFunction( CITY_BUILDING_ABILITY_SCRIPT, "OnCityAction",sceneId, selfId, targetId, x713505_g_AbilityID, bid, 4)
			local studyMsg = format("Nªu các hÕ ðÕt t¾i %d c¤p h½n næa ð°ng ý tiêu phí #{_EXCHG%d} cùng v¾i %d ði¬m bang c¯ng là có th¬ h÷c ðßþc "..x713505_g_AbilityName.." kÛ nång. Các hÕ quyªt ð¸nh h÷c sao? ", lv, money, con)
			AddText(sceneId,studyMsg)
			--È·¶¨H÷c°´Å¥
					AddNumText(sceneId,x713505_g_ScriptId,"Ta xác nh§n mu¯n h÷c t§p", 6, 2)
			--È¡ÏûH÷c°´Å¥
					AddNumText(sceneId,x713505_g_ScriptId,"Ta chï là t¾i nhìn xem", 8, 3)
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		elseif 2 == ButtomNum then
			local ret = CallScriptFunction( CITY_BUILDING_ABILITY_SCRIPT, "OnCityCheck",sceneId, selfId, x713505_g_AbilityID, bid, 1)
			if ret > 0 then
				CallScriptFunction( CITY_BUILDING_ABILITY_SCRIPT, "OnCityAction",sceneId, selfId, targetId, x713505_g_AbilityID, bid, 1)
			end
		else
			CallScriptFunction( g_Npc_ScriptId, "OnDefaultEvent",sceneId, selfId, targetId )
		end
	end
end
