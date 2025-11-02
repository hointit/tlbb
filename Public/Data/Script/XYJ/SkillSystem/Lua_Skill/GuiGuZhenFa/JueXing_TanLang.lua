--鬼谷阵法系统-聚星阵·贪狼
--2019-10-4 15:41:09 逍遥子
x808257_g_ScriptId	= 808257;
--计时buff
x808257_g_TimeBuff = 967;
--外观ID
x808257_g_DataID = 16928;
--**********************************
--阵法触发-贪狼
--**********************************
function x808257_StartXinZhenTanLang(sceneId,selfId,nTargetID,nPosX,nPosY)
	--开始计时
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x808257_g_TimeBuff) == 0 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x808257_g_TimeBuff, 0);
	end
	--创建阵法OBJ
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	local MonsterID = LuaFnCreateMonster(sceneId,x808257_g_DataID, nPosX, nPosY, 6, -1,x808257_g_ScriptId);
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
	--贪狼星阵增加属性保存
	local nMaxNatureVal = 0;
	for i = 13,16 do
		if LuaFnGetHumanAttrData(sceneId,selfId,i) > nMaxNatureVal then
			nMaxNatureVal = LuaFnGetHumanAttrData(sceneId,selfId,i);
		end
	end
	local nAddValue = floor(nMaxNatureVal * 0.1);
	if nAddValue < 1 then
		nAddValue = 1
	end
	if nAddValue > 2000 then
		nAddValue = 2000;
	end
	LuaFnSetNpcIntParameter( sceneId,MonsterID,1,nAddValue);
	
	SetCurCamp(sceneId, MonsterID, MonsterID, GetCurCamp(sceneId, selfId, selfId))
	SetCharacterDieTime(sceneId, MonsterID,15000)
	SetCharacterTimer( sceneId, MonsterID,2000)--循环时钟
	SetCharacterName(sceneId, MonsterID, GetName(sceneId,selfId).."Tham Lang tinh tr c黙")
end
--**********************************
--OBJ时钟信息
--**********************************
function x808257_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if GetHp( sceneId, objId ) == 0 or LuaFnIsObjValid(sceneId, objId) ~= 1 or LuaFnIsCharacterLiving(sceneId, objId) ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	--自身影响
	x808257_DoImpactToTarget_TanLang( sceneId, selfId , objId);
	--队友影响
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	for i = 0, NearTeamSize - 1 do
		local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		if LuaFnIsObjValid(sceneId, PlayerId) == 1 and LuaFnIsCanDoScriptLogic(sceneId, PlayerId) == 1 and LuaFnIsCharacterLiving(sceneId, PlayerId) == 1  then
			x808257_DoImpactToTarget_TanLang( sceneId,PlayerId,objId)
		end
	end
end
--**********************************
--贪狼星阵影响结算
--**********************************
function x808257_DoImpactToTarget_TanLang(sceneId,selfId,objId)
	--此处引擎结算，此处需要传入对应的数据
	if IsInDist( sceneId, selfId, objId, 11 ) == 1 and 1 ~= LuaFnUnitIsEnemy(sceneId, selfId, objId) then
		--impact se data 3697 
		--impact data 32730
		--add md index is 51
		local nAddValue = LuaFnGetNpcIntParameter( sceneId,objId,1);
		LuaFnSendSpecificImpactToUnit(sceneId, objId, objId, selfId, 32730, 0);
		SetMissionData(sceneId,objId,MD_GUIGU_ZHENFA_SKILL_TANLANG,nAddValue);
		LuaFnRefreshEngine(sceneId,objId)
	end
end
--**********************************
--默认触发事件
--**********************************
function x808257_OnDefaultEvent( sceneId, selfId, targetId)
	
end
--**********************************
--事件响应
--**********************************
function x808257_OnEventRequest( sceneId, selfId, targetId, eventId )
	
end
--**********************************
--死亡事件
--**********************************
function x808257_OnDie( sceneId, selfId, killerId )
	
end
--**********************************
--玩家屏幕中间提示
--**********************************
function x808257_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end