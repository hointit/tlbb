--鬼谷阵法系统-聚星阵·长生
--2019-10-4 15:41:09 逍遥子
x808254_g_ScriptId	= 808254;
--计时buff
x808254_g_TimeBuff = 967;
--外观ID
x808254_g_DataID = 16916;
--**********************************
--阵法触发-长生
--**********************************
function x808254_StartXinZhenChangSheng(sceneId,selfId,nTargetID,nPosX,nPosY)
	--开始计时
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x808254_g_TimeBuff) == 0 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x808254_g_TimeBuff, 0);
	end
	--创建阵法OBJ
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	local MonsterID = LuaFnCreateMonster(sceneId,x808254_g_DataID, nPosX, nPosY, 6, -1,x808254_g_ScriptId);
	if MonsterID < 0 then
		LuaFnSetSkillCoolDownByCoolDwonId(sceneId,selfId,59,0)
		x808254_Tips( sceneId, selfId, "Tr ph醦 ph髇g th韈h th b読, vui l騨g m祎 l n鎍 ph髇g th韈h" )
		return
	end
		
	--阵法血量设置
	local nMaxHp = GetMaxHp( sceneId, selfId );
	local nZhenFaObjHp = floor(nMaxHp * 0.15)
	if nZhenFaObjHp < 1 then
		nZhenFaObjHp = 1
	end
	
	SetHp(sceneId,MonsterID,nZhenFaObjHp);
	LuaFnSetMonsterExp(sceneId, MonsterID, 0);
	LuaFnDisableMonsterDropBox(sceneId, MonsterID);
	--自身OBJID保存
	LuaFnSetNpcIntParameter( sceneId,MonsterID,0,selfId);
	--长生星阵血量保存
	local nAddValue = floor( nMaxHp * 0.03)
	if nAddValue < 1 then
		nAddValue = 1
	end
	LuaFnSetNpcIntParameter( sceneId,MonsterID,1,nAddValue);
	SetCurCamp(sceneId, MonsterID, MonsterID, GetCurCamp(sceneId, selfId, selfId))
	SetCharacterDieTime(sceneId, MonsterID,30000)
	SetCharacterTimer( sceneId, MonsterID,3000)--循环时钟
	SetCharacterName(sceneId, MonsterID, GetName(sceneId,selfId).."Tr叨ng sinh tinh tr c黙")
	
end
--**********************************
--OBJ时钟信息
--**********************************
function x808254_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if GetHp( sceneId, objId ) == 0 or LuaFnIsObjValid(sceneId, objId) ~= 1 or LuaFnIsCharacterLiving(sceneId, objId) ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	--自身影响
	x808254_DoImpactToTarget_ChangShen( sceneId, selfId , objId);
	--队友影响
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	for i = 0, NearTeamSize - 1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if LuaFnIsObjValid(sceneId, PlayerId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, PlayerId) == 1 and LuaFnIsCharacterLiving(sceneId, PlayerId) == 1  then
			x808254_DoImpactToTarget_ChangShen( sceneId,PlayerId,objId)
		end
	end
end
--**********************************
--长生星阵影响结算
--**********************************
function x808254_DoImpactToTarget_ChangShen(sceneId,selfId,objId)
	if IsInDist( sceneId, selfId, objId, 11 ) == 1 and 1 ~= LuaFnUnitIsEnemy(sceneId, selfId, objId) then
		--长生星阵状态显示
		LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, selfId, 994, 0);
		LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, selfId, 996, 0);
		IncreaseHp( sceneId, selfId, LuaFnGetNpcIntParameter( sceneId,objId,1))
	end
end
--**********************************
--默认触发事件
--**********************************
function x808254_OnDefaultEvent( sceneId, selfId, targetId)
	
end
--**********************************
--事件响应
--**********************************
function x808254_OnEventRequest( sceneId, selfId, targetId, eventId )
	
end
--**********************************
--死亡事件
--**********************************
function x808254_OnDie( sceneId, objId, killerId )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	LuaFnCancelSpecificImpact(sceneId,selfId,994)
	LuaFnCancelSpecificImpact(sceneId,selfId,996)
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	for i = 0, NearTeamSize - 1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if LuaFnIsObjValid(sceneId, PlayerId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, PlayerId) == 1 and LuaFnIsCharacterLiving(sceneId, PlayerId) == 1  then
			LuaFnCancelSpecificImpact(sceneId,PlayerId,994)
			LuaFnCancelSpecificImpact(sceneId,PlayerId,996)
		end
	end
end
--**********************************
--玩家屏幕中间提示
--**********************************
function x808254_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end