--By.焚尽铅华
--仅供娱乐交流
--脚本内容:九黎头领死亡
-- x196045_g_ScriptId = 196045
function x196045_OnDie( sceneId, objId, selfId  )
	local MosDataID = GetMonsterDataID( sceneId, objId );
	local NewMosID = -1;
	if MosDataID == 15702 then
		NewMosID = 15709;
	elseif MosDataID == 15704 then
		NewMosID = 15711;
	elseif MosDataID == 15705 then
		NewMosID = 15712;
	elseif MosDataID == 15706 then
		NewMosID = 15713;
	elseif MosDataID == 15707 then
		NewMosID = 15714;
	elseif MosDataID == 15708 then
		NewMosID = 15715;
	end
	if NewMosID == -1 then return end
	local PosX, PosY = GetWorldPos( sceneId, objId )
	PosX = floor(PosX) + 2;
	PosY = floor(PosY) + 2;
	local NewObj = LuaFnCreateMonster(sceneId, NewMosID, PosX, PosY, 3, 0, 196044 );
	SetCharacterDieTime(sceneId, NewObj, 90000)
end
