--ÐÂµÄÔª±¦ÉÌµê
--2019-11-17 14:42:30 åÐÒ£×Ó
x888902_g_scriptId = 888902
--**********************************
-- ¼ì²é´ËËæÉíNPCµÄ¹¦ÄÜ
-- opÊÇÇëÇóÀà±ð£¬±ÈÈç1´ú±íÔª±¦Ïà¹ØµÄËæÉí²Ù×÷¡­¡­
--**********************************
function x888902_OpenYuanbaoShop( sceneId, selfId, targetId , shopA ,shopB )
	--=========±¦Ê¯Éý¼¶¿ªÊ¼=========
	if targetId == -53 then
		if shopA == nil then
			return
		end
		if shopA < 0 or shopA > 29 then
			return
		end
			
		local sussceisnot,condsbaoshi,baoshilist = x888902_sanbiaocheck( sceneId, selfId,shopA)
		if sussceisnot == 0 then
			return
		end
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, shopA )
			for i = 1,4 do
			--x888902_Tips( sceneId, selfId, ""..baoshilist[i] )
				UICommand_AddInt( sceneId, baoshilist[i])
			end		
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2016012298 )
		return
	end
	--=========±¦Ê¯Éý¼¶½áÊø=========
	if shopA > 10000 and shopB > 10000 then
		CallScriptFunction((800103), "OnSignalPetProcreateRegister", sceneId, selfId, targetId, shopA ,shopB )
		return
	end
	local bCheck = x888902_YuanbaoShopCheckOp(sceneId,selfId);
	if bCheck > 0 then
		BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:shopA "..shopA.." shopB "..shopB , 0);
		LuaFnRefreshNewShopMsg(sceneId,selfId,1,shopA,shopB,10)
		DispatchUICommand( sceneId, selfId, 1000000134 )
		return
	end
	

end
function x888902_Tips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x888902_YuanbaoShopCheckOp(sceneId,selfId)
	--µØ¸®
	if sceneId == 77 then 
		BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:trong Ð¸a phü không th¬ sØ døng trên ngß¶i chÑc nång", 0);
		return 0
	end
	--ÉúËÀÀÞÌ¨
	if sceneId == 410 then 
		BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:N½i ðây ð° không th¬ sØ døng trên ngß¶i chÑc nång", 0);
		return 0
	end
	--ÉÙÊÒÉ½
	if sceneId == 530 then 
		BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:N½i ðây ð° không th¬ sØ døng trên ngß¶i chÑc nång", 0);
		return 0
	end
	--×é¶Ó¸úËæ
	local selfHasTeamFlag = LuaFnHasTeam(sceneId, selfId);
	if selfHasTeamFlag and selfHasTeamFlag == 1 then
		local teamFollowFlag = IsTeamFollow(sceneId,selfId);
		local teamLeaderFlag = LuaFnIsTeamLeader(sceneId,selfId);
		if not teamLeaderFlag or not teamFollowFlag then
			return 0
		end
		if teamFollowFlag ~= 0 and teamLeaderFlag ~= 1 then
			return 0
		end
	end
	--Ë«ÈËÆï³Ë
	local selfHasDRideFlag = LuaFnGetDRideFlag(sceneId, selfId);
	if selfHasDRideFlag and selfHasDRideFlag == 1 then
		local selfIsDRideMountOwner = LuaFnIsDRideMountOwner(sceneId, selfId);
		if not selfIsDRideMountOwner or selfIsDRideMountOwner ~= 1 then
			--´¦ÓÚË«ÈËÆï³Ë×´Ì¬£¬ÇÒÊÇ±»¶¯µÄ£¬½»¸øÖ÷¶¯·½À´´¦Àí
			return 0
		end
	end
	--10¼¶ÒÔÉÏ
	local level = GetLevel(sceneId,selfId);
	if nil == level or level < 10 then
		BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:ChÑc nång này chï có cüa bÕn c¤p l¾n h½n ho£c b¢ng c¤p 10 trong lúc có th¬ sØ døng", 0);
		return 0
	else
		return 1
	end
	return 0
end

--±¦Ê¯Éý¼¶×°±¸¼ì²â
function x888902_sanbiaocheck( sceneId, selfId,Index)
	local ret = GetGemEmbededCount( sceneId, selfId, Index )
	if ret ~= 0 then
		local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)
		if materbagspace < 1 then
			x888902_NotifyTip( sceneId, selfId, "Cµt nguyên li®u vui lòng lßu mµt cái khoäng tr¯ng" )
			return 0,0,{0,0,0,0}
		end
	end
	local equipMaxGemCount = GetBagGemCount( sceneId, selfId, Index )
	local biaoshi = {0,0,0,0}
	local gemEmbededIdx = -1
	local jisu = 0
	if equipMaxGemCount > 0 then
		for i = 0,equipMaxGemCount-1 do
			gemEmbededIdx = GetGemEmbededType( sceneId, selfId, Index, i )
			jisu = jisu + 1
			if gemEmbededIdx > 0 then
				biaoshi[jisu] = gemEmbededIdx
			end
		end	
	end
	return 1,equipMaxGemCount,biaoshi	
end