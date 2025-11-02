--æ≈–«…Ò∆˜Ω‚√…
--[BUILD 2019-6-15 19:48:19 XYZ]

--Ω≈±æ∫≈
x892629_g_scriptId = 892629
--**********************************
--Ω‚√…ΩÁ√Ê-Ω‚√…≤Ÿ◊˜
--**********************************
function x892629_On9StarSuperWeaponDown(sceneId,selfId,nPos,IsCheck)
	x892629_Tips( sceneId, selfId, "ch—c nÂng hiÆn t’i chﬂa ﬂ˛c m∑." )
end
--**********************************
--Ω‚√…ΩÁ√Ê-Œ‰∆˜∑≈»Î
--**********************************
function x892629_OnInPutItem(sceneId,selfId,NpcID,nPos)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 2 )
		UICommand_AddInt( sceneId, NpcID )
		UICommand_AddInt( sceneId, nPos )
		--
		UICommand_AddInt( sceneId, 0 )
		UICommand_AddInt( sceneId, 0 )
		UICommand_AddInt( sceneId, 0 )
		UICommand_AddInt( sceneId, 0 )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 920171116 )
end
--**********************************
-- ¬º˛Ωªª•»Îø⁄
--**********************************
function x892629_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end