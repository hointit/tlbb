--ÕäÊÞ¼¼ÄÜÑ§Ï°UI 3

x311111_g_ScriptId = 311111;

x311111_g_MenPaiId = 0;
x311111_g_MenPaiSkillIds = {701,702,703}
x311111_g_Item_YanNianDan = 30606002 --ÕäÊÞÑÓÄêµ¤
x311111_g_Item_YanNianDan_ADD = 500 --ÕäÊÞÑÓÄêµ¤ÊÙÃü¼Ó³É
--**********************************
--ÕäÊÞÑÓÊÙ
--add 2019-7-29 09:18:03 åÐÒ£×Ó
--**********************************
function x311111_PetSkillStudy_YanShou(sceneId,selfId,nid,petHid,petLid)
	local checkAvailable = LuaFnIsPetAvailableByGUIDNoPW(sceneId, selfId, petHid, petLid);
	if checkAvailable and checkAvailable == 1 then
		if(LuaFnGetPetLife( sceneId, selfId, petHid, petLid ) >= 
			LuaFnGetPetMaxLife( sceneId, selfId, petHid, petLid )) then
			x311111_NotifyTip( sceneId, selfId, "Trân thú không c¥n kéo dài Th÷ M®nh." )
			return
		end
		if LuaFnGetAvailableItemCount(sceneId, selfId,x311111_g_Item_YanNianDan) < 1 then
			LuaFnBuyNotEnoughMaterial(sceneId,selfId,x311111_g_Item_YanNianDan,1,1,"#{ZSYH_170111_13}")
			x311111_NotifyTip( sceneId, selfId, "#{ZSYH_170111_11}")
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,x311111_g_Item_YanNianDan,1) --²ÄÁÏ¿Û³ý
		CallScriptFunction( PETCOMMON, "IncPetLife", sceneId, selfId, x311111_g_Item_YanNianDan_ADD )
		--Msg2Player( sceneId, selfId, "ÕäÊÞÑ±Ñø³É¹¦", MSG2PLAYER_PARA )
	else
		x311111_NotifyTip( sceneId, selfId, "Không th¬ giao d¸ch trÕng thái tiªn hành thao tác")
	end
end
--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x311111_OnEnumerate( sceneId, selfId, targetId, sel )
	if(sel == 6) then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId); --µ÷ÓÃ·¢²¼Õ÷ÓÑÐÅÏ¢½çÃæ
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 5)
		
		local ret = DispatchPetPlacardList(sceneId,selfId,targetId,-1,-1,1);
		if(0 == ret) then
			Msg2Player( sceneId,selfId,"Hi®n tÕi ko có ðång kí Trân Thú",MSG2PLAYER_PARA)
		end
	elseif (sel == 1) then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);	--µ÷ÓÃÐÂ°æÕäÊÞ¼¼ÄÜÑ§Ï°½çÃæ UI 223
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 223)
	else
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt(sceneId,sel)		--µ÷ÓÃ¼¼ÄÜÑ§Ï°½çÃæ
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 3)
	end
end

--Ìõ¼þ¼ì²é£¬·µ»Ø0 ¼ì²éÊ§°Ü ,1 ¼ì²é³É¹¦
function x311111_PetSkillStudy_MenPaiCheck(sceneId, selfId)
	if(x311111_g_MenPaiId ~= tonumber(GetMenPai(sceneId, selfId))) then
		return 0;
	else
		return 1;
	end
end

--ÃÅÅÉ¼¼ÄÜÑ§Ï°
function x311111_PetSkillStudy_MenPai_Learn(sceneId, selfId, petHid, petLid, skillId)
	local ret = PetStudySkill_MenPai(sceneId, selfId, petHid, petLid, skillId);
	if( 1 == ret ) then
		Msg2Player( sceneId,selfId,"Trân Thú môn phái kÛ nång h÷c thành công",MSG2PLAYER_PARA)
	else
		Msg2Player( sceneId,selfId,"Trân Thú môn phái kÛ nång h÷c th¤t bÕi",MSG2PLAYER_PARA)
	end
end

--Ñ±Ñø·Ñ²éÑ¯
function x311111_PetSkillStudy_Ask_Money(sceneId, selfId, petHid, petLid)
	local money	= x311111_CalcMoney_ha( sceneId, selfId, petHid, petLid )
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId, money)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 4)
end

--Ñ±ÑøÕäÊÞ
function x311111_PetSkillStudy_Domestication(sceneId, selfId, petHid, petLid)
--local ret = PetDomestication(sceneId, selfId, petHid, petLid);
	local checkAvailable = LuaFnIsPetAvailableByGUIDNoPW(sceneId, selfId, petHid, petLid);
	if checkAvailable and checkAvailable == 1 then
		local money	= x311111_CalcMoney_ha( sceneId, selfId, petHid, petLid )
		local PlayerMoney = GetMoney( sceneId, selfId )  +  GetMoneyJZ(sceneId, selfId)  --½»×ÓÆÕ¼° Vega
		if PlayerMoney < money then
			return
		end
		--¸øÍæ¼ÒµÄÕäÊÞÌáÉý¿ìÀÖ¶È²¢É¾³ý½ðÇ®
		LuaFnCostMoneyWithPriority( sceneId, selfId, money )
		LuaFnSetPetHappiness( sceneId, selfId, petHid, petLid, 100 )
		Msg2Player( sceneId, selfId, "Trân Thú thu¥n dßÞng thành công", MSG2PLAYER_PARA )
	else
		Msg2Player( sceneId, selfId, "Không th¬ giao d¸ch trÕng thái tiªn hành thao tác", MSG2PLAYER_PARA )
	end
end

--²é¿´Ç°Ò»ÆªÕ÷ÓÑÐÅÏ¢
function x311111_PetInviteFriend_Ask_NewPage(sceneId, selfId, npcId, guid1, guid2, dir)
	local ret = DispatchPetPlacardList(sceneId, selfId, npcId, guid1, guid2, dir)
	if(0 == ret) then
		Msg2Player( sceneId,selfId,"Ko có nhi«u h½n Trân Thú",MSG2PLAYER_PARA)
	end
end

--**********************************
--¼ÆËã»Ö¸´»¶ÀÖ¶È·ÑÓÃ
--**********************************
--µ¥Î»ÑªÑ±Ñø¼ÛÖµ£º0.025+n*0.0005£¨nÎªÕäÊÞµÈ¼¶£©
--µ¥Î»¿ìÀÖ¶È¼ÛÖµ£º0.373+0.44*n£¨nÎªÕäÊÞµÈ¼¶£©
function x311111_CalcMoney_ha( sceneId, selfId, petHid, petLid )
	local lv	= LuaFnGetPetLevelByGUID( sceneId, selfId, petHid, petLid )
	local	ha	= 100 - LuaFnGetPetHappiness( sceneId, selfId, petHid, petLid )
	if ha <= 0 then
		return 0
	end

	local	gld	= floor( ( 0.373+lv*0.44 ) * ha )
	if gld < 1 then
		gld			= 1
	end
	return gld
end

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x311111_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end