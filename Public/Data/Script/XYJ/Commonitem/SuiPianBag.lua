--µã½ğÓùÀñ
--ÎïÆ·¼¼ÄÜµÄÂß¼­Ö»ÄÜÊ¹ÓÃ»ù´¡¼¼ÄÜºÍ½Å±¾À´ÊµÏÖ
--½Å±¾ºÅ
x892900_g_scriptId = 892900 --ÁÙÊ±Ğ´Õâcái,ÕæÕıÓÃµÄÊ±ºòÒ»¶¨Òª¸Ä.

--ĞèÒªµÄµÈ¼¶
x892900_g_LibaoItem = {
	{38002573,1}, --Èı¼¶ÃØÒø
}

--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x892900_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâcái½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--ÕâcáiÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâcáiº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ.
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷.
--**********************************
function x892900_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâcái½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâcái½Ó¿Ú£¬²¢¸ù¾İÕâcáiº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ.
--**********************************
function x892900_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâcái½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0.
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâcái½Ó¿Ú£¬²¢¸ù¾İÕâcáiº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ.
--**********************************
function x892900_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	local bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	
	if itemTblIndex ~= 38002576 then
		x892900_NotifyTip( sceneId, selfId,"V§t ph¦m dæ li®u d¸ thß¶ng, không th¬ sØ døng bình thß¶ng!")
		return 0
	end

	if LuaFnLockCheck( sceneId, selfId, bagId, 0 ) < 0 then
		return 0
	end		
	return 1; --²»ĞèÒªÈÎºÎÌõ¼ş£¬²¢ÇÒÊ¼ÖÕ·µ»Ø1.
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜÏûºÄµÄÊ±¼äµãµ÷ÓÃÕâcái½Ó¿Ú£¬²¢¸ù¾İÕâcáiº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ.
--×¢Òâ£ºÕâ²»¹â¸ºÔğÏûºÄµÄ¼ì²âÒ²¸ºÔğÏûºÄµÄÖ´ĞĞ.
--**********************************
function x892900_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 0;
end

--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâcái½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâcái½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©.
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü.
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x892900_OnActivateOnce( sceneId, selfId )
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId )
	local nMaterialID = x892900_g_LibaoItem[1][1]
	local nMaterialNum = x892900_g_LibaoItem[1][2]
	local nNeedBagSpace = 1
	if LuaFnGetPropertyBagSpace( sceneId, selfId ) < nNeedBagSpace then
		x892900_NotifyTip( sceneId, selfId,"BÕn túi ğ° cµt ğÕo cø không gian thiªu, vui lòng ít nh¤t giæ lÕi"..nNeedBagSpace.."Ch² tr¯ng." )
		return 0
	end
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < nNeedBagSpace then
		x892900_NotifyTip( sceneId, selfId,"BÕn túi ğ° cµt nguyên li®u không gian thiªu, vui lòng ít nh¤t giæ lÕi"..nNeedBagSpace.."Ch² tr¯ng." )
		return 0
	end
	local bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	LuaFnEraseItem( sceneId, selfId, bagId )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x892900_NotifyTip( sceneId, selfId,"BÕn ğã ğÕt ğßşc"..nMaterialNum.."cái"..GetItemName(sceneId,nMaterialID))
	for i = 1,nMaterialNum do
		TryRecieveItem( sceneId, selfId,nMaterialID, 1 )
	end
	return 1
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâcái½Ó¿Ú.
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼.
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x892900_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

--**********************************
--ÆÁÄ»ÖĞ¼äÌáÊ¾£º
--**********************************
function x892900_NotifyTip( sceneId, selfId, Tips)
	BeginEvent( sceneId )
		AddText( sceneId, Tips )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end