--πÌπ»’Û∑®œµÕ≥-Àıµÿ≥…¥Á
--2019-10-4 15:41:09 Â–“£◊”
x808258_g_ScriptId	= 808258;
--Àıµÿ≥…¥Á¿‰»¥
x808258_g_TimeBuff = 992;
--**********************************
--Àıµÿ≥…¥Á…˙–ß
--**********************************
function x808258_StartSuoDiChengCun(sceneId,selfId,nTargetID,nPosX,nPosY)
	local targetid = GetMissionData( sceneId, selfId, MD_TARTGET_GUID)
	local objType = GetCharacterType( sceneId, targetid )
	if targetid == selfId or targetid < 1 or LuaFnHaveImpactOfSpecificDataIndex(sceneId, targetid, x808258_g_TimeBuff) == 1 or objType ~= 1 or LuaFnIsObjValid(sceneId, targetid) ~= 1 or LuaFnIsCharacterLiving(sceneId, targetid) ~= 1 or 1 ~= LuaFnUnitIsFriend(sceneId, targetid, selfId) then
		x808258_Tips( sceneId, selfId, "M¯c tiÍu vÙ hiÆu" )
		return
	end
	if targetid > 0 then
		if IsInDist( sceneId, selfId, targetid, 15 ) ~= 1 then
			x808258_Tips( sceneId, selfId, "M¯c tiÍu kho‰ng c·ch vﬂ˛t qu· ph’m vi" )
			return
		end
	end
	--ººƒ‹…˙–ß
	if objType == 1 and IsInDist( sceneId, selfId, targetid, 15 ) == 1 and LuaFnHaveImpactOfSpecificDataIndex(sceneId, targetid, x808258_g_TimeBuff) == 0 and LuaFnIsObjValid(sceneId, targetid) == 1 and LuaFnIsCharacterLiving(sceneId, targetid) == 1 and 1 == LuaFnUnitIsFriend(sceneId, targetid, selfId) then
		SetPos(sceneId, targetid, nPosX, nPosY)
		LuaFnSendSpecificImpactToUnit(sceneId, targetid, targetid, targetid, x808258_g_TimeBuff, 0);
	end
	return
end
--**********************************
--ÕÊº“∆¡ƒª÷–º‰Ã· æ
--**********************************
function x808258_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end