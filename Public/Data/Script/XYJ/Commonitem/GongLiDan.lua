--¹¦Á¦µ¤
--2019-9-9 19:07:26 åĞÒ£×Ó
--Ã¿ÈÕ·ÇVIP¿ÉÊ¹ÓÃ15viên VIP¿ÉÊ¹ÓÃ15+VIPµÈ¼¶*2.5±¶ BY Ò×Çà [BUG 119]

--½Å±¾ºÅ
x390102_g_scriptId = 390102 --ÁÙÊ±Ğ´Õâ¸ö,ÕæÕıÓÃµÄÊ±ºòÒ»¶¨Òª¸Ä.
--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x390102_OnDefaultEvent( sceneId, selfId, bagIndex )
-- ²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı
end
--**********************************
--Õâ¸öÎïÆ·µÄÊ¹ÓÃ¹ı³ÌÊÇ·ñÀàËÆÓÚ¼¼ÄÜ£º
--ÏµÍ³»áÔÚÖ´ĞĞ¿ªÊ¼Ê±¼ì²âÕâ¸öº¯ÊıµÄ·µ»ØÖµ£¬Èç¹û·µ»ØÊ§°ÜÔòºöÂÔºóÃæµÄÀàËÆ¼¼ÄÜµÄÖ´ĞĞ.
--·µ»Ø1£º¼¼ÄÜÀàËÆµÄÎïÆ·£¬¿ÉÒÔ¼ÌĞøÀàËÆ¼¼ÄÜµÄÖ´ĞĞ£»·µ»Ø0£ººöÂÔºóÃæµÄ²Ù×÷.
--**********************************
function x390102_IsSkillLikeScript( sceneId, selfId)
	return 1; --Õâ¸ö½Å±¾ĞèÒª¶¯×÷Ö§³Ö
end

--**********************************
--Ö±½ÓÈ¡ÏûĞ§¹û£º
--ÏµÍ³»áÖ±½Óµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÒÑ¾­È¡Ïû¶ÔÓ¦Ğ§¹û£¬²»ÔÙÖ´ĞĞºóĞø²Ù×÷£»·µ»Ø0£ºÃ»ÓĞ¼ì²âµ½Ïà¹ØĞ§¹û£¬¼ÌĞøÖ´ĞĞ.
--**********************************
function x390102_CancelImpacts( sceneId, selfId )
	return 0; --²»ĞèÒªÕâ¸ö½Ó¿Ú£¬µ«Òª±£Áô¿Õº¯Êı,²¢ÇÒÊ¼ÖÕ·µ»Ø0.
end

--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ.
--**********************************
function x390102_OnConditionCheck( sceneId, selfId )
	--Ğ£ÑéÊ¹ÓÃµÄÎïÆ·
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local VIP = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ĞŞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--local VIP = LuaFnGetAccoutVipLevel(sceneId,selfId)
	local VIP_ADD = ceil(VIP * 2.5)
	local nGongLi = GetMissionData( sceneId, selfId, XIULIAN_GONGLI )	
	local nDayCount = GetMissionDataEx(sceneId,selfId,MD_GONGLIDAN_DATA)
	if nDayCount >= 15 and nDayCount >= tonumber(15 + VIP_ADD) then
		if VIP == 9 then
			x390102_NotifyTips( sceneId, selfId, "Thñc xin l²i, bÕn mµt ngày nhi«u nh¤t có th¬ sØ døng"..tonumber(15 + VIP_ADD).."viên công lñc ğan!" )
			return 0
		end
        x390102_NotifyTips( sceneId, selfId, "BÕn hôm nay dùng công lñc ğan s¯ lßşng ğã ğ¥y! Tång lên c¤p VIP có th¬ tång m²i ngày dùng công lñc ğan s¯ l¥n." )
	    return 0
    elseif nGongLi >= 100 then
		x390102_NotifyTips( sceneId, selfId, "#{XLGLZHF_20091021_01}" )--ÄúµÄ¹¦Á¦ÊÇÂúµÄ£¬²»ĞèÒªÊ¹ÓÃ¹¦Á¦µ¤£¡
        return 0
	else
	    return 1;
	end
 --²»ĞèÒªÈÎºÎÌõ¼ş£¬²¢ÇÒÊ¼ÖÕ·µ»Ø1.
end

--**********************************
--ÏûºÄ¼ì²â¼°´¦ÀíÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜÏûºÄµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ.
--·µ»Ø1£ºÏûºÄ´¦ÀíÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÏûºÄ¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ.
--×¢Òâ£ºÕâ²»¹â¸ºÔğÏûºÄµÄ¼ì²âÒ²¸ºÔğÏûºÄµÄÖ´ĞĞ.
--**********************************
function x390102_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 0;
end

--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©.
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü.
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x390102_OnActivateOnce( sceneId, selfId )
	--local VIP = LuaFnGetAccoutVipLevel(sceneId,selfId)
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local VIP = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ĞŞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	local nPower = GetMissionData( sceneId, selfId, XIULIAN_GONGLI )
	local nPower_Fin = nPower + 100
	if nPower_Fin > 100 then
		nPower_Fin = 100
	end
	SetMissionData(sceneId, selfId, XIULIAN_GONGLI, nPower_Fin);
	x390102_NotifyTips( sceneId, selfId, "#{XLGLZHF_20091021_03}" )--Ê¹ÓÃ³É¹¦£¬¹¦Á¦ÖµÒÑ¾­»Ö¸´µ½100/100

	local nDayCount = GetMissionDataEx(sceneId,selfId,MD_GONGLIDAN_DATA)
	nDayCount = nDayCount + 1
	SetMissionDataEx(sceneId,selfId,MD_GONGLIDAN_DATA,nDayCount)
	
    if VIP <= 1 then
		x390102_NotifyTips( sceneId, selfId, "BÕn m²i ngày có th¬ dùng công lñc ğan 15 viên, hi®n tÕi ğã dùng"..tostring(nDayCount).."viên, vçn có th¬ dùng"..tostring(15 - nDayCount).."viên " )
    else
		local VIP_ADD = ceil(VIP * 2.5) + 15
		x390102_NotifyTips( sceneId, selfId, "BÕn là VIP"..VIP.."hµi viên, m²i ngày có th¬ dùng công lñc ğan"..VIP_ADD.."viên, hi®n tÕi ğã dùng"..tostring(nDayCount).."viên, vçn có th¬ dùng"..tostring(VIP_ADD - nDayCount).."viên " )
    end
	return 1;
end

--**********************************
--Òıµ¼ĞÄÌø´¦ÀíÈë¿Ú£º
--Òıµ¼¼¼ÄÜ»áÔÚÃ¿´ÎĞÄÌø½áÊøÊ±µ÷ÓÃÕâ¸ö½Ó¿Ú.
--·µ»Ø£º1¼ÌĞøÏÂ´ÎĞÄÌø£»0£ºÖĞ¶ÏÒıµ¼.
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x390102_OnActivateEachTick( sceneId, selfId)
	return 1; --²»ÊÇÒıµ¼ĞÔ½Å±¾, Ö»±£Áô¿Õº¯Êı.
end

--**********************************
-- ÆÁÄ»ÖĞ¼äĞÅÏ¢ÌáÊ¾
--**********************************
function x390102_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
