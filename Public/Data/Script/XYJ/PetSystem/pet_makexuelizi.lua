--珍兽血利子
--build 2019-8-8 15:06:28 逍遥子
x889966_g_ScriptId = 889966
--**********************************
--炼制珍兽血利子
--**********************************
function x889966_PetXuelizi_Done(sceneId,selfId,hid, lid)
	if hid == nil or lid == nil then
		return
	end
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		return
	end
	CallScriptFunction(900009, "PetXuelizi_Done", sceneId, selfId,hid, lid)
end
--**********************************
--炼制珍兽血利子，服务端检测
--**********************************
function x889966_PetXuelizi_Select(sceneId,selfId,hid, lid)
	if hid == nil or lid == nil then
		return
	end
	local petGUID_H, petGUID_L = 0,0
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		return
	end
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	if lid == pgL then
		x889966_NotifyTip( sceneId, selfId, "#{JJKHD_120808_42}" )
		return
	end
	--附体检查预留位
	
	--JJKHD_120808_43
	CallScriptFunction(900009, "PetXuelizi_Select", sceneId, selfId,hid, lid)
end
--**********************************
--醒目提示
--**********************************
function x889966_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end