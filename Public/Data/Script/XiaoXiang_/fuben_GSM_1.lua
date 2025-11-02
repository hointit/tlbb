--¹ÛÉ½º£¸±±¾£º¹ÅÍ­È¸Ì¨

--½Å±¾ºÅ
x931121_g_ScriptId 		= 931121
x931121_g_CopySceneType = 9888888		--¸±±¾ÀàĞÍ£¬¶¨ÒåÔÚScriptGlobal.luaÀïÃæ
x931121_g_TickTime		= 1				--»Øµ÷½Å±¾µÄÊ±ÖÓÊ±¼ä£¨µ¥Î»£ºÃë/´Î£©
x931121_g_NoUserTime	= 10			--¸±±¾ÖĞÃ»ÓĞÈËºó¿ÉÒÔ¼ÌĞø±£´æµÄÊ±¼ä£¨µ¥Î»£ºÃë£©
x931121_g_Fuben_X		= 96			--½øÈë¸±±¾µÄÎ»ÖÃX
x931121_g_Fuben_Z		= 96			--½øÈë¸±±¾µÄÎ»ÖÃZ
x931121_g_FuBenTime		= 1*60*60		--¸±±¾¹Ø±ÕÊ±¼ä....
--BOSS±í....
x931121_g_BOSSList =
{
	["JiuMoZhi_NPC1"]	= { DataID=42454, Title="", posX=96, posY=90, Dir=27, BaseAI=21, AIScript=242, ScriptID=931121},
	["JiuMoZhi_NPC2"]	= { DataID=42455, Title="", posX=96, posY=102, Dir=18, BaseAI=21, AIScript=242, ScriptID=931121},
	["JiuMoZhi_NPC3"]	= { DataID=42453, Title="", posX=102, posY=97, Dir=0, BaseAI=12, AIScript=242, ScriptID=931121},
	["JiuMoZhi_NPC4"]	= { DataID=42464, Title="", posX=91, posY=96, Dir=0, BaseAI=21, AIScript=242, ScriptID=931121},

}

--ÄÑ¶ÈÒ»£º¿É¹¥»÷µÄ¹ÖÎïID
x931121_BossData={
--À©Õ¹¼¼ÄÜID £¬¹ÖÎïID£¬BOSSÃû×Ö
[1]={361,51046,"Minh Giáo"},
[2]={363,51036,"Võ Ğang"},
[3]={367,51037,"Thiªu Lâm"},
[4]={362,51042,"Tiêu Dao"},
[5]={364,51039,"Nga Mi"},
[6]={366,51045,"Thiên S½n"},
[7]={365,51044,"Tinh Túc"},
[8]={371,51043,"Thiên Long"},
[9]={368,51038,"Cái Bang"},
[10]={360,51040,"QuÖ C¯c"},
[11]={369,51041,"Mµ Dung "},
[12]={370,51047,"Ğß¶ng Môn"},--ĞèÒªĞŞ¸Ä
-- [13]={342,51048,"Ğào Hoa Phän Ğ°"},
-- [14]={343,51049,"Ğào Hoa Phän Ğ° B¸ Thß½ng"},
-- [15]={344,51050,"Ğào Hoa Phän Ğ° BÕo Nµ"},

}

--³¡¾°±äÁ¿Ë÷Òı....ÊÇ·ñ¿ÉÒÔÌôÕ½Ä³¸öBOSSµÄ±ê¼Ç....
-- 0=²»ÄÜÌôÕ½ 1=¿ÉÒÔÌôÕ½ 2=ÒÑ¾­ÌôÕ½¹ıÁË
x931121_g_IDX_BattleFlag_JiuMoZhi	= 8  --ÌôÕ½±ê¼Ç

x931121_g_IDX_BattleFlag_MuRongFu	= 10
x931121_g_IDX_BattleFlag_Shuangzi	= 11
x931121_g_IDX_BattleFlag_DingChunQiu= 12
x931121_g_IDX_FuBenOpenTime			= 13	--¸±±¾½¨Á¢µÄÊ±¼ä....
x931121_g_IDX_FuBenLifeStep			= 14	--¸±±¾ÉúÃüÆÚµÄstep....(°üÀ¨½¨Á¢NPC....¹Ø±Õµ¹¼ÆÊ±ÌáÊ¾....)
--³¡¾°±äÁ¿Ë÷Òı....Í¨ÓÃµÄ¹ÅÍ­È¸Ì¨¼ÆÊ±Æ÷....Ö÷ÒªÓÃÓÚ¼¤»îBOSSÕ½¶·....
x931121_g_IDX_PMFTimerStep			= 15
x931121_g_IDX_PMFTimerScriptID		= 16
--³¡¾°±äÁ¿Ë÷Òı....ÎÚÀÏ´óËÀÍöµÄ¼ÆÊ±Æ÷....ÓÃÓÚ´¦ÀíËÀÍöÂß¼­....
x931121_g_IDX_MuRongFuDieStep		= 17
x931121_g_IDX_MuRongFuDieScriptID	= 18

x931121_g_IDX_MuRongFuDiePosX		= 19 
x931121_g_IDX_MuRongFuDiePosY		= 20
--**********************************
--ÈÎÎñÈë¿Úº¯Êı....
--**********************************
function x931121_OnDefaultEvent( sceneId, selfId, targetId )
	local GuanKa = "CØa thÑ 1"
	local nGuanKa = 1
	BeginEvent(sceneId)
		if  LuaFnGetName( sceneId, targetId ) == "Ninh ºc" then
			AddText( sceneId, "#e336600#gfff0f5Hi®p chi ğÕi giä, vì nß¾c vì dân, sinh tØ không tiªc. th¤y b¤t bình ta cái bang ğ® tØ ti®n ğªn quän thßşng quan tâm!" )
			GuanKa = "CØa thÑ 1"
			nGuanKa = 1
		end
		if  LuaFnGetName( sceneId, targetId ) == "Hi®p Du®" then
			AddText( sceneId, "#e660066#gFFFF00Ta biªt giang h° gian r¤t nhi«u sñ tình, không phäi mµt thanh ğao có th¬ giäi quyªt . Nhßng sau khi nhìn th¤y r¤t nhi«u h¡c ám v¾i máu tß½i, Minh Tôn nói cho ta biªt, ta mu¯n giªt ngß¶i." )
			GuanKa = "CØa thÑ 2"
			nGuanKa = 2
		end
		if  LuaFnGetName( sceneId, targetId ) == "Mµ Dung CØu" then
			AddText( sceneId, "#e0000ff#g0ceff3Ta mµ dung s½n trang tuy nói dî hòa vi quı, nhßng môn hÕ ğ® tØ g£p nÕn ta có th¬ nào khoanh tay ğÑng nhìn, sß ğ® các hÕ ch¶, sß huynh này t¾i cÑu ngß½i!" )
			GuanKa = "CØa thÑ 3"
			nGuanKa = 3
		end
		if  LuaFnGetName( sceneId, targetId ) == "Chu Linh Vû" then
			AddText( sceneId, "#e0000ff#g28f1ffXem ra võ lâm s¾m quên ta phái t± sß Thiên S½n Ğ°ng Lão oai danh, Hß cung chü có l®nh, các hÕ tr¯n không thoát ğâu!" )
			GuanKa = "CØa thÑ 4"
			nGuanKa = 4
		end
		AddText( sceneId, "#GCác hÕ chu¦n b¸ t¯t chiªn ğ¤u chßa!" )
		AddNumText( sceneId, x931121_g_ScriptId, "B¡t ğ¥u khiêu chiªn "..GuanKa,6 ,nGuanKa  )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x931121_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nID={
		[1]={1,4,10},[2]={6,2,5},[3]={11,7,9},[4]={8,3,12},--µÚÒ»¹Ø
		-- [5]={1,4,10},[6]={6,2,5},[7]={11,7,9},[8]={8,3,12},[8]={13,0,0},--µÚ¶ş¹Ø
		-- [8]={13,14,15},
	}
	local BossName={
		[1]={"Viêm Ğ° Nam","Thanh Vân Løc Ly","C¯c V¸ ¿½ng"},[2]={"Chï Mµc Lan","Thái Bµc Dß½ng","C¦m Thß"},[3]={"Mµ Dung Di­n Bác","Tía Tô","Trình Vû An Ca"},[4]={"ĞoÕn Quân","Tr¯ng Sanh","Ğß¶ng HÕc Lam"},--µÚÒ»¹Ø
		[5]={1,4,10},[6]={6,2,5},[7]={11,7,9},[8]={8,3,12},[8]={13,0,0},--µÚ¶ş¹Ø
		[8]={13,14,15},
	}
	
	if GetNumText() < 6 and GetNumText() > 0 then
		--ÊÇ²»ÊÇ¶Ó³¤....
		if GetTeamLeader(sceneId,selfId) ~= selfId then
			BeginEvent(sceneId)
				AddText( sceneId, "#{PMF_20080521_07}" ) --È¥½ĞÄãÃÇµÄ¶Ó³¤À´¡£
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		
		end	
		--¼ì²éÉùÍûID
		-- if  GetUnitReputationID(sceneId,targetId,targetId) ~= 8 then
			-- BeginEvent( sceneId ) 
				-- AddText( sceneId, "#GÄúµÄ¶ÓÎéÒÑ¾­¿ªÊ¼Õ½¶·ÁË£¬Çë²»ÒªÖØ¸´Ë¢¹Ö£¡" )
			-- EndEvent( sceneId )
			-- DispatchEventList( sceneId, selfId, targetId )
			-- return 
		-- end		
		--Õ½¶·±ê¼Ç
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_BattleFlag_JiuMoZhi, 1 )	
		--È«¶ÓÌáĞÑ
		x931121_TipAllHuman( sceneId, "B¡t ğ¥u chiªn ğ¤u" )
		--ÉèÖÃ¹ÖÎïÉùÍûID
		--SetUnitReputationID(sceneId, targetId, targetId, 28)
		-- --ÉèÖÃNPC AIÀàĞÍ
		--SetNPCAIType(sceneId, targetId,27)	
		-- --¹Ø±ÕNPC¶Ô»°´°¿Ú....
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000)	

		if GetNumText() == 1 then
			LuaFnDeleteMonster( sceneId, targetId )
			for i = 1,3 do	
				local nBossID = nID[GetNumText()][i]
				if nBossID ~= 0 then 
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê£¬Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931121_BossData[nBossID][2], 96+rr, 96+rr, 27, x931121_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï£¬·µ»Ø¹ÖÎïµÄnObjID
					--LuaFnDisableMonsterDropBox(sceneId, nObjID);				--½ûÓÃ¹ÖÎïµôÂä°ü
					SetCharacterName(sceneId,nObjID,BossName[GetNumText()][i])				--ÉèÖÃBOSSÃû×Ö
					--LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+CengShu-1, 0)	--¸øBOSS Ò»¸öÉËº¦BUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)				--¸øBOSS Ò»¸öÃâÒßBUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)				--¸øBOSS Ò»¸öÌØĞ§BUFF
					SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))									--¸øBOSS ÉèÖÃÑªÁ¿
				end
			end
			-- for i=0,nHumanCount-1 do
				-- local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)	--¶ÁÈ¡³¡¾°Íæ¼Ò²ÎÊıĞÅÏ¢
				-- BroadMsgByChatPipe(sceneId, nHumanId, "@*;SrvMsg;DBD:×¢Òâ:"..GetName(sceneId,nObjID).." ³öÏÖ"..BossName[GetNumText()][i], 0);
				-- LuaFnSendSpecificImpactToUnit(sceneId, nHumanId, nHumanId, nHumanId, 18, 0)			--¸øÍæ¼ÒÒ»¸ö Éı¼¶ÌØĞ§BUFF
			-- end
		
		end
		
		if GetNumText() == 2 then
			LuaFnDeleteMonster( sceneId, targetId )
			for i = 1,3 do	
				local nBossID = nID[GetNumText()][i]
				if nBossID ~= 0 then 
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê£¬Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931121_BossData[nBossID][2], 96+rr, 96+rr, 27, x931121_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï£¬·µ»Ø¹ÖÎïµÄnObjID
					--LuaFnDisableMonsterDropBox(sceneId, nObjID);				--½ûÓÃ¹ÖÎïµôÂä°ü
					SetCharacterName(sceneId,nObjID,BossName[GetNumText()][i])				--ÉèÖÃBOSSÃû×Ö
					--LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+CengShu-1, 0)	--¸øBOSS Ò»¸öÉËº¦BUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)				--¸øBOSS Ò»¸öÃâÒßBUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)				--¸øBOSS Ò»¸öÌØĞ§BUFF
					SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))									--¸øBOSS ÉèÖÃÑªÁ¿
				end
			end

			
		end
		if GetNumText() == 3 then
			LuaFnDeleteMonster( sceneId, targetId )
			for i = 1,3 do	
				local nBossID = nID[GetNumText()][i]
				if nBossID ~= 0 then 
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê£¬Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931121_BossData[nBossID][2], 96+rr, 96+rr, 27, x931121_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï£¬·µ»Ø¹ÖÎïµÄnObjID
					--LuaFnDisableMonsterDropBox(sceneId, nObjID);				--½ûÓÃ¹ÖÎïµôÂä°ü
					SetCharacterName(sceneId,nObjID,BossName[GetNumText()][i])				--ÉèÖÃBOSSÃû×Ö
					--LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+CengShu-1, 0)	--¸øBOSS Ò»¸öÉËº¦BUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)				--¸øBOSS Ò»¸öÃâÒßBUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)				--¸øBOSS Ò»¸öÌØĞ§BUFF
					SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))									--¸øBOSS ÉèÖÃÑªÁ¿
				end
			end

		end
		if GetNumText() == 4 then
			LuaFnDeleteMonster( sceneId, targetId )
			for i = 1,3 do	
				local nBossID = nID[GetNumText()][i]
				if nBossID ~= 0 then 
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê£¬Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931121_BossData[nBossID][2], 96+rr, 96+rr, 27, x931121_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï£¬·µ»Ø¹ÖÎïµÄnObjID
					--LuaFnDisableMonsterDropBox(sceneId, nObjID);				--½ûÓÃ¹ÖÎïµôÂä°ü
					SetCharacterName(sceneId,nObjID,BossName[GetNumText()][i])				--ÉèÖÃBOSSÃû×Ö
					--LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+CengShu-1, 0)	--¸øBOSS Ò»¸öÉËº¦BUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)				--¸øBOSS Ò»¸öÃâÒßBUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)				--¸øBOSS Ò»¸öÌØĞ§BUFF
					SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))									--¸øBOSS ÉèÖÃÑªÁ¿
				end
			end

		end
		
		return 0
	end 	
	
	
	--¼ì²âÊÇ·ñ¿ÉÒÔ½øÈë¸±±¾....
	local ret, msg = x931121_CheckCanEnter( sceneId, selfId, targetId )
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
	x931121_MakeCopyScene( sceneId, selfId )
end	

--**********************************
--ÁĞ¾ÙÊÂ¼ş
--**********************************
function x931121_OnEnumerate( sceneId, selfId, targetId )
	AddNumText( sceneId, x931121_g_ScriptId, "#GQuan S½n Häi: C± Ğ°ng Tß¾c Ğài", 10, 10 )
end

--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔ½øÈë´Ë¸±±¾....
--**********************************
function x931121_CheckCanEnter( sceneId, selfId, targetId )

	--ÊÇ·ñÓĞ¶ÓÎé....
	if LuaFnHasTeam(sceneId,selfId) ~= 1 then
		return 0, "#{PMF_20080521_02}"
	end

	--ÊÇ²»ÊÇ¶Ó³¤....
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		return 0, "#{PMF_20080521_03}"
	end	
	--ÈËÊıÊÇ·ñ¹»....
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

	--ÊÇ·ñÓĞÈË²»¹»90¼¶....
	for i=0, NearTeamSize-1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if GetLevel( sceneId, PlayerId ) < 100 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end
	end

	if nHumanNum > 1 then

		local msg = "    Trong ğµi ngû"
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " nhö h½n c¤p 100"
		return 0, msg

	end


	--ÊÇ·ñÓĞÈË½ñÌì×ö¹ı1´ÎÁË....
	nHumanNum = 0
	local CurDayTime = GetDayTime()
	for i=0, NearTeamSize-1 do

		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		local lastTime = GetMissionData( sceneId, PlayerId, XiaoXiang_GuanSanHaiTimes )
		local lastDayTime = floor( lastTime / 100 )
		local lastDayCount = mod( lastTime, 100 )
	
		if CurDayTime > lastDayTime then
			lastDayTime = CurDayTime
			lastDayCount = 0
		end

		if lastDayCount >= 1 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end

	end

	if nHumanNum > 10 then

		local msg = "    "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " hôm nay ğã khiêu chiªn quá 1 l¥n C± Ğ°ng Tß¾c Ğài."
		return 0, msg

	end
	return 1,msg

end

--**********************************
--´´½¨¸±±¾....
--**********************************
function x931121_MakeCopyScene( sceneId, selfId )
	local x = 0
	local z = 0
	x,z = LuaFnGetWorldPos(sceneId,selfId)
	leaderguid=LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, "tongquetai.nav")
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid)
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, x931121_g_NoUserTime*1000)
	LuaFnSetCopySceneData_Timer(sceneId, x931121_g_TickTime*1000)
	LuaFnSetCopySceneData_Param(sceneId, 0, x931121_g_CopySceneType)  	--¸±±¾ÀàĞÍ
	LuaFnSetCopySceneData_Param(sceneId, 1, x931121_g_ScriptId)  		--½Å±¾ºÅ
	LuaFnSetCopySceneData_Param(sceneId, 2, 0)
	LuaFnSetCopySceneData_Param(sceneId, 3, sceneId)    				--½øÈëµÄ³¡¾°
	LuaFnSetCopySceneData_Param(sceneId, 4, x)       					--½øÈëµÄx×ø±ê
	LuaFnSetCopySceneData_Param(sceneId, 5, z)      					--½øÈëµÄy×ø±ê
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId))  --¶ÓÎéid
	LuaFnSetCopySceneData_Param(sceneId, 7, 0)  
	for i=8, 31 do
		LuaFnSetCopySceneData_Param(sceneId, i, 0)
	end
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_BattleFlag_JiuMoZhi, 0 )  --ÌôÕ½±ê¼Ç 8 

	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_BattleFlag_MuRongFu, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_BattleFlag_Shuangzi, 0 )
	
	
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_BattleFlag_DingChunQiu, 0 )

	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenOpenTime, LuaFnGetCurrentTime() )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 0 )

	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerStep, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerScriptID, -1 )

	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieStep, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieScriptID, -1 )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosX, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosY, 0 )

	LuaFnSetSceneLoad_Area( sceneId, "tongquetai_area.ini" )
	LuaFnSetSceneLoad_Monster( sceneId, "tongquetai_monster.ini" )

	local bRetSceneID = LuaFnCreateCopyScene(sceneId)
	BeginEvent(sceneId)
		if bRetSceneID>0 then
			AddText(sceneId,"TÕo phó bän thành công!");
		else
			AddText(sceneId,"Phó bän s¯ lßşng ğã ğÕt gi¾i hÕn, vui lòng ch¶ mµt chút thØ lÕi!");
		end
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)

end

--**********************************
--¸±±¾ÊÂ¼ş....
--**********************************
function x931121_OnCopySceneReady( sceneId, destsceneId )
	--½øÈë¸±±¾µÄ¹æÔò
	-- 1£¬Èç¹ûÕâ¸öÍæ¼ÒÃ»ÓĞ×é¶Ó£¬¾Í´«ËÍÕâ¸öÍæ¼Ò×Ô¼º½øÈë¸±±¾
	-- 2, Èç¹ûÍæ¼ÒÓĞ¶ÓÎé£¬µ«ÊÇÍæ¼Ò²»ÊÇ¶Ó³¤£¬¾Í´«ËÍ×Ô¼º½øÈë¸±±¾
	-- 3£¬Èç¹ûÍæ¼ÒÓĞ¶ÓÎé£¬²¢ÇÒÕâ¸öÍæ¼ÒÊÇ¶Ó³¤£¬¾Í´«ËÍ×Ô¼ººÍ¸½½ü¶ÓÓÑÒ»Æğ½øÈ¥
	LuaFnSetCopySceneData_Param(destsceneId, 3, sceneId) --ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ
	leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId)
	leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid)
	if LuaFnIsCanDoScriptLogic( sceneId, leaderObjId ) ~= 1 then
		return
	end

	if LuaFnHasTeam( sceneId, leaderObjId ) == 0  then
		NewWorld( sceneId, leaderObjId, destsceneId, x931121_g_Fuben_X, x931121_g_Fuben_Z) ;
	else
		if IsCaptain(sceneId, leaderObjId) == 0  then
			NewWorld( sceneId, leaderObjId, destsceneId, x931121_g_Fuben_X, x931121_g_Fuben_Z) ;
		else
			local	nearteammembercount = GetNearTeamCount( sceneId, leaderObjId) 
			local mems = {}
			for	i=0,nearteammembercount-1 do
				mems[i] = GetNearTeamMember(sceneId, leaderObjId, i)
				--·À¿¨¸±±¾¼ì²â
				local lastTime = GetMissionData( sceneId, mems[i], XiaoXiang_GuanSanHaiTimes )
				local lastDayTime = floor( lastTime / 100 )
				local lastDayCount = mod( lastTime, 100 )
				local CurDayTime = GetDayTime()
				if CurDayTime > lastDayTime then
					lastDayTime = CurDayTime
					lastDayCount = 0
				end
				if lastDayCount >= 10 then  --´«ÈËµÄÊ±ºòÔÙÅĞ¶ÏÒ»ÏÂ£¬ÄãÔÙÔõÃ´¿¨£¬Ò²¿¨²»½øÈ¥ÁË£¡
					LuaFnSendSystemMail( sceneId, GetName(sceneId, mems[i]), "BÕn hôm nay C± Ğ°ng Tß¾c Ğài hoÕt ğµng s¯ l¥n ğã ğÕt hÕn chª, bÕn b¸ cßŞng chª r¶i khöi phó bän!" )
					--NewWorld(sceneId, mems[i],151,40,21)--´«ËÍµ½¼àÓü
				end
				if lastDayCount < 11 then           
					NewWorld( sceneId, mems[i], destsceneId, x931121_g_Fuben_X, x931121_g_Fuben_Z) --´«ËÍµ½ÕıÈ·µÄ¸±±¾
				end
			end
		end		
	end

end

--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼ş....
--**********************************
function x931121_OnCopySceneTimer( sceneId, nowTime )
	x931121_TickFubenLife( sceneId, nowTime )
	x931121_TickPMFTimer( sceneId, nowTime )
	x931121_TickMuRongFuDieTimer( sceneId, nowTime )
end

--**********************************
--ÓĞÍæ¼Ò½øÈë¸±±¾ÊÂ¼ş....
--**********************************
function x931121_OnPlayerEnter( sceneId, selfId )

	--ÉèÖÃËÀÍöÊÂ¼ş....
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%20", -1, "0", sceneId, x931121_g_Fuben_X, x931121_g_Fuben_Z )
	-- --Ôö¼ÓÉ¨µ´µã¡¾×¢Òâ£¬´Ë´¦×Ô´ø±éÀú£¬²»ĞèÒªÔÙ´Î±éÀú¡¿2021-2-15 21:54:34 »Ê¹Ú
	-- LuaFnAddSweepPointByID(sceneId, selfId,11,10)
	--ÉèÖÃÌôÕ½¹ıÒ»´Î¹ÅÍ­È¸Ì¨....
	local lastTime = GetMissionData( sceneId, selfId, XiaoXiang_GuanSanHaiTimes )
	local lastDayTime = floor( lastTime / 100 )
	local lastDayCount = mod( lastTime, 100 )
	local CurDayTime = GetDayTime()

	if CurDayTime > lastDayTime then
		lastDayTime = CurDayTime
		lastDayCount = 0
	end

	lastDayCount = lastDayCount + 1
	lastTime = lastDayTime * 100 + lastDayCount
	SetMissionData( sceneId, selfId, XiaoXiang_GuanSanHaiTimes, lastTime )
end

--**********************************
--ÓĞÍæ¼ÒÔÚ¸±±¾ÖĞËÀÍöÊÂ¼ş....
--**********************************
function x931121_OnHumanDie( sceneId, selfId, killerId )
	
end

--**********************************
--ÌáÊ¾ËùÓĞ¸±±¾ÄÚÍæ¼Ò....
--**********************************
function x931121_TipAllHuman( sceneId, Str )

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
function x931121_TickFubenLife( sceneId, nowTime )
	local openTime = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenOpenTime )
	local leftTime = openTime + x931121_g_FuBenTime - LuaFnGetCurrentTime()
	local lifeStep = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep )
	if lifeStep == 15 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 16 )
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
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 15 )
		x931121_TipAllHuman( sceneId, "Phó bän 1 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 13 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 14 )
		x931121_TipAllHuman( sceneId, "Phó bän 2 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 12 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 13 )
		x931121_TipAllHuman( sceneId, "Phó bän 3 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 11 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 12 )
		x931121_TipAllHuman( sceneId, "Phó bän 4 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 10 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 11 )
		x931121_TipAllHuman( sceneId, "Phó bän 5 giây sau s¨ ğóng." )
		return
	end

	if leftTime <= 10 and lifeStep == 9 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 10 )
		x931121_TipAllHuman( sceneId, "Phó bän 10 giây sau s¨ ğóng." )
		return
	end

	if leftTime <= 30 and lifeStep == 8 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 9 )
		x931121_TipAllHuman( sceneId, "Phó bän 30 giây sau s¨ ğóng." )
		return
	end

	if leftTime <= 60 and lifeStep == 7 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 8 )
		x931121_TipAllHuman( sceneId, "Phó bän 1 phút sau ğóng." )
		return
	end

	if leftTime <= 120 and lifeStep == 6 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 7 )
		x931121_TipAllHuman( sceneId, "Phó bän 2 phút sau ğóng." )
		return
	end

	if leftTime <= 180 and lifeStep == 5 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 6 )
		x931121_TipAllHuman( sceneId, "Phó bän 3 phút sau ğóng." )
		return
	end
	if leftTime <= 300 and lifeStep == 4 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 5 )
		x931121_TipAllHuman( sceneId, "Phó bän 5 phút sau ğóng." )
		return
	end

	if leftTime <= 900 and lifeStep == 3 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 4 )
		x931121_TipAllHuman( sceneId, "Phó bän 15 phút sau ğóng." )
		return
	end

	if leftTime <= 1800 and lifeStep == 2 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 3 )
		x931121_TipAllHuman( sceneId, "Phó bän 30 phút sau ğóng." )
		return
	end
	if leftTime <= 3600 and lifeStep == 1 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 2 )
		x931121_TipAllHuman( sceneId, "Phó bän 60 phút sau ğóng." )
		return
	end

	--³õÊ¼»¯¸±±¾ÄÚµÄNPC....
	if lifeStep == 0 then
		local MstId = x931121_CreateBOSS( sceneId, "JiuMoZhi_NPC1", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 
		SetCharacterTitle(sceneId, MstId, "#e336600Ngu Giä Thiên Lñ T¤t Hæu Nh¤t Ğ¡c")
		SetCharacterName(sceneId,MstId,"Ninh ºc")		--ÉèÖÃBOSSÃû×Ö
		
		MstId = x931121_CreateBOSS( sceneId, "JiuMoZhi_NPC2", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 	
		SetCharacterName(sceneId,MstId,"Hi®p Du®")		
		SetCharacterTitle(sceneId, MstId, "#e660066Thánh Höa Chiêu Chiêu Thánh Quang Di®u Di®u")
		
		MstId = x931121_CreateBOSS( sceneId, "JiuMoZhi_NPC3", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 
		SetCharacterName(sceneId,MstId,"Mµ Dung CØu")		
		SetCharacterTitle(sceneId, MstId, "#e0000ffHân Gian Hæu V¸ Th¸ Thanh Hoan")		
		
		MstId = x931121_CreateBOSS( sceneId, "JiuMoZhi_NPC4", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 	
		SetCharacterName(sceneId,MstId,"Chu Linh Vû")		
		SetCharacterTitle(sceneId, MstId, "#e0000ffĞ¸nh Kiªn Lí BÕch KÜ Kình Ngß")

		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_FuBenLifeStep, 1 )
		return
	end 
end



x931121_g_Npc_1= { {id=43963,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=242},}
x931121_g_Npc_2= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_3= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_4= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_5= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_6= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_7= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_8= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931121_g_Npc_9= { {id=15749,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=242},}

--**********************************
-- Éú³ÉÔÀÀÏÈıÖ®ºó£¬°éËæË¢³öµÄĞ¡¹Ö
--**********************************
function x931121_CreateMonster_1(sceneId)
	for i, Npc in x931121_g_Npc_1  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931121_CreateMonster_2(sceneId)
	for i, Npc in x931121_g_Npc_2  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931121_CreateMonster_3(sceneId)
	for i, Npc in x931121_g_Npc_3  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931121_CreateMonster_4(sceneId)
	for i, Npc in x931121_g_Npc_4  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931121_CreateMonster_5(sceneId)
	for i, Npc in x931121_g_Npc_5  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x931121_CreateMonster_6(sceneId)
	for i, Npc in x931121_g_Npc_6  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x931121_CreateMonster_7(sceneId)
	for i, Npc in x931121_g_Npc_7  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931121_CreateMonster_8(sceneId)
	for i, Npc in x931121_g_Npc_8  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end


function x931121_CreateMonster_9(sceneId)
	for i, Npc in x931121_g_Npc_9  do
		local nNpcId = x931121_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x931121_ClearMonsterByName(sceneId, szName)
	local nMonsterNum = GetMonsterCount(sceneId)
	for i=0, nMonsterNum-1 do
		local nMonsterId = GetMonsterObjID(sceneId,i)
		if GetName(sceneId, nMonsterId)== szName  then
			LuaFnDeleteMonster(sceneId, nMonsterId)
		end
	end
end

--**********************************
-- Í¨ÓÃ´´½¨¹ÖÎïº¯Êı
--**********************************
function x931121_CreateNpc(sceneId, NpcId, x, y, Ai, AiFile, Script)
	local nMonsterId = LuaFnCreateMonster(sceneId, NpcId, x, y, Ai, AiFile, Script)
	--SetLevel(sceneId, nMonsterId,GetLevel(sceneId,selfId))
	return nMonsterId
end
--**********************************
--Tick¹ÅÍ­È¸Ì¨¼ÆÊ±Æ÷....
--**********************************
function x931121_TickPMFTimer( sceneId, nowTime )

	local step = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerStep )
	if step <= 0 then
		return
	end
	
	
	local scriptID = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerScriptID )

	--»Øµ÷Ö¸¶¨½Å±¾µÄOnTimer....
	CallScriptFunction( scriptID, "OnPMFTimer", sceneId, step )

	--Èç¹ûÒÑ¾­×ßÍêËùÓĞstepÔò¹Ø±Õ¼ÆÊ±Æ÷....
	step = step - 1
	if step <= 0 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerStep, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerScriptID, -1 )
	else
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerStep, step )
	end

end

--**********************************
--¿ªÆô¹ÅÍ­È¸Ì¨¼ÆÊ±Æ÷....
--**********************************
function x931121_OpenPMFTimer( sceneId, allstep, ScriptID )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerStep, allstep )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerScriptID, ScriptID )
end

--**********************************
--µ±Ç°¹ÅÍ­È¸Ì¨¼ÆÊ±Æ÷ÊÇ·ñ¼¤»î....
--**********************************
function x931121_IsPMFTimerRunning( sceneId )
	local step = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_PMFTimerStep )
	if step > 0 then
		return 1
	else
		return 0
	end

end

--**********************************
--TickÎÚÀÏ´óËÀÍö¼ÆÊ±Æ÷....
--**********************************
function x931121_TickMuRongFuDieTimer( sceneId, nowTime )
	local step = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieStep )
	if step <= 0 then
		return
	end
	local scriptID = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieScriptID )
	local posX = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosX )
	local posY = LuaFnGetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosY )

	--»Øµ÷Ö¸¶¨½Å±¾µÄOnTimer....
	CallScriptFunction( scriptID, "OnJiuMoZhiDieTimer", sceneId, step, posX, posY )

	--Èç¹ûÒÑ¾­×ßÍêËùÓĞstepÔò¹Ø±Õ¼ÆÊ±Æ÷....
	step = step - 1
	if step <= 0 then
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieStep, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieScriptID, -1 )
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosX, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosY, 0 )
	else
		LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieStep, step )
	end

end

--**********************************
--¿ªÆôÎÚÀÏ´óËÀÍö¼ÆÊ±Æ÷....
--**********************************
function x931121_OpenMuRongFuDieTimer( sceneId, allstep, ScriptID, posX, posY )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieStep, allstep )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDieScriptID, ScriptID )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosX, posX )
	LuaFnSetCopySceneData_Param( sceneId, x931121_g_IDX_MuRongFuDiePosY, posY )

end

--**********************************
--´´½¨Ö¸¶¨BOSS....
--**********************************
function x931121_CreateBOSS( sceneId, name, x, y )
	local BOSSData = x931121_g_BOSSList[name]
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
	SetObjDir( sceneId, MstId, 0 )
	--SetUnitReputationID(sceneId, selfId, MstId, 8)  
	SetNPCAIType(sceneId, MstId,3)	
	--SetUnitCampID(sceneId, MstId, MstId, 0)
	--SetMonsterFightWithNpcFlag( sceneId, MstId,1 )
	if BOSSData.Title ~= "" then
		SetCharacterTitle(sceneId, MstId, BOSSData.Title)
	end
	LuaFnSendSpecificImpactToUnit(sceneId, MstId, MstId, MstId, 152, 0)
	--Í³¼Æ´´½¨BOSS....
	--AuditPMFCreateBoss( sceneId, BOSSData.DataID )
	return MstId

end

--**********************************
--É¾³ıÖ¸¶¨BOSS....
--**********************************
function x931121_DeleteBOSS( sceneId, name )
	local BOSSData = x931121_g_BOSSList[name]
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
function x931121_FindBOSS( sceneId, name )
	local BOSSData = x931121_g_BOSSList[name]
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
x931121_SkillABC_CD	= 20000
x931121_SkillD_CD	= 5000
--**********************************
--³õÊ¼»¯....
--**********************************
function x931121_OnInit(sceneId, selfId)
	--ÖØÖÃAI....
	x931121_ResetMyAI( sceneId, selfId )
end


--**********************************
--ĞÄÌø....
--**********************************
function x931121_OnHeartBeat(sceneId, selfId, nTick)
	--¼ì²âÊÇ²»ÊÇËÀÁË....
	if LuaFnIsCharacterLiving(sceneId, selfId) ~= 1 then
		return
	end
	--¼ì²âÊÇ·ñ²»ÔÚÕ½¶·×´Ì¬....
	--if 0 == MonsterAI_GetBoolParamByIndex( sceneId, selfId ) then
	--	return
	--end
	
	--ABC¼¼ÄÜĞÄÌø....
	if 1 == x931121_TickSkillABC( sceneId, selfId, nTick ) then
		return
	end
	--D¼¼ÄÜĞÄÌø....
	if 1 == x931121_TickSkillD( sceneId, selfId, nTick ) then
		return
	end
--MonsterTalk( sceneId, -1, "", nTick )

end

--**********************************
--½øÈëÕ½¶·....
--**********************************
function x931121_OnEnterCombat(sceneId, selfId, enmeyId)
	--MonsterTalk( sceneId, -1, "", "CCCCCC" )
	
	--¼Ó³õÊ¼buff....
--	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x931121_Buff_MianYi1, 0 )
	--LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x931121_Buff_MianYi2, 0 )
	--ÖØÖÃAI....
	x931121_ResetMyAI( sceneId, selfId )
	--ÉèÖÃ½øÈëÕ½¶·×´Ì¬....
--	MonsterAI_SetBoolParamByIndex( sceneId, selfId,  1 )

end

--**********************************
--Àë¿ªÕ½¶·....
--**********************************
function x931121_OnLeaveCombat(sceneId, selfId)
	--ÖØÖÃAI....
	x931121_ResetMyAI( sceneId, selfId )
	--É¾³ı×Ô¼º....
	--LuaFnDeleteMonster( sceneId, selfId )
	--´´½¨¶Ô»°NPC....
	--local MstId = CallScriptFunction( (890066), "CreateBOSS", sceneId, "MuRongFu_NPC", -1, -1 )
--	SetUnitReputationID( sceneId, MstId, MstId, 0 )

end

--**********************************
--ÖØÖÃAI....
--**********************************
function x931121_ResetMyAI( sceneId, selfId )
	--ÖØÖÃ²ÎÊı....
	MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, 2000 )
	MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 1 )
	MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, 25000 )
	--MonsterAI_SetBoolParamByIndex( sceneId, selfId, 1, 0 )
	--¸øËùÓĞÈËÇå³ıDµÄbuff....
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanCount-1 do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if LuaFnIsObjValid(sceneId, nHumanId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, nHumanId) == 1 then
			LuaFnCancelSpecificImpact( sceneId, nHumanId, 6060 )
		end
	end

end

--**********************************
--ABC¼¼ÄÜĞÄÌø....
--**********************************
function x931121_TickSkillABC( sceneId, selfId, nTick )

	--¸üĞÂ¼¼ÄÜCD....
	local cd = MonsterAI_GetIntParamByIndex( sceneId, selfId, 1 )
	if cd > nTick then

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, cd-nTick )
		return 0

	else

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, x931121_SkillABC_CD-(nTick-cd) )

		local CurSkill = MonsterAI_GetIntParamByIndex( sceneId, selfId, 2 )
		if CurSkill == 1 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 2 )
			return x931121_UseSkillA( sceneId, selfId )
		elseif CurSkill == 2 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 3 )
			return x931121_UseSkillB( sceneId, selfId )
		elseif CurSkill == 3 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 1 )
			return x931121_UseSkillC( sceneId, selfId )
		end
	end

end

--**********************************
--D¼¼ÄÜĞÄÌø....
--**********************************
function x931121_TickSkillD( sceneId, selfId, nTick )

	--¸üĞÂ¼¼ÄÜCD....
	local cd = MonsterAI_GetIntParamByIndex( sceneId, selfId, 3 )
	if cd > nTick then

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, cd-nTick )
		return 0

	else

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, x931121_SkillD_CD-(nTick-cd) )
		return x931121_UseSkillD( sceneId, selfId )

	end

end

--**********************************
--Ê¹ÓÃA¼¼ÄÜ....
--**********************************
function x931121_UseSkillA( sceneId, selfId )

	local x,z = GetWorldPos( sceneId, selfId )
	LuaFnUnitUseSkill( sceneId, selfId, 561, selfId, x, z, 0, 1 ) --Ê¹ÓÃ¼¼ÄÜ
	return 1

end

--**********************************
--Ê¹ÓÃB¼¼ÄÜ....
--**********************************
function x931121_UseSkillB( sceneId, selfId )

	--¸±±¾ÖĞÓĞĞ§µÄÍæ¼ÒµÄÁĞ±í....
	local PlayerList = {}

	--½«ÓĞĞ§µÄÈË¼ÓÈëÁĞ±í....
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
function x931121_UseSkillC( sceneId, selfId )
	--»ñµÃµ±Ç°µĞÈË....
	local enemyId = GetMonsterCurEnemy( sceneId, selfId )
	if enemyId <= 0 then
		return 0
	end
	if GetCharacterType( sceneId, enemyId ) == 3 then
		enemyId = GetPetCreator( sceneId, enemyId )
	end
	--ÔÚ¸ÃµĞÈË½ÅÏÂ·Å¸öÏİÚå....
	local x,z = GetWorldPos( sceneId, enemyId )
	CreateSpecialObjByDataIndex( sceneId, selfId, 54, x, z, 0 )  --CreateSpecialObjByDataIndex  Ğ§¹û

	--º°»°....
	MonsterTalk( sceneId, -1, "", "#{JCLY_160411_190}" )
	--¶Ô×Ô¼ºÊ¹ÓÃÒ»¸öÖ»ÓĞÌØĞ§µÄ¿Õ¼¼ÄÜ....
	x,z = GetWorldPos( sceneId, selfId )
	LuaFnUnitUseSkill( sceneId, selfId, 560, selfId, x, z, 0, 1 )  --Ê¹ÓÃ¼¼ÄÜ
	return 1
end

--**********************************
--Ê¹ÓÃD¼¼ÄÜ....
--**********************************
function x931121_UseSkillD( sceneId, selfId )
	--¸ø¸±±¾ÀïËùÓĞÈË¼Óbuff....

	return 1
end