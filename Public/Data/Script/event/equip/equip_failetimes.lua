--×°±¸¼õÉÙÐÞÀíÊ§°Ü´ÎÊý
--½Å±¾ºÅ
x809265_g_ScriptId = 809265
x809265_g_NPCName = "Âu Dã TØ"
--¼õÉÙÐÞÀíÊ§°Ü´ÎÊýUI 1005
--[MODIFY 2019-6-4 00:23:39 åÐÒ£×Ó QQ857904341]

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x809265_OnEnumerate( sceneId, selfId, targetId )

end

function x809265_EquipRepair_Yuanbao_Pay(sceneId,selfId,nMaterialID,bIsNotice,nItem1,bInEquip)
--	x809265_NotifysTip( sceneId, selfId, "nMaterialID "..nMaterialID.." bIsNotice  "..bIsNotice.." nItem1 "..nItem1.." bInEquip "..bInEquip )
	if nMaterialID == nil or bIsNotice == nil or nItem1 == nil or bInEquip == nil or bIsNotice > 1  or bIsNotice < 0 then
		return
	end
	if LuaFnGetAvailableItemCount(sceneId, selfId, nMaterialID) < 0 then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,nMaterialID,1,bIsNotice)
	else
		x809265_NotifysTip( sceneId, selfId, "Túi ð° cüa bÕn ðã có nhu§n v§t lµ , vui lòng ðem nhu§n v§t lµ ð£t vào ð¯i v¾i v¸ trí!")
		return
	end
end
--**********************************
--¼õÉÙÐÞÀíÊ§°Ü´ÎÊý[´©´÷×´Ì¬]
--**********************************
function x809265_EquipFaileTimesOnEquip(sceneId,selfId,nTargetID,nEquipID,nItemPos)
	--GetBagItemLevelÒÑÐÞÕý£¬¿É¶ÁÈ¡100+ xyz 2019-6-4 15:46:11 QQ857904341
	if nTargetID == nil or nEquipID == nil or nItemPos == nil or nEquipID < 0 or nItemPos < 0 then
		return
	end
	--2019-7-4 08:27:22 VIPËæÉí´¦Àí
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	if GetName(sceneId,nTargetID) ~= x809265_g_NPCName then
		--if LuaFnGetAccoutVipLevel(sceneId,selfId) < 4 then
		if nVipLevel < 4 then
			return
		end
	end
--	x809265_NotifysTip( sceneId, selfId, "nTargetID "..nTargetID.." nEquipID  "..nEquipID.." nItemPos "..nItemPos)
	nEquipID = nEquipID + 100
	--ÏÈ¿´¿´´©Ã»´©×°±¸
	local nEquipItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nEquipID )
	if nEquipItemID == nil or nEquipItemID < 10000000  then
		x809265_NotifysTip( sceneId, selfId, "#{XHRYH_170608_40}")
		return
	end
	--¿´¿´ÈóÎïÂ¶¿ÉÒÔÓÃ°É
	local ret = LuaFnIsItemAvailable( sceneId, selfId, nItemPos )
	if ret ~= 1 then
		x809265_NotifysTip( sceneId, selfId, "Nhu§n v§t lµ không th¬ sØ døng.")
		return
	end
	local sy_index = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nItemPos )
	if sy_index ~= 30900007 and sy_index ~= 30900000   then
		x809265_NotifysTip( sceneId, selfId, "Giäm b¾t s¯ l¥n sØa chæa th¤t bÕi c¥n nhu§n v§t lµ.")
		return
	end
	
	local text	= "Trang b¸ tång s¯ l¥n sØa thành công"
	local money = GetMoney( sceneId, selfId )
	local jiaozi = GetMoneyJZ(sceneId, selfId);
	local need_money = GetBagItemLevel( sceneId, selfId, nEquipID ) * 200
	if money + jiaozi < need_money then
		x809265_NotifysTip( sceneId, selfId, format( "Tång s¯ l¥n trang b¸ sØa c¥n #{_EXCHG%d}, trên ngß¶i bÕn ti«n vàng thiªu.", need_money ))
		return
	end
	local szTransfer = GetBagItemTransfer(sceneId,selfId, nItemPos);
	local szMsg;
	local szName;
	szName = GetName( sceneId, selfId );		
	if sy_index == 30900007  then
		ret = LuaFnFaileTimes( sceneId, selfId, nEquipID, nItemPos, 1 )
		szMsg = format( "#W#{_INFOUSR%s}#HSØ døng #W#{_INFOMSG%s}#H sau ðó, trang b¸ s¯ l¥n sØa thành công tång 1 l¥n, tránh cho trang b¸ sØa chæa th¤t bÕi 3 l¥n sau khi vÞ vøn.", szName, szTransfer );
	elseif sy_index == 30900000  then
		ret = LuaFnFaileTimes( sceneId, selfId, nEquipID, nItemPos, 0 )
		szMsg = format( "#W#{_INFOUSR%s}#HSØ døng #W#{_INFOMSG%s}#H sau ðó, trang b¸ s¯ l¥n sØa thành công khôi phøc tr· thành 3 l¥n, tránh cho trang b¸ sØa chæa th¤t bÕi 3 l¥n sau khi vÞ vøn.", szName, szTransfer );
	end
	if ret == 0 then
		LuaFnCostMoneyWithPriority( sceneId, selfId, need_money ) --zchw
		LuaFnEraseItem( sceneId, selfId, nItemIndex2 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		AddGlobalCountNews( sceneId, szMsg )
	end
	
	if ret == -1 then
		text="chßa biªt l²i."
	end
	if ret == -2 then
		text="trang b¸ không th¬ sØ døng."
	end
	if ret == -3 then
		text="Nhu§n v§t lµ không th¬ sØ døng."
	end
	if ret == -4 then
		text="#{XHRYH_170608_41}"
	end
	x809265_NotifysTip( sceneId, selfId, text)
end
--**********************************
--¼õÉÙÐÞÀíÊ§°Ü´ÎÊý
--**********************************
function x809265_EquipFaileTimes( sceneId, selfId,targetId, nItemIndex1, nItemIndex2)
	--2019-7-4 08:27:22 VIPËæÉí´¦Àí
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	if GetName(sceneId,targetId) ~= x809265_g_NPCName then
		--if LuaFnGetAccoutVipLevel(sceneId,selfId) < 4 then
		if nVipLevel < 4 then
			return
		end
	end
	local ret = LuaFnIsItemLocked( sceneId, selfId, nItemIndex1 )
	if ret ~= 0 then
		x809265_NotifysTip( sceneId, selfId, "Trang b¸ không th¬ sØ døng.")
		return
	end
	ret = LuaFnIsItemAvailable( sceneId, selfId, nItemIndex2 )
	if ret ~= 1 then
		x809265_NotifysTip( sceneId, selfId, "Nhu§n v§t lµ không th¬ sØ døng.")
		return
	end
	local szTransfer = GetBagItemTransfer(sceneId,selfId, nItemIndex2);
	local sy_index = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nItemIndex2 )
	if sy_index ~= 30900007 and sy_index ~= 30900000   then
		x809265_NotifysTip( sceneId, selfId, "Giäm b¾t s¯ l¥n sØa chæa th¤t bÕi c¥n nhu§n v§t lµ.")
		return
	end
	local text	= "Trang b¸ tång s¯ l¥n sØa thành công"
	local money = GetMoney( sceneId, selfId )
	local jiaozi = GetMoneyJZ(sceneId, selfId);
	local need_money = GetBagItemLevel( sceneId, selfId, nItemIndex1 ) * 200
	if money+jiaozi < need_money then
		x809265_NotifysTip( sceneId, selfId, format( "Tång s¯ l¥n trang b¸ sØa c¥n #{_EXCHG%d}, trên ngß¶i bÕn ti«n vàng thiªu.", need_money ))
		return
	end
	local szMsg;
	local szName;
	szName = GetName( sceneId, selfId );		
	if sy_index == 30900007  then
		ret = LuaFnFaileTimes( sceneId, selfId, nItemIndex1, nItemIndex2, 1 )
		szMsg = format( "#W#{_INFOUSR%s}#HSØ døng #W#{_INFOMSG%s}#H sau ðó, trang b¸ s¯ l¥n sØa thành công tång 1 l¥n, tránh cho trang b¸ sØa chæa th¤t bÕi 3 l¥n sau khi vÞ vøn.", szName, szTransfer );
	elseif sy_index == 30900000  then
		ret = LuaFnFaileTimes( sceneId, selfId, nItemIndex1, nItemIndex2, 0 )
		szMsg = format( "#W#{_INFOUSR%s}#HSØ døng #W#{_INFOMSG%s}#H sau ðó, trang b¸ s¯ l¥n sØa thành công khôi phøc tr· thành 3 l¥n, tránh cho trang b¸ sØa chæa th¤t bÕi 3 l¥n sau khi vÞ vøn.", szName, szTransfer );
	end
	if ret == 0 then
		LuaFnCostMoneyWithPriority( sceneId, selfId, need_money ) --zchw
		LuaFnEraseItem( sceneId, selfId, nItemIndex2 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		AddGlobalCountNews( sceneId, szMsg )
	end
	if ret == -1 then
		text = "chßa biªt l²i."
	end
	if ret == -2 then
		text = "trang b¸ không th¬ sØ døng."
	end
	if ret == -3 then
		text = "Nhu§n v§t lµ không th¬ sØ døng."
	end
	if ret == -4 then
		text = "#{XHRYH_170608_41}"
	end
	x809265_NotifysTip( sceneId, selfId, text)
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x809265_NotifysTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end