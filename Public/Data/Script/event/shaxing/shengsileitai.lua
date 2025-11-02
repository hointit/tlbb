--Sinh TØ Lôi Ğài [´óÀíÉ±ĞÇ]
--2019-10-22 07:28:40 åĞÒ£×Ó¶ş¿ª Ô­×÷Ğ«×Ó
--************************************************************************
--MisDescBegin

--½Å±¾ºÅ
x892009_g_ScriptId = 892009

--¸´»î´ÎÊı
x892009_g_ReLifeTimes = 100
--¸±±¾Ãû³Æ
x892009_g_CopySceneName="Sinh TØ Lôi Ğài"
x892009_g_BossName = {"T¯ng Khß½ng","Lí Khôi","Ngô Vînh","Lô Quân D§t","Công Tôn Thánh","Quan Th¸nh","L² Chí Sinh","H° Diên Trác","Lâm Sung","T¥n Minh","Hoa Dung","Võ Tøng"}
x892009_g_BossScript = {892016,892012,892015,892011,892014,892010,892017,892020,892019,892018,892013,892021}
x892009_g_BossTitle = {"Thiên Khôi Tinh","Thiên Sát Tinh","Thiên C½ Tinh","Thiên Cß½ng Tinh","Thiên Nhàn Tinh","Thiên Dûng Tinh","Thiên Cô Tinh","Thiên Uy Tinh","Thiên Hùng Tinh","Thiên Mãn Tinh","Thiên Anh Tinh","Thiên Thß½ng Tinh"}
x892009_g_BossID = {}
x892009_g_BossID[70] = {13433,13442,13451,13460,13469,13478,13487,13496,13505,13514,13523,13532}
x892009_g_BossID[80] = {13434,13443,13452,13461,13470,13479,13488,13497,13506,13515,13524,13533}
x892009_g_BossID[90] = {13435,13444,13453,13462,13471,13480,13489,13498,13507,13516,13525,13534}
x892009_g_BossID[100] = {13436,13445,13454,13463,13472,13481,13490,13499,13508,13517,13526,13535}
x892009_g_BossID[110] = {13437,13446,13455,13464,13473,13482,13491,13500,13509,13518,13527,13536}
x892009_g_BossID[120] = {13438,13447,13456,13465,13474,13483,13492,13501,13510,13519,13528,13537}

x892009_g_DogID = {13541,13542,13543,13544,13545,13546}

x892009_g_MissBoss = {8,9,10,11,12,13}
--MisDescEnd
--************************************************************************

--½ÇÉ«Mission±äÁ¿ËµÃ÷
x892009_g_Param_huan		=0	--0ºÅ£ºÒÑ¾­Íê³ÉµÄ»·Êı,ÔÚ½ÓÊÕÈÎÎñÊ±ºò¸³Öµ
x892009_g_Param_ok			=1	--1ºÅ£ºµ±Ç°ÈÎÎñÊÇ·ñÍê³É(0Î´Íê³É£»1Íê³É)
x892009_g_Param_sceneid		=2	--2ºÅ£ºµ±Ç°¸±±¾ÈÎÎñµÄ³¡¾°ºÅ
x892009_g_Param_teamid		=3	--3ºÅ£º½Ó¸±±¾ÈÎÎñÊ±ºòµÄ¶ÓÎéºÅ
x892009_g_Param_killcount	=4	--4ºÅ£ºÉ±ËÀÈÎÎñ¹ÖµÄÊıÁ¿
x892009_g_Param_time		=5	--5ºÅ£ºÍê³É¸±±¾ËùÓÃÊ±¼ä(µ¥Î»£ºÃë)
--6ºÅ£ºÎ´ÓÃ
--7ºÅ£ºÎ´ÓÃ

x892009_g_CopySceneType=FUBEN_GODFIRE	--¸±±¾ÀàĞÍ,¶¨ÒåÔÚScriptGlobal.luaÀïÃæ
x892009_g_LimitMembers=1			--¿ÉÒÔ½ø¸±±¾µÄ×îĞ¡¶ÓÎéÈËÊı
x892009_g_TickTime=5				--»Øµ÷½Å±¾µÄÊ±ÖÓÊ±¼ä£¨µ¥Î»£ºÃë/´Î£©
x892009_g_LimitTotalHoldTime=360 	--360,1440¸±±¾¿ÉÒÔ´æ»îµÄÊ±¼ä£¨µ¥Î»£º´ÎÊı£©,Èç¹û´ËÊ±¼äµ½ÁË,ÔòÈÎÎñ½«»áÊ§°Ü--Ôİ¶¨°ëĞ¡Ê±
x892009_g_LimitTimeSuccess=500		--360,1440¸±±¾Ê±¼äÏŞÖÆ£¨µ¥Î»£º´ÎÊı£©,Èç¹û´ËÊ±¼äµ½ÁË,ÈÎÎñÍê³É
x892009_g_CloseTick=6				--¸±±¾¹Ø±ÕÇ°µ¹¼ÆÊ±£¨µ¥Î»£º´ÎÊı£©
x892009_g_NoUserTime=5			--¸±±¾ÖĞÃ»ÓĞÈËºó¿ÉÒÔ¼ÌĞø±£´æµÄÊ±¼ä£¨µ¥Î»£ºÃë£©
x892009_g_DeadTrans=0				--ËÀÍö×ªÒÆÄ£Ê½,0£ºËÀÍöºó»¹¿ÉÒÔ¼ÌĞøÔÚ¸±±¾,1£ºËÀÍöºó±»Ç¿ÖÆÒÆ³ö¸±±¾
x892009_g_Fuben_X=16				--½øÈë¸±±¾µÄÎ»ÖÃX
x892009_g_Fuben_Z=33				--½øÈë¸±±¾µÄÎ»ÖÃZ
--»¹Ã»¶¨Òå
x892009_g_TotalNeedKill=6			--ĞèÒªÉ±ËÀ¹ÖÎïÊıÁ¿

--**********************************
--ÈÎÎñÈë¿Úº¯Êı
--**********************************
function x892009_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )
    if sceneId == 2 then
		AddText( sceneId, "#{SXRW_090119_001}" )	--ÎÄ±¾£º×î½ü²»Öª´ÓºÎ´¦À´ÁËÊ®¶ş¸ö¶ñÈË,×Ô³ÆÊ®¶şÉ·ĞÇ,ÔÚÕâ´óÀíÄÚºáĞĞÎŞ¼É,ÓãÈâ°ÙĞÕ....ÂÔ	
		AddNumText( sceneId, x892009_g_ScriptId, "#{SXRW_090119_015}", 10, 1 )	--ÎÄ±¾£ºÇ°ÍùSinh TØ Lôi Ğài
		AddNumText( sceneId, x892009_g_ScriptId, "#{SXRW_090119_003}", 11, 2 )	--ÎÄ±¾£ºÉ±ĞÇ½éÉÜ
		--
		AddNumText( sceneId, x892009_g_ScriptId, "#{FBSD_150126_03}", 11, 3 )	--ÎÄ±¾£º¹ØÓÚ¸±±¾É¨µ´
    else
		AddText( sceneId, "#{SXRW_090119_001}" )	
		AddNumText( sceneId, x892009_g_ScriptId, "Ğßa ta v« ĞÕi Lı", 9, 4 )
    end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
--Ëæ»úÉú³É¹ÖÎï
--**********************************
function x892009_XuanGuai(sceneId, selfId )
    local shuzu = {}
    while getn(shuzu) < 6 do
        local pdcf = 0
        local seed = random(12)
        if getn(shuzu) > 0 then
            for i = 1,getn(shuzu) do
                if seed == shuzu[i] then
                    pdcf = 1
                end
            end
        end
        if pdcf == 0 then
            shuzu[getn(shuzu)+1] = seed
        end
    end
    return shuzu[1],shuzu[2],shuzu[3],shuzu[4],shuzu[5],shuzu[6]
end

--**********************************
--ÊÂ¼şÁĞ±íÑ¡ÖĞÒ»Ïî
--**********************************
function x892009_OnEventRequest( sceneId, selfId, targetId, eventId)
	if GetNumText() == 1 then
	    local ret, msg = x892009_CheckAccept( sceneId, selfId, targetId )
	    if 1 ~= ret then
			BeginEvent(sceneId)
				AddText(sceneId,msg)
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
	    end
	    local nearmembercount = GetNearTeamCount( sceneId, selfId )
	    x892009_MakeCopyScene( sceneId, selfId, nearmembercount )
	elseif GetNumText() == 2 then --É±ĞÇ½éÉÜ
	    BeginEvent( sceneId )
			AddText( sceneId, "#{SXRW_090119_069}" )	--ÎÄ±¾£º#YÉ±ĞÇÈÎÎñ#r#cfabf8fÁìÈ¡ÈÎÎñNPC£º#r¡¡¡¡#gfff0f0´óÀí£¨131,79£©¿İÈÙ´óÊ¦#g000000#W #r#cfabf8f½ÓÈÎÎñµÄÌõ¼ş£º#r#W¡¡¡¡Íæ¼ÒµÈ.....
	    EndEvent( sceneId )
	    DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 3 then --¸±±¾É¨µ´½éÉÜ
	    BeginEvent( sceneId )
			AddText( sceneId, "#{FBSD_150126_04}" )	--ÎÄ±¾£º#Y¹ØÓÚ¸±±¾É¨µ´#r#r#cfabf8fµãÊı»ñµÃ#r    #W»÷°Ü²»Í¬¸±±¾µÄ#G×î....
	    EndEvent( sceneId )
	    DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 4 then	--´«ËÍ»Ø´óÀí
        CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 130, 77 )
	end
end

--**********************************
--¼ì²â½ÓÊÜÌõ¼ş
--**********************************
function x892009_CheckAccept( sceneId, selfId, targetId )
--	if  1== 1 then
--		return 1,""
--	end

	--µÈ¼¶ÒªÇó70¼¶...
	if GetLevel(sceneId,selfId) < 70 then	
		return 0,"#{SXRW_090119_011}"
	end
	
	--ÒªÇó×é¶Ó...
	if LuaFnHasTeam(sceneId,selfId) ~= 1 then	
		return 0, "#{SXRW_090119_014}"
	end

	--ÊÇ²»ÊÇ¶Ó³¤....
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		return 0, "#{SXRW_090119_018}"	
	end

	--ÈËÊıÊÇ·ñ¹»....
	if GetTeamSize(sceneId,selfId) < 1 then
		return 0, "Ít nh¤t c¥n t± ğµi 1 ngß¶i"
	end

	--ÊÇ·ñ¶¼ÔÚ¸½½ü....
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	if GetTeamSize(sceneId,selfId) ~= NearTeamSize then
		return 0, "#{SXRW_090119_020}"
	end

	local Humanlist = {}
	local nHumanNum = 0

	--ÊÇ·ñÓĞÈË²»¹»70¼¶....
	for i=0, NearTeamSize-1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if GetLevel( sceneId, PlayerId ) < 70 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end
	end

	if nHumanNum > 0 then

		local msg = "#{SXRW_090119_027}"
		for i=0, nHumanNum - 2 do
			msg = msg .. Humanlist[i] .. ","
		end
		msg = msg .. Humanlist[nHumanNum - 1] .. "tu vi còn th¤p, dß¾i c¤p 70, có l¨ không nên ği thì t¯t."
		return 0, msg

	end

	nHumanNum = 0
	local CurDayTime = GetDayTime()
	for i=0, NearTeamSize-1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		local lastTime = GetMissionDataEx(sceneId, PlayerId, MD_SHENGSILEITAI)
		local lastDayTime = floor( lastTime / 100 )
		local lastDayCount = mod( lastTime, 100 )
		if CurDayTime > lastDayTime then
			lastDayTime = CurDayTime
			lastDayCount = 0
		end
		if lastDayCount >= 2 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end
	end

	if nHumanNum > 0 then
		local msg = "    "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. ","
		end
		msg = msg .. Humanlist[nHumanNum-1] .. "Hôm nay ğã khiêu chiªn quá 2 l¥n Sát Tinh."
		return 0, msg
	end
	return	1, msg
end

--**********************************
--½ÓÊÜ
--**********************************
function x892009_OnAccept( sceneId, selfId, targetId )
	
end

--**********************************
--·ÅÆú
--**********************************
function x892009_OnAbandon( sceneId, selfId )
	
end

--**********************************
--´´½¨¸±±¾
--**********************************
function x892009_MakeCopyScene( sceneId, selfId, nearmembercount)
    local teamemissdata = {}
    teamemissdata[1],teamemissdata[2],teamemissdata[3],teamemissdata[4],teamemissdata[5],teamemissdata[6] = x892009_XuanGuai(sceneId, selfId )

	--Ö¸Êı²ÎÊı
	local	param0	= 4;
	local	param1	= 3;

	--×îÖÕ½á¹û
	local nHumanLevel	= 0;

	--ÁÙÊ±±äÁ¿
	local mems		= {};
	local	tempMemlevel = 0;
	local	level0 = 0;
	local	level1 = 0;
	for	i = 0, nearmembercount - 1 do
		mems[i]	= GetNearTeamMember(sceneId, selfId, i);
		tempMemlevel = GetLevel(sceneId, mems[i]);
		level0	= level0 + (tempMemlevel ^ param0);
		level1	= level1 + (tempMemlevel ^ param1);
	end

	if level1 == 0 then
		nHumanLevel = 70;
	else
		nHumanLevel = level0/level1;
	end

    nHumanLevel = floor(nHumanLevel/10) * 10
	if nHumanLevel < 70 then
		nHumanLevel = 70;
	elseif nHumanLevel > 120 then
		nHumanLevel = 120
    end

	local leaderguid = LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, "shengsileitai.nav"); --µØÍ¼ÊÇ±ØĞëÑ¡È¡µÄ,¶øÇÒ±ØĞëÔÚConfig/SceneInfo.iniÀïÅäÖÃºÃ
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid);
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, x892009_g_NoUserTime*1000);
	LuaFnSetCopySceneData_Timer(sceneId, x892009_g_TickTime*1000);
	LuaFnSetCopySceneData_Param(sceneId, 0, x892009_g_CopySceneType);--ÉèÖÃ¸±±¾Êı¾İ,ÕâÀï½«0ºÅË÷ÒıµÄÊı¾İÉèÖÃÎª999,ÓÃÓÚ±íÊ¾¸±±¾ºÅ999(Êı×Ö×Ô¶¨Òå)
	LuaFnSetCopySceneData_Param(sceneId, 1, x892009_g_ScriptId);--½«1ºÅÊı¾İÉèÖÃÎª¸±±¾³¡¾°ÊÂ¼ş½Å±¾ºÅ
	LuaFnSetCopySceneData_Param(sceneId, 2, 0);--ÉèÖÃ¶¨Ê±Æ÷µ÷ÓÃ´ÎÊı
	LuaFnSetCopySceneData_Param(sceneId, 3, -1);--ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ, ³õÊ¼»¯
	LuaFnSetCopySceneData_Param(sceneId, 4, 0);--ÉèÖÃ¸±±¾¹Ø±Õ±êÖ¾, 0¿ª·Å,1¹Ø±Õ
	LuaFnSetCopySceneData_Param(sceneId, 5, 0);--ÉèÖÃÀë¿ªµ¹¼ÆÊ±´ÎÊı
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId)); --±£´æ¶ÓÎéºÅ
	LuaFnSetCopySceneData_Param(sceneId, 7, 0) ;--É±ËÀBossµÄÊıÁ¿
	LuaFnSetCopySceneData_PvpRuler( sceneId, 9 )

	for i = 8,13 do
	    if teamemissdata[i - 7] ~= nil then
	        LuaFnSetCopySceneData_Param( sceneId, i,teamemissdata[i-7] )
	    else
	        LuaFnSetCopySceneData_Param( sceneId, i,0 )
	    end
	end

	local x,z = GetWorldPos( sceneId, selfId )		
    LuaFnSetSceneLoad_Monster( sceneId, "shengsileitai_monster.ini" )
	local CopyScene_LevelGap = 31
	LuaFnSetCopySceneData_Param(sceneId, CopyScene_LevelGap, nHumanLevel) --¼¶±ğ²î,CopyScene_LevelGap ÔÚ scene.lua ÖĞ¸³Öµ
	local bRetSceneID = LuaFnCreateCopyScene(sceneId); --³õÊ¼»¯Íê³Éºóµ÷ÓÃ´´½¨¸±±¾º¯Êı
	BeginEvent(sceneId)
	if bRetSceneID > 0 then
		AddText(sceneId,"Phó bän tÕo thành công!");
	else
		AddText(sceneId,"Phó bän s¯ lßşng ğã ğÕt gi¾i hÕn, vui lòng ch¶ mµt chút thØ lÕi!");
	end
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)
end

--**********************************
--¼ÌĞø
--**********************************
function x892009_OnContinue( sceneId, selfId, targetId )
	
end

--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔÌá½»
--**********************************
function x892009_CheckSubmit( sceneId, selfId )
	
end

--**********************************
--Ìá½»
--**********************************
function x892009_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	
end

--**********************************
--Íæ¼ÒÊıÖµ²Ù×÷
--**********************************
function x892009_AddPlayerPrize(sceneId)
	local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanNum-1  do
		local PlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if LuaFnIsObjValid( sceneId, PlayerId ) == 1 and LuaFnIsCanDoScriptLogic( sceneId, PlayerId ) == 1 then
			local nTeamLeader = GetTeamLeader(sceneId,PlayerId);
			AddGlobalCountNews( sceneId,"#{SXRW_090119_038}"..GetName(sceneId,nTeamLeader).."#{SXRW_090119_039}#{SXRW_090119_040}")
			break;
		end
	end
	
	
end
--**********************************
--¹ÖÎïËÀÍö
--**********************************
function x892009_OnDie(sceneId, objId, killerId)
--  CallScriptFunction( 898992, "MonsterOnDie", sceneId, objId, killerId,1 )
	--\tlbb\Public\Data\Script\obj\monster\petdropper.lua
    CallScriptFunction( 501000, "OnDie", sceneId, objId, killerId)	
end
--**********************************
--É±ËÀ¹ÖÎï»òÍæ¼Ò
--**********************************
function x892009_OnKillObject( sceneId, selfId, objdataId ,objId )
	
end

--**********************************
--½øÈëÇøÓòÊÂ¼ş
--**********************************
function x892009_OnEnterZone( sceneId, selfId, zoneId )
	
end

--**********************************
--µÀ¾ß¸Ä±ä
--**********************************
function x892009_OnItemChanged( sceneId, selfId, itemdataId )
end

--**********************************
--¸±±¾ÊÂ¼ş
--**********************************
function x892009_OnCopySceneReady( sceneId, destsceneId )
	LuaFnSetCopySceneData_Param(destsceneId, 3, sceneId);--ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ
	local leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId) ;
	local leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid);
	NewWorld( sceneId,leaderObjId, destsceneId, x892009_g_Fuben_X, x892009_g_Fuben_Z)
	local nearmembercount = GetNearTeamCount( sceneId, leaderObjId )
	local member
	for	i=0, nearmembercount - 1 do
		member = GetNearTeamMember( sceneId, leaderObjId, i )
		if LuaFnIsCanDoScriptLogic( sceneId, member ) == 1 then
			NewWorld( sceneId, member, destsceneId, x892009_g_Fuben_X, x892009_g_Fuben_Z )
		end
	end
end

--**********************************
--ÓĞÍæ¼Ò½øÈë¸±±¾ÊÂ¼ş
--**********************************
function x892009_OnPlayerEnter( sceneId, selfId )

	--ÉèÖÃËÀÍöºó¸´»îµãÎ»ÖÃ
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%50", "%50", "%50", sceneId, x892009_g_Fuben_X, x892009_g_Fuben_Z );

	local lastTime = GetMissionDataEx(sceneId, selfId, MD_SHENGSILEITAI)
	local lastDayTime = floor( lastTime / 100 )
	local lastDayCount = mod( lastTime, 100 )
	local CurDayTime = GetDayTime()
	if CurDayTime > lastDayTime then
		lastDayTime = CurDayTime
		lastDayCount = 0
	end
	lastDayCount = lastDayCount + 1
	lastTime = lastDayTime * 100 + lastDayCount
	SetMissionDataEx(sceneId, selfId, MD_SHENGSILEITAI,lastTime)
	if lastDayCount > 2 then
		x892009_KickOut( sceneId, selfId )
	end

	--´´½¨³õÊ¼NPC....
	local nHumanLevel = LuaFnGetCopySceneData_Param(sceneId, 31)
	local nCount = GetMonsterCount(sceneId)
	if nCount < 2 then
		for i = 1,6 do
			local BossId = LuaFnGetCopySceneData_Param(sceneId, i+7)
			if BossId ~= 0 then
				local objId = LuaFnCreateMonster(sceneId, x892009_g_BossID[nHumanLevel][BossId], 46, 16+i*4, 19, 0, x892009_g_BossScript[BossId] )
				SetUnitReputationID(sceneId, objId, objId, 0)
				SetCharacterTitle(sceneId, objId, x892009_g_BossTitle[BossId])
				SetObjDir(sceneId,objId, 18 )
			end
		end
	end
end

--**********************************
--ÓĞÍæ¼ÒÔÚ¸±±¾ÖĞËÀÍöÊÂ¼ş
--**********************************
function x892009_OnHumanDie( sceneId, selfId, killerId )
	
end

--**********************************
--Ë¢ĞÂÀŞÌ¨É·ĞÇ
--**********************************
function x892009_RefreshNewMonster(sceneId,selfId,targetId)
	--ÊÇ²»ÊÇ¶Ó³¤....
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		x892009_NotifyTip( sceneId, selfId, "#{SXGWTZ_150415_09}" )--ÎÄ±¾£º#HÖ»ÓĞ¶Ó³¤²ÅÄÜ¿ªÆôÌôÕ½
		return
	end
	
	BeginEvent(sceneId)
		AddText(sceneId,"#{SXGWTZ_150415_03}")--ÎÄ±¾ÈêµÈĞ¡¶ù,ÑÛÇ°µÄÕ½¶·»¹Î´½â¾ö,ÄÑµÀ»¹ÍıÏëÌôÕ½ÎÒÂğ£¿....ÂÔ
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼ş
--**********************************
function x892009_OnCopySceneTimer( sceneId, nowTime )
	--¸±±¾Ê±ÖÓ¶ÁÈ¡¼°ÉèÖÃ
	local TickCount = LuaFnGetCopySceneData_Param(sceneId, 2) ;--È¡µÃÒÑ¾­Ö´ĞĞµÄ¶¨Ê±´ÎÊı
	TickCount = TickCount+1 ;
	LuaFnSetCopySceneData_Param(sceneId, 2, TickCount);--ÉèÖÃĞÂµÄ¶¨Ê±Æ÷µ÷ÓÃ´ÎÊı
	local CopyScene_LevelGap = 31
	local nHumanLevel = LuaFnGetCopySceneData_Param(sceneId, CopyScene_LevelGap) --¼¶±ğ²î,CopyScene_LevelGap ÔÚ scene.lua ÖĞ¸³Öµ

	--¸±±¾¹Ø±Õ±êÖ¾
	leaveFlag = LuaFnGetCopySceneData_Param(sceneId, 4) ;
	if TickCount == 1 then
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓĞÈË,×¼±¸³ö¹Ö
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			BeginEvent(sceneId)
				local nBossId = LuaFnGetCopySceneData_Param(sceneId,x892009_g_MissBoss[1])
				strText = format("%s giây sau s¨ gia nh§p chiªn ğ¤u, vui lòng chu¦n b¸ sÇn sàng!",x892009_g_BossTitle[nBossId],x892009_g_BossName[nBossId],10)
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])
		end
	end


	if TBsytiemer ~= nil and  TickCount == TBsytiemer then
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓĞÈË,×¼±¸³ö¹Ö	   		
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			if TBsytiemer1 < 7 then	
				delmiss = LuaFnGetCopySceneData_Param(sceneId,x892009_g_MissBoss[TBsytiemer1-1])
				local nMonsterNum = GetMonsterCount(sceneId)
				for j=0, nMonsterNum-1 do
					local MonsterId = GetMonsterObjID(sceneId,j)
					local MosDataID = GetMonsterDataID(sceneId, MonsterId )
					if MosDataID == x892009_g_BossID[nHumanLevel][delmiss] then
						SetUnitReputationID(sceneId, MonsterId, MonsterId, 28)
						SetPos(sceneId, MonsterId, 30, 32)
						LuaFnSendSpecificImpactToUnit(sceneId, MonsterId, MonsterId, MonsterId,18,0)
						break
					end
				end
			else
				delmiss = LuaFnGetCopySceneData_Param(sceneId,x892009_g_MissBoss[6])
				--±éÀú³¡¾°ÖĞËùÓĞµÄ¹Ö....¸üĞÂBOSSÖØ½¨×´Ì¬....
				local nMonsterNum = GetMonsterCount(sceneId)
				for k=0, nMonsterNum-1 do
					local MonsterId = GetMonsterObjID(sceneId,k)
					local MosDataID = GetMonsterDataID( sceneId, MonsterId )
					if MosDataID == x892009_g_BossID[nHumanLevel][delmiss] then
						SetUnitReputationID(sceneId, MonsterId, MonsterId, 28)
						SetPos(sceneId, MonsterId, 30, 32)
						LuaFnSendSpecificImpactToUnit(sceneId, MonsterId, MonsterId, MonsterId,18,0)
						break
					end
				end
			end
			BeginEvent(sceneId)
				strText = format("%s Gia nh§p chiªn ğ¤u#{SXRW_090714_127}",x892009_g_BossTitle[delmiss],x892009_g_BossName[delmiss])
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])     
		end
		TBsytiemer = nil
		TBsytiemer1 = nil
	end

	local a,b = x892009_SetFubenTimer( sceneId, 0,2 )
	if a ~= 0 and b ~= 0 then
		TBsytiemer = a
		TBsytiemer1 = b
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓĞÈË,×¼±¸³ö¹Ö
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			BeginEvent(sceneId)
			if b <= 7 then
				local nBossId = LuaFnGetCopySceneData_Param(sceneId,x892009_g_MissBoss[b-1])
				strText = format("Kª tiªp sát tinh s¨ %s giây sau chü ğµng xu¤t hi®n, ğµi trß·ng cùng v¾i tùy ı còn lÕi Sát Tinh ğ¯i v¾i thoÕi ğ«u có th¬ trñc tiªp m· khiêu chiªn!",x892009_g_BossName[nBossId],(a-TickCount)*5)
			end
			AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])
		end
	end

    if TickCount == 2 then
		--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓĞÈË,×¼±¸³ö¹Ö
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			local miss = LuaFnGetCopySceneData_Param(sceneId, x892009_g_MissBoss[1])
			local nMonsterNum = GetMonsterCount(sceneId)
			for j=0, nMonsterNum-1 do
	            local MonsterId = GetMonsterObjID(sceneId,j)
	            local MosDataID = GetMonsterDataID(sceneId, MonsterId )
	            if MosDataID == x892009_g_BossID[nHumanLevel][miss] then
					SetUnitReputationID(sceneId, MonsterId, MonsterId, 28)
					SetPos(sceneId, MonsterId, 30, 32)
					LuaFnSendSpecificImpactToUnit(sceneId, MonsterId, MonsterId, MonsterId,18,0)
					break
                end
			end
			BeginEvent(sceneId)
	            strText = format("Có th¬ khiêu chiªn %s-%s!",x892009_g_BossTitle[miss],x892009_g_BossName[miss])
	            AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,mems[i])                
        end
    end

	if leaveFlag == 1 then --ĞèÒªÀë¿ª
		--Ôö¼ÓÉ¨µ´µã¡¾×¢Òâ,´Ë´¦×Ô´ø±éÀú,²»ĞèÒªÔÙ´Î±éÀú¡¿2021-2-15 21:54:34 Ò×Çà
		LuaFnAddSweepPointByID(sceneId, selfId,3,10)
		--Àë¿ªµ¹¼ÆÊ±¼äµÄ¶ÁÈ¡ºÍÉèÖÃ
		leaveTickCount = LuaFnGetCopySceneData_Param(sceneId, 5) ;
		leaveTickCount = leaveTickCount+1 ;
		LuaFnSetCopySceneData_Param(sceneId, 5, leaveTickCount) ;
		if leaveTickCount == x892009_g_CloseTick then --µ¹¼ÆÊ±¼äµ½,´ó¼Ò¶¼³öÈ¥°É
			oldsceneId = LuaFnGetCopySceneData_Param(sceneId, 3) ;--È¡µÃ¸±±¾Èë¿Ú³¡¾°ºÅ
			--½«µ±Ç°¸±±¾³¡¾°ÀïµÄËùÓĞÈË´«ËÍ»ØÔ­À´½øÈëÊ±ºòµÄ³¡¾°
			local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
			local mems = {}
			for	i=0,membercount-1 do
				mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
				x892009_KickOut( sceneId, mems[i] )
				----µ÷ÓÃÍ¬Ò»¸öº¯ÊıNewWorld( sceneId, mems[i], oldsceneId, x892009_g_Back_X, x892009_g_Back_Z )
			end
		elseif leaveTickCount<x892009_g_CloseTick then
			oldsceneId = LuaFnGetCopySceneData_Param(sceneId, 3) ;--È¡µÃ¸±±¾Èë¿Ú³¡¾°ºÅ
			--Í¨Öªµ±Ç°¸±±¾³¡¾°ÀïµÄËùÓĞÈË,³¡¾°¹Ø±Õµ¹¼ÆÊ±¼ä
			local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
			local mems = {}
			for	i=0,membercount-1 do
				mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)
				-- ¸ø¹¤×Êµã by ĞÄÓïÄÑËß 2020-7-5 23:10:18
				CallScriptFunction( 002102, "AddSalary", sceneId, mems[i],7,13)
				BeginEvent(sceneId)
					strText = format("Các hÕ s¨ %d giây sau ğó r¶i khöi Bän Ğ°!", (x892009_g_CloseTick-leaveTickCount)*x892009_g_TickTime )
					AddText(sceneId,strText);
				EndEvent(sceneId)
				DispatchMissionTips(sceneId,mems[i])
			end
		end
	elseif TickCount == x892009_g_LimitTimeSuccess then
		--´Ë´¦ÉèÖÃÓĞÊ±¼äÏŞÖÆµÄÈÎÎñÍê³É´¦Àí
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)

  			BeginEvent(sceneId)
  				AddText(sceneId,"Nhi®m vø ğã ğªn gi¶, hoàn thành!");
  			EndEvent(sceneId)
  			DispatchMissionTips(sceneId,mems[i])	
		end
		--ÉèÖÃ¸±±¾¹Ø±Õ±êÖ¾
		LuaFnSetCopySceneData_Param(sceneId, 4, 1) ;
	elseif TickCount == x892009_g_LimitTotalHoldTime then --¸±±¾×ÜÊ±¼äÏŞÖÆµ½ÁË
		--´Ë´¦ÉèÖÃ¸±±¾ÈÎÎñÓĞÊ±¼äÏŞÖÆµÄÇé¿ö,µ±Ê±¼äµ½ºó´¦Àí...
		local membercount = LuaFnGetCopyScene_HumanCount(sceneId)
		local mems = {}
		for	i=0,membercount-1 do
			mems[i] = LuaFnGetCopyScene_HumanObjId(sceneId,i)

  			BeginEvent(sceneId)
  				AddText(sceneId,"Nhi®m vø th¤t bÕi, vßşt quá th¶i gian!");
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
function x892009_KickOut( sceneId, objId )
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
		x = 131 --½øÈëÊ±µÄ×ø±êX
		z = 82 --½øÈëÊ±µÄ×ø±êZ
	end
	if LuaFnIsObjValid( sceneId, objId ) == 1 then
	    NewWorld( sceneId, objId, oldsceneId, x, z )
	end
	
end
--**********************************
-- ¶Ô»°´°¿ÚĞÅÏ¢ÌáÊ¾
--**********************************
function x892009_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ÆÁÄ»ÖĞ¼äĞÅÏ¢ÌáÊ¾
--**********************************
function x892009_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
-- ¼ì²â¿ª·ÅÊ±¼ä
--**********************************
function x892009_IsActivityOpen(sceneId)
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
function x892009_IsActivityOpen2(sceneId)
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
function x892009_ToMax( sceneId, selfId, killerId ,guildName,maxCount )
	PK_MAXCOUNTGUILD=guildName
	PK_MAXCOUNT=maxCount
end
--**********************************
-- È«ÇòÍ¨¸æ
--**********************************
function x892009_GlobalCountNews( sceneId, selfId, targetId,str )
	AddGlobalCountNews( sceneId, str )
end
--**********************************
--ÌáÊ¾ËùÓĞ¸±±¾ÄÚÍæ¼Ò....
--**********************************
function x892009_TipAllHuman( sceneId, Str )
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
--ÕäÊŞ×°±¸µô°ü
--**********************************
function x892009_OnDropBoxFromBoss(sceneId,selfId,nIndex)
	--38000639
	--20301007
	local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
	for i = 0, nHumanNum - 1 do
	    local nObjId = LuaFnGetCopyScene_HumanObjId( sceneId, i )
        local nRand = random(100)
		local nDorpItemNum = 0;
		local nDorpItemMax = 4;--2019-11-3 15:25:12 åĞÒ£×ÓĞŞÕı,µ×²ã×î´óÊıÁ¿Îª4
		if nRand <= 30 and nDorpItemNum < nDorpItemMax then
			--³¤Éú²İ
			AddMonsterDropItem( sceneId, selfId, nObjId,38000639 );
			nDorpItemNum = nDorpItemNum + 1;
		end
		if nRand <= 50 and nDorpItemNum < nDorpItemMax then
			--Ê¥ÊŞÁÛ
			AddMonsterDropItem( sceneId, selfId, nObjId,20301007 );
			nDorpItemNum = nDorpItemNum + 1;
		end	
		if nRand <= 45 and nDorpItemNum < nDorpItemMax then
			--»»ÑÕµ¤
			AddMonsterDropItem( sceneId, selfId, nObjId,30502007 );
			nDorpItemNum = nDorpItemNum + 1;
		end		
		if nRand <= 45 and nDorpItemNum < nDorpItemMax then
			--»ê±ùÖé1¼¶
			AddMonsterDropItem( sceneId, selfId, nObjId,20310117 );
			nDorpItemNum = nDorpItemNum + 1;
		end
		if nRand <= 25 and nDorpItemNum < nDorpItemMax then
			--µñÎÆÊ´¿Ì
			AddMonsterDropItem( sceneId, selfId, nObjId,30503149 );
			nDorpItemNum = nDorpItemNum + 1;
		end	
		if nRand <= 25 and nDorpItemNum < nDorpItemMax then
			--ÈÛ½ğ·Û
			AddMonsterDropItem( sceneId, selfId, nObjId,30503150 );
			nDorpItemNum = nDorpItemNum + 1;
		end
		if nRand <= 35 and nDorpItemNum < nDorpItemMax then
			--½ğ²ÏË¿
			AddMonsterDropItem( sceneId, selfId, nObjId,20310167 );
			nDorpItemNum = nDorpItemNum + 1;
		end	
		if nRand <= 55 and nDorpItemNum < nDorpItemMax then
			--¹¦Á¦µ¤
			AddMonsterDropItem( sceneId, selfId, nObjId,38000655 );
			nDorpItemNum = nDorpItemNum + 1;
		end		
		if nRand <= 55 and nDorpItemNum < nDorpItemMax then
			--500Ôª±¦Æ±
			AddMonsterDropItem( sceneId, selfId, nObjId,30008090 );
			nDorpItemNum = nDorpItemNum + 1;
		end
		--BOSSËÀÍö¼ÇÂ¼
		local nBossDataTab = {231,231,232,232,233,233,234,234,235,235,236,236}
		local nBossData = GetMissionDataEx(sceneId,nObjId,nBossDataTab[nIndex]);
		if mod(nIndex,2) == 0 then
			nBossData = nBossData + 10000;
		else
			nBossData = nBossData + 1;
		end
		SetMissionDataEx(sceneId,nObjId,nBossDataTab[nIndex],nBossData);
    end
end
--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼ş
--**********************************
function x892009_SetFubenTimer( sceneId, nowTime,tabey )
    if tabey == 1 then
		Timer = LuaFnGetCopySceneData_Param(sceneId, 2) ;--È¡µÃÒÑ¾­Ö´ĞĞµÄ¶¨Ê±´ÎÊı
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
--**********************************
--ĞÑÄ¿ÌáÊ¾
--**********************************
function x892009_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

