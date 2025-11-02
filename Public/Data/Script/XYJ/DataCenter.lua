--新数据中心
--2019-09-08 21:35:44 逍遥子
x990008_g_scriptId = 990008
--**********************************
--临时代码-高属性装备修复
--**********************************
function x990008_FixQual9Equip(sceneId,selfId)
	for i = 101,118 do
		if i ~= 102 and i ~= 108 and i ~= 109 and i ~= 110 and i ~= 117 and i ~= 118 then
			local nEquipID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, i);
			if nEquipID ~= 0 and nEquipID < 10553100 and nEquipID > 10553111 and nEquipID ~= 10159133 and nEquipID ~= 10159134 and nEquipID ~= 10159135 then			    
				local nAttrNum = LuaFnGetEquipAttrCount(sceneId,selfId,i);
				local nQual = LuaFnGetItemQual(sceneId,selfId,i);
				--属性数量多于8清理
				if nAttrNum > 8 then
					LuaFnRewashEquipAttr(sceneId,selfId,i);
				end
				--星级高于8星修正
				if nQual >= 8 then
					LuaFnRewashEquipAttr(sceneId,selfId,i);
				end
			end
		end
	end
end
--**********************************
--常驻装备BUFF状态修正
--**********************************
function x990008_RefreshEquipImpact(sceneId,selfId)
	for i = 100,118 do
		local nEquipID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, i);
		if nEquipID ~= 0 then		    
			local _,nImpact = LuaFnGetEquipVisualAndImpactInTable(sceneId,nEquipID)
			if nImpact ~= -1 then
				if LuaFnHaveImpactOfSpecificDataIndex(sceneId,selfId,nImpact) == 0 then
					LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,nImpact, 0)
				end
			end
		end
	end
end
--**********************************
--客户端文本数据
--**********************************
function x990008_AskRefreshServerTime(sceneId,selfId)
	local nNowTime = LuaFnGetServerTimeEx(sceneId,selfId)
	SetMissionData(sceneId,selfId,XYJ_SERVER_TIME,nNowTime)
end
--**********************************
--客户端文本数据
--程序调用
--&XYJDATA&
--Talk:SendChatMessage("near",txt);
--**********************************
function x990008_XYJ_Client_Msg(sceneId,selfId,nData)
	--过滤处理
	nData = gsub(nData,"&01","4P")
	--过滤处理
	--LuaFnSetGlobalPlayerData(sceneId,selfId,1,nData)
end
--**********************************
--醒目提示
--**********************************
function x990008_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end