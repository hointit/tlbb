--»ÃÊÎÎäÆ÷
--build 2019-7-17 16:34:02 åĞÒ£×Ó
--½Å±¾ºÅ
x900024_g_scriptId = 900024
--MF_DECOWEAPON_DISPLAY = 81 --ÊÇ·ñ¼¤»î»ÃÊÎÎäÆ÷ 0¼¤»î1Î´¼¤»î
--EQUIP_DECO_WEAPON = 339 	 --×°ÊÎĞÔÎäÆ÷´æ´¢
--**********************************
--»ÃÊÎÎäÆ÷ÏÔÊ¾
--**********************************
function x900024_UpdateWeaponVisual(sceneId,selfId,nDecoVisualID,nType)
	local nEquipIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100);
	if nEquipIndex ~= 0 then
		if nType == 0 then --ÏÔÊ¾Ô­ÓĞÎäÆ÷
--			local nOldVisualID = GetBagItemParam(sceneId,selfId,100,3,1)
--			if nOldVisualID ~= nil and nOldVisualID ~= 0 and nEquipIndex ~= 0 then
				local nVisualID = LuaFnGetEquipVisualAndImpactInTable(sceneId,nEquipIndex);
				if nVisualID ~= -1 then
--					LuaFnSetEquipVisual(sceneId,selfId,100,nOldVisualID);
--				else
					LuaFnSetEquipVisual(sceneId,selfId,100,nVisualID);
				end
--			end
		elseif nType == 1 then --ÏÔÊ¾»ÃÊÎÎäÆ÷
			local nNowVisualID = LuaFnGetEquipVisual(sceneId,selfId,100)
			if nNowVisualID ~= 0 then
				SetBagItemParam(sceneId,selfId,100,3,1,nNowVisualID)--´æ´¢µ±Ç°ÎäÆ÷Íâ¹Û
				LuaFnSetEquipVisual(sceneId,selfId,100,nDecoVisualID)
			end
		elseif nType == 2 then --¸ü»»»ÃÊÎÎäÆ÷
			LuaFnSetEquipVisual(sceneId,selfId,100,nDecoVisualID);
		end
	end
	--Ë¢ĞÂ½ÇÉ«Íâ¹Û
	LuaFnUpdateHumanEquipDataToTarget(sceneId,selfId,selfId)
	--Ë¢ĞÂÌØÊâ¶¯×÷
	CallScriptFunction(999996,"AskNewEquipAction",sceneId,selfId)
end
--**********************************
--»ÃÊÎÎäÆ÷ÍÑÂä
--**********************************
function x900024_TakeOutDecoWeapon(sceneId,selfId)
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100) == 0 then
		x900024_Tips( sceneId, selfId, "Hi®n tÕi chßa trang b¸ Vû Khí, không th¬ ği«u chïnh Vû khí huy­n sÑc hi¬n th¸ trÕng thái" )
		return
	end
	local nItemID = GetMissionData(sceneId,selfId,EQUIP_DECO_WEAPON)
	if nItemID == 0 then
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x900024_Tips( sceneId, selfId, "#{JYYC_160622_65}" )
		return
	end
	if GetMissionFlag(sceneId,selfId,MF_DECOWEAPON_DISPLAY) == 0 then
		x900024_UpdateWeaponVisual(sceneId,selfId,0,0)
	end
	TryRecieveItem(sceneId,selfId,nItemID,1)
	SetMissionData(sceneId,selfId,EQUIP_DECO_WEAPON,0)
	DispatchUICommand(sceneId,selfId,1000000038)
end
--**********************************
--»ÃÊÎÎäÆ÷´©´÷
--**********************************
function x900024_UseDecoWeapon(sceneId,selfId,nPos)
	if nPos == nil then
		return
	end
	local nItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nPos )
	if nItemID == 0 then
		return
	end
	local nDecoVisualID = LuaFnEnumDecoWeapon(nItemID)
	if nDecoVisualID ~= -1 then
		--Ê×ÏÈ¿´¿´Ä¿Ç°ÓĞÃ»ÓĞ»ÃÊÎÎäÆ÷
		local nNowDecoID = GetMissionData(sceneId,selfId,EQUIP_DECO_WEAPON)
		if mod(nItemID,10) ~= 0 then
			--
			SetMissionData(sceneId,selfId,EQUIP_DECO_WEAPON,nItemID)
			DispatchUICommand(sceneId,selfId,1000000038)
			LuaFnEraseItem(sceneId,selfId,nPos)
			if nNowDecoID ~= 0 then
				TryRecieveItem(sceneId,selfId,nNowDecoID,1);
			end
		end
		if GetMissionFlag(sceneId,selfId,MF_DECOWEAPON_DISPLAY) == 0 then
			if nNowDecoID ~= 0 then
				x900024_UpdateWeaponVisual(sceneId,selfId,nDecoVisualID,2)
				return
			end
			x900024_UpdateWeaponVisual(sceneId,selfId,nDecoVisualID,1)
		end
	end
end
--**********************************
--µ÷Õû»ÃÊÎÎäÆ÷ÏÔÊ¾×´Ì¬
--**********************************
function x900024_Set_Display_DecoWeapon(sceneId,selfId,nIsDisplay)
	if nIsDisplay == nil then
		return
	end
	if nIsDisplay ~= 0 and nIsDisplay ~= 1 then
		return
	end
	if LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100) == 0 then
		x900024_Tips( sceneId, selfId, "Hi®n tÕi chßa trang b¸ Vû Khí, không th¬ ği«u chïnh Vû khí huy­n sÑc hi¬n th¸ trÕng thái" )
		return
	end
	local nSave = 0;
	if nIsDisplay == 0 then
		nSave = 1;
		x900024_UpdateWeaponVisual(sceneId,selfId,0,0)
	else
		local nItemID = GetMissionData(sceneId,selfId,EQUIP_DECO_WEAPON)
		if nItemID ~= 0 then
			local nDecoVisualID = LuaFnEnumDecoWeapon(nItemID)
			if nDecoVisualID ~= -1 then
				x900024_UpdateWeaponVisual(sceneId,selfId,nDecoVisualID,1)
			end
		end
		nSave = 0;
	end
	SetMissionFlag(sceneId,selfId,MF_DECOWEAPON_DISPLAY,nSave)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nIsDisplay)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000037)
end
--**********************************
--»ÃÊÎÎäÆ÷ÏÔÊ¾×´Ì¬Ë¢ĞÂ
--**********************************
function x900024_RefreshDecoWeapon(sceneId,selfId)
	if GetMissionFlag(sceneId,selfId,MF_DECOWEAPON_DISPLAY) == 0 then
		local nItemID = GetMissionData(sceneId,selfId,EQUIP_DECO_WEAPON)
		if nItemID ~= 0 then
			local nDecoVisualID = LuaFnEnumDecoWeapon(nItemID)
			if nDecoVisualID ~= -1 then
				x900024_UpdateWeaponVisual(sceneId,selfId,nDecoVisualID,1)
			end
		end
	else
		x900024_UpdateWeaponVisual(sceneId,selfId,0,0)
	end
end
--**********************************
--ÌáÊ¾ĞÅÏ¢
--**********************************
function x900024_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end