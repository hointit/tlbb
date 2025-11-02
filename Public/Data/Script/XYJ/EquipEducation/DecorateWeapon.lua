--»ÃÊÎÎäÆ÷NPC
--×¯ÎèÊ«
--2019-10-20 22:39:25 åÐÒ£×ÓÓÅ»¯
--½Å±¾ºÅ
x900018_g_scriptId = 900018
--Ä¿±êNPC
x900018_g_name	="Trang Vû Thi"
--»ÃÊÎÎäÆ÷ÐÅÏ¢
x900018_g_StartID = 10102220
x900018_g_EndID = 10103000
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x900018_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x900018_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  #{SXGS_161117_11}")
		AddNumText( sceneId, x900018_g_scriptId, "#{SXGS_161117_12}", 6, 5 ) --2019-10-20 22:31:22ÐÂÔö
		AddNumText( sceneId, x900018_g_scriptId, "Rèn Vû khí huy­n sÑc", 6, 1 )
		AddNumText( sceneId, x900018_g_scriptId, "Vû khí huy­n sÑc thång c¤p", 6, 2 )
		AddNumText( sceneId, x900018_g_scriptId, "Vû khí huy­n sÑc Ð° giám", 6, 4 ) --20190126 add
		AddNumText( sceneId, x900018_g_scriptId, "v« Vû khí huy­n sÑc", 11, 3 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************

function x900018_OnEventRequest( sceneId, selfId, targetId, eventId )
    if GetNumText() == 1 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 1 )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  2019012302)
	    return
	elseif GetNumText() == 2 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 1 )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  2019012301)
	    return
	elseif GetNumText() == 4 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  2019012601)
	    return
	elseif GetNumText() == 3 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{DECOW_160126_4}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 5 then
		DispatchShopItem(sceneId,selfId,targetId,270);
		return
	end		
end
--**********************************
--»ÃÊÎÎäÆ÷¶ÍÔì
--**********************************
function x900018_DecorateWeaponMade_OK(sceneId,selfId,pos)
	local ItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, pos )
	if ItemID > x900018_g_EndID or ItemID < x900018_g_StartID then
	    x900018_Tips( sceneId, selfId,"#{DECOW_160126_17}")
		return
	end
	local checkDecoWeapon = mod(ItemID,10)
	if checkDecoWeapon ~= 0 then
	    x900018_Tips( sceneId, selfId,"#{DECOW_160126_17}")
		return
	end
	if -1 == CostMoney(sceneId,selfId,100000) then
		x900018_Tips( sceneId, selfId, "#{DECOW_160126_33}" )
		return
    end
	local newItemID = (floor(ItemID/10)*10) + 1
	LuaFnEquipTransToNew(sceneId,selfId,pos,newItemID)
	--LuaFnReEquipAttr(sceneId,selfId,pos,0) --Çå¿ÕÊôÐÔ£¬²»ÒªÍüÁË
	local szItemTransfer = GetItemName(sceneId,newItemID)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 149, 0)
	x900018_Tips( sceneId, selfId, "#HbÕn thành công ðem "..GetItemName(sceneId,ItemID).." #Hrèn Vû khí huy­n sÑc!")
	local str = format(StringTable_GetData(318), GetName( sceneId, selfId), szItemTransfer)
	AddGlobalCountNews(sceneId,str)
end
function x900018_DecorateWeaponMade(sceneId,selfId,pos)
	local GemNum = GetGemEmbededCount( sceneId, selfId, pos )
	if GemNum ~= 0 then
	    x900018_Tips( sceneId, selfId, "#{DECOW_160126_29}")
		return
	end
	local IsDW = CallScriptFunction(900014, "DWShikeJC",sceneId,selfId,pos) --µñÎÄ¼ì²é
	if IsDW > 0 then
	    x900018_Tips( sceneId, selfId, "#{DECOW_160126_30}")
		return
	end
	local strongLevel = LuaFnGetEquipEnhanceLevel( sceneId, selfId, pos)--Ç¿»¯¼ì²é
	if strongLevel > 0 then
	    x900018_Tips( sceneId, selfId, "#{DECOW_160126_31}")
		return
	end
	local _, JTData = LuaFnGetItemCreator(sceneId, selfId,pos);--¾«Í¨¼ì²é
	if JTData ~= nil then
		if strfind(JTData,"&JT") ~= nil then 
			x900018_Tips( sceneId, selfId, "#{DECOW_160126_32}")
			return
		end	
	end
	--DECOW_160126_32
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,"#cfff263rèn xác nh§n")
		UICommand_AddString(sceneId,"#{DECOW_160126_34}")
		UICommand_AddInt(sceneId,1025)
		UICommand_AddInt(sceneId,pos)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
	return
end
--**********************************
--»ÃÊÎÎäÆ÷Éý¼¶
--**********************************
function x900018_DecorateWeaponLeveUp_OK(sceneId,selfId,pos,check)
	local BagSpace = LuaFnGetMaterialBagSpace( sceneId, selfId)  -----µÃµ½²ÄÁÏÀ¸¿Õ¼ä
	if BagSpace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
		x900018_Tips( sceneId, selfId,"cµt ðÕo cø cùng v¾i cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
		return 		 
	end
    local ItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, pos )
	if ItemID > x900018_g_EndID or ItemID < x900018_g_StartID then
	    x900018_Tips( sceneId, selfId,"#{DECOW_160126_45}")
		return
	end
	local checkDecoWeapon = mod(ItemID,10)
	if checkDecoWeapon < 1 or checkDecoWeapon > 5 then
	    x900018_Tips( sceneId, selfId,"#{DECOW_160126_45}")
		return
	elseif checkDecoWeapon == 5 then
		x900018_Tips( sceneId, selfId,"#{DECOW_160126_47}")
		return
	end
	if -1 == CostMoney(sceneId,selfId,100000) then
		x900018_Tips( sceneId, selfId, "#{DECOW_160126_55}" )
		return
    end
	--////////////////////////////////////////////////×ºÃÎÁéÊ¯Êý¾Ý´¦Àí
	local needItemNum = {5,20,80,150}
	local ItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, pos )
	local NextLevel = mod(ItemID,10) + 1
	local needDeleteNum = needItemNum[NextLevel - 1]
	local ZMLSNum = LuaFnGetAvailableItemCount( sceneId, selfId, 38001595 )
	if needDeleteNum > ZMLSNum then--¿ÉÄÜÓÐÒÅÍü£¬ÔÙ¼ÓÒ»²ã±£ÏÕ
	    x900018_Tips(sceneId, selfId, "#{DECOW_160126_95}")
		return
	end
	--////////////////////////////////////////////////
	checkDecoWeapon = checkDecoWeapon + 1
	local newItemID = (floor(ItemID/10)*10) + checkDecoWeapon
	LuaFnEquipTransToNew(sceneId,selfId,pos,newItemID)
	--////////////////////////////////////////////////¿Û³ý×ºÃÎÁéÊ¯
	LuaFnDelAvailableItem( sceneId, selfId, 38001595,needDeleteNum)
	--////////////////////////////////////////////////
	local szItemTransfer = GetItemName(sceneId,newItemID)
	x900018_Tips( sceneId, selfId, "#{DECOW_160126_60}" )
	local str = format( "#{_INFOUSR%s} #HTÕi #GLÕc Dß½ng (338,270) #YTrang Vû Thi #Hð¬ thành công sØ døng #GVû khí huy­n sÑc thång c¤p #HchÑc nång, ðã ðÕt ðßþc càng thêm hoa mÛ #G%s#H, chï th¤y quanh thân ð¥y sao tô ði¬m, màu s¡c rñc rÞ vô cùng!", GetName( sceneId, selfId), szItemTransfer)
	AddGlobalCountNews( sceneId,str )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
end
function x900018_DecorateWeaponLeveUp(sceneId,selfId,pos,check)
	local ZMLSNum = LuaFnGetAvailableItemCount( sceneId, selfId, 38001595 )
	local needItemNum = {5,20,80,150}
	local ItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, pos )
	local NextLevel = mod(ItemID,10) + 1
	LuaFnBuyNotEnoughMaterial(sceneId,selfId,38001595,needItemNum[NextLevel - 1],check)
    BeginUICommand(sceneId)
		UICommand_AddString(sceneId,"#cfff263Thång c¤p xác nh§n")
		UICommand_AddString(sceneId,"#{DECOW_160126_57}")
		UICommand_AddInt(sceneId,1026)
		UICommand_AddInt(sceneId,pos)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
	return
end
