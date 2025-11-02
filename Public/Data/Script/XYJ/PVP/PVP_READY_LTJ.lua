---===================================================
--ÊÔ½£ÌìÏÂ-PVP¶ÎÎ»ÏµÍ³
--FOR ¡¶ÐÂÌìÁú°Ë²¿£º×í½­É½¡·
--åÐÒ£×ÓÔ­´´£»ºËÐÄÕ½¶·Âß¼­·Ù¾¡Ç¦»ªÔ­´´
--QQ 857904341
---===================================================
x980003_PublicCD = 100--¹²ÓÃCD
x980003_MinTeamNum = 1--ÈËÉÙÐ¡ÓÚÕâ¸ö¶Ó²»¿ªÈü,×îÐ¡Ð´1
x980003_QuitScene = 0--·Ç·¨ ¿ªÐ¡ºÅ  ³öÈ¥³¡¾°
x980003_QuitPosX = 297
x980003_QuitPosZ = 226

x980003_MatchingStr = "./XYD_DataBase/PVP/SJTX_SignUp01.txt"
---===================================================
---¿ªÊ¼Æ¥Åä
---===================================================
function x980003_StartMate(sceneId,selfId)
	local nCopySceneNum = LuaFnGetCopyScene_HumanCount( sceneId )
	if nCopySceneNum < 1 then 
		local nCd = LuaFnGetWorldGlobalData(x980003_PublicCD)
		if nCd == 2 then
			local nHand = openfile(x980003_MatchingStr,"wb")
			if nHand then
				closefile(nHand)
			end
			LuaFnSetWorldGlobalData(x980003_PublicCD,0)
		end
		return
	end
	local targetId = -1
	LuaFnSetWorldGlobalData(x980003_PublicCD,2)
	local nMag = "#cFF0000Phòng chu¦n b¸:#cfff263Ghép ðµi S¡p B¡t ð¥u!!! Vui lòng Các v¸ Anh hùng Chu¦n b¸ sÇn sàng!"
	MonsterTalk(sceneId,targetId, "", nMag )
	local SignUpTab = {}
	local SignUpStrTab = {}
	local nTeamNumber = 0
	local nHand = openfile(x980003_MatchingStr,"r")
	if nHand then
		local nSign = "%d+,(%d+),(%d+),(%d+)"
		while nTeamNumber do
			local nLineData = read(nHand,"*l")
			if nLineData then
				local _,_,a,b,c = strfind(nLineData,nSign)
				if c then
					nTeamNumber=nTeamNumber + 1
					SignUpTab[nTeamNumber] = {tonumber(a),tonumber(b),tonumber(c)}
					SignUpStrTab[nTeamNumber] = nLineData
				end
			else
				break
			end
		end
		closefile(nHand)
	end
	
--	AddGlobalCountNews( sceneId,"nTeamNumber "..nTeamNumber)
	if nTeamNumber < x980003_MinTeamNum then
		LuaFnSetWorldGlobalData(x980003_PublicCD,0)
		nMag = format("#cFF0000Phòng chu¦n b¸:#cfff263L¥n này Báo danh Ðµi ngû Ít h½n %d ðµi, Chßa ðßþc B¡t ð¥u thi ð¤u,1 Phút Sau B¡t ð¥u Ghép ðµi vòng tiªp theo nhé ",x980003_MinTeamNum)
		MonsterTalk(sceneId,targetId, "", nMag )
		return
	end
	local n_Process,n_TeamID_i_2,n_TeamID_i_3 = 0,0,0
	local t_ObjID = {-1,-1,-1,-1,-1,-1}	
	for i=1,nTeamNumber do
		local n_TeamNum_i
		local t_ObjID_S = {nil,nil,nil}
		local n_SelfID_Tab = SignUpTab[i]
		for j=1,3 do
			local n_ObjID = LuaFnGuid2ObjId(sceneId,n_SelfID_Tab[j])
			if n_ObjID and n_ObjID ~= -1 then
				t_ObjID_S[j] = n_ObjID
			else
				n_TeamNum_i = i
			end
		end
		if not n_TeamNum_i then
			if n_Process == 0 then
				t_ObjID[1] = t_ObjID_S[1]
				t_ObjID[2] = t_ObjID_S[2]
				t_ObjID[3] = t_ObjID_S[3]
				n_Process = 1
				n_TeamID_i_2 = i
			elseif n_Process == 1 then
				t_ObjID[4] = t_ObjID_S[1]
				t_ObjID[5] = t_ObjID_S[2]
				t_ObjID[6] = t_ObjID_S[3]
				n_Process = 2
				n_TeamID_i_3 = i
			end
		else
			for f = 1,3 do
				if t_ObjID_S[i] and t_ObjID_S[i] ~= -1 then
					NewWorld(sceneId,t_ObjID_S[i],x980003_QuitScene,x980003_QuitPosX,x980003_QuitPosZ)
				end
			end
		end
		n_TeamNum_i = nil
		if n_Process == 2 and n_TeamID_i_2 > 0 and n_TeamID_i_3 > 0 then
			for a = 1,6 do
				local nIlligalName = GetName( sceneId, t_ObjID[a])
				for b = 1,6 do
					if b ~= a then
--						if IsSameMAC(sceneId,t_ObjID[a],t_ObjID[b]) > 0 then
--							n_TeamNum_i = b
--							MonsterTalk(sceneId,targetId, "", "#{BWDH_180804_122}" )
--							MonsterTalk(sceneId,targetId, "", "ERROR:°²È«ÏµÍ³¼ì²âµ½ÄúµÄ¶ÓÔ±"..nIlligalName.."¿Í»§¶ËÊý¾ÝÒì³££¬Æä¿ÉÄÜ½øÐÐË«¿ª±ÈÈü£¡ÄúµÄ¶ÓÎé±¾´Î×Ê¸ñÒÑ±»È¡Ïû£¡" )
--							for c = 1,6 do
--								NewWorld(sceneId,t_ObjID[c],x980003_QuitScene,x980003_QuitPosX,x980003_QuitPosZ)
--							end
--							break
--						end
					end
				end
				if n_TeamNum_i then 
					break
				end
			end
			if not n_TeamNum_i then
				local nChallengeSign = SignUpStrTab[n_TeamID_i_2]..","..t_ObjID[1]..","..t_ObjID[2]..","..t_ObjID[3]..","..SignUpStrTab[n_TeamID_i_3]..","..t_ObjID[4]..","..t_ObjID[5]..","..t_ObjID[6]..","
				local Fmax = CallScriptFunction((980007), "DoChallenge",sceneId,nChallengeSign)
				if Fmax == 0 or Fmax == -1 then
					nHand = openfile(x980003_MatchingStr,"wb")
					if nHand then
						closefile(nHand)
					end
					MonsterTalk(sceneId,targetId, "", "#cFF0000Phòng chu¦n b¸:#cfff263Tr§n ð¤u trß¶ng ð¸a Ðã Gi¾i hÕn, Vui lòng Sau ðó LÕi Báo danh tiªn vào!" )
					nCopySceneNum = nCopySceneNum - 1
					for i=0,nCopySceneNum do
						local nPlayerID = LuaFnGetCopyScene_HumanObjId( sceneId, i )
						if nPlayerID and nPlayerID ~= -1 then
							NewWorld(sceneId,nPlayerID,x980003_QuitScene,x980003_QuitPosX,x980003_QuitPosZ)
						end
					end
					LuaFnSetWorldGlobalData(x980003_PublicCD,0)
					return
				elseif Fmax == 99999 then
					MonsterTalk(sceneId,targetId, "", "Vào Chiªn trß¶ng Th¤t bÕi, Vui lòng Mµt l¥n næa Báo danh tiªn vào" )
					for d = 1,6 do
						NewWorld(sceneId,t_ObjID[d],x980003_QuitScene,x980003_QuitPosX,x980003_QuitPosZ)
					end
				end
				n_Process = 0
				n_TeamID_i_2 = 0
				n_TeamID_i_3 = 0
				t_ObjID = {-1,-1,-1,-1,-1,-1}
			else
				n_Process = 0
				n_TeamID_i_2 = 0
				n_TeamID_i_3 = 0
				t_ObjID = {-1,-1,-1,-1,-1,-1}
			end
		end
		if i == nTeamNumber then
			if n_Process == 2 and n_TeamID_i_2 > 0 then
				local Js = SignUpStrTab[n_TeamID_i_2].."\n"
				nHand = openfile(x980003_MatchingStr,"wb")
				if nHand then
					write(nHand,Js)
					closefile(nHand)
				end
			else
				nHand = openfile(x980003_MatchingStr,"wb")
				if nHand then
					closefile(nHand)
				end
			end
			MonsterTalk(sceneId,targetId, "", "#cFF0000Phòng chu¦n b¸:#cfff263Vòng này Ghép ðµi Kªt thúc!" )
			LuaFnSetWorldGlobalData(x980003_PublicCD,0)
			return
		end
	end
end
---===================================================
---ÏûÏ¢¿ò
---===================================================
function x980003_Box( sceneId, selfId, targetId, Box )
	BeginEvent( sceneId )
		AddText( sceneId, Box )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

