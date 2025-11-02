--**********************************
-- ÕæÔªÏµÍ³
-- åĞÒ£×Ó FOR XYJ
-- QQ 857904341
--**********************************
x990022_g_scriptId = 990022
x990022_g_sitem1 = {}
x990022_g_sitem1[38000377] 	= 	{1,100}
x990022_g_sitem1[38000378] 	= 	{1,100}
x990022_g_sitem1[38000379] 	= 	{1,500}
x990022_g_sitem1[38000380] 	= 	{1,500}
x990022_g_sitem1[38000381] 	=	{1,2500}
x990022_g_sitem1[38000381] 	=	{1,2500}

x990022_g_sitem1[38000396] 	= 	{1,100}
x990022_g_sitem1[38000397] 	= 	{1,500}
x990022_g_sitem1[38000398] 	=	{1,2500}
x990022_g_sitem1[38000399]	=	{2,200}
x990022_g_sitem1[38000400]	= 	{2,2000}
x990022_g_sitem1[38000401]	= 	{2,20000}

--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x990022_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ¡£
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷¡£
--**********************************
function x990022_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ¡£
--**********************************
function x990022_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0¡£
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--**********************************
function x990022_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	local	bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	
	if x990022_g_sitem1[itemTblIndex] == nil then
		x990022_ShowNotice( sceneId, selfId,"V§t ph¦m nµi bµ l²i")
		return 0
	end

	if LuaFnLockCheck( sceneId, selfId, bagId, 0 ) < 0 then
		return 0
	end		
	return 1; --²»ĞèÒªÈÎºÎÌõ¼ş£¬²¢ÇÒÊ¼ÖÕ·µ»Ø1¡£
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜÏûºÄµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--×¢Òâ£ºÕâ²»¹â¸ºÔğÏûºÄµÄ¼ì²âÒ²¸ºÔğÏûºÄµÄÖ´ĞĞ¡£
--**********************************
function x990022_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 0;
end

--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©¡£
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x990022_OnActivateOnce( sceneId, selfId )
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	local	bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )	
	if x990022_g_sitem1[itemTblIndex ] == nil then
		x990022_ShowNotice( sceneId, selfId, "Túi ğ° nµi bµ l²i!" )
		return 0
	end
	local JingCuiNum = GetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI)
	local YuanJingNum = GetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING)
	if x990022_g_sitem1[itemTblIndex][1] == 1 then
		if JingCuiNum + x990022_g_sitem1[itemTblIndex][2] > 99999999 then
			x990022_ShowNotice( sceneId, selfId, "#HBÕn sØ døng v§t ph¦m sau ğó mang theo Chân Nguyên tinh túy ğÕt t¾i gi¾i hÕn 99999999, không th¬ tái ğÕt ğßşc nhi«u h½n Chân Nguyên tinh túy!" )
			return 0
		end
		SetMissionData(sceneId,selfId,MD_PNEUMA_ZHENYUANJINGCUI,JingCuiNum + x990022_g_sitem1[itemTblIndex][2])
		x990022_ShowNotice( sceneId, selfId, "SØ døng v§t ph¦m thành công, ğÕt ğßşc Chân Nguyên tinh túy "..x990022_g_sitem1[itemTblIndex][2].."." )
		CallScriptFunction(990020, "PNEUMA_EXPCHIP_CHANGED", sceneId, selfId,YuanJingNum,JingCuiNum + x990022_g_sitem1[itemTblIndex][2])
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
		return 1 
	end
    if x990022_g_sitem1[itemTblIndex][1] == 2 then
		if YuanJingNum + x990022_g_sitem1[itemTblIndex][2] > 99999999 then
			x990022_ShowNotice( sceneId, selfId, "#HBÕn sØ døng v§t ph¦m sau ğó mang theo nguyên tinh ğÕt t¾i gi¾i hÕn 99999999, không th¬ tái ğÕt ğßşc nhi«u h½n nguyên tinh!" )
			return 0
		end
		SetMissionData(sceneId,selfId,MD_PNEUMA_YUANJING,YuanJingNum + x990022_g_sitem1[itemTblIndex][2])
		x990022_ShowNotice( sceneId, selfId, "SØ døng v§t ph¦m thành công, ğÕt ğßşc nguyên tinh "..x990022_g_sitem1[itemTblIndex][2].."." )
		CallScriptFunction(990020, "PNEUMA_EXPCHIP_CHANGED", sceneId, selfId,YuanJingNum + x990022_g_sitem1[itemTblIndex][2],JingCuiNum)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
		return 1 
	end
  	return 1;
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú¡£
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x990022_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

function x990022_ShowNotice( sceneId, selfId, strNotice)
	BeginEvent( sceneId )
		AddText( sceneId, strNotice )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )    
end



