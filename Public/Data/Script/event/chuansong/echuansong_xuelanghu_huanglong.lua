--玩家进入一个 area 时触发
function x400147_OnEnterArea( sceneId, selfId )
	if GetLevel(sceneId,selfId) == 17 or GetLevel(sceneId,selfId) == 103 then
		ItemBoxEnterScene( 34.5, 209.2, 773, sceneId, QUALITY_MUST_BE_CHANGE,1, 50101001 )
	end
	CallScriptFunction((400900), "TransferFunc",sceneId, selfId, 23,208,256)
end

--玩家在一个 area 呆了一段时间没走则定时触发
function x400147_OnTimer( sceneId, selfId )
	-- 毫秒，看在这个 area 停留多久了
	StandingTime = QueryAreaStandingTime( sceneId, selfId )
	-- 5秒后仍未传送
	if StandingTime >= 5000 then
		x400147_OnEnterArea( sceneId, selfId )
		ResetAreaStandingTime( sceneId, selfId, 0 )
	end
end

--玩家离开一个 area 时触发
function x400147_OnLeaveArea( sceneId, selfId )
end
