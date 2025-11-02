--By.焚尽铅华
--仅供娱乐交流
--脚本内容:九黎族长死亡
-- x196046_g_ScriptId = 196046
--**********************************
--死亡事件
--**********************************

function x196046_OnDie( sceneId, objId, selfId  )
	local MosDataID = GetMonsterDataID( sceneId, objId );
	if MosDataID == 15703 then
		local PosX, PosY = GetWorldPos( sceneId, objId )
		PosX = floor(PosX) + 2;
		PosY = floor(PosY) + 2;
		local NewObj = LuaFnCreateMonster(sceneId, 15710, PosX, PosY, 3, 0, 196044 );
		SetCharacterDieTime(sceneId, NewObj, 90000)
	end
end
