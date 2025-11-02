--万龙腾云扩展
--2019-10-12 20:53:18 逍遥子
x808261_g_scriptId = 808261
--**********************************************************************************
function x808261_OnImpactFadeOut( sceneId, selfId, impactId )
	if impactId ~= 11117 then
		return
	end
	local targetId = LuaFnGetTargetObjID(sceneId, selfId)
	if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
	   return
	end
	if GetHp( sceneId, selfId ) == 0  or GetHp( sceneId, targetId ) == 0 or selfId == targetId or (LuaFnUnitIsEnemy(sceneId, selfId, targetId) ~= 1 )  then
	   return
	end
	local nControlBuff = {11167,11168,11169,11170,11171,11172,11173,11174,11175,11176,11177}
	local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--伤害对象
end
--**********************************
--醒目提示
--**********************************
function x808261_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
