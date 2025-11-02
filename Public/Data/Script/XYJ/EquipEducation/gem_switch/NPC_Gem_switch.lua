--万宝系统NPC
--[BUILD 2019-6-22 13:17:11 XYZ]

--脚本号
x889956_g_scriptId = 889956
x889956_g_SkillID = 121 --万宝随身换技能位
x889956_g_needMoney = 50000 --5J
--**********************************
--事件交互入口
--**********************************
function x889956_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{WBSS_120727_76}")
		--AddNumText( sceneId, x889956_g_scriptId, "", 6, 1 )
		--引擎修正，此处开放 逍遥子 2019-9-2 09:35:25
		AddNumText( sceneId, x889956_g_scriptId, "#{BSQKY_20110506_09}", 6, 5 ) --宝石乾坤移
		--万宝随身换
		AddNumText( sceneId, x889956_g_scriptId, "#{WBSS_120727_01}", 6, 2 )
		AddNumText( sceneId, x889956_g_scriptId, "#{WBSS_120727_02}", 6, 3 )
		AddNumText( sceneId, x889956_g_scriptId, "#{WBSS_120727_03}", 6, 4 )
		--AddNumText( sceneId, x889956_g_scriptId, "#{BSZH_130220_01}", 11, 1 )
		AddNumText( sceneId, x889956_g_scriptId, "#{WBSS_120727_04}", 11, 100 )
		AddNumText( sceneId, x889956_g_scriptId, "#{BSQKY_20110506_09}", 11, 101 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--事件列表选中一项
--**********************************
function x889956_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Operation = GetNumText()
	
	if Operation == 1 then
		BeginUICommand( sceneId )
			--UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2019032202)
		return
	end
	if Operation == 2 then
		if GetLevel(sceneId,selfId) < 90 then
			x889956_Tips( sceneId, selfId, "#{WBSS_120727_46}" )
			return
		end
		local nHaveSkill = HaveSkill(sceneId, selfId, x889956_g_SkillID)
		if nHaveSkill and nHaveSkill > 0 then
			x889956_Tips( sceneId, selfId, "#{WBSS_120727_47}" )
			return
		end
		local PlayerMoney = GetMoney( sceneId, selfId ) +  GetMoneyJZ(sceneId, selfId)
		if PlayerMoney < x889956_g_needMoney then
			x889956_Tips( sceneId, selfId, "#{WBSS_120727_49}" )
			return
		end
		LuaFnCostMoneyWithPriority(sceneId, selfId, x889956_g_needMoney) --扣钱
		AddSkill(sceneId, selfId, x889956_g_SkillID);
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
		x889956_Tips( sceneId, selfId, "#{WBSS_120727_48}" )
		return
	end
	if Operation == 3 then
		local nHaveSkill = HaveSkill(sceneId, selfId, x889956_g_SkillID)
		if nHaveSkill == nil or nHaveSkill <= 0 then
			x889956_Tips( sceneId, selfId, "#{WBSS_120727_50}" )
			return
		end
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2012081301)
		return
	end
	if Operation == 4 then
		local nHaveSkill = HaveSkill(sceneId, selfId, x889956_g_SkillID)
		if nHaveSkill == nil or nHaveSkill <= 0 then
			x889956_Tips( sceneId, selfId, "#{WBSS_120727_66}" )
			return
		end
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2012081303)
		return
	end
	if Operation == 5 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20110509)
		return
	end
	if Operation == 100 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{WBSS_120727_77}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end
	if Operation == 101 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{BSQKY_20110506_25}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end	
end
--**********************************
--屏幕中间提示
--**********************************
function x889956_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end