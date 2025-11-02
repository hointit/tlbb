--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能浴血残伤
--***********************************************
x100008_g_scriptId = 100008

x100008_g_Impact = {20109,20110,20111,20112,20113,20114,20115,20116}

x100008_g_ImpactEx = {65,60,55,50,45,40,35,30}


--**********************************
--BUFF响应
--**********************************
function x100008_OnImpactFadeOut( sceneId, selfId, impactId )
	 local nNowTime = LuaFnGetCurrentTime()
	 local Tartid = GetMissionData(sceneId,selfId,MD_TARTGET_GUID)
	 local isTable = 0	 
	 for i = 1,8 do
        local HaveImpact = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x100008_g_Impact[i])
		if HaveImpact == 1 then
		    isTable = i
		    break
		end
	 end
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= x100008_g_ImpactEx[isTable]  then
		return
	 end	 
	 LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,20118,0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100008_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

