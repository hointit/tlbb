--兵圣奇阵 NPC高阳
--2019-10-27 13:02:36 逍遥子二开
--2021-2-16 0:01:59   易青同步官方选项
--脚本号
x894062_g_ScriptId = 894062

--所拥有的事件ID列表
--895063兵圣普通模式 894063兵圣困难模式
x894062_g_eventList={894100,895063,894063} --兵圣普通模式开放 2019-11-7 19:29:41 逍遥子

--**********************************
--事件列表
--**********************************
function x894062_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		--加载脚本
		-- for i, eventId in x894062_g_eventList do
			-- CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
		-- end
		AddText(sceneId,"#{BSQZ_101223_01}")--文本：眼下雁门关外战火焚天，天朝勇士亦是受制于胶着战局，北征.....
		AddNumText( sceneId, x895063_g_ScriptId, "#{BSQZ_101223_03}", 10, 400 )  --文本：奇袭：兵圣奇阵
		AddNumText( sceneId, x894062_g_ScriptId, "#{BSQZ_101223_04}", 11, 500 )  --文本：关于奇袭：兵圣奇阵
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--事件交互入口
--**********************************
function x894062_OnDefaultEvent( sceneId, selfId,targetId )
	x894062_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--事件列表选中一项
--**********************************
function x894062_OnEventRequest( sceneId, selfId, targetId, eventId )
	-- for i, findId in x894062_g_eventList do
		-- if eventId == findId then
			-- CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			-- return
		-- end
	-- end
	local nNumText = GetNumText()
	
	--普通和困难模式选项
	if nNumText == 400  then
		BeginEvent(sceneId)
			AddText(sceneId,"#{BSQZ_101223_05}")--文本：眼下雁门关外战火焚天，天朝勇士亦是受制于胶着战局，北征.....
			AddNumText( sceneId, x895063_g_ScriptId, "#{BSQZ_101223_06}", 10, 401 )	--文本：奇袭：兵圣奇阵（普通模式）		
			AddNumText( sceneId, x895063_g_ScriptId, "#{BSQZ_101223_07}", 10, 402 )	--文本：奇袭：兵圣奇阵（困难模式）
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)			
	end
	if nNumText == 401  then	--进入普通模式
		CallScriptFunction( 895063, "OnDefaultEvent",sceneId, selfId, targetId )
		return
	end
	if nNumText == 402  then	--进入困难模式
		CallScriptFunction( 894063, "OnDefaultEvent",sceneId, selfId, targetId )
		return
	end

	if nNumText == 500  then
		BeginEvent(sceneId)
		    AddText(sceneId,"#{BSQZ_101223_09}")--文本： #G兵圣奇阵#W乃辽国大将耶律余睹闭关参研兵圣所传兵法演练而成，此阵凝练“其疾如风、其徐如林、侵略如火、不动如山”之精髓，变幻莫测，凶险异常。探入阵中的英雄一定要为#G80级#W以上的当世豪侠，才能识得阵中奥秘，破阵归来。
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end

--**********************************
--接受此NPC的任务
--**********************************
function x894062_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x894062_g_eventList do
		if missionScriptId == findId then
			ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId )
			if ret > 0 then
				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
			end
			return
		end
	end
end

--**********************************
--拒绝此NPC的任务
--**********************************
function x894062_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--拒绝之后，要返回NPC的事件列表
	for i, findId in x894062_g_eventList do
		if missionScriptId == findId then
			x894062_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--继续（已经接了任务）
--**********************************
function x894062_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x894062_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--提交已做完的任务
--**********************************
function x894062_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )

end

--**********************************
--死亡事件
--**********************************
function x894062_OnDie( sceneId, selfId, killerId )
	
end
