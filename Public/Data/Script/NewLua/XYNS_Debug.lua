-- µ÷ÊÔ½Å±¾
-- by ĞÄÓïÄÑËß<437723442@qq.com>

-- ½Å±¾ID
x666888_g_scriptId = 666888
x666889_g_scriptId = 666889
--**********************************
--½»»¥Èë¿Ú
--**********************************
function x666888_OnDefaultEvent(sceneId,selfId)
	BeginEvent(sceneId)
		AddNumText(sceneId, x666889_g_scriptId, "#Gğ¥y huyªt ğ¥y nµ", 6, 4)
		AddNumText(sceneId, x666889_g_scriptId, "#cffcc00Lînh kim nguyên bäo", 6, 1)
		AddNumText(sceneId, x666889_g_scriptId, "#cffcc00Lînh ti«n vàng", 6, 8)
		AddNumText(sceneId, x666889_g_scriptId, "#cffcc00Lînh 1 tri®u kinh nghi®m", 6, 9)
		-- AddNumText(sceneId, x666889_g_scriptId, "#cffcc00TÕm th¶i bäo trì thông báo", 6, 7)
		-- AddNumText(sceneId, x666889_g_scriptId, "#cffcc00Ki¬m tra nhân s¯ Bän Ğ° hi®n tÕi", 6,10)
		AddNumText(sceneId, x666889_g_scriptId, "#cffcc00Giáo trß¶ng hoÕt ğµng BOSS", 6,11)
		AddNumText(sceneId, x666889_g_scriptId, "#cffcc00Giáo trß¶ng hoÕt ğµng BOSS Xóa", 6,12)
		-- AddNumText(sceneId, x666889_g_scriptId, "#cffcc00LÕc Dß½ng tr°ng cây", 6, 16)
		AddNumText(sceneId, x666889_g_scriptId, "#cffcc00GM TrÕng thái m·", 6, 6)
		AddNumText(sceneId, x666889_g_scriptId, "#GV§n chuy¬n nhanh", 6, 17)
		AddNumText(sceneId, x666889_g_scriptId, "ChÕy thØ Lua", 6, 18)
		AddNumText(sceneId, x666889_g_scriptId, "#GCông cø GM", 6, 19)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,-1)
	return
end


function x666888_IsSkillLikeScript( sceneId, selfId)
	return 1
end
-- Õâ¸öº¯ÊıÃ»ÓĞÊ²Ã´ÓÃ£¬µ«ÊÇ±ØĞëÓĞ
function x666888_CancelImpacts( sceneId, selfId )
	return 0
end
--**********************************
--Ìõ¼ş¼ì²âÈë¿Ú£º
--ÏµÍ³»áÔÚ¼¼ÄÜ¼ì²âµÄÊ±¼äµãµ÷ÓÃÕâ¸ö½Ó¿Ú£¬²¢¸ù¾İÕâ¸öº¯ÊıµÄ·µ»ØÖµÈ·¶¨ÒÔºóµÄÁ÷³ÌÊÇ·ñÖ´ĞĞ¡£
--·µ»Ø1£ºÌõ¼ş¼ì²âÍ¨¹ı£¬¿ÉÒÔ¼ÌĞøÖ´ĞĞ£»·µ»Ø0£ºÌõ¼ş¼ì²âÊ§°Ü£¬ÖĞ¶ÏºóĞøÖ´ĞĞ¡£
--**********************************
function x666888_OnConditionCheck( sceneId, selfId )
x666888_OnDefaultEvent(sceneId,selfId)
	return 1
end
function x666888_OnDeplete( sceneId, selfId )
	return 1
end

--**********************************
--Ö»»áÖ´ĞĞÒ»´ÎÈë¿Ú£º
--¾ÛÆøºÍË²·¢¼¼ÄÜ»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¾ÛÆø½áÊø²¢ÇÒ¸÷ÖÖÌõ¼ş¶¼Âú×ãµÄÊ±ºò£©£¬¶øÒıµ¼
--¼¼ÄÜÒ²»áÔÚÏûºÄÍê³Éºóµ÷ÓÃÕâ¸ö½Ó¿Ú£¨¼¼ÄÜµÄÒ»¿ªÊ¼£¬ÏûºÄ³É¹¦Ö´ĞĞÖ®ºó£©¡£
--·µ»Ø1£º´¦Àí³É¹¦£»·µ»Ø0£º´¦ÀíÊ§°Ü¡£
--×¢£ºÕâÀïÊÇ¼¼ÄÜÉúĞ§Ò»´ÎµÄÈë¿Ú
--**********************************
function x666888_OnActivateOnce( sceneId, selfId )

	return 1;
end
--**********************************
--ÌáÊ¾º¯Êı
--**********************************
function x666888_tips(sceneId, selfId, Tip)
	BeginEvent(sceneId)
		AddText(sceneId, Tip)
	EndEvent(sceneId)
	DispatchMissionTips(sceneId, selfId)
end