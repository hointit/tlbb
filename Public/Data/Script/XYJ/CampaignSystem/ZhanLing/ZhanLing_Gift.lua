--ÎïÆ·Àñ°ü-ÎäÔ¼ºÀÀñ
--2019-10-21 20:25:03 
---===================================================
x892466_g_scriptId = 892466
x892466_g_GiftItem = 38004037
x892466_g_Item = {
	{item = 30503140,count = 1,bind = 1,percent = 50},
	{item = 30008114,count = 1,bind = 1,percent = 80},
	{item = 10125336,count = 1,bind = 1,percent = 10},
	{item = 10141854,count = 1,bind = 1,percent = 10},
	{item = 10125335,count = 1,bind = 1,percent = 5},
	{item = 59000020,count = 1,bind = 1,percent = 5},
}
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x892466_OnDefaultEvent( sceneId, selfId, bagIndex )
	local nOperation = GetNumText()
	if nOperation >= 1 and nOperation <= 3 then
		local nTempSign = "XIUWUGIFT"..LuaFnObjId2Guid(sceneId,selfId);
		local nGiftID = LuaFnGetGlobalDataInt(sceneId,selfId,nTempSign);
		if nGiftID < x892466_g_GiftItem then
			x892466_BosMsg( sceneId,selfId,"Dæ li®u phi pháp! BÕn ðã lînh quá ho£c là ko có tß cách lînh  ph¥n thß·ng" )
			return
		end
		
		if nOperation == 1 then
			BeginAddItem(sceneId)
			AddItem( sceneId,20700055, 25 )
			if EndAddItem(sceneId,selfId) <= 0 then
				return
			end
			AddItemListToHuman(sceneId,selfId)
			x892466_BosMsg( sceneId,selfId,"Các hÕ ðã ðÕt ðßþc 25 cái Kim Tinh ThÕch" )
		elseif nOperation == 2 then
			BeginAddItem(sceneId)
			AddItem( sceneId,20310178, 5 )
			AddItem( sceneId,38000848, 1 )
			if EndAddItem(sceneId,selfId) <= 0 then
				return
			end
			AddItemListToHuman(sceneId,selfId)
			x892466_BosMsg( sceneId,selfId,"Các hÕ ðã ðÕt ðßþc 5 câu thiên thái cùng v¾i 1 câu thiên thái hþp thành phù" )
		elseif nOperation == 3 then
			BeginAddItem(sceneId)
			AddItem( sceneId,20800033, 15 )
			if EndAddItem(sceneId,selfId) <= 0 then
				return
			end
			AddItemListToHuman(sceneId,selfId)
			x892466_BosMsg( sceneId,selfId,"Các hÕ ðã ðÕt ðßþc 15 cái cØu thiên ng÷c toái" )
		end
		LuaFnSetGlobalDataInt(sceneId,selfId,nTempSign,0);
	end
end

function x892466_OnEventRequest( sceneId, selfId, targetId, eventId)
--	x892466_Tip(sceneId,selfId,"eventId "..eventId);
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ý³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ÐÐ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊýµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ÐÐ¡£
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌÐøÀàËÆ¼¼ÄÜµÄÖ´ÐÐ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷¡£
--**********************************
function x892466_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ÐèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûÐ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾ÝÕâ¸öº¯ÊýµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ÐÐ¡£
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ð§¹û£¬²»ÔÙÖ´ÐÐºóÐø²Ù×÷£»·µ»Ø0£ºÃ»ÓÐ¼ì²âµ½Ïà¹ØÐ§¹û£¬¼ÌÐøÖ´ÐÐ¡£
--**********************************
function x892466_CancelImpacts( sceneId, selfId )
	return 0; --²»ÐèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êý,²¢ÇÒÊ¼ÖÕ·µ»Ø0¡£
end

--**********************************
--Ìõ¼þ¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾ÝÕâ¸öº¯ÊýµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ÐÐ¡£
--·µ»Ø1£ºÌõ¼þ¼ì²âÍ¨¹ý£¬¿ÉÒÔ¼ÌÐøÖ´ÐÐ£»·µ»Ø0£ºÌõ¼þ¼ì²âÊ§°Ü£¬ÖÐ¶ÏºóÐøÖ´ÐÐ¡£
--**********************************
function x892466_OnConditionCheck( sceneId, selfId )
	--Ð£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x892466_g_GiftItem ~= itemTblIndex then
		x892466_Tip(sceneId,selfId,"V§t ph¦m phi pháp");
		return 0 
	end
	--±³°ü¿Õ¼ä¼ì²â
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 2 or LuaFnGetMaterialBagSpace(sceneId,selfId) < 2 then
		x892466_Tip(sceneId,selfId,"Ít nh¤t cam ðoan túi ðÕo cø ho£c túi nguyên li®u tr¯ng xu¤t 2 cách không gian");
		return 0 
	end
	
	BeginEvent(sceneId)
		AddText(sceneId, "  Vui lòng lña ch÷n bÕn mu¯n l­ v§t")
		AddNumText(sceneId, x892466_g_scriptId,"25 cái Kim Tinh ThÕch", 6, 1)
		AddNumText(sceneId, x892466_g_scriptId,"5 câu thiên thái cùng v¾i 1 câu thiên thái hþp thành phù", 6, 2)
		AddNumText(sceneId, x892466_g_scriptId,"15 cái cØu thiên ng÷c toái", 6, 3)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,-1)
	
	local nTempSign = "XIUWUGIFT"..LuaFnObjId2Guid(sceneId,selfId);
	LuaFnSetGlobalDataInt(sceneId,selfId,nTempSign,x892466_g_GiftItem);
	
	return 1; --²»ÐèÒªÈÎºÎÌõ¼þ£¬²¢ÇÒÊ¼ÖÕ·µ»Ø1¡£
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜÏûºÄµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾ÝÕâ¸öº¯ÊýµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ÐÐ¡£
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ý£¬¿ÉÒÔ¼ÌÐøÖ´ÐÐ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖÐ¶ÏºóÐøÖ´ÐÐ¡£
--×¢Òâ£ºÕâ²»¹â¸ºÔðÏûºÄµÄ¼ì²âÒ²¸ºÔðÏûºÄµÄÖ´ÐÐ¡£
--**********************************
function x892466_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 1;
end

--**********************************
--Ö»»áÖ´ÐÐÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼þ¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒýµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ÐÐÖ®ºó£©¡£
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúÐ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x892466_OnActivateOnce( sceneId, selfId )
	--Ä¬ÈÏÏûºÄµô
	return 1
end

--**********************************
--Òýµ¼ÐÄÌø´¦ÀíÈë¿Ú£º
--Òýµ¼¼¼ÄÜ»áÔÚÃ¿´ÎÐÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú¡£
--·µ»Ø£º1¼ÌÐøÏÂ´ÎÐÄÌø£»0£ºÖÐ¶ÏÒýµ¼¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúÐ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x892466_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒýµ¼ÐÔ½Å±¾, Ö»±£Áô¿Õº¯Êý.
end

function x892466_BosMsg( sceneId,selfId,Tip )
	BeginEvent(sceneId)
		AddText(sceneId, Tip)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,-1)
end

function x892466_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end