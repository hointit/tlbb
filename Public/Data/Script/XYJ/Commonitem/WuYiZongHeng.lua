--ÎäÒâ×Ýºá
--[MODIFY 2019-6-26 12:57:15 XYZ QQ857904341]
x900002_g_ScriptId = 900002
--ÎäÒâµÈ¼¶ÏûºÄ
x900002_g_SkillLevCost ={
	[1]={5,10,16,23,32,43,57,74,95},
	[2]={4,8,13,19,27,37,50,67,88},
	[3]={3,6,10,15,22,31,43,59,79}
}
x900002_ZhaoHui_ExpTable = 
{
	[1] = {[1] = 1450,[2] = 2900},
	[2] = {[1] = 1500,[2] = 3000},
	[3] = {[1] = 1550,[2] = 3100},
	[4] = {[1] = 1600,[2] = 3200},
}
x900002_TianFuSkill_ID = {766,767,768,769,770,771,772,773,774,775,776,777,778,779,780}
x900002_SXnam = {"Gi¾i hÕn SL","Bång công","Höa công","Huy«n công","Ðµc công","Chính Xác","Né Tránh","Xuyên Thích","Mi­n Xuyên Thích"}
x900002_TianFuBookNam = {"Ð¤u Chi Thß","Tøc Chi Thß","Hành Chi Thß","Phßþc Chi Thß","Tuy®t Chi Thß"}
x900002_Material_ZFXS = {38002046,38002047} --×Ï¸®ÐÇËè
--**********************************
--ÎäÒâÕÒ»Ø
--**********************************
function x900002_FindOutNeiXi(sceneId,selfId,Option)
	local nMartialLevel = mod(GetMissionData(sceneId,selfId,WUYI_LEVEL),10000)
	if (nMartialLevel >= 150) then
		x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170907_420}")
		return
	end
	local _,_,_,_,nFindLevel = LuaFnGetMartialLevelInfo(nMartialLevel + 1);
	if GetLevel(sceneId,selfId) < nFindLevel then
		x900002_NotifyTips(sceneId,selfId,format(StringTable_GetData(323),nFindLevel))
		return
	end
	local YesterdayNum = GetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL)
	local RealMonsterNum1,RealMonsterNum2 = YesterdayNum,YesterdayNum
	local nLevelIndex = x900002_ZhaoHui_PlayerLevel2Index(sceneId,selfId)
	local RewardExp1 = x900002_ZhaoHui_ExpTable[nLevelIndex][1] * YesterdayNum;
	local RewardExp2 = x900002_ZhaoHui_ExpTable[nLevelIndex][2] * YesterdayNum;
	if(nMartialLevel + 1 == 150 ) then
		local nCurExp = GetMissionData(sceneId,selfId,WUYI_EXP)
		local nMaxNeedExp = 284580000 - nCurExp
		--x900002_NotifyTips(sceneId,selfId,nMaxNeedExp)
		if(nMaxNeedExp > 0) then
			if(RewardExp1 > nMaxNeedExp) then
				RealMonsterNum1 =  ceil(nMaxNeedExp / x900002_ZhaoHui_ExpTable[nLevelIndex][1])
				RewardExp1 = nMaxNeedExp --½ð±Ò
			end
			if(RewardExp2 > nMaxNeedExp) then
				RealMonsterNum2 =  ceil(nMaxNeedExp / x900002_ZhaoHui_ExpTable[nLevelIndex][2])
				RewardExp2 = nMaxNeedExp --Ôª±¦
			end
		end
	end
	
	if Option == 1 then --½ð±ÒÕÒ»Ø
	    local nNeedMoney = ceil((600000 / 3000) * RealMonsterNum1)
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,"#{WYXT_20170907_417}")
			UICommand_AddString(sceneId,format(StringTable_GetData(325),YesterdayNum,nNeedMoney,RewardExp1))
			UICommand_AddInt(sceneId,1028)
			UICommand_AddInt(sceneId,Option)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,201812311)
		return
	end
	if Option == 2 then --Ôª±¦ÕÒ»Ø
	    local nNeedYuanBao = ceil((360 / 3000) * RealMonsterNum2)
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,"#{WYXT_20170907_416}")
			
			UICommand_AddString(sceneId,format(StringTable_GetData(324),YesterdayNum,nNeedYuanBao,RewardExp2))
			UICommand_AddInt(sceneId,1028)
			UICommand_AddInt(sceneId,Option)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,201812311)
		return
	end
end
function x900002_FindOutNeiXi_Final(sceneId,selfId,Option)
	local nMartialLevel = mod(GetMissionData(sceneId,selfId,WUYI_LEVEL),10000)
	if (nMartialLevel >= 150) then
		x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170907_420}")
		return
	end
	local _,_,_,_,nFindLevel = LuaFnGetMartialLevelInfo(nMartialLevel + 1);
	if( GetLevel(sceneId,selfId) < nFindLevel) then
		x900002_NotifyTips(sceneId,selfId,format(StringTable_GetData(326),nFindLevel));
		return
	end
--	x900002_NotifyTips(sceneId,selfId,"Option "..Option)
    local YesterdayNum = GetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL)
	local RealMonsterNum1,RealMonsterNum2 = YesterdayNum,YesterdayNum
	local nLevelIndex = x900002_ZhaoHui_PlayerLevel2Index(sceneId,selfId)
	local RewardExp1 = x900002_ZhaoHui_ExpTable[nLevelIndex][1] * YesterdayNum;
	local RewardExp2 = x900002_ZhaoHui_ExpTable[nLevelIndex][2] * YesterdayNum;
	if(nMartialLevel + 1 == 150 ) then
		local nCurExp = GetMissionData(sceneId,selfId,WUYI_EXP)
		local nMaxNeedExp = 284580000 - nCurExp
		if(nMaxNeedExp > 0) then
			if(RewardExp1 > nMaxNeedExp) then
				RealMonsterNum1 =  ceil(nMaxNeedExp / x900002_ZhaoHui_ExpTable[nLevelIndex][1])
				RewardExp1 = nMaxNeedExp --½ð±Ò
			end
			if(RewardExp2 > nMaxNeedExp) then
				RealMonsterNum2 =  ceil(nMaxNeedExp / x900002_ZhaoHui_ExpTable[nLevelIndex][2])
				RewardExp2 = nMaxNeedExp --Ôª±¦
			end
		end
	end
	--x900002_ZhaoHui_ExpTable
    if Option == 1 then --½ð±ÒÕÒ»Ø
	    local nNeedMoney = ceil((600000 / 3000) * RealMonsterNum1)
		local money = GetMoney(sceneId,selfId)
		if money < nNeedMoney then
			x900002_NotifyTips(sceneId,selfId,format(StringTable_GetData(327),nNeedMoney))
			return
		end
		AddMoney(sceneId,selfId, -nNeedMoney);
		SetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL,0)
		x900002_AddWuYiExp_Server( sceneId,selfId,RewardExp1 )
		--SetMissionData(sceneId,selfId,WUYI_EXP,GetMissionData(sceneId,selfId,WUYI_EXP) + RewardExp1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
		x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170907_413}")
	end
	if Option == 2 then --Ôª±¦ÕÒ»Ø
	    local nNeedYuanBao = ceil((360 / 3000) * RealMonsterNum2)
		local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
		if(nYuanBao < nNeedYuanBao) then
			x900002_NotifyTips(sceneId,selfId,format(StringTable_GetData(328),nNeedYuanBao))
			return
		end
		LuaFnCostYuanBao(sceneId,selfId,nNeedYuanBao)
		SetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL,0)
		x900002_AddWuYiExp_Server( sceneId,selfId,RewardExp2 )
		--SetMissionData(sceneId,selfId,WUYI_EXP,GetMissionData(sceneId,selfId,WUYI_EXP) + RewardExp2)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
		x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170907_413}")
	end
end
function x900002_ZhaoHui_PlayerLevel2Index(sceneId,selfId)
	local nLevel = GetLevel(sceneId,selfId)
	if(nLevel >= 85 and nLevel < 90) then
		return 1;
	elseif (nLevel >= 90 and nLevel < 100) then
		return 2;
	elseif (nLevel >= 100 and nLevel < 110) then
		return 3;
	elseif (nLevel >= 110 and nLevel < 120) then
		return 4;
	else
		return 1;
	end
end
--**********************************
--¶³½áÎäÒâ
--**********************************
function x900002_CoolDownWuYi(sceneId,selfId)
    local State = GetMissionFlag(sceneId,selfId,MF_IS_COOL_WUYI)
	if State == 0 then
		local KillNum = mod(GetMissionData(sceneId,selfId,WUYI_KILL_NUM),10000)
		if KillNum >= 3000 then
		    x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170811_183}")
			return
		end
	    SetMissionFlag(sceneId,selfId,MF_IS_COOL_WUYI,1)
		x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170803_20}")
	else
		SetMissionFlag(sceneId,selfId,MF_IS_COOL_WUYI,0)
		x900002_NotifyTips(sceneId,selfId,"#{WYXT_20170811_184}")
	end
	BeginUICommand(sceneId)
	   UICommand_AddInt(sceneId,GetMissionFlag(sceneId,selfId,MF_IS_COOL_WUYI))
	   EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 2019032101 )
end
--**********************************
--ÎäÒâÊý¾ÝÃ¿ÈÕÖØÖÃ
--**********************************
function x900002_ClearUp(sceneId,selfId)
    if floor(GetMissionData(sceneId,selfId,WUYI_LEVEL)/10000) ~= GetDayTime() then
		local KillNum = mod(GetMissionData(sceneId,selfId,WUYI_KILL_NUM),10000)
		KillNum = 3000 - KillNum --»ñµÃ×òÌìÊ£ÓàµÄÎäÒâÉ±¹ÖÊý
		if KillNum <= 0 then
			KillNum = 0
		end
		SetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL,KillNum)
        SetMissionData(sceneId,selfId,WUYI_KILL_NUM,floor(GetMissionData(sceneId,selfId,WUYI_KILL_NUM)/10000)*10000)
        SetMissionData(sceneId,selfId,WUYI_LEVEL,mod(GetMissionData(sceneId,selfId,WUYI_LEVEL),10000) + GetDayTime()*10000)
    end
end
--**********************************
--ÎäÒâ»¯Æø
--**********************************
function x900002_RecycleAttrPoint(sceneId,selfId,nIdx,nYuanBaoPay)
	if nIdx == nil or nIdx < 0 or nIdx > 8 then
        return
    end
	local KillPoint = nIdx + 1
	local WuYiSX = {}
	WuYiSX[0] = floor(GetMissionData(sceneId,selfId,WUYI_1)/10000)
	WuYiSX[1] = mod(GetMissionData(sceneId,selfId,WUYI_1),10000)
	WuYiSX[2] = floor(GetMissionData(sceneId,selfId,WUYI_2)/10000)
	WuYiSX[3] = mod(GetMissionData(sceneId,selfId,WUYI_2),10000)
	WuYiSX[4] = floor(GetMissionData(sceneId,selfId,WUYI_3)/10000)
	WuYiSX[5] = mod(GetMissionData(sceneId,selfId,WUYI_3),10000)
	WuYiSX[6] = floor(GetMissionData(sceneId,selfId,WUYI_4)/10000)
	WuYiSX[7] = mod(GetMissionData(sceneId,selfId,WUYI_4),10000)
	WuYiSX[8] = floor(GetMissionData(sceneId,selfId,WUYI_5)/10000)
	WuYiSX[9] = mod(GetMissionData(sceneId,selfId,WUYI_5),10000)

	if WuYiSX[KillPoint] <= 0 then
		x900002_NotifyTips( sceneId, selfId, "#{WYXT_20170803_48}" )
		return
	else
		x900002_NotifyTips( sceneId, selfId, "Hi®n tÕi v¸ trí ði¬m s¯ thuµc tính"..WuYiSX[KillPoint].."" )
	end

	local HumanMoney = LuaFnGetMoney( sceneId, selfId )
  	local HumanMoneyJZ = GetMoneyJZ( sceneId, selfId );
	if HumanMoney + HumanMoneyJZ < 50000 then
		x900002_NotifyTips( sceneId, selfId, "Ti«n vàng thiªu#{_EXCHG50000}" )
		return
	end

	if LuaFnMtl_GetCostNum(sceneId, selfId,x900002_Material_ZFXS[1],x900002_Material_ZFXS[2]) < 1 then
	   x900002_NotifyTips( sceneId, selfId, "#{WYXT_20170803_50}" )	
	   return
	end
	
	LuaFnCostMoneyWithPriority(sceneId, selfId, 50000); --¿Û³ý½ð±Ò
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900002_Material_ZFXS[1],x900002_Material_ZFXS[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end

	local NewPoint = random(1,9)
	if NewPoint == KillPoint then
		if KillPoint <= 5 then
			NewPoint = KillPoint + 1
		else
			NewPoint = KillPoint - 1
		end
	end

	WuYiSX[KillPoint] = WuYiSX[KillPoint] - 1
	WuYiSX[NewPoint] = WuYiSX[NewPoint] + 1

	SetMissionData(sceneId,selfId,WUYI_1,WuYiSX[0]*10^4+WuYiSX[1])
	SetMissionData(sceneId,selfId,WUYI_2,WuYiSX[2]*10^4+WuYiSX[3])
	SetMissionData(sceneId,selfId,WUYI_3,WuYiSX[4]*10^4+WuYiSX[5])
	SetMissionData(sceneId,selfId,WUYI_4,WuYiSX[6]*10^4+WuYiSX[7])
	SetMissionData(sceneId,selfId,WUYI_5,WuYiSX[8]*10^4+WuYiSX[9])
	
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
	local nStr = format(StringTable_GetData(319),x900002_SXnam[KillPoint],x900002_SXnam[NewPoint]);
	x900002_NotifyTips(sceneId,selfId,nStr);
	x900002_WUYI_Refresh1(sceneId,selfId,NewPoint)
	return
end
--**********************************
--ÎäÒâÒ»¼ü»¯Æø
--**********************************
function x900002_RecycleAllAttrPoint(sceneId,selfId)
	
end
--**********************************
--ÎäÒâ¼¼ÄÜÑÐÏ°
--**********************************
function x900002_LearnTalent(sceneId,selfId,nlayer,nId)
	if nlayer == nil or nlayer < 0 or nlayer > 5 then
        return
    end
	if nId == nil or nId < 0 or nId > 15 then
		return
	end
	local nWYLevel = mod(GetMissionData(sceneId,selfId,WUYI_LEVEL),10000)
	if nlayer*5 > nWYLevel then
		x900002_NotifyTips(sceneId,selfId,format(StringTable_GetData(320),nWYLevel,tostring(nlayer*5)))
		return
	end
	if nlayer ~= floor((nId + 2)/3) then	
		return
	end
	local TianFuSkill = {}
	TianFuSkill[0] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_A)/10000)  --ÅàÔªµãÊý
	TianFuSkill[1] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_A),10000)          --µÚ1±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[2] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_BC)/10000)        --µÚ2±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[3] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_BC),10000)          --µÚ3±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[4] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_DE)/10000)        --µÚ4±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[5] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_DE),10000)          --µÚ5±¾Êé¼¼ÄÜµÈ¼¶

    if TianFuSkill[0] < 1 then
		x900002_NotifyTips( sceneId, selfId, "#{WYXT_20170803_71}" )
		return
	else
		TianFuSkill[0] = TianFuSkill[0] - 1
	end

	if floor(TianFuSkill[nlayer]/100) == 0 then
		TianFuSkill[nlayer] = nId * 100 + 1
		AddSkill(sceneId, selfId,x900002_TianFuSkill_ID[nId])
	else
		if floor(TianFuSkill[nlayer]/100) ~= nId then
			x900002_NotifyTips( sceneId, selfId, "Vui lòng lña ch÷n chính xác kÛ nång tiªn hành thång c¤p!" )
			return
		end
		if mod(TianFuSkill[nlayer],100) >= 10 then
			x900002_NotifyTips(sceneId,selfId,format(StringTable_GetData(321),GetSkillName(x900002_TianFuSkill_ID[nId])));
			return
		end
		TianFuSkill[nlayer] = TianFuSkill[nlayer] + 1
	end
	SetMissionData(sceneId,selfId,WUYI_SKILL_A,TianFuSkill[0]*10^4+TianFuSkill[1])
	SetMissionData(sceneId,selfId,WUYI_SKILL_BC,TianFuSkill[2]*10^4+TianFuSkill[3])
	SetMissionData(sceneId,selfId,WUYI_SKILL_DE,TianFuSkill[4]*10^4+TianFuSkill[5])
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
	x900002_NotifyTips( sceneId, selfId,format(StringTable_GetData(322),GetSkillName(x900002_TianFuSkill_ID[nId]),mod(TianFuSkill[nlayer],100)))	
	x900002_WUYI_Refresh2(sceneId,selfId) 	
	return
end
--**********************************
--ÎäÒâ¼¼ÄÜÒÅÍü
--**********************************
function x900002_RecycleTalent(sceneId,selfId,nlayer,nId)
	if nlayer == nil or nlayer < 0 or nlayer > 5 then
        return
    end
    if nId == nil or nId < 0 or nId > 15 then
		return
	end
	if nlayer ~= floor((nId + 2)/3) then	
		return
	end

	local TianFuSkill = {}
	TianFuSkill[0] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_A)/10000)  --ÅàÔªµãÊý
	TianFuSkill[1] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_A),10000)          --µÚ1±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[2] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_BC)/10000)        --µÚ2±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[3] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_BC),10000)          --µÚ3±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[4] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_DE)/10000)        --µÚ4±¾Êé¼¼ÄÜµÈ¼¶
	TianFuSkill[5] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_DE),10000)          --µÚ5±¾Êé¼¼ÄÜµÈ¼¶

	if floor(TianFuSkill[nlayer]/100) == 0 then
		x900002_NotifyTips( sceneId, selfId,format(StringTable_GetData(329),x900002_TianFuBookNam[nlayer]))
		return
	end

	if mod(TianFuSkill[nlayer],100) <= 0 then
		x900002_NotifyTips( sceneId, selfId, "Bí truy«n dæ li®u cüa bÕn d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! E-01" )
		return
	end

	if floor(TianFuSkill[nlayer]/100) ~= nId then
		x900002_NotifyTips( sceneId, selfId, "Bí truy«n dæ li®u cüa bÕn d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! E-02" )
		return
	end

	local HumanMoney = LuaFnGetMoney( sceneId, selfId )
  	local HumanMoneyJZ = GetMoneyJZ( sceneId, selfId );
	if HumanMoney + HumanMoneyJZ < 100000 then
		x900002_NotifyTips( sceneId, selfId, "Ti«n vàng thiªu#{_EXCHG100000}" )
		return
	end

	local nDelJZ, nDelMoney = LuaFnCostMoneyWithPriority(sceneId, selfId, 100000);
	if nDelJZ == -1 then
		x900002_NotifyTips( sceneId, selfId, "Ti«n vàng kh¤u tr× th¤t bÕi" )
		return
	end

	TianFuSkill[0] = TianFuSkill[0] + mod(TianFuSkill[nlayer],100)  --Ìì¸³µãÊý»Ø¹é
	TianFuSkill[nlayer] = 0   --¼¼ÄÜ¹éÁã
	DelSkill( sceneId,selfId,x900002_TianFuSkill_ID[nId] )

	SetMissionData(sceneId,selfId,WUYI_SKILL_A,TianFuSkill[0]*10^4+TianFuSkill[1])
	SetMissionData(sceneId,selfId,WUYI_SKILL_BC,TianFuSkill[2]*10^4+TianFuSkill[3])
	SetMissionData(sceneId,selfId,WUYI_SKILL_DE,TianFuSkill[4]*10^4+TianFuSkill[5])

	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
	x900002_NotifyTips( sceneId, selfId, format(StringTable_GetData(330),x900002_TianFuBookNam[nlayer],x900002_TianFuBookNam[nlayer]))	
	x900002_WUYI_Refresh2(sceneId,selfId) 	
	return
end
--**********************************
--ÎäÒâ¼Óµã
--**********************************
function x900002_AddAttr(sceneId,selfId)
	local QianLingNum = floor(GetMissionData(sceneId,selfId,WUYI_1)/10000)
	if QianLingNum <= 0 then
		x900002_NotifyTips( sceneId, selfId, "#{WYXT_20170803_46}" )	
		x900002_NotifyTips( sceneId, selfId, "#{WYXT_20170907_372}" )	
		return
	end
	SetMissionData(sceneId,selfId,WUYI_1,GetMissionData(sceneId,selfId,WUYI_1)-10000)
	local SuiJiPoint = random(1,9)
	if SuiJiPoint == 1 then
	   SetMissionData(sceneId,selfId,WUYI_1,GetMissionData(sceneId,selfId,WUYI_1)+1)
	elseif SuiJiPoint == 2 then
	   SetMissionData(sceneId,selfId,WUYI_2,GetMissionData(sceneId,selfId,WUYI_2)+10000)
	elseif SuiJiPoint == 3 then
	   SetMissionData(sceneId,selfId,WUYI_2,GetMissionData(sceneId,selfId,WUYI_2)+1)
	elseif SuiJiPoint == 4 then
	   SetMissionData(sceneId,selfId,WUYI_3,GetMissionData(sceneId,selfId,WUYI_3)+10000)
	elseif SuiJiPoint == 5 then
	   SetMissionData(sceneId,selfId,WUYI_3,GetMissionData(sceneId,selfId,WUYI_3)+1)
	elseif SuiJiPoint == 6 then
	   SetMissionData(sceneId,selfId,WUYI_4,GetMissionData(sceneId,selfId,WUYI_4)+10000)
	elseif SuiJiPoint == 7 then
	   SetMissionData(sceneId,selfId,WUYI_4,GetMissionData(sceneId,selfId,WUYI_4)+1)
	elseif SuiJiPoint == 8 then
	   SetMissionData(sceneId,selfId,WUYI_5,GetMissionData(sceneId,selfId,WUYI_5)+10000)
	elseif SuiJiPoint == 9 then
	   SetMissionData(sceneId,selfId,WUYI_5,GetMissionData(sceneId,selfId,WUYI_5)+1)
	end
	LuaFnRefreshHumanData(sceneId,selfId)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
	x900002_NotifyTips( sceneId, selfId, "["..x900002_SXnam[SuiJiPoint].."]Ðã ðÕt ðßþc 1 ði¬m Võ Ý ti«m linh tång thêm.")
	x900002_WUYI_Refresh1(sceneId,selfId,SuiJiPoint) 	
	return
end

--**********************************
--ÎäÒâ¼¼ÄÜ¼Ì³Ð
--**********************************
function x900002_WUYI_SKILLJICHENG(sceneId,selfId)
	local TianFuSkill = {}
		  TianFuSkill[1] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_A),10000)          --µÚ1±¾Êé¼¼ÄÜµÈ¼¶
		  TianFuSkill[2] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_BC)/10000)        --µÚ2±¾Êé¼¼ÄÜµÈ¼¶
		  TianFuSkill[3] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_BC),10000)          --µÚ3±¾Êé¼¼ÄÜµÈ¼¶
		  TianFuSkill[4] = floor(GetMissionData(sceneId,selfId,WUYI_SKILL_DE)/10000)        --µÚ4±¾Êé¼¼ÄÜµÈ¼¶
		  TianFuSkill[5] = mod(GetMissionData(sceneId,selfId,WUYI_SKILL_DE),10000)          --µÚ5±¾Êé¼¼ÄÜµÈ¼¶
	for i= 1,5 do
		if floor(TianFuSkill[i]/100) ~= 0 then
			AddSkill(sceneId,selfId,x900002_TianFuSkill_ID[tonumber(floor(TianFuSkill[i]/100))])
		end
	end
end
--**********************************
--Ôö¼ÓÎäÒâÄÚÏ¢[ServerÓÃ¡¿
--**********************************
function x900002_AddWuYiExp_Server(sceneId,selfId,number)
	--/////////////////
    if number == nil or number < 1 then
       return
    end

    local WuyiLev = mod(GetMissionData(sceneId,selfId,WUYI_LEVEL),10000)
    local OldNeixi = GetMissionData(sceneId,selfId,WUYI_EXP)
    local NewNeixi = OldNeixi + number
    local BiaojiLev = WuyiLev
    local QianLing,PeiYuan,AddQL = 0,0,0 --Ç¬Áê£¬ÅàÔª

    if WuyiLev >= 150 then
       return
    end

    if WuyiLev < 20 then
       AddQL = 2
    elseif WuyiLev >= 20 and WuyiLev < 70 then
       AddQL = 4
    elseif WuyiLev >= 70 and WuyiLev < 120 then
       AddQL = 6
    else
       AddQL = 8
    end
	local nMartialExp = LuaFnGetMartialLevelInfo(BiaojiLev + 1)
    if nMartialExp ~= nil then
		if NewNeixi >= nMartialExp then
			NewNeixi = NewNeixi - nMartialExp
			QianLing = QianLing + AddQL
			if BiaojiLev > 0 and mod(BiaojiLev+1,5) == 0 then
				PeiYuan = PeiYuan + 1
			end
			BiaojiLev = BiaojiLev + 1
		end
    end

    x900002_NotifyTips( sceneId, selfId, "Các hÕ ðÕt ðßþc nµi tÑc"..number.."." )

    SetMissionData(sceneId,selfId,WUYI_EXP,NewNeixi)
    if WuyiLev ~= BiaojiLev then
       SetMissionData(sceneId,selfId,WUYI_LEVEL,GetDayTime()*10000 + BiaojiLev )
       SetMissionData(sceneId,selfId,WUYI_1,GetMissionData(sceneId,selfId,WUYI_1)+QianLing*10000)
       SetMissionData(sceneId,selfId,WUYI_SKILL_A,GetMissionData(sceneId,selfId,WUYI_SKILL_A)+PeiYuan*10000)
    end
end
--**********************************
--Ôö¼ÓÎäÒâÄÚÏ¢-Í¨ÓÃ
--**********************************
function x900002_WuyiExpUp( sceneId,selfId,number )
    LuaFnAddWuYiExp(sceneId,selfId,number)
end
--**********************************
--ÖØÐÂ´ò¿ªÎäÒâ½çÃæ1
--**********************************
function x900002_WUYI_Refresh1(sceneId,selfId,Index) --Index´ú±í¸øÄÇÒ»Î»¼ÓÊôÐÔ
	BeginUICommand(sceneId)
	   UICommand_AddInt(sceneId,1)
	   UICommand_AddInt(sceneId,Index)
	
	   UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL))
	   EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201711091 )
end

--**********************************
--ÖØÐÂ´ò¿ªÎäÒâ½çÃæ2
--**********************************
function x900002_WUYI_Refresh2(sceneId,selfId) 
	BeginUICommand(sceneId)
	   UICommand_AddInt(sceneId,2);
	   UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL))
	   EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201711091 )
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x900002_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end


