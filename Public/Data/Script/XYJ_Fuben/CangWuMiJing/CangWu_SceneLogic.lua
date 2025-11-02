--苍梧秘境、五方镜内核
--2019-10-24 16:37:37 逍遥子
x893087_g_scriptId = 893087

--**********************************
-- 苍梧秘境、五方镜逻辑启动
--**********************************
function x893087_StartJiuCengYaoTa(sceneId,selfId)
	AddGlobalCountNews( sceneId,"#{JXPVP_170814_156}");
end
--**********************************
--玩家进入苍梧秘境、五方镜
--**********************************
function x893087_OnHumanEnter(sceneId,selfId)
	local bIsTime = x893087_CheckTime(sceneId,selfId)		 
	if bIsTime == 0 then
		x893087_TickOutHuman(sceneId,selfId)
		return
	end
--	if sceneId >= 711 and sceneId <= 715 then
--		LuaFnNpcChat(sceneId, selfId, 0, "#{JXPVP_170814_14"..tostring(6 + (sceneId - 1)).."}")
--	end
end
--**********************************
-- 开放时间检测
--**********************************
function x893087_CheckTime(sceneId,selfId)
	local nTime = GetHour() * 100 + GetMinute()
	if (nTime >= 1600 and nTime <= 1630) or (nTime >= 2000 and nTime <= 2030) then
		return 1;
	end
	return 0;
end
--**********************************
-- 场景计时器
--**********************************
function x893087_OnCharacterTimer( sceneId, nowTime )
	
end
--**********************************
-- 场景外部计时器
--**********************************
function x893087_OnJiuCengYaoTaSceneTimer( sceneId, selfId )
	-- 检测这个场景内是不是有玩家，如果没有，直接返回
	local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
	if nHumanNum == 0  then
		return
	end
	--检测当前是不是五方境的活动时间，如果不是，就把场景内的所有玩家都T出去
	local bIsTime = x893087_CheckTime(sceneId,selfId)		 
	if bIsTime == 0 then
		bIsTime = 0
		local i
		for i = 0, nHumanNum - 1  do
			local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId,i)
			if LuaFnIsObjValid( sceneId, nHumanId ) == 1 and LuaFnIsCanDoScriptLogic( sceneId, nHumanId ) == 1 then
				x893087_NotifyFailTips( sceneId, selfId, "#{JXPVP_170814_183}" )
				x893087_TickOutHuman(sceneId,nHumanId)
			end
		end
	end
end
--**********************************
-- 强制玩家退出场景
--**********************************
function x893087_TickOutHuman(sceneId,selfId)
	local nTickOutData = {
		[711] = {"#{JXPVP_170814_168}",175,149},
		[712] = {"#{JXPVP_170814_169}",141,121},
		[713] = {"#{JXPVP_170814_170}",110,134},
		[714] = {"#{JXPVP_170814_173}",111,164},
		[715] = {"#{JXPVP_170814_174}",137,173},
	}
	x893087_NotifyFailTips( sceneId, selfId, nTickOutData[sceneId][1] )
	CallScriptFunction((400900), "TransferFunc",sceneId, selfId, 709, nTickOutData[sceneId][2], nTickOutData[sceneId][3])
end
--**********************************
-- 对话窗口信息提示
--**********************************
function x893087_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
-- 屏幕中间信息提示
--**********************************
function x893087_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end