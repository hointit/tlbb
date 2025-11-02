--===========================
--ÊÔ½£ÌìÏÂ
--Èü¼¾Àñ°ü
--===========================
--½Å±¾ºÅ
x892958_g_scriptId = 892958 --ÁÙÊ±Ð´Õâ¸ö,ÕæÕýÓÃµÄÊ±ºòÒ»¶¨Òª¸Ä.
x892958_g_LibaoItem = {
	[38002578] = {200,100},
	[38002579] = {240,120},
	[38002580] = {280,140},
	[38002581] = {320,160},
	[38002582] = {260,130},
	[38002583] = {320,160},
	[38002584] = {380,190},
	[38002585] = {440,220},
	[38002586] = {300,150},
	[38002587] = {380,190},
	[38002588] = {460,230},
	[38002589] = {540,270},

}
x892958_g_JingJingShi = 20700055
x892958_g_LiHuo = 20700063
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x892958_OnDefaultEvent( sceneId, selfId )

end
--**********************************
--Ö»»áÖ´ÐÐÒ»´ÎÈë¿Ú£º
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü.
--**********************************
function x892958_OnActivateOnce( sceneId, selfId )
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId )
	if x892958_g_LibaoItem[itemTblIndex] ~= nil then
		local nJingJingShiNum = x892958_g_LibaoItem[itemTblIndex][1]
		local nLiHuoNum = x892958_g_LibaoItem[itemTblIndex][1]
		local nNeedMaterialSpcace = ceil(nJingJingShiNum/200)
		local nNeedProcerySpcace = ceil(nJingJingShiNum/200)
		local nFinalAll_need = nNeedProcerySpcace + nNeedMaterialSpcace
		if LuaFnGetMaterialBagSpace( sceneId, selfId ) < nNeedMaterialSpcace then
			x892958_Tips( sceneId, selfId,"BÕn túi ð° cµt nguyên li®u không gian thiªu, vui lòng ít nh¤t giæ lÕi"..nNeedMaterialSpcace.."ch² tr¯ng." )
			return 0
		end
--		if LuaFnGetPropertyBagSpace( sceneId, selfId ) < nFinalAll_need then
--			x892958_Tips( sceneId, selfId,"Äú±³°üµÄµÀ¾ßÀ¸¿Õ¼ä²»×ã£¬ÇëÖÁÉÙ±£Áô"..nFinalAll_need.."ch² tr¯ng." )
--			return 0
--		end
		local bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
		LuaFnEraseItem( sceneId, selfId, bagId )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x892958_Tips( sceneId, selfId,"BÕn ðã ðÕt ðßþc"..nJingJingShiNum.."cái Kim Tinh ThÕch cùng v¾i"..nLiHuoNum.."cái ly höa." )
		for i = 1,nJingJingShiNum do
			TryRecieveItem( sceneId, selfId,x892958_g_JingJingShi, 1 )
		end
		for i = 1,nLiHuoNum do
			TryRecieveItem( sceneId, selfId,x892958_g_LiHuo, 1 )
		end
		return 1
	end
end
--**********************************
-- ·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ð§¹û£¬²»ÔÙÖ´ÐÐºóÐø²Ù×÷£»·µ»Ø0£ºÃ»ÓÐ¼ì²âµ½Ïà¹ØÐ§¹û£¬¼ÌÐøÖ´ÐÐ.
--**********************************
function x892958_CancelImpacts( sceneId, selfId )
	return 0
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£¬¸ºÔðÏûºÄµÄ¼ì²âºÍÖ´ÐÐ£º
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ý£¬¿ÉÒÔ¼ÌÐøÖ´ÐÐ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖÐ¶ÏºóÐøÖ´ÐÐ.
--**********************************
function x892958_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 0
end


--**********************************
-- Ìõ¼þ¼ì²âÈë¿Ú£º·µ»Ø1£ºÌõ¼þ¼ì²âÍ¨¹ý£¬¿ÉÒÔ¼ÌÐøÖ´ÐÐ£»·µ»Ø0£ºÌõ¼þ¼ì²âÊ§°Ü£¬ÖÐ¶ÏºóÐøÖ´ÐÐ.
--**********************************
function x892958_OnConditionCheck( sceneId, selfId )
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	local bagId	= LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId )
	if x892958_g_LibaoItem[itemTblIndex] == nil then
		return 0
	end
	if LuaFnLockCheck( sceneId, selfId, bagId, 0 ) < 0 then
		return 0
	end	
	
	local nJingJingShiNum = x892958_g_LibaoItem[itemTblIndex][1]
	local nLiHuoNum = x892958_g_LibaoItem[itemTblIndex][1]
	local nNeedMaterialSpcace = ceil(nJingJingShiNum/200)
	local nNeedProcerySpcace = ceil(nJingJingShiNum/200)
	local nFinalAll_need = nNeedProcerySpcace + nNeedMaterialSpcace
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < nNeedMaterialSpcace then
		x892958_Tips( sceneId, selfId,"BÕn túi ð° cµt nguyên li®u không gian thiªu, vui lòng ít nh¤t giæ lÕi"..nNeedMaterialSpcace.."ch² tr¯ng." )
		return 0
	end
	return 1
end
--**********************************
-- 
--**********************************
function x892958_IsSkillLikeScript( sceneId, selfId)
	return 1
end
function x892958_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒýµ¼ÐÔ½Å±¾, Ö»±£Áô¿Õº¯Êý.
end
--**********************************
-- ¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x892958_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
-- ÆÁÄ»ÖÐÐÄÐÅÏ¢ÌáÊ¾
--**********************************
function x892958_Tips( sceneId, selfId,msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg)
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
