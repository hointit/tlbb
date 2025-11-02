--桃花岛-百川入海
--2019-11-23 11:45:31 逍遥子
x808282_g_scriptId = 808282
--**********************************
--技能激发
--**********************************
function x808282_OnImpactFadeOut( sceneId, selfId, impactId )
	if GetHp( sceneId, selfId ) == 0 then
		return
	end
	--本次伤害值 此处底层记录下
	local nNowDamageValue = GetMissionData(sceneId,selfId,MD_TAOHUADAO_DAMAGE_VALUE);
	local nHPAdd = {14,15,16,17,18,19,20,21,22,23,24,25,25,25,25,25}
	local nLevel = impactId - 13389
	local nAddHP = 0
	if nHPAdd[nLevel] ~= nil then
		nAddHP = nHPAdd[nLevel];
	else
		nAddHP = nHPAdd[1];
	end
	nAddHP = ceil(nNowDamageValue * (nAddHP/100))
	local nMAXHP = GetMaxHp(sceneId,selfId);
	if nAddHP > floor(nMAXHP * 0.03) then
		nAddHP = floor(nMAXHP * 0.03);
	end
	IncreaseHp(sceneId,selfId,nAddHP)
end