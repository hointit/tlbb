--BOSS MSG
--2019-11-5 16:50:48 åÐÒ£×Ó
x890058_g_scriptId = 890058
x890058_g_MissBoss = {8,9,10,11,12}
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x890058_OnDefaultEvent( sceneId, selfId, targetId )
	local mosetername = GetName( sceneId, targetId )
	local   PlayerX, PlayerZ = GetWorldPos( sceneId, targetId )
	local   mosterid = targetId
	if PlayerX ~= PlayerZ and PlayerZ ~= 48 then
		return 
	end
	if  GetUnitReputationID(sceneId,targetId,targetId) ~= 8 then
		BeginEvent( sceneId ) 
		   AddText( sceneId, "#GÐµi ngû cüa bÕn ðã b¡t ð¥u chiªn ð¤u , vui lòng không nên l£p lÕi quét quái!" )
		   EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return 
	end
	x890058_TipAllHuman(sceneId,format("%s Ðã xu¤t chiªn! Vui lòng c¦n th§n ðáp trä",mosetername))
	LuaFnSendSpecificImpactToUnit(sceneId, targetId, targetId, targetId, 152, 0)       
	SetUnitReputationID(sceneId, targetId, targetId, 28)
	DispatchUICommand(sceneId,selfId, 1000)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x890058_OnEventRequest( sceneId, selfId, targetId, eventId )
	
end

--**********************************
--ÌáÊ¾ËùÓÐ¸±±¾ÄÚÍæ¼Ò....
--**********************************
function x890058_TipAllHuman( sceneId, Str )
	local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanNum-1  do
		local PlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if LuaFnIsObjValid( sceneId, PlayerId ) == 1 and LuaFnIsCanDoScriptLogic( sceneId, PlayerId ) == 1 then
			BeginEvent(sceneId)
				AddText(sceneId, Str)
			EndEvent(sceneId)
			DispatchMissionTips(sceneId, PlayerId)
		end
	end
end

--**********************************
--BOSSËÀÍö....
--**********************************
function x890058_OnDie( sceneId, objId, killerId )

	local nObjType = GetCharacterType(sceneId, killerId);
	local nHumanId = killerId
	if nObjType then		
		if nObjType == 1 then
			nHumanId = killerId;
		elseif nObjType == 3 then
			nHumanId = GetPetCreator(sceneId, killerId);
		end
	end
	local namHuman	= LuaFnGetName( sceneId, nHumanId )
	local namMonster= LuaFnGetName( sceneId, objId )
	local namScene	= GetSceneName( sceneId )
	local nMonsterDataId = GetMonsterDataID( sceneId, objId)
	
	if killmosternum == nil then
		killmosternum = 3
	else
		killmosternum = killmosternum + 1
	end
	if killmosternum ~= nil and killmosternum <= 6 then
		CallScriptFunction(890057, "SetFubenTimer",sceneId, killmosternum,1)
	end 
	if killmosternum == 7 then
		killmosternum = nil
		LuaFnSetCopySceneData_Param(sceneId, 4, 1)
	end 
	local misid0 = GetMissionDataEx( sceneId, nHumanId, MD_DANRENFB_LINE ) * 5
	local nSceneData = {}
	for i = 1,getn(x890058_g_MissBoss) do
		nSceneData[i] = LuaFnGetCopySceneData_Param(sceneId, x890058_g_MissBoss[i])
--		local nLevelSub = LuaFnGetCopySceneData_Param(sceneId,31)
--		if x890058_g_BossID[nLevelSub][nSceneData[i]] == nMonsterDataId then
--		
--		end
	end
	
	if misid0 <= 25 then
		sort(nSceneData)
		if (nSceneData[5] > misid0 ) and (mod((nMonsterDataId + 1),5)== 0 ) then
			local nLevelData = floor(GetLevel( sceneId, nHumanId)/10)*10
			if nLevelData < 70 then
				nLevelData = 70
			elseif nLevelData > 120 then
				nLevelData = 120
			end
		end
	end
	
--	x890058_NotifyFailTips(sceneId,selfId,format("³É¹¦»÷°Ü%s£¬20Ãëºó%s½«³öÕ½£¬Çë×öºÃ×¼±¸£¡",namMonster,))
	local Wuxuexinde = GetMissionDataEx( sceneId, nHumanId, MD_DANRENFB_LINE )*5+5+GetMissionDataEx( sceneId, nHumanId, MD_DANRENFB_LINE )*5*LuaFnGetCopySceneData_Param(sceneId, 30)
	local Wuxuenum = GetMissionDataEx( sceneId, nHumanId, MD_LILIAN )
	SetMissionDataEx( sceneId, nHumanId,MD_LILIAN,Wuxuenum+Wuxuexinde )
	x890058_NotifyFailTips(sceneId,nHumanId,format("Các hÕ ðÕt ðßþc võ h÷c tâm ð¡c.",Wuxuexinde))
	--µô°üÉè¼Æ
	local dropitem = 0
	local nEnlargeNum = ((LuaFnGetCopySceneData_Param(sceneId, 30))*(GetMissionDataEx( sceneId, nHumanId, MD_DANRENFB_LINE ) + 1) * 360) + 1000
	local nDropNumber = 1
	if floor(nEnlargeNum/1000) >=50 then 
		nDropNumber =5 
	elseif floor(nEnlargeNum/1000) >=20 then 
		nDropNumber = 4
	elseif floor(nEnlargeNum/1000) >=9 then 
		nDropNumber = 3
	elseif floor(nEnlargeNum/1000) >=3 then 
		nDropNumber = 2	
	elseif floor(nEnlargeNum/1000) >=1 then 
		nDropNumber = 1	
	end 
	for i=1,nDropNumber do 
		AddMonsterDropItem( sceneId, objId, nHumanId, 38000529)	
	end
    if mod((nMonsterDataId - 16302),5) == 0 then
        if floor((nMonsterDataId - 16302)/5) > GetMissionDataEx( sceneId, nHumanId, MD_DANRENFB_LINE ) then
			SetMissionDataEx( sceneId, nHumanId,MD_DANRENFB_LINE,((misid0/5)+1) )
        end
    end
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x890058_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end