--CDK
--2019-10-31 18:22:13 åÐÒ£×Ó
x999986_g_scriptId = 999986
x999986_g_CDKGift = {
	[1] = {
		{20501007,10},
		{20502006,10},
		{20310168,5},
		{38000948,5},
		{38002049,2},
		{30505822,2},
	},
	[2] = {
		{20501008,10},
		{20502007,10},
		{20310168,20},
		{38000948,10},
		{38002049,5},
		{30505822,5},
	},
}
--**********************************
-- ÁìÈ¡CDKÀñ°ü1
--**********************************
function x999986_CDKCardPrize(sceneId,selfId,nType)
	BeginAddItem(sceneId)
	for i = 1,getn(x999986_g_CDKGift[nType]) do
		AddItem( sceneId,x999986_g_CDKGift[nType][i][1], x999986_g_CDKGift[nType][i][2] )
	end
	EndAddItem(sceneId,selfId)
	AddItemListToHuman(sceneId,selfId)
	x999986_NotifyMsg(sceneId,selfId,"#{BDYB_090720_04}")
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 152, 0)
	local nCardName = ""
	if nType == 1 then
		nCardName = "Thë Tài Phú"
	elseif nType == 2 then
		nCardName = "Thë Tiêu Dao Kim"
	end
	AddGlobalCountNews( sceneId,format("#{_INFOUSR%s}#PNhìn quanh trái phäi, xác nh§n không ngß¶i nào xem xét sau ðó, thän nhiên xu¤t ra #G%s#Pgiao cho h¡n làm #GÐÕi Lý chúc phúc quý #Pðã ðÕt ðßþc #G%s#Ptrân quý quà t£ng.",GetName(sceneId,selfId),nCardName,GetItemName(sceneId,x999986_g_CDKGift[nType][1][1])))
end
--**********************************
-- ¼ì²é±³°üÀñ°üÄÚÈÝ
--**********************************
function x999986_CheckCardPrizeItem(sceneId,selfId,nType)
	if x999986_g_CDKGift[nType] == nil then
		x999986_NotifyMsg(sceneId,selfId,"#{CFWPJH_111101_05}")
		return 0
	end
	BeginAddItem(sceneId)
	for i = 1,getn(x999986_g_CDKGift[nType]) do
		AddItem( sceneId,x999986_g_CDKGift[nType][i][1], x999986_g_CDKGift[nType][i][2] )
	end
	if EndAddItem(sceneId,selfId) <= 0 then
		x999986_NotifyMsg(sceneId,selfId,"#{EXCHANGETLBB_TEX02}")
		return 0
	end
	return 1
end
--**********************************
-- ÐÑÄ¿ÌáÊ¾
--**********************************
function x999986_NotifyMsg(sceneId,selfId,Str)
	BeginEvent( sceneId )
		AddText( sceneId, Str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end