--ÀÅ‹Ö¸£µØ¸±±¾ À§ÄÑÄ£Ê½....   ____¡¢ºÇºÇ  ÐÞ¸´
--½Å±¾ºÅ
x893084_g_ScriptId = 893084
x893084_g_CopySceneType = FUBEN_LANGHUAN--¸±±¾ÀàÐÍ£¬¶¨ÒåÔÚScriptGlobal.luaÀïÃæ
x893084_g_TickTime		= 1				--»Øµ÷½Å±¾µÄÊ±ÖÓÊ±¼ä£¨µ¥Î»£ºÃë/´Î£©
x893084_g_NoUserTime	= 10			--¸±±¾ÖÐÃ»ÓÐÈËºó¿ÉÒÔ¼ÌÐø±£´æµÄÊ±¼ä£¨µ¥Î»£ºÃë£©
x893084_g_Fuben_X		= 66			--½øÈë¸±±¾µÄÎ»ÖÃX
x893084_g_Fuben_Z		= 57			--½øÈë¸±±¾µÄÎ»ÖÃZ
x893084_g_FuBenTime		= 1*60*60		--¸±±¾¹Ø±ÕÊ±¼ä....
--BOSS±í....
x893084_g_BOSSList =
{--¡¾BUG 96¡¿ÐÞÕý¹ÖÎïID 
	["JiuMoZhi_NPC1"]	= { DataID=44170, Title="", posX=140, posY=62, Dir=0, BaseAI=21, AIScript=242, ScriptID=893084},
	["JiuMoZhi_NPC2"]	= { DataID=44171, Title="", posX=212, posY=119, Dir=0, BaseAI=21, AIScript=242, ScriptID=893084},
	["JiuMoZhi_NPC3"]	= { DataID=44173, Title="", posX=181, posY=208, Dir=0, BaseAI=12, AIScript=242, ScriptID=893084},
	["JiuMoZhi_NPC4"]	= { DataID=44174, Title="", posX=83, posY=181, Dir=0, BaseAI=21, AIScript=242, ScriptID=893084},

}


--³¡¾°±äÁ¿Ë÷Òý....ÊÇ·ñ¿ÉÒÔÌôÕ½Ä³¸öBOSSµÄ±ê¼Ç....
-- 0=²»ÄÜÌôÕ½ 1=¿ÉÒÔÌôÕ½ 2=ÒÑ¾­ÌôÕ½¹ýÁË
x893084_g_IDX_BattleFlag_JiuMoZhi		= 8  --ÌôÕ½±ê¼Ç

x893084_g_IDX_BattleFlag_MuRongFu		= 10
x893084_g_IDX_BattleFlag_Shuangzi		= 11
x893084_g_IDX_BattleFlag_DingChunQiu	= 12
x893084_g_IDX_FuBenOpenTime		= 13	--¸±±¾½¨Á¢µÄÊ±¼ä....
x893084_g_IDX_FuBenLifeStep		= 14	--¸±±¾ÉúÃüÆÚµÄstep....(°üÀ¨½¨Á¢NPC....¹Ø±Õµ¹¼ÆÊ±ÌáÊ¾....)
--³¡¾°±äÁ¿Ë÷Òý....Í¨ÓÃµÄçÎç¿·å¼ÆÊ±Æ÷....Ö÷ÒªÓÃÓÚ¼¤»îBOSSÕ½¶·....
x893084_g_IDX_PMFTimerStep		= 15
x893084_g_IDX_PMFTimerScriptID	= 16
--³¡¾°±äÁ¿Ë÷Òý....ÎÚÀÏ´óËÀÍöµÄ¼ÆÊ±Æ÷....ÓÃÓÚ´¦ÀíËÀÍöÂß¼­....
x893084_g_IDX_MuRongFuDieStep			= 17
x893084_g_IDX_MuRongFuDieScriptID		= 18

x893084_g_IDX_MuRongFuDiePosX			= 19 
x893084_g_IDX_MuRongFuDiePosY			= 20
--**********************************
--ÈÎÎñÈë¿Úº¯Êý....
--**********************************
function x893084_OnDefaultEvent( sceneId, selfId, targetId )
BeginEvent(sceneId)
AddNumText( sceneId, x893084_g_ScriptId, "B¡t ð¥u khiêu chiªn",6 ,7  )
EndEvent(sceneId)
DispatchEventList(sceneId,selfId,targetId)
end
function x893084_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 7 then
		--ÊÇ²»ÊÇ¶Ó³¤....
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		BeginEvent(sceneId)
			AddText( sceneId, "#{PMF_20080521_07}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	
	end	
		if  GetUnitReputationID(sceneId,targetId,targetId) ~= 8 then
         BeginEvent( sceneId ) 
	     AddText( sceneId, "#GÐµi ngû Ðã B¡t ð¥u Chiªn ð¤u , Vui lòng Không nên L£p lÕi Quét quái!" )
         EndEvent( sceneId )
         DispatchEventList( sceneId, selfId, targetId )
		return 
		end		
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_BattleFlag_JiuMoZhi, 1 )	
	x893084_TipAllHuman( sceneId, "B¡t ð¥u Chiªn ð¤u" )
	 SetUnitReputationID(sceneId, targetId, targetId, 28)
	SetNPCAIType(sceneId, targetId,27)	
	--¹Ø±ÕNPC¶Ô»°´°¿Ú....
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)	
	return 0
	end 	
	--¼ì²âÊÇ·ñ¿ÉÒÔ½øÈë¸±±¾....
	local ret, msg = x893084_CheckCanEnter( sceneId, selfId, targetId )
	if 1 ~= ret then
		BeginEvent(sceneId)
		AddText(sceneId,msg)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end

	--¹Ø±ÕNPC¶Ô»°´°¿Ú....
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)

	x893084_MakeCopyScene( sceneId, selfId )
	
	
end	

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x893084_OnEnumerate( sceneId, selfId, targetId )
	AddNumText( sceneId, x893084_g_ScriptId, "#GLang Hoàn Phúc Ð¸a D­", 10, 1 )
end

--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔ½øÈë´Ë¸±±¾....
--**********************************
function x893084_CheckCanEnter( sceneId, selfId, targetId )

	--ÊÇ·ñÓÐ¶ÓÎé....
	if LuaFnHasTeam(sceneId,selfId) ~= 1 then
		return 0, "#{PMF_20080521_02}"
	end

	--ÊÇ²»ÊÇ¶Ó³¤....
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		return 0, "#{PMF_20080521_03}"
	end	
	--ÈËÊýÊÇ·ñ¹»....
	if GetTeamSize(sceneId,selfId) < 1 then
		return 0, "#{PMF_20080521_04}"
	end

	--ÊÇ·ñ¶¼ÔÚ¸½½ü....
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	if GetTeamSize(sceneId,selfId) ~= NearTeamSize then
		return 0, "#{PMF_20080521_05}"
	end

	local Humanlist = {}
	local nHumanNum = 0

	--ÊÇ·ñÓÐÈË²»¹»90¼¶....
	for i=0, NearTeamSize-1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if GetLevel( sceneId, PlayerId ) < 90 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end
	end

	if nHumanNum > 0 then

		local msg = "    Trong ðµi ngû "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " nhö h½n c¤p 90"
		return 0, msg

	end


	--ÊÇ·ñÓÐÈË½ñÌì×ö¹ý10´ÎÁË....
	nHumanNum = 0
	local CurDayTime = GetDayTime()
	for i=0, NearTeamSize-1 do

		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		local lastTime = GetMissionData( sceneId, PlayerId, MD_50WAN_TIME_INFO )
		local lastDayTime = floor( lastTime / 100 )
		local lastDayCount = mod( lastTime, 100 )
	
		if CurDayTime > lastDayTime then
			lastDayTime = CurDayTime
			lastDayCount = 0
		end

		if lastDayCount >= 10 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end

	end

	if nHumanNum > 0 then

		local msg = "    "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " Hôm nay Ðã Khiêu chiªn quá 10 L¥n Lang hoàn Phó bän."
		return 0, msg

	end
	return 1,msg

end

--**********************************
--´´½¨¸±±¾....
--**********************************
function x893084_MakeCopyScene( sceneId, selfId )
	local x = 0
	local z = 0
	x,z = LuaFnGetWorldPos(sceneId,selfId)
	leaderguid=LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, "langhuanfudi.nav")
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid)
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, x893084_g_NoUserTime*1000)
	LuaFnSetCopySceneData_Timer(sceneId, x893084_g_TickTime*1000)
	LuaFnSetCopySceneData_Param(sceneId, 0, x893084_g_CopySceneType)  --¸±±¾ÀàÐÍ
	LuaFnSetCopySceneData_Param(sceneId, 1, x893084_g_ScriptId)  --½Å±¾ºÅ
	LuaFnSetCopySceneData_Param(sceneId, 2, 0)
	LuaFnSetCopySceneData_Param(sceneId, 3, sceneId) --½øÈëµÄ³¡¾°
	LuaFnSetCopySceneData_Param(sceneId, 4, x)       --½øÈëµÄx×ø±ê
	LuaFnSetCopySceneData_Param(sceneId, 5, z)       --½øÈëµÄy×ø±ê
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId))  --¶ÓÎéid
	LuaFnSetCopySceneData_Param(sceneId, 7, 0)  
	for i=8, 31 do
		LuaFnSetCopySceneData_Param(sceneId, i, 0)
	end
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_BattleFlag_JiuMoZhi, 0 )  --ÌôÕ½±ê¼Ç 8 

	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_BattleFlag_MuRongFu, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_BattleFlag_Shuangzi, 0 )
	
	
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_BattleFlag_DingChunQiu, 0 )

	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenOpenTime, LuaFnGetCurrentTime() )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 0 )

	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerStep, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerScriptID, -1 )

	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieStep, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieScriptID, -1 )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosX, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosY, 0 )

	LuaFnSetSceneLoad_Area( sceneId, "langhuanfudi_area.ini" )
	LuaFnSetSceneLoad_Monster( sceneId, "langhuanfudi_monster.ini" )

	local bRetSceneID = LuaFnCreateCopyScene(sceneId)
	BeginEvent(sceneId)
		if bRetSceneID>0 then
			AddText(sceneId,"TÕo phó bän Thành công!");
		else
			AddText(sceneId,"Phó bän S¯ lßþng Ðã ðÕt Gi¾i hÕn, Vui lòng Ch¶ mµt chút ThØ lÕi!");
		end
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)

end

--**********************************
--¸±±¾ÊÂ¼þ....
--**********************************
function x893084_OnCopySceneReady( sceneId, destsceneId )
	--½øÈë¸±±¾µÄ¹æÔò
	-- 1£¬Èç¹ûÕâ¸öÍæ¼ÒÃ»ÓÐ×é¶Ó£¬¾Í´«ËÍÕâ¸öÍæ¼Ò×Ô¼º½øÈë¸±±¾
	-- 2, Èç¹ûÍæ¼ÒÓÐ¶ÓÎé£¬µ«ÊÇÍæ¼Ò²»ÊÇ¶Ó³¤£¬¾Í´«ËÍ×Ô¼º½øÈë¸±±¾
	-- 3£¬Èç¹ûÍæ¼ÒÓÐ¶ÓÎé£¬²¢ÇÒÕâ¸öÍæ¼ÒÊÇ¶Ó³¤£¬¾Í´«ËÍ×Ô¼ººÍ¸½½ü¶ÓÓÑÒ»Æð½øÈ¥
	LuaFnSetCopySceneData_Param(destsceneId, 3, sceneId) --ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ
	leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId)
	leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid)
	if LuaFnIsCanDoScriptLogic( sceneId, leaderObjId ) ~= 1 then
		return
	end

	--Í³¼Æ´´½¨¸±±¾´ÎÊý....
	--AuditPMFCreateFuben( sceneId, leaderObjId )

	if LuaFnHasTeam( sceneId, leaderObjId ) == 0  then
		NewWorld( sceneId, leaderObjId, destsceneId, x893084_g_Fuben_X, x893084_g_Fuben_Z) ;
	else
		if IsCaptain(sceneId, leaderObjId) == 0  then
			NewWorld( sceneId, leaderObjId, destsceneId, x893084_g_Fuben_X, x893084_g_Fuben_Z) ;
		else
			local	nearteammembercount = GetNearTeamCount( sceneId, leaderObjId) 
			local mems = {}
			for	i=0,nearteammembercount-1 do
				mems[i] = GetNearTeamMember(sceneId, leaderObjId, i)
				NewWorld( sceneId, mems[i], destsceneId, x893084_g_Fuben_X, x893084_g_Fuben_Z)
			end
		end		
	end

end

--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼þ....
--**********************************
function x893084_OnCopySceneTimer( sceneId, nowTime )
	x893084_TickFubenLife( sceneId, nowTime )
	x893084_TickPMFTimer( sceneId, nowTime )
	x893084_TickMuRongFuDieTimer( sceneId, nowTime )
end

--**********************************
--ÓÐÍæ¼Ò½øÈë¸±±¾ÊÂ¼þ....
--**********************************
function x893084_OnPlayerEnter( sceneId, selfId )

	--ÉèÖÃËÀÍöÊÂ¼þ....
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%100", -1, "0", sceneId, x893084_g_Fuben_X, x893084_g_Fuben_Z )
	--Ôö¼ÓÉ¨µ´µã¡¾×¢Òâ£¬´Ë´¦×Ô´ø±éÀú£¬²»ÐèÒªÔÙ´Î±éÀú¡¿2021-2-15 21:54:34 Ò×Çà
	LuaFnAddSweepPointByID(sceneId, selfId,12,10)
	--ÉèÖÃÌôÕ½¹ýÒ»´ÎçÎç¿·å....
	local lastTime = GetMissionData( sceneId, selfId, MD_50WAN_TIME_INFO )
	local lastDayTime = floor( lastTime / 100 )
	local lastDayCount = mod( lastTime, 100 )
	local CurDayTime = GetDayTime()

	if CurDayTime > lastDayTime then
		lastDayTime = CurDayTime
		lastDayCount = 0
	end

	lastDayCount = lastDayCount + 1
	lastTime = lastDayTime * 100 + lastDayCount
	SetMissionData( sceneId, selfId, MD_50WAN_TIME_INFO, lastTime )


end

--**********************************
--ÓÐÍæ¼ÒÔÚ¸±±¾ÖÐËÀÍöÊÂ¼þ....
--**********************************
function x893084_OnHumanDie( sceneId, selfId, killerId )
	
end

--**********************************
--ÌáÊ¾ËùÓÐ¸±±¾ÄÚÍæ¼Ò....
--**********************************
function x893084_TipAllHuman( sceneId, Str )

	local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanNum-1  do
		local PlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if LuaFnIsObjValid( sceneId, PlayerId ) == 1 and LuaFnIsCanDoScriptLogic( sceneId, PlayerId ) == 1 then
			BeginEvent(sceneId)
				AddText(sceneId, Str)
			EndEvent(sceneId)
			DispatchMissionTips(sceneId, PlayerId)
		end
	end

end

--**********************************
--Tick¸±±¾ÉúÃüÆÚ....
--**********************************
function x893084_TickFubenLife( sceneId, nowTime )
	local openTime = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenOpenTime )
	local leftTime = openTime + x893084_g_FuBenTime - LuaFnGetCurrentTime()
	local lifeStep = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep )
	if lifeStep == 15 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 16 )
		local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
		local oldSceneId = LuaFnGetCopySceneData_Param( sceneId, 3 )
		local oldX = LuaFnGetCopySceneData_Param( sceneId, 4 )
		local oldZ = LuaFnGetCopySceneData_Param( sceneId, 5 )
		for i=0, nHumanNum-1  do
			local PlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
			if LuaFnIsObjValid( sceneId, PlayerId ) == 1 and LuaFnIsCanDoScriptLogic( sceneId, PlayerId ) == 1 then
				NewWorld( sceneId, PlayerId, oldSceneId, oldX, oldZ )
			end
		end
		return
	end
	if lifeStep == 14 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 15 )
		x893084_TipAllHuman( sceneId, "Phó bän 1 giây sau s¨ Ðóng." )
		return
	end

	if lifeStep == 13 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 14 )
		x893084_TipAllHuman( sceneId, "Phó bän 2 giây sau s¨ Ðóng." )
		return
	end

	if lifeStep == 12 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 13 )
		x893084_TipAllHuman( sceneId, "Phó bän 3 giây sau s¨ Ðóng." )
		return
	end

	if lifeStep == 11 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 12 )
		x893084_TipAllHuman( sceneId, "Phó bän 4 giây sau s¨ Ðóng." )
		return
	end

	if lifeStep == 10 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 11 )
		x893084_TipAllHuman( sceneId, "Phó bän 5 giây sau s¨ Ðóng." )
		return
	end

	if leftTime <= 10 and lifeStep == 9 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 10 )
		x893084_TipAllHuman( sceneId, "Phó bän 10 giây sau s¨ Ðóng." )
		return
	end

	if leftTime <= 30 and lifeStep == 8 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 9 )
		x893084_TipAllHuman( sceneId, "Phó bän 30 giây sau s¨ Ðóng." )
		return
	end

	if leftTime <= 60 and lifeStep == 7 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 8 )
		x893084_TipAllHuman( sceneId, "Phó bän 1 phút sau s¨ Ðóng." )
		return
	end

	if leftTime <= 120 and lifeStep == 6 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 7 )
		x893084_TipAllHuman( sceneId, "Phó bän 2 phút sau s¨ Ðóng." )
		return
	end

	if leftTime <= 180 and lifeStep == 5 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 6 )
		x893084_TipAllHuman( sceneId, "Phó bän 3 phút sau s¨ Ðóng." )
		return
	end
	if leftTime <= 300 and lifeStep == 4 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 5 )
		x893084_TipAllHuman( sceneId, "Phó bän 5 phút sau s¨ Ðóng." )
		return
	end

	if leftTime <= 900 and lifeStep == 3 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 4 )
		x893084_TipAllHuman( sceneId, "Phó bän 15 phút sau s¨ Ðóng." )
		return
	end

	if leftTime <= 1800 and lifeStep == 2 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 3 )
		x893084_TipAllHuman( sceneId, "Phó bän 30 phút sau s¨ Ðóng." )
		return
	end
	if leftTime <= 3600 and lifeStep == 1 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 2 )
		x893084_TipAllHuman( sceneId, "Phó bän 60 phút sau s¨ Ðóng." )
		return
	end

	--³õÊ¼»¯¸±±¾ÄÚµÄNPC....
	if lifeStep == 0 then
		local MstId = x893084_CreateBOSS( sceneId, "JiuMoZhi_NPC1", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
			SetUnitReputationID(sceneId, MstId, MstId, 8) 
		local MstId = x893084_CreateBOSS( sceneId, "JiuMoZhi_NPC2", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 	
			local MstId = x893084_CreateBOSS( sceneId, "JiuMoZhi_NPC3", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
			SetUnitReputationID(sceneId, MstId, MstId, 8) 		
			
				local MstId = x893084_CreateBOSS( sceneId, "JiuMoZhi_NPC4", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
			SetUnitReputationID(sceneId, MstId, MstId, 8) 	
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_FuBenLifeStep, 1 )
		return
	end 
	


end

x893084_g_Npc_1= { {id=44170,x=140,y=63,script=-1,pp=0,camp=110,ai=21,af=242},}
x893084_g_Npc_2= { {id=15606,x=71,y=28,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_3= { {id=15606,x=30,y=38,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_4= { {id=15606,x=27,y=58,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_5= { {id=15606,x=30,y=98,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_6= { {id=15606,x=55,y=99,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_7= { {id=15606,x=80,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_8= { {id=15606,x=99,y=58,script=-1,pp=0,camp=110,ai=21,af=234},}
x893084_g_Npc_9= { {id=15749,x=66,y=60,script=-1,pp=0,camp=110,ai=21,af=242},}

--**********************************
-- Éú³ÉÔÀÀÏÈýÖ®ºó£¬°éËæË¢³öµÄÐ¡¹Ö
--**********************************
function x893084_CreateMonster_1(sceneId)
	for i, Npc in x893084_g_Npc_1  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x893084_CreateMonster_2(sceneId)
	for i, Npc in x893084_g_Npc_2  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x893084_CreateMonster_3(sceneId)
	for i, Npc in x893084_g_Npc_3  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x893084_CreateMonster_4(sceneId)
	for i, Npc in x893084_g_Npc_4  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x893084_CreateMonster_5(sceneId)
	for i, Npc in x893084_g_Npc_5  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x893084_CreateMonster_6(sceneId)
	for i, Npc in x893084_g_Npc_6  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x893084_CreateMonster_7(sceneId)
	for i, Npc in x893084_g_Npc_7  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x893084_CreateMonster_8(sceneId)
	for i, Npc in x893084_g_Npc_8  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end


function x893084_CreateMonster_9(sceneId)
	for i, Npc in x893084_g_Npc_9  do
		local nNpcId = x893084_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x893084_ClearMonsterByName(sceneId, szName)
	local nMonsterNum = GetMonsterCount(sceneId)
	for i=0, nMonsterNum-1 do
		local nMonsterId = GetMonsterObjID(sceneId,i)
		if GetName(sceneId, nMonsterId)== szName  then
			LuaFnDeleteMonster(sceneId, nMonsterId)
		end
	end
end

--**********************************
-- Í¨ÓÃ´´½¨¹ÖÎïº¯Êý
--**********************************
function x893084_CreateNpc(sceneId, NpcId, x, y, Ai, AiFile, Script)
	local nMonsterId = LuaFnCreateMonster(sceneId, NpcId, x, y, Ai, AiFile, Script)
	--SetLevel(sceneId, nMonsterId,GetLevel(sceneId,selfId))
	return nMonsterId
end
--**********************************
--TickçÎç¿·å¼ÆÊ±Æ÷....
--**********************************
function x893084_TickPMFTimer( sceneId, nowTime )

	local step = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerStep )
	if step <= 0 then
		return
	end
	
	
	local scriptID = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerScriptID )

	--»Øµ÷Ö¸¶¨½Å±¾µÄOnTimer....
	CallScriptFunction( scriptID, "OnPMFTimer", sceneId, step )

	--Èç¹ûÒÑ¾­×ßÍêËùÓÐstepÔò¹Ø±Õ¼ÆÊ±Æ÷....
	step = step - 1
	if step <= 0 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerStep, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerScriptID, -1 )
	else
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerStep, step )
	end

end

--**********************************
--¿ªÆôçÎç¿·å¼ÆÊ±Æ÷....
--**********************************
function x893084_OpenPMFTimer( sceneId, allstep, ScriptID )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerStep, allstep )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerScriptID, ScriptID )
end

--**********************************
--µ±Ç°çÎç¿·å¼ÆÊ±Æ÷ÊÇ·ñ¼¤»î....
--**********************************
function x893084_IsPMFTimerRunning( sceneId )
	local step = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_PMFTimerStep )
	if step > 0 then
		return 1
	else
		return 0
	end

end

--**********************************
--TickÎÚÀÏ´óËÀÍö¼ÆÊ±Æ÷....
--**********************************
function x893084_TickMuRongFuDieTimer( sceneId, nowTime )
	local step = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieStep )
	if step <= 0 then
		return
	end
	local scriptID = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieScriptID )
	local posX = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosX )
	local posY = LuaFnGetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosY )

	--»Øµ÷Ö¸¶¨½Å±¾µÄOnTimer....
	CallScriptFunction( scriptID, "OnJiuMoZhiDieTimer", sceneId, step, posX, posY )

	--Èç¹ûÒÑ¾­×ßÍêËùÓÐstepÔò¹Ø±Õ¼ÆÊ±Æ÷....
	step = step - 1
	if step <= 0 then
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieStep, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieScriptID, -1 )
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosX, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosY, 0 )
	else
		LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieStep, step )
	end

end

--**********************************
--¿ªÆôÎÚÀÏ´óËÀÍö¼ÆÊ±Æ÷....
--**********************************
function x893084_OpenMuRongFuDieTimer( sceneId, allstep, ScriptID, posX, posY )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieStep, allstep )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDieScriptID, ScriptID )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosX, posX )
	LuaFnSetCopySceneData_Param( sceneId, x893084_g_IDX_MuRongFuDiePosY, posY )

end
--**********************************
--´´½¨Ö¸¶¨BOSS....
--**********************************
function x893084_CreateBOSS( sceneId, name, x, y )
	local BOSSData = x893084_g_BOSSList[name]
	if not BOSSData then
		return
	end
	local posX = 0
	local posY = 0
	if x ~= -1 and y ~= -1 then
		posX = x
		posY = y
	else
		posX = BOSSData.posX
		posY = BOSSData.posY
	end
	local MstId = LuaFnCreateMonster( sceneId, BOSSData.DataID, posX, posY, BOSSData.BaseAI, BOSSData.AIScript, BOSSData.ScriptID )
	SetUnitReputationID(sceneId, selfId, MstId, 8)   --by yaya
SetNPCAIType(sceneId, MstId,3)	
	--SetUnitCampID(sceneId, MstId, MstId, 0)
	--SetObjDir( sceneId, MstId, BOSSData.Dir )
	SetMonsterFightWithNpcFlag( sceneId, MstId,1 )
	if BOSSData.Title ~= "" then
		SetCharacterTitle(sceneId, MstId, BOSSData.Title)
	end
	LuaFnSendSpecificImpactToUnit(sceneId, MstId, MstId, MstId, 152, 0)
	--Í³¼Æ´´½¨BOSS....
	--AuditPMFCreateBoss( sceneId, BOSSData.DataID )
	return MstId

end

--**********************************
--É¾³ýÖ¸¶¨BOSS....
--**********************************
function x893084_DeleteBOSS( sceneId, name )
	local BOSSData = x893084_g_BOSSList[name]
	if not BOSSData then
		return
	end
	local nMonsterNum = GetMonsterCount(sceneId)
	for i=0, nMonsterNum-1 do
		local MonsterId = GetMonsterObjID(sceneId,i)
		if BOSSData.DataID == GetMonsterDataID( sceneId, MonsterId ) then
			LuaFnSendSpecificImpactToUnit(sceneId, MonsterId, MonsterId, MonsterId, 152, 0)
			SetCharacterDieTime( sceneId, MonsterId, 1000 )
		end
	end

end
--**********************************
--Ñ°ÕÒÖ¸¶¨BOSS....
--**********************************
function x893084_FindBOSS( sceneId, name )
	local BOSSData = x893084_g_BOSSList[name]
	if not BOSSData then
		return -1
	end
	local nMonsterNum = GetMonsterCount(sceneId)
	for i=0, nMonsterNum-1 do
		local MonsterId = GetMonsterObjID(sceneId,i)
		if BOSSData.DataID == GetMonsterDataID( sceneId, MonsterId ) then
			return MonsterId
		end
	end
	return -1
end


----------------------ºÇºÇ°æ----------
x893084_SkillABC_CD	=	20000
x893084_SkillD_CD		= 5000
--**********************************
--³õÊ¼»¯....
--**********************************
function x893084_OnInit(sceneId, selfId)
	--ÖØÖÃAI....
	x893084_ResetMyAI( sceneId, selfId )
end


--**********************************
--ÐÄÌø....
--**********************************


function x893084_OnHeartBeat(sceneId, selfId, nTick)
	--¼ì²âÊÇ²»ÊÇËÀÁË....
	if LuaFnIsCharacterLiving(sceneId, selfId) ~= 1 then
		return
	end
	--¼ì²âÊÇ·ñ²»ÔÚÕ½¶·×´Ì¬....
	--if 0 == MonsterAI_GetBoolParamByIndex( sceneId, selfId ) then
	--	return
	--end
	
	--ABC¼¼ÄÜÐÄÌø....
	if 1 == x893084_TickSkillABC( sceneId, selfId, nTick ) then
		return
	end
	--D¼¼ÄÜÐÄÌø....
	if 1 == x893084_TickSkillD( sceneId, selfId, nTick ) then
		return
	end
--MonsterTalk( sceneId, -1, "", nTick )

end
--**********************************
--½øÈëÕ½¶·....
--**********************************
function x893084_OnEnterCombat(sceneId, selfId, enmeyId)
	--MonsterTalk( sceneId, -1, "", "CCCCCC" )
	
	--¼Ó³õÊ¼buff....
--	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x893084_Buff_MianYi1, 0 )
	--LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x893084_Buff_MianYi2, 0 )
	--ÖØÖÃAI....
	x893084_ResetMyAI( sceneId, selfId )
	--ÉèÖÃ½øÈëÕ½¶·×´Ì¬....
--	MonsterAI_SetBoolParamByIndex( sceneId, selfId,  1 )

end
--**********************************
--Àë¿ªÕ½¶·....
--**********************************
function x893084_OnLeaveCombat(sceneId, selfId)
	--ÖØÖÃAI....
	x893084_ResetMyAI( sceneId, selfId )
	--É¾³ý×Ô¼º....
	--LuaFnDeleteMonster( sceneId, selfId )
	--´´½¨¶Ô»°NPC....
	--local MstId = CallScriptFunction( (890066), "CreateBOSS", sceneId, "MuRongFu_NPC", -1, -1 )
--	SetUnitReputationID( sceneId, MstId, MstId, 0 )

end


--**********************************
--ÖØÖÃAI....
--**********************************
function x893084_ResetMyAI( sceneId, selfId )
	--ÖØÖÃ²ÎÊý....
	MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, 2000 )
	MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 1 )
	MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, 25000 )
	--MonsterAI_SetBoolParamByIndex( sceneId, selfId, 1, 0 )
	--¸øËùÓÐÈËÇå³ýDµÄbuff....
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanCount-1 do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if LuaFnIsObjValid(sceneId, nHumanId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, nHumanId) == 1 then
			LuaFnCancelSpecificImpact( sceneId, nHumanId, 6060 )
		end
	end

end


--**********************************
--ABC¼¼ÄÜÐÄÌø....
--**********************************
function x893084_TickSkillABC( sceneId, selfId, nTick )

	--¸üÐÂ¼¼ÄÜCD....
	local cd = MonsterAI_GetIntParamByIndex( sceneId, selfId, 1 )
	if cd > nTick then

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, cd-nTick )
		return 0

	else

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, x893084_SkillABC_CD-(nTick-cd) )

		local CurSkill = MonsterAI_GetIntParamByIndex( sceneId, selfId, 2 )
		if CurSkill == 1 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 2 )
			return x893084_UseSkillA( sceneId, selfId )
		elseif CurSkill == 2 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 3 )
			return x893084_UseSkillB( sceneId, selfId )
		elseif CurSkill == 3 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 1 )
			return x893084_UseSkillC( sceneId, selfId )
		end

	end

end


--**********************************
--D¼¼ÄÜÐÄÌø....
--**********************************
function x893084_TickSkillD( sceneId, selfId, nTick )

	--¸üÐÂ¼¼ÄÜCD....
	local cd = MonsterAI_GetIntParamByIndex( sceneId, selfId, 3 )
	if cd > nTick then

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, cd-nTick )
		return 0

	else

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, x893084_SkillD_CD-(nTick-cd) )
		return x893084_UseSkillD( sceneId, selfId )

	end

end


--**********************************
--Ê¹ÓÃA¼¼ÄÜ....
--**********************************
function x893084_UseSkillA( sceneId, selfId )

	local x,z = GetWorldPos( sceneId, selfId )
	LuaFnUnitUseSkill( sceneId, selfId, 561, selfId, x, z, 0, 1 ) --Ê¹ÓÃ¼¼ÄÜ
	return 1

end


--**********************************
--Ê¹ÓÃB¼¼ÄÜ....
--**********************************
function x893084_UseSkillB( sceneId, selfId )

	--¸±±¾ÖÐÓÐÐ§µÄÍæ¼ÒµÄÁÐ±í....
	local PlayerList = {}

	--½«ÓÐÐ§µÄÈË¼ÓÈëÁÐ±í....
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanCount-1 do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if LuaFnIsObjValid(sceneId, nHumanId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, nHumanId) == 1 and LuaFnIsCharacterLiving(sceneId, nHumanId) == 1 then
			PlayerList[i+1] = nHumanId
		end
	end

	--Ëæ»úÌôÑ¡Ò»¸öÍæ¼Ò....
	local numPlayer = getn(PlayerList)
	if numPlayer <= 0 then
		return 0
	end
	local PlayerId = PlayerList[ random(numPlayer) ]

	--¶ÔÆäÊ¹ÓÃ¼¼ÄÜ....
	local x,z = GetWorldPos( sceneId, PlayerId )
	LuaFnUnitUseSkill( sceneId, selfId, 562, PlayerId, x, z, 0, 1 ) --Ê¹ÓÃ¼¼ÄÜ


MonsterTalk( sceneId, -1, "", "" )


	--¸øÆä¼Óbuff....
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, PlayerId, 6235, 0 ) --¸øbuff
	return 1
end
--**********************************
--Ê¹ÓÃC¼¼ÄÜ....
--**********************************
function x893084_UseSkillC( sceneId, selfId )
	--»ñµÃµ±Ç°µÐÈË....
	local enemyId = GetMonsterCurEnemy( sceneId, selfId )
	if enemyId <= 0 then
		return 0
	end
	if GetCharacterType( sceneId, enemyId ) == 3 then
		enemyId = GetPetCreator( sceneId, enemyId )
	end
	--ÔÚ¸ÃµÐÈË½ÅÏÂ·Å¸öÏÝÚå....
	local x,z = GetWorldPos( sceneId, enemyId )
	CreateSpecialObjByDataIndex( sceneId, selfId, 54, x, z, 0 )  --CreateSpecialObjByDataIndex  Ð§¹û

	--º°»°....
	MonsterTalk( sceneId, -1, "", "#{JCLY_160411_190}" )
	--¶Ô×Ô¼ºÊ¹ÓÃÒ»¸öÖ»ÓÐÌØÐ§µÄ¿Õ¼¼ÄÜ....
	x,z = GetWorldPos( sceneId, selfId )
	LuaFnUnitUseSkill( sceneId, selfId, 560, selfId, x, z, 0, 1 )  --Ê¹ÓÃ¼¼ÄÜ
	return 1
end
--**********************************
--Ê¹ÓÃD¼¼ÄÜ....
--**********************************
function x893084_UseSkillD( sceneId, selfId )
	--¸ø¸±±¾ÀïËùÓÐÈË¼Óbuff....
		return 0
end
