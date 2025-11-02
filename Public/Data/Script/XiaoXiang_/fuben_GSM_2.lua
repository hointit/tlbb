--¹ÛÉ½º£¸±±¾£ºÇ§Øğ»ÆÉ½

--½Å±¾ºÅ
x931122_g_ScriptId 		= 931122
x931122_g_CopySceneType = 9888888		--¸±±¾ÀàĞÍ ¶¨ÒåÔÚScriptGlobal.luaÀïÃæ
x931122_g_TickTime		= 1				--»Øµ÷½Å±¾µÄÊ±ÖÓÊ±¼ä£¨µ¥Î»£ºÃë/´Î£©
x931122_g_NoUserTime	= 10			--¸±±¾ÖĞÃ»ÓĞÈËºó¿ÉÒÔ¼ÌĞø±£´æµÄÊ±¼ä£¨µ¥Î»£ºÃë£©
x931122_g_Fuben_X		= 73			--½øÈë¸±±¾µÄÎ»ÖÃX
x931122_g_Fuben_Z		= 66			--½øÈë¸±±¾µÄÎ»ÖÃZ
x931122_g_FuBenTime		= 1*60*60		--¸±±¾¹Ø±ÕÊ±¼ä....
--BOSS±í....
x931122_g_BOSSList =
{
	["JiuMoZhi_NPC1"]	= { DataID=42452, Title="", posX=70, posY=60, Dir=27, BaseAI=21, AIScript=242, ScriptID=931122},
	["JiuMoZhi_NPC2"]	= { DataID=42458, Title="", posX=73, posY=63, Dir=27, BaseAI=21, AIScript=242, ScriptID=931122},
	["JiuMoZhi_NPC3"]	= { DataID=16913, Title="", posX=76, posY=60, Dir=27, BaseAI=12, AIScript=242, ScriptID=931122},
	["JiuMoZhi_NPC4"]	= { DataID=42463, Title="", posX=70, posY=56, Dir=27, BaseAI=21, AIScript=242, ScriptID=931122},
	["JiuMoZhi_NPC5"]	= { DataID=42459, Title="", posX=76, posY=56, Dir=27, BaseAI=21, AIScript=242, ScriptID=931122},

}

--ÄÑ¶È¶ş£º¿É¹¥»÷µÄ¹ÖÎïID
x931122_BossData={
--À©Õ¹¼¼ÄÜID  ¹ÖÎïID BOSSÃû×Ö
[1]={375,51061,"Minh Giáo"},
[2]={381,51051,"Võ Ğang"},
[3]={377,51052,"Thiªu Lâm"},
[4]={382,51057,"Tiêu Dao"},
[5]={372,51054,"Nga Mi"},
[6]={380,51060,"Thiên S½n"},
[7]={383,51059,"Tinh Túc"},
[8]={379,51058,"Thiên Long"},
[9]={373,51053,"Cái Bang"},
[10]={374,51055,"QuÖ C¯c"},
[11]={376,51056,"Mµ Dung"},
[12]={378,51062,"Ğß¶ng Môn"},
-- [13]={386,51063,"Ğào Hoa phän ğ°"},
-- [14]={384,51049,"Ğào Hoa Phän Ğ° B¸ Thß½ng"},
-- [15]={385,51050,"Ğào Hoa Phän Ğ° BÕo Nµ"},

}

--³¡¾°±äÁ¿Ë÷Òı....ÊÇ·ñ¿ÉÒÔÌôÕ½Ä³¸öBOSSµÄ±ê¼Ç....
-- 0=²»ÄÜÌôÕ½ 1=¿ÉÒÔÌôÕ½ 2=ÒÑ¾­ÌôÕ½¹ıÁË
x931122_g_IDX_BattleFlag_JiuMoZhi	= 8  --ÌôÕ½±ê¼Ç

x931122_g_IDX_BattleFlag_MuRongFu	= 10
x931122_g_IDX_BattleFlag_Shuangzi	= 11
x931122_g_IDX_BattleFlag_DingChunQiu= 12
x931122_g_IDX_FuBenOpenTime			= 13	--¸±±¾½¨Á¢µÄÊ±¼ä....
x931122_g_IDX_FuBenLifeStep			= 14	--¸±±¾ÉúÃüÆÚµÄstep....(°üÀ¨½¨Á¢NPC....¹Ø±Õµ¹¼ÆÊ±ÌáÊ¾....)
--³¡¾°±äÁ¿Ë÷Òı....Í¨ÓÃµÄÇ§Øğ»ÆÉ½¼ÆÊ±Æ÷....Ö÷ÒªÓÃÓÚ¼¤»îBOSSÕ½¶·....
x931122_g_IDX_PMFTimerStep			= 15
x931122_g_IDX_PMFTimerScriptID		= 16
--³¡¾°±äÁ¿Ë÷Òı....ÎÚÀÏ´óËÀÍöµÄ¼ÆÊ±Æ÷....ÓÃÓÚ´¦ÀíËÀÍöÂß¼­....
x931122_g_IDX_MuRongFuDieStep		= 17
x931122_g_IDX_MuRongFuDieScriptID	= 18

x931122_g_IDX_MuRongFuDiePosX		= 19 
x931122_g_IDX_MuRongFuDiePosY		= 20
--**********************************
--ÈÎÎñÈë¿Úº¯Êı....
--**********************************
function x931122_OnDefaultEvent( sceneId, selfId, targetId )
	local GuanKa = "CØa thÑ 1"
	local nGuanKa = 1
	BeginEvent(sceneId)
		if  LuaFnGetName( sceneId, targetId ) == "Quách ĞÕi B¢ng" then
			AddText( sceneId, "#e006699#gFF00FFTiêu dao t¥m ğ¸ch l®nh tìm chính là các hÕ? Ngoan ngoãn theo ta ği mµt chuyªn nào!" )
			GuanKa = "CØa thÑ 1"
			nGuanKa = 1
		end
		if  LuaFnGetName( sceneId, targetId ) == "Ğß¶ng Thiên Xuyên" then
			AddText( sceneId, "#e6633ff#g9F9F9FHôm nay ta t¾i n½i này, chính là b·i vì ta mu¯n nói cho các hÕ, ta ğ¯i v¾i ngß½i, r¤t b¤t mãn." )
			GuanKa = "CØa thÑ 2"
			nGuanKa = 2
		end
		if  LuaFnGetName( sceneId, targetId ) == "Tào Kì" then
			AddText( sceneId, "#eFFFF00#g11Cc3FC¯c chü s¾m có l¶i tiên ğoán, tråm nåm khó g£p Sát Tinh, hôm nay ngay tÕi ğây ch¤m dÑt nào!" )
			GuanKa = "CØa thÑ 3"
			nGuanKa = 3
		end
		if  LuaFnGetName( sceneId, targetId ) == "Tô Kính Trì" then
			AddText( sceneId, "#e336600#gFFF0F5Ğinh chß·ng môn qua ğ¶i sau ğó, luôn luôn cäm th¤y ta Phái Tinh Túc m²i ngß¶i có th¬ khi, nhßng nhæng ngß¶i này thß¶ng thß¶ng s¯ng nhi«u nh¤t không quá mµt ğêm, ta xem các hÕ cûng tß·ng nªm thØ ta tinh túc Trùng Ğµc lşi hÕi!" )
			GuanKa = "CØa thÑ 4"
			nGuanKa = 4
		end
		if  LuaFnGetName( sceneId, targetId ) == "T¯ng Thiên Thu" then
			AddText( sceneId, "#ecc6699#gffff88Cho cä thª nhân biªt, ta Nga Mi ğ® tØ song kiªm TÕo Hóa, nØa ph¥n không sş máu tß½i d½ b¦n cüa ác nhân!" )
			GuanKa = "CØa thÑ 5"
			nGuanKa = 5
		end
		AddText( sceneId, "#GCác hÕ chu¦n b¸ t¯t chiªn ğ¤u chßa!" )
		AddNumText( sceneId, x931122_g_ScriptId, "B¡t ğ¥u khiêu chiªn "..GuanKa,6 ,nGuanKa  )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x931122_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nID={
		[1]={1,4,10},[2]={6,2,5},[3]={11,7,9},[4]={8,3,12},[5]={13,0,0},--CØa thÑ 2
		-- [8]={13,14,15},
	}
	local BossName={
		--[1]={"Ñ×Í¼ÄÏ","ÇàÔÆÂ½Àë","¹ÈÎ´Ñë"},[2]={"Ö¹ĞÁÒÄ","Ì«å§Ñô","½õÊé"},[3]={"Ä½ÈİÑÜ²©","×ÏËÕ","³ÌÓğ°²¸è"},[4]={"¶ÎêÀ","¿ÕóÏ","ÌÆº×á°"},--CØa thÑ 1
		[1]={"Viêm Phong","Thanh Vân Minh Chí","C¯c Nam Ki«u"},[2]={"Chï Thanh Y","Thái BÕch","An Khâm"},[3]={"Mµ Dung lan Châu","TØ Khanh","Trình Vû D§t Li®t"},[4]={"ĞoÕn Minh","Không Ngã","Ğß¶ng Duy®t"},[5]={"Ğào Hoa phän ğ°",0,0},--CØa thÑ 2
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
				-- AddText( sceneId, "#GÄúµÄ¶ÓÎéÒÑ¾­B¡t ğ¥u chiªn ğ¤uÁË Çë²»ÒªÖØ¸´Ë¢¹Ö£¡" )
			-- EndEvent( sceneId )
			-- DispatchEventList( sceneId, selfId, targetId )
			-- return 
		-- end		
		--Õ½¶·±ê¼Ç
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_BattleFlag_JiuMoZhi, 1 )	
		--È«¶ÓÌáĞÑ
		x931122_TipAllHuman( sceneId, "B¡t ğ¥u chiªn ğ¤u" )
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
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931122_BossData[nBossID][2], x931122_g_Fuben_X+rr, x931122_g_Fuben_Z+rr, 27, x931122_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï ·µ»Ø¹ÖÎïµÄnObjID
					--LuaFnDisableMonsterDropBox(sceneId, nObjID);				--½ûÓÃ¹ÖÎïµôÂä°ü
					SetCharacterName(sceneId,nObjID,BossName[GetNumText()][i])				--ÉèÖÃBOSSÃû×Ö
					--LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+CengShu-1, 0)	--¸øBOSS Ò»¸öÉËº¦BUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)				--¸øBOSS Ò»¸öÃâÒßBUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)				--¸øBOSS Ò»¸öÌØĞ§BUFF
					SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))									--¸øBOSS ÉèÖÃÑªÁ¿
				end
			end
		
		end
		
		if GetNumText() == 2 then
			LuaFnDeleteMonster( sceneId, targetId )
			for i = 1,3 do	
				local nBossID = nID[GetNumText()][i]
				if nBossID ~= 0 then 
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931122_BossData[nBossID][2], x931122_g_Fuben_X+rr, x931122_g_Fuben_Z+rr, 27, x931122_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï ·µ»Ø¹ÖÎïµÄnObjID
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
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931122_BossData[nBossID][2], x931122_g_Fuben_X+rr, x931122_g_Fuben_Z+rr, 27, x931122_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï ·µ»Ø¹ÖÎïµÄnObjID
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
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931122_BossData[nBossID][2], x931122_g_Fuben_X+rr, x931122_g_Fuben_Z+rr, 27, x931122_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï ·µ»Ø¹ÖÎïµÄnObjID
					--LuaFnDisableMonsterDropBox(sceneId, nObjID);				--½ûÓÃ¹ÖÎïµôÂä°ü
					SetCharacterName(sceneId,nObjID,BossName[GetNumText()][i])				--ÉèÖÃBOSSÃû×Ö
					--LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+CengShu-1, 0)	--¸øBOSS Ò»¸öÉËº¦BUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)				--¸øBOSS Ò»¸öÃâÒßBUFF
					LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)				--¸øBOSS Ò»¸öÌØĞ§BUFF
					SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))									--¸øBOSS ÉèÖÃÑªÁ¿
				end
			end

		end

		if GetNumText() == 5 then
			LuaFnDeleteMonster( sceneId, targetId )
			for i = 1,3 do	
				local nBossID = nID[GetNumText()][i]
				if nBossID ~= 0 then 
					local rr,tt=random(-5,5),random(-5,5)						--Ëæ»ú×ø±ê Îó²îÖµ
					local nObjID = LuaFnCreateMonster(sceneId, x931122_BossData[nBossID][2], x931122_g_Fuben_X+rr, x931122_g_Fuben_Z+rr, 27, x931122_BossData[nBossID][1], 904609);	--ÔÚ³¡¾°´´½¨¹ÖÎï ·µ»Ø¹ÖÎïµÄnObjID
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
	local ret, msg = x931122_CheckCanEnter( sceneId, selfId, targetId )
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
	x931122_MakeCopyScene( sceneId, selfId )
end	

--**********************************
--ÁĞ¾ÙÊÂ¼ş
--**********************************
function x931122_OnEnumerate( sceneId, selfId, targetId )
	AddNumText( sceneId, x931122_g_ScriptId, "#GQuan S½n Häi: Thiên Nh§n Hoàng S½n", 10, 10 )
end

--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔ½øÈë´Ë¸±±¾....
--**********************************
function x931122_CheckCanEnter( sceneId, selfId, targetId )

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

	if nHumanNum > 0 then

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

		if lastDayCount >= 3 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end

	end

	if nHumanNum > 10 then

		local msg = "    "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " hôm nay ğã khiêu chiªn quá 3 l¥n Thiên Nh§n Hoàng S½n."
		return 0, msg

	end
	
	--ÒÔÏÂ´úÂëÅĞ¶Ï¶ÓÔ±ÃÇµÄ²ÄÁÏ
		-- nHumanNum = 0
		-- for i=0, NearTeamSize-1 do
			-- PlayerId = GetNearTeamMember( sceneId, selfId, i )
			-- local nMaterialNum = LuaFnMtl_GetCostNum(sceneId,PlayerId,20600001)--¹ÛÉ½º£Áî
			-- if nMaterialNum	<	1 then		--²ÄÁÏÊıÁ¿
				-- Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
				-- nHumanNum = nHumanNum + 1
			-- end
		-- end
		-- if nHumanNum > 0 then
			-- local msg = "    "
			-- for i=0, nHumanNum-2 do
				-- msg = msg .. Humanlist[i] .. " "
			-- end
			-- msg = msg .. Humanlist[nHumanNum-1] .. " Trong túi ğ° thiªu Quan S½n Häi l®nh."
			-- -- x931121_MsgBox( sceneId, selfId, targetId, msg )
			-- return 0, msg
		-- end
		
	return 1,msg

end

--**********************************
--´´½¨¸±±¾....
--**********************************
function x931122_MakeCopyScene( sceneId, selfId )
	local x = 0
	local z = 0
	x,z = LuaFnGetWorldPos(sceneId,selfId)
	leaderguid=LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, "huangshanzhidian.nav")
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid)
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, x931122_g_NoUserTime*1000)
	LuaFnSetCopySceneData_Timer(sceneId, x931122_g_TickTime*1000)
	LuaFnSetCopySceneData_Param(sceneId, 0, x931122_g_CopySceneType)  	--¸±±¾ÀàĞÍ
	LuaFnSetCopySceneData_Param(sceneId, 1, x931122_g_ScriptId)  		--½Å±¾ºÅ
	LuaFnSetCopySceneData_Param(sceneId, 2, 0)
	LuaFnSetCopySceneData_Param(sceneId, 3, sceneId)    				--½øÈëµÄ³¡¾°
	LuaFnSetCopySceneData_Param(sceneId, 4, x)       					--½øÈëµÄx×ø±ê
	LuaFnSetCopySceneData_Param(sceneId, 5, z)      					--½øÈëµÄy×ø±ê
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId))  --¶ÓÎéid
	LuaFnSetCopySceneData_Param(sceneId, 7, 0)  
	for i=8, 31 do
		LuaFnSetCopySceneData_Param(sceneId, i, 0)
	end
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_BattleFlag_JiuMoZhi, 0 )  --ÌôÕ½±ê¼Ç 8 

	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_BattleFlag_MuRongFu, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_BattleFlag_Shuangzi, 0 )
	
	
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_BattleFlag_DingChunQiu, 0 )

	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenOpenTime, LuaFnGetCurrentTime() )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 0 )

	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerStep, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerScriptID, -1 )

	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieStep, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieScriptID, -1 )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosX, 0 )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosY, 0 )

	LuaFnSetSceneLoad_Area( sceneId, "huangshanzhidian_area.ini" )
	LuaFnSetSceneLoad_Monster( sceneId, "huangshanzhidian_monster.ini" )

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
function x931122_OnCopySceneReady( sceneId, destsceneId )
	--½øÈë¸±±¾µÄ¹æÔò
	-- 1 Èç¹ûÕâ¸öÍæ¼ÒÃ»ÓĞ×é¶Ó ¾Í´«ËÍÕâ¸öÍæ¼Ò×Ô¼º½øÈë¸±±¾
	-- 2, Èç¹ûÍæ¼ÒÓĞ¶ÓÎé µ«ÊÇÍæ¼Ò²»ÊÇ¶Ó³¤ ¾Í´«ËÍ×Ô¼º½øÈë¸±±¾
	-- 3 Èç¹ûÍæ¼ÒÓĞ¶ÓÎé ²¢ÇÒÕâ¸öÍæ¼ÒÊÇ¶Ó³¤ ¾Í´«ËÍ×Ô¼ººÍ¸½½ü¶ÓÓÑÒ»Æğ½øÈ¥
	LuaFnSetCopySceneData_Param(destsceneId, 3, sceneId) --ÉèÖÃ¸±±¾Èë¿Ú³¡¾°ºÅ
	leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId)
	leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid)
	if LuaFnIsCanDoScriptLogic( sceneId, leaderObjId ) ~= 1 then
		return
	end

	if LuaFnHasTeam( sceneId, leaderObjId ) == 0  then
		NewWorld( sceneId, leaderObjId, destsceneId, x931122_g_Fuben_X, x931122_g_Fuben_Z) ;
	else
		if IsCaptain(sceneId, leaderObjId) == 0  then
			NewWorld( sceneId, leaderObjId, destsceneId, x931122_g_Fuben_X, x931122_g_Fuben_Z) ;
		else
			local	nearteammembercount = GetNearTeamCount( sceneId, leaderObjId) 
			local mems = {}
			for	i=0,nearteammembercount-1 do
				mems[i] = GetNearTeamMember(sceneId, leaderObjId, i)
				--ÒÔÏÂ´úÂëÅĞ¶Ï¶ÓÔ±ÃÇµÄ²ÄÁÏ
				local nHumanNum = 0
				-- local nMaterialNum = LuaFnMtl_GetCostNum(sceneId,mems[i],20600001)--¹ÛÉ½º£Áî
				-- -- PlayerId = GetNearTeamMember( sceneId, selfId, i )
				-- if nMaterialNum	< 1 then		--²ÄÁÏÊıÁ¿
					-- LuaFnSendSystemMail( sceneId, GetName(sceneId, mems[i]), "BÕn phi pháp thë nguyên li®u vào phó bän, bÕn b¸ cßŞng chª r¶i khöi phó bän!" )
					-- NewWorld(sceneId, mems[i],151,40,21)--´«ËÍµ½¼àÓü
				-- else
					-- local nRet = LuaFnMtl_CostMaterial(sceneId,mems[i],1,20600001) --¿Û³ıÍ¨¹ØÃÅÆ±
					-- if nRet ~= 1 then
						-- LuaFnSendSystemMail( sceneId, GetName(sceneId, mems[i]), "Quan S½n Häi l®nh tr× th¤t bÕi, bÕn phi pháp thë nguyên li®u vào phó bän, bÕn b¸ cßŞng chª r¶i khöi phó bän!" )
						-- NewWorld(sceneId, mems[i],151,40,21)
					-- end
				-- end
			
				
				--·À¿¨¸±±¾¼ì²â
				local lastTime = GetMissionData( sceneId, mems[i], XiaoXiang_GuanSanHaiTimes )
				local lastDayTime = floor( lastTime / 100 )
				local lastDayCount = mod( lastTime, 100 )
				local CurDayTime = GetDayTime()
				if CurDayTime > lastDayTime then
					lastDayTime = CurDayTime
					lastDayCount = 0
				end
				if lastDayCount >= 20 then  --´«ÈËµÄÊ±ºòÔÙÅĞ¶ÏÒ»ÏÂ ÄãÔÙÔõÃ´¿¨ Ò²¿¨²»½øÈ¥ÁË£¡
					LuaFnSendSystemMail( sceneId, GetName(sceneId, mems[i]), "BÕn hôm nay Thiên Nh§n Hoàng S½n hoÕt ğµng s¯ l¥n ğã ğÕt hÕn chª, bÕn b¸ cßŞng chª r¶i khöi phó bän!" )
					--NewWorld(sceneId, mems[i],151,40,21)--´«ËÍµ½¼àÓü
				end
				if lastDayCount < 21 then           
					NewWorld( sceneId, mems[i], destsceneId, x931122_g_Fuben_X, x931122_g_Fuben_Z) --´«ËÍµ½ÕıÈ·µÄ¸±±¾
				end
			end
		end		
	end

end

--**********************************
--¸±±¾³¡¾°¶¨Ê±Æ÷ÊÂ¼ş....
--**********************************
function x931122_OnCopySceneTimer( sceneId, nowTime )
	x931122_TickFubenLife( sceneId, nowTime )
	x931122_TickPMFTimer( sceneId, nowTime )
	x931122_TickMuRongFuDieTimer( sceneId, nowTime )
end

--**********************************
--ÓĞÍæ¼Ò½øÈë¸±±¾ÊÂ¼ş....
--**********************************
function x931122_OnPlayerEnter( sceneId, selfId )

	--ÉèÖÃËÀÍöÊÂ¼ş....
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%20", -1, "0", sceneId, x931122_g_Fuben_X, x931122_g_Fuben_Z )
	-- --Ôö¼ÓÉ¨µ´µã¡¾×¢Òâ ´Ë´¦×Ô´ø±éÀú ²»ĞèÒªÔÙ´Î±éÀú¡¿2021-2-15 21:54:34 »Ê¹Ú
	-- LuaFnAddSweepPointByID(sceneId, selfId,11,10)
	--ÉèÖÃÌôÕ½¹ıÒ»´ÎÇ§Øğ»ÆÉ½....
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
	SetMissionDataEx( sceneId, selfId, XiaoXiang_GuanSanHaiTimes, lastTime )


end

--**********************************
--ÓĞÍæ¼ÒÔÚ¸±±¾ÖĞËÀÍöÊÂ¼ş....
--**********************************
function x931122_OnHumanDie( sceneId, selfId, killerId )
	
end

--**********************************
--ÌáÊ¾ËùÓĞ¸±±¾ÄÚÍæ¼Ò....
--**********************************
function x931122_TipAllHuman( sceneId, Str )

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
function x931122_TickFubenLife( sceneId, nowTime )
	local openTime = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenOpenTime )
	local leftTime = openTime + x931122_g_FuBenTime - LuaFnGetCurrentTime()
	local lifeStep = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep )
	if lifeStep == 15 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 16 )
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
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 15 )
		x931122_TipAllHuman( sceneId, "Phó bän 1 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 13 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 14 )
		x931122_TipAllHuman( sceneId, "Phó bän 2 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 12 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 13 )
		x931122_TipAllHuman( sceneId, "Phó bän 3 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 11 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 12 )
		x931122_TipAllHuman( sceneId, "Phó bän 4 giây sau s¨ ğóng." )
		return
	end

	if lifeStep == 10 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 11 )
		x931122_TipAllHuman( sceneId, "Phó bän 5 giây sau s¨ ğóng." )
		return
	end

	if leftTime <= 10 and lifeStep == 9 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 10 )
		x931122_TipAllHuman( sceneId, "Phó bän 10 giây sau s¨ ğóng." )
		return
	end

	if leftTime <= 30 and lifeStep == 8 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 9 )
		x931122_TipAllHuman( sceneId, "Phó bän 30 giây sau s¨ ğóng." )
		return
	end

	if leftTime <= 60 and lifeStep == 7 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 8 )
		x931122_TipAllHuman( sceneId, "Phó bän 1 phút sau ğóng." )
		return
	end

	if leftTime <= 120 and lifeStep == 6 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 7 )
		x931122_TipAllHuman( sceneId, "Phó bän 2 phút sau ğóng." )
		return
	end

	if leftTime <= 180 and lifeStep == 5 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 6 )
		x931122_TipAllHuman( sceneId, "Phó bän 3 phút sau ğóng." )
		return
	end
	if leftTime <= 300 and lifeStep == 4 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 5 )
		x931122_TipAllHuman( sceneId, "Phó bän 5 phút sau ğóng." )
		return
	end

	if leftTime <= 900 and lifeStep == 3 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 4 )
		x931122_TipAllHuman( sceneId, "Phó bän 15 phút sau ğóng." )
		return
	end

	if leftTime <= 1800 and lifeStep == 2 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 3 )
		x931122_TipAllHuman( sceneId, "Phó bän 30 phút sau ğóng." )
		return
	end
	if leftTime <= 3600 and lifeStep == 1 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 2 )
		x931122_TipAllHuman( sceneId, "Phó bän 60 phút sau ğóng." )
		return
	end

	--³õÊ¼»¯¸±±¾ÄÚµÄNPC....
	if lifeStep == 0 then
		local MstId = x931122_CreateBOSS( sceneId, "JiuMoZhi_NPC1", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 
		-- SetObjDir( sceneId, MstId, 27 )
		SetCharacterTitle(sceneId, MstId, "#gFF00FFTùng Nguy®t Sinh DÕ Lß½ng Phong Tuy«n Mãn Thanh Thính")
		SetCharacterName(sceneId,MstId,"Quách ĞÕi B¢ng")		
		
		local MstId = x931122_CreateBOSS( sceneId, "JiuMoZhi_NPC2", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 	
		-- SetObjDir( sceneId, MstId, 27 )
		SetCharacterTitle(sceneId, MstId, "#g9F9F9FHoài ¿u Kh± Ğµc S¥u Tß Phí Úc")
		SetCharacterName(sceneId,MstId,"Ğß¶ng Thiên Xuyên")
		
		local MstId = x931122_CreateBOSS( sceneId, "JiuMoZhi_NPC3", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 
		-- SetObjDir( sceneId, MstId, 27 )
		SetCharacterTitle(sceneId, MstId, "#g11Cc3FNhân Giai Hoài C±, Ngã Ti®n Hoài Kim")
		SetCharacterName(sceneId,MstId,"Tào Kì")			
		
		local MstId = x931122_CreateBOSS( sceneId, "JiuMoZhi_NPC4", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 	
		-- SetObjDir( sceneId, MstId, 27 )
		SetCharacterTitle(sceneId, MstId, "#gFFF0F5Bïnh Chúc DÕ Du")
		SetCharacterName(sceneId,MstId,"Tô Kính Trì")
		
		local MstId = x931122_CreateBOSS( sceneId, "JiuMoZhi_NPC5", -1, -1 )
		SetUnitCampID(sceneId, MstId, MstId, 0)
		SetUnitReputationID(sceneId, MstId, MstId, 8) 	
		-- SetObjDir( sceneId, MstId, 27 )
		SetCharacterTitle(sceneId, MstId, "#gffff88Chích Hæu Hß½ng Nhß C¯")
		SetCharacterName(sceneId,MstId,"T¯ng Thiên Thu")
		
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_FuBenLifeStep, 1 )
		return
	end 
end



x931122_g_Npc_1= { {id=43963,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=242},}
x931122_g_Npc_2= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_3= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_4= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_5= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_6= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_7= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_8= { {id=15606,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=234},}
x931122_g_Npc_9= { {id=15749,x=96,y=88,script=-1,pp=0,camp=110,ai=21,af=242},}

--**********************************
-- Éú³ÉÔÀÀÏÈıÖ®ºó °éËæË¢³öµÄĞ¡¹Ö
--**********************************
function x931122_CreateMonster_1(sceneId)
	for i, Npc in x931122_g_Npc_1  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931122_CreateMonster_2(sceneId)
	for i, Npc in x931122_g_Npc_2  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931122_CreateMonster_3(sceneId)
	for i, Npc in x931122_g_Npc_3  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931122_CreateMonster_4(sceneId)
	for i, Npc in x931122_g_Npc_4  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931122_CreateMonster_5(sceneId)
	for i, Npc in x931122_g_Npc_5  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x931122_CreateMonster_6(sceneId)
	for i, Npc in x931122_g_Npc_6  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x931122_CreateMonster_7(sceneId)
	for i, Npc in x931122_g_Npc_7  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end
function x931122_CreateMonster_8(sceneId)
	for i, Npc in x931122_g_Npc_8  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end


function x931122_CreateMonster_9(sceneId)
	for i, Npc in x931122_g_Npc_9  do
		local nNpcId = x931122_CreateNpc(sceneId, Npc.id, Npc.x, Npc.y, Npc.ai, Npc.af, Npc.script)
         SetUnitReputationID(sceneId, nNpcId, nNpcId, 28)
	end
end

function x931122_ClearMonsterByName(sceneId, szName)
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
function x931122_CreateNpc(sceneId, NpcId, x, y, Ai, AiFile, Script)
	local nMonsterId = LuaFnCreateMonster(sceneId, NpcId, x, y, Ai, AiFile, Script)
	--SetLevel(sceneId, nMonsterId,GetLevel(sceneId,selfId))
	return nMonsterId
end
--**********************************
--TickÇ§Øğ»ÆÉ½¼ÆÊ±Æ÷....
--**********************************
function x931122_TickPMFTimer( sceneId, nowTime )

	local step = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerStep )
	if step <= 0 then
		return
	end
	
	
	local scriptID = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerScriptID )

	--»Øµ÷Ö¸¶¨½Å±¾µÄOnTimer....
	CallScriptFunction( scriptID, "OnPMFTimer", sceneId, step )

	--Èç¹ûÒÑ¾­×ßÍêËùÓĞstepÔò¹Ø±Õ¼ÆÊ±Æ÷....
	step = step - 1
	if step <= 0 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerStep, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerScriptID, -1 )
	else
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerStep, step )
	end

end

--**********************************
--¿ªÆôÇ§Øğ»ÆÉ½¼ÆÊ±Æ÷....
--**********************************
function x931122_OpenPMFTimer( sceneId, allstep, ScriptID )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerStep, allstep )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerScriptID, ScriptID )
end

--**********************************
--µ±Ç°Ç§Øğ»ÆÉ½¼ÆÊ±Æ÷ÊÇ·ñ¼¤»î....
--**********************************
function x931122_IsPMFTimerRunning( sceneId )
	local step = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_PMFTimerStep )
	if step > 0 then
		return 1
	else
		return 0
	end

end

--**********************************
--TickÎÚÀÏ´óËÀÍö¼ÆÊ±Æ÷....
--**********************************
function x931122_TickMuRongFuDieTimer( sceneId, nowTime )
	local step = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieStep )
	if step <= 0 then
		return
	end
	local scriptID = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieScriptID )
	local posX = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosX )
	local posY = LuaFnGetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosY )

	--»Øµ÷Ö¸¶¨½Å±¾µÄOnTimer....
	CallScriptFunction( scriptID, "OnJiuMoZhiDieTimer", sceneId, step, posX, posY )

	--Èç¹ûÒÑ¾­×ßÍêËùÓĞstepÔò¹Ø±Õ¼ÆÊ±Æ÷....
	step = step - 1
	if step <= 0 then
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieStep, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieScriptID, -1 )
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosX, 0 )
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosY, 0 )
	else
		LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieStep, step )
	end

end

--**********************************
--¿ªÆôÎÚÀÏ´óËÀÍö¼ÆÊ±Æ÷....
--**********************************
function x931122_OpenMuRongFuDieTimer( sceneId, allstep, ScriptID, posX, posY )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieStep, allstep )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDieScriptID, ScriptID )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosX, posX )
	LuaFnSetCopySceneData_Param( sceneId, x931122_g_IDX_MuRongFuDiePosY, posY )

end

--**********************************
--´´½¨Ö¸¶¨BOSS....
--**********************************
function x931122_CreateBOSS( sceneId, name, x, y )
	local BOSSData = x931122_g_BOSSList[name]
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
	SetUnitReputationID(sceneId, selfId, MstId, 8)  
	SetNPCAIType(sceneId, MstId,3)	
	--SetUnitCampID(sceneId, MstId, MstId, 0)
	SetObjDir( sceneId, MstId, BOSSData.Dir )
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
--É¾³ıÖ¸¶¨BOSS....
--**********************************
function x931122_DeleteBOSS( sceneId, name )
	local BOSSData = x931122_g_BOSSList[name]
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
function x931122_FindBOSS( sceneId, name )
	local BOSSData = x931122_g_BOSSList[name]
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
x931122_SkillABC_CD	= 20000
x931122_SkillD_CD	= 5000
--**********************************
--³õÊ¼»¯....
--**********************************
function x931122_OnInit(sceneId, selfId)
	--ÖØÖÃAI....
	x931122_ResetMyAI( sceneId, selfId )
end


--**********************************
--ĞÄÌø....
--**********************************
function x931122_OnHeartBeat(sceneId, selfId, nTick)
	--¼ì²âÊÇ²»ÊÇËÀÁË....
	if LuaFnIsCharacterLiving(sceneId, selfId) ~= 1 then
		return
	end
	--¼ì²âÊÇ·ñ²»ÔÚÕ½¶·×´Ì¬....
	--if 0 == MonsterAI_GetBoolParamByIndex( sceneId, selfId ) then
	--	return
	--end
	
	--ABC¼¼ÄÜĞÄÌø....
	if 1 == x931122_TickSkillABC( sceneId, selfId, nTick ) then
		return
	end
	--D¼¼ÄÜĞÄÌø....
	if 1 == x931122_TickSkillD( sceneId, selfId, nTick ) then
		return
	end
--MonsterTalk( sceneId, -1, "", nTick )

end

--**********************************
--½øÈëÕ½¶·....
--**********************************
function x931122_OnEnterCombat(sceneId, selfId, enmeyId)
	--MonsterTalk( sceneId, -1, "", "CCCCCC" )
	
	--¼Ó³õÊ¼buff....
--	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x931122_Buff_MianYi1, 0 )
	--LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x931122_Buff_MianYi2, 0 )
	--ÖØÖÃAI....
	x931122_ResetMyAI( sceneId, selfId )
	--ÉèÖÃ½øÈëÕ½¶·×´Ì¬....
--	MonsterAI_SetBoolParamByIndex( sceneId, selfId,  1 )

end

--**********************************
--Àë¿ªÕ½¶·....
--**********************************
function x931122_OnLeaveCombat(sceneId, selfId)
	--ÖØÖÃAI....
	x931122_ResetMyAI( sceneId, selfId )
	--É¾³ı×Ô¼º....
	--LuaFnDeleteMonster( sceneId, selfId )
	--´´½¨¶Ô»°NPC....
	--local MstId = CallScriptFunction( (890066), "CreateBOSS", sceneId, "MuRongFu_NPC", -1, -1 )
--	SetUnitReputationID( sceneId, MstId, MstId, 0 )

end

--**********************************
--ÖØÖÃAI....
--**********************************
function x931122_ResetMyAI( sceneId, selfId )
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
function x931122_TickSkillABC( sceneId, selfId, nTick )

	--¸üĞÂ¼¼ÄÜCD....
	local cd = MonsterAI_GetIntParamByIndex( sceneId, selfId, 1 )
	if cd > nTick then

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, cd-nTick )
		return 0

	else

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 1, x931122_SkillABC_CD-(nTick-cd) )

		local CurSkill = MonsterAI_GetIntParamByIndex( sceneId, selfId, 2 )
		if CurSkill == 1 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 2 )
			return x931122_UseSkillA( sceneId, selfId )
		elseif CurSkill == 2 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 3 )
			return x931122_UseSkillB( sceneId, selfId )
		elseif CurSkill == 3 then
			MonsterAI_SetIntParamByIndex( sceneId, selfId, 2, 1 )
			return x931122_UseSkillC( sceneId, selfId )
		end
	end

end

--**********************************
--D¼¼ÄÜĞÄÌø....
--**********************************
function x931122_TickSkillD( sceneId, selfId, nTick )

	--¸üĞÂ¼¼ÄÜCD....
	local cd = MonsterAI_GetIntParamByIndex( sceneId, selfId, 3 )
	if cd > nTick then

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, cd-nTick )
		return 0

	else

		MonsterAI_SetIntParamByIndex( sceneId, selfId, 3, x931122_SkillD_CD-(nTick-cd) )
		return x931122_UseSkillD( sceneId, selfId )

	end

end

--**********************************
--Ê¹ÓÃA¼¼ÄÜ....
--**********************************
function x931122_UseSkillA( sceneId, selfId )

	local x,z = GetWorldPos( sceneId, selfId )
	LuaFnUnitUseSkill( sceneId, selfId, 561, selfId, x, z, 0, 1 ) --Ê¹ÓÃ¼¼ÄÜ
	return 1

end

--**********************************
--Ê¹ÓÃB¼¼ÄÜ....
--**********************************
function x931122_UseSkillB( sceneId, selfId )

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
function x931122_UseSkillC( sceneId, selfId )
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
function x931122_UseSkillD( sceneId, selfId )
	--¸ø¸±±¾ÀïËùÓĞÈË¼Óbuff....

	return 1
end