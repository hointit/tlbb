--***********************************************
--信手斬龍（原极致）Q546528533 仅供交流，切勿他用
--令牌技能散魂阵术
--***********************************************
x100004_g_scriptId = 100004

x100004_g_Skill = {20008,20009,20010,20011,20012,20013,20014,20015}
--给敌人脚下的陷阱
x100004_g_SpecialObjData = {500,501,502,503,504,505,506,507}
--**********************************
--BUFF响应
--**********************************
function x100004_OnImpactFadeOut( sceneId, selfId, impactId )
	 local nNowTime = LuaFnGetCurrentTime()
     if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 30  then
		return
	 end
     local Tartid = GetMissionData(sceneId,selfId,MD_TARTGET_GUID)
     local x,y = GetWorldPos(sceneId,Tartid)
	 local isTable = 0
	 for i = 1,8 do
	    if impactId == x100004_g_Skill[i] then
		    isTable = i
		    break
		end
	 end
     CreateSpecialObjByDataIndex(sceneId, Tartid, x100004_g_SpecialObjData[isTable], x, y, 0)
	 SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime)
end

--**********************************
--玩家屏幕中间提示
--**********************************
function x100004_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

