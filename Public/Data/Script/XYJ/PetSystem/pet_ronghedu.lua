--珍兽融合度提升
--2019-9-11 18:37:39 逍遥子
x800125_g_ScriptId = 800125
--**********************************
--珍兽融合丹购买
--**********************************
function x800125_Pet2RHD_Yuanbao_Pay(sceneId,selfId,nMaterialID,nCheck)
--	x800125_Tips( sceneId, selfId, "x800125_Pet2RHD_Yuanbao_Pay nMaterialID "..nMaterialID)
	if nMaterialID == nil or nCheck == nil then
		return
	end
	if nCheck ~= 0 and nCheck ~= 1 then
		return
	end
	if 30503182 ~= nMaterialID and 30503189 ~= nMaterialID then
		return
	end
	LuaFnBuyNotEnoughMaterial(sceneId,selfId,nMaterialID,1,nCheck)
	return
end
--**********************************
--珍兽融合度快捷提升
--**********************************
function x800125_QuickPetRHD(sceneId,selfId,nHid,nLid)
	if nHid == nil or nLid == nil then
		return
	end
	if GetLevel(sceneId,selfId) < 15 then
		x800125_Tips(sceneId,selfId,"#{ZSKJT_130717_01}");
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x800125_Tips( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	CallScriptFunction(900009,"PetAddRHD_Quick",sceneId,selfId,nHid,nLid)
end
--**********************************
--珍兽融合度提升
--**********************************
function x800125_PetRHD(sceneId,selfId,nHid,nLid)
	if nHid == nil or nLid == nil then
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x800125_Tips( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	--检查材料
	if LuaFnMtl_GetCostNum(sceneId,selfId,30503182,30503189) < 0 then
		x800125_Tips( sceneId, selfId, "#{ZSHT_100809_12}")
		return
	end
	CallScriptFunction(900009,"PetAddRHD",sceneId,selfId,nHid,nLid)
end
--**********************************
--提示信息
--**********************************
function x800125_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
