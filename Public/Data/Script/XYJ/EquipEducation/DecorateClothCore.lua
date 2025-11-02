--»ªÉÑÒÂ
--build 2019-7-17 16:34:02 åÐÒ£×Ó
--½Å±¾ºÅ
x900036_g_scriptId = 900036
--MF_DECOCLOTH_DISPLAY = 91 --ÊÇ·ñ¼¤»î»ªÉÑÒÂ 0¼¤»î1Î´¼¤»î
--EQUIP_DECO_CLOTH = 193 	 --»ªÉÑÒÂ
--&V0000
x900036_DecoVisual = {
	[10126001] = 587,
	[10126002] = 965,
}
--**********************************
--»ªÉÑÒÂÏÔÊ¾
--**********************************
function x900036_UpdateClothVisual(sceneId,selfId,nDecoVisualID,nType)
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 102);
	if nEquipIndex ~= 0 then
		if nType == 0 then --ÏÔÊ¾Ô­ÓÐÎäÆ÷
			local nOldVisualID = GetBagItemParam(sceneId,selfId,102,3,1)
			if nOldVisualID ~= nil and nOldVisualID ~= 0 and nEquipIndex ~= 0 then
				LuaFnSetEquipVisual(sceneId,selfId,102,nOldVisualID)
			end
		elseif nType == 1 then --ÏÔÊ¾»ªÉÑÒÂ
			local nNowVisualID = LuaFnGetEquipVisual(sceneId,selfId,102)
			if nNowVisualID ~= 0 then
				SetBagItemParam(sceneId,selfId,102,3,1,nNowVisualID)--´æ´¢µ±Ç°ÎäÆ÷Íâ¹Û
				LuaFnSetEquipVisual(sceneId,selfId,102,nDecoVisualID)
			end
		elseif nType == 2 then --¸ü»»»ªÉÑÒÂ
			LuaFnSetEquipVisual(sceneId,selfId,102,nDecoVisualID);
		end
	end
	--Ë¢ÐÂ½ÇÉ«Íâ¹Û
	LuaFnUpdateHumanEquipDataToTarget(sceneId,selfId,selfId)
end
--**********************************
--»ªÉÑÒÂÍÑÂä
--**********************************
function x900036_TakeOutDecoCloth(sceneId,selfId)
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 102) == 0 then
		x900036_Tips( sceneId, selfId, "Hi®n tÕi chßa trang b¸ Th¶i Trang, không th¬ ði«u chïnh hoa thß¶ng y hi¬n th¸ trÕng thái" )
		return
	end
	local nItemID = GetMissionData(sceneId,selfId,EQUIP_DECO_CLOTH)
	if nItemID == 0 then
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 0 then
		x900036_Tips( sceneId, selfId, "#{JYYC_160622_65}" )
		return
	end
	x900036_UpdateClothVisual(sceneId,selfId,0,0)
	local nBagPos = TryRecieveItem(sceneId,selfId,nItemID,1)
	LuaFnItemBind(sceneId,selfId,nBagPos);
	SetMissionData(sceneId,selfId,EQUIP_DECO_CLOTH,0)
	DispatchUICommand(sceneId,selfId,1000000038)
end
--**********************************
--»ªÉÑÒÂ´©´÷
--**********************************
function x900036_UseDecoCloth(sceneId,selfId,nPos)
	if nPos == nil then
		return
	end
	local nItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if nItemID == 0 then
		return
	end
	local nDecoVisualID = LuaFnGetEquipVisual(sceneId,selfId,nPos)--»ñÈ¡µ±Ç°»ªÉÑÒÂ
	--Ê×ÏÈ¿´¿´Ä¿Ç°ÓÐÃ»ÓÐ»ªÉÑÒÂ
	local nNowDecoID = GetMissionData(sceneId,selfId,EQUIP_DECO_CLOTH);
	if nItemID ~= 0 then
		--
		SetMissionData(sceneId,selfId,EQUIP_DECO_CLOTH,nItemID)
		DispatchUICommand(sceneId,selfId,1000000038)
		LuaFnEraseItem(sceneId,selfId,nPos)
		if nNowDecoID ~= 0 then
			TryRecieveItem(sceneId,selfId,nNowDecoID,1);
		end
		x900036_UpdateClothVisual(sceneId,selfId,nDecoVisualID,1)
	end
	if GetMissionFlag(sceneId,selfId,MF_DECOCLOTH_DISPLAY) == 0 then
		if nNowDecoID ~= 0 then
			x900036_UpdateClothVisual(sceneId,selfId,nDecoVisualID,2)
			return
		end
		x900036_UpdateClothVisual(sceneId,selfId,nDecoVisualID,1)
	end
end
--**********************************
--µ÷Õû»ªÉÑÒÂÏÔÊ¾×´Ì¬
--**********************************
function x900036_Set_Display_DecoCloth(sceneId,selfId,nIsDisplay)
	if nIsDisplay == nil then
		return
	end
	if nIsDisplay ~= 0 and nIsDisplay ~= 1 then
		return
	end
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 102) == 0 then
		x900036_Tips( sceneId, selfId, "Hi?n t?i chua trang b? Y Ph?c, không th? di?u ch?nh hoa thu?ng y hi?n th? tr?ng thái" )
		return
	end
	local nSave = 0;
	if nIsDisplay == 0 then
		nSave = 1;
		x900036_UpdateClothVisual(sceneId,selfId,0,0)
	else
		local nItemID = GetMissionData(sceneId,selfId,EQUIP_DECO_CLOTH)
		if nItemID ~= 0 then
			local nDecoVisualID = x900036_DecoVisual[nItemID]
			if nDecoVisualID ~= nil then
				x900036_UpdateClothVisual(sceneId,selfId,nDecoVisualID,1)
			end
		end
		nSave = 0;
	end
	SetMissionFlag(sceneId,selfId,MF_DECOCLOTH_DISPLAY,nSave)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nIsDisplay)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000120)
end
--**********************************
--ÌáÊ¾ÐÅÏ¢
--**********************************
function x900036_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end