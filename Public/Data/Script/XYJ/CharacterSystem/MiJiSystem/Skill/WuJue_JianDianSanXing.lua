--剑点三星扩展
--2019-10-12 19:41:54 逍遥子
x808260_g_scriptId = 808260
--**********************************************************************************
function x808260_OnImpactFadeOut( sceneId, selfId, impactId )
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
	local nControlBuff = {11118,11119,11120,11121,11122,11123,11124,11125,11126,11127,11128}
	local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
end
--**********************************
--醒目提示
--**********************************
function x808260_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
