--鬼谷阵法系统-聚星阵·阴阳
--2019-10-4 15:41:09 逍遥子
x808253_g_ScriptId	= 808253;
--计时buff
x808253_g_TimeBuff = 967;
--外观ID
x808253_g_DataID = 16918;
--**********************************
--阵法触发-阴阳
--**********************************
function x808253_StartXinZhenYingYang(sceneId,selfId,nTargetID,nPosX,nPosY)
	--开始计时
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x808253_g_TimeBuff) == 0 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x808253_g_TimeBuff, 0);
	end
	--创建阵法OBJ
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	local MonsterID = LuaFnCreateMonster(sceneId,x808253_g_DataID, nPosX, nPosY, 6, -1,x808253_g_ScriptId);
	if MonsterID < 0 then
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
	LuaFnSetNpcIntParameter( sceneId,MonsterID,0,selfId)
	SetCurCamp(sceneId, MonsterID, MonsterID, GetCurCamp(sceneId, selfId, selfId))
	SetCharacterDieTime(sceneId, MonsterID,10000)
	SetCharacterTimer( sceneId, MonsterID,2000)--循环时钟
	SetCharacterName(sceneId, MonsterID, GetName(sceneId,selfId).."耺 d呓ng tinh tr c黙")
end
--**********************************
--OBJ时钟信息
--**********************************
function x808253_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if GetHp( sceneId, objId ) == 0 or LuaFnIsObjValid(sceneId, objId) ~= 1 or LuaFnIsCharacterLiving(sceneId, objId) ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	x808253_DoImpactToTarget_YinYang( sceneId, selfId , objId);
end
--**********************************
--阴阳星阵影响结算
--**********************************
function x808253_DoImpactToTarget_YinYang(sceneId,selfId,objId)
	--此处仅对布阵者产生影响
	--此处引擎结算，仅做显示用
	if IsInDist( sceneId, selfId, objId, 11 ) == 1 and 1 ~= LuaFnUnitIsEnemy(sceneId, selfId, objId) then
		LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, selfId, 32731, 0);
		LuaFnRefreshEngine(sceneId,objId)
	end
end
--**********************************
--默认触发事件
--**********************************
function x808253_OnDefaultEvent( sceneId, selfId, targetId)
	
end
--**********************************
--事件响应
--**********************************
function x808253_OnEventRequest( sceneId, selfId, targetId, eventId )
	
end
--**********************************
--死亡事件
--**********************************
function x808253_OnDie( sceneId, objId, killerId )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	LuaFnCancelSpecificImpact(sceneId,selfId,32731)
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	for i = 0, NearTeamSize - 1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if LuaFnIsObjValid(sceneId, PlayerId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, PlayerId) == 1 and LuaFnIsCharacterLiving(sceneId, PlayerId) == 1  then
			LuaFnCancelSpecificImpact(sceneId,PlayerId,32731)
		end
	end
end
--**********************************
--玩家屏幕中间提示
--**********************************
function x808253_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end