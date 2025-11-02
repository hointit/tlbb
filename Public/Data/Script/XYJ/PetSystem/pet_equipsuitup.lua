--珍兽装备进阶
--build 2019-8-2 17:17:47 逍遥子
x800109_g_ScriptId = 800109
x800109_g_Item_ShenShouLing = 20301009
--**********************************
--珍兽装备拆解
--**********************************
function x800109_OnPetEquipSuitDepart(sceneId,selfId,nPos,nTarget)
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x800109_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	if nPos == nil or nTarget == nil then
		return
	end
	local nMaterialItem = LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)
	local _,_,_,_,_,_,_,nMaterialNum,nPercent = Lua_EnumPetEquip(nMaterialItem)
	if (0 == nMaterialNum) then
		x800109_NotifyTip(sceneId,selfId,"#{ZSZBSJ_090706_08}")
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x800109_NotifyTip( sceneId, selfId, "#{ZSZBSJ_090706_02}" )
		return
	end
	-- 检查背包空间
	BeginAddItem(sceneId)
	AddItem(sceneId, x800109_g_Item_ShenShouLing,nMaterialNum)
	local bBagOk = EndAddItem(sceneId, selfId)
	if bBagOk < 1 then
		x800109_NotifyTip( sceneId, selfId, "#{ZSZBSJ_090706_09}" )
		return
	end
	--进行几率核对
	local isSuccess = 1
	if nPercent ~= 100 then
		local nRand = random(1,100)
		if nRand >= nPercent then
			isSuccess = 0
		end
	end
	if isSuccess == 0 then
		--失败了，哦豁
		LuaFnEraseItem(sceneId,selfId,nPos)
		x800109_NotifyTip( sceneId, selfId, "#{ZSZBSJ_090706_12}" )
		return
	else
		AddItemListToHuman(sceneId,selfId)
		LuaFnEraseItem(sceneId,selfId,nPos)
		x800109_NotifyTip( sceneId, selfId, "#{ZSZBSJ_090706_10}"..nMaterialNum.."#{ZSZBSJ_090706_11}" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		return
	end
end
--**********************************
--珍兽装备进阶
--**********************************
function x800109_OnPetEquipSuitUp(sceneId,selfId,nPos,nTarget,nNum)
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x800109_NotifyTip( sceneId, selfId, "#{OR_PILFER_LOCK_FLAG}" )	
		return
	end
	if nPos == nil or nTarget == nil or nNum == nil then
		return
	end
	local nMaterialItem = LuaFnGetItemTableIndexByIndex( sceneId, selfId,nPos)
	local nProductID,nPercent,nNeedMoney,nMateria_1,nMateria_1_Num,nMateria_2,nMateria_2_Num,nQual = Lua_GetPetEquipUpProductInfo(nMaterialItem)
	if (-1 == nProductID) then
		x800109_NotifyTip(sceneId,selfId,"#{ZSZBSJ_090706_03}")
		return
	end
	if LuaFnIsItemLocked(sceneId, selfId, nPos) ~= 0 then
		x800109_NotifyTip( sceneId, selfId, "#{ZSZBSJ_090706_02}" )
		return
	end
	local nMoneySelf = GetMoneyJZ(sceneId,selfId) + GetMoney(sceneId,selfId)
	if nMoneySelf < nNeedMoney then
        x800109_NotifyTip( sceneId, selfId,  "#{ZSZB_090421_24}" )
        return
	end
	if (-1 ~= nMateria_1) then
		if LuaFnGetAvailableItemCount(sceneId, selfId,nMateria_1) < nMateria_1_Num then
			x800109_NotifyTip( sceneId, selfId,  "#{ZSZBSJ_090706_04}" )
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,nMateria_1,nMateria_1_Num)
	end
	if (-1 ~= nMateria_2) then
		if LuaFnGetAvailableItemCount(sceneId, selfId,nMateria_2) < nMateria_2_Num then
			x800109_NotifyTip( sceneId, selfId,  "#{ZSZBSJ_090706_04}" )
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,nMateria_2,nMateria_2_Num)
	end
	LuaFnCostMoneyWithPriority( sceneId, selfId, nNeedMoney)
	LuaFnEraseItem(sceneId,selfId,nPos)
	local nNewPos = TryRecieveItem(sceneId,selfId,nProductID,1)
	LuaFnItemBind(sceneId,selfId,nNewPos)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x800109_NotifyTip( sceneId, selfId,  "#{ZSZBSJ_090706_05}" )
	--四星以上发广播
	if nQual >= 4 then
		local nMessage = "#{_INFOUSR"..GetName(sceneId,selfId).."}"
		nMessage = nMessage.."#{ZSZB_14}#G"..GetItemName(sceneId,nMateria_1).."#{ZSZB_15}"..nQual.."#{ZSZB_16}"..GetItemName(sceneId,nProductID).."#{ZSZB_17}"
		AddGlobalCountNews( sceneId,nMessage)
	end
end
--**********************************
--醒目提示
--**********************************
function x800109_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end