--´«ËÍº¯Êý
x400900_g_scriptId=400900
x400900_g_Impact_No_ChangeScene = 38
x400900_g_Yinpiao = 40002000
function x400900_TransferFunc( sceneId, selfId, newSceneId, posX, posY, minLevel, maxLevel )
	local humanList = {};
	local humanCount = 0;
	--·Ç·¨´«ËÍ¼ì²â
	if newSceneId < 0 or newSceneId > 723 then
		CallScriptFunction(990000, "CheckBanID", sceneId, selfId)
		return
	end
	--ÌÒ»¨µºÀëÈËÅ¼¼ì²âÌØÐ´
	local nMenPai = GetMenPai(sceneId,selfId)
	if nMenPai == MP_TAOHUADAO then
		local nKuiLeiOBJ = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
		if nKuiLeiOBJ > 0 then
			if LuaFnIsObjValid(sceneId, nKuiLeiOBJ) == 1 then
				local MosDataID = GetMonsterDataID( sceneId, nKuiLeiOBJ )
				if MosDataID >= 55002 and MosDataID <= 55027 then
					CallScriptFunction(808280, "CallBackKuilei", sceneId, selfId,nKuiLeiOBJ)
				end
			end
		end
	end
	--ÌÒ»¨µºÆÁ±Î 2019-11-1 22:32:36 åÐÒ£×Ó
--	if newSceneId == 720 then
--		x400900_NotifyFailTips( sceneId,selfId,"¼´½«¿ª·Å£¬¾´ÇëÆÚ´ý£¡" )
--		return
--	end
	--Í¨ÌìËþ¼ì²â 2019-10-21 19:13:09 åÐÒ£×Ó
	if newSceneId >= 581 and newSceneId <= 585 then
		if CallScriptFunction(889432,"CheckInTime",sceneId,selfId) == 0 then
			x400900_NotifyFailTips( sceneId,selfId,"#{KVKTTT_130719_1}" )
			return
		end
	end
	--////////////////////////////////////////////////////////////////
	if newSceneId >= 499 and newSceneId <= 503 then --Õ½ÃË³ÇÊÐ
	    x400900_NotifyFailTips( sceneId,selfId,"Ðang vào chiªn minh thành th¸......" )
	    local GUILD_Pos = LuaFnGetKVK_GuildID(sceneId,selfId)
		if GUILD_Pos < 901 then
			x400900_NotifyFailTips( sceneId,selfId,"Các hÕ · Bang Hµi ko có chiªn minh! Không th¬ vào chiªn minh thành th¸!" )
			return
		end
		GUILD_Pos = mod(GUILD_Pos,10)
		local TargetnewSceneId = 0
		if GUILD_Pos == 1 then --"Ç§Çïµî","²»¹éÁÖ","ÎÞÑÄº£","Ñ×ÂÞÌì","Óñ»ÊÉ½"
		    TargetnewSceneId = 499
		elseif GUILD_Pos == 2 then
			TargetnewSceneId = 500
		elseif GUILD_Pos == 3 then
			TargetnewSceneId = 501
		elseif GUILD_Pos == 4 then
			TargetnewSceneId = 502
		elseif GUILD_Pos == 5 then
			TargetnewSceneId = 503
		else
			x400900_NotifyFailTips( sceneId,selfId,"Dæ li®u d¸ thß¶ng! Vào Bän Ð° thïnh c¥u ð° quân døng vø khí t× ch¯i" )
			return
		end
		if TargetnewSceneId ~= newSceneId then
		    x400900_NotifyFailTips( sceneId,selfId,"Các hÕ không thuµc loÕi chiªn minh này, không th¬ vào thành th¸ này!" )
			return
		end
	end
	--////////////////////////////////////////////////////////////////
	
	--Ë«ÈËÆï³Ë×´Ì¬
	local selfHasDRideFlag = LuaFnGetDRideFlag(sceneId, selfId);
	if selfHasDRideFlag and selfHasDRideFlag == 1 then
		local selfIsDRideMountOwner = LuaFnIsDRideMountOwner(sceneId, selfId);
		if not selfIsDRideMountOwner or selfIsDRideMountOwner ~= 1 then
			--´¦ÓÚË«ÈËÆï³Ë×´Ì¬£¬ÇÒÊÇ±»¶¯µÄ£¬½»¸øÖ÷¶¯·½À´´¦Àí
			return
		end
	end
	
	--¶ÓÓÑ
	local selfHasTeamFlag = LuaFnHasTeam(sceneId, selfId);
	if selfHasTeamFlag and selfHasTeamFlag == 1 then
		local teamFollowFlag = IsTeamFollow(sceneId,selfId);
		local teamLeaderFlag = LuaFnIsTeamLeader(sceneId,selfId);
		if not teamLeaderFlag or not teamFollowFlag then
			--Î´Öª´íÎó
			return
		end
		
		if teamLeaderFlag == 1 then
			if teamFollowFlag == 1 then
				--ÊÇ¶Ó³¤ÇÒÊÇ×é¶Ó¸úËæ×´Ì¬
				local followMemberCount = LuaFnGetFollowedMembersCount(sceneId, selfId);
				local i;
				local followMembers = {};
				for	i = 0, followMemberCount - 1 do
					followMembers[i] = GetFollowedMember(sceneId, selfId, i);
					if followMembers[i] and followMembers[i] ~= -1 then
						
						if followMembers[i] ~= selfId and IsHaveMission(sceneId, followMembers[i], 4021) > 0 then
							x400900_NotifyFailTips(sceneId, selfId, "BÕn còn có ði theo ð°ng ðµi thuµc vào tào v§n trÕng thái, không th¬ v§n chuy¬n.")
							return
						end
						
						if followMembers[i] ~= selfId and GetItemCount(sceneId, followMembers[i], x400900_g_Yinpiao) >=1 then
							x400900_NotifyFailTips(sceneId, selfId, "BÕn còn có ði theo ð°ng ðµi thuµc vào chÕy thß½ng trÕng thái, không th¬ v§n chuy¬n.")
							return
						end
	
						--Ë«ÈËÆï³Ë×´Ì¬
						local memberHasDRideFlag = LuaFnGetDRideFlag(sceneId, followMembers[i]);
						if memberHasDRideFlag and memberHasDRideFlag == 1 then
							local memberIsDRideMountOwner = LuaFnIsDRideMountOwner(sceneId, followMembers[i]);
							if memberIsDRideMountOwner and memberIsDRideMountOwner == 1 then
							else
								--Ë«ÈËÆï³ËÔõÃ´¿ÉÄÜÓë×é¶Ó¸úËæ²¢´æÄØ?
								x400900_NotifyFailTips(sceneId, selfId, "Song nhân Thú cßÞi không th¬ cùng v¾i l§p nhóm ði theo cùng.")
								return
							end
						end
						
						humanCount = humanCount + 1;
						humanList[humanCount] = followMembers[i];
					else
						x400900_NotifyFailTips(sceneId, selfId, "BÕn còn có ði theo ð°ng ðµi chßa ðÕt t¾i ðÕt Bän Ð° này, tÕm th¶i không th¬ r¶i khöi.")
						return
					end
				end
			else
				--ÊÇ¶Ó³¤ÇÒ²»ÊÇ×é¶Ó¸úËæ×´Ì¬
				humanCount = humanCount + 1;
				humanList[humanCount] = selfId;
			end
		else
			if teamFollowFlag == 1 then
				--²»ÊÇ¶Ó³¤ÇÒÊÇ×é¶Ó¸úËæ×´Ì¬£¬²»Àí»á£¬ÈÃ¶Ó³¤µÄÕâ¸öº¯ÊýÀ´´¦Àí
				return
			end
			humanCount = humanCount + 1;
			humanList[humanCount] = selfId;
		end
	else
		humanCount = humanCount + 1;
		humanList[humanCount] = selfId;
	end
	
	--¸÷½ÇÉ«µÄË«ÈËÆï³Ë
	local saveHumanCount = humanCount;
	local i;
	for i = 1, saveHumanCount do
		local tempHumanId = humanList[i];
		local drideFlag = LuaFnGetDRideFlag(sceneId, tempHumanId);
		if drideFlag and drideFlag == 1 then
			local isDRideMountOwner = LuaFnIsDRideMountOwner(sceneId, tempHumanId);
			if isDRideMountOwner and isDRideMountOwner == 1 then
				local drideTargetID = LuaFnGetDRideTargetID(sceneId, tempHumanId);
				if drideTargetID and drideTargetID ~= -1 then
					
					if drideTargetID ~= selfId and IsHaveMission(sceneId, drideTargetID, 4021) > 0 then
						x400900_NotifyFailTips(sceneId, selfId, "BÕn ho£c ði theo ðµi ngû cüa bÕn có song nhân Thú cßÞi ð¯i phß½ng thuµc vào tào v§n trÕng thái, không th¬ v§n chuy¬n.")
						return
					end
					
					if drideTargetID ~= selfId and GetItemCount(sceneId, drideTargetID, x400900_g_Yinpiao) >=1 then
						x400900_NotifyFailTips(sceneId, selfId, "BÕn ho£c ði theo ðµi ngû cüa bÕn có song nhân Thú cßÞi ð¯i phß½ng thuµc vào chÕy thß½ng trÕng thái, không th¬ v§n chuy¬n.")
						return
					end
					
					humanCount = humanCount + 1;
					humanList[humanCount] = drideTargetID;
				end
			else
				--Ç°ÃæµÄ¼ì²â³ö´íÁË
				return
			end
		end
	end
	
	local checkHumanId;
	for _, checkHumanId in humanList do
		local checkRet, errorTips, errorSelfTips = x400900_CheckChangeScene(sceneId, checkHumanId, newSceneId, posX, posY, minLevel, maxLevel);
		if checkRet and checkRet == 1 then
		else
			if errorTips then
				x400900_NotifyFailTips(sceneId, checkHumanId, errorTips);
			end
			if checkHumanId ~= selfId and errorSelfTips then
				x400900_NotifyFailTips(sceneId, selfId, errorSelfTips);
			end
			return
		end
	end
	
	if sceneId ~= newSceneId then
		for _, checkHumanId in humanList do
			NewWorld(sceneId, checkHumanId, newSceneId, posX, posY);
		end
	else
		for _, checkHumanId in humanList do
			SetPos(sceneId, checkHumanId, posX, posY)
		end
	end
end

function x400900_TransferFuncFromNpc( sceneId, selfId, newSceneId, posX, posY, minLevel, maxLevel )
	if IsHaveMission( sceneId, selfId, 4021 ) > 0 then
		BeginEvent( sceneId )
			local strText = "BÕn thuµc vào tào v§n trÕng thái, không th¬ sØ døng v§n chuy¬n chÑc nång."
			AddText( sceneId, strText )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
	elseif LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, 113) == 1 then
		BeginEvent( sceneId )
			local strText = "BÕn thuµc vào chÕy thß½ng trÕng thái, không th¬ sØ døng v§n chuy¬n chÑc nång."
			AddText( sceneId, strText )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
	else
		x400900_TransferFunc(sceneId, selfId, newSceneId, posX, posY, minLevel, maxLevel);
	end
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x400900_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
-- ¼¶±ðÏÞÖÆµÄ¼ì²â
--**********************************
function x400900_CheckChangeScene(sceneId, selfId, newSceneId, posX, posY, minLevel, maxLevel)
	if not sceneId or not selfId or not newSceneId or not posX or not posY then
		return 0, "Vô hi®u v§n chuy¬n thïnh c¥u, không th¬ v§n chuy¬n.", " vô hi®u v§n chuy¬n thïnh c¥u, không th¬ v§n chuy¬n.";
	end

	local selfLevel = LuaFnGetLevel(sceneId, selfId);
	if not selfLevel then
		return 0, "Vô hi®u v§n chuy¬n thïnh c¥u, không th¬ v§n chuy¬n.", " vô hi®u v§n chuy¬n thïnh c¥u, không th¬ v§n chuy¬n.";
	end
	
	local livingFlag = LuaFnIsCharacterLiving(sceneId, selfId);
	if not livingFlag or livingFlag ~= 1 then
		return 0, "Các hÕ ðã tØ vong, không th¬ v§n chuy¬n. ", GetName(sceneId, selfId).." ðã tØ vong, không th¬ v§n chuy¬n.";
	end
	
	if minLevel and selfLevel < minLevel then
		return 0, "C¤p b§c thiªu "..tostring(minLevel).." không th¬ v§n chuy¬n.", GetName(sceneId, selfId).." c¤p b§c thiªu "..tostring(minLevel).." không th¬ v§n chuy¬n."; 
	end
	
	if maxLevel and selfLevel >= maxLevel then
		return 0, "c¤p b§c cüa ngß¶i c¥n thiªt ít h½n "..tostring(maxLevel).." m¾i có th¬ v§n chuy¬n.", GetName(sceneId, selfId).." c¤p b§c c¥n thiªt ít h½n "..tostring(maxLevel).." m¾i có th¬ v§n chuy¬n.";
	end
	
	local changeSceneImpactCheck = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x400900_g_Impact_No_ChangeScene);
	if not changeSceneImpactCheck or changeSceneImpactCheck ~= 0 then
		return 0, "Các hÕ bây gi¶ không th¬ r¶i khöi.", GetName(sceneId, selfId).." bây gi¶ không th¬ r¶i khöi.";
	end
	
	--if IsHaveMission(sceneId, selfId, 4021) > 0 then
	--	return 0,"ÄãÕý´¦ÓÚäîÔË×´Ì¬ÖÐkhông th¬ v§n chuy¬n.", GetName(sceneId, selfId).."Õý´¦ÓÚäîÔË×´Ì¬ÖÐkhông th¬ v§n chuy¬n.";
	--end
	
	--if GetItemCount(sceneId, selfId, x400900_g_Yinpiao) >=1 then
	--	return 0, "ÄãÕý´¦ÓÚÅÜÉÌ×´Ì¬ÖÐkhông th¬ v§n chuy¬n.", GetName(sceneId, selfId).."Õý´¦ÓÚÅÜÉÌ×´Ì¬ÖÐkhông th¬ v§n chuy¬n.";
	--end
	
	return 1, "", "";
end
