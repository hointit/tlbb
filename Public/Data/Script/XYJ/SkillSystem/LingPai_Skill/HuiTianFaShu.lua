--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能修罗临世
--***********************************************
x100014_g_scriptId = 100014

x100014_g_Impact = {20169,20170,20171,20172,20173,20174,20175,20176}

x100014_g_ImpactEx = {65,60,55,50,45,40,35,30}


--**********************************
--BUFF响应
--**********************************
function x100014_OnImpactFadeOut( sceneId, selfId, impactId )

	 local nNowTime = LuaFnGetCurrentTime()
	 local Tartid = GetMissionData(sceneId,selfId,MD_TARTGET_GUID)
	 local isTable = 0	 
	 for i = 1,8 do
        local HaveImpact = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x100014_g_Impact[i])
		if HaveImpact == 1 then
		    isTable = i
		    break
		end
	 end
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 50  then
		return
	 end	 
	 LuaFnSendSpecificImpactToUnit(sceneId, Tartid, Tartid, Tartid,20178,0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100014_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
