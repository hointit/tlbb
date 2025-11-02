--³àÉ°Ö®Ð«
--ÉúËÀÀÞÌ¨¡¤ÎâÓÀ
--2019-10-22 14:50:21 åÐÒ£×Ó¶þ¿ª

--½Å±¾ºÅ
x892015_g_ScriptId	= 892015

--¸±±¾Âß¼­½Å±¾ºÅ....
x892015_g_FuBenScriptId = 892009

--buff....
x892015_Buff_MianYi1	= 10472	--ÃâÒßÒ»Ð©¸ºÃæÐ§¹û....
x892015_Buff_MianYi2	= 10471	--ÃâÒßÆÕÍ¨ÒþÉí....

x892015_Buff_E1			= 10234
x892015_Buff_E2			= 10235

--AI Index....
x892015_IDX_CombatTime		= 1	--½øÈëÕ½¶·µÄ¼ÆÊ±Æ÷....ÓÃÓÚ¼ÇÂ¼ÒÑ¾­½øÈëÕ½¶·¶à³¤Ê±¼äÁË....
x892015_IDX_UseSkillIndex	= 2	--½ÓÏÂÀ´¸ÃÊ¹ÓÃ¼¼ÄÜ±íÖÐµÄµÚ¼¸¸ö¼¼ÄÜ....

x892015_IDX_CombatFlag 			= 1	--ÊÇ·ñ´¦ÓÚÕ½¶·×´Ì¬µÄ±êÖ¾....
x892015_IDX_IsKuangBaoMode	= 2	--ÊÇ·ñ´¦ÓÚ¿ñ±©Ä£Ê½µÄ±êÖ¾....

x892015_DogName = {"hoàng s¡c yêu tinh","h°ng s¡c yêu tinh","tØ s¡c yêu tinh"}
x892015_BossTalk = {"#{SXRW_090630_111}","#{SXRW_090630_113}","#{SXRW_090630_112}"}
x892015_DogID = {13541,13542,13543,13544,13545,13546}
x892015_BossID = {13451,13452,13453,13454,13455,13456}

--**********************************
--Èë¿Úº¯Êý
--**********************************
function x892015_OnDefaultEvent( sceneId, selfId, targetId )
	CallScriptFunction(892009,"RefreshNewMonster",sceneId,selfId,targetId);
end


--**********************************
--³õÊ¼»¯....
--**********************************
function x892015_OnInit(sceneId, selfId)
	--ÖØÖÃAI....
	x892015_ResetMyAI( sceneId, selfId )
end

--**********************************
--ÐÄÌø....
--**********************************
function x892015_OnHeartBeat(sceneId, selfId, nTick)

	--¼ì²âÊÇ²»ÊÇËÀÁË....
	if LuaFnIsCharacterLiving(sceneId, selfId) ~= 1 then
		return
	end

	--¼ì²âÊÇ·ñ²»ÔÚÕ½¶·×´Ì¬....
	if 0 == MonsterAI_GetBoolParamByIndex( sceneId, selfId, x892015_IDX_CombatFlag ) then
		return
	end

	--¿ñ±©×´Ì¬²»ÐèÒª×ßÂß¼­....
	if 1 == MonsterAI_GetBoolParamByIndex( sceneId, selfId, x892015_IDX_IsKuangBaoMode ) then
		return
	end

	--==================================
	--¸ù¾Ý½ÚÄ¿µ¥ÊÍ·Å¼¼ÄÜ....
	--==================================

	--»ñµÃÕ½¶·Ê±¼äºÍÒÑ¾­Ö´ÐÐµ½¼¼ÄÜ±íÖÐµÄµÚ¼¸Ïî....
	local CombatTime = MonsterAI_GetIntParamByIndex( sceneId, selfId, x892015_IDX_CombatTime )
    local NextSkillIndex = MonsterAI_GetIntParamByIndex( sceneId, selfId, x892015_IDX_UseSkillIndex )

	--ÀÛ¼Ó½øÈëÕ½¶·µÄÊ±¼ä....
	MonsterAI_SetIntParamByIndex( sceneId, selfId, x892015_IDX_CombatTime, CombatTime + nTick )

	--Èç¹ûÒÑ¾­µ½ÁËÓÃÕâ¸ö¼¼ÄÜµÄÊ±¼äÔòÊ¹ÓÃ¼¼ÄÜ....
	if (CombatTime+nTick) < 300*1000 then
        if  (CombatTime+nTick) >= NextSkillIndex*20000 then
			local TeamLev = floor(LuaFnGetCopySceneData_Param(sceneId,31)/10)-6
			local nMonsterNum = GetMonsterCount(sceneId)
			local jiance = 0
			for j=0, nMonsterNum-1 do
				local MonsterId = GetMonsterObjID(sceneId,j)
				local MosDataID = GetMonsterDataID(sceneId, MonsterId )
				if MosDataID == x892015_DogID[TeamLev] then
					jiance = 1
					break
				end
			end
			if jiance == 1 then  --ÓÐÐ¡¹ÖÔò·µ»Ø
				return
			end

			if  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId,8873) == 1 then
				return
			end
			MonsterAI_SetIntParamByIndex( sceneId, selfId, x892015_IDX_UseSkillIndex, NextSkillIndex+1 )
			x892015_UseMySkill( sceneId, selfId )
		end
    else
		MonsterAI_SetBoolParamByIndex( sceneId, selfId, x892015_IDX_IsKuangBaoMode, 1 )
		x892015_SkillE_KuangBao( sceneId, selfId )
	end
end

--**********************************
--½øÈëÕ½¶·....
--**********************************
function x892015_OnEnterCombat(sceneId, selfId, enmeyId)

	--¼Ó³õÊ¼buff....
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x892015_Buff_MianYi1, 0 )
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x892015_Buff_MianYi2, 0 )

	--ÖØÖÃAI....
	x892015_ResetMyAI( sceneId, selfId )

	--ÉèÖÃ½øÈëÕ½¶·×´Ì¬....
	MonsterAI_SetBoolParamByIndex( sceneId, selfId, x892015_IDX_CombatFlag, 1 )
	
	--·¢±í½²»°
	LuaFnNpcChat(sceneId, selfId, 0, "#{SXRW_090119_073}")
end


--**********************************
--Àë¿ªÕ½¶·....
--**********************************
function x892015_OnLeaveCombat(sceneId, selfId)

	--ÖØÖÃAI....
	x892015_ResetMyAI( sceneId, selfId )

	--ÂúÑª×Ô¼º....
    SetHp(sceneId,selfId,GetMaxHp(sceneId,selfId))

end


--**********************************
--É±ËÀµÐÈË....
--**********************************
function x892015_OnKillCharacter(sceneId, selfId, targetId)

end


--**********************************
--ËÀÍö....
--**********************************
function x892015_OnDie( sceneId, selfId, killerId )

	--È¡µÃµ±Ç°³¡¾°ÀïµÄÈËÊý
	local num = LuaFnGetCopyScene_HumanCount( sceneId )
	--ÎïÆ·µôÂä
	CallScriptFunction(x892015_g_FuBenScriptId,"OnDropBoxFromBoss",sceneId,selfId,3);

	if killmosternum == nil then
	     killmosternum = 3
	else
	     killmosternum = killmosternum + 1
	end
	if  killmosternum ~= nil and killmosternum <= 7 then
	     CallScriptFunction(x892015_g_FuBenScriptId,"SetFubenTimer",sceneId, killmosternum,1)
	end 
	if killmosternum == 8 then
	    killmosternum = nil
	    LuaFnSetCopySceneData_Param(sceneId, 4, 1)
		--¸øÍæ¼Ò»î¶¯ÊýÖµ±ä¶¯
		CallScriptFunction(x892015_g_FuBenScriptId,"AddPlayerPrize",sceneId);
	end 
end


--**********************************
--ÖØÖÃAI....
--**********************************
function x892015_ResetMyAI( sceneId, selfId )

	--ÖØÖÃ²ÎÊý....
	MonsterAI_SetIntParamByIndex( sceneId, selfId, x892015_IDX_CombatTime, 0 )
	MonsterAI_SetIntParamByIndex( sceneId, selfId, x892015_IDX_UseSkillIndex, 1 )

	MonsterAI_SetBoolParamByIndex( sceneId, selfId, x892015_IDX_IsKuangBaoMode, 0 )
	MonsterAI_SetBoolParamByIndex( sceneId, selfId, x892015_IDX_CombatFlag, 0 )

	--Çå³ýbuff....
	LuaFnCancelSpecificImpact( sceneId, selfId, x892015_Buff_E1 )
	LuaFnCancelSpecificImpact( sceneId, selfId, x892015_Buff_E2 )

end

--**********************************
--BOSSÊ¹ÓÃ¼¼ÄÜ....
--**********************************
function x892015_UseMySkill( sceneId, selfId )
	--ÎÂÜ°ÌáÊ¾
	CallScriptFunction(892009,"TipAllHuman",sceneId,"#{SXRW_090119_162}");
	local Dogyes = random(3)
	LuaFnNpcChat(sceneId, selfId, 0, x892015_BossTalk[Dogyes])
	local x,z = GetWorldPos( sceneId, selfId )
	CreateSpecialObjByDataIndex(sceneId, selfId, 133, x, z, 0)
	local TeamLev = floor(LuaFnGetCopySceneData_Param(sceneId,31)/10)-6
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 8873, 0)
	for i = 1,3 do
		local a,b = random(3) - random(3),random(3)-random(3)
		local Dog_ScriptId = 892023
		if i == Dogyes then
			Dog_ScriptId = 892022
		end
		local objId = LuaFnCreateMonster(sceneId, x892015_DogID[TeamLev],x+a,z+b, 19, 0, Dog_ScriptId )
		SetUnitReputationID(sceneId, objId, objId, 28)
		SetCharacterName( sceneId, objId, x892015_DogName[i] )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, objId, 8873+i, 0)
	end
end

--**********************************
--Ð¡¹ÖÉ±¶ÔÁËÂð....
--**********************************
function x892015_KillDog(sceneId,Check)

	if Check == 1 then
		local TeamLev = floor(LuaFnGetCopySceneData_Param(sceneId,31)/10)-6
		local nMonsterNum = GetMonsterCount(sceneId)
		local jiance = 0
		for j=0, nMonsterNum-1 do
			local MonsterId = GetMonsterObjID(sceneId,j)
			local MosDataID = GetMonsterDataID(sceneId, MonsterId )
			if MosDataID == x892015_DogID[TeamLev] then
				LuaFnDeleteMonster( sceneId, MonsterId )  --É¾³ýÐ¡¹Ö
			end
		end
		for k=0, nMonsterNum-1 do
			local MonsterId = GetMonsterObjID(sceneId,k)
			local MosDataID = GetMonsterDataID(sceneId, MonsterId )
			if MosDataID == x892015_BossID[TeamLev] then
				LuaFnNpcChat(sceneId, MonsterId, 0, "#{SXRW_090630_120}")
				local Hp,MaxHp = GetHp( sceneId, MonsterId ),GetMaxHp( sceneId, MonsterId )
				if Hp > MaxHp*0.1 then
					SetHp( sceneId, MonsterId,(Hp-MaxHp*0.1) )
				end
				break
			end
		end
		Check = 0
		return
	elseif Check == 0 then
		local TeamLev = floor(LuaFnGetCopySceneData_Param(sceneId,31)/10)-6
		local nMonsterNum = GetMonsterCount(sceneId)
		local jiance = 0
		for j=0, nMonsterNum-1 do
			local MonsterId = GetMonsterObjID(sceneId,j)
			local MosDataID = GetMonsterDataID(sceneId, MonsterId )
			if MosDataID == x892015_DogID[TeamLev] then
				LuaFnCancelSpecificImpact( sceneId, selfId, 8873 )
				LuaFnDeleteMonster( sceneId, MonsterId )  --É¾³ýÐ¡¹Ö
			end
		end
		for k=0, nMonsterNum-1 do
			local MonsterId = GetMonsterObjID(sceneId,k)
			local MosDataID = GetMonsterDataID(sceneId, MonsterId )
			if MosDataID == x892015_BossID[TeamLev] then
				LuaFnNpcChat(sceneId, MonsterId, 0, "#{SXRW_090630_121}")
				LuaFnSendSpecificImpactToUnit(sceneId, MonsterId, MonsterId, MonsterId, 8873, 0)
				break
			end
		end
		return
	end
end

--**********************************
--¿ñ±©¼¼ÄÜ....
--**********************************
function x892015_SkillE_KuangBao( sceneId, selfId )

	-- --È¡ÏûBCDµÄbuff....
	-- LuaFnCancelSpecificImpact( sceneId, selfId, x892015_Buff_B )
	-- LuaFnCancelSpecificImpact( sceneId, selfId, x892015_Buff_C )
	-- LuaFnCancelSpecificImpact( sceneId, selfId, x892015_Buff_D )

	--¼Ó¿ñ±©buff....
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x892015_Buff_E1, 0 )
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x892015_Buff_E2, 0 )
end

--**********************************
--¶Ô»°¿òÌáÊ¾
--**********************************
function x892015_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

