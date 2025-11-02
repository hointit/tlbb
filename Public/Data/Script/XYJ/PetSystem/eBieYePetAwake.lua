--珍兽觉醒
--build 2019-8-7 20:03:11 逍遥子原创
x892305_g_ScriptId = 892305
x892305_g_tabAwakeInfo = -- 觉醒经验
{
	[1] = {nExp = 33980, nCostFood = 80, nCostMoney = 13800},
	[2] = {nExp = 37840, nCostFood = 160, nCostMoney = 15400},
	[3] = {nExp = 41700, nCostFood = 240, nCostMoney = 16900},
	[4] = {nExp = 45560, nCostFood = 320, nCostMoney = 18500},
	[5] = {nExp = 49420, nCostFood = 400, nCostMoney = 20000},
}
--**********************************
--珍兽觉醒
--**********************************
function x892305_OnPetAwake(sceneId,selfId,nLevel,nLid_1,nLid_2,nLid_3,nLid_4,nLid_5)
	-- 等级限制
	if GetLevel(sceneId,selfId) < 75 then
		x892305_NotifyTip( sceneId, selfId,"#{JYSL_160518_284}");
		return 
	end
	--看看是不是今天整过了
	local nIsJueXing = GetMissionFlag(sceneId,selfId,MF_JUEXINGPET_DAY)
	if nIsJueXing == 1 then
		x892305_NotifyTip( sceneId, selfId,"#{JYSL_160518_136}");
		return
	end
	local nPetTempLidGroup = {nLid_1,nLid_2,nLid_3,nLid_4,nLid_5}
	local nPetLidGroup = {}
	for i = 1,5 do
		if nPetTempLidGroup[i] ~= nil and nPetTempLidGroup[i] ~= 0 then
			tinsert(nPetLidGroup,nPetTempLidGroup[i]);
		end
	end
	--先检查珍兽的合法性
	local petGUID_H, petGUID_L = 0,0--LuaFnGetPetGUID(sceneId,selfId,0)
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for j = 1,getn(nPetLidGroup) do
		for i = 0,nPetNum -1 do
			petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
			if nPetLidGroup[j] == petGUID_L then
				nIsExist = nIsExist + 1;
				if LuaFnGetPet_TakeLevel(sceneId,selfId,i) < 55 then
					x892305_NotifyTip( sceneId, selfId,"#{JYSL_160518_133}")
					return
				end
				nPetLidGroup[j] = i
				break;
			end
		end
	end
	if nIsExist == 0 then
		x892305_NotifyTip( sceneId, selfId,"#{JYSL_160518_146}");
		return
	end
	if nIsExist ~= getn(nPetLidGroup) then
		x892305_NotifyTip( sceneId, selfId,"#{JYSL_160518_145}");
		return
	end
	nLid_1 = -1
	nLid_2 = -1
	nLid_3 = -1
	nLid_4 = -1
	nLid_5 = -1
	if nPetLidGroup[1] ~= nil then
		nLid_1 = nPetLidGroup[1]
	end
	if nPetLidGroup[2] ~= nil then
		nLid_2 = nPetLidGroup[2]
	end
	if nPetLidGroup[3] ~= nil then
		nLid_3 = nPetLidGroup[3]
	end
	if nPetLidGroup[4] ~= nil then
		nLid_4 = nPetLidGroup[4]
	end
	if nPetLidGroup[5] ~= nil then
		nLid_5 = nPetLidGroup[5]
	end
	--计算金钱以及获得经验
	local nPerExp = 0
	local nPerCostMoney = 0
	if nil == nLevel then
		return
	end
	if nLevel < 1 or nLevel > 5 then
		return
	end
	nPerExp = x892305_g_tabAwakeInfo[nLevel].nExp
	nPerCostMoney = x892305_g_tabAwakeInfo[nLevel].nCostMoney
	local nCostMoney = nPerCostMoney * nIsExist
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < nCostMoney then
        x892305_NotifyTip( sceneId, selfId,  "#{WH_090729_18}" )
        return
	end
	--通知升级
	CallScriptFunction(900009,"OnPetAwake",sceneId,selfId,nLid_1,nLid_2,nLid_3,nLid_4,nLid_5,nCostMoney,nPerExp)
end
--**********************************
--醒目提示
--**********************************
function x892305_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end