--鬼谷阵法系统-绝星阵·七杀
--2019-10-4 15:41:09 逍遥子
x808256_g_ScriptId	= 808256;
--计时buff
x808256_g_TimeBuff = 967;
--外观ID
x808256_g_DataID = 16927;
--**********************************
--阵法触发-七杀
--**********************************
function x808256_StartXinZhenQiSha(sceneId,selfId,nTargetID,nPosX,nPosY)
	--开始计时
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x808256_g_TimeBuff) == 0 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x808256_g_TimeBuff, 0);
	end
	--创建阵法OBJ
	--创建阵法OBJ
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	local MonsterID = LuaFnCreateMonster(sceneId,x808256_g_DataID, nPosX, nPosY, 6, -1,x808256_g_ScriptId);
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
	LuaFnSetNpcIntParameter( sceneId,MonsterID,0,selfId);
	--七杀星阵血量保存
	local nAddValue = floor(nMaxHp * 0.01)
	if nAddValue < 1 then
		nAddValue = 1
	end
	LuaFnSetNpcIntParameter( sceneId,MonsterID,1,nAddValue);
	
	SetCurCamp(sceneId, MonsterID, MonsterID, GetCurCamp(sceneId, selfId, selfId))
	SetCharacterDieTime(sceneId, MonsterID,15000)
	SetCharacterTimer( sceneId, MonsterID,2000)--循环时钟
	SetCharacterName(sceneId, MonsterID, GetName(sceneId,selfId).."Th S醫 Tinh tr c黙")
end
--**********************************
--OBJ时钟信息
--**********************************
function x808256_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if GetHp( sceneId, objId ) == 0 or LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	--枚举角色ID
	local PlayerList = {};
	local numPlayer = 0;
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId);
	for i = 0, nHumanCount - 1 do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i);
		if IsInDist( sceneId, nHumanId, objId, 11 ) == 1 and selfId ~= nHumanId and 1 == LuaFnUnitIsEnemy(sceneId, nHumanId, selfId) and LuaFnIsObjValid(sceneId, nHumanId) == 1 and LuaFnIsCharacterLiving(sceneId, nHumanId) == 1 then
			numPlayer = numPlayer + 1;
			PlayerList[numPlayer] = nHumanId;
		end
	end
	--枚举怪物ID
	local nMonsterNum = GetMonsterCount(sceneId)
	for i=0, nMonsterNum - 1 do
		local MonsterId = GetMonsterObjID(sceneId,i)
		if IsInDist( sceneId, MonsterId, objId, 11 ) == 1 and objId ~= MonsterId and 1 == LuaFnUnitIsEnemy(sceneId, MonsterId, selfId) and LuaFnIsObjValid(sceneId, MonsterId) == 1 and LuaFnIsCharacterLiving(sceneId, MonsterId) == 1 then
			numPlayer = numPlayer+1
			PlayerList[numPlayer] = MonsterId;
		end
	end
	if numPlayer < 1 then
		return
	end
	--随机造成阵法影响
	local nRand = random(1,6)
	if numPlayer < nRand then
		nRand = numPlayer;
	end
	local nHaveImpactObj = {};
	for i = 1,nRand do
		nHaveImpactObj[i] = -1;
	end
	for i = 1,nRand do
		local retplayer = random(1,numPlayer)
		for j = 1,nRand do
			if PlayerList[retplayer] ~= nil and PlayerList[retplayer] ~= nHaveImpactObj[j] then
				LuaFnSetDamage(sceneId, selfId, PlayerList[retplayer], LuaFnGetNpcIntParameter( sceneId,objId,1))
				LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, PlayerList[retplayer], 984, 0);
				if LuaFnHaveImpactOfSpecificDataIndex(sceneId, PlayerList[retplayer], 206) == 1 then
					--减速
					LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, PlayerList[retplayer], 924, 0);
				else
					--定身
					LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, PlayerList[retplayer], 206, 0);
				end
				nHaveImpactObj[j] = PlayerList[retplayer]
				break
			end
		end
	end
	return
end
--**********************************
--默认触发事件
--**********************************
function x808256_OnDefaultEvent( sceneId, selfId, targetId)
	
end
--**********************************
--事件响应
--**********************************
function x808256_OnEventRequest( sceneId, selfId, targetId, eventId )
	
end
--**********************************
--死亡事件
--**********************************
function x808256_OnDie( sceneId, selfId, killerId )
	
end
--**********************************
--玩家屏幕中间提示
--**********************************
function x808256_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end