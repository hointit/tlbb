--ÎïÆ·Àñ°ü-15¼¶ÉñÆ÷±¦ºĞ
--2019-10-21 20:25:03 åĞÒ£×Ó
---===================================================
x892325_g_scriptId = 892325
x892325_g_GiftItem = 38001875
x892325_g_Item = {
	{item = 10300422,count = 1,bind = 1,percent = 100},--ÈÛ½ğÂäÈÕµ¶
	{item = 10302448,count = 1,bind = 1,percent = 100},--ÇïË®ÎŞºÛ½£
	{item = 10304426,count = 1,bind = 1,percent = 100},--ÍòÛÖËÉ·çÉÈ
	{item = 10305444,count = 1,bind = 1,percent = 100},--±Ìº£ÒøÌÎ»·
	{item = 10306042,count = 1,bind = 1,percent = 100},--×ÏÑô¾øôáåó
	{item = 10307042,count = 1,bind = 1,percent = 100},--±Ìº£Áè²¨ÕÈ
	{item = 10308042,count = 1,bind = 1,percent = 100},--°Ù´úºè¹âóï
}
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x892325_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ¡£
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷¡£
--**********************************
function x892325_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ¡£
--**********************************
function x892325_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0¡£
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--**********************************
function x892325_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	--µÈ¼¶¼ì²é
	if GetLevel(sceneId,selfId) < 15 then
		x892325_Tip(sceneId,selfId,"Vui lòng tÕi c¤p 15 v« sau lÕi ğªn sØ døng l­ bao");
		return 0 
	end
	if GetMenPai(sceneId,selfId) == 9 then
		x892325_Tip(sceneId,selfId,"Vui lòng tÕi gia nh§p môn phái v« sau lÕi ğªn sØ døng l­ bao");
		return 0 
	end
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x892325_g_GiftItem ~= itemTblIndex then
		x892325_Tip(sceneId,selfId,"V§t ph¦m phi pháp");
		return 0 
	end
	--±³°ü¿Õ¼ä¼ì²â
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x892325_Tip(sceneId,selfId,"#{XSHLY_150522_166}");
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
function x892325_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 1;
end
--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©¡£
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x892325_OnActivateOnce( sceneId, selfId )
	--µÈ¼¶¼ì²é
	if GetLevel(sceneId,selfId) < 15 then
		x892325_Tip(sceneId,selfId,"Vui lòng tÕi c¤p 15 v« sau lÕi ğªn sØ døng l­ bao");
		return 0 
	end
	if GetMenPai(sceneId,selfId) == 9 then
		x892325_Tip(sceneId,selfId,"Vui lòng gia nh§p môn phái v« sau lÕi ğªn sØ døng l­ bao");
		return 0 
	end
	--±³°ü¿Õ¼ä¼ì²â
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x892325_Tip(sceneId,selfId,"#{XSHLY_150522_166}");
		return 0 
	end
	local Itemid = LuaFnGetItemIndexOfUsedItem(sceneId,selfId);
	local nBagPos = LuaFnGetBagIndexOfUsedItem(sceneId,selfId);
	local nMenPai = GetMenPai(sceneId,selfId);
	local nSuperWeaponId = 0;
	if nMenPai == MP_WUDANG or nMenPai == MP_EMEI or nMenPai == MP_XINGSU then
		nSuperWeaponId = x892325_g_Item[2].item;
	elseif nMenPai == MP_DALI or nMenPai == MP_TIANSHAN then
		nSuperWeaponId = x892325_g_Item[4].item;
	elseif nMenPai == MP_MINGJIAO or nMenPai == MP_GAIBANG or nMenPai == MP_SHAOLIN then
		nSuperWeaponId = x892325_g_Item[1].item;
	elseif nMenPai == MP_XIAOYAO then
		nSuperWeaponId = x892325_g_Item[3].item;
	elseif nMenPai == MP_TANGMEN then
		nSuperWeaponId = x892325_g_Item[5].item;
	elseif nMenPai == MP_GUIGU then
		nSuperWeaponId = x892325_g_Item[6].item;	
	elseif nMenPai == 13 then
		nSuperWeaponId = x892325_g_Item[7].item;
	end
	local pos = TryRecieveItem( sceneId, selfId, nSuperWeaponId, 1)
	if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
		LuaFnItemBind(sceneId,selfId,pos)
	end

	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x892325_Tip(sceneId,selfId,format("Chúc m×ng các hÕ thành công m· %s! ĞÕt ğßşc %s mµt phen",GetItemName(sceneId,x892325_g_GiftItem),GetItemName(sceneId,nSuperWeaponId)))
	return 1
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú¡£
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x892325_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

function x892325_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end