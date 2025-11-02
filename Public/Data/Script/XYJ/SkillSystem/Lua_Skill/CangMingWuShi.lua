--½ğ³áôáÓğ
--²×äéÎåÊ½
--2019-9-21 12:58:46 åĞÒ£×Ó
--**********************************
--¼¼ÄÜ´¥·¢
--**********************************
function x808244_OnActive( sceneId, selfId, nSkillID )
	if GetMp(sceneId,selfId) < GetMaxMp(sceneId,selfId) * 0.05 then --·ÀÖ¹Ã»À¶ÈÔÈ»ÄÜÊ¹ÓÃ¼¼ÄÜµÄBUG
	    return
	end
	--»ñÈ¡¶ÔÏóĞÅÏ¢
	local targetId = LuaFnGetTargetObjID(sceneId, selfId)
    if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
        return
    end
	--¶ÔÏóÌõ¼ş¹ıÂË
	if GetHp( sceneId, selfId ) == 0  or GetHp( sceneId, targetId ) == 0 or selfId == targetId or (LuaFnUnitIsFriend(sceneId, selfId, targetId) == 1 ) then
		return
	end
	--¼ì²é½ğ³áôáÓğ×´Ì¬
	local nDarkID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 117)
	if nDarkID ~= 10155008 then
        x808244_MsgBox( sceneId, selfId, "#{AQJJ_160127_154}" ) 
        return
    end
	--´ã¶¾×´Ì¬¼ì²é
	local nDarkItemData = GetMissionData(sceneId,selfId,EQUIP_ANQI_DATA_1)
	if mod(nDarkItemData,10) == 0 then
		x808244_MsgBox( sceneId, selfId, "Các hÕ trang b¸ Kim Sí Linh Vû chßa tôi ğµc, không th¬ sØ døng Ám Khí liên kích" ) 
		return
	end
	--Æô¶¯¼¼ÄÜ

	if nSkillID == 120 then
		--Çå¿ÕÁ¬»÷ÎåÊ½µÄÀäÈ´Ê±¼ä
		for i = 204,208 do
			LuaFnSetSkillCoolDownByCoolDwonId(sceneId,selfId,i,0)
		end
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,756)
		EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId,1000000117)
		return
	end
	--Á¬»÷ÕĞÊ½Êı¾İ»ñÈ¡
	local nDarkData = GetMissionData(sceneId,selfId,EQUIP_ANQI_DATA_2);
	local nAttrType = {}
	for i = 1,5 do
		nAttrType[i] = mod(floor(nDarkData/(10 ^ (i - 1))),10)
	end
	local _,cuiduPersent = Lua_GetLYDarkStarAddDataInBag(Lua_GetLYDarkQual(sceneId,selfId))
	--²×äéÎåÊ½
	local nSkillIndex = {757,758,759,760}
	local nBasePersent = {10,12,15,20,30}
	if nSkillID >= 756 and nSkillID <= 760 then
		local nImpactIndex = nSkillID - 755
		--¹¥»÷ÊÍ·Å
		local nPersent = nBasePersent[nImpactIndex] + cuiduPersent
		nPersent = nPersent * 20
		local nType = nAttrType[nImpactIndex]
		if nType == 0 then
		   nType = 1
		end
		LuaFnSetCangMinWuShiDamage(sceneId,selfId,targetId,nType,nPersent);
		--x808244_MsgBox( sceneId, selfId, nType )
		--ÊÍ·Å¼¼ÄÜ
		if nSkillID ~= 760 then
			BeginUICommand(sceneId)
				UICommand_AddInt(sceneId,nSkillIndex[nImpactIndex])
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId,1000000117)
		end
		return
	end
end
--**********************************
--»ñÈ¡°µÆ÷ĞÇ¼¶
--**********************************
function Lua_GetLYDarkQual(sceneId,selfId)
	return floor(GetMissionData(sceneId,selfId,336)/10000000);
end
--**********************************
--½ğ³áôáÓğĞÇ¼¶Ó°Ïì
--**********************************
function Lua_GetLYDarkStarAddDataInBag(nStarNum)
	local skillPersent,cuiduPersent = 0,0
	if nStarNum ~= nil and nStarNum >= 1 and nStarNum <= 9 then
		local nDarkStarAdd = {1,2,3,4,10,20,30,50,50};
		skillPersent = nDarkStarAdd[nStarNum]
		cuiduPersent = nDarkStarAdd[nStarNum]
	end
	return skillPersent,cuiduPersent
end
--**********************************
--ÆÁÄ»ÖĞ¼äÌáÊ¾
--**********************************
function x808244_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

