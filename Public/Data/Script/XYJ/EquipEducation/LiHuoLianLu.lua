--//////////////////////////
--Àë»ðÁ¶Â¯
--[BUILD 2019-5-30 09:15:31 åÐÒ£×Ó QQ857904341]
--//////////////////////////

--½Å±¾ºÅ
x890174_g_scriptId = 890174

x890174_g_JingJingShi = 20700053 	--¾«½ðÊ¯ËéÆ¬
x890174_g_LiHuo = 20700063			--Àë»ð
--ÌìÐþµØ»Æ»ìÊý¾Ý
x890174_g_TXDHH = {
	{1,1,"h²n"},
	{2,2,"hoàng"},
	{3,3,"ð¸a"},
	{5,5,"huy«n"},
	{10,10,"thiên"},
}
x890174_g_nYuanBao = 50 			--×ªÔËËùÐèÔª±¦	
--**********************************
--Ã¿ÈÕÊý¾ÝÖØÖÃ
--**********************************
function x890174_ResetLHLLData(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_LHLL_INDEX,1)
	SetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_ZHUANYUN,5)
	SetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_GETSTONE,5)
	SetMissionDataEx(sceneId,selfId,MD_LHLL_NYUANBAO,0) --20190601 aDD
end
--**********************************
--´ò¿ªÀë»ðÁ¶Â¯½çÃæ
--**********************************
function x890174_OpenFireStove(sceneId,selfId,targetId)
	local index = GetMissionDataEx(sceneId,selfId,MD_LHLL_INDEX)
	local yinhuo = GetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_ZHUANYUN)
	local lianshi = GetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_GETSTONE)
	if index == 0 then
		index = 1
	end
	
--	x890174_NotifyTips( sceneId, selfId, "yinhuo "..yinhuo )
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,targetId)
		UICommand_AddInt( sceneId,index)
		UICommand_AddInt( sceneId,yinhuo)
		UICommand_AddInt( sceneId,lianshi)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 890174)
end
--**********************************
--Ë¢ÐÂÀë»ðÁ¶Â¯½çÃæ
--**********************************
function x890174_ReFireStove(sceneId,selfId,targetId,nIndex,yinhuo,lianshi)
	if yinhuo < 0 then --ÕâÁ½¸ö»áÏÔÊ¾¸ºÊý-.-
		yinhuo = 0
	end
	if lianshi < 0 then
		lianshi = 0
	end
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,targetId)
		UICommand_AddInt( sceneId,nIndex)
		UICommand_AddInt( sceneId,yinhuo)
		UICommand_AddInt( sceneId,lianshi)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 890174)
end
--**********************************
--Òý»ð
--**********************************
function x890174_YinHuo(sceneId,selfId,ObjID,CheckButtonOk)
	if GetLevel(sceneId,selfId) < 80 then
		x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_40}" )
		return
	end
	if CheckButtonOk == nil or CheckButtonOk > 1 or CheckButtonOk < 0 then
		return
	end
	if ObjID == -1 then
		return
	end
	local nIndex = GetMissionDataEx(sceneId,selfId,MD_LHLL_INDEX)
	local yinhuo = GetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_ZHUANYUN)
	local lianshi = GetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_GETSTONE)
	--ÏÈ¿´¿´ÊÇ²»ÊÇ¶¥¼¶ÁË
	if nIndex >= 5 then
		x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_42}" )
		return
	end
	--ÔÙ¿´¿´ÊÇ²»ÊÇ¸ÃÌÍÇ®ÁË
	if yinhuo <= 0 then
--		x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_44}" )
--		return
		if CheckButtonOk == 1 then
			BeginUICommand(sceneId)
				UICommand_AddInt( sceneId,890174) --ScriptID
				UICommand_AddInt( sceneId,ObjID) --ObjID
				UICommand_AddString( sceneId,"YinHuo") --Function
				UICommand_AddString( sceneId,"#{LHLL_130624_49}") --Text   --[BUG 141 »Ö¸´¿Í»§¶ËµÄÌáÊ¾ÎÄ±¾] by Ò×Çà 
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20130819) --TheFireStove_MessageBox2.lua
			return
		else
			--ÕâÖÖÊÇÖ±½Ó¿ªÊ¼¹ºÂò
			local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
			if nYuanBao < x890174_g_nYuanBao then
				x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_45}" )
				return
			end
			LuaFnCostYuanBao(sceneId,selfId,x890174_g_nYuanBao)
			local nTodayCostYuanBao = GetMissionDataEx(sceneId,selfId,MD_LHLL_NYUANBAO)
			if nTodayCostYuanBao >= GMDATA_LiHuoLianLuCostLimit then
				x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_46}" )
				return
			end
			SetMissionDataEx(sceneId,selfId,MD_LHLL_NYUANBAO,nTodayCostYuanBao + x890174_g_nYuanBao)
		end
	end
	local nRandomLevel = 0
	if nIndex == 0 or nIndex == 1 then
		nRandomLevel = 100
	elseif nIndex == 2 then
		nRandomLevel = 67
	elseif nIndex == 3 then
		nRandomLevel = 67
	elseif nIndex == 4 then
		nRandomLevel = 67
	end
	local nRandom = random(1,100)
	local nIsSuccess = 0
	if nRandom <= nRandomLevel then
		nIsSuccess = 1 --×ªÔË³É¹¦ÁË£.¡
		nIndex = nIndex + 1
	else
		nIndex = nIndex - 1
	end
	if nIsSuccess == 1 then
		x890174_NotifyTips( sceneId, selfId, "v§n chuy¬n thành công, ly höa phß½ng pháp ðã tång lên"..x890174_g_TXDHH[nIndex][3].."#Hpháp." )
	else
		x890174_NotifyTips( sceneId, selfId, "v§n chuy¬n th¤t bÕi, ly höa phß½ng pháp ðã hàng ðªn"..x890174_g_TXDHH[nIndex][3].."#Hpháp." )
	end
	yinhuo = yinhuo - 1
	if yinhuo >= 0 then --·ÀÖ¹¸ºÊýÇé¿ö
		SetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_ZHUANYUN,yinhuo)
	end
	SetMissionDataEx(sceneId,selfId,MD_LHLL_INDEX,nIndex)
	x890174_ReFireStove(sceneId,selfId,ObjID,nIndex,yinhuo,lianshi)
end
--**********************************
--Á¶Ê¯
--**********************************
function x890174_LianShi(sceneId,selfId,CheckButtonOk)
	local lianshi = GetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_GETSTONE)
	local nIndex = GetMissionDataEx(sceneId,selfId,MD_LHLL_INDEX)
	local yinhuo = GetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_ZHUANYUN)
	--¿ÕÖµÄ¬ÈÏµÚÒ»½×
	if x890174_g_TXDHH[nIndex] == nil then
		nIndex = 1;
	end
	--·ÇphápÊý¾ÝÉ¸²é 2019-10-29 21:00:58 åÐÒ£×Ó
	if lianshi > 5 then
		lianshi = 5
		SetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_GETSTONE,5)
	end
	--´ÎÊýÂúÁË
	if lianshi <= 0 then
		x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_30}" )
	    return
	end
	--¼ì²é±³°ü¿Õ¼ä
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 2 then
		x890174_NotifyTips( sceneId, selfId, "#{LHLL_130624_31}" )
	    return
	end
	for i = 1,x890174_g_TXDHH[nIndex][1] do --¾«½ðÊ¯ËéÆ¬
		TryRecieveItem(sceneId,selfId,x890174_g_JingJingShi,1)
	end
	for i = 1,x890174_g_TXDHH[nIndex][2] do --Àë»ð
		TryRecieveItem(sceneId,selfId,x890174_g_LiHuo,1)
	end
	
	x890174_NotifyTips( sceneId, selfId,format("l¤y ðá thành công, ðÕt ðßþc %s#H cái Kim Tinh ThÕch toái phiªn cùng v¾i %s#H cái ly höa.",x890174_g_TXDHH[nIndex][1],x890174_g_TXDHH[nIndex][2]))
	lianshi = lianshi - 1
	nIndex = 1
	SetMissionDataEx(sceneId,selfId,MD_LHLL_INDEX,nIndex)
	SetMissionDataEx(sceneId,selfId,MD_LHLL_FREE_GETSTONE,lianshi)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x890174_ReFireStove(sceneId,selfId,0,nIndex,yinhuo,lianshi)
end
--**********************************
--ÆÁÄ»ÐÑÄ¿ÌáÊ¾
--**********************************
function x890174_NotifyTips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end