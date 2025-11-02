--装备特殊动作管理
--2019-10-5 22:28:25 逍遥子
---===================================================
x999996_g_scriptId = 999996
--**********************************
--装备特殊动作刷新
--**********************************
function x999996_AskNewEquipAction( sceneId, selfId)
	local WeaponID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100);
	if WeaponID ~= 0 then
		local nVisualID = LuaFnGetEquipVisual(sceneId,selfId,100);
		LuaFnRefreshActionWeapon(sceneId,selfId,nVisualID);
	end
end