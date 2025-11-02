--Ê¹ÓÃ²Ø±¦Í¼1

--½Å±¾ºÅ
x391143_g_scriptId = 391143

x391143_g_ItemId = 30001031

x391143_g_NpcScriptID = 807001

x391143_g_DefaultCorpseDataId = 3510

x391143_g_ChengxiongdatuScriptId = 229025

x391143_g_DiaorubaozangScriptId = 229021

x391143_g_minValue = 1000000
x391143_g_maxValue = 10000000

x391143_g_MissionIndex10 = 24
x391143_g_MissionIndex20 = 43
x391143_g_MissionIndex30 = 44
x391143_g_MissionIndex40 = 45
x391143_g_MissionIndex50 = 46
x391143_g_MissionIndex60 = 47
x391143_g_MissionIndex70 = 48
x391143_g_MissionIndex80 = 49
x391143_g_MissionIndex90 = 50


x391143_g_CorpseMonsterPosTable = {
													{x=104, z=221},
													{x=104, z=201},
													{x=79, z=222}
													}

x391143_g_SceneMapDefine = {	
										{sceneId=573,	sceneName="MÕc Nam Thanh Nguyên",	CorpseMonsterId=2566},
										{sceneId=574,	sceneName="Vong Xuyên Hoa Häi",	CorpseMonsterId=2566},
										{sceneId=575,	sceneName="Thiên KÏ Nam Hoài",	CorpseMonsterId=2566},
			}
								 									 
									 
--**********************************
--µÃµ½itemµÄ²ÎÊýÐÅÏ¢
--**********************************
function x391143_GetItemParam(sceneId, selfId, BagPos)							
	--local BagPos = GetBagPosByItemSn(sceneId, selfId, x391143_g_ItemId)
	--PrintNum(BagPos)
	local targetsceneId = GetBagItemParam(sceneId, selfId, BagPos, 1, 1)
	--PrintNum(targetsceneId)
	local targetX = GetBagItemParam(sceneId, selfId, BagPos, 3, 1)
	--PrintNum(targetX)
  local targetZ = GetBagItemParam(sceneId, selfId, BagPos, 5, 1)
  --PrintNum(targetZ)
  local r = GetBagItemParam(sceneId, selfId, BagPos, 7, 1)
  return targetsceneId, targetX, targetZ, r
end

--**********************************
function x391143_GetDataIDbySceneID(sceneId)
		for i, SceneMapInfo in x391143_g_SceneMapDefine do
			if SceneMapInfo.sceneId == sceneId then
				return SceneMapInfo.CorpseMonsterId
			end
		end
		return x391143_g_DefaultCorpseDataId
end

--**********************************
--·Å³ö½©Ê¬
--**********************************
function x391143_DiscoverCorpseMonster(sceneId, selfId)

		local corpseMonsterId = x391143_GetDataIDbySceneID(sceneId)
		for i=1, 10 do
			local _, sceneName, x, z, _ = CallScriptFunction(x391143_g_ChengxiongdatuScriptId, "GetScenePosInfo", sceneId,sceneId)
			--ÖÁÉÙ±£Ö¤ÔÚÍæ¼ÒÉí±ß³öÏÖÒ»¸ö¶á±¦ÂíÔô
			if i == 1 then
				x, z = GetWorldPos(sceneId,selfId)
				x = x + 2
			end	
			
			local aifile = random(4)
			local nguaiwuid = 2564 + aifile
			local MonsterId = LuaFnCreateMonster(sceneId, nguaiwuid, x, z, 0, 0, x391143_g_NpcScriptID)
			if aifile == 1 then
				SetCharacterTitle(sceneId, MonsterId, "Hàn bång thü")
			elseif aifile == 2 then
				SetCharacterTitle(sceneId, MonsterId, "Sí höa thü")
			elseif aifile == 3 then
				SetCharacterTitle(sceneId, MonsterId, "Kh¯ng huy«n thü")
			else
				SetCharacterTitle(sceneId, MonsterId, "VÕn ðµc thü")
			end
			SetCharacterDieTime(sceneId, MonsterId, 60*60000)
			--ÉèÖÃ¶Ô¹ÖÎªÓÑºÃµÄ Ä¿Ç°ÊÇ0ºÅÊÇÓÑºÃµÄ£¬Èç¹ûÓÐÈË¸Ä±äÁËÏàÓ¦µÄÊÆÁ¦ÉùÍûÄÇÎÒ¾Í²ÒÁË£.¡:-(((
			SetUnitReputationID(sceneId, selfId, MonsterId, 0)
			local  monsterLevel = GetLevel(sceneId, MonsterId)
			SetLevel(sceneId, MonsterId, monsterLevel+i-1)
			--Èç¹û¹ÖÎïµÄ×î´óµÈ¼¶³¬¹ýÍæ¼Ò×î´óµÈ¼¶ÉÏÏÞ£¬Ôò¹ÖÎïµÈ¼¶µÈÓÚÍæ¼Ò×î´óµÈ¼¶ÉÏÏÞ
			local PlayerMaxLevel = GetHumanMaxLevelLimit()
			if monsterLevel+i-1 > PlayerMaxLevel then
				SetLevel(sceneId, MonsterId, PlayerMaxLevel)
			end
		end
		
		BeginEvent(sceneId)
			AddText(sceneId, "Thä ðoÕt bäo mã t£c");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		
		local _, sceneName = CallScriptFunction(x391143_g_ChengxiongdatuScriptId, "GetScenePosInfo", sceneId,sceneId)
		
		local playerName = GetName(sceneId,selfId)
		local strText = format("#cFF0000[Thiên ngoÕi giang h°]#W#{_INFOUSR%s}#cff99cctÕi ðoÕt bäo th¶i vô ý tiªt lµ tin tÑc#G%s#cff99ccðßa t¾i  mµt ngß¶i#{_BOSS48}Giang h° chí sî chï c¥n khÑ tiêu di®t mã t£c, có th¬ ðÕt ðßþc mã t£c tàng bäo!", playerName, sceneName)

		BroadMsgByChatPipe(sceneId, selfId, strText, 4)

end

--**********************************
--Ä¬ÈÏÊÂ¼þ
--**********************************
function x391143_OnDefaultEvent( sceneId, selfId, BagPos)
	--PrintStr("cangbaotu...x391143_OnDefaultEvent...")
	
	--Î´Âú30¼¶Ê±ÇáÉæ±¦²Ø¿ÖÓÐÐÔÃüÖ®ÓÝ°¡
	if GetLevel(sceneId, selfId) < 30 then
		BeginEvent(sceneId)
			AddText(sceneId, "Chßa ð¥y c¤p 30 th¶i khinh thi®p bäo tàng có tánh mÕng chi ngu")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,-1)
		return
	end	
	
	-- /////////////////////////////////////////////////////////////////
	-- ÏÈÈ¡³öÎïÆ·ÖÐÊý¾Ý£¬Èç¹ûÊÇÄ¬ÈÏÖµ0ÔòËµÃ÷ÊÇµÚÒ»´ÎÊ¹ÓÃ£¬Á¢¼´Éú³ÉÊý¾Ý
	-- Èç¹ûÒÑ¾­ÓÐÊý¾ÝÔòÊ²Ã´¶¼²»×ö
	local targetSceneId, targetX, targetZ, r = x391143_GetItemParam(sceneId, selfId, BagPos)
	if targetSceneId==nil or targetSceneId<=0
		or targetX==nil or targetX<=0
		or targetZ==nil or targetZ<=0
		or r==nil or r<=0 then
		--PrintStr("the first time .... nil nil nil")
		--Á¢¼´Éú³ÉÊý¾Ý
		CallScriptFunction(x391143_g_ChengxiongdatuScriptId, "ProduceItemParamData", sceneId, selfId, BagPos, 1)
		--ÖØÐÂ»ñÈ¡ÎïÆ·Êý¾Ý
		targetSceneId, targetX, targetZ, r = x391143_GetItemParam(sceneId, selfId, BagPos)
	end
	-- ÓÐÐ©BT ÎÒÃÇÔÙ×öÒ»´Î¼ì²â
	if targetSceneId==nil or targetSceneId<=0
		or targetX==nil or targetX<=0
		or targetZ==nil or targetZ<=0
		or r==nil or r<=0 then
		--PrintStr("the second time .... nil nil nil")
		--Á¢¼´Éú³ÉÊý¾Ý
		CallScriptFunction(x391143_g_ChengxiongdatuScriptId, "ProduceItemParamData", sceneId, selfId, BagPos, 1)
		--ÖØÐÂ»ñÈ¡ÎïÆ·Êý¾Ý
		targetSceneId, targetX, targetZ, r = x391143_GetItemParam(sceneId, selfId, BagPos)
	end
	--Èç¹û²»ÔÚÖ¸¶¨µÄ³¡¾°, Ö¸¶¨µÄ×ø±ê¾Íµ¯³ö¶Ô»°¿òÌáÊ¾Íæ¼ÒÈ¥ÄÄ¶ùÄÄ¶ùÄÄ¶ù
	local sceneName = CallScriptFunction(x391143_g_ChengxiongdatuScriptId, "GetSceneName", sceneId, selfId, targetSceneId)
	-- /////////////////////////////////////////////////////////////////
	
	--local sceneName = GetSceneName(targetSceneId)
	--PrintStr(sceneName)
	local strText = format("Các hÕ ðªn %s  [%d,%d] m¾i có th¬ sØ døng", sceneName, targetX, targetZ)
	
	--È¡µÃÍæ¼Òµ±Ç°×ø±ê
	local PlayerX = GetHumanWorldX(sceneId, selfId)
	local PlayerZ = GetHumanWorldZ(sceneId, selfId)
	--¼ÆËãÍæ¼ÒÓëÄ¿±êµãµÄ¾àÀë
	local Distance = floor(sqrt((targetX-PlayerX)*(targetX-PlayerX)+(targetZ-PlayerZ)*(targetZ-PlayerZ)))
	--print(PlayerX,PlayerZ)

	if targetSceneId ~= sceneId or Distance > r then
		--print(sceneId,selfId,targetId)
		BeginEvent(sceneId)
			AddText(sceneId, strText);
			AddText(sceneId, "#e00f000Nh¡c nh·:#e000000 ðôi khi tàng bäo ð° s¨ xu¤t hi®n tÕi #gfff0f0 cao h½n c¤p bÕn hi®n tÕi bän ð° #g000000 này ðó trên bän ð° di®n quái v§t c¤p cao h½n,#gfff0f0 vui lòng tråm ngàn c¦n th§n #g000000, bÕn có th¬ ðem tàng bäo ð° bán ra c¤p ngß¶i ch½i khác ho£c là tÕm gác lÕi bän thân c¤p tång lên sau ðó lÕi ðªn sØ døng.")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,-1)

		--test code begin
		--EraseItem( sceneId, selfId, BagPos )
		--test cod end
		return
	end	
	
	--É¾³ý¸ÃÎïÆ·
	if LuaFnIsItemAvailable(sceneId, selfId, BagPos) <= 0 then
		BeginEvent(sceneId)
			AddText(sceneId, "V§t ph¦m cüa bÕn hi®n tÕi không th¬ døng ho£c ðã b¸ khóa.")
		EndEvent( )
		DispatchMissionTips(sceneId,selfId)	
		return	
	end	
	EraseItem( sceneId, selfId, BagPos )
	
	--PrintStr("begin random...")
		x391143_DiscoverCorpseMonster(sceneId, selfId)
	
	
	--¼ÇÂ¼Í³¼ÆÐÅÏ¢
	LuaFnAuditWaBao(sceneId, selfId)
		
end

function x391143_IsSkillLikeScript( sceneId, selfId)
	return 0;
end
