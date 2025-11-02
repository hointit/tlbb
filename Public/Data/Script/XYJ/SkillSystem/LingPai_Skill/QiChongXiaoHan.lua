--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能气冲霄汉
--***********************************************
x100005_g_scriptId = 100005

x100005_g_Impact = {20017,20018,20019,20020,20021,20022,20023,20024}
x100005_g_ImpactEx = {20025,20026,20027,20028,20029,20030,20031,20032}


--**********************************
--BUFF响应
--**********************************
function x100005_OnImpactFadeOut( sceneId, selfId, impactId )
	 local nNowTime = LuaFnGetCurrentTime()
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 30  then
		return
	 end
	 local isTable = 0	 
	 for i = 1,8 do
        local HaveImpact = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x100005_g_Impact[i])
		if HaveImpact == 1 then
		    isTable = i
		    break
		end
	 end
	 LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,x100005_g_ImpactEx[isTable],0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100005_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

