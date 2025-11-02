--By.·Ù¾¡Ç¦»ª
--½ö¹©ÓéÀÖ½»Á÷
--½Å±¾ÄÚÈÝ:¾ÅÀè¼ÀÌ³
x196047_g_ScriptId = 196047
x196047_g_Jewelry1 = 20700047;
x196047_g_Jewelry2 = 20700049;
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x196047_OnDefaultEvent( sceneId, selfId,targetId )
	local MosDataID = GetMonsterDataID( sceneId, targetId );
	local Txt = "#{AZJL_120803_30}";
	local nNum = 1001;
	if MosDataID == 15701 then
		Txt = "#{AZJL_120803_39}"
		nNum = 1002;
	end
	BeginEvent(sceneId)
		AddText(sceneId,Txt)
		AddNumText( sceneId, x196047_g_ScriptId, "#{AZJL_120803_07}", 6, nNum )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x196047_OnEventRequest( sceneId, selfId, targetId, eventId )
	local MonsterName = GetName(sceneId, targetId);
	local MonsterRe;
	if MonsterName == "Càn Nguyên CØu Lê Tª Ðàn" then
		MonsterRe = 15702;
	elseif MonsterName == "CØu Lê Thßþng C± Tª Ðàn" then
		MonsterRe = 15703;
	elseif MonsterName == "Thái Khôn CØu Lê Tª Ðàn" then
		MonsterRe = 15704;
	elseif MonsterName == "Hoang Nh§t CØu Lê Tª Ðàn" then
		MonsterRe = 15705;
	elseif MonsterName == "C± Nguy®t CØu Lê Tª Ðàn" then
		MonsterRe = 15706;
	elseif MonsterName == "Tuy®t Tinh CØu Lê Tª Ðàn" then
		MonsterRe = 15707;
	elseif MonsterName == "Thß½ng Vân CØu Lê Tª Ðàn" then
		MonsterRe = 15708;
	end
	if not MonsterRe then return end
	local FjqhId = GetNumText();

	local CostNum = 10;
	local str1 = "#{AZJL_120803_34}"
	-- local str2 = "#{AZJL_120803_32}"
	local str3 = "#{AZJL_120803_37}"
	local str4 = "#{AZJL_120803_36}"
	if FjqhId == 1002 then
		CostNum = 50;
		str1 = "#{AZJL_120803_42}"
		-- str2 = "#{AZJL_120803_40}"
		str3 = "#{AZJL_120803_44}"
		str4 = "#{AZJL_120803_43}"
	end
	if LuaFnHasTeam(sceneId,selfId) ~= 1 then
		x196047_Box( sceneId,selfId,str1)
		return 
	end
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		x196047_Box( sceneId,selfId,"#{AZJL_120803_35}" )
		return 
	end
	if GetTeamSize(sceneId,selfId) ~= GetNearTeamCount(sceneId,selfId) then
		x196047_Box( sceneId,selfId,str4 )
		return 
	end
	local nCurNum1 = LuaFnGetAvailableItemCount(sceneId, selfId, x196047_g_Jewelry1)
	local nCurNum2 = LuaFnGetAvailableItemCount(sceneId, selfId, x196047_g_Jewelry2)
	
	if nCurNum1 + nCurNum2 < CostNum then
		x196047_Box( sceneId,selfId,str3 )
		return 
	end
	----ÕâÀïÓÃµ½±éÀú  ¼Ó¸öÊ±¼ä´Á ·ÀÎÞÁÄÖ®ÈË   5Ãë²ÅÄÜ²Ù×÷Ò»´Î
	local nTimer = LuaFnGetCurrentTime();
	local One = LuaFnGetNpcIntParameter( sceneId,targetId,1);
	if One >= nTimer then
		x196047_Box( sceneId,selfId,"vui lòng %d giây sau ðó lÕi ðªn thao tác!",One-nTimer )
		return 
	end
	LuaFnSetNpcIntParameter( sceneId,targetId,1,nTimer + 5);
	local nMonsterNum = GetMonsterCount(sceneId);
	if nMonsterNum > 0 then
		local MonsterId,MosDataID;
		for i = 0,nMonsterNum-1 do
			MonsterId = GetMonsterObjID(x261004_g_SceneID,i);
			MosDataID = GetMonsterDataID( x261004_g_SceneID, MonsterId );
			if MosDataID >= 15702 and MosDataID <= 15708 then
				local PosX, PosY = GetWorldPos( sceneId, MonsterId )
				local msg = format("%s tÕi %1.1f,%1.1f b¸ tri®u h°i ra ðây, vui lòng sau khi giªt lÕi ðªn tri®u h°i!",GetName(sceneId, MonsterId),PosX,PosY)
				x196047_Box( sceneId,selfId,msg )
				return 
			end
		end
	end
	local nDel;
	if nCurNum1 >= CostNum then
		nDel = LuaFnDelAvailableItem(sceneId,selfId,x196047_g_Jewelry1,CostNum);
	else
		if nCurNum1 > 0 then
			nDel = LuaFnDelAvailableItem(sceneId,selfId,x196047_g_Jewelry1,nCurNum1);
			if nDel == 1 then
				CostNum = CostNum - nCurNum1;
			else
				local msg = format("vui lòng ki¬m tra #{ITEM_%d} có hay không khóa!",x196047_g_Jewelry1)
				x196047_Box( sceneId,selfId,msg )
				return 
			end
		end
		nDel = LuaFnDelAvailableItem(sceneId,selfId,x196047_g_Jewelry2,CostNum);
	end
	if nDel == 1 then
		local PosX, PosY = GetWorldPos( sceneId, selfId )
		-----ÕâÀïÏÈ·ÖÁ½¸öËÀÍö½Å±¾°É  ±ÜÃâÈÕºóÒªÀ©Õ¹BOSS½Å±¾Ê±Í¬Ò»¸ö½Å±¾ºÅÐÂÔöÆðÀ´Âé·³
		local nObjId;
		if 15703 == MonsterRe then
			nObjId = LuaFnCreateMonster(sceneId, MonsterRe, PosX, PosY, 0, 0, 196046 )
		else
			nObjId = LuaFnCreateMonster(sceneId, MonsterRe, PosX, PosY, 0, 0, 196045 )
		end
		if nObjId and nObjId ~= -1 then
			local msg = format("ngß¶i ch½i %s tÕi huy«n häi [%1.1f,%1.1f]thành công tri®u h°i ra %s!",GetName(sceneId, selfId),PosX,PosY,GetName(sceneId, nObjId))
			BroadMsgByChatPipe(sceneId, selfId, msg, 4)
		end
			BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 1000 )	

		return
	else
		local msg = format("vui lòng ki¬m tra #{ITEM_%d} có hay không khóa!",x196047_g_Jewelry2)
		x196047_Box( sceneId,selfId,msg )
		return 
	end

end
function x196047_Box( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x196047_Box( sceneId, selfId, Box )
	local targetId = -1;
	BeginEvent( sceneId )
	AddText( sceneId, Box )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
