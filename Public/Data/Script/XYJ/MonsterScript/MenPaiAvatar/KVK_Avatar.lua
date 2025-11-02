--ÃÅÅÉµñÏñÏµÍ³ FOR KVK´óÊÀ½ç
--2019-9-13 23:19:50 åÐÒ£×Ó Âß¼­£º·Ù¾¡Ç¦»ª
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x900035_OnDefaultEvent( sceneId, actId, iNoticeType, param2, param3, param4, param5 )
	if sceneId == 580 then
		StartOneActivity( sceneId, actId, 5000, -1 );
		x900035_GenerateMonster( sceneId );
	end
end
--**********************************
--Ê±ÖÓ
--**********************************
function x900035_OnTimer( sceneId, actId, uTime )
	StopOneActivity( sceneId, actId )
end
--**********************************
--Éú³É¶ÔÏó
--**********************************
function x900035_GenerateMonster( sceneId )
	
	local nMonsterNum = GetMonsterCount(sceneId);
	if nMonsterNum == 0 then
		return 
	end
	
	--¼ìË÷³¡¾°Monster
	local nMonsterObjId,nMonsterDataId = 0,0;
	nMonsterNum = nMonsterNum - 1;
	for i=0,nMonsterNum do
		nMonsterObjId = GetMonsterObjID(sceneId,i);
		nMonsterDataId = GetMonsterDataID(sceneId,nMonsterObjId );
		if (nMonsterDataId >= 14904 and nMonsterDataId <= 14923)
		or (nMonsterDataId == 16401) or (nMonsterDataId == 16402)
		or (nMonsterDataId == 16820) or (nMonsterDataId == 16821)
		or (nMonsterDataId == 17000) or (nMonsterDataId == 17001)
		or (nMonsterDataId == 55000) then
			--return
			LuaFnDeleteMonster(sceneId,nMonsterObjId);
		end
	end
	
	--KVKÊÀ½ç×ø±ê
	local PosX = {147,169,147,147,147,169,169,169,169,147,169,147};
	local PosZ = {68.5,79,72,65,75.5,72,68.5,75.5,65,79,82.5,82.5};
	local Mp = {0,1,2,3,4,5,6,7,8,10,11,12,13};
	local Dir = {1.55,4.7,1.55,1.55,1.55,4.7,4.7,4.7,4.7,4.7,1.55,1.55}
	local SexTab = {
		[0] = {14904,14906,14908,14910,14912,14914,14916,14918,14920,55000,14922,16401,16820,17000},
		[1] = {14905,14907,14909,14911,14913,14915,14917,14919,14921,55001,14923,16402,16821,17001}
	}
	local nAvatarData = {};
	--Êý¾Ý³õÊ¼»¯Ò»´Î
	nMonsterObjId = 0
	for i=1,12 do
		nAvatarData[i] = {0,55000,1,"Ð¬ ch² tr¯ng"};
	end
	local nSign = "(%d+),(%d+),(%d+),(.+)";
	local nHandle = openfile("./XYD_DataBase/AvatarSystem/AllMenPaiTop.txt","r");
	if nHandle then
		for i=1,12 do
			local nLineData = read(nHandle,"*l");
			if nLineData then
				local _,_,nIndex,nDataId,nListIndex,nName = strfind(nLineData,nSign);
				nIndex = tonumber(nIndex);
				nDataId = tonumber(nDataId);				
				nListIndex = tonumber(nListIndex);
				if nIndex and nDataId and nListIndex and nName then
					nMonsterObjId = nMonsterObjId + 1;
					nAvatarData[nMonsterObjId] = {nIndex,nDataId,nListIndex,nName};
				else
					break
				end
			else
				break
			end
		end
		closefile(nHandle);
	end
--	if nMonsterObjId < 12 then
--		nMonsterObjId = 12 - nMonsterObjId;
--		for i=1,nMonsterObjId do
--			nAvatarData[i] = {0,55000,1,"Ð¬ ch² tr¯ng"};
--		end
--	end
	local nCharacterName = 0;
	for i=1,12 do
		local MonId = LuaFnCreateMonster(sceneId, nAvatarData[i][2], PosX[i], PosZ[i], 3, -1, 900034)
		--ÐÞÕýÒì³£Êý¾Ý
		if MonId == -1 then
			MonId = LuaFnCreateMonster(sceneId,55000, PosX[i], PosZ[i], 3, -1, 900034)
		end
		if nAvatarData[i][4] and nAvatarData[i][4] ~= -1 and nAvatarData[i][4] ~= "Ð¬ ch² tr¯ng" then
			nCharacterName = nAvatarData[i][4].."Tßþng cüa";
		else
			nCharacterName = nAvatarData[i][4];
		end
		LuaFnSetNpcIntParameter( sceneId,MonId,0,SexTab[0][i]);
		LuaFnSetNpcIntParameter( sceneId,MonId,1,SexTab[1][i]);
		LuaFnSetNpcIntParameter( sceneId,MonId,2,Mp[i]);
		LuaFnSetNpcIntParameter( sceneId,MonId,3,nAvatarData[i][1]);
		LuaFnSetNpcIntParameter( sceneId,MonId,4,Dir[i]*100);
		SetLevel(sceneId,MonId, nAvatarData[i][3] )
 	    SetCharacterName(sceneId, MonId,nAvatarData[i][4]);
		nCharacterName = format("#{XYJ_MENPAI_%d} Ð® nh¤t nhân",Mp[i]);
 	    SetCharacterTitle(sceneId,MonId,nCharacterName);
		SetObjDir(sceneId,MonId, Dir[i] );
	end
end
