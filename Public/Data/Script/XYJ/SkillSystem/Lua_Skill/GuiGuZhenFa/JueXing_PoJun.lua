--¹í¹ÈÕó·¨ÏµÍ³-¾øÐÇÕó¡¤ÆÆ¾ü
--2019-10-4 15:41:09 åÐÒ£×Ó
x808255_g_ScriptId	= 808255;
--¼ÆÊ±buff
x808255_g_TimeBuff = 967;
--Íâ¹ÛID
x808255_g_DataID = 16917;
--**********************************
--Õó·¨´¥·¢-ÆÆ¾ü
--**********************************
function x808255_StartXinZhenPoJun(sceneId,selfId,nTargetID,nPosX,nPosY)
	--¿ªÊ¼¼ÆÊ±
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x808255_g_TimeBuff) == 0 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x808255_g_TimeBuff, 0);
	end
	--´´½¨Õó·¨OBJ
	if nPosX < 0 or nPosX > 512 then
		nPosX = LuaFnGetUnitPosition(sceneId, selfId)
	end
	if nPosY < 0 or nPosX > 512 then
		_,nPosY = LuaFnGetUnitPosition(sceneId, selfId)
	end
	local MonsterID = LuaFnCreateMonster(sceneId,x808255_g_DataID, nPosX, nPosY, 6, -1,x808255_g_ScriptId);
	if MonsterID < 0 then
		return
	end
	--Õó·¨ÑªÁ¿ÉèÖÃ
	local nMaxHp = GetMaxHp( sceneId, selfId );
	local nZhenFaObjHp = floor(nMaxHp * 0.15)
	if nZhenFaObjHp < 1 then
		nZhenFaObjHp = 1
	end
	SetHp(sceneId,MonsterID,nZhenFaObjHp);
	LuaFnSetMonsterExp(sceneId, MonsterID, 0);
	LuaFnDisableMonsterDropBox(sceneId, MonsterID);
	--×ÔÉíOBJID±£´æ
	LuaFnSetNpcIntParameter( sceneId,MonsterID,0,selfId);
	--LuaFnSetNpcIntParameter( sceneId,MonsterID,1,nAddValue);
	SetCurCamp(sceneId, MonsterID, MonsterID, GetCurCamp(sceneId, selfId, selfId))
	SetCharacterDieTime(sceneId, MonsterID,10000)
	SetCharacterTimer( sceneId, MonsterID,1000)--Ñ­»·Ê±ÖÓ
	SetCharacterName(sceneId, MonsterID, GetName(sceneId,selfId).."Phá quân tinh trân cüa")
end
--**********************************
--OBJÊ±ÖÓÐÅÏ¢
--**********************************
function x808255_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--»ñÈ¡Ê¹ÓÃÕßobjid
    local selfId = LuaFnGetNpcIntParameter( sceneId,objId,0);
	if GetHp( sceneId, objId ) == 0 or LuaFnIsObjValid(sceneId, objId) ~= 1 or LuaFnIsCharacterLiving(sceneId, objId) ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId, selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId, selfId) ~= 1 or LuaFnIsCharacterLiving(sceneId, selfId) ~= 1  then
		return
	end
	local targetid = GetMissionData( sceneId, selfId, MD_TARTGET_GUID);
	if targetid > 0 and IsInDist( sceneId, targetid, objId, 11 ) == 1 and targetid ~= objId and IsInDist( sceneId, targetid, selfId, 30 ) == 1 and targetid ~= selfId and 1 == LuaFnUnitIsEnemy(sceneId, targetid, selfId) and LuaFnIsObjValid(sceneId, targetid) == 1 and LuaFnIsCharacterLiving(sceneId, targetid) == 1 then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, targetid, 23656, 0);
	end
end
--**********************************
--Ä¬ÈÏ´¥·¢ÊÂ¼þ
--**********************************
function x808255_OnDefaultEvent( sceneId, selfId, targetId)
	
end
--**********************************
--ÊÂ¼þÏìÓ¦
--**********************************
function x808255_OnEventRequest( sceneId, selfId, targetId, eventId )
	
end
--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x808255_OnDie( sceneId, selfId, killerId )
	
end
--**********************************
--Íæ¼ÒÆÁÄ»ÖÐ¼äÌáÊ¾
--**********************************
function x808255_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end