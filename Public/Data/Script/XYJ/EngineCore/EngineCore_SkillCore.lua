--½Å±¾¼¼ÄÜ´¥·¢
--´Ë´¦nSkillIDÔÚXYJ_ScriptSkillTable.txt×¢²á
--2019-9-21 20:46:21 åÐÒ£×Ó
function x999988_XYJ_UseScriptSkill(sceneId,selfId,nTargetID,nSkillID,nPosX,nPosY,nDir)
	if sceneId >= 0 and selfId > 14999 and selfId <= 29999 then
		if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,selfId) ~= 1 then
			return
		end

		local objType = GetCharacterType( sceneId, selfId )
		local nLevel = GetLevel(sceneId,selfId)
		if nLevel > 0 and nLevel < 120 and objType == 1 then

			-- ÐÄÓïÄÑËßÖØÐ´ÂäÂí¼ý
			if nSkillID == 37 then
				CallScriptFunction(666891, "LuoMaJianSkill",sceneId,selfId,nSkillID)
				return
			end

			--¸½ÌåÏà¹Ø¼¼ÄÜ
			if nSkillID == 148 then
				--¸½Ìå·ÖÀë
				if nLevel < 45 then
					return
				end
				CallScriptFunction(900009, "PetCurrent",sceneId,selfId,3);
				return
			end
			--²×äéÎåÊ½
			if nSkillID == 120 or (nSkillID >= 756 and nSkillID <= 760) then
				CallScriptFunction(808244, "OnActive",sceneId,selfId,nSkillID)
				return
			end
			--Íò±¦ÐÞ¸´
			if nSkillID == 121 then
				CallScriptFunction(889955, "OnExChangeAllGem",sceneId,selfId,nSkillID)
				return
			end
			--¹í¹ÈÐÇÕó-³¤Éú
			if nSkillID == 456 then
				CallScriptFunction(808254, "StartXinZhenChangSheng",sceneId,selfId,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--¹í¹ÈÐÇÕó-ÆÆ¾ü
			if nSkillID == 457 then
				CallScriptFunction(808255, "StartXinZhenPoJun",sceneId,selfId,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--¹í¹ÈÐÇÕó-ÒõÑô
			if nSkillID == 465 then
				CallScriptFunction(808253, "StartXinZhenYingYang",sceneId,selfId,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--¹í¹ÈÐÇÕó-ÆßÉ±
			if nSkillID == 469 then
				CallScriptFunction(808256, "StartXinZhenQiSha",sceneId,selfId,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--¹í¹È-ËõµØ³É´ç
			if nSkillID == 470 then
				CallScriptFunction(808258, "StartSuoDiChengCun",sceneId,selfId,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--¹í¹ÈÐÇÕó-Ì°ÀÇ
			if nSkillID == 471 then
				CallScriptFunction(808257, "StartXinZhenTanLang",sceneId,selfId,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--¾ÅÐÇÉñÆ÷-ÖïÏÉÍòÏó
			if nSkillID == 765 then
				CallScriptFunction(808242, "OnActiveSuperWeapon9Skill",sceneId,selfId,nTargetID);
				return
			end
			--Îå¾øÃØ¼®
			if nSkillID >= 781 and nSkillID <= 828 then
				CallScriptFunction(808259, "OnUseWuJueSkill",sceneId,selfId,nSkillID,nTargetID,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--ÎäÒâ×Ýºá¼¼ÄÜ 2019-11-2 11:43:28 åÐÒ£×Ó
			if nSkillID == 778 then
				--ÎäÒâ¡¤³Á·æ
				CallScriptFunction(808241, "StartWuYiChenFeng",sceneId,selfId);
				return
			end
			if nSkillID == 779 then
				--ÎäÒâ¡¤³Á·æ
				CallScriptFunction(808245, "StartWuYiShuangSheng",sceneId,selfId,nTargetID);
				return
			end
			if nSkillID == 780 then
				--ÎäÒâ¡¤±³Ë®
				CallScriptFunction(808246, "StartWuYiBeiShui",sceneId,selfId);
				return
			end
			--¡¾ÃÅÅÉ½ø½×¼¼ÄÜ¡¿
			--Ò»ÅÄÁ½É¢
			if nSkillID == 174 then
				local nPercent = {10,12,14,16,18,20,22,24,26,28,29,30};
				LuaFnCombatJingMaiChanceSkill(sceneId,selfId,nTargetID,nPercent[1],833,837,231,232);
			end
			--ÕÏÑÛ·¨
			if nSkillID == 279 then
				local nPercent = {10,12,14,16,18,20,22,24,26,28,29,30};
				LuaFnCombatJingMaiChanceSkill(sceneId,selfId,nTargetID,nPercent[1],869,873,510);
			end
			--ÏªÉ½ÐÐÂÃ
			if nSkillID == 384 then
				local nPercent = {10,12,14,16,18,20,22,24,26,28,29,30};
				LuaFnCombatJingMaiChanceSkill(sceneId,selfId,nTargetID,nPercent[1],903,907,762);
			end
			--ÌÒ»¨µºÀëÈËÅ¼ÕÙ»½
			if nSkillID == 485 then
				CallScriptFunction(808280, "CallKuiLei",sceneId,selfId,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--ÀÕÂí¹é°°
			if nSkillID == 488 then
				CallScriptFunction(808280, "GetBackKuiLei",sceneId,selfId);
				return
			end
			--Á²ÆäÓðÒí
			if nSkillID == 490 then
				CallScriptFunction(808280, "ExchangeKuiLei",sceneId,selfId);
				return
			end
			--Ä±¶¯¸É¸ê
			if nSkillID == 491 then
				--ÕâÀïÓÃBUFFµ÷ÓÃ°É£¬ÎªÁË¿Í»§¶ËµÄÑÓÊ±Ð§¹ûÏÔÊ¾
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,13223, 400)
--				CallScriptFunction(808280, "MoveToKuiLei",sceneId,selfId);
				return
			end
			--ÇØ»Ê¶«Ç²
			if nSkillID == 492 then
				CallScriptFunction(808280, "MoveKuiLei",sceneId,selfId,tonumber(nPosX),tonumber(nPosY));
				return
			end
			--»êÙâ¹éÀ´
			if nSkillID == 504 then
				CallScriptFunction(808286, "StartHunXiGuiLai",sceneId,selfId);
				return
			end
			--¸ßÌÆÔÆÉ¢
			if nSkillID == 493 then
				CallScriptFunction(808284, "StartGaoTangYunSan",sceneId,selfId);
				return
			end
			--È°¾ý¾Æ
			if nSkillID == 506 then
				CallScriptFunction(808288, "StartQuanJunJiu",sceneId,selfId);
				return
			end
		end
	end
end
function x999988_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end