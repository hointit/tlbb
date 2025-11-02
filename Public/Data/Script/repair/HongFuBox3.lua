-- 229035 ±¦Ïä
-- »ñÈ¡buffµÄ±¦Ïä

x229035_g_scriptId = 229035


--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±íÓÃID¼¯ºÏÊµÏÖ
x229035_g_LimitiBuffCollectionID = 75;

--Ëæ»úµôÂä
x229035_g_LootItem = {
20310193,20310194,20310195,20310196,38000347,
20501005,20502005,20502010,20600010,
50502004,50502002,50502001,50511001,50511002,
20600011,20600012,20600013,20600014,38000347,
20700062,10159135,30000000,30001031,38000347,
30008087,30008088,30008089,30008088,
30008087,38000539,38001375,38001521,38000347,
38001523,38000539,38001595,38001788,
50506001,50506002,50508001,50509002,
10159133,10159134,38001788,20700055,
38000347,38000956,38000965,38000966,38000967,
50512001,50512002,50512003,50512004,
50713005,50713006,50714001,
38000539,38000539,38000539,38000539,38000347,
38000539,38000539,38000539,38000539,
50513003,50513004,50513006,50514001,50502003,

}
--ÎÞµÐbuff
x229035_g_BuffId_1 = 54

--ÎäÁÖÃËÖ÷buff
x229035_g_BuffId_2 = 8046

--ÇýÉ¢²»¸ÃÓÐµÄBUFFµÄÐ§¹û
x229035_g_BuffId_3 = 8055	--ÐÄÎÞÅÔæð£¨¿ªÏäÇýÉ¢£©


--ÐÄÎÞÅÔæðBuffID
x229035_g_BuffId_4 = 8056	--ÐÄÎÞÅÔæð£¨¿ªÏäÃâÒß£©

--Code Check Only
--QUALITY_CREATE_BY_BOSS =nil

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x229035_OnDefaultEvent( sceneId, selfId, targetId )
	
end

--**********************************
--ÌØÊâ½»»¥:Ìõ¼þÅÐ¶Ï
--**********************************
function x229035_OnActivateConditionCheck( sceneId, selfId, activatorId )
	-- ÏÞÖÆÉíÉÏµÄbuff
	local bOk = x229035_IsCanOpenBox( sceneId,activatorId )
    
	if bOk == 0  then
    BeginEvent(sceneId)
      AddText(sceneId,"C¥n 5 cái h°ng phúc viêm tinh ho£c v§t ph¦m ðã khóa.");
    EndEvent(sceneId)
    DispatchMissionTips(sceneId,activatorId,selfId)
	return
	end

	return bOk
end

--**********************************
-- ¼ì²âµ±Ç°Íæ¼ÒÉíÉÏµÄbuff£¬ÄÜ²»ÄÜ¿ªÆô±¦Ïä
--**********************************
function x229035_IsCanOpenBox( sceneId,activatorId )
       if LuaFnGetAvailableItemCount(sceneId, activatorId, 38001976) < 5 then
          return 0
       end   
	   return 1
end

--**********************************
--ÌØÊâ½»»¥:ÏûºÄºÍ¿Û³ý´¦Àí
--**********************************
function x229035_OnActivateDeplete( sceneId, selfId, activatorId )
	return 1
end

--**********************************
--ÌØÊâ½»»¥:¾ÛÆøÀà³É¹¦ÉúÐ§´¦Àí
--**********************************
function x229035_OnActivateEffectOnce( sceneId, selfId, activatorId )
	
	-- selfId == ±¦ÏäId
	-- activatorId == ¿ªÆôÈËId
    LuaFnGmKillObj( sceneId, activatorId, selfId )	
	
	-- ¸ø¿ªÆô³É¹¦µÄÍæ¼ÒÒ»¸öµôÂä°ü
	
	local ITEMID = random(1,getn(x229035_g_LootItem))
    --¿ªÊ¼½±Àø
       if LuaFnDelAvailableItem(sceneId,activatorId,38001976, 5) ~= 1 then
    BeginEvent(sceneId)
      AddText(sceneId,"C¥n 5 cái h°ng phúc viêm tinh ho£c v§t ph¦m ðã khóa.");
    EndEvent(sceneId)
    DispatchMissionTips(sceneId,activatorId,selfId)	      
		  return 
       end		
	local NITEMPOS = TryRecieveItem(sceneId,activatorId,x229035_g_LootItem[ITEMID],1)
    LuaFnItemBind( sceneId, activatorId, NITEMPOS )	
	--½±Àø½áÊø
    local str = format("#cFF0000#{_INFOUSR%s}TÕi LÕc Dß½ng thành công m· h°ng phúc chi bÕch ngân bäo rß½ng, ðã ðÕt ðßþc#{_INFOMSG%s}#cFF0000, th§t sñ là h°ng phúc t« thiên.",GetName(sceneId,activatorId),GetBagItemTransfer(sceneId,activatorId,NITEMPOS)	)
    BroadMsgByChatPipe(sceneId, activatorId, str, 4)	
	return 1
end

--**********************************
--ÌØÊâ½»»¥:Òýµ¼ÀàÃ¿Ê±¼ä¼ä¸ôÉúÐ§´¦Àí
--**********************************
function x229035_OnActivateEffectEachTick( sceneId, selfId, activatorId )
	return 1
end

--**********************************
--ÌØÊâ½»»¥:½»»¥¿ªÊ¼Ê±µÄÌØÊâ´¦Àí
--**********************************
function x229035_OnActivateActionStart( sceneId, selfId, activatorId )
	--PrintNum(777)
	return 1
end

--**********************************
--ÌØÊâ½»»¥:½»»¥³·ÏûÊ±µÄÌØÊâ´¦Àí
--**********************************
function x229035_OnActivateCancel( sceneId, selfId, activatorId )
return 0
end

--**********************************
--ÌØÊâ½»»¥:½»»¥ÖÐ¶ÏÊ±µÄÌØÊâ´¦Àí
--**********************************
function x229035_OnActivateInterrupt( sceneId, selfId, activatorId )
	
	return 0
end

function x229035_OnActivateInterrupt( sceneId, selfId, activatorId )

end


--¾­Ñé£¬
--ºÍ¿ª±¦ÏäµÄÈËÏàÍ¬ÕóÓªµÄÈËÆ½·Ö 10 Íò
--ÔÚ³¡µÄ³ýÕâÐ©ÈËÒÔÍâµÄÈËÆ½·Ö 10 Íò

