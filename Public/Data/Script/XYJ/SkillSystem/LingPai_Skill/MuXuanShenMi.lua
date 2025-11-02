--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能目眩神迷
--***********************************************
x100011_g_scriptId = 100011

x100011_g_Impact = {20139,20140,20141,20142,20143,20144,20145,20146}

x100011_g_ImpactEx = {30,28,26,24,22,20,18,16}


--**********************************
--BUFF响应
--**********************************
function x100011_OnImpactFadeOut( sceneId, selfId, impactId )
	 local nNowTime = LuaFnGetCurrentTime()
	 local Tartid = GetMissionData(sceneId,selfId,MD_TARTGET_GUID)
	 local isTable = 0	 
	 for i = 1,8 do
        local HaveImpact = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x100011_g_Impact[i])
		if HaveImpact == 1 then
		    isTable = i
		    break
		end
	 end
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= x100011_g_ImpactEx[isTable]  then
		return
	 end	 
	 LuaFnSendSpecificImpactToUnit(sceneId, Tartid, Tartid, Tartid,20148,0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100011_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

