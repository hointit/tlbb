-- 229033 ±¦Ïä
-- »ñÈ¡buffµÄ±¦Ïä

x229033_g_scriptId = 229033


--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±íÓÃID¼¯ºÏÊµÏÖ
x229033_g_LimitiBuffCollectionID = 75;

--Ëæ»úµôÂä
x229033_g_LootItem = {
20310020,20310113,20310116,20310117,
20310122,20310131,20310140,20310149,
20310167,20310175,20310177,20310176,
20310177,20310178,20310179,20310180,
20310181,20310182,20310183,20310192,
20310193,20310194,20310195,20310196,
20501005,20502005,20502010,20600010,
20600011,20600012,20600013,20600014,
20700062,10159135,30000000,30001031,
30008087,30008088,30008089,30008088,
30008087,38000539,38001375,38001521,
38001523,38000539,38001595,38001788,
10159133,10159134,38001788,20700055,
38000971,38000972,38000973,38000974,38000975,
38000347,38000968,38000969,38000970,38000976,38000977,38000978,38000979,
38000980,38000981,38000982,38000983,38000984,38000985,38000986,38000987,38000988,
}

--ÎÞµÐbuff
x229033_g_BuffId_1 = 54

--ÎäÁÖÃËÖ÷buff
x229033_g_BuffId_2 = 8046

--ÇýÉ¢²»¸ÃÓÐµÄBUFFµÄÐ§¹û
x229033_g_BuffId_3 = 8055	--ÐÄÎÞÅÔæð£¨¿ªÏäÇýÉ¢£©


--ÐÄÎÞÅÔæðBuffID
x229033_g_BuffId_4 = 8056	--ÐÄÎÞÅÔæð£¨¿ªÏäÃâÒß£©

--Code Check Only
--QUALITY_CREATE_BY_BOSS =nil

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x229033_OnDefaultEvent( sceneId, selfId, targetId )
	
end

--**********************************
--ÌØÊâ½»»¥:Ìõ¼þÅÐ¶Ï
--**********************************
function x229033_OnActivateConditionCheck( sceneId, selfId, activatorId )
	-- ÏÞÖÆÉíÉÏµÄbuff
	local bOk = x229033_IsCanOpenBox( sceneId,activatorId )
    
	if bOk == 0  then
    BeginEvent(sceneId)
      AddText(sceneId,"C¥n 1 cái h°ng phúc viêm tinh ho£c v§t ph¦m ðã khóa.");
    EndEvent(sceneId)
    DispatchMissionTips(sceneId,activatorId,selfId)
	return
	end

	return bOk
end

--**********************************
-- ¼ì²âµ±Ç°Íæ¼ÒÉíÉÏµÄbuff£¬ÄÜ²»ÄÜ¿ªÆô±¦Ïä
--**********************************
function x229033_IsCanOpenBox( sceneId,activatorId )
       if LuaFnGetAvailableItemCount(sceneId, activatorId, 38001976) < 1 then
          return 0
       end   
	   return 1
end

--**********************************
--ÌØÊâ½»»¥:ÏûºÄºÍ¿Û³ý´¦Àí
--**********************************
function x229033_OnActivateDeplete( sceneId, selfId, activatorId )
	return 1
end

--**********************************
--ÌØÊâ½»»¥:¾ÛÆøÀà³É¹¦ÉúÐ§´¦Àí
--**********************************
function x229033_OnActivateEffectOnce( sceneId, selfId, activatorId )
	
	-- selfId == ±¦ÏäId
	-- activatorId == ¿ªÆôÈËId
    LuaFnGmKillObj( sceneId, activatorId, selfId )	
	
	-- ¸ø¿ªÆô³É¹¦µÄÍæ¼ÒÒ»¸öµôÂä°ü
	
	local ITEMID = random(1,getn(x229033_g_LootItem))
    --¿ªÊ¼½±Àø
       if LuaFnDelAvailableItem(sceneId,activatorId,38001976, 1) ~= 1 then
	       BeginEvent(sceneId)
      AddText(sceneId,"C¥n 1 cái h°ng phúc viêm tinh ho£c v§t ph¦m ðã khóa.");
    EndEvent(sceneId)
    DispatchMissionTips(sceneId,activatorId,selfId)
	      return 
       end		
	local NITEMPOS = TryRecieveItem(sceneId,activatorId,x229033_g_LootItem[ITEMID],1)
    LuaFnItemBind( sceneId, activatorId, NITEMPOS )	
	--½±Àø½áÊø
    local str = format("#cFF0000#{_INFOUSR%s}TÕi LÕc Dß½ng thành công m· h°ng phúc chi bÕch ngân bäo rß½ng, ðã ðÕt ðßþc#{_INFOMSG%s}#cFF0000,th§t sñ là h°ng phúc t« thiên.",GetName(sceneId,activatorId),GetBagItemTransfer(sceneId,activatorId,NITEMPOS)	)
    BroadMsgByChatPipe(sceneId, activatorId, str, 4)	
	return 1
end

--**********************************
--ÌØÊâ½»»¥:Òýµ¼ÀàÃ¿Ê±¼ä¼ä¸ôÉúÐ§´¦Àí
--**********************************
function x229033_OnActivateEffectEachTick( sceneId, selfId, activatorId )
	return 1
end

--**********************************
--ÌØÊâ½»»¥:½»»¥¿ªÊ¼Ê±µÄÌØÊâ´¦Àí
--**********************************
function x229033_OnActivateActionStart( sceneId, selfId, activatorId )
	--PrintNum(777)
	return 1
end

--**********************************
--ÌØÊâ½»»¥:½»»¥³·ÏûÊ±µÄÌØÊâ´¦Àí
--**********************************
function x229033_OnActivateCancel( sceneId, selfId, activatorId )
return 0
end

--**********************************
--ÌØÊâ½»»¥:½»»¥ÖÐ¶ÏÊ±µÄÌØÊâ´¦Àí
--**********************************
function x229033_OnActivateInterrupt( sceneId, selfId, activatorId )
	
	return 0
end

function x229033_OnActivateInterrupt( sceneId, selfId, activatorId )

end


--¾­Ñé£¬
--ºÍ¿ª±¦ÏäµÄÈËÏàÍ¬ÕóÓªµÄÈËÆ½·Ö 10 Íò
--ÔÚ³¡µÄ³ýÕâÐ©ÈËÒÔÍâµÄÈËÆ½·Ö 10 Íò

