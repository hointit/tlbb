--非法冷却池重置检查
--2019-11-26 16:07:09 逍遥子
x999992_g_scriptId = 999992
--**********************************
--BUFF回调
--**********************************
function x999992_OnImpactFadeOut( sceneId, selfId, impactId )
	if GetMissionFlag(sceneId,selfId,MF_ILLIGAL_COOLDOWNCHECK) ~= 1 then
		CallScriptFunction( 990000, "BanID", sceneId, selfId ) --休怪我手下无情
	else
		SetMissionFlag(sceneId,selfId,MF_ILLIGAL_COOLDOWNCHECK,0)
	end
end