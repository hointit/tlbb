--ÐÂÊÖµ¹¼ÆÊ±¿ª½±
--2019-11-1 10:53:33 åÐÒ£×Ó
x889103_g_ScriptId = 889103
x889103_g_TimeAndEquipData = {3,5,7,9,10,12,12,12,12,12}
x889103_g_TimeItem = {
	{num = 1, itemId = {38000828}, itemName = {"#cffff01Thông Bäo phiªu 500(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38000828}, itemName = {"#cffff01Thông Bäo phiªu 500(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38000828}, itemName = {"#cffff01Thông Bäo phiªu 500(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
	{num = 1, itemId = {38001565}, itemName = {"#cffff01Thông Bäo phiªu 1000(#Gtân thü phúc lþi)"}},
}
--**********************************
--Áì½±
--**********************************
function x889103_TakeGift(sceneId,selfId,nState)
	if nState == nil or nState < 0 or nState > 10 then
		return
	end
	if sceneId == 77 then
		return
    end
	local nGiftLevel = GetMissionDataEx(sceneId,selfId,MD_NEWGUILD_LEVEL)
	if nGiftLevel >= 10 then
		
		return
	end
	if nGiftLevel ~= (nState - 1) or x889103_g_TimeItem[nState] == nil then
		x889103_NotifyTip( sceneId, selfId, "#{XRLJ_130806_2}" )
		x889103_OpenFreshManTime(sceneId,selfId)
		return
	end
	--Ê±¼äÅÐ¶Ï
	local nNowSelfTime = GetMissionDataEx(sceneId,selfId,MD_NEWGUILD_TIME);
	local nLastTime = LuaFnGetCurrentTime() - nNowSelfTime
	if nLastTime < 1 or nLastTime <  x889103_g_TimeAndEquipData[nGiftLevel + 1] * 60 then
		x889103_NotifyTip( sceneId, selfId, "#{XRLJ_130806_2}" )
		return
	end
	--±³°ü¿Õ¼äÅÐ¶Ï
	local nItem = x889103_g_TimeItem[nState].itemId
	BeginAddItem(sceneId)
	for i = 1,getn(nItem) do
		AddItem( sceneId,nItem[i],1)
	end
	if EndAddItem(sceneId,selfId) <= 0 then
		x889103_NotifyTip( sceneId, selfId, "#{TSMB_100412_08}" )
		return
	end
	SetMissionDataEx( sceneId, selfId, MD_NEWGUILD_LEVEL, nGiftLevel + 1 )
	SetMissionDataEx( sceneId, selfId, MD_NEWGUILD_TIME, LuaFnGetCurrentTime())
	--ÎïÆ·¸øÓè+°ó¶¨
	for i = 1,getn(nItem) do
		local nPos = TryRecieveItem( sceneId, selfId, nItem[i], 1 )
		if nPos >= 0 then
			x889103_NotifyTip( sceneId, selfId, format("Các hÕ ðã thành công lînh l­ v§t:#{_ITEM%s},vui lòng ki¬m tra túi ð°",nItem[i]) )
			LuaFnItemBind( sceneId, selfId, nPos )
		end
	end
	
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	if nState == 10 then
		SetMissionFlag(sceneId,selfId,MF_FRESHMAN_TIMEPRIZE,1)
		DispatchUICommand(sceneId,selfId, 1000000125)
		return
	end
	x889103_OpenFreshManTime(sceneId,selfId)
end
--**********************************
--´ò¿ªÐÂÊÖµ¹¼ÆÊ±UI
--**********************************
function x889103_OpenFreshManTime(sceneId,selfId)
	if GetMissionFlag(sceneId,selfId,MF_FRESHMAN_TIMEPRIZE) == 1 then
		return
	end
	local nGiftLevel = GetMissionDataEx(sceneId,selfId,MD_NEWGUILD_LEVEL)
	if nGiftLevel >= 10 then
		return
	end
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nGiftLevel + 1);
		UICommand_AddInt(sceneId,x889103_g_TimeAndEquipData[nGiftLevel + 1])  --time
		UICommand_AddInt(sceneId,1)
	EndUICommand(sceneId )
	DispatchUICommand(sceneId,selfId, 889103)
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x889103_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end