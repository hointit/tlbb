--ËÕÖÝNPC
--Ä½°×
--×°±¸¾«Í¨

--½Å±¾ºÅ
x900012_g_scriptId = 900012

--Ä¿±êNPC
x900012_g_name	="Mµ BÕch"
--[MODUFY 2019-5-30 16:33:58 åÐÒ£×Ó ÐÞ¸Ä¾«½ðÊ¯¶Ò»»ÏÔÊ¾]
x900012_nJingJinShiSPItemID = 20700053 	--¾«½ðÊ¯ËéÆ¬
x900012_nJingJinShiItemID = 20700055	--¾«½ðÊ¯
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x900012_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x900012_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  #{ZBSX_130625_41}")
		AddNumText( sceneId, x900012_g_scriptId, "Luy®n Lò Ly Höa", 6, 1 )
		AddNumText( sceneId, x900012_g_scriptId, "Ð±i Kim Tinh ThÕch", 6, 2 )
		AddNumText( sceneId, x900012_g_scriptId, "Tôi Luy®n Trang B¸", 6, 3 )
		AddNumText( sceneId, x900012_g_scriptId, "Thång C¤p Trang B¸ Tinh Thông", 6, 4 )
		AddNumText( sceneId, x900012_g_scriptId, "Di Chuy¬n Trang B¸ Tinh Thông", 6, 5 )
		AddNumText( sceneId, x900012_g_scriptId, "Hóa Giäi Trang B¸ Thü Công", 6, 6 )
		--¾«Í¨¸´¿Ì 2019-7-20 16:03:27 åÐÒ£×Ó
		AddNumText( sceneId, x900012_g_scriptId, "#{JTFK_1117_01}", 6, 9 )
		AddNumText( sceneId, x900012_g_scriptId, "V« luy®n lò ly höa", 11, 7 )
		AddNumText( sceneId, x900012_g_scriptId, "V« trang b¸ tinh thông thuµc tính", 11, 8 )
		--¾«Í¨¸´¿Ì 2019-7-20 16:03:27 åÐÒ£×Ó
		AddNumText( sceneId, x900012_g_scriptId, "#{JTFK_1117_02}", 11, 10 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--¾«½ðÊ¯¶Ò»»
--**********************************
function x900012_ExchangeJingJinShi(sceneId,selfId)
	--2¸öÊÇ×îµÍÏÞ¶È
	if LuaFnGetAvailableItemCount(sceneId, selfId, x900012_nJingJinShiSPItemID) < 2 then
		x900012_Tips( sceneId, selfId, "#{LHLL_130624_25}")
	    return
	end
	local nJingJinShiSPNum = LuaFnGetAvailableItemCount(sceneId, selfId, x900012_nJingJinShiSPItemID)
	local nCanExchange = floor(nJingJinShiSPNum/2)
	local nNeedMaterialSpace = ceil(nCanExchange/200)
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < nNeedMaterialSpace then
		x900012_Tips( sceneId, selfId, format("cµt túi ð° nguyên li®u bên trong ch² tr¯ng thiªu %s#H cách",nNeedMaterialSpace) )
	    return
	end
	if LuaFnDelAvailableItem(sceneId,selfId,x900012_nJingJinShiSPItemID,tonumber(nCanExchange*2)) == 1 then
		for i = 1,nCanExchange do
			TryRecieveItem( sceneId, selfId, x900012_nJingJinShiItemID, 1 )
		end
		x900012_Tips( sceneId, selfId, format("thành công ð±i %s cái Kim Tinh ThÕch.",nCanExchange) )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	else
		x900012_Tips( sceneId, selfId, "#{LHLL_130624_25}" )
		return
	end
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x900012_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 1 then
		CallScriptFunction(890174,"OpenFireStove",sceneId,selfId,targetId)
	    return
	elseif GetNumText() == 2 then
		if GetLevel(sceneId,selfId) < 80 then
			x900012_Tips( sceneId, selfId, "#{LHLL_130624_24}" )
			return
		end
		local nJingJinShiSPNum = LuaFnGetAvailableItemCount(sceneId, selfId, x900012_nJingJinShiSPItemID)
		local nCanExchange = floor(nJingJinShiSPNum/2)
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId,900012) --ScriptID
			UICommand_AddInt( sceneId,targetId) --ObjID
			UICommand_AddInt( sceneId,nCanExchange)
			UICommand_AddString( sceneId,"ExchangeJingJinShi") --Function
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20130819)
--		if  LuaFnGetAvailableItemCount(sceneId, selfId, 20700053) >= 2 then 
--			if LuaFnDelAvailableItem(sceneId,selfId,20700053,2) == 1 then
--				TryRecieveItem( sceneId, selfId, 20700055, 1 )
--				x900012_Tips( sceneId, selfId, "³É¹¦¶Ò»»1¸ö¾«½ðÊ¯" )
--			end
--		else
--			x900012_Tips( sceneId, selfId, "#{LHLL_130624_25}" )
--			return
--		end
	elseif  GetNumText() == 3 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20130604)
		return
	elseif  GetNumText() == 4 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20130528)
		return
	elseif  GetNumText() ==5 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20130628)
		return
	elseif GetNumText() ==6 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20130522)
		return
	elseif GetNumText() == 7 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{LHLL_130624_04}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 8 then
		BeginEvent(sceneId)
			AddText(sceneId,"  #{ZBSX_130625_47}")
			AddNumText( sceneId, x900012_g_scriptId, "v« trang b¸ tôi luy®n", 11, 100 )
			AddNumText( sceneId, x900012_g_scriptId, "v« trang b¸ tinh thông thuµc tính thång c¤p", 11, 101 )
			AddNumText( sceneId, x900012_g_scriptId, "v« trang b¸ tinh thông thuµc tính di chuy¬n", 11, 102 )
			AddNumText( sceneId, x900012_g_scriptId, "v« thü công trang b¸ hóa giäi", 11, 103 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText() == 9 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20151119)
	elseif GetNumText() == 10 then
		BeginEvent( sceneId )
			AddText( sceneId, "#{JTFK_1117_03}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 100 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZBSX_130625_53}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 101 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZBSX_130625_55}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 102 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZBSX_130625_56}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 103 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZBSX_130625_52}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end		
end