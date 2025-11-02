--ÎïÆ·Àñ°ü-Ì«ÒõÂöÔË¹¦µä²Ø
--2019-10-21 20:25:03 
---===================================================
x889612_g_scriptId = 889612
x889612_g_GiftItem = 38000160
x889612_g_Item = {
	{item = 30310006,count = 1,bind = 1,percent = 100},
	{item = 30310007,count = 1,bind = 1,percent = 100},
	{item = 30310015,count = 1,bind = 1,percent = 100},
	{item = 30310016,count = 1,bind = 1,percent = 100},
	{item = 30310024,count = 1,bind = 1,percent = 100},
	{item = 30310025,count = 1,bind = 1,percent = 100},
	{item = 30310033,count = 1,bind = 1,percent = 100},
	{item = 30310034,count = 1,bind = 1,percent = 100},
	{item = 30310042,count = 1,bind = 1,percent = 100},
	{item = 30310043,count = 1,bind = 1,percent = 100},
	{item = 30310051,count = 1,bind = 1,percent = 100},
	{item = 30310052,count = 1,bind = 1,percent = 100},
	{item = 30310060,count = 1,bind = 1,percent = 100},
	{item = 30310061,count = 1,bind = 1,percent = 100},
	{item = 30310069,count = 1,bind = 1,percent = 100},
	{item = 30310070,count = 1,bind = 1,percent = 100},
	{item = 30310078,count = 1,bind = 1,percent = 100},
	{item = 30310079,count = 1,bind = 1,percent = 100},
	{item = 30310084,count = 1,bind = 1,percent = 100},
	{item = 30310088,count = 1,bind = 1,percent = 100},
	{item = 30310096,count = 1,bind = 1,percent = 100},
	{item = 30310112,count = 1,bind = 1,percent = 100},
	{item = 30310113,count = 1,bind = 1,percent = 100},
	{item = 30310102,count = 1,bind = 1,percent = 100},
}
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x889612_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ¡£
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷¡£
--**********************************
function x889612_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ¡£
--**********************************
function x889612_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0¡£
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--**********************************
function x889612_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x889612_g_GiftItem ~= itemTblIndex then
		x889612_Tip(sceneId,selfId,"V§t ph¦m phi pháp");
		return 0 
	end
	--±³°ü¿Õ¼ä¼ì²â
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x889612_Tip(sceneId,selfId,"Ğäm bäo ít nh¤t túi ğÕo cø tr¯ng 1 cách không gian");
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
function x889612_OnDeplete( sceneId, selfId )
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
function x889612_OnActivateOnce( sceneId, selfId )
	local Itemid = LuaFnGetItemIndexOfUsedItem(sceneId,selfId);
	local nBagPos = LuaFnGetBagIndexOfUsedItem(sceneId,selfId);
	local nRand = random(1,getn(x889612_g_Item))
	local pos = TryRecieveItem( sceneId, selfId, x889612_g_Item[nRand].item, 1)
	if x889612_g_Item[nRand].bind == 1 then
		if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
			LuaFnItemBind(sceneId,selfId,pos)
		end
	end
	
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x889612_Tip(sceneId,selfId,format("Chúc m×ng các hÕ thành công m·  %s! ĞÕt ğßşc mµt quy¬n %s",GetItemName(sceneId,x889612_g_GiftItem),GetItemName(sceneId,x889612_g_Item[nRand].item)))
	return 1
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú¡£
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x889612_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

function x889612_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end