--³àÑªÇéÒåµ¤ By.·Ù¾¡Ç¦»ª
--2019-11-8 22:21:51
x891366_g_scriptId = 891366
x891366_g_ID = 38001296
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x891366_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ¡£
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷¡£
--**********************************
function x891366_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ¡£
--**********************************
function x891366_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0¡£
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--**********************************
function x891366_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	
	local itemTblIndex = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if itemTblIndex ~= x891366_g_ID then return 0 end

	return 1; --²»ĞèÒªÈÎºÎÌõ¼ş£¬²¢ÇÒÊ¼ÖÕ·µ»Ø1¡£
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜÏûºÄµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--×¢Òâ£ºÕâ²»¹â¸ºÔğÏûºÄµÄ¼ì²âÒ²¸ºÔğÏûºÄµÄÖ´ĞĞ¡£
--**********************************
function x891366_OnDeplete( sceneId, selfId )
	-- if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		-- return 1;
	-- end
	return 1;
end

--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©¡£
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************


----¶ÓÎéÖĞ½á°İµÄºÃÓÑÔ½¶à£¬»ñÈ¡µÄ#GÇéÒåÖµ#WÔ½¸ß¡£#GÇéÒåÖµ#WÃ¿ÖÜ×î¶à¿ÉÒÔ»ñÈ¡#G1500#Wµã¡£
function x891366_OnActivateOnce( sceneId, selfId )
	local Itemid = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if Itemid == x891366_g_ID then
		local nWeekMax = GetMissionDataEx(sceneId,selfId,MD_QINGYIZHI_WEEK);
		if nWeekMax >= 1500 then
			local msg = format("Các hÕ ğã ğÕt ğßşc %d ği¬m tình nghîa, các hÕ tu¥n này thu hoÕch ği¬m tình nghîa ğã ğÕt gi¾i hÕn!",nWeekMax)
			x891366_Tip( sceneId,selfId,msg);
			return 0
		end
		local nNowQingYiZhi = GetMissionData(sceneId,selfId,XYJ_QINGYIZHI)
		if nNowQingYiZhi >= 99999999 then
			local msg = format("Các hÕ ğã ğÕt ğßşc %d ği¬m tình nghîa, ği¬m tình nghîa cüa ngß½i ğã ğÕt gi¾i hÕn!",nNowQingYiZhi)
			x891366_Tip( sceneId,selfId,msg);
			return
		end
		local BrotherNum = LuaFnIsSweared(sceneId, selfId);
		if BrotherNum == 0 then
			x891366_Tip( sceneId,selfId,"Chßa kªt bái không th¬ sØ døng v§t ph¦m!" );
			return
		end
		local nQYNum = 100;			--ÇéÒåÖµ»ùÊı100µã
		local nQYjc = 100;			--¶ÓÎéÖĞÃ¿¶àÒ»¸ö½á°İµÄÍ¬°éÔò¶à¼Ó100
		local nNum = 0;
		local TeamNum = GetTeamMemberCount(sceneId,selfId);
		if TeamNum > 0 then
			--ÓĞ¶ÓÎé²Å½øÈë´ËÏî¼Ó³É
			local MyGuid = LuaFnGetGUID( sceneId, selfId);
			local TeamTab = {}
			local i = 0;
			while i < TeamNum do
				local IdCard = GetTeamMemberGuid(sceneId, selfId, i);
				i = i + 1;
				if IdCard and IdCard ~= -1 and IdCard ~= MyGuid then
					TeamTab[i] = IdCard;
				end
			end
			local BrotherTab = {};
			i = 0;
			while i < BrotherNum do
				local IdCard = LuaFnGetBrotherGuid(sceneId, selfId, i)
				i = i + 1
				if IdCard ~= MyGuid then
					BrotherTab[i] = IdCard;
				end
			end
			for _,Fa in TeamTab do
				for _,Fb in BrotherTab do
					if Fa == Fb then
						nQYNum = nQYNum + nQYjc;
						nNum = nNum + 1;
						break
					end
				end
			end
		end
		--×î¶à¼Óµ½ÉÏÏŞÖµÎªÖ¹,Òç³ö²»Ëã
		nNowQingYiZhi = nNowQingYiZhi + nQYNum;
		if nNowQingYiZhi > 99999999 then
			nNowQingYiZhi = 99999999;
		end
		nWeekMax = nWeekMax + nQYNum;
		if nWeekMax > 1500 then
			nWeekMax = 1500;
		end
		local nDel = LuaFnDelAvailableItem(sceneId,selfId,Itemid,1);
		if nDel == 1 then
			SetMissionData(sceneId,selfId,XYJ_QINGYIZHI,nNowQingYiZhi)
			SetMissionDataEx(sceneId,selfId,MD_QINGYIZHI_WEEK,nWeekMax)
			local msg = format("Chúc m×ng các hÕ ğÕt ğßşc ği¬m tình nghîa %d ği¬m, trong ğó trong ğµi ngû anh em kªt nghîa nhân s¯ là %d, thêm ğÕt ğßşc tình nghîa %d ği¬m!",100,nNum,nNum*nQYjc)
			x891366_Tip( sceneId,selfId,msg);
			return 1
		else
			local msg = format("#{_ITEM%d} Kh¤u tr× th¤t bÕi, vui lòng ki¬m tra có hay không thêm khóa",Itemid)
			x891366_Tip( sceneId,selfId,msg );
			return 0
		end
	end
	return 0	
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú¡£
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x891366_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

function x891366_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

