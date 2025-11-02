---===================================================
--ÊÔ½£ÌìÏÂ-PVP¶ÎÎ»ÏµÍ³-ÁúÌÚ¼¶ÀÞÌ¨¸±±¾
--FOR ¡¶ÐÂÌìÁú°Ë²¿£º×í½­É½¡·
--ºËÐÄÕ½¶·Âß¼­·Ù¾¡Ç¦»ªÔ­´´
--åÐÒ£×ÓÈ«²¿ÖØÐ´
--QQ 857904341
---===================================================
x980007_g_ScriptId = 980007
--´¢´æ¸÷ÈËÔ±×ÊÁÏ
x980007_RecordCatalog = "./XYD_DataBase/PVP/Scene_%d.txt"	--³¡¾°¼ÇÂ¼ÏµÍ³
x980007_CuruanList = "./XYD_DataBase/PVP/SJTX_List_3.txt"	--ÅÅÐÐ°ñ
-- ÌôÕ½½áÊøÒÔºó»Øµ½µÄÎ»ÖÃ¡¾´Ë´¦¸üÕý£¬·ÅÔÚÀÞÌ¨Àï£¬Á½¸öºÃ»ùÓÑÒ»Æð×ß¡¿
x980007_QuitScene = 0
x980007_QuitPosX = 297
x980007_QuitPosZ = 226
--
x980007_AllScore = SJTX_COMPANY_SCORE	--»ý·Ö´æ´¢Î»
x980007_CampFlag = MF_SJTX_CharacterTitle	--±ê¼Ç
-- Ãû½£±Òµ÷Õû
x980007_MaxMjb = 50
x980007_MaxMJB_Count = 5
-- ¸±±¾³¡¾°
x980007_g_CopyScene = "Xbw_LTJ.nav"
-- ¸±±¾µÇÂ½µØµã
x980007_gPos1 = 88
x980007_gPos2 = 105
-- ¸±±¾ÎÞÈËÊ±¹Ø±ÕÊ±¼ä (ºÁÃë)
x980007_g_CopySceneCloseTime = 3000
-- ¸±±¾¶¨Ê±Æ÷´¥·¢ÖÜÆÚ (ºÁÃë)
x980007_g_TickTime = 5000
-- Ê®·ÖÖÓÃ»½á¹ûÔòÏµÍ³ÅÐ¶¨ÊäÓ® (ºÁÃë) ´´½¨Ê±¿ªÊ¼¼ÆÊ±
x980007_g_MaxTime = 600000
-- ¸±±¾Pvp¹æÔò
x980007_g_PvpRuler = 9	--zchw
-- ¸±±¾ÀàÐÍºÅ
x980007_g_CopySceneType = FUBEN_PVP_FJQHHXJ
-- ÌôÕ½Ë«·½ÕóÓªºÅ
x980007_nCamp = {0,0,111,111,111,222,222,222}
-- ÎÞµÐ BUFF ~~~
x980007_Buff01 = 42		--¼à½û 
x980007_Buff_Protect = 12900 --ÊÔ½£ÌìÏÂ±£»¤BUFF
x980007_Buff_ZhuQue = 12901  --ÊÔ½£ÌìÏÂÖìÈ¸BUFF
x980007_Buff_QingLong = 12902 --ÊÔ½£ÌìÏÂÇàÁúBUFF
--¶ÎÎ»Ã÷Ï¸
x980007_BW_Match_End_Info = {
	[1]  = {Sw = 60, Wm = 120},
	[2]  = {Sw = 60, Wm = 120},
	[3]  = {Sw = 60, Wm = 120},
	[4]  = {Sw = 60, Wm = 120},
	[5]  = {Sw = 60, Wm = 120},
	[6]  = {Sw = 60, Wm = 120},
	[7]  = {Sw = 60, Wm = 120},
	[8]  = {Sw = 60, Wm = 120},
	[9]  = {Sw = 60, Wm = 120},
	[10] = {Sw = 60, Wm = 120},
	[11] = {Sw = 60, Wm = 120},
	[12] = {Sw = 60, Wm = 120},
	[13] = {Sw = 60, Wm = 120},
	[14] = {Sw = 80, Wm = 240},
	[15] = {Sw = 80, Wm = 240},
	[16] = {Sw = 80, Wm = 240},
	[17] = {Sw = 80, Wm = 240},
	[18] = {Sw = 80, Wm = 240},
	[19] = {Sw = 80, Wm = 240},
	[20] = {Sw = 80, Wm = 240},
	[21] = {Sw = 80, Wm = 240},
	[22] = {Sw = 80, Wm = 240},
	[23] = {Sw = 150,Wm = 450},
	[24] = {Sw = 150,Wm = 450},
	[25] = {Sw = 150,Wm = 450},
	[26] = {Sw = 150,Wm = 450},
	[27] = {Sw = 150,Wm = 450},
	[28] = {Sw = 150,Wm = 450},
	[29] = {Sw = 150,Wm = 450},
	[30] = {Sw = 150,Wm = 450},
	[31] = {Sw = 150,Wm = 450},
	[32] = {Sw = 150,Wm = 450},
	[33] = {Sw = 150,Wm = 450},
	[34] = {Sw = 150,Wm = 450},
	[35] = {Sw = 150,Wm = 450},
	[36] = {Sw = 150,Wm = 450},
	[37] = {Sw = 150,Wm = 450},
	[38] = {Sw = 150,Wm = 450},
	[39] = {Sw = 250,Wm = 1000},
	[40] = {Sw = 250,Wm = 1000},
	[41] = {Sw = 250,Wm = 1000},
	[42] = {Sw = 250,Wm = 1000},
	[43] = {Sw = 250,Wm = 1000},
	[44] = {Sw = 250,Wm = 1000},
	[45] = {Sw = 250,Wm = 1000},
	[46] = {Sw = 250,Wm = 1000},
	[47] = {Sw = 250,Wm = 1000},
	[48] = {Sw = 250,Wm = 1000},
	[49] = {Sw = 250,Wm = 1000},
	[50] = {Sw = 250,Wm = 1000},
	[51] = {Sw = 250,Wm = 1000},
	[52] = {Sw = 250,Wm = 1000},
	[53] = {Sw = 250,Wm = 1000},
	[54] = {Sw = 250,Wm = 1000},
	--[55] = {Sw = 300,Wm = 1500},		--Éñ½£ÁË,ÔÝ²»ÉèÉÏÏÞ
}
function x980007_DoChallenge( sceneId,Par )
	local _,_,F1,F2,F3,F4,F5,F6,F7,F8,F9,F10,F11,F12,F13,F14 = strfind(Par,strrep("(%d+),",14))
	F1  =tonumber(F1)
	F2  =tonumber(F2)
	F3  =tonumber(F3)
	F4  =tonumber(F4)
	F5  =tonumber(F5)
	F6  =tonumber(F6)
	F7  =tonumber(F7)
	F8  =tonumber(F8)
	F9  =tonumber(F9)
	F10 =tonumber(F10)
	F11 =tonumber(F11)
	F12 =tonumber(F12)
	F13 =tonumber(F13)
	F14 =tonumber(F14)
	if F14 then
		local nCurrentTime = LuaFnGetCurrentTime()
		nCurrentTime = nCurrentTime+x980007_g_MaxTime
		LuaFnSetSceneLoad_Map( sceneId, x980007_g_CopyScene )-- µØÍ¼ÊÇ±ØÐëÑ¡È¡µÄ£¬¶øÇÒ±ØÐëÔÚConfig/SceneInfo.iniÀïÅäÖÃºÃ
		LuaFnSetCopySceneData_TeamLeader( sceneId, F2 ) --A¶ÓÔ±GUID
		LuaFnSetCopySceneData_NoUserCloseTime( sceneId, x980007_g_CopySceneCloseTime )	--ÎÞÈËÊ±¹Ø±Õ 3Ãë
		LuaFnSetCopySceneData_PvpRuler( sceneId, x980007_g_PvpRuler )	--PVP¹æÔò 9
		LuaFnSetCopySceneData_Timer( sceneId, x980007_g_TickTime )	--¶¨Ê±Æ÷  5ÃëÒ»´Î	
		LuaFnSetCopySceneData_Param( sceneId, 0, x980007_g_CopySceneType )	-- ÉèÖÃ¸±±¾ÀàÐÍ
		LuaFnSetCopySceneData_Param( sceneId, 1, x980007_g_ScriptId )-- ½«1ºÅÊý¾ÝÉèÖÃÎª¸±±¾³¡¾°ÊÂ¼þ½Å±¾ºÅ
		LuaFnSetCopySceneData_Param( sceneId, 2, 0 )-- ÉèÖÃ¸±±¾¹Ø±Õ±êÖ¾, 0¿ª·Å£¬1¹Ø±Õ
		LuaFnSetCopySceneData_Param( sceneId, 3, 0 )-- ÉèÖÃÀë¿ªµ¹¼ÆÊ±´ÎÊý
		--GUID
		LuaFnSetCopySceneData_Param( sceneId, 4, F3 )	--A¶ÓÔ±GUID	
		LuaFnSetCopySceneData_Param( sceneId, 5, F4 )		
		LuaFnSetCopySceneData_Param( sceneId, 6, F9 )	--B¶ÓÔ±GUID	
		LuaFnSetCopySceneData_Param( sceneId, 7, F10 )		
		LuaFnSetCopySceneData_Param( sceneId, 8, F11 )	
		--OBJID
		LuaFnSetCopySceneData_Param( sceneId, 9, LuaFnGuid2ObjId(sceneId,LuaFnGetCopySceneData_TeamLeader(sceneId)))				
		LuaFnSetCopySceneData_Param( sceneId, 10, LuaFnGuid2ObjId(sceneId,F3) )			
		LuaFnSetCopySceneData_Param( sceneId, 11, LuaFnGuid2ObjId(sceneId,F4) )			
		LuaFnSetCopySceneData_Param( sceneId, 12, LuaFnGuid2ObjId(sceneId,F9) )			
		LuaFnSetCopySceneData_Param( sceneId, 13, LuaFnGuid2ObjId(sceneId,F10) )			
		LuaFnSetCopySceneData_Param( sceneId, 14, LuaFnGuid2ObjId(sceneId,F11) )
		--OBJID
		LuaFnSetCopySceneData_Param( sceneId, 15, nCurrentTime )--ÏÞÊ± 10·ÖÖÓ
		LuaFnSetCopySceneData_Param( sceneId, 16, 0 )	--Ê×É±
		LuaFnSetCopySceneData_Param( sceneId, 17, 0 )	--A¶Ó×Ü·Ö
		LuaFnSetCopySceneData_Param( sceneId, 18, 0 )	--B¶Ó×Ü·Ö
		LuaFnSetCopySceneData_Param( sceneId, 19, F1 )	--A¶Ó¶ÎÎ»
		LuaFnSetCopySceneData_Param( sceneId, 20, F8 )	--B¶Ó¶ÎÎ»
		
		LuaFnSetCopySceneData_Param( sceneId, 21, 0 )	--¿ªÊ¼±ê¼Ç
		LuaFnSetCopySceneData_Param( sceneId, 22, 10 )	--A1 ¶ÎÎ»  +  »÷É±Êý
		LuaFnSetCopySceneData_Param( sceneId, 23, 10 )	--A2 ¶ÎÎ»  +  »÷É±Êý
		LuaFnSetCopySceneData_Param( sceneId, 24, 10 )	--A3 ¶ÎÎ»  +  »÷É±Êý
		LuaFnSetCopySceneData_Param( sceneId, 25, 10 )	--B1 ¶ÎÎ»  +  »÷É±Êý
		LuaFnSetCopySceneData_Param( sceneId, 26, 10 )	--B2 ¶ÎÎ»  +  »÷É±Êý
		LuaFnSetCopySceneData_Param( sceneId, 27, 10 )	--B3 ¶ÎÎ»  +  »÷É±Êý
		LuaFnSetCopySceneData_Param( sceneId, 28, 0 )	--½áËã´ÎÊý  Èý´Î²»³É¹¦¾Í×Ô¶¯½áÊø
		LuaFnSetCopySceneData_Param( sceneId, 29, 0 )	--Ê¤Àû±ê¼Ç
		local CopySceneID = LuaFnCreateCopyScene( sceneId )
		return CopySceneID
	else
		return 99999			--´´½¨¸±±¾Ê§°Ü±êÊ¶
	end
end
--**********************************
--¸±±¾ÊÂ¼þ
--**********************************
function x980007_OnCopySceneReady( sceneId, destsceneId )
	local nObjID,nPosX,nPosZ
	for i = 9,14 do
		nObjID = LuaFnGetCopySceneData_Param( destsceneId, i )
		if LuaFnIsObjValid( sceneId, nObjID ) == 1
			and LuaFnIsCanDoScriptLogic( sceneId, nObjID ) == 1 then
			nPosX = random(x980007_gPos1,x980007_gPos2)
			nPosZ = random(x980007_gPos1,x980007_gPos2)
			NewWorld( sceneId, nObjID, destsceneId, nPosX,nPosZ )
		end
	end
end
--**********************************
--»ñÈ¡µ±Ç°Íæ¼ÒµÄ¶ÎÎ»ÐÅÏ¢
--**********************************
function x980007_GetMyCurranLevel( sceneId, selfId )
	local nCuruanWei1 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId,selfId,"CuruanWei1")
	local nCuruanWei2 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId,selfId,"CuruanWei2")
	local nCuruanWei3 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId,selfId,"CuruanWei3")
	local nFinalCWID = CallScriptFunction(980000, "LuaFnGetCuruanWeiID",sceneId,nCuruanWei1,nCuruanWei2,nCuruanWei3)
	if nFinalCWID ~= 0 then
		return tonumber(nFinalCWID) * 10
	else
		return 10
	end
end
--**********************************
--ÓÐÍæ¼Ò½øÈë¸±±¾ÊÂ¼þ
--**********************************
function x980007_OnPlayerEnter( sceneId, selfId )
	--£¿£¿£¿£¿£¿ËÀÍö¸´»îµãÊÇÔõÃ´»ØÊÂ = =
	-- 3,ÉèÖÃËÀÍöÊÂ¼þ
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%1", "%1", "%1", sceneId, random(x980007_gPos1,x980007_gPos2), random(x980007_gPos1,x980007_gPos2) )
	
	local IdCard = LuaFnGetGUID( sceneId, selfId)
	local nLeaderID = LuaFnGetCopySceneData_TeamLeader(sceneId)
	if IdCard == nLeaderID then
		SetUnitCampID( sceneId, selfId, selfId, x980007_nCamp[3] )
		LuaFnSetCopySceneData_Param( sceneId,9,selfId )
	else
		local nGUID_Tab,nNumber
		for i = 4,8 do
			nGUID_Tab = LuaFnGetCopySceneData_Param( sceneId, i )
			if nGUID_Tab == IdCard then
				nNumber = i + 6
				SetUnitCampID( sceneId, selfId, selfId, x980007_nCamp[i] )
				LuaFnSetCopySceneData_Param( sceneId,nNumber,selfId )
				break
			end
		end
		if not nNumber then
--			MonsterTalk(sceneId,-1, "", "LuaFnGmKillObj" )
			LuaFnGmKillObj( sceneId, selfId, selfId)		--Õ¶É±
		end
	end
	local nBuffID = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x980007_Buff01)
	if nBuffID ~= 1 then
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x980007_Buff01, 0 )
	end
end
--**********************************
--ÓÐÍæ¼ÒÔÚ¸±±¾ÖÐËÀÍöÊÂ¼þ
--**********************************
-- »ù´¡·Ö  ÎÞÂÛÊ¤°Ü¾ùµÃ 10
-- Á¬Ê¤ 15  20  25  30  35  ×î¸ßÁ¬Ê¤5   ¼´µÚÒ»³¡ Ó®µÃ 25·Ö
-- ÐÇ¼¶²î¼Ó·Ö   µÍÐÇ¼Ó·Ö
-- 0-5ÐÇ ²»¼Ó·Ö
-- 6-10ÐÇ ¼Ó3·Ö
-- 11-13ÐÇ ¼Ó6·Ö
-- 14-16ÐÇ ¼Ó9·Ö
-- 17-19ÐÇ ¼Ó11·Ö
-- 20-22ÐÇ ¼Ó13·Ö
-- 23-25ÐÇ ¼Ó14·Ö
-- 26ÐÇÒÔÉÏ ¼Ó15·Ö

-- Éñ½£ÒÔÉÏµÃÃû½£±Ò
-- ÁúÌÚ³¡  Ã¿´ÎÊ¤µÃ4±Ò   Ã¿ÖÜ×î¶à40±Ò   80-89¼¶
-- »¢Ð¥³¡  Ã¿´ÎÊ¤µÃ5±Ò   Ã¿ÖÜ×î¶à50±Ò   90-109¼¶
-- ÁúÌÚ³¡  Ã¿´ÎÊ¤µÃ6±Ò   Ã¿ÖÜ×î¶à60±Ò   110-119¼¶
function x980007_OnHumanDie( sceneId, selfId, killerId )
	local nDiedName = GetName(sceneId,selfId)
	local nKillName = GetName(sceneId,killerId)
	local SelfTab = {}
	SelfTab[1] = LuaFnGetCopySceneData_Param( sceneId, 9 )
	SelfTab[2] = LuaFnGetCopySceneData_Param( sceneId, 10 )
	SelfTab[3] = LuaFnGetCopySceneData_Param( sceneId, 11 )
	SelfTab[4] = LuaFnGetCopySceneData_Param( sceneId, 12 )
	SelfTab[5] = LuaFnGetCopySceneData_Param( sceneId, 13 )
	SelfTab[6] = LuaFnGetCopySceneData_Param( sceneId, 14 )
	local F1 = LuaFnGetCopySceneData_Param( sceneId, 16 )
	if F1 == 0 then
		local F2 = 1
		for i = 4,6 do
			if SelfTab[i] == killerId then
				F2 = 2
				break
			end
		end
		LuaFnSetCopySceneData_Param( sceneId, 16, F2 )
	end
	local nKill = 1
	for i = 1,6 do
		if SelfTab[i] == killerId then
			local nSign = i + 21
			local nKillNum = LuaFnGetCopySceneData_Param( sceneId, nSign )
			LuaFnSetCopySceneData_Param( sceneId, nSign, nKillNum+1 )
			if i > 3 then
				nKill = 2
			end
			break
		end
	end
	for i =1,6 do
		if LuaFnIsObjValid( sceneId, SelfTab[i] ) == 1
			and LuaFnIsCanDoScriptLogic( sceneId, SelfTab[i] ) == 1 then
			BeginUICommand( sceneId )
				UICommand_AddInt(sceneId,nKill)
				UICommand_AddString(sceneId,nKillName)
				UICommand_AddString(sceneId,nDiedName)
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, SelfTab[i],60000046)
		end
	end
end


--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼þ
--**********************************
function x980007_OnCopySceneTimer( sceneId, nowTime )
	local nScnenNumber = LuaFnGetCopyScene_HumanCount( sceneId )
	if nScnenNumber < 1 then 
		return
	end
	local targetId = -1
	local nMag = ""
	local SelfTabA = {nil,nil,nil}
	local SelfTabB = {nil,nil,nil}
	local GuidTabA = {nil,nil,nil}
	local GuidTabB = {nil,nil,nil}
	--Éí·ÝÖ¤ID
	GuidTabA[1] = LuaFnGetCopySceneData_TeamLeader(sceneId)
	GuidTabA[2] = LuaFnGetCopySceneData_Param( sceneId, 4 )
	GuidTabA[3] = LuaFnGetCopySceneData_Param( sceneId, 5 )
	GuidTabB[1] = LuaFnGetCopySceneData_Param( sceneId, 6 )
	GuidTabB[2] = LuaFnGetCopySceneData_Param( sceneId, 7 )
	GuidTabB[3] = LuaFnGetCopySceneData_Param( sceneId, 8 )
	--selfID
	for i = 1,3 do
		SelfTabA[i] = LuaFnGuid2ObjId(sceneId,GuidTabA[i])
		SelfTabB[i] = LuaFnGuid2ObjId(sceneId,GuidTabB[i])
	end
	local nGo = LuaFnGetCopySceneData_Param( sceneId, 21 )
	if nGo == 0 then
		nMag = "#cFF0000C¤p Long Ð¢ng:#cfff263 Chiªn ð¤u S¡p B¡t ð¥u, Vui lòng hai bên Làm t¯t chu¦n b¸ chiªn ð¤u!"
		MonsterTalk(sceneId,targetId, "", nMag )
		LuaFnSetCopySceneData_Param( sceneId, 21,1)
	elseif nGo == 1 then
		nMag = "#cFF0000C¤p Long Ð¢ng:#cfff263 Tr§n ð¤u 10 giây sau s¨ b¡t ð¥u!!! Vui lòng hai bên thành viên Làm t¯t chu¦n b¸ chiªn ð¤u!\n#G Nh¡c nh·: Sau khi chiªn th¡ng Ð¯i thü Vui lòng Không nên vµi r¶i cänh, H® th¯ng tính toán xong s¨ có tñ ðµng hµ t¯ng!"
		MonsterTalk(sceneId,targetId, "", nMag )
		local nScoreA,nScoreB = 0,0
		for i = 1,3 do			
			nScoreA = nScoreA + GetMissionData(sceneId,SelfTabA[i],x980007_AllScore)
			DispatchUICommand( sceneId, SelfTabA[i],60000045)
		end
		for i = 1,3 do			
			nScoreB = nScoreB + GetMissionData(sceneId,SelfTabB[i],x980007_AllScore)
			DispatchUICommand( sceneId, SelfTabB[i],60000045)
		end
		LuaFnSetCopySceneData_Param( sceneId, 17,nScoreA)
		LuaFnSetCopySceneData_Param( sceneId, 18,nScoreB)
		LuaFnSetCopySceneData_Param( sceneId, 21,2)
		return
	elseif nGo == 2 then
		--ÑªÁ¿ÐÅÏ¢
		local nDwA,nDwB,InfoA,InfoB,nHpA,nHpB = "","","","","",""
		for i=1,3 do
			local nCurranLevel = x980007_GetMyCurranLevel( sceneId, SelfTabA[i] )
			LuaFnSetCopySceneData_Param( sceneId, i+21,nCurranLevel)
			nDwA = nDwA..nCurranLevel..","
			local nCurranLevel_B = x980007_GetMyCurranLevel( sceneId, SelfTabB[i] )
			LuaFnSetCopySceneData_Param( sceneId, i+24,nCurranLevel_B)
			nDwB = nDwB..nCurranLevel_B..","
			InfoA = InfoA..SelfTabA[i].."\t"..GetLevel( sceneId, SelfTabA[i]).."\t"..GetMenPai(sceneId,SelfTabA[i]).."\t"..GetMaxHp(sceneId,SelfTabA[i]).."\t"..GetName(sceneId,SelfTabA[i]).."\n"
			InfoB = InfoB..SelfTabB[i].."\t"..GetLevel( sceneId, SelfTabB[i]).."\t"..GetMenPai(sceneId,SelfTabB[i]).."\t"..GetMaxHp( sceneId, SelfTabB[i]).."\t"..GetName(sceneId,SelfTabB[i]).."\n"
			nHpA = nHpA..GetHp( sceneId, SelfTabA[i])..","
			nHpB = nHpB..GetHp( sceneId, SelfTabB[i])..","
			LuaFnSendSpecificImpactToUnit(sceneId, SelfTabA[i], SelfTabA[i], SelfTabA[i], x980007_Buff_ZhuQue , 0)
			--ÖìÈ¸¹ÛÕ½Ì¨ 2019-11-18 22:14:19 åÐÒ£×Ó
			SetPlayerDefaultReliveInfo( sceneId, SelfTabA[i], "%1", "%1", "%1", sceneId, 39, 140 )
			
			SetMissionFlag(sceneId,SelfTabA[i],x980007_CampFlag,1)
			LuaFnSendSpecificImpactToUnit(sceneId, SelfTabB[i], SelfTabB[i], SelfTabB[i], x980007_Buff_QingLong , 0)	
			--ÇàÁú¹ÛÕ½Ì¨ 2019-11-18 22:14:19 åÐÒ£×Ó
			SetPlayerDefaultReliveInfo( sceneId, SelfTabB[i], "%1", "%1", "%1", sceneId, 160, 65 )		
			
			SetMissionFlag(sceneId,SelfTabB[i],x980007_CampFlag,1)
		end
		InfoA = InfoA..InfoB
		local F1 = format(x980007_RecordCatalog,sceneId)
		local F2 = openfile(F1,"wb")
		if F2 then
			write(F2,InfoA)
			closefile(F2)
		end
		for i=1,3 do
			BeginUICommand( sceneId )
			UICommand_AddInt(sceneId,0)
			UICommand_AddInt(sceneId,600)
			UICommand_AddString(sceneId,InfoA)
			UICommand_AddString(sceneId,nDwA)
			UICommand_AddString(sceneId,nHpA)
			UICommand_AddString(sceneId,nDwB)
			UICommand_AddString(sceneId,nHpB)
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, SelfTabA[i],60000043)
		end
		for i=1,3 do
			BeginUICommand( sceneId )
			UICommand_AddInt(sceneId,0)
			UICommand_AddInt(sceneId,600)
			UICommand_AddString(sceneId,InfoA)
			UICommand_AddString(sceneId,nDwA)
			UICommand_AddString(sceneId,nHpA)
			UICommand_AddString(sceneId,nDwB)
			UICommand_AddString(sceneId,nHpB)
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, SelfTabB[i],60000043)
		end
		LuaFnSetCopySceneData_Param( sceneId, 21,3)
		return
	elseif nGo == 3 then
		for i = 1,3 do
			local F1 = LuaFnHaveImpactOfSpecificDataIndex(sceneId, SelfTabA[i], x980007_Buff01)
			if F1 == 1 then
				LuaFnCancelSpecificImpact(sceneId,SelfTabA[i],x980007_Buff01)
				--È¡ÏûÌØÊâBUFF±£»¤
				LuaFnCancelSpecificImpact(sceneId,SelfTabA[i],x980007_Buff_Protect)
			end
			F1 = LuaFnHaveImpactOfSpecificDataIndex(sceneId, SelfTabB[i], x980007_Buff01)
			if F1 == 1 then
				LuaFnCancelSpecificImpact(sceneId,SelfTabB[i],x980007_Buff01)
				--È¡ÏûÌØÊâBUFF±£»¤
				LuaFnCancelSpecificImpact(sceneId,SelfTabB[i],x980007_Buff_Protect)
			end
		end
		
		LuaFnSetSceneWeather(sceneId, 30, 1000 )
		nMag = "#cFF0000C¤p Long Ð¢ng:#cfff263Tr§n ð¤u B¡t ð¥u!"
		MonsterTalk(sceneId,targetId, "", nMag )
		LuaFnSetCopySceneData_Param( sceneId, 21,4)
		return
	end
	--½áÊø
	local nClose = LuaFnGetCopySceneData_Param( sceneId, 2 )
	if nClose == 1 then
		local nCloseNum = LuaFnGetCopySceneData_Param( sceneId, 3 )
		if nCloseNum == 0 then
			LuaFnSetCopySceneData_Param( sceneId, 3, 1 )
			nMag = "#cFF0000C¤p Long Ð¢ng:#cfff263 Chiªn trß¶ng 10 giây sau s¨ ðóng!"
			MonsterTalk(sceneId,targetId, "", nMag )
			return
		elseif nCloseNum == 1 then
			LuaFnSetCopySceneData_Param( sceneId, 3, 2 )
			nMag = "#cFF0000C¤p Long Ð¢ng:#cfff263 Chiªn trß¶ng 5 giây sau s¨ ðóng!"
			MonsterTalk(sceneId,targetId, "", nMag )
			return
		elseif nCloseNum == 2 then
			for i = 1,3 do
				if LuaFnIsObjValid( sceneId, SelfTabA[i] ) == 1
					and LuaFnIsCanDoScriptLogic( sceneId, SelfTabA[i] ) == 1 then
					--È¡ÏûÌØÊâBUFF±£»¤
					LuaFnCancelSpecificImpact(sceneId,SelfTabA[i],x980007_Buff_Protect)
					LuaFnCancelSpecificImpact(sceneId,SelfTabB[i],x980007_Buff_Protect)
					
					LuaFnCancelSpecificImpact(sceneId,SelfTabA[i],12901)
					LuaFnCancelSpecificImpact(sceneId,SelfTabB[i],12902)
					NewWorld( sceneId, SelfTabA[i], x980007_QuitScene, x980007_QuitPosX,x980007_QuitPosZ )
				end
				if LuaFnIsObjValid( sceneId, SelfTabB[i] ) == 1
					and LuaFnIsCanDoScriptLogic( sceneId, SelfTabB[i] ) == 1 then
					--È¡ÏûÌØÊâBUFF±£»¤
					LuaFnCancelSpecificImpact(sceneId,SelfTabA[i],x980007_Buff_Protect)
					LuaFnCancelSpecificImpact(sceneId,SelfTabB[i],x980007_Buff_Protect)
					
					LuaFnCancelSpecificImpact(sceneId,SelfTabA[i],12901)
					LuaFnCancelSpecificImpact(sceneId,SelfTabB[i],12902)
					NewWorld( sceneId, SelfTabB[i], x980007_QuitScene, x980007_QuitPosX,x980007_QuitPosZ )
				end
			end
			return
		end
		return
	end
	local nJieSuan = LuaFnGetCopySceneData_Param( sceneId, 28 )
	if nJieSuan >= 3 then
		LuaFnSetCopySceneData_Param( sceneId, 2, 1 )
		return
	elseif nJieSuan > 0 then
		local nWin = LuaFnGetCopySceneData_Param( sceneId, 29 )
		local Lv1 = LuaFnGetCopySceneData_Param( sceneId, 19 )
		local Lv2 = LuaFnGetCopySceneData_Param( sceneId, 20 )
		local Par = abs(Lv1-Lv2)
		local IsOk = 0
		if nWin == 1 then
			IsOk = x980007_ComputeResult(sceneId,GuidTabA,GuidTabB,GuidTabB,Par)
		elseif nWin == 2 then
			IsOk = x980007_ComputeResult(sceneId,GuidTabB,GuidTabA,GuidTabA,Par)
		end
		if IsOk > 0 then
			LuaFnSetCopySceneData_Param( sceneId, 2, 1 )
			return
		else
			LuaFnSetCopySceneData_Param( sceneId, 28, nJieSuan+1 )
			return
		end
		return
	end
	local nTeamNumberA,nTeamNumberB = 0,0
	--»ñÈ¡Ã¿·½¶ÓÎé»òÕßµÄÈË
	for i =1,3 do
		--Ð´·¨¸ü¸Ä£¬ÔÚobjËÀÍöºó£¬ÖìÈ¸¡¢ÇàÁúBUFF»áµôÂä£¬ÒÔ´Ë×÷ÎªÒÀ¾Ý
		local nBuffID = LuaFnHaveImpactOfSpecificDataIndex(sceneId, SelfTabA[i], x980007_Buff_ZhuQue)
		if nBuffID == 1 then
			nTeamNumberA = nTeamNumberA + 1
		else
			--·Åµ½¹ÛÕ½Çø
--			SetPos(sceneId, SelfTabA[i], 39, 140)
			LuaFnSendSpecificImpactToUnit( sceneId, SelfTabA[i], SelfTabA[i], SelfTabA[i], x980007_Buff_Protect, 0 ) --¸ø±£»¤BUFF
		end
		
		nBuffID = LuaFnHaveImpactOfSpecificDataIndex(sceneId, SelfTabB[i], x980007_Buff_QingLong)
		if nBuffID == 1 then
			nTeamNumberB = nTeamNumberB + 1
		else
			--·Åµ½¹ÛÕ½Çø
--			SetPos(sceneId, SelfTabB[i], 160, 65)
			LuaFnSendSpecificImpactToUnit( sceneId, SelfTabB[i], SelfTabB[i], SelfTabB[i], x980007_Buff_Protect, 0 ) ----¸ø±£»¤BUFF
		end
	end
	
	local nCurrentTime = LuaFnGetCurrentTime()
	local nCurrentTime_Old = LuaFnGetCopySceneData_Param( sceneId, 15 )
	local nWinnerNum = 0
	if nTeamNumberA > 0 and nTeamNumberB == 0 then
		nWinnerNum = 1
	elseif nTeamNumberA == 0 and nTeamNumberB > 0 then
		nWinnerNum = 2
	elseif nCurrentTime > nCurrentTime_Old then		--ÈËÊý
		if nTeamNumberA > nTeamNumberB then
			nWinnerNum = 1
		elseif nTeamNumberA < nTeamNumberB then
			nWinnerNum = 2
		end
		if nWinnerNum == 0 then				--Ê×É±
			nWinnerNum = LuaFnGetCopySceneData_Param( sceneId, 16 )
--			nMag = "%s³É¹¦»÷É±ÁË¶ÔÊÖ£¬Îª%s¶ÓÎé»ñµÃÁËÊ×É±£¡"
--			MonsterTalk(sceneId,targetId, "", nMag )
		end
		if nWinnerNum == 0 then				--ÆÀ·Ö
			MonsterTalk(sceneId,targetId, "", "#{SCGZ_180816_59}" )
			local Apf = LuaFnGetCopySceneData_Param( sceneId, 17 )
			local Bpf = LuaFnGetCopySceneData_Param( sceneId, 18 )
			if Apf > Bpf then
				nWinnerNum = 1
			elseif Apf < Bpf then
				nWinnerNum = 2
			else
				nWinnerNum = random(2)-----emmm...ÕâÃ´¶à²½»¹ÊÇÆ½¾ÖÄÇÕæÄæÌìÁË,ÏµÍ³²åÊÖ!!!
			end
		end
	end
	if nWinnerNum > 0 then
		LuaFnSetCopySceneData_Param( sceneId, 28,1 )
		LuaFnSetCopySceneData_Param( sceneId, 29,nWinnerNum )
		x980007_UpdateOver( sceneId, SelfTabA,SelfTabB,nWinnerNum )
		MonsterTalk(sceneId,targetId, "", "#cFF0000C¤p Long Ð¢ng:#cfff263 Chiªn ð¤u Kªt thúc, Chu¦n b¸ tính toán, ngß¶i th¡ng Ch¾ Tñ ti®n r¶i cänh, ngß¶i thua Tùy ý!" )
		return
	end
	x980007_RefreshClientLayout( sceneId, SelfTabA,SelfTabB )
end			
--===================================================
--½áËãÍæ¼ÒÊý¾Ý
-- »ù´¡·Ö  ÎÞÂÛÊ¤°Ü¾ùµÃ 10
-- Á¬Ê¤ 15  20  25  30  35  ×î¸ßÁ¬Ê¤5   ¼´µÚÒ»³¡ Ó®µÃ 25·Ö
-- ÐÇ¼¶²î¼Ó·Ö   µÍÐÇ¼Ó·Ö
-- 0-5ÐÇ ²»¼Ó·Ö
-- 6-10ÐÇ ¼Ó3·Ö
-- 11-13ÐÇ ¼Ó6·Ö
-- 14-16ÐÇ ¼Ó9·Ö
-- 17-19ÐÇ ¼Ó11·Ö
-- 20-22ÐÇ ¼Ó13·Ö
-- 23-25ÐÇ ¼Ó14·Ö
-- 26ÐÇÒÔÉÏ ¼Ó15·Ö

--===================================================	
function x980007_ComputeResult(sceneId,TabOne,TabTwo,GuildTwo,Par)
	if not TabOne or not TabTwo or not Par or not GuildTwo then 
		return 0 
	end
	local nObjITabA,nObjITabB = {},{}
	for i = 1,3 do
		nObjITabA[i] = LuaFnGuid2ObjId(sceneId,TabOne[i])
		nObjITabB[i] = LuaFnGuid2ObjId(sceneId,TabTwo[i])
	end
	local nWinerScore,nSw3GapScore = 10,0
	if Par > 25 then
		nSw3GapScore = 15
		nWinerScore = nWinerScore + nSw3GapScore
	elseif Par > 22 then
		nSw3GapScore = 14
		nWinerScore = nWinerScore + nSw3GapScore
	elseif Par > 19 then
		nSw3GapScore = 13
		nWinerScore = nWinerScore + nSw3GapScore
	elseif Par > 16 then
		nSw3GapScore = 11
		nWinerScore = nWinerScore + nSw3GapScore
	elseif Par > 13 then
		nSw3GapScore = 9
		nWinerScore = nWinerScore + nSw3GapScore
	elseif Par > 10 then
		nSw3GapScore = 6
		nWinerScore = nWinerScore + nSw3GapScore
	elseif Par > 5 then
		nSw3GapScore = 3
		nWinerScore = nWinerScore + nSw3GapScore
	end
	local NameTab,nNum = x980007_GetNameTable(sceneId)
	if nNum ~= 6 then 
		return 0 
	end
	--µÚÒ»²¿·Ö´¦Àí
	for i = 1,3 do
		--AddGlobalCountNews( sceneId,"ComputeResult nObjITabA[i] "..nObjITabA[i]) --DEBUG
		local nWinerScore_Self = nWinerScore
		local nNowGoingWin = GetMissionDataEx(sceneId,nObjITabA[i],MD_SJTX_NOW_GOING_WINCOUNT)
		local nSeasonConWinCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"SeasonConWinCnt")--±¾Èü¼¾Á¬Ê¤´ÎÊý
		local nCurWeekTotalCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"CurWeekTotalCnt")--±¾ÖÜ
		local nSeasonPartCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"SeasonPartCnt" )--Èü¼¾
		local nSeasonWinCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"SeasonWinCnt" ) --Èü¼¾Ê¤Àû´ÎÊý
		local nDuanWeiScore = GetMissionData(sceneId,nObjITabA[i],SJTX_WUYUZHI) --ÎäÓþÖµ
		local nDaibi = GetMissionData(sceneId,nObjITabA[i],SJTX_DAIBI)
		local nCuruanWei1 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"CuruanWei1")
		local nCuruanWei2 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"CuruanWei2")
		local nCuruanWei3 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabA[i],"CuruanWei3")
		local nFinalCWID = CallScriptFunction(980000, "LuaFnGetCuruanWeiID",sceneId,nCuruanWei1,nCuruanWei2,nCuruanWei3)--µ±Ç°µÈ¼¶¶Î
		
		nNowGoingWin = nNowGoingWin + 1
		if nNowGoingWin > nSeasonConWinCnt then --Í¬²½ÀúÊ·¼ÇÂ¼
			nSeasonConWinCnt = nNowGoingWin
		end
		nCurWeekTotalCnt = nCurWeekTotalCnt + 1 --±¾ÖÜ²ÎÓë´ÎÊý
		nSeasonPartCnt = nSeasonPartCnt + 1 --Èü¼¾²ÎÓë´ÎÊý
		nSeasonWinCnt = nSeasonWinCnt + 1 --Ê¤Àû´ÎÊýÔö¼Ó
		--·ÖÊýÔÙ¼ÆËã
		local nOnGoingWin = 0
		if nSeasonConWinCnt > 4 then
			nOnGoingWin = 35
			nWinerScore_Self = nWinerScore_Self + nOnGoingWin
		elseif nSeasonConWinCnt > 3 then
			nOnGoingWin = 30
			nWinerScore_Self = nWinerScore_Self + nOnGoingWin
		elseif nSeasonConWinCnt > 2 then
			nOnGoingWin = 25
			nWinerScore_Self = nWinerScore_Self + nOnGoingWin
		elseif nSeasonConWinCnt > 1 then
			nOnGoingWin = 20
			nWinerScore_Self = nWinerScore_Self + nOnGoingWin
		elseif nSeasonConWinCnt > 0 then
			nOnGoingWin = 15
			nWinerScore_Self = nWinerScore_Self + nOnGoingWin
		end
		--nWinerScore_Self
		--Ãû½£±Ò½áËã²¿·Ö
		local nSW,nWm = 300,1500
		if nFinalCWID < 55 then
			local nCuruanLevel = x980007_BW_Match_End_Info[nFinalCWID]
			nSW = nCuruanLevel.Sw
			nWm = nCuruanLevel.Wm
		else
			local nWeekMJB = GetMissionDataEx(sceneId,nObjITabA[i],MD_SJTX_WEEK_MJB)
			local nResultMJB = x980007_MaxMjb - nWeekMJB
			if nResultMJB > 0 then
				if nResultMJB > x980007_MaxMJB_Count then
					nDaibi = nDaibi + x980007_MaxMJB_Count
					nWeekMJB = nWeekMJB + x980007_MaxMJB_Count
				else
					nDaibi = nDaibi + nResultMJB
					nWeekMJB = nWeekMJB + nResultMJB
				end
			end
			SetMissionDataEx(sceneId,nObjITabA[i],MD_SJTX_WEEK_MJB,nWeekMJB) --±¾ÖÜÃû½£±Ò½áËã
			SetMissionData(sceneId,nObjITabA[i],SJTX_DAIBI,nDaibi)
		end
		--¶ÎÎ»Éý½µ
		nDuanWeiScore = nDuanWeiScore + nWinerScore_Self
		if nDuanWeiScore >= nWm then
			CallScriptFunction(980000, "LuaFnSetCuruanWeiID", sceneId, nObjITabA[i],1)--¶ÎÎ»µÈ¼¶ÉýÒ»¼¶¡¾°üº¬ÀúÊ·¶ÎÎ»µ÷Õû¡¿
			nDuanWeiScore = nDuanWeiScore - nSW
		end
		--Êý¾Ý±£´æ
		SetMissionDataEx(sceneId,nObjITabA[i],MD_SJTX_NOW_GOING_WINCOUNT,nNowGoingWin)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabA[i],"SeasonConWinCnt",nSeasonConWinCnt)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabA[i],"CurWeekTotalCnt",nCurWeekTotalCnt)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabA[i],"SeasonPartCnt",nSeasonPartCnt)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabA[i],"SeasonWinCnt",nSeasonWinCnt)
		SetMissionData(sceneId,nObjITabA[i],SJTX_WUYUZHI,nDuanWeiScore) --ÎäÓþÖµ
		--·¢ËÍ¿Í»§¶Ë½áËãÍ¨Öª	
		BeginUICommand( sceneId )
			UICommand_AddInt(sceneId,0) --0Ê¤Àû 1¹Ò²Ê 
			UICommand_AddInt(sceneId,0) --Ô­À´µÄ×î´óÎäÓþÖµ
			UICommand_AddInt(sceneId,nCuruanWei1)--Ô­À´µÄL1
			UICommand_AddInt(sceneId,nCuruanWei2)--Ô­À´µÄL2
			UICommand_AddInt(sceneId,nCuruanWei3)--Ô­À´µÄÐÇÐÇ	
			UICommand_AddInt(sceneId,10)--»ù´¡·ÖÊý
			UICommand_AddInt(sceneId,0)--¶ªÊ§µÄ·ÖÊý
			UICommand_AddInt(sceneId,nSw3GapScore)--ÔâÓöÇ¿µÐ
			UICommand_AddInt(sceneId,nOnGoingWin)--Á¬Ê¤¼Ó·Ö
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, nObjITabA[i],2019052201)
	end
	--µÚ¶þ¸ö²¿·Ö
	for i = 1,3 do
--		AddGlobalCountNews( sceneId,"ComputeResult sceneId "..sceneId) --DEBUG
		
		local nNowGoingWin = GetMissionDataEx(sceneId,nObjITabB[i],MD_SJTX_NOW_GOING_WINCOUNT)
		local nSeasonConWinCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"SeasonConWinCnt")--±¾Èü¼¾Á¬Ê¤´ÎÊý
		local nCurWeekTotalCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"CurWeekTotalCnt")--±¾ÖÜ
		local nSeasonPartCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"SeasonPartCnt" )--Èü¼¾
		local nSeasonWinCnt = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"SeasonWinCnt" ) --Èü¼¾Ê¤Àû´ÎÊý
		local nDuanWeiScore = GetMissionData(sceneId,nObjITabB[i],SJTX_WUYUZHI) --ÎäÓþÖµ
--		local nDaibi = GetMissionData(sceneId,nObjITabB[i],SJTX_DAIBI)
		--
		local nCuruanWei1 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"CuruanWei1")
		local nCuruanWei2 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"CuruanWei2")
		local nCuruanWei3 = CallScriptFunction(980000, "Lua_GetXbwData", sceneId, nObjITabB[i],"CuruanWei3")
		local nFinalCWID = CallScriptFunction(980000, "LuaFnGetCuruanWeiID",sceneId,nCuruanWei1,nCuruanWei2,nCuruanWei3)--µ±Ç°µÈ¼¶¶Î
--		AddGlobalCountNews( sceneId,"ComputeResult nCuruanWei1 "..nCuruanWei1) --DEBUG
		
		nDuanWeiScore = nDuanWeiScore + 10 --ÎäÓþÖµµ÷Õû
		nCurWeekTotalCnt = nCurWeekTotalCnt + 1
		nSeasonPartCnt = nSeasonPartCnt + 1
		local nSW,nWm = 300,1500
		if nFinalCWID < 55 then
			local nCuruanLevel = x980007_BW_Match_End_Info[nFinalCWID]
			nSW = nCuruanLevel.Sw
			nWm = nCuruanLevel.Wm
		end
		--ÆäËûÐÅÏ¢½áËã 
		if nFinalCWID < 14 then --Ìý½£¶ÎÎ»±£»¤»úÖÆ
			if nDuanWeiScore >= nWm then --Éý¶Î
				--nFinalCWID = nFinalCWID + 1
				CallScriptFunction(980000, "LuaFnSetCuruanWeiID", sceneId, nObjITabB[i],1)--¶ÎÎ»µÈ¼¶ÉýÒ»¼¶¡¾°üº¬ÀúÊ·¶ÎÎ»µ÷Õû¡¿
				nDuanWeiScore = nDuanWeiScore - nSW
			end
			--ÀúÊ·×î¸ß¶ÎÎ»µ÷Õû
		else
			if nDuanWeiScore >= nSW then
				nDuanWeiScore = nDuanWeiScore - nSW
			else
				--nFinalCWID = nFinalCWID - 1 --µô¶ÎÁË
				CallScriptFunction(980000, "LuaFnSetCuruanWeiID", sceneId, nObjITabB[i],-1)--¶ÎÎ»µÈ¼¶ÉýÒ»¼¶¡¾°üº¬ÀúÊ·¶ÎÎ»µ÷Õû¡¿
			end
			--ÀúÊ·×î¸ß¶ÎÎ»µ÷Õû
		end
		--Êý¾Ý±£´æ
		SetMissionDataEx(sceneId,nObjITabB[i],MD_SJTX_NOW_GOING_WINCOUNT,nNowGoingWin)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabB[i],"SeasonConWinCnt",nSeasonConWinCnt)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabB[i],"CurWeekTotalCnt",nCurWeekTotalCnt)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabB[i],"SeasonPartCnt",nSeasonPartCnt)
		CallScriptFunction(980000, "Lua_SetXbwData", sceneId, nObjITabB[i],"SeasonWinCnt",nSeasonWinCnt)
		SetMissionData(sceneId,nObjITabB[i],SJTX_WUYUZHI,nDuanWeiScore) --ÎäÓþÖµ
--		SetMissionData(sceneId,nObjITabB[i],SJTX_DAIBI,nDaibi)
		--·¢ËÍ¿Í»§¶Ë½áËãÍ¨Öª
		BeginUICommand( sceneId )
			UICommand_AddInt(sceneId,1) --0Ê¤Àû 1¹Ò²Ê 
			UICommand_AddInt(sceneId,0) --Ô­À´µÄ×î´óÎäÓþÖµ
			UICommand_AddInt(sceneId,nCuruanWei1)--Ô­À´µÄL1
			UICommand_AddInt(sceneId,nCuruanWei2)--Ô­À´µÄL2
			UICommand_AddInt(sceneId,nCuruanWei3)--Ô­À´µÄÐÇÐÇ	
			UICommand_AddInt(sceneId,10)--»ù´¡·ÖÊý
			UICommand_AddInt(sceneId,0)--¶ªÊ§µÄ·ÖÊý
			UICommand_AddInt(sceneId,0)--ÔâÓöÇ¿µÐ
			UICommand_AddInt(sceneId,0)--Á¬Ê¤¼Ó·Ö
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, nObjITabB[i],2019052201)
		--ÅÅÐÐ°ñ¸üÐÂ
		if nFinalCWID > 54 then
			local nListData =""..nObjITabA[i].."\t"
			local nGUID = NameTab[tostring(nObjITabA[i])]
			if nGUID then
				local nSl = floor((nSeasonWinCnt/nSeasonPartCnt)*100)
				nListData = nListData..nGUID[3].."\t"..nFinalCWID.."\t"..nGUID[1].."\t"..nGUID[1].."\t"..nSeasonWinCnt.."\t"..nSl
				x980007_SetList(sceneId,nListData,nObjITabA[i],nFinalCWID)
			end
		end
	end
	return 1
end
--===================================================
--Ë¢ÐÂÅÅÐÐ°ñ
--===================================================
--ÅÅÃû Éí·ÝÖ¤ ½ÇÉ«Ãû ÀúÊ·¶ÎÎ» µÈ¼¶ ÃÅÅÉ ÀÛ¼ÆÊ¤³¡ Ê¤ÂÊ
function x980007_SetList(sceneId,MyInfo,IdCard,MyDw)
	local ListTab1 = {nil,nil,nil,nil,nil,nil,nil,nil,nil,nil}
	local ListTab2 = {nil,nil,nil,nil,nil,nil,nil,nil,nil,nil}
	local ListTab3 = {nil,nil,nil,nil,nil,nil,nil,nil,nil,nil}
	local Fa
	local Fb = 0
	local Tsx = "(%d+)\t.+\t(%d+)\t%d+\t%d+\t%d+\t%d+"
	local List = openfile(x980007_CuruanList,"r")
	if List then
		for i = 1,10 do
			Fa = read(List,"*l")
			if Fa then
				local _,_,Fc,Fd = strfind(Fa,Tsx)
				if Fd then
					Fb = Fb+1
					ListTab1[Fb] = Fa
					ListTab2[Fb] = tonumber(Fc)
					ListTab3[Fb] = tonumber(Fd)
				else
					break
				end
			else
				break
			end
		end
		closefile(List)
	end
	local Fag,Fag1,Fag2 = 0,0,0
	if Fb == 10 then
		for i=1,10 do
			if ListTab2[i] == IdCard then
				if MyDw > ListTab3[i] then
					tremove(ListTab1,i)
					tremove(ListTab3,i)
					Fag = 1
				elseif MyDw ==  ListTab3[i] then
					ListTab1[i] = MyInfo
					Fag = 2
				else
					Fag = 3
				end
				break
			end
		end
		if Fag == 0 or Fag == 1 then
			local Fe = 10-Fag
			for i=1,Fe do
				if ListTab3[i] < MyDw then
					tinsert(ListTab1,i,MyInfo)
					Fag1 = 1
					break
				end
			end
			if Fag1 == 1 then
				local New = ""
				local nNil = "0\t0\t0\t0\t0\t0\t0\n"
				for i = 1,10 do
					if ListTab1[i] then
						New = New..ListTab1[i].."\n"
					else
						New = New..nNil
					end
				end
				List = openfile(x980007_CuruanList,"wb")
				if List then
					write(List,New)
					closefile(List)
				end
			end
		elseif Fag == 2 then
			local New = ""
			local nNil = "0\t0\t0\t0\t0\t0\t0\n"
			for i = 1,10 do
				if ListTab1[i] then
					New = New..ListTab1[i].."\n"
				else
					New = New..nNil
				end
			end
			List = openfile(x980007_CuruanList,"wb")
			if List then
				write(List,New)
				closefile(List)
			end
		end
	end
end
--===================================================
--»ñÈ¡Í¬³¡Íæ¼ÒÐÕÃûÐÅÏ¢
--===================================================
function x980007_GetNameTable(sceneId)
	local nNameTable = {}
	local nNum = 0
	local nHand = openfile(format(x980007_RecordCatalog,sceneId),"r")
	if nHand then
		for i = 1,6 do
			local nLineData = read(nHand,"*l")
			if nLineData then
				local _,_,nIndex,nName_1,nName_2,nName_3 = strfind(nLineData,"(%d+)\t(%d+)\t(%d+)\t%d+\t(.+)")
				if nName_1 then
					nNameTable[nIndex] = {nName_1,nName_2,nName_3}
					nNum = nNum + 1
				else
					break
				end
			else
				break
			end
		end
		closefile(nHand)
	end
	return nNameTable,nNum
end
--===================================================
--Ë¢ÐÂ¿Í»§¶ËÊý¾ÝÏÔÊ¾
--===================================================
function x980007_RefreshClientLayout( sceneId, SelfTabA,SelfTabB )
	local InfoA
	local nHand = openfile(format(x980007_RecordCatalog,sceneId),"r")
	if nHand then
		InfoA = read(nHand,"*a")
		closefile(nHand)
	end
	if InfoA and InfoA ~= "" then
		local First = LuaFnGetCopySceneData_Param( sceneId, 16)
		local nDwA,nDwB,nHpA,nHpB = "","","",""
		for i=1,3 do
			local Fa = LuaFnGetCopySceneData_Param( sceneId, i+21)
			nDwA = nDwA..Fa..","
			local Fb = LuaFnGetCopySceneData_Param( sceneId, i+24)
			nDwB = nDwB..Fb..","
			if LuaFnIsObjValid( sceneId, SelfTabA[i] ) == 1
				and LuaFnIsCanDoScriptLogic( sceneId, SelfTabA[i] ) == 1 then
				nHpA = nHpA..GetHp( sceneId, SelfTabA[i])..","
			else
				nHpA = nHpA.."0,"
			end
			if LuaFnIsObjValid( sceneId, SelfTabB[i] ) == 1
				and LuaFnIsCanDoScriptLogic( sceneId, SelfTabB[i] ) == 1 then
				nHpB = nHpB..GetHp( sceneId, SelfTabB[i])..","
			else
				nHpB = nHpB.."0,"
			end
		end
		for i =1,3 do
			if LuaFnIsObjValid( sceneId, SelfTabA[i] ) == 1
				and LuaFnIsCanDoScriptLogic( sceneId, SelfTabA[i] ) == 1 then
				BeginUICommand( sceneId )
				UICommand_AddInt(sceneId,First)
				UICommand_AddInt(sceneId,9999)
				UICommand_AddString(sceneId,InfoA)
				UICommand_AddString(sceneId,nDwA)
				UICommand_AddString(sceneId,nHpA)
				UICommand_AddString(sceneId,nDwB)
				UICommand_AddString(sceneId,nHpB)
				EndUICommand( sceneId )
				DispatchUICommand( sceneId, SelfTabA[i],60000043)
			end
		end
		for i = 1,3 do
			if LuaFnIsObjValid( sceneId, SelfTabB[i] ) == 1
				and LuaFnIsCanDoScriptLogic( sceneId, SelfTabB[i] ) == 1 then
				BeginUICommand( sceneId )
				UICommand_AddInt(sceneId,First)
				UICommand_AddInt(sceneId,9999)
				UICommand_AddString(sceneId,InfoA)
				UICommand_AddString(sceneId,nDwA)
				UICommand_AddString(sceneId,nHpA)
				UICommand_AddString(sceneId,nDwB)
				UICommand_AddString(sceneId,nHpB)
				EndUICommand( sceneId )
				DispatchUICommand( sceneId, SelfTabB[i],60000043)
			end
		end
	end
end
--===================================================
--Ë¢ÐÂ¿Í»§¶Ë±ÈÈü½á¹û
--===================================================
function x980007_UpdateOver( sceneId, SelfTabA,SelfTabB,Par )
	local InfoA
	local F1 = format(x980007_RecordCatalog,sceneId)
	local F2 = openfile(F1,"r")
	if F2 then
		InfoA = read(F2,"*a")
		closefile(F2)
	end
	if InfoA and InfoA ~= "" then
		local First = LuaFnGetCopySceneData_Param( sceneId, 16)
		local nDwA,nDwB = "",""
		for i=1,3 do
			local Fa = LuaFnGetCopySceneData_Param( sceneId, i+21)
			nDwA = nDwA..Fa..","
			local Fb = LuaFnGetCopySceneData_Param( sceneId, i+24)
			nDwB = nDwB..Fb..","
		end
		for i=1,3 do
			if LuaFnIsObjValid( sceneId, SelfTabA[i] ) == 1
				and LuaFnIsCanDoScriptLogic( sceneId, SelfTabA[i] ) == 1 then
				BeginUICommand( sceneId )
				UICommand_AddInt(sceneId,First)
				UICommand_AddInt(sceneId,Par)
				UICommand_AddString(sceneId,InfoA)
				UICommand_AddString(sceneId,nDwA)
				UICommand_AddString(sceneId,nDwB)
				EndUICommand( sceneId )
				DispatchUICommand( sceneId, SelfTabA[i],60000044)
			end
		end
		for i=1,3 do
			if LuaFnIsObjValid( sceneId, SelfTabB[i] ) == 1
				and LuaFnIsCanDoScriptLogic( sceneId, SelfTabB[i] ) == 1 then
				BeginUICommand( sceneId )
				UICommand_AddInt(sceneId,First)
				UICommand_AddInt(sceneId,9999)
				UICommand_AddString(sceneId,InfoA)
				UICommand_AddString(sceneId,nDwA)
				UICommand_AddString(sceneId,nDwB)
				EndUICommand( sceneId )
				DispatchUICommand( sceneId, SelfTabB[i],60000044)
			end
		end
	end
end
	
