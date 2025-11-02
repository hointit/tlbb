--×°±¸´ò¿×
--modify xyz 2019-7-6 18:53:21
--½Å±¾ºÅ
x311200_g_ScriptId	= 311200

--ÐÂ´ò¿×´ò¿×-¼«ÏÞ-¿ª·ÅËùÓÐ×°±¸ËÄ¿×
function x311200_StilettoEx_4(sceneId,selfId,nEquipPos,nMaterialPos,nType)
	x311200_OnStiletto_Four( sceneId, selfId, nEquipPos, nMaterialPos, nType )
end
--ÐÂ´ò¿×´ò¿×
function x311200_StilettoEx_3(sceneId,selfId,nEquipPos,nMaterialPos)
	x311200_OnStiletto( sceneId, selfId, nEquipPos, nMaterialPos )
end
--ÐÂ´ò¿×¹ºÂò
function x311200_StilettoEx_Yuanbao_Pay(sceneId,selfId,nMaterialID,nYuanBaoCheck)
--	x311200_NotifyTip( sceneId, selfId, "nMaterialID "..nMaterialID.." nYuanBaoCheck "..nYuanBaoCheck )
	if nMaterialID == nil or nYuanBaoCheck == nil then
		return
	end
	if nYuanBaoCheck ~= 1 and nYuanBaoCheck ~= 0 then
		return
	end
	local nPos = LuaFnBuyNotEnoughMaterial(sceneId,selfId,nMaterialID,1,nYuanBaoCheck);
	if nPos == nil or nPos ~= -1 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,nPos)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 8888888888)
	end
end
function x311200_OnStiletto( sceneId, selfId, idBagPos, idBagPosStuff )

	--¿É´ò¿×µÄ×°±¸
	--0ÎäÆ÷£¬1Ã±×Ó£¬2ÒÂ·þ£¬3ÊÖÌ×£¬4Ð¬
	--5Ñü´ø£¬6½äÖ¸£¬7ÏîÁ´£¬12»¤·û£¬14»¤Íó
	--15»¤¼ç
	local	tEquipGemTable	= { 0, 1, 16, 3, 4, 5, 6, 7, 9,10,12, 14, 15, 17,18 }

	local	Bore_Count			= GetBagGemCount( sceneId, selfId, idBagPos )
	local nLevel					= GetBagItemLevel( sceneId, selfId, idBagPos )
	local EquipType				= LuaFnGetBagEquipType( sceneId, selfId, idBagPos )
	local find						= 0

	for i, gem in tEquipGemTable do
		if gem == EquipType then
			find = 1
		end
	end
	if find == 0 then
		x311200_NotifyTip( sceneId, selfId, "trang b¸ không th¬ ðøc l²." )
		return
	end
	--¼«ÏÞ´ò¿×ËùÓÃ ADD SUNYAN 20181211
	if Bore_Count == 3 then 
	    local itemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, idBagPosStuff )
		local slottype = 0
		if itemID == 20109101 then
			slottype = 1
		else
			slottype = 2
		end
		x311200_OnStiletto_Four( sceneId, selfId, idBagPos, idBagPosStuff, slottype )
		return
	end
	--´ò¿×ÏûºÄ
	
	ret	= LuaFnStilettoCostExe( sceneId, selfId, nLevel*100+1+Bore_Count, idBagPosStuff, 1 )
	if ret == -1 then
		--x311200_NotifyTip( sceneId, selfId, "²é±í´íÎó£¬ÎÊÎÊ²ß»®." )
		x311200_NotifyTip( sceneId, selfId, "Vui lòng nh¤p chuµt phäi ðøc l² nguyên li®u ðem ð£t vào nguyên li®u v¸ trí." )--[BUG 27]
		return
	elseif ret == -2 then
		x311200_NotifyTip( sceneId, selfId, "Các hÕ ko có nguyên li®u thích hþp, không th¬ tiªn hành thao tác này, vui lòng nh¤p chuµt phäi ðøc l² nguyên li®u ðem ð£t vào nguyên li®u v¸ trí." )
		return
	elseif ret == -3 then
		x311200_NotifyTip( sceneId, selfId, "Các hÕ cûng không ðü ti«n vàng, không th¬ tiªn hành thao tác này." )
		return
	elseif ret == -4 then
		x311200_NotifyTip( sceneId, selfId, "Các hÕ cûng không ðü nguyên li®u, không th¬ tiªn hành thao tác này." )
		return
	elseif ret == 0 then
		x311200_NotifyTip( sceneId, selfId, "Tr× ti«n th¤t bÕi!" );
		return
	end

	--´ò¿×Ö´ÐÐ
	--º¯ÊýÒª¸Ä
	ret	= AddBagItemSlot( sceneId, selfId, idBagPos )
	if ret == -1 then
		x311200_NotifyTip( sceneId, selfId, "Trang b¸ ðøc l² th¤t bÕi" )
	elseif ret == -2 then
		x311200_NotifyTip( sceneId, selfId, "L²i nghiêm tr÷ng" )
	elseif ret == -3 then
		x311200_NotifyTip( sceneId, selfId, "C¥n ð£t vào nh¤t ki®n trang b¸" )
	elseif ret == -4 then
		x311200_NotifyTip( sceneId, selfId, "TÕi ðây chï có th¬ ðøc trß¾c 3 l²" ) --modi:lby2008-5-21µ±Íæ¼ÒÆóÍ¼´òµÚËÄ¸ö¿ÕµÄÊ±ºò±¨´í
		--x311200_NotifyTip( sceneId, selfId, "²»ÄÜÔÙ´ò¿×ÁË" ) 
	elseif ret == 1 then
		x311200_NotifyTip( sceneId, selfId, "Trang b¸ ðøc l² thành công" )
		--Ôö¼ÓÌØÐ§
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end


end

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x311200_NotifyTip( sceneId, selfId, Msg )

	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )

end

function x311200_OnStiletto_Four( sceneId, selfId, idBagPos, idBagPosStuff, type )
	--¿É´ò¿×µÄ×°±¸
	--0ÎäÆ÷£¬1Ã±×Ó£¬2ÒÂ·þ£¬3ÊÖÌ×£¬4Ð¬
	--5Ñü´ø£¬6½äÖ¸£¬7ÏîÁ´£¬12»¤·û£¬14»¤Íó
	--15»¤¼ç
		
	local taozhuangid = GetItemTableIndexByIndex( sceneId, selfId, idBagPos )
	local slotcailiao = GetItemTableIndexByIndex( sceneId, selfId, idBagPosStuff )
	
--	local szCailiao = GetBagItemTransfer(sceneId,selfId, idBagPosStuff)
	
	--×°±¸ÊÇ·ñÊÇ°ó¶¨
	local isequipbind = LuaFnGetItemBindStatus( sceneId, selfId, idBagPos )
	--²ÄÁÏÊÇ·ñÊÇ°ó¶¨
	local isstuffbind = LuaFnGetItemBindStatus( sceneId, selfId, idBagPosStuff )
	
	local istaozhuang = 1		  
	 
	if type ~= 1 and type ~= 2 then
	    x311200_NotifyTip( sceneId, selfId, "L²i tiêu hao loÕi hình." )
		return
	end

	local	Bore_Count	= GetBagGemCount( sceneId, selfId, idBagPos )
	local	nLevel		= GetBagItemLevel( sceneId, selfId, idBagPos )
	--´ò¿×ÏûºÄ
	ret	= LuaFnStilettoCostExe( sceneId, selfId, nLevel*100+1+Bore_Count, idBagPosStuff, type  )

	if ret == -1 then
		--x311200_NotifyTip( sceneId, selfId, "²é±í´íÎó£¬ÎÊÎÊ²ß»®." )
		x311200_NotifyTip( sceneId, selfId, "Vui lòng nh¤p chuµt phäi ðøc l² nguyên li®u ðem ð£t vào nguyên li®u v¸ trí." )
		return
	elseif ret == -2 then
		if type == 1 then --1 µã½ðÖ®¼ý 2 º®Óñ¾«´â
			x311200_NotifyTip( sceneId, selfId, "#{XQC_20080509_07}" )
		else
			x311200_NotifyTip( sceneId, selfId, "#{JCDK_80905_07}" )
		end
		return
	elseif ret == -3 then
		if type == 1 then
			x311200_NotifyTip( sceneId, selfId, "#{XQC_20080509_08}" )
		else
			x311200_NotifyTip( sceneId, selfId, "#{JCDK_80905_08}" )
		end
		return
	elseif ret == -4 then
		if type == 1 then
			x311200_NotifyTip( sceneId, selfId, "#{XQC_20080509_07}" )
		else
			x311200_NotifyTip( sceneId, selfId, "#{JCDK_80905_07}" )
		end
		return
	elseif ret == 0 then --zchw
		x311200_NotifyTip( sceneId, selfId, "Tr× ti«n th¤t bÕi!" );
		return
	end

	--´ò¿×Ö´ÐÐ
	ret	= AddBagItemSlotFour( sceneId, selfId, idBagPos )
	if ret == -1 then
		x311200_NotifyTip( sceneId, selfId, "Trang b¸ ðøc l² th¤t bÕi" )
	elseif ret == -2 then
		x311200_NotifyTip( sceneId, selfId, "L²i nghiêm tr÷ng" )
	elseif ret == -3 then
		x311200_NotifyTip( sceneId, selfId, "Vui lòng ð£t vào trang b¸ c¥n ðøc l²." )
	elseif ret == -4 then
		x311200_NotifyTip( sceneId, selfId, "Thñc xin l²i,  trang b¸ ðã ðÕt t¾i ðøc l² cñc hÕn." ) 
	elseif ret == 1 then
	--Ð´ÐÐÎªÈÕÖ¾
	  local strLog =  format( "equip:%d level:%d material:%d", taozhuangid, nLevel, slotcailiao)
	  AuditSlotFour(sceneId, selfId, strLog)
	  
		x311200_NotifyTip( sceneId, selfId, "Trang b¸ ðøc l² thành công" )
		
		if isequipbind == 0 and isstuffbind == 1 and type == 2 then
			LuaFnItemBind( sceneId, selfId, idBagPos )
		end

	 	--³É¹¦¹«¸æ[DELETE 2019-6-4 22:07:42 XYZ ³ÌÒ§ÌúÒþÍË]
--	 	local transfer = GetBagItemTransfer(sceneId,selfId,idBagPos)
--	 	local str = ""
--	 	if type == 1 then
--	 		str = format( "#{_INFOUSR%s}#{AQ_11}#{_INFOMSG%s}#{AQ_32}#{_INFOMSG%s}#{AQ_12}", GetName(sceneId,selfId),szCailiao,transfer )
--	 	else
--	 		str = format( "#{_INFOUSR%s}#{AQ_11}#{_INFOMSG%s}#{AQ_31}#{_INFOMSG%s}#{AQ_12}", GetName(sceneId,selfId),szCailiao,transfer )
--	 	end
--	 	BroadMsgByChatPipe( sceneId, selfId, str, 4 )

		--Ôö¼ÓÌØÐ§
	 	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
end
