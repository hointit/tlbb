-- ¶İ¼×ÆæÊé
--20190512 Ìí¼ÓÍ¨Ìì·û¹‚

x330060_g_scriptId = 330060
x330060_g_ItemId = 30008121
x330060_g_ItemId_DJQS = 30008122 --Ìí¼ÓÍ¨Ìì·û¹‚
--ÒøÆ±
x330060_g_ItemId01 = 30000002
x330060_g_Yinpiao = 40002000
-- ÏŞÖÆÊ¹ÓÃ´«ËÍ¹¦ÄÜµÄ³¡¾°
x330060_g_NoChuangsongScn=
{
	151,	-- ¼àÓü
	125,	-- ¼àÓü
	540,	-- ¼àÓü
	184,	-- ¼àÓü
	410,	-- ¼àÓü
	544,	-- ¼àÓü
	545,	-- ¼àÓü
	546,	-- ¼àÓü
	547,	-- ¼àÓü
	548,	-- ¼àÓü
	181,	-- ¼àÓü
	433,	-- ¼àÓü
	593,	-- ¼àÓü
	564,	-- ¼àÓü
	581,	-- ¼àÓü
	582,	-- ¼àÓü
	583,	-- ¼àÓü
	584,	-- ¼àÓü
	585,	-- ¼àÓü
	571,	-- ¼àÓü
	128,	-- ¼àÓü
	43,	-- ¼àÓü
	561,
	562,
	599		-- ¼àÓü
}

-- ÏŞÖÆÊ¹ÓÃ³¹µØ·û¹‚¶¨Î»µÄ³¡¾°
x330060_g_UselessScn=
{
	125,	-- »ªÉ½
	540,	-- »ªÉ½
	184,	  -- ¾º¼¼³¡
	410,	  -- ¾º¼¼³¡
	544,	  -- ¾º¼¼³¡
	545,	  -- ¾º¼¼³¡
	546,	  -- ¾º¼¼³¡	
	547,  -- ¾º¼¼³¡
	548,  -- ¾º¼¼³¡
	414,  -- ¾º¼¼³¡
	181,  -- ¾º¼¼³¡
	433,  -- ¾º¼¼³¡
	593,  -- ¾º¼¼³¡
	564,  -- ¾º¼¼³¡
	581,  -- Í¨ÌìËş1
	582,  -- Í¨ÌìËş2
	583,  -- Í¨ÌìËş3
	584,  -- Í¨ÌìËş4
	585,  -- Í¨ÌìËş5
	517,  -- ¾º¼¼³¡
	128,  -- ¾º¼¼³¡
	43,  -- ¾º¼¼³¡
	561,
	562,
	599,	 -- ¼àÓü
    317, -- Õù°ÔÈü
    180, --·ï»ËÕ½³¡
    191, --·ï»Ë¹Å³Ç
}


--½ûÖ¹´«ËÍµ½Ä³Ğ©³¡¾°µÄµÈ¼¶ÏŞÖÆ....
x330060_g_LimitTransScene =
{
	{423,90},	--»ğÑæÉ½
	{581,90},	--»ğÑæÉ½
	{582,90},	--»ğÑæÉ½
	{583,90},	--»ğÑæÉ½
	{584,90},	--»ğÑæÉ½
	{585,90},	--»ğÑæÉ½
	{519,90},	--»ğÑæ¹È
	{424,90},	--¸ß²ı
	{520,90},	--¸ß²ıÃÔ¹¬
	{425,90},	--ËşÀïÄ¾
	{427,90},	--Ëş¿ËÀ­Âê¸É
	{186,75},	--Â¥À¼
	{517,150},	--Â¥À¼
	{128,150},	--Â¥À¼
	{43,150},	--Â¥À¼
	{431,90},       --´óÍğ
	{432,90},       --º¹ÑªÁë
	{546,200},       --º¹ÑªÁë
}

x330060_g_Impact_NotTransportList = { 5929 } -- ½ûÖ¹´«ËÍµÄImpact
x330060_g_TalkInfo_NotTransportList = { "#{GodFire_Info_062}" } -- ½ûÖ¹´«ËÍµÄImpactÌáÊ¾ĞÅÏ¢
--È±Ê¡³¡¾°,½öÏÔÊ¾ĞèÒª
x330060_g_DefaultScn=
{
	{"#{DJTS_110509_34}",401,223,225},	--ÇØ»ÊµØ¹¬¶ş²ã
	{"#{DJTS_110509_35}",538,31,33},	--ÇØ»ÊµØ¹¬ËÄ²ã
	{"#{DJTS_110509_36}",161,13,25},	--ÑàÍõ¹ÅÄ¹Èı²ã
	{"#{DJTS_110509_37}",165,25,108},	--ÑàÍõ¹ÅÄ¹Æß²ã
}
--**********************************
-- ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x330060_OnDefaultEvent( sceneId, selfId, nItemIndex )
	
end

function x330060_IsSkillLikeScript( sceneId, selfId )
	return 1	 --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

function x330060_CancelImpacts( sceneId, selfId )
	return 0	 --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0.
end

function x330060_OnDeplete( sceneId, selfId )
	return 1
end

--**********************************
-- 
--**********************************
function x330060_OnConditionCheck( sceneId, selfId , idid)

	local	bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	
	-- ÅĞ¶ÏÕâ¸öÎïÆ·ÊÇ²»ÊÇÒÑ¾­¶¨Î»
	local nItemID = GetItemTableIndexByIndex(sceneId, selfId, bagId) 
	if nItemID ~= x330060_g_ItemId and nItemID ~= x330060_g_ItemId_DJQS then
		return 0
	end
	--¼ì²âÎïÆ·ÊÇ·ñ¼ÓËø
	if LuaFnLockCheck( sceneId, selfId, bagId, 0 ) < 0 then
		return 0
	end

	--¼ì²âImpact×´Ì¬×¤ÁôĞ§¹û
	for i, ImpactId in x330060_g_Impact_NotTransportList do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactId) ~= 0 then
			BeginEvent(sceneId)			
				AddText(sceneId, x330060_g_TalkInfo_NotTransportList[i]);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
			return 0
		end
	end

	--¼ì²âÄ¿±ê³¡¾°ÊÇ·ñÏŞÖÆµÈ¼¶....
	for _, tmp in x330060_g_LimitTransScene do
		if ( (tmp[1] == nTarSceneId) and (GetLevel(sceneId, selfId) < tmp[2]) ) then
			local szMsg = format("Bän Ğ° này c¥n %d c¤p tr· lên có th¬ ği vào", tmp[2])
			x330060_MsgBox( sceneId, selfId, szMsg)
			return 0
		end
	end
        local myusepos = GetMissionDataEx(sceneId,selfId,MD_ZDFS_Y)
	if myusepos < 1 or myusepos > 15 then
		--x330060_MsgBox( sceneId, selfId, "ÄúµÄ²ßµØ·û×­ÒÑ¾­Ëğ»µ£¬ÎŞ·¨Ê¹ÓÃÁË" )
		return 0
	end
	-- 1£¬¼ì²âÕâ¸öÎïÆ·ÊÇ²»ÊÇÓĞ¼ÇÂ¼µÄÊı¾İÁË£¬
	-- ĞèÒª¼ÇÂ¼µÄÊı¾İÊÇ£¬Ê¹ÓÃ´ÎÊı£¬¶¨Î»³¡¾°Id£¬ÒÔ¼°×ø±ê
	local nCount = mod(GetMissionData(sceneId,selfId,MD_ZDFS_SCENE ),100)
    local ScenePosData = x330060_ReadTxt( sceneId, selfId)
	local mydata = tonumber(ScenePosData[myusepos])
	-- Ö´ĞĞ´«ËÍ
	local nTarSceneId = mod(mydata,1000)
	local nPointX = floor((mod(mydata,(10^6)))/10^3)
	local nPointZ = floor(mydata/(10^6))
	if nPointX==0 and nPointZ==0 and myusepos >= 1 and myusepos <= 4 then
		nTarSceneId = x330060_g_DefaultScn[myusepos][2]
		nPointX	= x330060_g_DefaultScn[myusepos][3]
		nPointZ	= x330060_g_DefaultScn[myusepos][4]
	end
	if  nPointX==0 and nPointZ==0  then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_31}" )
		return 0
	end

	return 1
end
--**********************************
--¿Í»§¶Ë»Øµ÷
--**********************************
function x330060_CallMe( sceneId, selfId, nItemIndex, PlayerGuid)	
--	AddGlobalCountNews(sceneId,"PlayerGuid "..PlayerGuid);
	--¼ì²âÕâ¸öÍæ¼ÒÊÇ²»ÊÇÄÜ¹»Ê¹ÓÃ³¹µØ·û¹‚¶¨Î»
	--ÅĞ¶Ïµ±Ç°×´Ì¬ÊÇ·ñ¿ÉÊ¹ÓÃ¶¨Î»·û
	if IsHaveMission( sceneId, selfId, 4021 ) > 0 then
		x330060_MsgBox( sceneId, selfId, "BÕn thuµc vào trÕng thái không cho phép v§n chuy¬n, không th¬ v§n chuy¬n!" )
		return 0
	end

	--¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓĞ¡°ÒøÆ±¡±Õâ¸ö¶«Î÷£¬ÓĞ¾Í²»ÄÜÊ¹ÓÃÕâÀïµÄ¹¦ÄÜ
	if GetItemCount(sceneId, selfId, x330060_g_Yinpiao) >= 1  then
		x330060_MsgBox(sceneId, selfId, "#{JXPVP_170814_210}")
		return 0
	end
	
	--¼ì²âÍæ¼ÒÊÇ²»ÊÇ´¦ÓÚ²»ÔÊĞí´«ËÍµÄ³¡¾°£¬±ÈÈç¼àÓü
	for _, tmp in x330060_g_NoChuangsongScn do
		if tmp == sceneId then
			x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_44}" )
			return 0
		end
	end
	
	-- ¼ì²âÍæ¼ÒÊÇ²»ÊÇ´¦ÓÚ°ÚÌ¯×´Ì¬£¬
	if LuaFnIsStalling(sceneId, selfId) == 1  then
		x330060_MsgBox( sceneId, selfId, "#{JXPVP_170814_208}" )
		return 0
	end
	
	-- ´¦ÓÚ×é¶Ó¸úËæ×´Ì¬ÏÂ£¬²»ÄÜ´«ËÍ
	if IsTeamFollow(sceneId, selfId) == 1  then
		x330060_MsgBox( sceneId, selfId, "#{JXPVP_170814_207}" )
		return 0
	end
	
	-- [ QUFEI 2007-08-23 20:50 UPDATE BugID 23699 ]
	-- ´¦ÓÚÊ¹ÓÃ½»Í¨¹¤¾ß×´Ì¬ÏÂ£¬²»ÄÜ´«ËÍ
	local inbus = LuaFnGetBusPassengerIDIsInBus(sceneId, selfId)
	if inbus == 1 then
		x330060_MsgBox( sceneId, selfId, "BÕn thuµc vào trÕng thái không th¬ sØ døng v§n chuy¬n tình hu¯ng, không th¬ sØ døng ğÕo cø v§n chuy¬n!" )
		return 0
	end
	
	--¼ì²âImpact×´Ì¬×¤ÁôĞ§¹û
	for i, ImpactId in x330060_g_Impact_NotTransportList do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactId) ~= 0 then
			BeginEvent(sceneId)			
				AddText(sceneId, x330060_g_TalkInfo_NotTransportList[i]);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
			return 0
		end
	end
	
	-- ¿´PlayerGuid ÊÇ²»ÊÇ¶ÓÎéÖĞµÄÈË£¬È»ºóÔÙ¿´Ê±¼äÊÇ²»ÊÇ¹ıÆÚ£¬±ğµÄÒ²Ã»ÓĞÊ²Ã´ÄÜ¼ì²éµÄÁË
	local Time = GetMissionDataEx(sceneId,selfId,MD_ZDFS_TIME)
	local nTarSceneId = floor(GetMissionData(sceneId,selfId,MD_ZDFS_SCENE)/100)
	local posdata = GetMissionDataEx(sceneId,selfId,MD_ZDFS_X)
	local x = mod(posdata,10^3)
	local z = floor(mod(posdata,10^6)/(10^3))
	
	--¼ì²âÄ¿±ê³¡¾°ÊÇ·ñÏŞÖÆµÈ¼¶....
	for _, tmp in x330060_g_LimitTransScene do
		if ( (tmp[1] == nTarSceneId) and (GetLevel(sceneId, selfId) < tmp[2]) ) then
			local szMsg = format("Bän Ğ° này c¥n %d c¤p tr· lên có th¬ ği vào", tmp[2])
			x330060_MsgBox( sceneId, selfId, szMsg)
			return 0
		end
	end
	
	if LuaFnGetCurrentTime() - Time < 30  then
		CallScriptFunction((400900), "TransferFunc",sceneId, selfId, nTarSceneId, x, z)
	end

	SetMissionDataEx(sceneId,selfId,MD_ZDFS_TIME,0)
	SetMissionData(sceneId,selfId,MD_ZDFS_SCENE,mod(GetMissionData(sceneId,selfId,MD_ZDFS_SCENE),100))
	SetMissionDataEx(sceneId,selfId,MD_ZDFS_X,0)
	
end

--**********************************
--¼¤»îÎïÆ·
--**********************************
function x330060_OnActivateOnce( sceneId, selfId )
	local bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	if bagId < 0  then
		return 0
	end
	x330060_PlayerGoto( sceneId, selfId, bagId )
end

--**********************************
-- ´ò¿ª³¹µ×·û
--**********************************
function x330060_Ce_DifuCs( sceneId, selfId,bagpos,nSign)
    local ScenePosData = x330060_ReadTxt( sceneId, selfId)
    local ScenePos = ""
	local nIndex = 0
	local sceneName = ""
    for i = 1,15 do
		nIndex =	tonumber(ScenePosData[i])
		ScenePos = ScenePos..format("%06d",floor(mod(nIndex,10^9)/(10^3)))
		if nIndex > 0 then
			sceneName = sceneName..GetSceneName(mod(nIndex,(10^3))).."|"
		else
			sceneName = sceneName.."|"
		end
	end
	if ScenePos == nil or ScenePos == "" then
		ScenePos = strrep("0",90)
	end
	if sceneName == nil or sceneName == "" then
		sceneName = strrep("|",15)
	end
	nIndex =	mod(GetMissionData(sceneId,selfId,MD_ZDFS_SCENE),100)
	BeginUICommand(sceneId)
	    if nSign ~= nil and nSign == 1 then
			UICommand_AddInt(sceneId,0)
			UICommand_AddInt(sceneId,bagpos)
		elseif nSign ~= nil and nSign == 2 then
			UICommand_AddInt(sceneId,1)
			UICommand_AddInt(sceneId,bagpos-1)
		elseif nSign ~= nil and nSign == 3 then
			UICommand_AddInt(sceneId,2)
			UICommand_AddInt(sceneId,bagpos-1)
		end
		UICommand_AddInt(sceneId,nIndex)
		UICommand_AddString(sceneId,ScenePos)
		UICommand_AddString(sceneId,sceneName)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1122361)
end

--**********************************
-- ÉèÖÃ¶¨Î»µã
--**********************************
function x330060_SetPosition( sceneId, selfId,bagpos,bagitempos)
	if bagpos == nil or bagpos < 0 or bagpos > 29 then
		return
	end
	if bagitempos == nil or bagitempos < 0 or bagitempos > 14 then
		return
	end

	if LuaFnGetSceneType( sceneId ) == 1 or LuaFnGetSceneType( sceneId ) == 4 then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_43}" )
		return 0
	end
	for _, tmp in x330060_g_UselessScn do
		if tmp == sceneId then
			x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_33}" )
			return 0
		end
	end

	-- 0£¬ÎïÆ·°²È«ĞÔ¼ì²é
	-- ÏÈ¼ì²âÕâ¸ö bagpos µÄÎïÆ·ÊÇ²»ÊÇºÍµ±Ç°µÄ¶ÔÓ¦£¬
	local nItemID = GetItemTableIndexByIndex(sceneId, selfId, bagpos)
	if nItemID ~= x330060_g_ItemId and nItemID ~= x330060_g_ItemId_DJQS then
		x330060_MsgBox( sceneId, selfId, "Túi ğ° nµi bµ l²i" )
		return
	end
	
	--¼ì²âÎïÆ·ÊÇ·ñ¼ÓËø
	if LuaFnLockCheck( sceneId, selfId, bagpos, 0 ) < 0 then
		x330060_MsgBox( sceneId, selfId, "V§t ph¦m này ğã b¸ khóa!" )
		return 0
	end

	local x,z = GetWorldPos(sceneId, selfId)
	x,z = floor(x),floor(z)

	local myGuid = LuaFnGetGUID( sceneId, selfId)
	local nFinalDATA = ""
	local handle = openfile("./XYD_DataBase/DingWei/DW"..tostring(myGuid )..".txt", "r")
	if nil ~= handle then
		for i=1, 15 do
			local line=read(handle, "*l")
			if line==nil then
				line=0
			end

			if i == bagitempos+1 then 
				line	= tonumber(sceneId+x*10^3+z*10^6)	
			end	
			nFinalDATA = nFinalDATA..line.."\n"
		end
		closefile(handle)
	end
	local handle = openfile("./XYD_DataBase/DingWei/DW"..tostring(myGuid )..".txt", "wb")
	if nil ~= handle  then
	   write(handle,tostring(nFinalDATA))
	   closefile(handle)
	end
	if nItemID == x330060_g_ItemId then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_50}")
	elseif nItemID == x330060_g_ItemId_DJQS then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_45}")
	end
end
--**********************************
--Ê¹ÓÃ¶İ¼×Êõ
--**********************************
function x330060_SetUISelIdx( sceneId, selfId,bagpos,bagitempos)
	if bagpos == nil or bagpos < 0 or bagpos > 29 then
		return
	end
	if bagitempos == nil or bagitempos < 0 or bagitempos > 14 then
		return
	end

	-- 0£¬ÎïÆ·°²È«ĞÔ¼ì²é
	-- ÏÈ¼ì²âÕâ¸ö nItemIndex µÄÎïÆ·ÊÇ²»ÊÇºÍµ±Ç°µÄ¶ÔÓ¦
	local nItemID = GetItemTableIndexByIndex(sceneId, selfId, bagpos) 
	if  nItemID ~= x330060_g_ItemId and nItemID ~= x330060_g_ItemId_DJQS then
		return
	end

	-- ´¦ÓÚ×é¶Ó¸úËæ×´Ì¬ÏÂ£¬²»ÄÜ´«ËÍ
	if IsTeamFollow(sceneId, selfId) == 1  then
		--return 0
	end
	
	--ÅĞ¶Ïµ±Ç°×´Ì¬ÊÇ·ñ¿ÉÊ¹ÓÃ¶¨Î»·û
	if IsHaveMission( sceneId, selfId, 4021 ) > 0 then
		return 0
	end

	--¼ì²âÎïÆ·ÊÇ·ñ¼ÓËø
	if LuaFnLockCheck( sceneId, selfId, bagpos, 0 ) < 0 then
		return 0
	end

	--¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓĞ¡°ÒøÆ±¡±Õâ¸ö¶«Î÷£¬ÓĞ¾Í²»ÄÜÊ¹ÓÃÕâÀïµÄ¹¦ÄÜ
	if GetItemCount(sceneId, selfId, x330060_g_Yinpiao) >= 1  then
		return 0
	end
	
	--¼ì²âÍæ¼ÒÊÇ²»ÊÇ´¦ÓÚ²»ÔÊĞí´«ËÍµÄ³¡¾°£¬±ÈÈç¼àÓü
	for _, tmp in x330060_g_NoChuangsongScn do
		if tmp == sceneId then
			return 0
		end
	end
	
	-- ¼ì²âÍæ¼ÒÊÇ²»ÊÇ´¦ÓÚ°ÚÌ¯×´Ì¬£¬
	if LuaFnIsStalling(sceneId, selfId) == 1  then
		return 0
	end
	
	--¼ì²âImpact×´Ì¬×¤ÁôĞ§¹û
	for i, ImpactId in x330060_g_Impact_NotTransportList do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactId) ~= 0 then
			BeginEvent(sceneId)			
				AddText(sceneId, x330060_g_TalkInfo_NotTransportList[i]);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
			return 0
		end
	end
	SetMissionDataEx(sceneId,selfId,MD_ZDFS_Y,bagitempos+1)	
end
--**********************************
-- Íæ¼Ò×Ô¼ºµÄ´«ËÍ
--**********************************
function x330060_PlayerGoto( sceneId, selfId, nItemIndex )
	-- 0£¬ÎïÆ·°²È«ĞÔ¼ì²é
	-- ÏÈ¼ì²âÕâ¸ö nItemIndex µÄÎïÆ·ÊÇ²»ÊÇºÍµ±Ç°µÄ¶ÔÓ¦£¬
	local myusepos = GetMissionDataEx(sceneId,selfId,MD_ZDFS_Y)
	if myusepos < 1 or myusepos > 15 then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_39}" )
		return 0
	end
	local nItemID = GetItemTableIndexByIndex(sceneId, selfId, nItemIndex)
	if nItemID ~= x330060_g_ItemId and nItemID ~= x330060_g_ItemId_DJQS then
		x330060_MsgBox( sceneId, selfId, "Túi ğ° nµi bµ l²i" )
		return
	end

	-- ´¦ÓÚ×é¶Ó¸úËæ×´Ì¬ÏÂ£¬²»ÄÜ´«ËÍ
	if IsTeamFollow(sceneId, selfId) == 1 and nItemID ~= x330060_g_ItemId_DJQS then
		x330060_MsgBox( sceneId, selfId, "#{JXPVP_170814_207}" )
		return 0
	end
	
	--ÅĞ¶Ïµ±Ç°×´Ì¬ÊÇ·ñ¿ÉÊ¹ÓÃ¶¨Î»·û
	if IsHaveMission( sceneId, selfId, 4021 ) > 0 then
		x330060_MsgBox( sceneId, selfId, "BÕn thuµc vào trÕng thái không cho phép v§n chuy¬n, không th¬ v§n chuy¬n!" )
		return 0
	end

	--¼ì²âÎïÆ·ÊÇ·ñ¼ÓËø
	if LuaFnLockCheck( sceneId, selfId, nItemIndex, 0 ) < 0 then
		x330060_MsgBox( sceneId, selfId, "V§t ph¦m này ğã b¸ khóa!" )
		return 0
	end

	--¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓĞ¡°ÒøÆ±¡±Õâ¸ö¶«Î÷£¬ÓĞ¾Í²»ÄÜÊ¹ÓÃÕâÀïµÄ¹¦ÄÜ
	if GetItemCount(sceneId, selfId, x330060_g_Yinpiao) >= 1  then
		x330060_MsgBox(sceneId, selfId, "#{JXPVP_170814_210}")
		return 0
	end
	
	--¼ì²âÍæ¼ÒÊÇ²»ÊÇ´¦ÓÚ²»ÔÊĞí´«ËÍµÄ³¡¾°£¬±ÈÈç¼àÓü
	for _, tmp in x330060_g_NoChuangsongScn do
		if tmp == sceneId then
			x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_44}" )
			return 0
		end
	end
	
	-- ¼ì²âÍæ¼ÒÊÇ²»ÊÇ´¦ÓÚ°ÚÌ¯×´Ì¬£¬
	if LuaFnIsStalling(sceneId, selfId) == 1  then
		x330060_MsgBox( sceneId, selfId, "#{JXPVP_170814_208}" )
		return 0
	end
	
	--¼ì²âImpact×´Ì¬×¤ÁôĞ§¹û
	for i, ImpactId in x330060_g_Impact_NotTransportList do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactId) ~= 0 then
			BeginEvent(sceneId)			
				AddText(sceneId, x330060_g_TalkInfo_NotTransportList[i]);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
			return 0
		end
	end
	
	-- 1£¬¼ì²âÕâ¸öÎïÆ·ÊÇ²»ÊÇÓĞ¼ÇÂ¼µÄÊı¾İÁË£¬
	-- ĞèÒª¼ÇÂ¼µÄÊı¾İÊÇ£¬Ê¹ÓÃ´ÎÊı£¬¶¨Î»³¡¾°Id£¬ÒÔ¼°×ø±ê
    local ScenePosData=x330060_ReadTxt( sceneId, selfId)
	local nCount = mod(GetMissionData(sceneId,selfId,MD_ZDFS_SCENE),100)
	local mydata = tonumber(ScenePosData[myusepos])
	-- Ö´ĞĞ´«ËÍ
	local nTarSceneId = mod(mydata,1000)
	local nPointX = floor((mod(mydata,(10^6)))/10^3)
	local nPointZ = floor(mydata/(10^6))
	if nPointX==0 and nPointZ==0 and myusepos >= 1 and myusepos <= 4 then
	nTarSceneId = x330060_g_DefaultScn[myusepos][2]
	nPointX	= x330060_g_DefaultScn[myusepos][3]
	nPointZ	= x330060_g_DefaultScn[myusepos][4]
	end
	if  nPointX==0 and nPointZ==0  then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_31}" )
		return
	end
	if nCount >= 20 then  --[20190110]xyzĞŞÕı£¬°´ÕÕ¹æ»®£¬Éè¶¨20Îª¼Ñ
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_51}" )
		return 
	end
	-- ¼ì²éÄ¿±ê³¡¾°ÊÇ²»ÊÇÄÜ¹»µ½´ï
	if sceneId ~= nTarSceneId then
		if IsCanNewWorld( sceneId, selfId, nTarSceneId, nPointX, nPointZ ) ~= 1 then
			x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_39}" )
			return 0
		end
	end
	SetMissionData(sceneId,selfId,MD_ZDFS_SCENE,nCount+1 )
	SetMissionDataEx(sceneId,selfId,MD_ZDFS_Y,0)
	--¸½½üÍæ¼ÒÉè¼Æ
	local nTeamCount = GetNearTeamCount(sceneId,selfId)
	local selfGuid = LuaFnGetGUID(sceneId,selfId)
	local nTarSceneName = GetSceneName(nTarSceneId)
	if nTeamCount > 0  then
		if nItemID == x330060_g_ItemId_DJQS then --¶İ¼×ÆæÊé²ÅÄÜ´«ËÍ
--			if LuaFnIsTeamLeader( sceneId, selfId ) == 1 then --¶Ó³¤²Å¿ÉÒÔ
				for i=0, nTeamCount-1  do
					local nPlayerId = GetNearTeamMember(sceneId,selfId, i)
					if nPlayerId ~= selfId and LuaFnIsCharacterLiving(sceneId, nPlayerId) == 1 then
						-- ¸øÕâ¸öÍæ¼Ò·¢ËÍÒ»¸ö´«ËÍÑûÇë
						local str = "Ğ°ng ğµi cüa ngß½i" .. GetName(sceneId, selfId) .. "SØ døng Thông Thiên Phù løc, v« t¾i" .. nTarSceneName .. "Ngß½i cûng mu¯n ği theo cùng nhau v§n chuy¬n? Chú ı: Vßşt quá 20 giây nhßng chßa quyªt ğ¸nh ğem hüy bö v§n chuy¬n."
						BeginUICommand(sceneId)
							UICommand_AddInt(sceneId,x330060_g_scriptId);
							UICommand_AddInt(sceneId,nItemIndex)
							UICommand_AddInt(sceneId,selfGuid)
							UICommand_AddString(sceneId,"CallMe");
							UICommand_AddString(sceneId,str);
						EndUICommand(sceneId)
						DispatchUICommand(sceneId,nPlayerId, 1009)
						-- Í¬Ê±°ÑÕâĞ©ÖØÒªÊı¾İ¼ÇÂ¼µ½MissionDataÖĞ
						SetMissionDataEx(sceneId,nPlayerId,MD_ZDFS_TIME,	LuaFnGetCurrentTime())
						SetMissionData(sceneId,nPlayerId,MD_ZDFS_SCENE,mod(GetMissionData(sceneId,nPlayerId,MD_ZDFS_SCENE),100)+nTarSceneId*100)
						SetMissionDataEx(sceneId,nPlayerId,MD_ZDFS_X,	nPointX+nPointZ*10^3)
					end
				end
--			end
		end
	end

	-- ´«ËÍ×Ô¼º
	CallScriptFunction((400900), "TransferFunc",sceneId, selfId, nTarSceneId, nPointX, nPointZ)

end

--**********************************
-- ¶İ¼×ÊéÔö¼Ó·ûÖä
--**********************************
function x330060_AddFuZhou( sceneId, selfId,bagpos)
	if bagpos == nil or bagpos < 0 or bagpos > 29 then
		return
	end
	if LuaFnGetSceneType( sceneId ) == 1 or LuaFnGetSceneType( sceneId ) == 4 then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_43}" )
		return 0
	end
	for _, tmp in x330060_g_UselessScn do
		if tmp == sceneId then
			x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_33}" )
			return 0
		end
	end

	-- 0£¬ÎïÆ·°²È«ĞÔ¼ì²é
	-- ÏÈ¼ì²âÕâ¸ö bagpos µÄÎïÆ·ÊÇ²»ÊÇºÍµ±Ç°µÄ¶ÔÓ¦£¬
	local nItemID = GetItemTableIndexByIndex(sceneId, selfId, bagpos)
	if nItemID ~= x330060_g_ItemId and nItemID ~= x330060_g_ItemId_DJQS then
		x330060_MsgBox( sceneId, selfId, "Túi ğ° nµi bµ l²i" )
		return
	end
	
	--¼ì²âÎïÆ·ÊÇ·ñ¼ÓËø
	if LuaFnLockCheck( sceneId, selfId, bagpos, 0 ) < 0 then
		x330060_MsgBox( sceneId, selfId, "V§t ph¦m này ğã b¸ khóa!" )
		return 0
	end
	local nHaveNum = LuaFnGetAvailableItemCount(sceneId, selfId, 30008123)
	if nHaveNum < 1 then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,30008123,1,1);
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_28}" )
		return
	end
	local nCount = mod(GetMissionData(sceneId,selfId, MD_ZDFS_SCENE ),100)
	if nCount == 0 then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_29}" )
		return 0
	end
	if LuaFnDelAvailableItem(sceneId,selfId,30008123,1) ~= 1 then
		x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_28}" )
		return 
	end
	nCount = nCount - 20
	if nCount < 0 then
		nCount = 0
	end
	SetMissionData(sceneId,selfId, MD_ZDFS_SCENE,nCount )
	x330060_Ce_DifuCs( sceneId, selfId,bagpos,1)
	x330060_MsgBox( sceneId, selfId, "#{DJTS_110509_30}" )
end
--**********************************
-- ¶İ¼×ÊéÊı¾İ¿â
--**********************************
function x330060_ReadTxt( sceneId, selfId)
	local nGUID = LuaFnGetGUID( sceneId, selfId)
	local ScenePosData={}
	local handle = openfile("./XYD_DataBase/DingWei/DW"..tostring(nGUID)..".txt", "r")
    if nil ~= handle then
		for i=1, 15 do
			local nLineData = read(handle, "*l")
			if nLineData == nil then
				nLineData = 0
			end
			ScenePosData[i]=tonumber(nLineData)				
		end
		closefile(handle)
    else
        local nData =""
        for j =1,15 do 
            nData = nData.."0".."\n"
            ScenePosData[j]=0
        end
        local handle = openfile("./XYD_DataBase/DingWei/DW"..tostring(nGUID)..".txt", "wb")
        if nil ~= handle  then
			write(handle,nData)
			closefile(handle)
        end		
    end
	return ScenePosData
end
--**********************************
-- ÆÁÄ»ÖĞ¼äÌáÊ¾
--**********************************
function x330060_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
