--脚本号
--帮会令牌-四象归一系列技能
--2019-10-17 19:07:57 逍遥子原创
x808263_g_ScriptId = 808263
--MD_EQUIP_LINGPAI_SKILLTIME
--**********************************
--寒冰化劲触发
--**********************************
function x808263_OnImpactFadeOut( sceneId, selfId, impactId )
	local nNowTime = LuaFnGetCurrentTime()
    if nNowTime - GetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME) <= 30  then
		return
	end
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 109 ) == 0 then
		return
	end
	local nQual = LuaFnGetItemQual(sceneId,selfId,109)
	if nQual < 1 or nQual > 9 then
		return
	end
	SetMissionData(sceneId,selfId,MD_EQUIP_LINGPAI_SKILLTIME,nNowTime);
	local nStartImpact = 0
	if impactId == 13132 then
		--四象归一冰
		nStartImpact = 32732
	elseif impactId == 13142 then
		--四象归一火
		nStartImpact = 32741
	elseif impactId == 13152 then
		--四象归一玄
		nStartImpact = 32750
	elseif impactId == 13162 then
		--四象归一毒
		nStartImpact = 32759
	end
	LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,nStartImpact + (nQual - 1), 0 )
	LuaFnRefreshEngine(sceneId,selfId)
end
