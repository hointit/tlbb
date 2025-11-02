--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能十三太保
--***********************************************
x100006_g_scriptId = 100006

x100006_g_Impact = {20034,20035,20036,20037,20038,20039,20040,20041}

x100006_g_ImpactEx = {
[1] = {20043,20044,20045,20046,20047,20048},
[2] = {20049,20050,20051,20052,20053,20054},
[3] = {20055,20056,20057,20058,20059,20060},
[4] = {20061,20062,20063,20064,20065,20066},
[5] = {20067,20068,20069,20070,20071,20072},
[6] = {20073,20074,20075,20076,20077,20078},
[7] = {20079,20080,20081,20082,20083,20084},
[8] = {20085,20086,20087,20088,20089,20090},
}


--**********************************
--BUFF响应
--**********************************
function x100006_OnImpactFadeOut( sceneId, selfId, impactId )
	 local nNowTime = LuaFnGetCurrentTime()
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 30  then
		return
	 end
	 local isTable = 0	 
	 for i = 1,8 do
        local HaveImpact = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x100006_g_Impact[i])
		if HaveImpact == 1 then
		    isTable = i
		    break
		end
	 end
	 LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,x100006_g_ImpactEx[isTable][random(1,8)],0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100006_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

