--×Ô¶¯Éú³ÉLUA
--By.·Ù¾¡Ç¦»ª
--ÒıÇæ:åĞÒ£×Ó
--½ö¹©ÓéÀÖ½»Á÷
--½Å±¾ÄÚÈİ:ÄÉÆøºùÂ«
--BeginUICommand( sceneId );
--UICommand_AddInt(sceneId,INI);
--UICommand_AddString(sceneId,STR);
--EndUICommand( sceneId )
--DispatchUICommand( sceneId, selfId,INI)
-- x197050_g_scriptId = 197050
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
x197050_g_MissionId = 1646;
x197050_g_ItemId = 40004675;

x197050_g_Tab = {};
x197050_g_Tab[15709] = {1,"#{HDYD_120822_151}"};				--Ç¬Ôª¾ÅÀèÔªÆø
x197050_g_Tab[15711] = {2,"#{HDYD_120822_190}"};				--Ì«À¤¾ÅÀèÔªÆø
x197050_g_Tab[15712] = {3,"#{HDYD_120822_191}"};				--»ÄÈÕ¾ÅÀèÔªÆø
x197050_g_Tab[15713] = {4,"#{HDYD_120822_192}"};				--¹ÅÔÂ¾ÅÀèÔªÆø
x197050_g_Tab[15714] = {5,"#{HDYD_120822_193}"};				--¾øĞÇ¾ÅÀèÔªÆø
x197050_g_Tab[15715] = {6,"#{HDYD_120822_194}"};				--²ÔÔÆ¾ÅÀèÔªÆø
x197050_g_Tab[15710] = {7,"#{HDYD_120822_162}"};				--¾ÅÀèÕæÆø
function x197050_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end

--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ.
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷.
--**********************************
function x197050_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ.
--**********************************
function x197050_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0.
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ.
--**********************************
function x197050_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	if 1 ~= IsHaveMission(sceneId, selfId, x197050_g_MissionId) then
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_161}" )
		return 0
	end
	local ItemId = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x197050_g_ItemId ~= ItemId then
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_159}" )
		return 0
	end
	local nPos = GetBagPosByItemSn(sceneId, selfId, x197050_g_ItemId);
	--TarId,posx,posz
	local _,ItemInfo = LuaFnGetItemCreator(sceneId,selfId,nPos);
	local _,_,targetId,DataId = strfind(ItemInfo,"(%d+),(%d+)")
	targetId = tonumber(targetId);
	DataId = tonumber(DataId);
	if not targetId or not DataId then
		return 0
	end
	if LuaFnIsCharacterLiving(sceneId, targetId) ~= 1 then
		x197050_Tip( sceneId,selfId,"Thñc xin l²i, bÕn ğang ğ¸nh b¡t ğßşc cØu lê nguyên khí ho£c chân khí ğã tiêu tán, không th¬ tiªn hành thu th§p." )
		return 0
	end
	if IsInDist( sceneId, selfId, targetId, 3 ) ~= 1 then
		return 0
	end
	local Ft = x197050_g_Tab[DataId];
	if not Ft then
		return 0
	end
	local misIndex = GetMissionIndexByID(sceneId,selfId,x197050_g_MissionId)
	local Isok = GetMissionParam(sceneId,selfId,misIndex,Ft[1])
	if Isok == 1 then
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_156}" )
		return 0
	end
	return 1; --²»ĞèÒªÈÎºÎÌõ¼ş£¬²¢ÇÒÊ¼ÖÕ·µ»Ø1.
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜÏûºÄµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ.
--×¢Òâ£ºÕâ²»¹â¸ºÔğÏûºÄµÄ¼ì²âÒ²¸ºÔğÏûºÄµÄÖ´ĞĞ.
--**********************************
function x197050_OnDeplete( sceneId, selfId )
	-- if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		-- return 1;
	-- end
	return 1;
end

--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©.
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü.
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x197050_OnActivateOnce( sceneId, selfId )
	if 1 ~= IsHaveMission(sceneId, selfId, x197050_g_MissionId) then
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_161}" )
		return 0
	end
	local ItemId = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x197050_g_ItemId ~= ItemId then
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_159}" )
		return 0
	end
	local nPos = GetBagPosByItemSn(sceneId, selfId, x197050_g_ItemId);
	local _,ItemInfo = LuaFnGetItemCreator(sceneId,selfId,nPos);
	local _,_,targetId,DataId = strfind(ItemInfo,"(%d+),(%d+)")
	targetId = tonumber(targetId);
	DataId = tonumber(DataId);
	if not targetId or not DataId then
		return 0
	end
	if LuaFnIsCharacterLiving(sceneId, targetId) ~= 1 then
		x197050_Tip( sceneId,selfId,"Thñc xin l²i, bÕn ğang ğ¸nh b¡t ğßşc cØu lê nguyên khí ho£c chân khí ğã tiêu tán, không th¬ tiªn hành thu th§p." )
		return 0
	end
	if IsInDist( sceneId, selfId, targetId, 3 ) ~= 1 then
		return 0
	end
	local Ft = x197050_g_Tab[DataId];
	if not Ft then
		return 0
	end
	local misIndex = GetMissionIndexByID(sceneId,selfId,x197050_g_MissionId)
	local Isok = GetMissionParam(sceneId,selfId,misIndex,Ft[1])
	if Isok == 1 then
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_156}" )
		return 0
	end
	SetMissionByIndex(sceneId, selfId,misIndex,Ft[1],1)
	x197050_Tip( sceneId,selfId,Ft[2] );
	Isok = 1;
	for i = 1,7 do
		if 1 ~= GetMissionParam(sceneId,selfId,misIndex,i) then
			Isok = nil;
			break
		end
	end
	if Isok == 1 then
		SetMissionByIndex(sceneId, selfId,misIndex,0,Isok);
		x197050_Tip( sceneId,selfId,"#{HDYD_120822_164}" )
	end
	return 1
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú.
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼.
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x197050_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

function x197050_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end


