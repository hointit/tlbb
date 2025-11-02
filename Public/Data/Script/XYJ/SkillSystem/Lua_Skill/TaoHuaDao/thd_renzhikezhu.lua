--桃花岛-人之可诛消耗
--2019-12-6 16:07:40 逍遥子
x808287_g_scriptId = 808287
--**********************************
--BUFF回调
--此处仅负责消耗
--**********************************
function x808287_OnImpactFadeOut( sceneId, selfId, impactId )
	--离人偶出战状态
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nObjID == 0 then
		--离人偶未出战
		local nMPSubTab = {30,52,75,97,119,142,164,186,208,231,253,275}
		impactId = impactId - 13657 + 1;
		if impactId > 12 then
			impactId = 12
		end
		if impactId < 1 then
			impactId = 1
		end
		local nMp = GetMp(sceneId,selfId)
		SetMp(sceneId,selfId,nMp - nMPSubTab[impactId])
	else
		--离人偶出战
		local nRage = GetRage(sceneId,selfId);
		SetRage(sceneId,selfId,nRage - 80)
	end
end