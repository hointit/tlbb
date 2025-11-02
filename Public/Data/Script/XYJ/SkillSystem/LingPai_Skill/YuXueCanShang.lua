--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能浴血残伤
--***********************************************
x100007_g_scriptId = 100007

x100007_g_Impact = {20091,20092,20093,20094,20095,20096,20097,20098}

x100007_g_ImpactEx = {20100,20101,20102,20103,20104,20105,20106,20107}


--**********************************
--BUFF响应
--**********************************
function x100007_OnImpactFadeOut( sceneId, selfId, impactId )
	 local nNowTime = LuaFnGetCurrentTime()
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 30  then
		return
	 end
	 local Tartid = GetMissionData(sceneId,selfId,MD_TARTGET_GUID)
	 if Tartid == selfId then\
	    return
	 end
	 local isTable = 0	 
	 for i = 1,8 do
        local HaveImpact = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x100007_g_Impact[i])
		if HaveImpact == 1 then
		    isTable = i
		    break
		end
	 end
	 LuaFnSendSpecificImpactToUnit(sceneId, Tartid, Tartid, Tartid,x100007_g_ImpactEx[isTable],0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100007_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

