--落马箭技能
-- by 心语难诉
-- 2020-6-30 02:39:08

--**********************************
--技能触发
--**********************************
function x666891_LuoMaJianSkill( sceneId, selfId, nSkillID )
	--获取对象信息
	local targetId = LuaFnGetTargetObjID(sceneId, selfId)
    if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
        return
    end
	--对象条件过滤
	if GetHp( sceneId, selfId ) == 0  or GetHp( sceneId, targetId ) == 0 or selfId == targetId or (LuaFnUnitIsFriend(sceneId, selfId, targetId) == 1 ) then
		return
	end
	for i =5000 ,5190 do 
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, targetId, i) == 1 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, targetId, targetId, 5001, 0)
		end
	end
end

--**********************************
--屏幕中间提示
--**********************************
function x666891_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

