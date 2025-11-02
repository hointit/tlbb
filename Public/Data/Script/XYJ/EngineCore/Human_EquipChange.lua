--角色装备变动反馈
--底层调用，请勿改动
--逍遥子 2019-8-27 19:16:38
--**********************************
--装备穿戴完毕
--**********************************
function x999990_XYJ_UesEquipFinish(sceneId,selfId,nEquipPoint)
	--x999990_NotifyTip(sceneId,selfId,"nEquipPoint "..nEquipPoint)
	if nEquipPoint ~= 2 and nEquipPoint ~= 8 then
		LuaFnRefreshHumanData(sceneId,selfId)
	end
	--天锐地磐效果刷新 2019-11-19 15:28:47 逍遥子
	LuaFnRefreshEquipEnchance(sceneId,selfId);
	if nEquipPoint == 0 then
		--刷新特殊动作
		CallScriptFunction(999996,"AskNewEquipAction",sceneId,selfId)
	end
	--武魂技能生效
	if nEquipPoint == 10 then
		CallScriptFunction(900004,"UseNowKfsSkill",sceneId,selfId,nBagPos);
	end
end
--**********************************
--装备穿戴
--**********************************
function x999990_XYJ_UesEquip(sceneId,selfId,nBagPos,nEquipPoint)
	--百兵精通检查
	local nLevel = GetLevel(sceneId,selfId);
	local nEquipLevel = GetBagItemLevel(sceneId,selfId,nBagPos)
	local nNeedLevel = nEquipLevel
	if nEquipLevel ~= nil and nEquipLevel >= 11 then --10级以下你是在开玩笑 = = 
		if GetMissionData(sceneId,selfId,SYS_BAIBINGJINGTONG) ~= 0 then --百兵精通开启
			nNeedLevel = nNeedLevel - 10
		end
		if nLevel < nNeedLevel then
			x999990_NotifyTip(sceneId,selfId,"#{GMActionSystem_Item_Info_Level_Not_Enough}");
			return 0;
		end
	end
	--坐骑背包特殊处理
	if nEquipPoint ~= nil and nEquipPoint == 8 then
		--门派坐骑限制 2019-12-6 17:41:35 逍遥子
		local nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nBagPos )
		if nItemId >= 10141873 and nItemId <= 10141875 then
			if GetMenPai(sceneId,selfId) ~= MP_TAOHUADAO then
				x999990_NotifyTip(sceneId,selfId,"#{GMActionSystem_Item_Info_Menpai_Limit}");
				return 0;
			end
		end
		if nItemId >= 10141869 and nItemId <= 10141871 then
			if GetMenPai(sceneId,selfId) ~= MP_GUIGU then
				x999990_NotifyTip(sceneId,selfId,"#{GMActionSystem_Item_Info_Menpai_Limit}");
				return 0;
			end
		end
		
		local nCheck = CallScriptFunction(900023,"CheckMountBagSpace",sceneId,selfId,nBagPos);
		if nCheck == 0 then
			return 0;
		end
		nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 108 )
		if nItemId ~= 0 then
			LuaFnEraseItem(sceneId,selfId,108)
		end
	end
	--子女装备检测
	local nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nBagPos )
	if nItemId >= 10230011 and nItemId <= 10233064 then
	     CallScriptFunction(229027,"InfantEuqip",sceneId,selfId,nBagPos);
	     return 0
	end	
	--子女时装检测
	local nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nBagPos )
	if nItemId >= 10123016 and nItemId <= 10123033 then
	     CallScriptFunction(229027,"InfantDressEuqip",sceneId,selfId,nBagPos);
	     return 0
	end
	--装饰性武器处理
	if nEquipPoint == 19 then
		CallScriptFunction(900024,"UseDecoWeapon",sceneId,selfId,nBagPos);
		return 0;
	end
	--华裳衣处理
	if nEquipPoint == 20 then
		CallScriptFunction(900036,"UseDecoCloth",sceneId,selfId,nBagPos);
		return 0;
	end
	--武魂技能清洗
	if nEquipPoint == 10 then
		CallScriptFunction(900004,"UnNowKfsSkill",sceneId,selfId,nBagPos);
	end
	--2号时装耐久特殊处理
	if nEquipPoint == 2 then
		SetBagItemDur(sceneId,selfId,nBagPos,200)
	end
	--豪侠印穿戴 2019-11-8 16:18:55 逍遥子
	if nEquipPoint == 21 then
		CallScriptFunction(880006,"UseHXY",sceneId,selfId,nBagPos);
		return 0;
	end
	--幻饰武器再修正 2019-11-26 13:23:09 逍遥子
	if nEquipPoint == 0 then
		if GetMissionFlag(sceneId,selfId,MF_DECOWEAPON_DISPLAY) == 1 then
			CallScriptFunction(900024,"UpdateWeaponVisual",sceneId,selfId,0,0);
		end
	end
	return 1;
end
--**********************************
--装备卸下
--**********************************
function x999990_XYJ_UnEquip(sceneId,selfId,nBagPos,nEquipPoint)
	--武魂技能清洗
	if nEquipPoint == 10 then
		CallScriptFunction(900004,"UnNowKfsSkill",sceneId,selfId,nBagPos);
	end
	return 1;
end
--**********************************
--装备卸下完毕
--**********************************
function x999990_XYJ_UnEquipFinish(sceneId,selfId,nEquipPoint)
	if nEquipPoint ~= 8 and nEquipPoint ~= 2 then
		LuaFnRefreshHumanData(sceneId,selfId)
	end
	--天锐地磐效果刷新 2019-11-19 15:28:47 逍遥子
	LuaFnRefreshEquipEnchance(sceneId,selfId);
	return 1;
end
--**********************************
--醒目提示
--**********************************
function x999990_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end