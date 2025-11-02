--¬•¿ºNPC
--«Æ∫Í÷Ê
--Author£∫Sunyan
x001154_g_ScriptId = 001154
x001154_g_strGongGaoInfo = {
  "#{_INFOUSR%s}#HTr‰i qua mµt phen cØ g°ng, rØt c¯c gÛp nh£t nguyÍn liÆu, m˜i ngﬂ∂i c˘ng nhau ch˙c m◊ng n‡o! T’i L‚u Lan (133,118) Ti´n Ho‡nh Tr¯ ¨ h˛p th‡nh#{_INFOMSG%s}!", 
  "#{_INFOUSR%s}#HTr‰i qua mµt phen cØ g°ng, rØt c¯c gÛp nh£t nguyÍn liÆu, m˜i ngﬂ∂i c˘ng nhau ch˙c m◊ng n‡o! T’i L‚u Lan (133,118) Ti´n Ho‡nh Tr¯ ¨ h˛p th‡nh#{_INFOMSG%s}!", 
  "#{_INFOUSR%s}#HTr‰i qua mµt phen cØ g°ng, rØt c¯c gÛp nh£t nguyÍn liÆu, m˜i ngﬂ∂i c˘ng nhau ch˙c m◊ng n‡o! T’i L‚u Lan (133,118) Ti´n Ho‡nh Tr¯ ¨ h˛p th‡nh#{_INFOMSG%s}!", 
  "#{_INFOUSR%s}#HTr‰i qua mµt phen cØ g°ng, rØt c¯c gÛp nh£t nguyÍn liÆu, m˜i ngﬂ∂i c˘ng nhau ch˙c m◊ng n‡o! T’i L‚u Lan (133,118) Ti´n Ho‡nh Tr¯ ¨ h˛p th‡nh#{_INFOMSG%s}!", 

}
--**********************************
-- ¬º˛Ωªª•»Îø⁄
--**********************************
function x001154_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "  #{AQSJ_090709_01}" )
		AddNumText( sceneId, x001154_g_ScriptId, "RËn bÂng ph·ch Th•n Ch‚m", 6, 100 )
		AddNumText( sceneId, x001154_g_ScriptId, "±i h‡n bÂng tinh th’ch", 6, 101 )
		AddNumText( sceneId, x001154_g_ScriptId, "BÂng ph·ch Th•n Ch‚m giæi thiÆu", 11, 102 )
		--AddNumText( sceneId, x001154_g_ScriptId, "dÊ liÆu ki¨m tra", 11, 103 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
-- ¬º˛¡–±Ì—°÷–“ªœÓ
--**********************************
function x001154_OnEventRequest( sceneId, selfId, targetId, eventId)
	if GetNumText() == 103 then
	    for i = 1,5 do
			--TryRecieveItem( sceneId, selfId, 20310113, 1)
		end
	end
    if GetNumText() == 4 then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000)
	
	elseif GetNumText() == 100 then
		--ªª–¬ΩÁ√Ê
	   	BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  070825)
	elseif GetNumText() == 101 then
		BeginEvent(sceneId)
			AddText( sceneId, "#{AQSJ_090709_13}" )
			AddNumText( sceneId, x001154_g_ScriptId, "±i h‡n bÂng tinh th’ch", 6, 155 )
			AddNumText( sceneId, x001154_g_ScriptId, "Tr∑ v´ trang •u", 14, 256 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	elseif GetNumText() == 155 then
		c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 20310113)
		if c0 >=20 then
			LuaFnDelAvailableItem(sceneId,selfId,20310113,20)
			local bagpos01 = TryRecieveItem( sceneId, selfId, 30008069, 1)--∏¯”Ë∫Æ±˘–« Ø
			local szItemTransfer = GetBagItemTransfer( sceneId, selfId, bagpos01 )
			x001154_ShowRandomSystemNotice( sceneId, selfId, szItemTransfer )
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
			x001154_NotifyFailBox( sceneId, selfId, targetId, "#{AQSJ_090709_18}" )
		else
			x001154_NotifyFailBox( sceneId, selfId, targetId, "#{AQSJ_090709_16}" )
		end
	elseif GetNumText() == 256 then
        x001154_OnDefaultEvent( sceneId, selfId,targetId )
	elseif GetNumText() == 102 then
		BeginEvent( sceneId )
		    AddText( sceneId, "#{AQSJ_090709_19}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	end

end

--**********************************
-- ∂‘ª∞¥∞ø⁄–≈œ¢Ã· æ
--**********************************
function x001154_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ∆¡ƒª÷–º‰–≈œ¢Ã· æ
--**********************************
function x001154_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

function x001154_ShowRandomSystemNotice( sceneId, selfId, strItemInfo )
	
	local PlayerName = GetName(sceneId,selfId)
	local nMsgIndex = random( 1, 4 )
	local str
	if nMsgIndex == 1 then
		str = format( x001154_g_strGongGaoInfo[1], PlayerName, strItemInfo )
	elseif nMsgIndex == 2 then
		str = format( x001154_g_strGongGaoInfo[2], PlayerName, strItemInfo )
	elseif nMsgIndex == 3 then
		str = format( x001154_g_strGongGaoInfo[3], PlayerName, strItemInfo )
	else
		str = format( x001154_g_strGongGaoInfo[4], PlayerName, strItemInfo )
	end
	BroadMsgByChatPipe( sceneId, selfId, str, 4 )
	
end


