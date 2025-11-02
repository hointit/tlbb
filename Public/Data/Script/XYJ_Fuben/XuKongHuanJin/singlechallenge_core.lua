--Ðé¿Õ»Ã¾µÄÚºË
--2019-11-5 16:36:56 åÐÒ£×Ó

--½Å±¾ºÅ
x890057_g_ScriptId = 890057

--¸´»î´ÎÊý
x890057_g_ReLifeTimes = 10
--¸±±¾Ãû³Æ
x890057_g_CopySceneName = "Hß Không Huy­n Cänh"
x890057_g_BossID = {}
x890057_g_BossID[70] = {16303,16304,16305,16306,16307,16308,16309,16310,16311,16312,16313,16314,16315,16316,16317,16318,16319,16320,16321,16322,16323,16324,16325,16326,16327}
x890057_g_BossID[80] = {16303,16304,16305,16306,16307,16308,16309,16310,16311,16312,16313,16314,16315,16316,16317,16318,16319,16320,16321,16322,16323,16324,16325,16326,16327}
x890057_g_BossID[90] = {16303,16304,16305,16306,16307,16308,16309,16310,16311,16312,16313,16314,16315,16316,16317,16318,16319,16320,16321,16322,16323,16324,16325,16326,16327}
x890057_g_BossID[100] = {16303,16304,16305,16306,16307,16308,16309,16310,16311,16312,16313,16314,16315,16316,16317,16318,16319,16320,16321,16322,16323,16324,16325,16326,16327}
x890057_g_BossID[110] = {16303,16304,16305,16306,16307,16308,16309,16310,16311,16312,16313,16314,16315,16316,16317,16318,16319,16320,16321,16322,16323,16324,16325,16326,16327}
x890057_g_BossID[120] = {16303,16304,16305,16306,16307,16308,16309,16310,16311,16312,16313,16314,16315,16316,16317,16318,16319,16320,16321,16322,16323,16324,16325,16326,16327}
x890057_g_MissBoss = {8,9,10,11,12}
--MisDescEnd
x890057_g_DanrenFB_ComboList =
{
	[1]={text="#{DRFB_130111_212}", tooltip="#{DRFB_130111_49}",rate=1,message="#{DRFB_130111_52}"},
	[2]={text="#{DRFB_130111_213}", tooltip="#{DRFB_130111_50}",rate=2,message="#{DRFB_130111_53}"},
	[3]={text="#{DRFB_130111_214}", tooltip="#{DRFB_130111_51}",rate=5,message="#{DRFB_130111_54}"},
	[4]={text="#{DRFB_130111_220}", tooltip="#{DRFB_130111_222}",rate=10,message="#{DRFB_130111_249}"},
	[5]={text="#{DRFB_130111_221}", tooltip="#{DRFB_130111_223}",rate=25,message="#{DRFB_130111_250}"},
}
--************************************************************************

--½ÇÉ«Mission±äÁ¿ËµÃ÷
x890057_g_Param_huan		=0	--0ºÅ£ºÒÑ¾­Íê³ÉµÄ»·Êý£¬ÔÚ½ÓÊÕÈÎÎñÊ±ºò¸³Öµ
x890057_g_Param_ok			=1	--1ºÅ£ºµ±Ç°ÈÎÎñÊÇ·ñÍê³É(0Î´Íê³É£»1Íê³É)
x890057_g_Param_sceneid		=2	--2ºÅ£ºµ±Ç°¸±±¾ÈÎÎñµÄ³¡¾°ºÅ
x890057_g_Param_teamid		=3	--3ºÅ£º½Ó¸±±¾ÈÎÎñÊ±ºòµÄ¶ÓÎéºÅ
x890057_g_Param_killcount	=4	--4ºÅ£ºÉ±ËÀÈÎÎñ¹ÖµÄÊýÁ¿
x890057_g_Param_time		=5	--5ºÅ£ºÍê³É¸±±¾ËùÓÃÊ±¼ä(µ¥Î»£ºÃë)
--6ºÅ£ºÎ´ÓÃ
--7ºÅ£ºÎ´ÓÃ

x890057_g_CopySceneType=FUBEN_ZHOUTIAN	--¸±±¾ÀàÐÍ£¬¶¨ÒåÔÚScriptGlobal.luaÀïÃæ
x890057_g_LimitMembers=3			--¿ÉÒÔ½ø¸±±¾µÄ×îÐ¡¶ÓÎéÈËÊý
x890057_g_TickTime=5				--»Øµ÷½Å±¾µÄÊ±ÖÓÊ±¼ä£¨µ¥Î»£ºÃë/´Î£©
x890057_g_LimitTotalHoldTime=300	--360,1440¸±±¾¿ÉÒÔ´æ»îµÄÊ±¼ä£¨µ¥Î»£º´ÎÊý£©,Èç¹û´ËÊ±¼äµ½ÁË£¬ÔòÈÎÎñ½«»áÊ§°Ü
x890057_g_LimitTimeSuccess=300		--360,1440¸±±¾Ê±¼äÏÞÖÆ£¨µ¥Î»£º´ÎÊý£©£¬Èç¹û´ËÊ±¼äµ½ÁË£¬ÈÎÎñÍê³É
x890057_g_CloseTick=6				--¸±±¾¹Ø±ÕÇ°µ¹¼ÆÊ±£¨µ¥Î»£º´ÎÊý£©
x890057_g_NoUserTime=5			--¸±±¾ÖÐÃ»ÓÐÈËºó¿ÉÒÔ¼ÌÐø±£´æµÄÊ±¼ä£¨µ¥Î»£ºÃë£©
x890057_g_DeadTrans=0				--ËÀÍö×ªÒÆÄ£Ê½£¬0£ºËÀÍöºó»¹¿ÉÒÔ¼ÌÐøÔÚ¸±±¾£¬1£ºËÀÍöºó±»Ç¿ÖÆÒÆ³ö¸±±¾
x890057_g_Fuben_X=22				--½øÈë¸±±¾µÄÎ»ÖÃX
x890057_g_Fuben_Z=55				--½øÈë¸±±¾µÄÎ»ÖÃZ
--»¹Ã»¶¨Òå
x890057_g_TotalNeedKill=5			--ÐèÒªÉ±ËÀ¹ÖÎïÊýÁ¿
x890057_g_CopyScene_LevelGap = 31 	--¼¶±ð²î


--**********************************
--½ÓÊÜ
--**********************************
function x890057_OnAccept( sceneId, selfId, targetId )
	
end

--**********************************
--·ÅÆú
--**********************************
function x890057_OnAbandon( sceneId, selfId )
	
end

--**********************************
--´´½¨¸±±¾
--**********************************
function x890057_MakeCopyScene( sceneId, selfId, nearmembercount,TeamLeader,Useitemnum,tagetid1,tagetid2,tagetid3,tagetid4,tagetid5)
    local nBossGroup = {tagetid1,tagetid2,tagetid3,tagetid4,tagetid5}
	local nLevel = floor(GetLevel( sceneId, selfId)/10)
	if nLevel < 7 then
		nLevel = 7
	elseif nLevel > 12 then
		nLevel = 12
	else
		nLevel = nLevel
	end
	leaderguid=LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, "zhoutian.nav"); --µØÍ¼ÊÇ±ØÐëÑ¡È¡µÄ£¬¶øÇÒ±ØÐëÔÚConfig/SceneInfo.iniÀïÅäÖÃºÃ
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid);
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, 3000);
	LuaFnSetCopySceneData_Timer(sceneId, x890057_g_TickTime*1000);
	LuaFnSetCopySceneData_Param(sceneId, 0, x890057_g_CopySceneType);--ÉèÖÃ¸±±¾Êý¾Ý£¬ÕâÀï½«0ºÅË÷ÒýµÄÊý¾ÝÉèÖÃÎª999£¬ÓÃÓÚ±íÊ¾¸±±¾ºÅ999(Êý×Ö×Ô¶¨Òå)
	LuaFnSetCopySceneData_Param(sceneId, 1, x890057_g_ScriptId);--½«1ºÅÊý¾ÝÉèÖÃÎª¸±±¾³¡¾°ÊÂ¼þ½Å±¾ºÅ
	LuaFnSetCopySceneData_Param(sceneId, 2, 0);--ÉèÖÃ¶¨Ê±Æ÷µ÷ÓÃ´ÎÊý
	LuaFnSetCopySceneData_Param(sceneId, 3, -1);--ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ, ³õÊ¼»¯
	LuaFnSetCopySceneData_Param(sceneId, 4, 0);--ÉèÖÃ¸±±¾¹Ø±Õ±êÖ¾, 0¿ª·Å£¬1¹Ø±Õ
	LuaFnSetCopySceneData_Param(sceneId, 5, 0);--ÉèÖÃÀë¿ªµ¹¼ÆÊ±´ÎÊý
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId)); --±£´æ¶ÓÎéºÅ
	LuaFnSetCopySceneData_Param(sceneId, 7, 0) ;--É±ËÀBossµÄÊýÁ¿
	LuaFnSetCopySceneData_PvpRuler( sceneId, 9 )
	for i = 8,12 do
		if nBossGroup[i - 7] ~= nil then
			LuaFnSetCopySceneData_Param( sceneId, i,nBossGroup[i - 7] )
		else
			LuaFnSetCopySceneData_Param( sceneId, i,0 )
		end
	end
    LuaFnSetCopySceneData_Param(sceneId, 30, Useitemnum)
	local x,z = GetWorldPos( sceneId, selfId )		
	LuaFnSetSceneLoad_Monster( sceneId, "zhoutian_monster.ini" )
	LuaFnSetCopySceneData_Param(sceneId, x890057_g_CopyScene_LevelGap, nLevel*10) --¼¶±ð²î£¬CopyScene_LevelGap ÔÚ scene.lua ÖÐ¸³Öµ
	local bRetSceneID = LuaFnCreateCopyScene(sceneId); --³õÊ¼»¯Íê³Éºóµ÷ÓÃ´´½¨¸±±¾º¯Êý
	BeginEvent(sceneId)
		if bRetSceneID>0 then
			AddText(sceneId,"Phó bän tÕo thành công!");
		else
			AddText(sceneId,"Phó bän s¯ lßþng ðã ðÕt gi¾i hÕn, vui lòng ch¶ mµt chút thØ lÕi!");
		end
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)
end

--**********************************
--¼ÌÐø
--**********************************
function x890057_OnContinue( sceneId, selfId, targetId )
	
end

--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔÌá½»
--**********************************
function x890057_CheckSubmit( sceneId, selfId )
	
end

--**********************************
--Ìá½»
--**********************************
function x890057_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	
end
--**********************************
--¹ÖÎïËÀÍö
--**********************************
function x890057_OnDie(sceneId, objId, killerId)



end
--**********************************
--É±ËÀ¹ÖÎï»òÍæ¼Ò
--**********************************
function x890057_OnKillObject( sceneId, selfId, objdataId ,objId )


end

--**********************************
--½øÈëÇøÓòÊÂ¼þ
--**********************************
function x890057_OnEnterZone( sceneId, selfId, zoneId )
	
end

--**********************************
--µÀ¾ß¸Ä±ä
--**********************************
function x890057_OnItemChanged( sceneId, selfId, itemdataId )
end

--**********************************
--¸±±¾ÊÂ¼þ
--**********************************
function x890057_OnCopySceneReady( sceneId, destsceneId )
	LuaFnSetCopySceneData_Param(destsceneId, 3, sceneId);--ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ
	leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId) ;
	leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid);
	NewWorld( sceneId,leaderObjId, destsceneId, x890057_g_Fuben_X, x890057_g_Fuben_Z)
	local nearmembercount = GetNearTeamCount( sceneId, leaderObjId )
	local member
	for	i=0, nearmembercount-1 do
		member = GetNearTeamMember( sceneId, leaderObjId, i )
		if LuaFnIsCanDoScriptLogic( sceneId, member ) == 1 then
			NewWorld( sceneId, member, destsceneId, x890057_g_Fuben_X, x890057_g_Fuben_Z )
		end
	end
end

--**********************************
--ÓÐÍæ¼Ò½øÈë¸±±¾ÊÂ¼þ
--**********************************
function x890057_OnPlayerEnter( sceneId, selfId )

	--ÉèÖÃËÀÍöºó¸´»îµãÎ»ÖÃ
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%50", "%50", "%50", sceneId, x890057_g_Fuben_X, x890057_g_Fuben_Z );
	--SetUnitCampID(sceneId, selfId, selfId, 109)
    local itemnum = LuaFnGetCopySceneData_Param(sceneId, 30)
	local nChallangeTime = mod(GetMissionDataEx( sceneId, selfId, MD_DANRENFB_CHANGETIME ),100)
	local nLineData = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )
	local g_DanrenFB_LeftFreeTimes = 0
	if nLineData < 0 then
		nLineData = 0
	elseif nLineData > 4 then
		nLineData = 4
	end
	local cennustimes = (x890057_g_DanrenFB_ComboList[nLineData+1].rate - nChallangeTime) + 25 -- ItemUseNum
	if cennustimes < 0 then	
		x890057_NotifyFailTips( sceneId, selfId, "#{DRFB_130111_216}" )
		x890057_KickOut( sceneId, selfId)  
		return
	end
	
    local nTimes = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_ITEMTIME)
	local lastTime = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_DAYTIME )

	local lastDayTime = floor( lastTime / 100 )
	local lastDayCount = mod( lastTime, 100 )
	local CurDayTime = GetDayTime()

	if CurDayTime > lastDayTime then
		lastDayTime = CurDayTime
		lastDayCount = 0
		nTimes = 0
	end
	
	lastDayCount = lastDayCount + 1
	nTimes = nTimes + itemnum + CurDayTime*1000
	lastTime = lastDayTime * 100 + lastDayCount
	SetMissionDataEx( sceneId, selfId, MD_DANRENFB_DAYTIME, lastTime )
	SetMissionDataEx( sceneId, selfId, MD_DANRENFB_ITEMTIME, nTimes )
	
	local nLeve = LuaFnGetCopySceneData_Param(sceneId, x890057_g_CopyScene_LevelGap)
	local nObjID = LuaFnGetCopySceneData_Param(sceneId,8)
	x890057_NotifyFailTips( sceneId, selfId, format("BÕn vào ðªn Hß Không Huy­n Cänh khiêu chiªn Bän Ð°,20 giây sau khiêu chiªn ð¯i thü: %s s¡p xu¤t chiªn, vui lòng chu¦n b¸ nghênh chiªn",GetMonsterNamebyDataId(x890057_g_BossID[nLeve][nObjID])))
	x890057_NotifyFailTips( sceneId, selfId, "#{DRFB_130111_71}" )
	
end

--**********************************
--ÓÐÍæ¼ÒÔÚ¸±±¾ÖÐËÀÍöÊÂ¼þ
--**********************************
function x890057_OnHumanDie( sceneId, selfId, killerId )
	
end

--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼þ
--**********************************
function x890057_OnCopySceneTimer( sceneId, nowTime )
	--¸±±¾Ê±ÖÓ¶ÁÈ¡¼°ÉèÖÃ
	TickCount = LuaFnGetCopySceneData_Param(sceneId, 2) ;--È¡µÃÒÑ¾­Ö´ÐÐµÄ¶¨Ê±´ÎÊý
	TickCount = TickCount+1 ;
	LuaFnSetCopySceneData_Param(sceneId, 2, TickCount);--ÉèÖÃÐÂµÄ¶¨Ê±Æ÷µ÷ÓÃ´ÎÊý
	local nLeve = LuaFnGetCopySceneData_Param(sceneId, x890057_g_CopyScene_LevelGap) --¼¶±ð²î£¬CopyScene_LevelGap ÔÚ scene.lua ÖÐ¸³Öµ

	--¸±±¾¹Ø±Õ±êÖ¾
	leaveFlag = LuaFnGetCopySceneData_Param(sceneId, 4) ;
	--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË£¬×¼±¸³ö¹Ö	   		
--	local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
--	local mems = {}
--	for	i=0,membercount-1 do
--		mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
--        if (GetTeamLeader(sceneId,mems[i]) ~= mems[i] or GetTeamSize(sceneId,mems[i]) ~= 1) and (LuaFnIsObjValid(sceneId, mems[i]) == 1 and LuaFnIsCanDoScriptLogic(sceneId, mems[i]) == 1 and LuaFnIsCharacterLiving(sceneId, mems[i]) == 1)   then
--			BeginEvent(sceneId)
--				strText = format("Äã±ØÐëÊÇ¶Ó³¤£¬ÇÒÊÇÒ»¸öÈËµÄ¶ÓÎé" )
--				AddText(sceneId,strText);
--			EndEvent(sceneId)
--			DispatchMissionTips(sceneId,mems[i])
--			x890057_KickOut( sceneId, mems[i] )                    
--			return
--		end	
--	end	
          		
	if TickCount == 1 then
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË£¬×¼±¸³ö¹Ö
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			BeginEvent(sceneId)
				strText = format("%d giây sau xu¤t hi®n BOSS", 10 )
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])
		end
	end
	
	if TBsytiemer ~= nil and  TickCount == TBsytiemer then
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË£¬×¼±¸³ö¹Ö	   		
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i = 0,membercount - 1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			if TBsytiemer1 < 6 then	
				miss = LuaFnGetCopySceneData_Param(sceneId,x890057_g_MissBoss[TBsytiemer1])
				delmiss = LuaFnGetCopySceneData_Param(sceneId, x890057_g_MissBoss[TBsytiemer1-1])
				senzhen = LuaFnGetCopySceneData_Param(sceneId, x890057_g_MissBoss[TBsytiemer1-1])	
				MstId1 = LuaFnCreateMonster(sceneId, x890057_g_BossID[nLeve][miss], 29, 40, 19, 0, 890058)
				--±éÀú³¡¾°ÖÐËùÓÐµÄ¹Ö....¸üÐÂBOSSÖØ½¨×´Ì¬....
				local nMonsterNum = GetMonsterCount(sceneId)
				for k=0, nMonsterNum-1 do
					local MonsterId = GetMonsterObjID(sceneId,k)
					local MosDataID = GetMonsterDataID( sceneId, MonsterId )
					if MosDataID == x890057_g_BossID[nLeve][delmiss] then
						LuaFnDeleteMonster( sceneId, MonsterId )
						--SetCharacterDieTime(sceneId, MonsterId, 1)
					end
				end
				MstId2 = LuaFnCreateMonster(sceneId, x890057_g_BossID[nLeve][senzhen], 48, 48, 19, 0, 890058)
				LuaFnSendSpecificImpactToUnit(sceneId, MstId2, MstId2, MstId2, 152, 0)
				
                SetCharacterName( sceneId, MstId1, GetMonsterNamebyDataId(x890057_g_BossID[nLeve][miss]) )
                SetCharacterName( sceneId, MstId2, GetMonsterNamebyDataId(x890057_g_BossID[nLeve][senzhen]) )
                SetUnitReputationID(sceneId, MstId1, MstId1, 8)
                SetUnitReputationID(sceneId, MstId2, MstId2, 8)
            else
				delmiss = LuaFnGetCopySceneData_Param(sceneId,x890057_g_MissBoss[5])
				senzhen = LuaFnGetCopySceneData_Param(sceneId,x890057_g_MissBoss[5])
				--±éÀú³¡¾°ÖÐËùÓÐµÄ¹Ö....¸üÐÂBOSSÖØ½¨×´Ì¬....
				local nMonsterNum = GetMonsterCount(sceneId)
				for k=0, nMonsterNum-1 do
					local MonsterId = GetMonsterObjID(sceneId,k)
					local MosDataID = GetMonsterDataID( sceneId, MonsterId )
					if MosDataID == x890057_g_BossID[nLeve][delmiss] then
						LuaFnDeleteMonster( sceneId, MonsterId )
						--SetCharacterDieTime(sceneId, MonsterId, 1)
					end
				end
				MstId1 = LuaFnCreateMonster(sceneId, x890057_g_BossID[nLeve][senzhen], 48, 48, 19, 0, 890058)
				LuaFnSendSpecificImpactToUnit(sceneId, MstId1, MstId1, MstId1, 152, 0)
				SetCharacterName( sceneId, MstId1, GetMonsterNamebyDataId(x890057_g_BossID[nLeve][senzhen]))
				SetUnitReputationID(sceneId, MstId1, MstId1, 8)
            end
			x890058_TipAllHuman(sceneId,"Chiªn ð¤u b¡t ð¥u" )
--			LuaFnSendSpecificImpactToUnit(sceneId, targetId, targetId, targetId, 152, 0)       
--			SetUnitReputationID(sceneId, MstId1, targetId, 28)
			
			BeginEvent(sceneId)
				strText = format("Có th¬ hß¾ng %s phát ðµng khiêu chiªn!", GetMonsterNamebyDataId(x890057_g_BossID[nLeve][senzhen]))
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])                
        end
        TBsytiemer = nil
        TBsytiemer1 = nil
    end
        
    local a,b = x890057_SetFubenTimer( sceneId, 0,2 )
    if a ~= 0 and b	~= 0 then
        TBsytiemer = a
        TBsytiemer1 = b
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË£¬×¼±¸³ö¹Ö
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			BeginEvent(sceneId)
			if b == 6 then
				strText = format("%d giây sau s¨ có th¬ khiêu chiªn BOSS cu¯i cùng", (a-TickCount)*5,b,b-1 )
			else
				strText = format("%d giây sau s¨ xu¤t thÑ %d chï boss, có th¬ khiêu chiªn ð® %d chï BOSS!", (a-TickCount)*5,b,b-1 )
			end
			AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])
		end
    end
    if TickCount == 2 then
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË£¬×¼±¸³ö¹Ö
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			local miss = {}			
			miss[1] = LuaFnGetCopySceneData_Param(sceneId, x890057_g_MissBoss[1])
			miss[2] = LuaFnGetCopySceneData_Param(sceneId, x890057_g_MissBoss[2])
			local MstId = {}
			for j = 1,2 do
				if j == 1 then
					x = 48
					y = 48
					MstId[j] = LuaFnCreateMonster(sceneId, x890057_g_BossID[nLeve][miss[j]], x, y, 19, 0, 890058)
				end
				if j == 2 then
					x = 29
					y = 40
					MstId[j] = LuaFnCreateMonster(sceneId, x890057_g_BossID[nLeve][miss[j]], x, y, 19, 0, 890058)
				end
				SetCharacterName( sceneId, MstId[j], GetMonsterNamebyDataId(x890057_g_BossID[nLeve][miss[j]]) )	
				SetUnitReputationID(sceneId, MstId[j], MstId[j], 8)
			end
			BeginEvent(sceneId)
				strText = format("Có th¬ hß¾ng %s phát ðµng khiêu chiªn!",GetMonsterNamebyDataId(x890057_g_BossID[nLeve][miss[1]]))
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])                
        end
    end
	if leaveFlag == 1 then --ÐèÒªÀë¿ª
		--Àë¿ªµ¹¼ÆÊ±¼äµÄ¶ÁÈ¡ºÍÉèÖÃ
		leaveTickCount = LuaFnGetCopySceneData_Param(sceneId, 5) ;
		leaveTickCount = leaveTickCount+1 ;
		LuaFnSetCopySceneData_Param(sceneId, 5, leaveTickCount) ;

		if leaveTickCount == x890057_g_CloseTick then --µ¹¼ÆÊ±¼äµ½£¬´ó¼Ò¶¼³öÈ¥°É
			oldsceneId = LuaFnGetCopySceneData_Param(sceneId, 3) ;--È¡µÃ¸±±¾Èë¿Ú³¡¾°ºÅ
			--½«µ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË´«ËÍ»ØÔ­À´½øÈëÊ±ºòµÄ³¡¾°
			local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
			local mems = {}
			for	i=0,membercount-1 do
				mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
				x890057_KickOut( sceneId, mems[i] )
				----µ÷ÓÃÍ¬Ò»¸öº¯ÊýNewWorld( sceneId, mems[i], oldsceneId, x890057_g_Back_X, x890057_g_Back_Z )
			end
		elseif leaveTickCount<x890057_g_CloseTick then

			oldsceneId = LuaFnGetCopySceneData_Param(sceneId, 3) ;--È¡µÃ¸±±¾Èë¿Ú³¡¾°ºÅ

			--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓÐÈË£¬³¡¾°¹Ø±Õµ¹¼ÆÊ±¼ä
			local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
			local mems = {}
			for	i=0,membercount-1 do
				mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
	  			BeginEvent(sceneId)
	  				strText = format("Các hÕ s¨ %d giây sau r¶i khöi Bän Ð°!", (x890057_g_CloseTick-leaveTickCount)*x890057_g_TickTime )
	  				AddText(sceneId,strText);
	  			EndEvent(sceneId)
	  			DispatchMissionTips(sceneId,mems[i])
			end
		end
	elseif TickCount == x890057_g_LimitTimeSuccess then
		--´Ë´¦ÉèÖÃÓÐÊ±¼äÏÞÖÆµÄÈÎÎñÍê³É´¦Àí
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
  			BeginEvent(sceneId)
  				AddText(sceneId,"Nhi®m vø ðã ðªn gi¶, hoàn thành!");
  			EndEvent(sceneId)
  			DispatchMissionTips(sceneId,mems[i])
		end

		--ÉèÖÃ¸±±¾¹Ø±Õ±êÖ¾
		LuaFnSetCopySceneData_Param(sceneId, 4, 1) ;

	elseif TickCount == x890057_g_LimitTotalHoldTime then --¸±±¾×ÜÊ±¼äÏÞÖÆµ½ÁË
		--´Ë´¦ÉèÖÃ¸±±¾ÈÎÎñÓÐÊ±¼äÏÞÖÆµÄÇé¿ö£¬µ±Ê±¼äµ½ºó´¦Àí...
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)

  			BeginEvent(sceneId)
  				AddText(sceneId,"Nhi®m vø th¤t bÕi, vßþt quá th¶i gian!");
  			EndEvent(sceneId)
  			DispatchMissionTips(sceneId,mems[i])
		end

		--ÉèÖÃ¸±±¾¹Ø±Õ±êÖ¾
		LuaFnSetCopySceneData_Param(sceneId, 4, 1) ;

	end
end
--**********************************
--½«Ä³Íæ¼Ò´«ËÍ³ö¸±±¾,»Øµ½½øÈëÊ±µÄÎ»ÖÃ
--**********************************
function x890057_KickOut( sceneId, objId )
	if LuaFnIsCharacterLiving(sceneId, objId) ~= 1 or LuaFnIsObjValid( sceneId, objId ) ~= 1 or LuaFnIsCanDoScriptLogic( sceneId, objId ) ~= 1 then
		return
    end
    
    local oldsceneId = LuaFnGetCopySceneData_Param( sceneId, 3 )	--È¡µÃ¸±±¾Èë¿Ú³¡¾°ºÅ
	local x = 252 --½øÈëÊ±µÄ×ø±êX
	local z = 259 --½øÈëÊ±µÄ×ø±êZ
	if oldsceneId == 0 then
	 x = 217 --½øÈëÊ±µÄ×ø±êX
	 z = 242 --½øÈëÊ±µÄ×ø±êZ
	elseif  oldsceneId == 1 then
	 x = 200 --½øÈëÊ±µÄ×ø±êX
	 z = 334 --½øÈëÊ±µÄ×ø±êZ
	elseif  oldsceneId == 2 then
	 x = 205 --½øÈëÊ±µÄ×ø±êX
	 z = 57 --½øÈëÊ±µÄ×ø±êZ
	end
	if LuaFnIsObjValid( sceneId, objId ) == 1 then
	    NewWorld( sceneId, objId, oldsceneId, x, z )
	end
	
end
--**********************************
-- ¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x890057_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x890057_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
-- ¼ì²â¿ª·ÅÊ±¼ä
--**********************************
function x890057_IsActivityOpen(sceneId)
	local nHour = GetHour();
	local nMinute = GetMinute();
	local nCurTempTime = nHour * 60 + nMinute;
	if nCurTempTime >= 20 * 60 and nCurTempTime < 21 * 60 + 20 then
		return 1;
	end
	return 0;
--	return 1
end
--**********************************
-- ¼ì²â¿ª·ÅÊ±¼ä2
--**********************************
function x890057_IsActivityOpen2(sceneId)
	local nHour = GetHour();
	local nMinute = GetMinute();
	local nCurTempTime = nHour * 60 + nMinute;
	if nCurTempTime >= 21 * 60 + 20 and nCurTempTime < 21 * 50 then
		return 1;
	end
	return 0;
--	return 1
end
--**********************************
-- ¸³Öµ
--**********************************
function x890057_ToMax( sceneId, selfId, killerId ,guildName,maxCount )
	PK_MAXCOUNTGUILD=guildName
	PK_MAXCOUNT=maxCount
end
--**********************************
-- È«ÇòÍ¨¸æ
--**********************************
function x890057_GlobalCountNews( sceneId, selfId, targetId,str )
    AddGlobalCountNews( sceneId, str )
end

--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼þ
--**********************************
function x890057_SetFubenTimer( sceneId, nowTime,tabey )
    if tabey == 1 then
		Timer = LuaFnGetCopySceneData_Param(sceneId, 2) ;--È¡µÃÒÑ¾­Ö´ÐÐµÄ¶¨Ê±´ÎÊý
		FubenTimer = Timer+5
		TBtiemer = nowTime
		return
	end
	if tabey == 2 then
		if TBtiemer == nil then
			return 0,0
		end
		atiemer = TBtiemer
		TBtiemer = nil
		return FubenTimer,atiemer
    end
end