 --ÈýÉñ±¦ÏäNPC--Ð«×ÓÖÆ×÷  QQ718805400
x894007_g_ScriptId = 894007

x894007_g_BoxT ={20310167,20800033,30600084,38000448,38000952, 38001105,20301010,39901012,20501003,20502003, 39910003,39910004,39910005,39910006,39900000} --½ð²ÏË¿¡¢¾ÅÌìÓñËê¡¢×ÏÎ¢ÁéÆÆ¡¢Îå¶¾Öé¡¢40Ç¿»¯¡¢Ê¥ÊÞÖ®»ê¡¢ÌìµØÐþ¾§
x894007_g_BoxD ={20310167,20800033,30600084,38000448,38000952, 38001104,38000531,10156100,20501003,20502002, 39910002,39910003,39910004,39910005,39910006}
x894007_g_BoxR ={20310167,20800033,30600084,38000448,38000952, 38001103,30505806,30501171,20501002,20502002, 39910001,39910002,39910003,39910004,39910005}

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x894007_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
	   local BoxName = GetName(sceneId,targetId)
	   if BoxName == "Tam Th¥n Bäo Rß½ng - Thiên" then
	      AddText( sceneId,"    Bäo rß½ng này huy­n cänh nh¤t tinh hoa ch² tÕi, ngû hành chi lñc mãnh li®t mênh mông, kì nµi s· hàm #YcØu thiên ng÷c toái #Wnh¤t h§u hînh, nhßng c¥n l¤y lßþng l¾n #GCôn Ngô Chi Lñc #Wlà dçn có th¬ m·.#r#G nh¡c nh·: M· Bäo rß½ng này c¥n tiêu hao 1 cái Côn Ngô tiên thßþc, tÕm th¶i m· sau khi không th¬ m· cái khác Tam Th¥n Bäo Rß½ng." )
	      AddNumText( sceneId, x894007_g_ScriptId, "m· thiên tñ bäo rß½ng", 6, 1 )
           elseif BoxName == "Tam Th¥n Bäo Rß½ng - Ð¸a" then
	      AddText( sceneId,"    Bäo rß½ng này tø lßþng l¾n huy­n cänh chi tinh hoa, ngû hành chi lñc khí tr¶i lßþn l¶, kì nµi s· hàm #YcØu thiên ng÷c toái #Wtß½ng ð¯i h§u hînh, nhßng c¥n l¤y giác nhi«u  Côn Ngô Chi Lñc là dçn có th¬ m·.#r#G nh¡c nh·: M· Bäo rß½ng này c¥n tiêu hao 1 cái Côn Ngô Bí Thñc, tÕm th¶i m· sau khi không th¬ m· cái khác Tam Th¥n Bäo Rß½ng." )
	      AddNumText( sceneId, x894007_g_ScriptId, "m· ð¸a tñ bäo rß½ng", 6, 2 )
           else
	      AddText( sceneId,"    Bäo rß½ng này tø huy­n cänh chi tinh hoa, ngû hành chi lñc ¦n ¦n lµ ra, kì nµi s· hàm #YcØu thiên ng÷c toái #W, ðánh bÕi tam th¥n huy­n tßþng có th¬ m·.#r#G nh¡c nh·: M· Bäo rß½ng này không c¥n tiêu hao Côn Ngô Bí Thñc, nhßng m· sau khi không th¬ m· cái khác Tam Th¥n Bäo Rß½ng." )
	      AddNumText( sceneId, x894007_g_ScriptId, "m· nhân tñ bäo rß½ng", 6, 3 )
	   end
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x894007_OnEventRequest( sceneId, selfId, targetId, eventId)

end

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x894007_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
--¹Ø±Õ¶Ô»°¿ò
--**********************************
function x894007_CloseMe(sceneId, selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)
end

