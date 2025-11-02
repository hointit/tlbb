--×ÓÅ®¾­ÑéµÀ¾ßÊ¹ÓÃ
---===================================================
x229032_g_scriptId = 229032
x229032_g_Item = {
	[38000832] = 1000,
	[38000833] = 1000,
	[38000834] = 5000,
	[38000835] = 5000,
	[38000838] = 10,
	[38000839] = 10,
}
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x229032_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ¡£
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷¡£
--**********************************
function x229032_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ¡£
--**********************************
function x229032_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0¡£
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--**********************************
function x229032_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	local tableA = x229032_GetInfantData(sceneId,selfId)
	local Itemid = LuaFnGetItemIndexOfUsedItem(sceneId,selfId);
	if tableA[3] == 0 then
		 x229032_Tip( sceneId, selfId, "BÕn chßa có ğßşc con cái, không th¬ sØ døng!" )
		return
	end		
	if Itemid == 38000838 or Itemid == 38000839 then
	if tableA[2] >= 100 then
	   x229032_Tip( sceneId, selfId, "Con cái ğã b°i dßŞng ğªn c¤p cao nh¤t!" )
	   return
	end
	else
	if tableA[1] >= 119 then
	   x229032_Tip( sceneId, selfId, "Con cái ğã ğªn ğÕt c¤p cao nh¤t!" )
	   return
	end
	end
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x229032_g_Item[itemTblIndex] == nil then
		x229032_Tip(sceneId,selfId,"V§t ph¦m phi pháp");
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
function x229032_OnDeplete( sceneId, selfId )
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
function x229032_OnActivateOnce( sceneId, selfId )
	local Itemid = LuaFnGetItemIndexOfUsedItem(sceneId,selfId);
	
	if Itemid == 38000838 or Itemid == 38000839 then
	CallScriptFunction(229027, "SetInfantData", sceneId,selfId,7,x229032_g_Item[Itemid])
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,49, 0)
	x229032_Tip(sceneId,selfId,format("Thành công vì con cái tång %s rèn luy®n hàng ngày!",x229032_g_Item[Itemid]))
	   return 1
	end
	CallScriptFunction(229027, "SetInfantData", sceneId,selfId,4,x229032_g_Item[Itemid])
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,49, 0)
	x229032_Tip(sceneId,selfId,format("Thành công vì con cái tång %s kinh nghi®m!",x229032_g_Item[Itemid]))
	return 1
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú¡£
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x229032_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end
function x229032_GetInfantData(sceneId,selfId)
      local handle = openfile("./XYD_DataBase/Infant/"..LuaFnGetGUID(sceneId,selfId)..".txt", "r")
	  local tableA = {}
	  for i =1,4 do
	  		      local LineData = read(handle, "*l")
			  if LineData == nil then
			     break
			  end
			  if i == 1 then
			     local _,_,name,sex = strfind(LineData,"(.*)\t(.*)")
                 tableA[3] = tonumber(sex)
			  end			  
			  if i == 2 then
			     local _,_,level,Exp = strfind(LineData,"(.*)\t(.*)")
                 tableA[1] = tonumber(level)
			  end
			  if i == 4 then
			     local _,_,shi,shu,li,yue,she = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
                 tableA[2] = tonumber(shi)
			  end			  
	  end
	  closefile(handle)
	return tableA  
end
function x229032_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end