--ÎäÒâ¡¤Ë«Éú
--2019-11-2 11:39:29 åÐÒ£×Ó
--¼Ó³ÉÔÚµ×²ãÏÞÖÆ£¬Ê¶±ðBUFF 25484-25493
x808245_g_scriptId = 808245
--**********************************
--¼¼ÄÜÊÍ·ÅÐ§¹û
--**********************************
function x808245_StartWuYiShuangSheng(sceneId,selfId,targetId)
	if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
        return
    end
	if LuaFnIsObjValid(sceneId, targetId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,targetId) ~= 1 then
		return 2
	end
	local objType = GetCharacterType( sceneId, targetId )
	if objType == 1 then
		if GetMissionData(sceneId,selfId,WUYI_SKILL_ITEM) > LuaFnGetCurrentTime() then
			return
		end
		local nSelfScore = GetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE_HISTORY)
		local nTarScore = GetMissionData(sceneId,targetId,XYJ_EQUIP_GRADE_HISTORY)
		if floor(nTarScore * 0.8) < nSelfScore then
			x808245_NotifyTip( sceneId, selfId, "Ð¯i phß½ng l¸ch sØ ðánh giá quá cao, vô hi®u kÛ nång" )
			return
		end
		--BUFF¸³Óè
		local nWuYiLevel = floor(mod(GetMissionData(sceneId,selfId,WUYI_SKILL_DE),10^6)/10^4)
		if nWuYiLevel == 0 then
			nWuYiLevel = 1;
		end
		local nImpact = 25483 + nWuYiLevel
		--ÃüÖÐ¼ÇÂ¼
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,nImpact,0)
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nImpact, 0 )
		--Ê±¼ä¼ÇÂ¼
		SetMissionData(sceneId,selfId,WUYI_SKILL_ITEM,LuaFnGetCurrentTime()+300)
	else
		x808245_NotifyTip( sceneId, selfId, "Ð¯i phß½ng không phäi ngß¶i, vô hi®u kÛ nång" )
	end
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x808245_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
