--¹ÃËÕ-»¯ÆøÊ½
--2019-10-3 11:42:27 åÐÒ£×Ó
x808239_g_ScriptId = 808239
x808239_g_Other65 = {
	[0]=947,
	[1]=948,
	[2]=949,
	[3]=950,
	[4]=951,
	[5]=952,
	[6]=953,
	[7]=954,
	[8]=955,
	[9]=0,
	[10]=0,
	[11]=956,
	[12]=957,
	[13]=958,
}
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x808239_OnImpactFadeOut( sceneId, selfId, impactId )
	local targetId = LuaFnGetTargetObjID(sceneId, selfId);
	local objType = GetCharacterType( sceneId, targetId);
	local nMenPaiId = GetMenPai( sceneId, selfId );
	if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
	   return
	end
	if nMenPaiId ~= 10 then
	   return
	end
	--ÌØÊâÇé¿ö
	if GetHp( sceneId, selfId ) == 0  or GetHp( sceneId, targetId ) == 0 or selfId == targetId or (LuaFnUnitIsEnemy(sceneId, selfId, targetId) ~= 1 )  then
	   x808239_NotifyTip( sceneId, selfId, "Không th¬ t¤n công møc tiêu này")
	   return
	end
	local nTargetMenPaiId = -1
	if objType == 1 then
		nTargetMenPaiId = GetMenPai(sceneId, targetId)
		if nTargetMenPaiId == 9 or nTargetMenPaiId == 10 then
			nTargetMenPaiId = random(8)
		end
	else
		nTargetMenPaiId = random(12)
		if nTargetMenPaiId == 9 or nTargetMenPaiId == 10 then
			nTargetMenPaiId = random(8)
		end
	end
--	  int nSkillID = lua_tonumber(L, 3);
--    int nTargetID = lua_tonumber(L, 4);
--    int nPos_X = lua_tonumber(L, 5);
--    int nPos_Y = lua_tonumber(L, 6);
--    int nDir = lua_tonumber(L, 7);
	x808239_NotifyTip( sceneId, selfId, "nSkillID "..x808239_g_Other65[nTargetMenPaiId] )
	x808239_NotifyTip( sceneId, selfId, "targetId "..targetId )
	LuaFnHumanUseSkill(sceneId,selfId,x808239_g_Other65[nTargetMenPaiId],targetId,-1,-1,-1)
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x808239_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end


