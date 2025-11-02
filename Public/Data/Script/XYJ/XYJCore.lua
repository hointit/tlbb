--**********************************
--ºËĞÄ²Ù×÷ÖĞ×ªÕ¾
--¡¾20190520¡¿´Ë´¦²»ÔÙ×öÖĞ×ªÊ¹ÓÃ£¬AllowableScriptFuncÉÏÏŞÒÑÀ©³äÖÁ2048£¬¿Í»§¶ËÖ±´«ÒÔÌá¸ßĞ§ÂÊ,ºóÀ´ÕßÇëÎğÔÙ´ÎÊ¹ÓÃ´Ë½Å±¾£¡£¡£¡
--Author£ºSunyan
--QQ:857904341
--**********************************
x990000_g_scriptId = 990000
x990000_String = {}

--**********************************
---ÄÚ²¿GM¹¤¾ß¾ÍĞ´Õâ°É£¬²»ĞÂÔö½Å±¾ÁË
---Òª¸øË­Ë¢ÉÏË­ºÅ¾ÍĞĞÁË¡£
---GM¹¤¾ßÃÜÂëÔÚeprize.luaµÄ   if card == "!!OpenGMServer"  then  !!OpenGMServer ĞŞ¸ÄÕâ¸ö¾ÍĞĞ
--**********************************
function x990000_OpenServerGM(sceneId,selfId)
         -- AddGlobalCountNews(sceneId,"½øÈëGM¹¤¾ß")
         DispatchUICommand(sceneId,selfId, 20200427)
end

--**********************************
-- GM¹¤¾ßº¯Êı
--**********************************
function x990000_GMToolType(sceneId,selfId,nType,isWho,arg2)
         if GetMissionFlag(sceneId,selfId,MF_ActiveJuCard) ~= 1 then
		    x990000_BanID( sceneId, selfId) --É±ËÀ½ÇÉ«
		    return
		 end
		 if nType == 1 then 	--Ôª±¦
		    if isWho == 1 then	--Ôö¼Ó
			YuanBao(sceneId,selfId,-1,1,arg2)
			elseif isWho == 2 then--¼õÉÙ
            YuanBao(sceneId,selfId,-1,2,arg2)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 2 then 	--µÀ¾ß
		    if isWho == 1 then	--Ôö¼Ó
			TryRecieveItem(sceneId,selfId,arg2,1)
			elseif isWho == 2 then--¼õÉÙ
            LuaFnDelAvailableItem(sceneId,selfId,arg2,1)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 3 then 	--½ğ±Ò
		    if isWho == 1 then	--Ôö¼Ó
			AddMoney(sceneId,selfId,arg2*10000)
			elseif isWho == 2 then--¼õÉÙ
            LuaFnCostMoney( sceneId, selfId, arg2*10000);
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 4 then 	--°óÔª
		    if isWho == 1 then	--Ôö¼Ó
			ZengDian(sceneId,selfId,-1,1,arg2)
			elseif isWho == 2 then--¼õÉÙ
            ZengDian(sceneId,selfId,-1,2,arg2)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 5 then 	--¸£Â»µã
		    if isWho == 1 then	--Ôö¼Ó
			SetMissionData(sceneId,selfId,XYJ_XYZ,GetMissionData(sceneId,selfId,XYJ_XYZ)+arg2)
			elseif isWho == 2 then--¼õÉÙ
            SetMissionData(sceneId,selfId,XYJ_XYZ,GetMissionData(sceneId,selfId,XYJ_XYZ)-arg2)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 6 then 	--ºìÀû
		    if isWho == 1 then	--Ôö¼Ó
			SetMissionData(sceneId,selfId,XYJ_XYZ,GetMissionData(sceneId,selfId,XYJ_HONGLI)+arg2)
			elseif isWho == 2 then--¼õÉÙ
            SetMissionData(sceneId,selfId,XYJ_XYZ,GetMissionData(sceneId,selfId,XYJ_HONGLI)-arg2)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 7 then 	--µÈ¼¶
		    if isWho == 1 then	--Ôö¼Ó
			SetLevel(sceneId,selfId,GetLevel(sceneId,selfId)+arg2)
			elseif isWho == 2 then--¼õÉÙ
            SetLevel(sceneId,selfId,GetLevel(sceneId,selfId)-arg2)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end
		 if nType == 8 then 	--ÃÅÅÉ
		    if isWho == 1 then	--Ôö¼Ó
			 LuaFnJoinMenpai(sceneId, selfId, selfId, arg2-1)
			end
			x990000_Msg(sceneId, selfId, "Thao tác thành công!")
		    return
		 end

end

--**********************************
--ÊÂ¼ş½»»¥Èë¿Ú
--**********************************
function x990000_XYJCall( sceneId, selfId, A, B, C, D, E, F)
--x990000_Msg(sceneId, selfId, "A£¡"..A)
	if A == 1 then  --ÈÎÎñ¸ú×Ù[´Ë´¦ÕûºÏÒ»ÏÂ]
	    BeginUICommand(sceneId)
	    EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId, 201805211) --ÈÎÎñ×·×Ù
		
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 201805212) --»î¶¯×·×Ù
	    return
    end
	if A == 2 then  --»î¶¯¸ú×Ù
	    BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 201805212)
	    return
    end
	if A == 3 then  --PlayerQuick Ç©µ½ ½çÃæ
	    if GetLevel(sceneId,selfId) < 15 then
			x990000_Msg(sceneId, selfId, "Mu¯n nhân v§t c¤p t¾i c¤p 15 m¾i có th¬ tiªn hành ğánh d¤u!")
			return
		end
        CallScriptFunction( 990006, "QianDaoOpen",sceneId,selfId)
	    return
    end
	if A == 4 then  --»î¶¯ÁĞ±í
	    CallScriptFunction( 990012, "OpenCampaginList",sceneId,selfId)
	    return
    end
	if A == 5 then  --VIP¹¦ÄÜ
		CallScriptFunction(999995, "OpenLayout", sceneId, selfId)
	    return
    end
	if A == 6 then  --PlayerQuick
	    x990000_Msg( sceneId, selfId, "XYJ PlayerQuick:: 2019060302")
	    return
    end
	if A == 7 then  --PlayerQuick
	    x990000_Msg( sceneId, selfId, "XYJ PlayerQuick:: 7")
	    return
    end
	if A == 8 then  --PlayerQuick
	    x990000_Msg( sceneId, selfId, "XYJ PlayerQuick:: 8")
	    return
    end
	if A == 9 then  --PlayerQuick
	    x990000_Msg( sceneId, selfId, "XYJ PlayerQuick:: 9")
	    return
    end
	if A == 10 then  --PlayerQuick
	    x990000_Msg( sceneId, selfId, "XYJ PlayerQuick:: 10")
	    return
    end
	if A == 11 then  --PlayerQuick
	    x990000_Msg( sceneId, selfId, "XYJ PlayerQuick:: 11")
	    return
    end
	if A == 12 then  --ĞÂÊÖ»¶ÀÖÔÂ
	    CallScriptFunction(990016, "OpenLayout",sceneId,selfId)
	    return
    end
	if A == 13 then  --¿Í·şÁ´½Ó
	    x990000_ShowWebLink(sceneId,selfId,6)
	    return
    end
	if A == 14 then  --³äÖµÁ´½Ó
	   x990000_ShowWebLink(sceneId,selfId,7)
	    return
    end
	if A == 15 then  --Ôª±¦¶Ò»»
		CallScriptFunction( PRIZE_SCRIPT_ID, "AskPoint", sceneId, selfId )
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, -1 )--ËæÉí¶Ò»»£¬³¤´°¿Ú
			UICommand_AddInt( sceneId, 1000)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2001 )
	    return
    end
	
	
	--2021-1-26 13:33:38 ÆôÓÃĞÂID
	if A == 16 then  --½ğ¿ÀÀ¬¶Ò»»
		CallScriptFunction( PRIZE_SCRIPT_ID, "AskPoint", sceneId, selfId )
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, -1 )--ËæÉí¶Ò»»£¬³¤´°¿Ú
			UICommand_AddInt( sceneId, 1000)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20200310 )
	    return
    end	
	if A == 17 then  --ÃÅÅÉÊÖ²á
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,GetSex(sceneId,selfId))
		EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  20180902)
		return
    end
		
	if A == 18 then  --·¢É«ÊÕ²Ø-¸ü»»·¢É«(·¢É«´æ´¢Âú)¡¾´ËÕ¼ÓÃÔİÊ±·Ï³ı¡¿
	    x990000_Msg( sceneId, selfId, "XYJ ChangeHairColor:: "..B)
	    return
    end
	if A == 19 then  --ÃÅÅÉÊÖ²áÌá½»
	    x990000_Msg( sceneId, selfId, "XYJ SetMenPai() ID:: "..B)
	    return
    end
	if A == 20 then  --Í·Ïñ¿ò-É¾³ı
	    CallScriptFunction(801011, "DelHeadFrame",sceneId,selfId,B)
	    return
    end
	if A == 21 then  --Í·Ïñ¿ò-Ê¹ÓÃ
	    CallScriptFunction(801011, "ChangeHeadLayout",sceneId,selfId,B,C)
	    return
    end
	if A == 22 then  --Í·Ïñ¿ò-¼¤»î
	    CallScriptFunction(801011, "ActiveHeadFrame",sceneId,selfId,B,C)
	    return
    end
	if A == 24 then  --·¢ĞÍÏµÍ³-¸ü»»·¢ĞÍ
	    CallScriptFunction(801010, "FinishAdjust",sceneId,selfId,B)
	    return
    end
	if A == 25 then
	    CallScriptFunction(2086,"TransPort",sceneId,selfId,B,C)
	   return
	end
	--//////////////////////////////////
	--ÈºĞÛ·âÉÍ
	if A == 26 then
		if not B or B < 0 or B > 7 then 
			return 
		end
		CallScriptFunction((195002), "QXFSDwUI",sceneId, selfId,B)
		return
	end
	--ÈºĞÛ·âÉÍ
	if A == 27 then  --²ÄÁÏºÏ³É
	    CallScriptFunction(900011, "MatirCompose", sceneId, selfId,B,C,D)
		return
    end
	if A == 28 then --Ë¢ĞÂINFO2µÄĞÅÏ¢
		CallScriptFunction(990014, "KVK_OPT_XYJ", sceneId, selfId,1,B)
	    return
	end
	if A == 29 then  --ÓÒ¼ü--ÉêÇëÈëÍÅ
        CallScriptFunction( 900006, "Tuan_Duis",sceneId,selfId,0,B,C)--0ÉêÇë 1½¨Á¢
        return
    end
	if A == 31 then  --[Ç©µ½ÏµÍ³]Ç©µ½
	    CallScriptFunction( 990006, "QianDaoWrite",sceneId,selfId)
	    return
    end
	if A == 32 then --»îÔ¾ºÀÀñ-´ò¿ª
	    CallScriptFunction(990012, "OpenHaoLiLayout",sceneId,selfId,2)
	    return
	end
	if A == 33 then --»îÔ¾ºÀÀñ£¬Áì½±
	    CallScriptFunction(990012, "GetHuoYueHaoLi",sceneId,selfId,B)
	    return
	end

	if A == 34 then --»îÔ¾ºÀÀñ-´ò¿ª[ÌØÊâ]
	    CallScriptFunction(990012, "OpenHaoLiLayout",sceneId,selfId,B)
	    return
	end
	
	if A == 35 then  --[¸£ÀûÏµÍ³]»ØÀ¡½±Àø
	    CallScriptFunction(990006, "OpenHuiKui",sceneId,selfId,1)
	    return
    end
	
	if A == 36 then  --[¸£ÀûÏµÍ³]Éı¼¶½±Àø
	    x990000_Msg( sceneId, selfId, "LEVELUP")
	    return
    end
	
	if A == 37 then  --[¸£ÀûÏµÍ³]×ÊÔ´ÕÒ»Ø  ¡¾Ôİ²»¿ª·Å£¬¾´ÇëÆÚ´ı¡¿
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 0 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 1000000112 )
	    x990000_Msg(sceneId,selfId,"Chßa ğßşc m·, vui lòng ch¶ ğşi!")
	    return
    end
	
	if A == 38 then  --[¸£ÀûÏµÍ³]¹¤×ÊÈÎÎñ
	    CallScriptFunction(002102, "OpenSalaryLayout",sceneId,selfId)
	    return
    end
	
	if A == 39 then  --[¸£ÀûÏµÍ³]Ã¿ÖÜÌØ»İ
	    CallScriptFunction(990006, "WeekTeHui",sceneId,selfId)
	    return
    end
	if A == 40 then  --¡¾Ò×Èİ¸ó¡¿-´ò¿ªÒ×Èİ¸ó
		CallScriptFunction(900028, "OpenShopDresser",sceneId,selfId)		
	    return
    end
	if A == 41 then  --¡¾Ò×Èİ¸ó¡¿-¸üĞÂ¸½Ìå¡¢ÑÕÉ«µ±Ç°Ñ¡Ïî
	    x990000_Msg( sceneId, selfId, "XYJ UpdateDress()nModelId "..B.."  g_Def_HuanseValue "..C)
	    return
    end
	if A == 42 then  --¡¾Ò×Èİ¸ó¡¿-¸öĞÔ»¯Á³ĞÍÇĞ»»
	    x990000_Msg( sceneId, selfId, "XYJ ChangeFace() "..B)
	    return
    end
	if A == 43 then  --¡¾Ò×Èİ¸ó¡¿-¸öĞÔ»¯·¢ĞÍÇĞ»»
	    x990000_Msg( sceneId, selfId, "XYJ ChangeHair() "..B)
	    return
    end
	if A == 44 then  --¡¾Ò×Èİ¸ó¡¿-¸öĞÔ»¯Í·ÏñÇĞ»»
	    x990000_Msg( sceneId, selfId, "XYJ ChangeHead() "..B)
	    return
    end
	if A == 45 then  --¡¾Ò×Èİ¸ó¡¿-¸öĞÔ»¯Í·Ïñ±ß¿òÇĞ»»
	    x990000_Msg( sceneId, selfId, "XYJ ChangeHeadFrame() "..B)
	    return
    end
	if A == 46 then  --¡¾Ò×Èİ¸ó¡¿-¸öĞÔ»¯·¢É«ÇĞ»»
	    x990000_Msg( sceneId, selfId, "XYJ ChangeHairColor() "..B)
	    return
    end
	if A == 47 then  --¡¾Ò×Èİ¸ó¡¿-¸öĞÔ»¯¸½ÌåÇĞ»»
	    x990000_Msg( sceneId, selfId, "XYJ ChangeFUTI() "..B)
	    return
    end
	if A == 48 then  --¡¾Ò×Èİ¸ó¡¿-Á³ĞÍÉ¾³ı
	    x990000_Msg( sceneId, selfId, "XYJ FaceDel() "..B)
	    return
    end
	if A == 49 then  --¡¾Ò×Èİ¸ó¡¿-·¢ĞÍÉ¾³ı
	    x990000_Msg( sceneId, selfId, "XYJ FaceDel() "..B)
	    return
    end
	if A == 50 then  --¡¾Ò×Èİ¸ó¡¿-Í·ÏñÉ¾³ı
	    x990000_Msg( sceneId, selfId, "XYJ FaceDel() "..B)
	    return
    end
	if A == 51 then  --¡¾Ò×Èİ¸ó¡¿-Í·Ïñ±ß¿òÉ¾³ı
	    x990000_Msg( sceneId, selfId, "XYJ FaceDel() "..B)
	    return
    end
	if A == 52 then  --¡¾Ò×Èİ¸ó¡¿-·¢É«É¾³ı
	    x990000_Msg( sceneId, selfId, "XYJ FaceDel() "..B)
	    return
    end
	if A == 53 then  --¡¾Ê±×°È¾É«¡¿-¿Í»§¶ËÌá½»
	    --CallScriptFunction(900007, "OnDressPaint",sceneId,selfId,B)
	    return
    end
	if A == 54 then  --±¦Ê¯ºÏ³É
	    CallScriptFunction(900011, "GemCompose", sceneId, selfId,B,C,D,E)
        return
    end

	if A == 56 then  --´ò¿ª½ÚÈÕ½±Àø
	    CallScriptFunction(990006, "OpenHolidayGift",sceneId,selfId)
	    return
    end
	if A == 57 then  --[¸£ÀûÏµÍ³]Ã¿ÖÜÌØ»İ-¹ºÂò
	    CallScriptFunction(990006, "WeekTeHuiBuy",sceneId,selfId,B)
	    return
    end
	if A == 58 then  --ÉñÃØÉÌµê--¹ºÂò
--	    CallScriptFunction(002108, "BuyMysticItem",sceneId,selfId,B)
	    return
    end
	if A == 59 then  --ÎäÒâ£ºÄÚÏ¢ÕÒ»Ø
        CallScriptFunction( 900002, "FindOutNeiXi",sceneId,selfId,B)
        return
    end

	if A == 62 then  --¡¾Ê±×°È¾É«¡¿-¿Í»§¶ËÌá½»È·ÈÏ
	    --CallScriptFunction(900007, "OnDressPaint_OK",sceneId,selfId,B)
	    return
    end
	if A == 63 then  --[Ç©µ½ÏµÍ³]²¹Ç©
	    CallScriptFunction( 990006, "QianDaoReWrite_OK",sceneId,selfId,B)
	    return
    end
	if A == 64 then  --[Ç©µ½ÏµÍ³]È«²¿²¹Ç©È·ÈÏ
	    CallScriptFunction( 990006, "QianDaoReWriteALL_OK",sceneId,selfId)
	    return
    end
	if A == 65 then  --[»úÔµÃØ±¦]¹ºÂòÈ·ÈÏ
	    CallScriptFunction(990009, "BuyFromJYMB_OK", sceneId, selfId,B)
        return
    end
	
	if A == 66 then  --[Ê±×°È¾É«]×Ô¶¯È¾É«
        return
    end
	
	if A == 67 then  --[±¦Ê¯ÏâÇ¶]±¦Ê¯ÏâÇ¶£¬ÍêÉÆÔ­ÓĞ·½°¸

    end

	if A == 69 then --×î½ü¹ºÂò»Ø¹º
		CallScriptFunction(900022, "BuyRecentItem", sceneId, selfId,B)
        return
	end
	if A == 70 then --È·ÈÏ×¢Ïú×Ï½ğÓÎÁú¿¨
		CallScriptFunction(889678, "IsCanDeleteServiceOK", sceneId, selfId)
        return
	end
	if A == 71 then --È·ÈÏÁ¢¼´Íâ¹ÛÉúĞ§
		LuaFnUpdateHumanEquipDataToTarget(sceneId,selfId,selfId)
        return
	end
	if A == 100 then  --ÕäÊŞÒ»¼üĞ¶×°
	    CallScriptFunction(900009, "PenEquipOnOff", sceneId, selfId,1,B)
        return
    end
	if A == 101 then  --ÕäÊŞ·ÖÀë
	    CallScriptFunction(900009, "PetCurrent", sceneId, selfId,2,B)
        return
    end
	if A == 102 then  --ÕäÊŞ¸½Ìå
	    CallScriptFunction(900009, "PetCurrent", sceneId, selfId,0,B)
        return
    end
	if A == 103 then  --ÕäÊŞ×°±¸È¡Ïû
	    CallScriptFunction(900009, "PenEquipOnOff", sceneId, selfId,0,B,C)
        return
    end
	if A == 104 then  --ÕäÊŞBUFFË¢ĞÂ
	    x990000_Msg( sceneId, selfId, "XYJ Pet_ReBuff() 104")
        return
    end
	if A == 105 then  --ÕäÊŞĞ¯´øÉÏÏŞÔö¼Ó
--	    CallScriptFunction(900009, "PetAddItem", sceneId, selfId,B)
        return
    end
	if A == 106 then  --ÕäÊŞÌØÊâÊôĞÔÊı¾İË¢ĞÂ
	    CallScriptFunction(900009, "Refresh_SpecialData", sceneId, selfId)
        return
    end
	if GetLevel(sceneId,selfId) >= 55 then --55¼¶ÏÂ²»´«Êä
		if A == 107 then  --ÕäÊŞ½ø½×Êı¾İË¢ĞÂ{Êı¾İÁ¿´ó}
			CallScriptFunction(900009, "Refresh_UpdateData", sceneId, selfId)
			return
        end
	end
    if A == 108 then --[VIP]VIP¹¦ÄÜÏìÓ¦Çø
	    CallScriptFunction(999995, "VIP_Function", sceneId, selfId ,B)
		return
	end
	if A == 109 then --¡¾ÕäÊŞ¡¿ÕäÊŞ»Ã»¯
	    x990000_Msg( sceneId, selfId, "PET HUANHUA hid "..B.." lid "..C.." m_NewModel "..D)
		return
	end
	if A == 117 then --[Ìì»ú½õÄÒ]-È·ÈÏÉ¾³ı
	    CallScriptFunction(900017, "DelALL_OK", sceneId, selfId)
		return
	end
	if A == 118 then --[Ìì»ú½õÄÒ]-È«²¿È¡³öÈ·ÈÏ
	    CallScriptFunction(900017, "OutPutALLTJJN_OK", sceneId, selfId)
		return
	end
	--///////////////////////////Fuli_StrongRoad_DiaoWen///////////////////////////////////////
	if A == 119 then --ÁìÈ¡µñÎÆÈÚºÏ·û
	    CallScriptFunction(990006, "GetHuiKuiGift",sceneId,selfId,3,B)
	    return
	end
	if A == 120 then --ÁìÈ¡ÁìÈ¡½ğµ¤
	    CallScriptFunction(990006, "GetHuiKuiGift",sceneId,selfId,1,B)
	    return
	end
	if A == 121 then --ÁìÈ¡ÁìÈ¡½ğµ¤
	    CallScriptFunction(990006, "GetHuiKuiGift",sceneId,selfId,2,B)
	    return
	end
	if A == 122 then --´ò¿ªË«ÊôĞÔµñÎÆ
	    CallScriptFunction(990006, "OpenHuiKui",sceneId,selfId,1)
	    return
	end
	if A == 123 then --´ò¿ªÓşÂúÇ¬À¤
	    CallScriptFunction(990006, "OpenHuiKui",sceneId,selfId,2)
	    return
	end
	if A == 124 then --´ò¿ªÓşÂúÇ¬À¤µÚ¶şÒ³
	    CallScriptFunction(990006, "OpenHuiKui",sceneId,selfId,3)
	    return
	end
	--///////////////////////////Fuli_StrongRoad_DiaoWen///////////////////////////////////////
	if A == 1000 then  --ÓùÊŞµãÎ»¼¤»î
	    CallScriptFunction(900000, "PetMasterActive", sceneId, selfId, B)
        return
    end
	if A == 1001 then  --ÓùÊŞ--Êı¾İ³õÊ¼»¯¡¾×¢Òâ´Ë´¦Îª·şÎñÆ÷µ÷ÓÃ¡¿
	    if B == "Server_Function" then
			SetMissionData( sceneId, selfId, YUSHOU_QILING,0)
			SetMissionData( sceneId, selfId, YISHOU_POINT,0)
			return
		else
			x990000_Msg( sceneId, selfId, "ERROR:ServerCall()...Fail!!!")
			x990000_Msg( sceneId, selfId, "An toàn h® th¯ng ki¬m tra ğªn phi pháp bóp méo Client!")
			x990000_BanID(sceneId, selfId)
		end
    end
	if A == 1002 then  --ÎäÒâÁ·Æø  ¼Óµã
        return
    end
    if A == 1003 then  --ÎäÒâ»¯Æø  È¡ÏûÄ³Î»Ò»¸öµãÊı£¬¼Óµ½ÆäËûÎ»
        return
    end
    if A == 1004 then  --ÎäÒâ¼¼ÄÜÑĞÏ°
        return
    end
    if A == 1005 then  --ÎäÒâ¼¼ÄÜÒÅÍü
        return
    end
	if A == 1006 then  --ÎäÒâÒ»¼üÏ´µã
	    x990000_Msg( sceneId, selfId, "XYJ WUYIFun:: 1006")
        return
    end
	if A == 1008 then  --ÎäÒâ£º¶³½á
        return
    end
	--====================ìÅ×°ÏµÍ³====================

	if A == 1009 then --¹ºÂòìÅ×°
        CallScriptFunction( 900021, "BuyIMItem",sceneId,selfId,B,C,D,E,F)
        return
    end
	if A == 1010 then --´ò¿ªìÅ×°ÉÌ³Ç
	    if GetLevel(sceneId,selfId) < 20 then
			x990000_Msg( sceneId, selfId, "µÈ¼¶²»×ã20¼¶£¬ÉĞ²»ÄÜÊ¹ÓÃìÅ×°ÉÌ³Ç"  )	
			return
		end
	    CallScriptFunction( 900021, "OpenIMShop",sceneId,selfId,B)
		return
	end
	if A == 1011 then --´ò¿ªìÅ×°ÒÂ¹ñ
	    CallScriptFunction( 900021, "OpenIMFitting",sceneId,selfId)
		return
	end
	if A == 1012 then --µã»÷ìÅ×°ÒÂ¹ñ°´Å¥
	    x990000_Msg( sceneId, selfId, "XYJ "..B)
		return
	end
	if A == 1013 then --É¾³ıìÅ×°
	    CallScriptFunction( 900021, "DeleteIMShowData",sceneId,selfId,B)
		return
	end
	if A == 1014 then --É¾³ıìÅ×°¡¾È·ÈÏ¡¿
	    CallScriptFunction( 900021, "DeleteIMShowData_OK",sceneId,selfId,B)
		return
	end
	if A == 1015 then --ÁÄÌì´°¿ÚìÅ×°ÇëÇó
	    CallScriptFunction( 900021, "RefreshInfoData",sceneId,selfId,B)
		return
	end
	if A == 1016 then --ÇëÇó¶ÔÏóìÅ×°
	    CallScriptFunction( 900021, "RefreshInfoData_Target",sceneId,selfId,B,C)
		return
	end
	--====================ìÅ×°ÏµÍ³====================
	if A == 1017 then --¡¾¾Ù±¨ÏµÍ³¡¿--¾Ù±¨Íæ¼Ò
	    x990000_Msg( sceneId, selfId, "Báo cáo thành công! BÕn báo cáo ID ngß¶i ch½i là "..B  )	
		return
	end
	if A == 1018 then --¡¾¶ÔÏó¡¿ÕäÊŞÊı¾İ
	    CallScriptFunction( 900005, "GetTargetPetData",sceneId,selfId,B)
		return
	end
	if A == 1019 then --¡¾¶ÔÏó¡¿ÎäÒâÊı¾İ
	    CallScriptFunction( 900005, "GetTargetWuYiData",sceneId,selfId,B)
		return
	end
	if A == 1020 then --¡¾¶ÔÏó¡¿¾­Âö½çÃæ
	    CallScriptFunction( 900005, "GetTargetJingMaiData",sceneId,selfId,B)
		return
	end
	if A == 1021 then --¡¾¶ÔÏó¡¿Îä»ê½çÃæ
	    CallScriptFunction( 900005, "GetTargetWuHunData",sceneId,selfId,B)
		return
	end
	if A == 1022 then --¡¾ºìÀû¡¿ºìÀûÉÌµêÇëÇó
	    BeginUICommand(sceneId)
			--UICommand_AddInt(sceneId,1);
			EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId,2019012205)
	    x990000_Msg( sceneId, selfId, "SHOPA "..A.." SHOPB "..B  )	
	    return
	end
	--//////////»ÃÊÎÎäÆ÷
	if A == 1023 then --¡¾»ÃÊÎÎäÆ÷¡¿Éı¼¶Ìá½»
	    CallScriptFunction( 900018, "DecorateWeaponLeveUp",sceneId,selfId,B,C)
		return
	end
	if A == 1024 then --¡¾»ÃÊÎÎäÆ÷¡¿¶ÍÔìÌá½»
	    CallScriptFunction( 900018, "DecorateWeaponMade",sceneId,selfId,B)
		return
	end
	if A == 1025 then --¡¾»ÃÊÎÎäÆ÷¡¿¶ÍÔìÌá½»-È·ÈÏ
	    CallScriptFunction( 900018, "DecorateWeaponMade_OK",sceneId,selfId,B)
		return
	end
	if A == 1026 then --¡¾»ÃÊÎÎäÆ÷¡¿Éı¼¶Ìá½»-È·ÈÏ
	    CallScriptFunction( 900018, "DecorateWeaponLeveUp_OK",sceneId,selfId,B)
		return
	end
	if A == 1027 then --¡¾»ÃÊÎÎäÆ÷¡¿×ºÃÎÁéÊ¯¹ºÂòÈ·ÈÏ
	    CallScriptFunction( 900018, "DecorateWeaponBuyZMLS",sceneId,selfId,B)
		return
	end
	--//////////»ÃÊÎÎäÆ÷
	if A == 1028 then --ÎäÒâÄÚÏ¢ÕÒ»Ø-È·ÈÏ
	    CallScriptFunction( 900002, "FindOutNeiXi_Final",sceneId,selfId,B)
        return
	end
	if A == 1032 then --ÎåĞĞ±¦¼ø¹ºÂòÓñ»ªÁéÈª
		CallScriptFunction( 990018, "BuyMaterial_Wash",sceneId,selfId,B)
        return
	end
	if A == 1033 then --ÎåĞĞ±¦¼ø´ãÏ´Ìæ»»
		CallScriptFunction( 990018, "FiveElementsCohesion_Wash_Tihuan",sceneId,selfId,B)
        return
	end
	if A == 1034 then --ÎåĞĞ±¦¼øÖØ¾ÛÈ·ÈÏ
		CallScriptFunction( 990018, "FiveElementsCohesion_Rewash_OK",sceneId,selfId,B,C)
        return
	end
	if A == 1035 then --ÁîÅÆÉı½×
		CallScriptFunction( 880010, "LP_ShengJie",sceneId,selfId,B)
        return
	end
	if A == 1036 then --ÁîÅÆĞÇ¼¶ÌáÉı
		CallScriptFunction( 880010, "LP_LeveUpStar",sceneId,selfId,B,C)
        return
	end
	if A == 1037 then --ÁîÅÆĞÇ¼¶ÌáÉı¡¾×Ô¶¯¡¿
		CallScriptFunction( 880010, "RL_StarLevelup_Auto",sceneId,selfId,B)
        return
	end
	if A == 1038 then --ÁîÅÆ±¦ÖéÉı¼¶
		CallScriptFunction( 880010, "RsLevelUp_RL",sceneId,selfId,B,C)
        return
	end
	if A == 1039 then --ÁîÅÆ±¦ÖéÏâÇ¶
		CallScriptFunction( 880010, "RL_SetRs",sceneId,selfId,B,C,D)
        return
	end
	if A == 1040 then --ÁîÅÆ±¦ÖéÕª³ı
		CallScriptFunction( 880010, "RL_RemoveRs",sceneId,selfId,B,C)
        return
	end
	if A == 1041 then --ÁîÅÆ±¦Öé»÷Ëé
		CallScriptFunction( 880010, "ShreddingGem",sceneId,selfId,B)
        return
	end
	if A == 1042 then --ÁîÅÆÍØÕ¹ÊôĞÔÖØÏ´
		CallScriptFunction( 880010, "RlResetExAttr",sceneId,selfId,B,C,D,E,F)
        return
	end
	if A == 1043 then --ÁîÅÆ¼¼ÄÜÖØÏ´
		CallScriptFunction( 880010, "RL_SwitchSkill",sceneId,selfId,B,C)
        return
	end
	if A == 2000 then  --´ò¿ªÎäÒâ×İºá½çÃæ
	    if GetLevel(sceneId,selfId) < 85 then
			x990000_Msg( sceneId, selfId, "C¤p l¾n h½n ho£c b¢ng c¤p 85, m¾i có th¬ m· h® th¯ng Võ İ!"  )	
	        return
		end
	    BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,1);
			UICommand_AddInt(sceneId,0);
			UICommand_AddInt(sceneId,GetMissionDataEx(sceneId,selfId,MD_WUYI_YESTERDAT_KILL))
			EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId,201711091)
        return
    end
	if A == 2001 then  --´ò¿ªÎä»ê½çÃæ
	    if GetLevel(sceneId,selfId) < 65 then
			x990000_Msg( sceneId, selfId, "C¤p l¾n h½n ho£c b¢ng c¤p 65, m¾i có th¬ m· tu luy®n giao di®n!"  )	
	        return
		end
		CallScriptFunction(900004, "OpenWuHun",sceneId,selfId,1)
		return
    end
	if A == 2002 then  --´ò¿ª¾­Âö½çÃæ
	    if GetLevel(sceneId,selfId) < 90 then
			x990000_Msg( sceneId, selfId, "C¤p l¾n h½n ho£c b¢ng c¤p 90, m¾i có th¬ m· kinh mÕch h® th¯ng!"  )	
	        return
		end
	    CallScriptFunction(900003, "JingMai_E", sceneId, selfId)
        return
    end
	if A == 2003 then  --´ò¿ªĞŞÁ¶½çÃæ
	    if GetLevel(sceneId, selfId) < 70 then
	        x990000_Msg( sceneId, selfId, "C¤p l¾n h½n ho£c b¢ng c¤p 70, m¾i có th¬ m· tu luy®n giao di®n!"  )	
	        return
	    end	
		CallScriptFunction(900008, "OpenXiuLianLayout", sceneId, selfId)
        return
    end
	if A == 2004 then  --[»úÔµÃØ±¦]¹ºÂò
	    CallScriptFunction(990009, "BuyFromJYMB", sceneId, selfId,B)
        return
    end
	
	if A == 2005 then  --¡¾ĞŞÁ¶ÏµÍ³¡¿--ĞŞÁ¶
	    CallScriptFunction(900008, "AskXiuLianLevelUp", sceneId, selfId,B,C )
        return
    end
	if A == 2006 then  --¡¾ĞŞÁ¶ÏµÍ³¡¿--½ø½×ĞŞÁ¶
	    CallScriptFunction(900008, "AskXiuLianLevelUp1", sceneId, selfId,B,C )
        return
    end
	if A == 2007 then  --[»úÔµÃØ±¦]»ñÈ¡»úÔµÃØ±¦Êı¾İ
	    CallScriptFunction(990009, "ShowJYMBOnClient", sceneId, selfId)
        return
    end
	if A == 2008 then  --½ğÀ¼Õó·¨
	    if GetLevel(sceneId,selfId) < 45 then
			x990000_Msg( sceneId, selfId, "c¤p Cüa bÕn th¤p h½n c¤p 45, tÕm th¶i không th¬ sØ døng tr§n pháp!")
			return
	    end
		x990000_Msg( sceneId, selfId, "Tr§n pháp h® th¯ng tÕm th¶i chßa m·, vui lòng ch¶ ğşi!")
    end


	if A == 2013 then  --¡¾×°±¸¾«Í¨¡¿-×°±¸´ãÁ¶
	    CallScriptFunction(900013, "CuiLian", sceneId, selfId,B,C,D,E)
		return
    end
	if A == 2014 then  --¡¾×°±¸¾«Í¨¡¿-×°±¸´ãÁ¶Éı¼¶
	    CallScriptFunction(900013, "CuiLianLeveUp", sceneId, selfId,B,C)
		return
    end
	if A == 2015 then  --¡¾×°±¸¾«Í¨¡¿-×°±¸´ãÁ¶×ªÒÆ
	    --CallScriptFunction(900013, "Transfer", sceneId, selfId,B,C)
		return
    end
	if A == 2016 then  --¡¾×°±¸¾«Í¨¡¿-ÊÖ¹¤×°±¸²ğ½â
	    CallScriptFunction(900013, "Chaijie", sceneId, selfId,B,C)
		return
    end
	if A == 2017 then  --¡¾×°±¸Ç¿»¯¡¿-Ç¿»¯¾íÖáÇ¿»¯
	    CallScriptFunction(809262, "Enhance_JZ", sceneId, selfId,B,C)
		return
    end
	if A == 2018 then  --¡¾×°±¸Ç¿»¯¡¿-Ç¿»¯×ªÒÆ
		return
    end
	if A == 2019 then  --¡¾ÉñÆ÷Á¶»ê¡¿-2019[µÚÒ»´Îµã»÷]
	    CallScriptFunction(990026, "OnShenqiUpgrade", sceneId, selfId,B,C)
		return
    end
	if A == 2020 then  --¡¾ÉñÆ÷Á¶»ê¡¿-2020[µÚ¶ş´Îµã»÷]
	    CallScriptFunction(990026, "OnShenqiUpgrade_OK", sceneId, selfId,B,C)
		return
    end
	if A == 2021 then  --¡¾ÉñÆ÷Á¶»ê¡¿-2021 -±£ÁôĞÂÊôĞÔ
	    x990000_Msg( sceneId, selfId, "XYJ LIANHUN 2021:"..B)
		return
    end
	if A == 2022 then  --¡¾Ê±×°µã×º¡¿-Ê±×°´ò¿×
	    CallScriptFunction(900011, "Cloth_Split", sceneId, selfId,B)
		return
    end
	if A == 2023 then  --¡¾Ê±×°µã×º¡¿-Ê±×°ÏâÇ¶
	    CallScriptFunction(900011, "Cloth_Enchase", sceneId, selfId,B,C)
		return
    end
	if A == 2024 then  --¡¾Ê±×°µã×º¡¿-Ê±×°Õª³ı
	    CallScriptFunction(900011, "Cloth_SplitGem", sceneId, selfId,B,C,D,E)
		return
    end
	if A == 2025 then  --½ÚÈÕ½±Àø--ÁìÈ¡
	    x990000_Msg( sceneId, selfId, "HOLIDAY")
		return
    end
	if A == 2026 then  --ĞÄ·¨Ñ§Ï°¡¾Õë¶ÔÌØÊâÃÅÅÉ¡¿¡¾20190513¡¿´Ë´¦ĞÄ·¨ÉÏÏŞ¸üÕıÎª99£¬Ô­ÓĞĞ´·¨·Ï³ı byåĞÒ£×Ó
	    --CallScriptFunction(990011, "AddXinFa", sceneId, selfId,B)
		return		
	end
	if A == 2027 then  --ĞÄ·¨Ñ§Ï°¡¾µÚ°Ë±¾ĞÄ·¨¡¿
	    CallScriptFunction(990011, "AddXinFa_Eight", sceneId, selfId,B)
		return		
	end
	if A == 2028 then  --ÈÛ½ğ·Û¹ºÂò
	    CallScriptFunction(900014, "BuyItem_OK", sceneId, selfId)
		return		
	end
	--//////////////////////////Îä»êÏµÍ³×¨ÓÃ//////////////////////////
	if A == 2100 then--Îä»ê¼¼ÄÜÁìÎòÑ§Ï°
	    CallScriptFunction(900004, "WuHunSkillStudy", sceneId, selfId,B)
		return
    end
	if A == 2101 then--Îä»ê¼¼ÄÜÖØÏ´
		CallScriptFunction(900004, "WuHunSkillReWash", sceneId, selfId,B)
		return
    end
	if A == 2102 then--ÖØÏ´Îä»êÊôÏà
		x990000_Msg( sceneId, selfId, "XYJ WUHUN SHUXIANG RE:"..B.."  SHUXIANG ID:"..C)
		return
    end
	if A == 2103 then--»ØÌì¾«Ê¯ÖØÏ´Îä»ê³É³¤ÂÊ
	    CallScriptFunction(900004, "ReWashGrowPoint", sceneId, selfId,B)
		return
    end
	if A == 2104 then--»ØÌìÉñÊ¯ÖØÏ´Îä»ê³É³¤ÂÊ
		x990000_Msg( sceneId, selfId, "XYJ WUHUN RE GROWPOINT 2:"..B)
		return
    end
	if A == 2105 then--Îä»êÍØÕ¹ÊôĞÔÑ§Ï°
		CallScriptFunction(900004, "WuhunAttrStudy", sceneId, selfId,B,C)
		return
    end
	if A == 2106 then--Îä»êºÏ³É
	    CallScriptFunction(900004, "WuHunCompound", sceneId, selfId,B,C)
		return
    end
	if A == 2107 then--Îä»êĞøÃü
		CallScriptFunction(900004, "WuHunAddLife", sceneId, selfId,B,C)
		return
    end
	if A == 2108 then--Îä»êÔö¼ÓÍØÕ¹ÊôĞÔÀ¸
		CallScriptFunction(900004, "WuhunTypeSlot", sceneId, selfId,B,C)
		return
    end
	if A == 2109 then--Ë¢ĞÂÎä»êÊôÏà¸ü»»½çÃæ
		CallScriptFunction(900004, "RefreshWuhunShuXiangChange", sceneId, selfId,B)
		return
    end
	if A == 2110 then--Îä»êÊôÏà¸ü»»
		CallScriptFunction(900004, "WuHunShuxiangChange", sceneId, selfId,B,C)
		return
    end
	if A == 2111 then--Îä»êÀ©Õ¹ÊôĞÔÉ¾³ı
	    CallScriptFunction(900004, "WuHunExtralDel", sceneId, selfId,B,tonumber(C) + 1) --Õâ¸öµØ·½¿Í»§¶ËĞ´Õ¨ÁË£¬ÔİÇÒÕâÑù°É
		return
    end
	if A == 2112 then--Îä»êÀ©Õ¹ÊôĞÔÉı¼¶
	    CallScriptFunction(900004, "WuHunExtralUP", sceneId, selfId,B,C,D)
		return
    end
	if A == 2113 then--Îä»êÀ©Õ¹ÊôĞÔÉı¼¶
	    x990000_Msg( sceneId, selfId, "XYJ WUHUN REWASH:"..B.."  B"..C.."  C"..D)
		return
    end
	if A == 2114 then--[Ë¢ĞÂ]Îä»êÀ©Õ¹ÊôĞÔÉı¼¶
	    CallScriptFunction(900004, "RefreshWuhunExtraLayout", sceneId, selfId,B)
		return
    end
	if A == 2115 then--Èó»êÊ¯ºÏ³É
		CallScriptFunction(900004, "RunHunShiCompound", sceneId, selfId,B,C,D)
		return
    end
	if A == 2116 then--Îä»ê¼¼ÄÜÉı¼¶
		CallScriptFunction(900004, "WuHunSkillUp", sceneId, selfId,B,C,tonumber(D)+1)
		return
    end
	if A == 2117 then--[Ë¢ĞÂ]Îä»ê¼¼ÄÜÉı¼¶
	    --RefreshWuhunSkillUpLayout
		CallScriptFunction(900004, "RefreshWuhunSkillUpLayout", sceneId, selfId,B)
		return
    end
	--//////////////////////////Îä»êÏµÍ³×¨ÓÃ//////////////////////////
	if A == 2133 then--ÃØ·¨¼¼ÄÜÌæ»»È·ÈÏ
	    CallScriptFunction( 900003, "MifaTihuan",sceneId,selfId)
		return
    end
	--//////////////////////////////////
	if A == 2134 then--¡¾ÁúÎÆ¡¿ºÏ³ÉÌá½» 3
	    CallScriptFunction( 892003, "LWLevelUp",sceneId,selfId,B,C,D)
		return
    end
	if A == 2135 then--¡¾ÁúÎÆ¡¿ÊôĞÔÖØÏ´ 1
		return
    end
	if A == 2136 then--¡¾ÁúÎÆ¡¿ÊôĞÔÖØÏ´-±£Áô 2
		return
    end
	if A == 2137 then--¡¾ÁúÎÆ¡¿ÉıĞÇ
	    CallScriptFunction( 892003, "ResetProperty",sceneId,selfId,1,B)
		return
    end
	if A == 2138 then--¡¾ÁúÎÆ¡¿ÍØÕ¹ÊôĞÔÑ§Ï°
	    CallScriptFunction( 892003, "StudyProperty",sceneId,selfId,B,C,D)
		return
    end
	if A == 2139 then--¡¾ÁúÎÆ¡¿ÍØÕ¹ÊôĞÔÉı¼¶
	    CallScriptFunction( 892003, "UpdateProperty",sceneId,selfId,B,C)
		return
    end
	--//////////////////////////////////
	if A == 2140 then--¡¾°ï»á¡¿´ò¿ª°ï»áºì°ü
		CallScriptFunction( 900020, "OpenRedenvelope",sceneId,selfId)
		return
	end
	if A == 2141 then--¡¾°ï»á¡¿°ï»áºì°ü²Ù×÷
		CallScriptFunction( 900020, "DeliverGuildGift",sceneId,selfId,B)
		return
	end
	if A == 2142 then--¡¾°ï»á¡¿°ï»áºì°ü²é¿´
		CallScriptFunction( 900020, "AskGuildGiftLog",sceneId,selfId,B)
		return
	end
	if A == 2143 then--¡¾°ï»á¡¿°ï»áºì°üË¢ĞÂ-Redenvelope
		CallScriptFunction( 900020, "RefreshRedenvelope",sceneId,selfId,B,C)
		return
	end
	if A == 2144 then--¡¾°ï»á¡¿°ï»áºì°ü»ñÈ¡-RedenvelopeMessage
		CallScriptFunction( 900020, "RedenvelopeTakeGift",sceneId,selfId,B)
		return
	end
	if A == 2145 then--¡¾°ï»á¡¿ÇëÇó·şÎñÆ÷°ï»áºì°üÏûÏ¢
		CallScriptFunction( 900020, "AskRedBagMsg",sceneId,selfId)
		return
	end
	if A == 2146 then--¡¾°ï»á¡¿ÇëÇó·şÎñÆ÷°ï»áºì°ü¼ÇÂ¼ ×ó
		CallScriptFunction( 900020, "AskRedBagLog_Left",sceneId,selfId,B)
		return
	end
	if A == 2147 then--¡¾°ï»á¡¿ÇëÇó·şÎñÆ÷°ï»áºì°ü¼ÇÂ¼ ÓÒ
		CallScriptFunction( 900020, "AskRedBagLog_Right",sceneId,selfId,B)
		return
	end
	if A == 3000 then  --ÓÒ¼ü--»ñÈ¡ÓÃ»§×ÊÁÏ
        CallScriptFunction( 900005, "GetTargetData",sceneId,selfId,B,C)
        return
    end
	
	if A == 3002 then  --ËõµØ³É´ç + Í·Ïñ±ß¿ò»ñÈ¡
	    Targetid = LuaFnGuid2ObjId( sceneId,B)
		if Targetid == -1 or Targetid < 0 then
		    return
		end
	    local FrameID = GetMissionData( sceneId,Targetid,HEAD_IMAGE)
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId,FrameID)
	    EndUICommand(sceneId)
	    DispatchUICommand(sceneId,selfId, 201812211)
        if GetMenPai(sceneId,selfId) ~= 12 then --´Ë´¦ÔÚ½øĞĞÃÅÅÉÉ¸Ñ¡
            return
        end
        if B == nil or B < 0 then
            return
        end
        if  Targetid ~= nil and Targetid == 1 then
			if GetMissionData(sceneId,selfId,MD_GAME_FLAG6) ~= Targetid then
			   SetMissionData(sceneId,selfId,MD_GAME_FLAG6,Targetid)
			end
		end
		return
    end
	--//////////////////////////////////
	if A == 3003 then  --Õ½ÃËÏµÍ³55559
	    CallScriptFunction(990014, "FJQH_OPUI", sceneId, selfId,55559)
        return
    end
	if A == 3004 then  --Õ½ÃËÏµÍ³55560
        CallScriptFunction(990014, "FJQH_OPUI", sceneId, selfId,55560)
        return
    end
	if A == 3005 then  --Õ½ÃËÏµÍ³55555
        CallScriptFunction(990014, "FJQH_OPUI", sceneId, selfId,55555,B)
        return
    end
	if A == 3006 then  --Õ½ÃËÏµÍ³55557
        CallScriptFunction(990014, "FJQH_OPUI", sceneId, selfId,55557)
        return
    end
	if A == 3007 then  --Õ½ÃËÏµÍ³55558
	    CallScriptFunction(990014, "FJQH_OPUI", sceneId, selfId,55558,B)
        return
    end
	if A == 3008 then
	    CallScriptFunction(990014, "FJQH_OPUI", sceneId, selfId,50000,B)
        return
    end


	if A == 4000 then--Í¨ÓÃ²ÄÁÏÌá½»½çÃæ×¨ÓÃ
	    --B²ÎÊıÎª»Øµ÷´úÂë
		if B == 1 then
		    CallScriptFunction(809262, "Enhance_JZ", sceneId, selfId,C,D)
			return
		end
	    --x990000_Msg( sceneId, selfId, "XYJ COMMONITEM::"..B.."  "..C.."  "..D)
		return
    end
	if A == 9999 then--ÍøÖ·½Ó¿Ú£¬²»Òª¸ü¸Ä
	    x990000_ShowWebLink(sceneId,selfId,B)
	    return
    end
	if A == 8888 then--µ÷ÊÔ×¨ÓÃ
		--CallScriptFunction(990005, "DebugItem", sceneId, selfId)
		DispatchUICommand(sceneId,selfId, 1000000126)
	    return
    end
	-- x990000_Msg( sceneId, selfId, "XYJ COMMONITEM::"..B.."  "..C.."  "..D)
	if A == 5000 then--ĞÂÉáÀû×Ó --[BUG 46]
		CallScriptFunction(300088, "UseShelizi", sceneId, selfId,B)
	    return
    end
	
	if A == 5001 then--ÎŞ×ÖÆ×
		CallScriptFunction(920310, "XiaoXiang_ServerCall", sceneId, selfId,B,C)
	    return
    end
end
--**********************************
--ÆÁÄ»ÖĞ¼äÌáÊ¾
--**********************************
function x990000_Msg( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
--ÍøÖ·µ¼º½
--**********************************
function x990000_ShowWebLink(sceneId,selfId,nIndex)
   
	--¼«ÖÂÌí¼ÓGMÄÚ²¿¹¤¾ß Ê¹ÓÃ·½·¨£ºË«¶Ì´òÔìÍ¼2¼¶9¸ö£¬±ØĞëÊÇ9¸ö
	-- if nIndex == 7 and LuaFnGetAvailableItemCount(sceneId,selfId,20308032) == 9 then
	   -- DispatchUICommand(sceneId,selfId,20200428)
	   -- return
	-- end

    local Web = ""
	if nIndex == 1 then --¹ÙÍø
	    Web = ""
	end
	if nIndex == 2 then --ÕËºÅ°²È«
	    Web = ""
	end
	if nIndex == 3 then--µ÷²éÎÊ¾í
	    Web = ""
	end
	if nIndex == 4 then--BUG·´À¡
	    Web = ""
	end
	if nIndex == 5 then--BBS
	    Web = ""
	end
	if nIndex == 6 then--¿Í·ş
	    Web = ""
	end
	if nIndex == 7 then--³äÖµ
	    Web = ""
	end
	BeginUICommand(sceneId)
		UICommand_AddString( sceneId,Web)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 20190124)
end
--**********************************
--³Í·£´ëÊ©¼ì²â
--**********************************
function x990000_CheckBanID(sceneId,selfId)
	local nIlligalNum = GetMissionData(sceneId,selfId,MD_ILLIGAL_NUM);
	nIlligalNum = nIlligalNum + 1;
	SetMissionData(sceneId,selfId,MD_ILLIGAL_NUM,nIlligalNum)
	if nIlligalNum > 5 then
		x990000_BanID( sceneId, selfId)
		return
	end
	BeginEvent( sceneId )
		AddText( sceneId, "		An toàn h® th¯ng phát hi®n dæ li®u phi pháp, hành vi cüa ngß½i ğã b¸ ghi lÕi. Vui lòng ğ×ng phi pháp bóp méo dæ li®u trò ch½i!" )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
	LuaFnBanPlayer(sceneId,selfId);
end
--**********************************
--³Í·£´ëÊ©
--**********************************
function x990000_BanID( sceneId, selfId)
	--³Í·£´ëÊ©
	SetLevel( sceneId, selfId, 0)--µÈ¼¶ÉèÖÃÎª0¼¶
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 42, 0 ) --BUFF ¼à½û£¨ÎŞ·¨Ê¹ÓÃ¼¼ÄÜºÍÎïÆ·£©
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 37, 0 ) --BUFF ¶ÔÖÅ£¨¶¨Éí+ÎŞµĞ+³ÁÄ¬£©
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 38, 0 ) --BUFF ÓöµĞ£¨ÎŞ·¨´«ËÍ£©
    NewWorld(sceneId,selfId,77,17,56)	--´«ËÍµ½77ºÅµØÍ¼(µØ¸®)
	--³Í·£´ëÊ©
	local ErrorMsg = "An toàn H® th¯ng phát hi®n dæ li®u D¸ thß¶ng! Tài khoän cüa ngß½i ğã b¸ ğßa vào H® th¯ng tr×ng phÕt! 0x00"
	local Code = tostring(random(1000,9999))
	x990000_Msg( sceneId, selfId, ErrorMsg..Code)
	Code = tostring(random(1000,9999))
	x990000_Msg( sceneId, selfId, ErrorMsg..Code)
	Code = tostring(random(1000,9999))
	x990000_Msg( sceneId, selfId, ErrorMsg..Code)
	Code = tostring(random(1000,9999))
	AddGlobalCountNews( sceneId, "#GNgß¶i ch½i "..GetName(sceneId,selfId).." Tài Khoän:"..LuaFnGetAccountName(sceneId,selfId).." #cFF0000là kë khä nghi phi pháp bóp méo Dæ li®u trò ch½i, hi®n ğã b¸ an toàn h® th¯ng xØ phÕt! Mµt khi phát hi®n hành vi x¤u, Chúng ta ğem Nghiêm tr¸ không tha! Nguyên nhân tr×ng phÕt! (Code_ID):"..ERROR_ID )
end