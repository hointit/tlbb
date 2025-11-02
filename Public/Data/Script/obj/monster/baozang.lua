--±¦²Ø¶´¹ÖÎï½Å±¾

--½Å±¾±àºÅ
x502000_g_ScriptId	= 502000


x502000_GrowPoint =
{
 [1] = { x = 76, z = 55 },
 [2] = { x = 89, z = 42 },
 [3] = { x = 100, z = 34 },
}

function x502000_OnDefaultEvent( sceneId, selfId, targetId )

end

function x502000_OnRespawn( sceneId, selfId, targetId )

	--²ÝÔ­BOSS
	if sceneId == 20 then	
		message = format("#{CaoYuan_Boss_00}" );		
		--È«Çò¹«¸æ
		AddGlobalCountNews( sceneId, message )	
	end
	
end

function x502000_OnDie( sceneId, objId, killerId )

	local nObjType = GetCharacterType(sceneId, killerId);
	local nHumanId = killerId
	if nObjType then		
		if nObjType == 1 then
			nHumanId = killerId;
		elseif nObjType == 3 then
			nHumanId = GetPetCreator(sceneId, killerId);
		end
	end

	local	namHuman	= LuaFnGetName( sceneId, nHumanId )
	local	namMonster= LuaFnGetName( sceneId, objId )
	local	namScene	= GetSceneName( sceneId )

	if namMonster == "Hµ Bäo Th¥n Thú" then
		namMonster = "#{_BOSS22}"
	elseif namMonster == "Mµc Dûng Bá" then
		namMonster = "#{_BOSS23}"
	elseif namMonster == "QuÖ Kiªm" then
		namMonster = "#{_BOSS30}"
	elseif namMonster == "Nham Ma" then
		namMonster = "#{_BOSS31}"
	elseif namMonster == "Ðµc Ti Tri Chu Vß½ng" then
		namMonster = "#{_BOSS32}"
	elseif namMonster == "Tri«n Ti Tri Chu Vß½ng" then
		namMonster = "#{_BOSS33}"
	elseif namMonster == "Phøc Ð¸a Ma" then
		namMonster = "#{_BOSS35}"
	elseif namMonster == "BÕch Ðª Ðích Âm Änh" then
		namMonster = "#{_BOSS36}"
	elseif namMonster == "BÕch Ðª" then
		namMonster = "#{_BOSS37}"
	elseif namMonster == "Minh Tß½ng" then
		namMonster = "#{_BOSS38}"
	elseif namMonster == "Huyªt †m Cu°ng Ðao" then
		namMonster = "#{_BOSS39}"
	elseif namMonster == "Xích Tiêu" then
		namMonster = "#{_BOSS40}"
	elseif namMonster == "Xích Tiêu Höa H°n" then
		namMonster = "#{_BOSS41}"
	elseif namMonster == "Xuân Tam Th§p Nß½ng" then
		namMonster = "#{_BOSS34}"
	end


	--Ò©¶¦ ±»´òËéºó
	if sceneId == 5 then
	
		local sceneId = 5;
		local x,y;
	
		local randPosIndex = random(3);
		x = x502000_GrowPoint[ randPosIndex ].x;
		y = x502000_GrowPoint[ randPosIndex ].z;
		
--		local itemBoxId = LuaFnItemBoxEnterSceneEx(sceneId, x, y, 776, 30*1000);
--		AddItemToBox(sceneId, itemBoxId, QUALITY_MUST_BE_CHANGE, 1, 40004414);
		local growPointType = 775;
		local ItemBoxId = ItemBoxEnterScene( x, y, growPointType, sceneId, QUALITY_MUST_BE_CHANGE,1, 40004414 )	
		SetItemBoxMaxGrowTime(sceneId,ItemBoxId,30*60*1000)	--Éè¶¨»ØÊÕÊ±¼ä
		
		local message = format("giang h° nghe ð°n, nhân tranh ðoÕt linh dßþc giang h° nhân sî quá nhi«u, làm cho luy®n chª ðÕi hoàn ðan dßþc ðïnh vÞ vøn, dßþc li®u v×a h°i phøc lÕi ch² ¤y, vui lòng các v¸ c¦n th§n tìm kiªm." );	
		AddGlobalCountNews( sceneId, message )
		
		--Í³¼ÆÐÅÏ¢
		LuaFnAuditHDXianCaoZhengDuo(sceneId, killerId, "dßþc ðïnh vÞ vøn");

		local actId = 36;
		
		local idGUIDSaved = GetActivityParam( sceneId, actId, 3 );
		local idObjSaved  = LuaFnGuid2ObjId( sceneId, idGUIDSaved );
		if LuaFnIsObjValid( sceneId, idObjSaved ) == 1 then
			
			local nYaoDingCount = GetItemCount(sceneId, idObjSaved, 40004415);
			if nYaoDingCount >= 1 then	
				DelItem(sceneId, idObjSaved, 40004415, nYaoDingCount);
			end
					
		end
		
		SetActivityParam( sceneId, actId, 2, 0 );
		SetActivityParam( sceneId, actId, 3, 0 );
		SetActivityParam( sceneId, actId, 4, 0 );
		SetActivityParam( sceneId, actId, 5, 0 );
		SetActivityParam( sceneId, actId, 6, 0 );
		SetActivityParam( sceneId, actId, 7, 0 );
		SetActivityParam( sceneId, actId, 8, 0 );
	end

	--²ÝÔ­BOSS
	if sceneId == 20 then
	
		local randMessage = random(3);

		if randMessage == 1 then
	   		message = format("#{CaoYuan_Boss_01}#W#{_INFOUSR%s}#P#{CaoYuan_Boss_02}", namHuman );
		elseif randMessage == 2 then		
			message = format("#{_INFOUSR%s}#P#{CaoYuan_Boss_03}", namHuman );
		else		
			message = format("#{_INFOUSR%s}#P#{CaoYuan_Boss_04}", namHuman );
		end
		
		--È«Çò¹«¸æ
		AddGlobalCountNews( sceneId, message )

	
	end
	
	local message;	
	---±¦²Ø¶´1-4²ã
	if sceneId == 123 or sceneId == 126 or sceneId == 148 or sceneId == 149 then
	
		local randMessage = random(3);

		if randMessage == 1 then
	   		message = format("#G%s#PµÄ#Y%s#P#{BroadMsg_YanWangGuMu_00}#W#{_INFOUSR%s}#P#{BroadMsg_YanWangGuMu_01}#Y%s#P#{BroadMsg_YanWangGuMu_02}", namScene, namMonster, namHuman, namMonster );
		elseif randMessage == 2 then		
			message = format("#Y%s#P#{BroadMsg_YanWangGuMu_03}#G%s#P#{BroadMsg_YanWangGuMu_04}#W#{_INFOUSR%s}#P#{BroadMsg_YanWangGuMu_05}", namMonster, namScene, namHuman );
		else		
			message = format("#G%s#P#{BroadMsg_06}#W#{_INFOUSR%s}#P#{BroadMsg_07}#Y%s#P#{BroadMsg_08}#Y%s#P#{BroadMsg_09}#W#{_INFOUSR%s}#P#{BroadMsg_10}",namScene, namHuman, namMonster, namMonster, namHuman );
		end
		--PrintStr(message)
		--È«Çò¹«¸æ
		AddGlobalCountNews( sceneId, message )
	
	end
	---±¦²Ø¶´Îå²ã	
	if sceneId == 150 then
		
		local randMessage = random(3);

		if randMessage == 1 then
	   		message = format("#{BaoZang_MuBoTong_0}#W#{_INFOUSR%s}#P#{BaoZang_MuBoTong_1}", namHuman);
		elseif randMessage == 2 then		
			message = format("#{_INFOUSR%s}#P#{BaoZang_MuBoTong_2}", namHuman );
		else
			message = format("#{BaoZang_MuBoTong_3}#W#{_INFOUSR%s}#P#{BaoZang_MuBoTong_4}#{_INFOUSR%s}#{BaoZang_MuBoTong_5}", namHuman, namHuman );
		end
		--PrintStr(message)
		--È«Çò¹«¸æ
		AddGlobalCountNews( sceneId, message )

	end
	
	---ÑàÍõ¹ÅÄ¹
	if sceneId >= 159 and sceneId <= 167 then
	
		local randMessage = random(3);
				
		if randMessage == 1 then
	   		message = format("#{_INFOUSR%s}#Pcùng v¾i#Y%s#PtÕi#G%s#P#{BroadMsg_15}#Y%s#P#{BroadMsg_16}", namHuman, namMonster, namScene, namMonster);
		elseif randMessage == 2 then		
			message = format("#{_INFOUSR%s}#PtÕi#G%s#P#{BroadMsg_11}#Y%s¡£", namHuman, namScene, namMonster);
		else
			message = format("%s#P#{BroadMsg_12}#G%s#P#{BroadMsg_13}#W#{_INFOUSR%s}#P#{BroadMsg_14}", namMonster, namScene, namHuman);
		end
		
		--È«Çò¹«¸æ
		AddGlobalCountNews( sceneId, message )
	
	end
	

end
