--脚本号
--帮会令牌-系列技能
--2019-10-17 18:21:57 逍遥子原创
x808262_g_ScriptId = 808262
--MD_EQUIP_LINGPAI_SKILLTIME
--**********************************
--寒冰化劲触发
--**********************************
function x808262_OnImpactFadeOut( sceneId, selfId, impactId )
	local nNowTime = LuaFnGetCurrentTime()
    if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 30  then
		return
	end
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 109 ) == 0 then
		return
	end
	local nQual = LuaFnGetItemQual(sceneId,selfId,109)
	if nQual < 1 or nQual > 9 then
		return
	end
	SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime);
	local nStartImpact = 0
	if impactId == 13009 then
		--寒冰化劲
		nStartImpact = 13010
	elseif impactId == 13028 then
		--炎气化劲
		nStartImpact = 13029
	elseif impactId == 13047 then
		--玄法化劲
		nStartImpact = 13048
	elseif impactId == 13066 then
		--百毒化劲
		nStartImpact = 13067
	elseif impactId == 13085 then
		--敛神观光
		local targetId = LuaFnGetTargetObjID(sceneId, selfId)
		if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
			return
		end
		nStartImpact = 13086
		if GetCharacterType( sceneId, targetId ) == 1 then
			--是人
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nStartImpact + (nQual - 1), 0 )
			LuaFnRefreshEngine(sceneId,targetId)
		else
			nStartImpact = 13095
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nStartImpact + (nQual - 1), 0 )
		end
		return
	elseif impactId == 13113 then
		--凭虚御风
		nStartImpact = 13114
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nStartImpact + (nQual - 1), 0 )
		LuaFnRefreshEngine(sceneId,targetId)
		return
	elseif impactId == 13172 then
		--气定神闲
		nStartImpact = 13173
	elseif impactId == 13191 then
		--力破乾坤
		local posX,posZ = -1,-1;
		local targetId = LuaFnGetTargetObjID(sceneId, selfId)
		if targetId ~= -1 then
			if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
				return
			end
			posX,posZ = LuaFnGetUnitPosition(sceneId, targetId)
		end
		--枚举人类
		local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId);
		for i = 0, nHumanCount - 1 do
			LuaFnUnitIsEnemy(sceneId, LuaFnGetCopyScene_HumanObjId(sceneId, i), selfId)
		end
		--枚举怪物ID
		local nMonsterNum = GetMonsterCount(sceneId)
		for i=0, nMonsterNum - 1 do
			LuaFnUnitIsEnemy(sceneId, GetMonsterObjID(sceneId,i), selfId)
		end
		local neffectCount = {3,4,5,6,7,8,9,10,12}
		LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, 5.0, -1, 1, neffectCount[nQual],13192, 6)
		return
	elseif impactId == 13202 then
		--罡气护体
		nStartImpact = 13203
	end
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, nStartImpact + (nQual - 1), 0 )
end
