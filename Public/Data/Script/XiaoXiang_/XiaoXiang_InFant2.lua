--äìÏæÖÆ×÷qq1400003003
x902929_g_ScriptId = 902929
function x902929_OnDefaultEvent( sceneId, selfId,XiaoXiang_targetId )
end
function x902929_OnEventRequest( sceneId, selfId, targetId, eventId)
	local xiaoxiang_Num=GetNumText()
	if xiaoxiang_Num==1 then
	end
end
function x902929_IsSkillLikeScript( sceneId, selfId)
	return 0
end

function x902929_IsInFantZhaoHuan( sceneId, selfId)
	local XiaoXiang_InnAm = LuaFnXiaoXiangGetInFantID( sceneId, selfId,x902929_XiaoXiang_Data1,x902929_XiaoXiang_Data2)
	if XiaoXiang_InnAm < 0 then
		x902929_NotifyTips( sceneId, selfId,"BÕn vçn chßa có con cái" )
		return
	end
	--local _,XiaoXiang_KbyIh=x229027_GetInfantData(sceneId,selfId)
	local _,XiaoXiang_KbyIh=LuaFnXiaoXiangGetInfantData(sceneId,selfId) --Ê¹ÓÃÐÂº¯Êý²âÊÔ byÒ×Çà
	XiaoXiang_KbyIh[3]=tonumber(XiaoXiang_KbyIh[3])
	XiaoXiang_KbyIh[2]=tonumber(XiaoXiang_KbyIh[2])
	if  XiaoXiang_KbyIh[3] == nil or XiaoXiang_KbyIh[3] < 91 then
		x902929_NotifyTips (sceneId, selfId,"Sau khi con cái ðÕt t¾i 91, m¾i có th¬ g÷i ra")
		return
	end
	local XiaoXiang_X,XiaoXiang_Z = GetWorldPos(sceneId,selfId)
	local XiaoXiang_nMstId = LuaFnCreateMonster(sceneId, XiaoXiang_InnAm+60000, XiaoXiang_X,XiaoXiang_Z+2, 32, -1, 902929)
	local XiaoXiang_MyName = GetName(sceneId,selfId)
	local XiaoXiang_MyName2 = ""
	if XiaoXiang_KbyIh[2] == 0 then
		XiaoXiang_MyName2 = "Công chúa"
	else
		XiaoXiang_MyName2 = "Công tØ"
	end
	SetCharacterName(sceneId, XiaoXiang_nMstId, "#e0000ff#W"..XiaoXiang_MyName.." "..XiaoXiang_MyName2)
	LuaFnSetNpcIntParameter( sceneId,XiaoXiang_nMstId,0,selfId)
	LuaFnSetNpcIntParameter( sceneId,XiaoXiang_nMstId,1,0)
	SetCharacterTimer( sceneId, XiaoXiang_nMstId, 800)
	SetMissionData(sceneId, selfId,XiaoXiang_InfantData,XiaoXiang_nMstId*1000+sceneId+1)
	x902929_NotifyTips( sceneId, selfId,"Tri®u h°i thành công" )
	SetMissionData(sceneId, selfId,MD_INFANT_ISOUT,1)
end


function x902929_IsInFantZhaoHui( sceneId, selfId)
	local MyIance2 = GetMissionData(sceneId, selfId,XiaoXiang_InfantData)
	if MyIance2 <= 0 then
		return
	end
	local XiaoXiang_InnAm = LuaFnXiaoXiangGetInFantID( sceneId, selfId,x902929_XiaoXiang_Data1,x902929_XiaoXiang_Data2)
	if XiaoXiang_InnAm < 0 then
		return
	end
	local nObjCeaSence = mod(MyIance2,1000)-1
	if nObjCeaSence ~= sceneId  then
		return
	end
	MyIance2 = floor(MyIance2/1000)
	if LuaFnIsObjValid(sceneId, MyIance2) ~= 1 or LuaFnIsCharacterLiving(sceneId, MyIance2) ~= 1  then
		return
	end
	local targetId = LuaFnGetNpcIntParameter( sceneId,MyIance2,0)
	if targetId ~= selfId  then
		return
	end
	SetMissionData(sceneId, selfId,XiaoXiang_InfantData,0)
	SetMissionData(sceneId, selfId,MD_INFANT_ISOUT,0)
	SetCharacterDieTime(sceneId, MyIance2, 3)
	x902929_NotifyTips( sceneId, selfId,"Con cái ðã thu h°i" )
end
function x229029_GetInfantData(sceneId,selfId)
	local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
	local Table = {}
	if handle ~= nil then
		for i = 1,10 do
			local LineData = read(handle, "*l")
			if LineData == nil then
				break
			end
			if i == 1 then
				local _,_,name,sex = strfind(LineData,"(.*)\t(.*)")
				Table[1] = name
				Table[2] = sex
			end
			if i == 2 then
				local _,_,level,Exp = strfind(LineData,"(.*)\t(.*)")
				Table[3] = level
				Table[4] = Exp
			end
			if i == 3 then
				local _,_,Fname,Mname = strfind(LineData,"(.*)\t(.*)")
				Table[5] = Fname
				Table[6] = Mname
			end
			if i == 4 then
				local _,_,shi,shu,li,yue,she = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[7] = shi
				Table[8] = shu
				Table[9] = li
				Table[10] = yue
				Table[11] = she
			end
			if i == 5 then
				local _,_,skill1,skill2,skill3,skill4 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)")
				Table[12] = skill1
				Table[13] = skill2
				Table[14] = skill3
				Table[15] = skill4
			end
			if i == 6 then
				local _,_,zhixiang,jieduan = strfind(LineData,"(.*)\t(.*)")
				Table[16] = zhixiang
				Table[17] = jieduan
			end
			if i == 7 then
				local _,_,shuxing1,shuxing2,shuxing3,shuxing4,shuxing5,shuxing6,shuxing7,shuxing8,shuxing9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[18] = shuxing1
				Table[19] = shuxing2
				Table[20] = shuxing3
				Table[21] = shuxing4
				Table[22] = shuxing5
				Table[23] = shuxing6
				Table[24] = shuxing7
				Table[25] = shuxing8
				Table[26] = shuxing9
			end
			if i == 8 then
				local _,_,eshuxing1,eshuxing2,eshuxing3,eshuxing4,eshuxing5,eshuxing6,eshuxing7,eshuxing8,eshuxing9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[27] = eshuxing1
				Table[28] = eshuxing2
				Table[29] = eshuxing3
				Table[30] = eshuxing4
				Table[31] = eshuxing5
				Table[32] = eshuxing6
				Table[33] = eshuxing7
				Table[34] = eshuxing8
				Table[35] = eshuxing9
			end
			if i == 9 then
				local _,_,card1,card2,card3,card4,card5,card6 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[36] = card1
				Table[37] = card2
				Table[38] = card3
				Table[39] = card4
				Table[40] = card5
				Table[41] = card6
			end
			if i == 10 then
				local _,_,card11,card22,card33,card44,card55,card66 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[42] = card11
				Table[43] = card22
				Table[44] = card33
				Table[45] = card44
				Table[46] = card55
				Table[47] = card66
			end
		end
		closefile(handle)
	end
	local str = ""
	for i =1,getn(Table) do
		str = str..Table[i]..","
	end
	local CardNum = ""
	for i = 42,47 do
		CardNum = CardNum..Table[i]
	end
	return str,Table
end
function x902929_MsgBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
	AddText( sceneId,  msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end
function x902929_NotifyTips(sceneId, selfId, msg)
	BeginEvent( sceneId )
	AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x902929_OnCharacterTimer( sceneId, objId, dataId, uTime )
	local targetId = LuaFnGetNpcIntParameter( sceneId,objId,0)
	if LuaFnIsObjValid(sceneId, targetId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, targetId) ~= 1 or LuaFnIsCharacterLiving(sceneId, targetId) ~= 1  then
		SetCharacterDieTime(sceneId, objId, 3)
		return
	end
	if IsInDist( sceneId, targetId , objId, 2 ) == 1 then
		return
	end
	if IsInDist( sceneId, targetId , objId, 25 ) ~= 1 then
		local nRet = LuaFnHaveImpactOfSpecificDataIndex(sceneId, objId,2680)
		if nRet ~= 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, objId, 2680, 0)
		end
		local PlayerX,PlayerZ = GetWorldPos(sceneId,targetId)
		SetPos(sceneId, objId, PlayerX, PlayerZ+2)
		AddPrimaryEnemy(sceneId,objId,targetId)
		return
	end
	if IsInDist( sceneId, targetId , objId, 18 ) ~= 1 then
		local nRet = LuaFnHaveImpactOfSpecificDataIndex(sceneId, objId,2681)
		if nRet ~= 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, objId, 2681, 0)
			AddPrimaryEnemy(sceneId,objId,targetId)
		end
		AddPrimaryEnemy(sceneId,objId,targetId)
		return
	end
	if IsInDist( sceneId, targetId , objId, 12 ) ~= 1 then
		local nRet = LuaFnHaveImpactOfSpecificDataIndex(sceneId, objId,2682)
		if nRet ~= 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, objId, 2682, 0)
			AddPrimaryEnemy(sceneId,objId,targetId)
			return
		end
		AddPrimaryEnemy(sceneId,objId,targetId)
		return
	end
	if IsInDist( sceneId, targetId , objId, 10 ) ~= 1 then
		local nRet = LuaFnHaveImpactOfSpecificDataIndex(sceneId, objId,2683)
		if nRet ~= 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, objId, 2683, 0)
			AddPrimaryEnemy(sceneId,objId,targetId)
			return
		end
		AddPrimaryEnemy(sceneId,objId,targetId)
		return
	end
	if IsInDist( sceneId, targetId , objId, 6 ) ~= 1 then
		local nRet = LuaFnHaveImpactOfSpecificDataIndex(sceneId, objId,2684)
		if nRet ~= 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, objId, 2684, 0)
			AddPrimaryEnemy(sceneId,objId,targetId)
			return
		end
		AddPrimaryEnemy(sceneId,objId,targetId)
		return
	end
	if IsInDist( sceneId, targetId , objId, 4 ) ~= 1 then
		local nRet = LuaFnHaveImpactOfSpecificDataIndex(sceneId, objId,2685)
		if nRet ~= 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, objId, 2685, 0)
			AddPrimaryEnemy(sceneId,objId,targetId)
			return
		end
		AddPrimaryEnemy(sceneId,objId,targetId)
		return
	end
	AddPrimaryEnemy(sceneId,objId,targetId)
end

function x902929_CreateIance( sceneId, selfId)
	local XiaoXiang_InnAm = LuaFnXiaoXiangGetInFantID( sceneId, selfId,x902929_XiaoXiang_Data1,x902929_XiaoXiang_Data2)
	local nMyData = GetMissionData(sceneId, selfId,XiaoXiang_InfantData)
	if nMyData < 1 then return end
	local _,XiaoXiang_KbyIh=LuaFnXiaoXiangGetInfantData(sceneId,selfId)
	local nObjCeaSence = mod(nMyData,1000)-1
	local MyIance2 = floor(nMyData/1000)
	local PlayerX,PlayerZ = GetWorldPos(sceneId,selfId)
	PlayerZ = PlayerZ + 2
	if LuaFnIsObjValid(sceneId, MyIance2) == 1 and LuaFnIsCharacterLiving(sceneId, MyIance2) == 1 and nObjCeaSence == sceneId then
		PlayerX,PlayerZ = GetWorldPos(sceneId,MyIance2)
		SetCharacterDieTime(sceneId, MyIance2, 1)
	end
	local nMstId = LuaFnCreateMonster(sceneId, XiaoXiang_InnAm+60000, PlayerX,PlayerZ,32,-1,902929)
	local MyName = GetName(sceneId,selfId)
	local XiaoXiang_MyName2 = ""
	if XiaoXiang_KbyIh[2] == 0 then
		XiaoXiang_MyName2 = "Công chúa"
	else
		XiaoXiang_MyName2 = "Công tØ"
	end
	SetCharacterName(sceneId, nMstId, "#e0000ff#W"..MyName.." "..XiaoXiang_MyName2)
	LuaFnSetNpcIntParameter( sceneId,nMstId,0,selfId)
	LuaFnSetNpcIntParameter( sceneId,nMstId,1,0)
	SetCharacterTimer( sceneId, nMstId, 800)
	SetMissionData(sceneId, selfId,XiaoXiang_InfantData,nMstId*1000+sceneId+1)
	SetMissionData(sceneId, selfId,MD_INFANT_ISOUT,1)
end


function x902929_CreateIanplayerDie( sceneId, selfId)
	local XiaoXiang_FjhJp = GetMissionData(sceneId, selfId,XiaoXiang_InfantData)
	if XiaoXiang_FjhJp ~= 0 then
		SetMissionData(sceneId, selfId,XiaoXiang_InfantData,0)
		SetMissionData(sceneId, selfId,MD_INFANT_ISOUT,0)
	end
end

function x902929_XiaoXiang_GetInfantData2(sceneId,selfId)
	local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
	local Table = {}
	if handle ~= nil then
		for i = 1,10 do
			local LineData = read(handle, "*l")
			if LineData == nil then
				break
			end
			if i == 1 then
				local _,_,name,sex = strfind(LineData,"(.*)\t(.*)")
				Table[1] = name
				Table[2] = sex
			end
			if i == 2 then
				local _,_,level,Exp = strfind(LineData,"(.*)\t(.*)")
				Table[3] = level
				Table[4] = Exp
			end
			if i == 3 then
				local _,_,Fname,Mname = strfind(LineData,"(.*)\t(.*)")
				Table[5] = Fname
				Table[6] = Mname
			end
			if i == 4 then
				local _,_,shi,shu,li,yue,she = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[7] = shi
				Table[8] = shu
				Table[9] = li
				Table[10] = yue
				Table[11] = she
			end
			if i == 5 then
				local _,_,skill1,skill2,skill3,skill4 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)")
				Table[12] = skill1
				Table[13] = skill2
				Table[14] = skill3
				Table[15] = skill4
			end
			if i == 6 then
				local _,_,zhixiang,jieduan = strfind(LineData,"(.*)\t(.*)")
				Table[16] = zhixiang
				Table[17] = jieduan
			end
			if i == 7 then
				local _,_,shuxing1,shuxing2,shuxing3,shuxing4,shuxing5,shuxing6,shuxing7,shuxing8,shuxing9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[18] = shuxing1
				Table[19] = shuxing2
				Table[20] = shuxing3
				Table[21] = shuxing4
				Table[22] = shuxing5
				Table[23] = shuxing6
				Table[24] = shuxing7
				Table[25] = shuxing8
				Table[26] = shuxing9
			end
			if i == 8 then
				local _,_,eshuxing1,eshuxing2,eshuxing3,eshuxing4,eshuxing5,eshuxing6,eshuxing7,eshuxing8,eshuxing9 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[27] = eshuxing1
				Table[28] = eshuxing2
				Table[29] = eshuxing3
				Table[30] = eshuxing4
				Table[31] = eshuxing5
				Table[32] = eshuxing6
				Table[33] = eshuxing7
				Table[34] = eshuxing8
				Table[35] = eshuxing9
			end
			if i == 9 then
				local _,_,card1,card2,card3,card4,card5,card6 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[36] = card1
				Table[37] = card2
				Table[38] = card3
				Table[39] = card4
				Table[40] = card5
				Table[41] = card6
			end
			if i == 10 then
				local _,_,card11,card22,card33,card44,card55,card66 = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
				Table[42] = card11
				Table[43] = card22
				Table[44] = card33
				Table[45] = card44
				Table[46] = card55
				Table[47] = card66
			end
		end
		closefile(handle)
	end
	local str = ""
	for i =1,getn(Table) do
		str = str..Table[i]..","
	end
	local CardNum = ""
	for i = 42,47 do
		CardNum = CardNum..Table[i]
	end
	local XiaoXiang_CfqBq={0,0,0,0,0,0,0,0}
	local XiaoXiang_VnnWu={"A","B","C","D","E","F","G","H"}
	for i=12,15 do
		for q=1,8 do
			if strfind(Table[i],XiaoXiang_VnnWu[q])~=nil then
				XiaoXiang_CfqBq[q]=XiaoXiang_CfqBq[q]+tonumber(strsub(Table[i],2,3))
			end
		end
	end
	local skillValue=0
	local mainAttribute = tonumber(Table[7]) + tonumber(Table[8]) + tonumber(Table[9]) + tonumber(Table[10]) + tonumber(Table[11])
	skillValue = 100 + floor(mainAttribute/500*100)
	if skillValue > 200 then
		skillValue = 200
	end
	for i=1,8 do
		XiaoXiang_CfqBq[i]=XiaoXiang_CfqBq[i]*(skillValue/100)*10
	end
	local heroType = tonumber(Table[16])
	local Infant_HeroCard = {tonumber(Table[36]),tonumber(Table[37]),tonumber(Table[38]),tonumber(Table[39]),tonumber(Table[40]),tonumber(Table[41])}
	local Infant_HeroCardQual = {tonumber(Table[42]),tonumber(Table[43]),tonumber(Table[44]),tonumber(Table[45]),tonumber(Table[46]),tonumber(Table[47])}
	local Addition = {1,1,1,1,1,1}	
	local isHeroFlash = 0
	local HeroTypeTable = {[0]=3,[1]=2,[2]=4,[3]=1}
	for i = 1,6 do
		if HeroTypeTable[mod(floor(Infant_HeroCard[i]/1000),10)] == heroType and mod(Infant_HeroCard[i],10) == 4 and Infant_HeroCardQual[i] == 9 then
			isHeroFlash = isHeroFlash + 1
		end
	end
	local Addition = {1,1,1,1,1,1}	
	for i = 1,6 do
		if HeroTypeTable[mod(floor(Infant_HeroCard[i]/1000),10)] == heroType then
			Addition[i] = 1.35
		end			
	end
	local nCon_1 = floor(tonumber(Table[18]) * Addition[2])
	local nCon_2 = tonumber(Table[27])
	local nHit_1 = floor(tonumber(Table[19])* Addition[3])
	local nHit_2 = tonumber(Table[28])
	local nDex_1 = floor(tonumber(Table[20])* Addition[5])
	local nDex_2 = tonumber(Table[29])
	local nMiss_1 = floor(tonumber(Table[21])* Addition[6])
	local nMiss_2 = tonumber(Table[30])
	local nCritical_1 = floor(tonumber(Table[22])* Addition[4])
	local nCritical_2 = tonumber(Table[31])
	local nIceAttack_1 = floor(tonumber(Table[23])* Addition[1])
	local nIceAttack_2 = tonumber(Table[32])
	local nFireAttack_1 = floor(tonumber(Table[24])* Addition[1])
	local nFireAttack_2 = tonumber(Table[33])
	local nXuanAttack_1 = floor(tonumber(Table[25])* Addition[1])
	local nXuanAttack_2 = tonumber(Table[34])
	local nPoisonAttack_1 = floor(tonumber(Table[26])* Addition[1])
	local nPoisonAttack_2 = tonumber(Table[35])
	return XiaoXiang_CfqBq[1],XiaoXiang_CfqBq[2],XiaoXiang_CfqBq[3],XiaoXiang_CfqBq[4],XiaoXiang_CfqBq[5],XiaoXiang_CfqBq[6],XiaoXiang_CfqBq[7],XiaoXiang_CfqBq[8],nCon_1+nCon_2,nHit_1+nHit_2,nDex_1+nDex_2,nMiss_1+nMiss_2,nCritical_1+nCritical_2,nIceAttack_1+nIceAttack_2,nFireAttack_1+nFireAttack_2,nXuanAttack_1+nXuanAttack_2,nPoisonAttack_1+nPoisonAttack_2
end
--56kal0dc5n