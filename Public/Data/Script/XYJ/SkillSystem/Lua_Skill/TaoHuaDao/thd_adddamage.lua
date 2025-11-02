--桃花岛-平A技能增伤效果
--2019-11-22 18:03:56 逍遥子
x808281_g_scriptId = 808281
--外观ID
x808281_g_DataID = 17097;
--**********************************
--增伤触发
--**********************************
function x808281_OnImpactFadeOut( sceneId, selfId, impactId )
	if GetHp( sceneId, selfId ) == 0 then
		return
	end
	
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nObjID == 0 then
		return
	end
	if LuaFnIsObjValid(sceneId, nObjID) ~= 1 then
		return
	end
	local MosDataID = GetMonsterDataID( sceneId, nObjID )
	if MosDataID ~= x808281_g_DataID then
		return
	end
	--探测当前攻击的累加数
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId,13225) == 1 then
		--+1
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId,13226) == 1 then
			--探测第3层
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId,13227) == 1 then
				LuaFnCancelSpecificImpact(sceneId,selfId,13225)
				LuaFnCancelSpecificImpact(sceneId,selfId,13226)
				LuaFnCancelSpecificImpact(sceneId,selfId,13227)
				--增伤效果累加+1
				x808281_AddTHDDamageImpact(sceneId,selfId)
			else
				LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13227,0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13226,0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13225,0)
	end
end
--**********************************
--增伤触发
--**********************************
function x808281_AddTHDDamageImpact(sceneId,selfId)
	local nNowAddImpactLevel = 0;
	for i = 13213,13222 do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then
			nNowAddImpactLevel = i - 13212;
			break
		end
	end
	nNowAddImpactLevel = nNowAddImpactLevel + 1;
	if nNowAddImpactLevel > 9 then
		nNowAddImpactLevel = 9;
	end
	LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,13212 + nNowAddImpactLevel,0)
end