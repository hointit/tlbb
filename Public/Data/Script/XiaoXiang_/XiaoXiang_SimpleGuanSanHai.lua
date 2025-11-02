x931121_g_ScriptId = 931121
x931121_g_TickTime = 1
x931121_g_NoUserTime = 10
x931121_g_FuBenTime = 3*60*60
x931121_g_CopySceneType = 9888888
XiaoXiang_80CengCount=360
x931121_XiaoXiang_BossData={
[1]={339,51000,"Mµ Dung"},
[2]={337,51001,"Thiªu Lâm"},
[3]={338,51002,"Cái Bang"},
[4]={334,51003,"Nga Mi"},
[5]={333,51004,"Võ Ðang"},
[6]={330,51005,"QuÖ C¯c"},
[7]={332,51006,"Tiêu Dao"},
[8]={341,51007,"Thiên Long"},
[9]={335,51008,"Tinh Túc"},
[10]={336,51009,"Thiên S½n"},
[11]={331,51010,"Minh Giáo"},
[12]={340,51011,"Ðß¶ng Môn"},

[13]={331,51020,"Minh Giáo"},
[14]={333,51021,"Võ Ðang"},
[15]={337,51022,"Thiªu Lâm"},
[16]={332,51023,"Tiêu Dao"},
[17]={334,51024,"Nga Mi"},
[18]={336,51025,"Thiên S½n"},
[19]={335,51026,"Tinh Túc"},
[20]={341,51027,"Thiên Long"},
[21]={338,51028,"Cái Bang"},
[22]={339,51029,"Mµ Dung"},
[23]={330,51030,"QuÖ C¯c"},
[24]={340,51031,"Ðß¶ng Môn"},

[25]={331,51050,"Minh Giáo"},
[26]={333,51040,"Võ Ðang"},
[27]={337,51041,"Thiªu Lâm"},
[28]={332,51046,"Tiêu Dao"},
[29]={334,51043,"Nga Mi"},
[30]={336,51049,"Thiên S½n"},
[31]={335,51048,"Tinh Túc"},
[32]={341,51047,"Thiên Long"},
[33]={338,51042,"Cái Bang"},
[34]={339,51044,"Mµ Dung"},
[35]={330,51045,"QuÖ C¯c"},
[36]={340,51051,"Ðß¶ng Môn"},
}

function x931121_OnEnumerate( sceneId, selfId, targetId )
	BeginEvent(sceneId)
	AddText( sceneId,"#cFF0000Quan S½n Häi" )
	AddText( sceneId,"#GPhó bän T±ng cµng Có 100 t¥ng" )
	AddText( sceneId,"#cFF0000M²i t¥ng Ngçu nhiên Xu¤t hi®n Ba Môn phái thü quan Ð® tØ" )
	AddText( sceneId,"#cffcc00CØa äi Càng cao Khó khån Càng l¾n Yêu c¥u l§p nhóm Tiªn vào" )
	AddText( sceneId,"#cff99ccM²i ngß¶i M²i ngày Chï có th¬ Tham gia Mµt l¥n" )
	AddText( sceneId,"#GÐÕt t¾i t¥ng nh¤t ð¸nh Còn có th¬ Thß·ng thÑc Phong cänh khác nhé" )
	AddText( sceneId,"#YChú ý: Ðµi ngû toàn viên t× c¤p 80 Có th¬ Tham gia" )
	if sceneId==0 then
	AddNumText( sceneId, x931121_g_ScriptId, "Vào Quan S½n Häi T¥ng 1->79", 10, 111 )
	AddNumText( sceneId, x931121_g_ScriptId, "Vào Quan S½n Häi T¥ng 80->100", 10, 145 )
	end
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x931121_OnDefaultEvent( sceneId, selfId,targetId )

	if GetNumText() == 111 then
	LuaFnSetCopySceneData_Param(sceneId, 8, 1)
	x000000_MakeCopyScene(sceneId, playerId)
	end
	if GetNumText() == 145 then
	LuaFnSetCopySceneData_Param(sceneId, 8, 80)
	x000000_MakeCopyScene(sceneId, playerId)
	end

end

function x931121_OnEventRequest( sceneId, selfId, targetId, eventId)

	if LuaFnHasTeam(sceneId,selfId) ~= 1 then
		return 0, "#{PMF_20080521_02}"
	end

	if GetTeamLeader(sceneId,selfId) ~= selfId then
		return 0, "#{PMF_20080521_03}"
	end

	if GetTeamSize(sceneId,selfId) < 1 then
		return 0, "#{PMF_20080521_04}"
	end

	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	if GetTeamSize(sceneId,selfId) ~= NearTeamSize then
		return 0, "#{PMF_20080521_05}"
	end
	
	local Humanlist = {}
	local nHumanNum = 0

	for i=0, NearTeamSize-1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if GetLevel( sceneId, PlayerId ) < 80 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end
	end

	if nHumanNum > 10 then

		local msg = "    Trong ðµi ngû "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " Tu vi Còn th¤p, Có l¨ Không nên ði Thì t¯t h½n."
		return 0, msg

	end


	--ÊÇ·ñÓÐÈË½ñÌì×ö¹ý2´ÎÁË....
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

		if lastDayCount >= 10 then
			Humanlist[nHumanNum] = GetName( sceneId, PlayerId )
			nHumanNum = nHumanNum + 1
		end

	end

	if nHumanNum >= 10 then

		local msg = "    "
		for i=0, nHumanNum-2 do
			msg = msg .. Humanlist[i] .. " "
		end
		msg = msg .. Humanlist[nHumanNum-1] .. " Hôm nay Ðã Khiêu chiªn quá 1 L¥n Quan S½n Häi, M²i ngày Chï có th¬ Khiêu chiªn 1 L¥n."
		return 0, msg

	end
	return 1
end
function x931121_OnXiaoXiang_BOSS( sceneId, selfId,targetId )
	local XiaoXiang_nBtqy={}
	local XiaoXiang_nWqid=LuaFnGetCopySceneData_Param(sceneId, 8)
	if XiaoXiang_nWqid < 30 then
		for i=1,3 do
			local XiaoXiang_nJzcl=random(1,12)
			while XiaoXiang_nBtqy[XiaoXiang_nJzcl]==1 do
				XiaoXiang_nJzcl=random(1,12)
			end
			XiaoXiang_nBtqy[XiaoXiang_nJzcl]=1
		end
	elseif XiaoXiang_nWqid < 70 then
		for i=1,3 do
			local XiaoXiang_nJzcl=random(13,24)
			while XiaoXiang_nBtqy[XiaoXiang_nJzcl]==1 do
				XiaoXiang_nJzcl=random(13,24)
			end
			XiaoXiang_nBtqy[XiaoXiang_nJzcl]=1
		end
	else
		for i=1,3 do
			local XiaoXiang_nJzcl=random(25,36)
			while XiaoXiang_nBtqy[XiaoXiang_nJzcl]==1 do
				XiaoXiang_nJzcl=random(25,36)
			end
			XiaoXiang_nBtqy[XiaoXiang_nJzcl]=1
		end
	end
	for dere,nXhxm in XiaoXiang_nBtqy do
		local XiaoXiang_nWqid=LuaFnGetCopySceneData_Param(sceneId, 8)
		local x,y
		if XiaoXiang_nWqid<40 then
			x,y=96,96
		elseif XiaoXiang_nWqid>79 then
			x,y=59,59
		end
		local rr,tt=random(-5,5),random(-5,5)
		local nObjID = LuaFnCreateMonster(sceneId, x931121_XiaoXiang_BossData[dere][2], x+rr, y+rr, 21, x931121_XiaoXiang_BossData[dere][1], 904609);
		LuaFnDisableMonsterDropBox(sceneId, nObjID);
		SetCharacterName(sceneId,nObjID,x931121_XiaoXiang_BossData[dere][3].." Hµ V®")
		LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5298+XiaoXiang_nWqid-1, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 5398, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, nObjID, nObjID, nObjID, 18, 0)
		SetHp(sceneId, nObjID, GetMaxHp(sceneId, nObjID))
		local XiaoXiang_nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
		for i=0,XiaoXiang_nHumanCount-1 do
			local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
			BroadMsgByChatPipe(sceneId, XiaoXiang_nHumanId, "@*;SrvMsg;DBD:Chú ý:"..GetName(sceneId,nObjID).." Xu¤t hi®n", 0);
			LuaFnSendSpecificImpactToUnit(sceneId, XiaoXiang_nHumanId, XiaoXiang_nHumanId, XiaoXiang_nHumanId, 18, 0)
		end
	end
end
function x931121_MakeCopyScene( sceneId, selfId ,XiaoXiang_ZvzqNbw)
	if XiaoXiang_ZvzqNbw==nil then
		XiaoXiang_ZvzqNbw=0
	end
	local x = 0
	local z = 0
	local XiaoXiang_nXwac=""
	local XiaoXiang_nWqid=LuaFnGetCopySceneData_Param(sceneId, 8)

		if XiaoXiang_nWqid<39 then
			XiaoXiang_nXwac="tongquetai"
		elseif XiaoXiang_nWqid>79 then
			XiaoXiang_nXwac="dafo"
		end
	x,z = LuaFnGetWorldPos(sceneId,selfId)
	leaderguid=LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, XiaoXiang_nXwac..".nav")
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid)
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, x931121_g_NoUserTime*1000)
	LuaFnSetCopySceneData_Timer(sceneId, 1*1000)
	LuaFnSetCopySceneData_Param(sceneId, 0, x931121_g_CopySceneType)
	LuaFnSetCopySceneData_Param(sceneId, 1, x931121_g_ScriptId)
	LuaFnSetCopySceneData_Param(sceneId, 2, 0)
	LuaFnSetCopySceneData_Param(sceneId, 3, sceneId)
	LuaFnSetCopySceneData_Param(sceneId, 4, x)
	LuaFnSetCopySceneData_Param(sceneId, 5, z)
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId))
	LuaFnSetCopySceneData_Param(sceneId, 7, 0)
	if sceneId==0 then
	--	LuaFnSetCopySceneData_Param(sceneId, 8,1)
	else
		LuaFnSetCopySceneData_Param(sceneId, 8, LuaFnGetCopySceneData_Param(sceneId, 8)+1)
	end
	for i=9, 31 do
		LuaFnSetCopySceneData_Param(sceneId, i, 0)
	end
	LuaFnSetSceneLoad_Area( sceneId, XiaoXiang_nXwac.."_area.ini" )
	LuaFnSetSceneLoad_Monster( sceneId, XiaoXiang_nXwac.."_monster.ini" )
	local bRetSceneID = LuaFnCreateCopyScene(sceneId)
	BeginEvent(sceneId)
	if bRetSceneID>0 then
		AddText(sceneId,"TÕo Phó bän Thành công!");
	else
		AddText(sceneId,"Phó bän S¯ lßþng Ðã ðÕt Gi¾i hÕn, Vui lòng Ch¶ mµt chút ThØ lÕi!");
	end
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)
end
function x931121_OnCopySceneTimer( sceneId, nowTime )
	local XiaoXiang_tip=LuaFnGetCopySceneData_Param(sceneId, 9)
	local XiaoXiang_nWqid=LuaFnGetCopySceneData_Param(sceneId, 8)
	if XiaoXiang_tip==5 then
		local XiaoXiang_nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
		for i=0,XiaoXiang_nHumanCount-1 do
			local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId, XiaoXiang_nWqid)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,XiaoXiang_nHumanId, 202009151)
		end
	end
	if XiaoXiang_tip==10 then
		x931121_OnXiaoXiang_BOSS( sceneId, -1,-1 )
	end
	
	if XiaoXiang_tip>=15 then
		local XiaoXiang_nCount = GetMonsterCount(sceneId)
		
		if XiaoXiang_nCount<=0 then
			if XiaoXiang_nWqid==39 then
				local XiaoXiang_nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
				for i=0,XiaoXiang_nHumanCount-1 do
					local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
					SetPos(sceneId,XiaoXiang_nHumanId,96,96)
				end
				for i=0,XiaoXiang_nHumanCount-1 do
					local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
					if LuaFnIsTeamLeader(sceneId,XiaoXiang_nHumanId)==1 then
						x931121_MakeCopyScene( sceneId, XiaoXiang_nHumanId )
						return
					end
				end
			elseif XiaoXiang_nWqid==80 then
				local XiaoXiang_nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
				for i=0,XiaoXiang_nHumanCount-1 do
					local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
					SetPos(sceneId,XiaoXiang_nHumanId,59,59)
				end
				for i=0,XiaoXiang_nHumanCount-1 do
					local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
					if LuaFnIsTeamLeader(sceneId,XiaoXiang_nHumanId)==1 then
						x931121_MakeCopyScene( sceneId, XiaoXiang_nHumanId )
						return
					end
				end
			elseif XiaoXiang_nWqid==100 then
				local XiaoXiang_nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
				for i=0,XiaoXiang_nHumanCount-1 do
					local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
					BroadMsgByChatPipe(sceneId, XiaoXiang_nHumanId, "@*;SrvMsg;DBD:Ðã thông quan 100 t¥ng Ðïnh, Vui lòng R¶i khöi Phó bän!", 0);
					return
				end
			else
				XiaoXiang_tip=0
				LuaFnSetCopySceneData_Param(sceneId, 8,XiaoXiang_nWqid+1)
			end
			local XiaoXiang_nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
			for i=0,XiaoXiang_nHumanCount-1 do
				local XiaoXiang_nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
				if LuaFnIsTeamLeader(sceneId,XiaoXiang_nHumanId)==1 then
					local XiaoXiang_str = format( "#gff00f0Ngß¶i ch½i ".."#{_INFOUSR%s} dçn theo Ðµi ngû Thành công Thông qua #Y( Quan S½n Häi t¥ng %s )", GetName(sceneId,XiaoXiang_nHumanId),XiaoXiang_nWqid)
					BroadMsgByChatPipe( sceneId, XiaoXiang_nHumanId, XiaoXiang_str, 4 )
				end
				BeginUICommand(sceneId)
				UICommand_AddInt(sceneId, XiaoXiang_nWqid)
				UICommand_AddInt(sceneId, 1)
				EndUICommand(sceneId)
				DispatchUICommand(sceneId,XiaoXiang_nHumanId, 202009152)
			end
			
		end
		
	end
	LuaFnSetCopySceneData_Param(sceneId, 9,XiaoXiang_tip+1)
end
function x931121_OnCopySceneReady( sceneId, destsceneId )
	leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId)
	leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid)
	if LuaFnIsCanDoScriptLogic( sceneId, leaderObjId ) ~= 1 then
		return
	end
	local x,y=""
	local XiaoXiang_nWqid=LuaFnGetCopySceneData_Param(sceneId, 8)
	if XiaoXiang_nWqid<40 then
		x,y=96,96
	elseif XiaoXiang_nWqid>79 then
		x,y=59,59
	end
	if LuaFnHasTeam( sceneId, leaderObjId ) == 0  then
		--		NewWorld( sceneId, leaderObjId, destsceneId, 96, 96) ;
	else
		local	nearteammembercount = GetNearTeamCount( sceneId, leaderObjId)
		local mems = {}
		for	i=0,nearteammembercount-1 do
			mems[i] = GetNearTeamMember(sceneId, leaderObjId, i)
			local lastTime = GetMissionData( sceneId, mems[i], XiaoXiang_GuanSanHaiTimes )
			local lastDayTime,lastDayCount=floor( lastTime/100),mod(lastTime,100)
			if GetDayTime() > lastDayTime then 
			lastDayTime = GetDayTime() 
			lastDayCount = 0 
			end
			if sceneId==2 then
				if lastDayCount>=10 then
				else
					--lastDayCount = lastDayCount + 1
					lastTime = lastDayTime * 100 + lastDayCount
					SetMissionData( sceneId, mems[i], XiaoXiang_GuanSanHaiTimes, lastTime )
					NewWorld( sceneId, mems[i], destsceneId, x, y)
				end
			else
				NewWorld( sceneId, mems[i], destsceneId, x, y)
			end
			
		end
	end
end


function x931121_OnPlayerEnter( sceneId, selfId )	
	local lastTime = GetMissionData( sceneId, selfId, XiaoXiang_GuanSanHaiTimes )
	local lastDayTime = floor( lastTime / 100 )
	local lastDayCount = mod( lastTime, 100 )
	local CurDayTime = GetDayTime()

	if CurDayTime > lastDayTime then
		lastDayTime = CurDayTime
		lastDayCount = 0
	end

	--lastDayCount = lastDayCount + 1
	lastTime = lastDayTime * 100 + lastDayCount
	SetMissionData( sceneId, selfId, XiaoXiang_GuanSanHaiTimes, lastTime )		
end
function x931121_OnHumanDie( sceneId, selfId, killerId )
end
function x931121_MsgBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
	AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
function x931121_NotifyTips(sceneId, selfId, msg)
	BeginEvent( sceneId )
	AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x931121_CloseMe(sceneId, selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId, selfId, 1000)
end
function x931121_IsSkillLikeScript( sceneId, selfId)
	return 0
end