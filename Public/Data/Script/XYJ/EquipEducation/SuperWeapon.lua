--//////////////////////////
--神器相关系统
--//////////////////////////

--脚本号
x990026_g_scriptId = 990026
--**********************************
--神器炼魂--第二次触发
--**********************************
function x990026_OnShenqiUpgrade_OK(sceneId,selfId,nPos,nIs92ShenQi)
	x990026_Tips( sceneId, selfId, "OnShenqiUpgrade_OK" )
end
--**********************************
--神器炼魂--第一次触发
--**********************************
function x990026_OnShenqiUpgrade(sceneId,selfId,nPos,nIs92ShenQi)
	x990026_Tips( sceneId, selfId, "OnShenqiUpgrade" )
end
--**********************************
--事件交互入口
--**********************************
function x990026_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end