--桃花岛技能-八列之舞
--2019-11-20 17:29:04 逍遥子
x808280_g_scriptId = 808280
--外观ID
x808280_g_DataID = 55003;
--增伤标记BUFF
x808280_g_SaveDamageImpact = 13224;
--
--LuaFnIsLiRenOu(sceneId,nDataID)
--**********************************
--BUFF响应
--**********************************
function x808280_OnImpactFadeOut( sceneId, selfId, impactId )
	--离人偶瞬移
	if impactId == 13223 then
		x808280_MoveToKuiLei(sceneId,selfId)
		return
	end
end
--**********************************
--移动离人偶位置
--**********************************
function x808280_MoveKuiLei(sceneId,selfId,nPosX,nPosY)
	--这里写错了，是移动角色位置,就在这里边改吧
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	local nKPosX,nKPosY = LuaFnGetUnitPosition(sceneId, selfId);
	local nDistance = floor(sqrt((nKPosX-nPosX)*(nKPosX-nPosX)+(nKPosY-nPosY)*(nKPosY-nPosY)))
	if nDistance > 12 then
		x808280_Tips( sceneId, selfId, "#{MHCJ_181128_71}" )
		return
	end
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nObjID ~= 0 and LuaFnIsObjValid(sceneId, nObjID) == 1 then
		local MosDataID = GetMonsterDataID( sceneId, nObjID )
		if x808280_IsLiRenOu(MosDataID) ~= 1 then
			return
		end
		--离人偶出战
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13586,0)
		--共情消耗+气恢复
		--48,82,116,150,184,218,252,286,320,354,388,422,456,490,524,558,
		local nRage = GetRage(sceneId,selfId);
		SetRage(sceneId,selfId,nRage - 50)
		--冷却时间3S
		LuaFnSetSkillCoolDownByCoolDwonId(sceneId,selfId,59,3000)
		
		local nIndex = x808280_XinFaAddition( sceneId, selfId,99 )
		if nIndex < 1 then
			nIndex = 1
		elseif nIndex > 16 then
			nIndex = 16
		end
		local nMpSub = {48,82,116,150,184,218,252,286,320,354,388,422,456,490,524,558}
		SetMp(sceneId,selfId,GetMp(sceneId,selfId) + nMpSub[nIndex]);
	else
		local nIndex = x808280_XinFaAddition( sceneId, selfId,99 )
		if nIndex < 1 then
			nIndex = 1
		elseif nIndex > 16 then
			nIndex = 16
		end
		
		local nCoolDownTime = {17000,17000,16000,16000,15000,15000,14000,14000,13000,13000,12000,12000,12000,12000,12000,12000}
		--冷却时间
		LuaFnSetSkillCoolDownByCoolDwonId(sceneId,selfId,59,nCoolDownTime[nIndex])
		--离人偶未出战
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13584,0)
	end
	--累加效果 + 1
	CallScriptFunction(808281,"AddTHDDamageImpact",sceneId,selfId)
	SetPos(sceneId,selfId,nPosX,nPosY)
end
--**********************************
--瞬移至离人偶位置
--**********************************
function x808280_MoveToKuiLei(sceneId,selfId)
	--共情消耗
	local nRage = GetRage(sceneId,selfId);
	SetRage(sceneId,selfId,nRage - 100)
	
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);

	local nPosX,nPosY = LuaFnGetUnitPosition(sceneId, selfId);
	local nKPosX,nKPosY = LuaFnGetUnitPosition(sceneId, nObjID);
	local nDistance = floor(sqrt((nKPosX-nPosX)*(nKPosX-nPosX)+(nKPosY-nPosY)*(nKPosY-nPosY)))
	if nDistance > 12 then
		x808280_Tips( sceneId, selfId, "#{MHCJ_181128_71}" )
		return
	end
	SetPos(sceneId,selfId,nKPosX,nKPosY)
	--13691
--	LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13691,0)
	--谋动干戈
	local nBuffIndex = x808280_XinFaAddition( sceneId, selfId,99 )
	local nMoDongGanGeBuff = {13590,13591,13592,13593,13594,13595,13596,13597,13598,13599,13600,13601,13602,13603,13604,13605}
	if nBuffIndex < 1 then
		nBuffIndex = 1
	elseif nBuffIndex > 16 then
		nBuffIndex = 16
	end
	--底层修正 LuaFnSendImpactAroundPosition函数使用时，必须进行阵营枚举！切记 2019-12-7 12:39:51 逍遥子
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
	LuaFnSendImpactAroundPosition(sceneId, selfId, nKPosX, nKPosY, 5, -1, 1, 6,nMoDongGanGeBuff[nBuffIndex], 6)
end
--**********************************
--离人偶位置交换
--**********************************
function x808280_ExchangeKuiLei(sceneId,selfId)
	--共情消耗
	local nSubGQ = {155,150,145,140,135,130,125,120,115,110,105,100}
	local nSubIndex = x808280_XinFaAddition( sceneId, selfId,98 );
	if nSubIndex > 12 then
		nSubIndex = 12;
	end
	if nSubIndex < 1 then
		nSubIndex = 1;
	end
	local nRage = GetRage(sceneId,selfId);
	SetRage(sceneId,selfId,nRage - nSubGQ[nSubIndex])
	
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	local nPosX,nPosY = LuaFnGetUnitPosition(sceneId, selfId);
	local nKPosX,nKPosY = LuaFnGetUnitPosition(sceneId, nObjID);
	local nDistance = floor(sqrt((nKPosX-nPosX)*(nKPosX-nPosX)+(nKPosY-nPosY)*(nKPosY-nPosY)))
	if nDistance > 12 then
		x808280_Tips( sceneId, selfId, "#{MHCJ_181128_71}" )
		return
	end
	SetPos(sceneId,selfId,nKPosX,nKPosY)
	SetPos(sceneId,nObjID,nPosX,nPosY)
	
end
--**********************************
--离人偶收回
--**********************************
function x808280_GetBackKuiLei(sceneId,selfId)
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nObjID == 0 then
		return
	end
	if LuaFnIsObjValid(sceneId, nObjID) ~= 1 then
		return
	end
--	x808280_Tips( sceneId, selfId, "success" )
	
	local MosDataID = GetMonsterDataID( sceneId, nObjID )
	if x808280_IsLiRenOu(MosDataID) ~= 1 then
		return
	end
	local nKPosX,nKPosY = LuaFnGetUnitPosition(sceneId, nObjID);
	local nPlayerPosX,nPlayerPosZ = LuaFnGetUnitPosition(sceneId, selfId);
	local nDistance = floor(sqrt((nKPosX-nPlayerPosX)*(nKPosX-nPlayerPosX)+(nKPosY-nPlayerPosZ)*(nKPosY-nPlayerPosZ)))
	if nDistance > 12 then
		x808280_Tips( sceneId, selfId, "#{MHCJ_181128_71}" )
--		return
	end
	SetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID,0);
	
	x808280_CallBackKuilei(sceneId,selfId,nObjID)
	CreateSpecialObjByDataIndex(sceneId, selfId,1008, nKPosX, nKPosY, 0)
end
--**********************************
--离人偶召唤
--**********************************
function x808280_CallKuiLei(sceneId,selfId,nPosX,nPosY)
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	--距离判断
	local nPlayerPosX,nPlayerPosZ = LuaFnGetUnitPosition(sceneId, selfId);
	local nDistance = floor(sqrt((nPosX-nPlayerPosX)*(nPosX-nPlayerPosX)+(nPosY-nPlayerPosZ)*(nPosY-nPlayerPosZ)))
	if nDistance > 10 then
		x808280_Tips( sceneId, selfId, "#{MHCJ_181128_71}" )
		return
	end
	--判断当前是否存在离人偶
	local nKuiLieObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nKuiLieObjID ~= 0 then
		if LuaFnIsObjValid(sceneId, nKuiLieObjID) == 1 then
			local MosDataID = GetMonsterDataID( sceneId, nKuiLieObjID )
			if x808280_IsLiRenOu(MosDataID) == 1 then
				--操作离人偶瞬移
				SetPos(sceneId,nKuiLieObjID,nPosX,nPosY)
				return
			end
		end
	end
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100);
	local nWeaponVisual = 0
	if nEquipIndex ~= 0 then
		nWeaponVisual = LuaFnGetEquipVisual(sceneId,selfId,100);
	end
	local nKuiLieVisual = LuaFnGetTHDKuiLeiIDByWeapon(sceneId,nWeaponVisual);
	if nKuiLieVisual == 0 then
		nKuiLieVisual = 55002;
	end
	--特效给予
	CreateSpecialObjByDataIndex(sceneId, selfId,1006, nPosX, nPosY, 0)
	local MonsterID = LuaFnCreateMonster(sceneId,nKuiLieVisual, nPosX, nPosY, 6, -1,x808280_g_scriptId);
	if MonsterID < 0 then
		return
	end
	--基础保底
	SetCharacterDieTime(sceneId, MonsterID,200000)
	SetCharacterTimer( sceneId, MonsterID,1000)--循环时钟
	SetCharacterName(sceneId, MonsterID, "#{XYZ}"..GetName(sceneId,selfId).."ly nh鈔 ng鐄 c黙")
	SetCurCamp(sceneId, MonsterID, MonsterID, GetCurCamp(sceneId, selfId, selfId))
	LuaFnSetMonsterExp(sceneId, MonsterID, 0);
	LuaFnDisableMonsterDropBox(sceneId, MonsterID);
	--自身OBJID保存
	LuaFnSetNpcIntParameter( sceneId,MonsterID,0,selfId);
	--
	SetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID,MonsterID);
	--累加标记
	LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,x808280_g_SaveDamageImpact,0)
	--累加效果 + 1
	CallScriptFunction(808281,"AddTHDDamageImpact",sceneId,selfId)
	--暗伤标记 + 伤害
	--底层修正 LuaFnSendImpactAroundPosition函数使用时，必须进行阵营枚举！切记 2019-12-7 12:39:51 逍遥子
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
	LuaFnSendImpactAroundPosition(sceneId, selfId, nPosX, nPosY, 5.0, -1, 1, 5,13582, 0)
	LuaFnSendImpactAroundPosition(sceneId, selfId, nPosX, nPosY, 5.0, -1, 1, 5,13583, 0)
	--主角色武器外观动态变化
	if nEquipIndex > 0 then
		local nChangeVisual = LuaFnGetTHDWeaponVisual(sceneId,nWeaponVisual)
		if nChangeVisual ~= 0 then
			LuaFnSetEquipVisual(sceneId,selfId,100,nChangeVisual)
			LuaFnUpdateHumanEquipDataToTarget(sceneId,selfId,selfId)
		end
	end
	--共情修正 2019-12-6 14:52:55 逍遥子
	local nRage = GetRage(sceneId,selfId);
	SetRage(sceneId,selfId,nRage - 50)
	
	LuaFnRefreshEngine(sceneId,selfId)
end
--**********************************
--OBJ时钟信息
--**********************************
function x808280_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--获取使用者objid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		SetCharacterDieTime(sceneId, objId,1) --手动回收
		return
	end
	local nRage = GetRage(sceneId,selfId);
	--收回离人偶
	if nRage == 0 then
		x808280_CallBackKuilei(sceneId,selfId,objId)
		return
	end
	SetRage(sceneId,selfId,nRage - 5)
	LuaFnCancelSpecificImpact(sceneId,selfId,13623);
end
--**********************************
--离人偶回收
--**********************************
function x808280_CallBackKuilei(sceneId,selfId,objId)
	LuaFnCancelSpecificImpact(sceneId,selfId,x808280_g_SaveDamageImpact)
	--位移一次
	local nKuiLieObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nKuiLieObjID ~= 0 then
		--动作摆正
		local posX,posZ = GetWorldPos(sceneId, selfId)
		LuaFnUnitUseSkill( sceneId, nKuiLieObjID, 1852, selfId, posX, posZ, 0, 1 );
		SetPos(sceneId,nKuiLieObjID,posX,posZ);
	end
	SetCharacterDieTime(sceneId, objId,200)
	SetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID,0);
	for i = 13225,13227 do
		LuaFnCancelSpecificImpact(sceneId,selfId,i)
	end
	--主角色武器外观动态变化
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100);
	if nEquipIndex > 0 then
		local nVisual = LuaFnGetEquipVisualAndImpactInTable(sceneId,nEquipIndex)
		LuaFnSetEquipVisual(sceneId,selfId,100,nVisual)
		LuaFnUpdateHumanEquipDataToTarget(sceneId,selfId,selfId)
	end
	LuaFnRefreshEngine(sceneId,selfId)
end
--**********************************
--桃花岛玩家上线
--**********************************
function x808280_OnPlayerLogin(sceneId,selfId)
	LuaFnCancelSpecificImpact(sceneId,selfId,x808280_g_SaveDamageImpact)
	SetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID,0);
	for i = 13225,13227 do
		LuaFnCancelSpecificImpact(sceneId,selfId,i)
	end
	LuaFnRefreshEngine(sceneId,selfId)
end
--**********************************
--判断是否离人偶
--**********************************
function x808280_IsLiRenOu(nMonsterID)
	if nMonsterID >= 55002 and nMonsterID <= 55027 then
		return 1
	else
		return 0
	end
end
--**********************************
-- 心法加成-ID99
--**********************************
function x808280_XinFaAddition( sceneId, selfId,nXinfaID )
	local nXinfaLevel = LuaFnGetXinFaLevel(sceneId, selfId, nXinfaID)
	local nAdditon = 1
	if nXinfaLevel>=150 then
		nAdditon = 15
	elseif nXinfaLevel>=140 and nXinfaLevel<150 then
		nAdditon = 14
	elseif nXinfaLevel>=130 and nXinfaLevel<140 then
		nAdditon = 13
	elseif nXinfaLevel>=120 and nXinfaLevel<130 then
		nAdditon = 12
	elseif nXinfaLevel>=110 and nXinfaLevel<120 then
		nAdditon = 11
	elseif nXinfaLevel>=100 and nXinfaLevel<110 then
		nAdditon = 10
	elseif nXinfaLevel>=90 and nXinfaLevel<100 then
		nAdditon = 9
	elseif nXinfaLevel>=80 and nXinfaLevel<90 then
		nAdditon = 8
	elseif nXinfaLevel>=70 and nXinfaLevel<80 then
		nAdditon = 7
	elseif nXinfaLevel>=60 and nXinfaLevel<70 then
		nAdditon = 6
	elseif nXinfaLevel>=50 and nXinfaLevel<60 then
		nAdditon = 5
	elseif nXinfaLevel>=40 and nXinfaLevel<50 then
		nAdditon = 4
	elseif nXinfaLevel>=30 and nXinfaLevel<40 then
		nAdditon = 4
	elseif nXinfaLevel>=20 and nXinfaLevel<30 then
		nAdditon = 3
	elseif nXinfaLevel>=10 and nXinfaLevel<20 then
		nAdditon = 2
	elseif nXinfaLevel<10 then
		nAdditon = 1
	end
	return nAdditon
end
--**********************************
--玩家屏幕中间提示
--**********************************
function x808280_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

