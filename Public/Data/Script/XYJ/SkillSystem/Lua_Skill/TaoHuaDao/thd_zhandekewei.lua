--桃花岛-战可得威
--2019-11-23 12:40:18 逍遥子
x808283_g_scriptId = 808283
x808283_g_StartImpact = 13489;--9%的效果
x808283_g_TimerImpact = 13707;--定时impact
--**********************************
--BUFF回调
--**********************************
function x808283_OnImpactFadeOut( sceneId, selfId, impactId )
	if GetHp( sceneId, selfId ) == 0 then
		return
	end
	--中断效果生效
	if impactId == 13472 then
		for i = 13471,13488 do
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then
				LuaFnCancelSpecificImpact(sceneId,selfId,i);
			end
		end
		return
	end
	--战可得威生效
	--13473 -13488
	if impactId >= 13473 and impactId <= 13488 then
		local nXinFaIndex = CallScriptFunction(808280,"XinFaAddition",sceneId,selfId,101);
		local nAddPercentByS = 8 + nXinFaIndex;
		local nAddPercentMax = 40 + 5 * nXinFaIndex;
		--给予一个初始的buff
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,x808283_g_StartImpact + (nAddPercentByS - 9),0);
		--挂载一个记时buff
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,x808283_g_TimerImpact,0);
		return
	end
	--定时效果
	BeginEvent( sceneId )
		AddText( sceneId, impactId )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
	if impactId == x808283_g_TimerImpact then
		--先探测当前的加成
		local nNowAddPercent = 0
		for i = x808283_g_StartImpact,13580 do
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then
				nNowAddPercent = i - x808283_g_StartImpact + 9;
				LuaFnCancelSpecificImpact(sceneId,selfId,i);
				break
			end
		end
		if x808283_g_StartImpact == 100 then
			return
		else
			--效果累加
			local nXinFaIndex = CallScriptFunction(808280,"XinFaAddition",sceneId,selfId,101);
			local nAddPercentByS = 8 + nXinFaIndex;
			nNowAddPercent = nNowAddPercent + nAddPercentByS;
			local nAddPercentMax = 40 + 5 * nXinFaIndex;
			if nNowAddPercent > nAddPercentMax then
				nNowAddPercent = nAddPercentMax;
			end
			--这里需要继承原有的impact时间 Server底层代码需要补充 2019-12-7 01:48:40 逍遥子
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,x808283_g_StartImpact + (nNowAddPercent - 9),0);
			LuaFnRefreshEngine(sceneId,selfId);
		end
	end
end