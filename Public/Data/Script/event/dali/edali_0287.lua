-- Òý¼ö¼ÓÈëÃÅÅÉÈÎÎñ
-- ÔÚ¸÷ÃÅÅÉµÄ°ÝÊ¦NPC´¦Ôö¼ÓÒ»¸öÑ¡Ïî£ºÒý¼ö¼ÓÈëÃÅÅÉ.
--2019-11-1 18:50:41 åÐÒ£×Ó ÌÒ»¨µºÌí¼Ó
x210287_g_ScriptId = 210287

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x210287_OnEnumerate( sceneId, selfId, targetId )
	local mp = GetMenPai(sceneId, selfId)
	if mp ~= 9 then 
		AddNumText(sceneId, x210287_g_ScriptId, "Tiªn cØ gia nh§p môn phái", 1, 900);
	end
end

function x210287_OnDefaultEvent( sceneId, selfId, targetId )
	if GetNumText()==900  then
		local nNpcmenPai = -1
		-- »ñµÃNPCµÄÃÅÅÉÒýµ¼ÈËµÄÃÅÅÉ
		if GetName(sceneId, targetId) == "Tu® D¸ch"  then
			nNpcmenPai = 0
		elseif GetName(sceneId, targetId) == "ThÕch Bäo"  then
			nNpcmenPai = 1
		elseif GetName(sceneId, targetId) == "Giän Ninh"  then
			nNpcmenPai = 2
		elseif GetName(sceneId, targetId) == "Trß½ng HoÕch"  then
			nNpcmenPai = 3
		elseif GetName(sceneId, targetId) == "Lµ Tam Nß½ng"  then
			nNpcmenPai = 4
		elseif GetName(sceneId, targetId) == "Häi Phong TØ"  then
			nNpcmenPai = 5
		elseif GetName(sceneId, targetId) == "Phá Tham"  then
			nNpcmenPai = 6
		elseif GetName(sceneId, targetId) == "Trình Thanh Sß½ng"  then
			nNpcmenPai = 7
		elseif GetName(sceneId, targetId) == "ÐÕm Thai TØ Vû"  then
			nNpcmenPai = 8
		elseif GetName(sceneId, targetId) == "Mµ Dung Truy®n"  then
			nNpcmenPai = 10
		elseif GetName(sceneId, targetId) == "Ðß¶ng Døc"  then
			nNpcmenPai = 11
		elseif GetName(sceneId, targetId) == "Dß½ng Di­n"  then
			nNpcmenPai = 12
		elseif GetName(sceneId, targetId) == "Hoàng Thì Vû"  then
			nNpcmenPai = 13
		end	
		
		--1,µã»÷µÄÊ±ºòÊ×ÏÈÅÐ¶¨Íæ¼ÒÊÇ·ñÎª±¾ÃÅÅÉµÜ×Ó£¬Èç¹û²»ÊÇÔòµ¯³ö¶Ô»°£ºÖ»ÓÐ±¾ÃÅµÜ×Ó²ÅÄÜÒý¼öÎ´¼ÓÈëÃÅÅÉµÄÍæ¼Ò¼ÓÈë±¾ÃÅ
		if nNpcmenPai ~= GetMenPai(sceneId, selfId)   then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_15}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		BeginEvent(sceneId)
			AddText(sceneId,"#{THDRZ_190613_16}");
			AddNumText(sceneId, x210287_g_ScriptId, "#{THDRZ_190613_17}", 1, 901)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	
	elseif GetNumText()== 901  then
	
		--Ò»ÌìÖ»ÄÜÒý¼ö3´Î....
		local lastDayTime = GetMissionDataEx(sceneId,selfId, MD_JOINMEIPAI_DAYTIME)
		local curDayTime = GetDayTime()
		if curDayTime > lastDayTime then
			SetMissionDataEx(sceneId,selfId, MD_JOINMEIPAI_DAYTIME, curDayTime )
			SetMissionDataEx(sceneId,selfId, MD_JOINMEIPAI_COUNT, 0 )
		end

		local TodayCount = GetMissionDataEx(sceneId,selfId, MD_JOINMEIPAI_COUNT)
		if TodayCount > 2 then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_18}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end

		-- »ñµÃÕâ¸öÍæ¼ÒÊÇ²»ÊÇºÍÒ»¸öÈËµ¥¶À×é¶ÓÁË
		--PrintNum(GetTeamSize(sceneId,selfId))
		if GetTeamSize(sceneId,selfId) < 2  then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_19}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		if GetTeamSize(sceneId,selfId) > 2  then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_19}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		--ÅÐ¶Ï×Ô¼º´øÀ´µÄÈË£¬ÊÇ²»ÊÇ·ûºÏÌõ¼þ
		if GetNearTeamCount(sceneId,selfId) ~= 2 then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_20}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		local nPlayerId = GetNearTeamMember(sceneId,selfId,0)
		if nPlayerId == selfId  then
			nPlayerId = GetNearTeamMember(sceneId,selfId,1)
		end
		
		local tarPosX, tarPosZ = LuaFnGetWorldPos(sceneId, nPlayerId);
		local npcPosX, npcPosZ = LuaFnGetWorldPos(sceneId, targetId);
		local distSqNpcToPlayer = (tarPosX - npcPosX) * (tarPosX - npcPosX) + (tarPosZ - npcPosZ) * (tarPosZ - npcPosZ);
		if distSqNpcToPlayer >= 9 then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_20}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
--		-- »ñµÃÕâ¸öÐÂÊÖµÄÐÅÏ¢£¬
		if GetMenPai(sceneId,nPlayerId)~=9 or GetLevel(sceneId,nPlayerId)~= 10  then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_21}");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		-- Ö´ÐÐµ½ÕâÀï£¬¾Í¿ÉÒÔ¸øÐÂÊÖ´ò¿ª¶Ô»°¿ò
		BeginEvent(sceneId)
			local szStr = "  " .. GetName(sceneId,selfId) .. " tiªn cØ bÕn gia nh§p " .. x210287_GetMenPaiName(GetMenPai(sceneId,selfId)) .. "£¬ÇëÎÊÄúÊÇ·ñÔ¸Òâ¼ÓÈë£¿"
			AddText(sceneId, szStr)
			AddNumText(sceneId, x210287_g_ScriptId, "#{THDRZ_190613_25}", 1, 905)
			AddNumText(sceneId, x210287_g_ScriptId, "#{THDRZ_190613_26}", 1, 906)
		EndEvent(sceneId)
		DispatchEventList(sceneId,nPlayerId,targetId)
		
		BeginEvent(sceneId)
			AddText(sceneId,"#{THDRZ_190613_23}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)

	elseif GetNumText()== 905  then
		-- °Ñ×Ô¼º¼ÓÈëÕâ¸öÃÅÅÉ£¬¸ø½éÉÜÈË£¬×Ô¼ºµ±Ç°¶ÓÓÑÃÅÅÉ¹±Ï×¶È
		x210287_PlayerJoinMenpai(sceneId,selfId,targetId)
		
--		-- ¹Ø±Õ¶Ô»°¿ò
--		BeginUICommand(sceneId)
--		EndUICommand(sceneId)
--		DispatchUICommand(sceneId,selfId, 1000)
		
	elseif GetNumText()== 906  then
		-- ¹Ø±Õ¶Ô»°¿ò
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000)
		
		--¸ø¶Ó³¤ÌáÊ¾ÎÒ¾Ü¾øÁËÒý¼ö....
		if GetNearTeamCount(sceneId,selfId) ~= 2 then
			return
		end

		local nPlayerId = GetNearTeamMember(sceneId,selfId,0)
		if nPlayerId == selfId  then
			nPlayerId = GetNearTeamMember(sceneId,selfId,1)
		end

		if LuaFnIsCanDoScriptLogic(sceneId, nPlayerId) ~= 0  then
			BeginEvent(sceneId)
				AddText(sceneId,"#{THDRZ_190613_27}")
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,nPlayerId)
		end

	end
	
end

function x210287_GetMenPaiName(nMenPaiId)
	local szMenPai = ""
	if nMenPaiId == 0 then
		szMenPai = "Thiªu Lâm"
	elseif nMenPaiId == 1 then
		szMenPai =  "Minh Giáo"
	elseif nMenPaiId == 2 then
		szMenPai =  "Cái Bang"
	elseif nMenPaiId == 3 then
		szMenPai =  "Võ Ðang"
	elseif nMenPaiId == 4 then
		szMenPai =  "Nga Mi"
	elseif nMenPaiId == 5 then
		szMenPai =  "Tinh Túc"
	elseif nMenPaiId == 6 then
		szMenPai =  "Thiên Long"
	elseif nMenPaiId == 7 then
		szMenPai =  "Thiên S½n"
	elseif nMenPaiId == 8 then
		szMenPai =  "Tiêu Dao"
	elseif nMenPaiId == 10 then
		szMenPai =  "Mµ Dung"
	elseif nMenPaiId == 11 then
		szMenPai =  "Ðß¶ng Môn"
	elseif nMenPaiId == 12 then
		szMenPai =  "QuÖ C¯c"
	elseif nMenPaiId == 13 then
		szMenPai =  "Ðào Hoa Ðäo"	
	end	
	
	return szMenPai
end

function x210287_PlayerJoinMenpai(sceneId,selfId,targetId)
	
	-- ÊÊµ±×öµã°²È«ÐÔ¼ì²é
	if GetTeamSize(sceneId,selfId) < 2  then
		BeginEvent(sceneId)
			AddText(sceneId,"#{THDRZ_190613_28}");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	if GetTeamSize(sceneId,selfId) > 2  then
		BeginEvent(sceneId)
			AddText(sceneId,"#{THDRZ_190613_28}");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	--ÅÐ¶Ï×Ô¼º´øÀ´µÄÈË£¬ÊÇ²»ÊÇ·ûºÏÌõ¼þ
	if GetNearTeamCount(sceneId,selfId) ~= 2 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{THDRZ_190613_20}");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	local nPlayerId = GetNearTeamMember(sceneId,selfId,0)
	if nPlayerId == selfId  then
		nPlayerId = GetNearTeamMember(sceneId,selfId,1)
	end
	
	-- ÑéÖ¤Õâ¸öIdÊÇ²»ÊÇÓÐÐ§
	if LuaFnIsCanDoScriptLogic(sceneId, nPlayerId) == 0  then
		return
	end
	
	local nMenPaiId = GetMenPai(sceneId, nPlayerId)
	
	if nMenPaiId < 0  or nMenPaiId > 8  then
		return
	end
	
	local szMenpai = x210287_GetMenPaiName(nMenPaiId)
	
	-- ÖÆ¶¨¼ÓÈëÃÅÅÉµÄ²Ù×÷
	if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 2 then
		BeginEvent(sceneId)
			AddText(sceneId,"  sØa sang lÕi mµt chút túi ð°, c¥n phäi có hai ch² tr¯ng, ta s¨ có ph¥n thß·ng cho ngß½i!")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetLevel( sceneId, selfId ) < 10 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{THDRZ_190613_30}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	else
		x210287_g_MenPai = GetMenPai(sceneId, selfId)
		if x210287_g_MenPai == 0 then
			BeginEvent(sceneId)
				AddText(sceneId, "các hÕ lÕi ðây tiêu khi¬n vi sß , các hÕ ðã là Thiªu Lâm ð® tØ cüa ta, vçn bái sß cái gì næa.")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		--·µ»ØÖµÎª9±íÊ¾ÎÞÃÅÅÉ
		elseif x210287_g_MenPai==9	then
			
			LuaFnJoinMenpai(sceneId, selfId, targetId, nMenPaiId)

			-- ÉèÖÃÃÅÅÉ¹ØÏµÖµ
			CallScriptFunction( 200099, "InitRelation", sceneId, selfId )

			BeginEvent(sceneId)
  			AddText(sceneId,"các hÕ ðã gia nh§p " .. szMenpai .. "!");
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)

			if nMenPaiId == 0  then 		-- ÉÙÁÖ
				if TryRecieveItem( sceneId, selfId, 10124000, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124000).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,1,1)
			    LuaFnSetXinFaLevel(sceneId,selfId,2,1)
			    LuaFnSetXinFaLevel(sceneId,selfId,3,1)
			    LuaFnSetXinFaLevel(sceneId,selfId,4,1)
			    LuaFnSetXinFaLevel(sceneId,selfId,5,1)
			    LuaFnSetXinFaLevel(sceneId,selfId,6,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 160, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_3}" )
			elseif nMenPaiId == 1  then  --Ã÷½Ì
				if TryRecieveItem( sceneId, selfId, 10124001, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124001).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,7,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,8,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,9,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,10,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,11,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,12,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 161, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_2}" )
			elseif nMenPaiId == 2  then  --Ø¤°ï
				if TryRecieveItem( sceneId, selfId, 10124002, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124002).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,13,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,14,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,15,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,16,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,17,1)
		           LuaFnSetXinFaLevel(sceneId,selfId,18,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 162, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_6}" )
			elseif nMenPaiId == 3  then		--Îäµ±ÅÉ
				if TryRecieveItem( sceneId, selfId, 10124004, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124004).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,19,1)
				LuaFnSetXinFaLevel(sceneId,selfId,20,1)
				LuaFnSetXinFaLevel(sceneId,selfId,21,1)
				LuaFnSetXinFaLevel(sceneId,selfId,22,1)
				LuaFnSetXinFaLevel(sceneId,selfId,23,1)
				LuaFnSetXinFaLevel(sceneId,selfId,24,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 163, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_9}" )
			elseif nMenPaiId == 4  then  --¶ëáÒÅÉ
				if TryRecieveItem( sceneId, selfId, 10124003, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124003).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,25,1)
				LuaFnSetXinFaLevel(sceneId,selfId,26,1)
				LuaFnSetXinFaLevel(sceneId,selfId,27,1)
				LuaFnSetXinFaLevel(sceneId,selfId,28,1)
				LuaFnSetXinFaLevel(sceneId,selfId,29,1)
				LuaFnSetXinFaLevel(sceneId,selfId,30,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 164, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_4}" )
			elseif nMenPaiId == 5  then  --ÐÇËÞÅÉ
				if TryRecieveItem( sceneId, selfId, 10124005, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124005).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,31,1)
				LuaFnSetXinFaLevel(sceneId,selfId,32,1)
				LuaFnSetXinFaLevel(sceneId,selfId,33,1)
				LuaFnSetXinFaLevel(sceneId,selfId,34,1)
				LuaFnSetXinFaLevel(sceneId,selfId,35,1)
				LuaFnSetXinFaLevel(sceneId,selfId,36,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 165, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_1}" )
			elseif nMenPaiId == 6  then  --ÌìÁúÅÉ
				if TryRecieveItem( sceneId, selfId, 10124008, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124008).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,37,1)
				LuaFnSetXinFaLevel(sceneId,selfId,38,1)
				LuaFnSetXinFaLevel(sceneId,selfId,39,1)
				LuaFnSetXinFaLevel(sceneId,selfId,40,1)
				LuaFnSetXinFaLevel(sceneId,selfId,41,1)
				LuaFnSetXinFaLevel(sceneId,selfId,42,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 166, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_5}" )
			elseif nMenPaiId == 7  then  --ÌìÉ½ÅÉ
				if TryRecieveItem( sceneId, selfId, 10124006, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124006).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,43,1)
				LuaFnSetXinFaLevel(sceneId,selfId,44,1)
				LuaFnSetXinFaLevel(sceneId,selfId,45,1)
				LuaFnSetXinFaLevel(sceneId,selfId,46,1)
				LuaFnSetXinFaLevel(sceneId,selfId,47,1)
				LuaFnSetXinFaLevel(sceneId,selfId,48,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 167, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_7}" )
			elseif nMenPaiId == 8  then  --åÐÒ£ÅÉ
				if TryRecieveItem( sceneId, selfId, 10124007, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124007).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,49,1)
				LuaFnSetXinFaLevel(sceneId,selfId,50,1)
				LuaFnSetXinFaLevel(sceneId,selfId,51,1)
				LuaFnSetXinFaLevel(sceneId,selfId,52,1)
				LuaFnSetXinFaLevel(sceneId,selfId,53,1)
				LuaFnSetXinFaLevel(sceneId,selfId,54,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 168, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_8}" )
			elseif nMenPaiId == 10  then  --Ä½ÈÝÅÉ
				if TryRecieveItem( sceneId, selfId, 10124340, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124340).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,64,1)
				LuaFnSetXinFaLevel(sceneId,selfId,65,1)
				LuaFnSetXinFaLevel(sceneId,selfId,66,1)
				LuaFnSetXinFaLevel(sceneId,selfId,67,1)
				LuaFnSetXinFaLevel(sceneId,selfId,68,1)
				LuaFnSetXinFaLevel(sceneId,selfId,69,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 163, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{LevelMail_menpai_10}" )
			elseif nMenPaiId == 11  then  --ÌÆÃÅÅÉ
				if TryRecieveItem( sceneId, selfId, 10124381, 1 ) >= 0 then
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124381).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,81,1)
				LuaFnSetXinFaLevel(sceneId,selfId,82,1)
				LuaFnSetXinFaLevel(sceneId,selfId,83,1)
				LuaFnSetXinFaLevel(sceneId,selfId,84,1)
				LuaFnSetXinFaLevel(sceneId,selfId,85,1)
				LuaFnSetXinFaLevel(sceneId,selfId,86,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 163, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#{XMPTM_130123_26}" )
			elseif nMenPaiId == 12  then  --¹í¹ÈÅÉ
				if TryRecieveItem( sceneId, selfId, 10124385, 1 ) >= 0 then --¹í¹ÈËØÅÛ
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124385).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,89,1)
				LuaFnSetXinFaLevel(sceneId,selfId,90,1)
				LuaFnSetXinFaLevel(sceneId,selfId,91,1)
				LuaFnSetXinFaLevel(sceneId,selfId,92,1)
				LuaFnSetXinFaLevel(sceneId,selfId,93,1)
				LuaFnSetXinFaLevel(sceneId,selfId,94,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 168, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#Wchúc m×ng bÕn ðã tr· thành #gfff0f0QuÖ C¯c #g000000#Wð® tØ, bÕn có th¬ m²i ngày làm nhi®m vø,#gfff0f0c¤p khác nhau #g000000#Wlàm sß môn nhi®m vø trong lúc #gfff0f0nhi«u l¥n kinh nghi®m ph¥n thß·ng s¯ l¥n cûng không ð°ng #g000000#WCòn có th¬ tìm #gfff0f0 LÕc Dß½ng #g000000#WtrÕm d¸ch ð¬  #gfff0f0 Khâu Hành LÕc (232,319) h² trþ truy«n tin #g000000#W, trám mµt chút ti«n tiêu v£t. BÕn cûng có th¬ tuân theo LÕc Dß½ng bên trái Thành Môn ði ra ngoài, ðªn #gfff0f0Ðôn Hoàng #g000000#Wgiªt quái luy®n c¤p, nªu không biªt cø th¬ phß½ng v¸, có th¬ tìm Dß½ng Vån Quäng tß¾ng quân thü hÕ v® binh höi." )
			elseif nMenPaiId == 13  then  --ÌÒ»¨µº
				if TryRecieveItem( sceneId, selfId, 10124396, 1 ) >= 0 then --ÌÒ»¨µº³¤ÉÀ
					str		= "#Ycác hÕ ðã ðÕt ðßþc "..GetItemName( sceneId, 10124396).."."
					x210287_MsgBox( sceneId, selfId, str )
				end
				LuaFnSetXinFaLevel(sceneId,selfId,97,1)
				LuaFnSetXinFaLevel(sceneId,selfId,98,1)
				LuaFnSetXinFaLevel(sceneId,selfId,99,1)
				LuaFnSetXinFaLevel(sceneId,selfId,100,1)
				LuaFnSetXinFaLevel(sceneId,selfId,101,1)
				LuaFnSetXinFaLevel(sceneId,selfId,102,1)
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 168, 0)
				LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId), "#Wchúc m×ng bÕn ðã tr· thành #gfff0f0Ðào Hoa Ðäo #g000000#Wð® tØ, bÕn có th¬ m²i ngày làm nhi®m vø,#gfff0f0c¤p khác nhau #g000000#Wlàm sß môn nhi®m vø trong lúc #gfff0f0nhi«u l¥n kinh nghi®m ph¥n thß·ng s¯ l¥n cûng không ð°ng #g000000#WCòn có th¬ tìm #gfff0f0 LÕc Dß½ng #g000000#WtrÕm d¸ch ð¬  #gfff0f0 Khâu Hành LÕc (232,319) h² trþ truy«n tin #g000000#W, trám mµt chút ti«n tiêu v£t. BÕn cûng có th¬ tuân theo LÕc Dß½ng bên trái Thành Môn ði ra ngoài, ðªn #gfff0f0Ðôn Hoàng #g000000#Wgiªt quái luy®n c¤p, nªu không biªt cø th¬ phß½ng v¸, có th¬ tìm Dß½ng Vån Quäng tß¾ng quân thü hÕ v® binh höi." )
			end

			--ÃÅÅÉ½±ÀøÕÙ¼¯Áî
			for i=1, 20 do
				TryRecieveItem( sceneId, selfId, 30501001, 1 )
			end
			x210287_MsgBox( sceneId, selfId, "ðÕt ðßþc 20 cái môn phái tri®u t§p l®nh." )

			if	LuaFnGetSex( sceneId, selfId)==0	then
				LuaFnMsg2Player( sceneId, selfId,"các hÕ ðã gia nh§p " .. szMenpai .. "!",MSG2PLAYER_PARA)
			else
				LuaFnMsg2Player( sceneId, selfId,"các hÕ ðã gia nh§p " .. szMenpai .. "!",MSG2PLAYER_PARA)
			end
			
			--¸øÍÆ¼öÈË½±Àø JOIN_MENPAI_WELCOME nPlayerId
			local nMenpaiPoint = GetHumanMenpaiPoint(sceneId, nPlayerId)
			SetHumanMenpaiPoint(sceneId, nPlayerId, nMenpaiPoint+20)
			LuaFnMsg2Player(sceneId, nPlayerId,"b·i vì cüa bÕn tiªn cØ, bÕn ðã ðÕt ðßþc 20 c¯ng hiªn sß môn.",MSG2PLAYER_PARA)
			
			--Ôö¼Ó½ñÌìÍÆ¼öµÄ´ÎÊý....
			local TodayCount = GetMissionDataEx(sceneId,selfId,MD_JOINMEIPAI_COUNT)
			SetMissionDataEx(sceneId,selfId, MD_JOINMEIPAI_COUNT, TodayCount+1 )

			-- ÃÅÅÉ¹«¸æ
			local szPlayer1 = GetName(sceneId, selfId)
			local szPlayer2 = GetName(sceneId, nPlayerId)
			local szBroad = "@*;SrvMsg;" .. "tuijian_join_menpai" ..";"..szPlayer1..";"..szPlayer2..";"..szPlayer2
			
			BroadMsgByChatPipe(sceneId, selfId, szBroad, 7)
			
			-- ¸ø±»Òý¼öÈËÒ»¸ö¶Ô»°ÌáÊ¾
			BeginEvent(sceneId)
				AddText(sceneId, "  Các hÕ ðã tr· thành b±n phái ð® tØ.")
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			
		end
	end
	
end

--**********************************
--ÏûÏ¢ÌáÊ¾
--**********************************
function x210287_MsgBox( sceneId, selfId, str )
	Msg2Player( sceneId, selfId, str, MSG2PLAYER_PARA )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
