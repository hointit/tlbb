--ÐÂÉÌµêÏµÍ³
--2019-11-15 23:55:19 åÐÒ£×Ó
--QQ 857904341
--[BUG 112] ÐÞ¸´ÖÁ×ðÉÌµêVIPµÈ¼¶»ñÈ¡ BY Ò×Çà<QQ > 2021-1-27 0:28:12 
x900022_g_scriptId = 900022
x900022_g_JTMB_Item = {161,162,163,164,165,166} --»úÔµÃØ±¦´æ´¢Î»
x900022_g_JTMB_Item_MD = {45,46,47,48,49,50} --»úÔµÃØ±¦´«ÊäÎ»
x900022_g_JYMB_Price = {100,101,102,103,104,105} --»úÔµÃØ±¦¼Û¸ñÎ»
x900022_g_Recent_Item_MD = {51,52,53,54,55} --×î½ü¹ºÂò´«ÊäÎ»
--ÉÌµê±êÊ¶
x900022_g_CommonShop = 1;--ÆÕÍ¨ÉÌµê
x900022_g_HongLiShop = 2;--ºìÀûÉÌµê
x900022_g_VIPShop = 3;--VIPÉÌµê
x900022_g_XYZShop = 4; --¸£Â»µãÉÌµê
--**********************************
--Í¨ÓÃ½Ó¿Ú
--**********************************
function x900022_Shop(sceneId,selfId,A,B,C,D,E,F)
--	x900022_NotifyTip( sceneId, selfId, "A "..A.." B "..B.." C "..C.." D "..D.." E "..E);
	if A == 0 then --ÆÕÍ¨×ó¼üµã»÷¹ºÂò
		x900022_LClick_Buy(sceneId,selfId,B,C,D,E)
		return
	end
	if A == 1 then --×î½ü¹ºÂòË¢ÐÂ
--		x900022_RefreshRecentData(sceneId,selfId)
		return
	end
	if A == 2 then --×î½ü¹ºÂò»Ø¹º
		x900022_BuyRecentItem(sceneId,selfId,B,C)
		return
	end
	if A == 3 then --ÅúÁ¿¹ºÂò
		x900022_MultiBuy(sceneId,selfId,B,C,D,E,F)
		return
	end
	if A == 4 then --ºìÀûÉÌµê¹ºÂò
		x900022_HongLiBuy(sceneId,selfId,B,C,D,E)
		return
	end
	if A == 5 then --¸£Â»µãÉÌµê¹ºÂò
		x900022_BuyXYZBooth(sceneId,selfId,B,C,D,E)
		return
	end
	if A == 6 then --ÖÁ×ðÉÌµê¹ºÂò
		x900022_BuyVIPBooth(sceneId,selfId,B,C,D,E)
		return
	end
	if A == 100 then --ÊÔ´©
		x900022_Try(sceneId,selfId,B,C,D,E)
		return
	end
end
--**********************************
--ÇëÇóÉÌµêÐÅÏ¢
--**********************************

function x900022_AskNewShopItemMsg(sceneId,selfId,shopA,shopB)
	--ºìÀûÉÌµê
	if shopA >= 100 and shopA < 200 then
		LuaFnRefreshNewShopMsg(sceneId,selfId,x900022_g_HongLiShop,shopA - 100,shopB,10)
		DispatchUICommand( sceneId, selfId, 1000000134 )
		return
	end
	--¸£Â»µãÉÌµê
	if shopA >= 200 and shopA < 300 then
		LuaFnRefreshNewShopMsg(sceneId,selfId,x900022_g_XYZShop,shopA - 200,shopB,10)
		DispatchUICommand( sceneId, selfId, 1000000134 )
		return
	end
	--ÖÁ×ðÉÌµê
	if shopA >= 400 and shopA < 500 then
		LuaFnRefreshNewShopMsg(sceneId,selfId,x900022_g_VIPShop,shopA - 400,shopB,10)
		DispatchUICommand( sceneId, selfId, 1000000134 )
		return
	end
	LuaFnRefreshNewShopMsg(sceneId,selfId,1,shopA,shopB,10)
	DispatchUICommand( sceneId, selfId, 1000000134 )
end
--**********************************
--ÖÁ×ðÉÌµê¹ºÂò
--**********************************
function x900022_BuyVIPBooth(sceneId,selfId,shopA,shopB,nPage,nIndex)
	shopA = shopA - 400
	if x900022_CheckCanBuy(sceneId,selfId,shopA,shopB,nPage,nIndex) ~= 1 then
		return
	end
	local nRealIndex = (nPage - 1)*18 + nIndex;
	local nItemID,nItemNum,nItemPrice,nItemSign = LuaFnGetNewShopItemData(sceneId,x900022_g_VIPShop,shopA,shopB,nRealIndex);
	if nItemID == 0 then
		x900022_NotifyTip( sceneId, selfId, "#{FFSDGZ_120615_39}");
		return
	end
--	AddGlobalCountNews(sceneId,"nItemID "..GetItemName(sceneId,nItemID));
--	AddGlobalCountNews(sceneId,"nItemSign "..nItemSign);
	--VIPµÈ¼¶ÌØÐ´
	--local nVipLevel = LuaFnGetAccoutVipLevel(sceneId,selfId)
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--x900022_NotifyTip( sceneId, selfId, "µ±Ç°VIPµÈ¼¶"..tonumber(nVipLevel));
	if nVipLevel < nItemSign then
		x900022_NotifyTip( sceneId, selfId, format("C¤p VIP cüa bÕn chßa ðÕt t¾i c¤p %d, không th¬ mua",nItemSign));
		return
	end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nItemPrice > nYuanBao then
		x900022_NotifyTip( sceneId, selfId, "#{FFSDGZ_120615_40}")
		return
	end
	--¿´¿´±³°ü¿Õ¼ä¹»²»¹»
	BeginAddItem(sceneId);
	AddItem(sceneId,nItemID,nItemNum);
	if EndAddItem(sceneId,selfId) <= 0 then
		x900022_NotifyTip( sceneId, selfId,StringTable_GetData(342) )
		return
	end
	LuaFnCostYuanBao(sceneId,selfId,nItemPrice);
	AddItemListToHuman(sceneId,selfId);
	x900022_NotifyTip( sceneId, selfId, format("Các hÕ mua %d cái %s",nItemNum,GetItemName(sceneId,nItemID)));
	--ÖÁ×ðÉÌµê ×î½ü¹ºÂò 2019-8-31 14:00:35 åÐÒ£×Ó
	local RecentData = x900022_GetRecentData(sceneId,selfId,1)
	local nFinalData = {}
	--==============
	local nSameCount = 0
	for i = 1,5 do
		if RecentData[i] == nItemID then
			nSameCount = nSameCount + 1
		end
	end
	if nSameCount > 0 then
		return
	end
	--==============
	nFinalData[1] = nItemID
	for i = 2,5 do
		nFinalData[i] = RecentData[i - 1]
	end
	--x900022_SetRecentData(sceneId,selfId,nFinalData,1)
	x900022_RefreshRecentData(sceneId,selfId,1) --Ë¢ÐÂ
end
--**********************************
--¸£Â»µãÉÌµê¹ºÂò
--**********************************
function x900022_BuyXYZBooth(sceneId,selfId,shopA,shopB,nPage,nIndex)
	shopA = shopA - 200
	if x900022_CheckCanBuy(sceneId,selfId,shopA,shopB,nPage,nIndex) ~= 1 then
		return
	end
	local nRealIndex = (nPage - 1)*18 + nIndex
	local nItemID,nItemNum,nItemPrice = LuaFnGetNewShopItemData(sceneId,x900022_g_XYZShop,shopA,shopB,nRealIndex);
	if nItemID == 0 then
		x900022_NotifyTip( sceneId, selfId, "#{FFSDGZ_120615_39}");
		return
	end
	local nXYZ = XiaoYaoZhi(sceneId,selfId,2,0)
	if nItemPrice > nXYZ then
		x900022_NotifyTip( sceneId, selfId, "#{YBFQ_100106_4}")
		return
	end
	BeginAddItem(sceneId);
	AddItem(sceneId,nItemID,nItemNum);
	if EndAddItem(sceneId,selfId) <= 0 then
		x900022_NotifyTip( sceneId, selfId,StringTable_GetData(342) )
		return 	
	end
	XiaoYaoZhi(sceneId,selfId,1,nItemPrice)
	AddItemListToHuman(sceneId,selfId);
	x900022_NotifyTip( sceneId, selfId, format("Các hÕ mua %d cái %s",nItemNum,GetItemName(sceneId,nItemID)));

	--¸£Â»µãÉÌµê ×î½ü¹ºÂò 2019-8-31 14:01:38 åÐÒ£×Ó
	local RecentData = x900022_GetRecentData(sceneId,selfId,2)
	local nFinalData = {}
	--==============
	local nSameCount = 0
	for i = 1,5 do
		if RecentData[i] == nItemID then
			nSameCount = nSameCount + 1
		end
	end
	if nSameCount > 0 then
		return
	end
	--==============
	nFinalData[1] = nItemID
	for i = 2,5 do
		nFinalData[i] = RecentData[i - 1]
	end
	--x900022_SetRecentData(sceneId,selfId,nFinalData,2)
	x900022_RefreshRecentData(sceneId,selfId,2) --Ë¢ÐÂ
end

--**********************************
--»úÔµÃØ±¦¹ºÂò
--**********************************
function x900022_BuyJiYuanBooth(sceneId,selfId,nIndex)

	if(nIndex < 1 or nIndex > 6) then
		return
	end
	local nJiYuanData = GetMissionDataEx(sceneId,selfId,x900022_g_JTMB_Item[nIndex])
--	x900022_NotifyTip( sceneId, selfId, "nJiYuanData "..nJiYuanData)
	
	--local nItemStatus = floor(nJiYuanData/10000000);
	if nJiYuanData == 0 then
		x900022_NotifyTip(sceneId,selfId,"#{FFSDGZ_120615_57}")
		return
	end
	local nMainIndex = mod(floor(nJiYuanData/100000),100)
	local nMinIndex = mod(floor(nJiYuanData/1000),100)
	local nItemIndex = mod(nJiYuanData,1000)
	local nItemID,nItemNum,nPrice = LuaFnGetNewShopItemData(sceneId,x900022_g_CommonShop,nMainIndex,nMinIndex,nItemIndex);
	--AddGlobalCountNews(sceneId,nItemID)
	if nItemID > 0 then
		nPrice = floor(nPrice * tonumber(0.6))
		if nPrice <= 0 then
			nPrice = 1
		end
		local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
		if nYuanBao < nPrice then
			x900022_NotifyTip( sceneId, selfId, format(StringTable_GetData(341),nPrice))
			return
		end
		BeginAddItem(sceneId)
		AddItem(sceneId,nItemID,nItemNum)
		if EndAddItem(sceneId,selfId) <= 0 then
			x900022_NotifyTip( sceneId, selfId,StringTable_GetData(342) )
			return 	
		end
        
		--±ê¼Ç¹ºÂò
		for i = 1,nItemNum do
			local nBuyPos = TryRecieveItem(sceneId,selfId,nItemID,1)
			LuaFnItemBind(sceneId,selfId,nBuyPos)
		end
		LuaFnCostYuanBao(sceneId,selfId,nPrice)
		--nJiYuanData = nJiYuanData + 10000000
		SetMissionDataEx(sceneId,selfId,x900022_g_JTMB_Item[nIndex],0)
		LuaFnUpdateMissionDataToClient(sceneId,selfId,x900022_g_JTMB_Item_MD[nIndex],0)
		DispatchUICommand(sceneId,selfId,1000000102)
		x900022_NotifyTip( sceneId, selfId,"Các hÕ mua "..nItemNum.." cái "..GetItemName(sceneId,nItemID))
	end
end

function LuaFnGeneralJiYuanItemEx(sceneId,selfId)--Q546528533»úÔµÃØ±¦ÖØÐ´   
   local JiYuanItemEx ={}
   x900022_SetJiYuanMiBao(sceneId,selfId)   
   JiYuanItemEx = x900022_GetJiYuanMiBao(sceneId,selfId)
   local isOk = 0
   for i = 1,6 do
      if JiYuanItemEx[i] == 0 then
	     isOk = 1
	  end
   end
   if isOk == 1 then
      JiYuanItemEx[1],JiYuanItemEx[2],JiYuanItemEx[3],JiYuanItemEx[4],JiYuanItemEx[5],JiYuanItemEx[6] = 0,0,0,0,0,0
   end
   return JiYuanItemEx
end
function x900022_SetJiYuanMiBao(sceneId,selfId)  --- LuaFnGeneralJiYuanItem(sceneId)
	local GetJiYuanMiBao = x900022_GetJiYuanMiBao(sceneId,selfId);	
	local nNewData = "";
	for i = 1,6 do
		if GetJiYuanMiBao[i] == 0 then
		   GetJiYuanMiBao[i] = tostring(LuaFnGeneralJiYuanItem(sceneId))
		   break;
		end
	end
	for i = 1,6 do
		nNewData = nNewData..tostring(GetJiYuanMiBao[i]).."\n";
	end
	local nHandle = openfile("./JiYuanMiBao/"..LuaFnGetGUID(sceneId, selfId)..".txt", "w")
	if nHandle and nil ~= nHandle then
		if nNewData ~= nil and nNewData ~= "" then
			write(nHandle, nNewData)
		end
		closefile(nHandle)
	end
 end
 
 function x900022_GetJiYuanMiBao(sceneId,selfId)
	local nHand = openfile("./JiYuanMiBao/"..LuaFnGetGUID(sceneId, selfId)..".txt", "r");
	local Data = {0,0,0,0,0,0}   
	if nHand then
		for i = 1,6 do
			local LineData = read(nHand, "*l")
			if LineData ~= nil then
				Data[i] = tonumber(LineData);
			end
		end
		closefile(nHand);
	end	
	return Data	
 end
 function x900022_ClearText(sceneId,selfId)
    local nHandle = openfile("./JiYuanMiBao/"..LuaFnGetGUID(sceneId, selfId)..".txt", "wb")
	local str = ""
	for i = 1,6 do
	   str = str.."0\n"
	end
	write(nHandle, str)
	closefile(nHandle)
 end
--**********************************
--ÇëÇó»úÔµÃØ±¦Êý¾Ý
--**********************************
function x900022_AskJiYuanBooth(sceneId,selfId)
	--0 00 00 000
	--·Ç·¨²ÎÊý¹ýÂË
	if sceneId < 0 or selfId < 14999 or selfId > 29999 then
		return
	end
	if LuaFnIsObjValid(sceneId,selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,selfId) ~= 1 then
		return
	end
	local nDayTime = GetMissionData(sceneId,selfId,MD_JYMB_TIME)
	
	local nJiyuanDataTable  = LuaFnGeneralJiYuanItemEx(sceneId,selfId)
	if nDayTime ~= GetDayTime() then
	    x900022_ClearText(sceneId,selfId)
		SetMissionData(sceneId,selfId,MD_JYMB_TIME,GetDayTime())
	end			
	if nJiyuanDataTable[6] ~= 0 then
		for i = 1,6 do
			local nJiyuanData = nJiyuanDataTable[i]
			SetMissionDataEx(sceneId,selfId,x900022_g_JTMB_Item[i],nJiyuanData)
			--Êý¾Ý´«Êä 2019-11-17 16:36:26 åÐÒ£×Ó
			local nMainIndex = mod(floor(nJiyuanData/100000),100)--5
			local nMinIndex = mod(floor(nJiyuanData/1000),100)--3
			local nItemIndex = mod(nJiyuanData,1000)--57
			local nItemID,_,nPrice = LuaFnGetNewShopItemData(sceneId,x900022_g_CommonShop,nMainIndex,nMinIndex,nItemIndex);
			nPrice = floor(nPrice * tonumber(0.6))
			if nPrice <= 0 then
				nPrice = 1
			end
			LuaFnUpdateMissionDataToClient(sceneId,selfId,x900022_g_JTMB_Item_MD[i],nItemID)
			LuaFnUpdateMissionDataToClient(sceneId,selfId,x900022_g_JYMB_Price[i],nPrice)
			
		end		
	else--Èç¹ûÊÇµ±ÌìÖ±½Ó¶ÁÈ¡½Ó¿ÚÊý¾Ý
		for i = 1,6 do
			--Êý¾Ý´«Êä 2019-11-17 16:36:26 åÐÒ£×Ó
			local nJiYuanData = GetMissionDataEx(sceneId,selfId,x900022_g_JTMB_Item[i])
			local nMainIndex = mod(floor(nJiYuanData/100000),100)--5
			local nMinIndex = mod(floor(nJiYuanData/1000),100)--1
			local nItemIndex = mod(nJiYuanData,1000)--030
			local nItemID,_,nPrice = LuaFnGetNewShopItemData(sceneId,x900022_g_CommonShop,nMainIndex,nMinIndex,nItemIndex);
			nPrice = floor(nPrice * tonumber(0.6))
			if nPrice <= 0 then
				nPrice = 1
			end
			LuaFnUpdateMissionDataToClient(sceneId,selfId,x900022_g_JTMB_Item_MD[i],nItemID)
			LuaFnUpdateMissionDataToClient(sceneId,selfId,x900022_g_JYMB_Price[i],nPrice)
		end
	end
	
	DispatchUICommand(sceneId,selfId,1000000102)
end
--**********************************
--¼ì²éÊÇ·ñÄÜ¹»¼ÌÐø¹ºÂò
--**********************************
function x900022_CheckCanBuy(sceneId,selfId,shopA,shopB,nPage,nIndex)
	local nCheck = 1
	if sceneId == 444 or sceneId == 445 or sceneId == 446 then
		x900022_NotifyTip(sceneId,selfId,"BÕn hi®n tÕi · thí kiªm thiên hÕ ð¤u trß¶ng, không th¬ mua v§t ph¦m!")
		nCheck = 0
		return nCheck
	end
	-- if shopA ~= nil and shopB ~= nil and shopA == 7 and (shopB == 3 or shopB == 4) then
		-- x900022_NotifyTip(sceneId,selfId,"µ±Ç°ÉÌÆ·ÔÝ²»¿ª·Å¹ºÂò")
		-- nCheck = 0
		-- return nCheck
	-- end
	return nCheck
end
--**********************************
--Ôª±¦ÉÌ³ÇµÀ¾ß¿ìËÙ¹ºÂò»Øµ÷
--**********************************
function x900022_BuyMaterial(sceneId,selfId)
	local nItemID = LuaFnGetGlobalPlayerData(sceneId,selfId,1)--GetMissionDataEx(sceneId,selfId,MD_SHOPSYS_ID)
	local nMaterialNum = LuaFnGetGlobalPlayerData(sceneId,selfId,2)--GetMissionDataEx(sceneId,selfId,MD_SHOPSYS_NUM)
	local nItemPrice = LuaFnGetGlobalPlayerData(sceneId,selfId,3)--GetMissionDataEx(sceneId,selfId,MD_SHOPSYS_PRICE)
	if nItemID == nil or nItemID == 0 then
		x900022_NotifyTip( sceneId, selfId, "Phøc vø dæ li®u d¸ thß¶ng, mua th¤t bÕi, vui lòng mµt l¥n næa tiªn hành mua!" )	
		return
	end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < nItemPrice then
		x900022_NotifyTip( sceneId, selfId, format(StringTable_GetData(341),nItemPrice) )	
		return
	end
	LuaFnCostYuanBao(sceneId,selfId,nItemPrice);
	BeginAddItem(sceneId)
	AddItem( sceneId,nItemID, nMaterialNum )
	local ret = EndAddItem(sceneId,selfId)
	if ret > 0 then
		AddItemListToHuman(sceneId,selfId)
	end
	x900022_NotifyTip( sceneId, selfId, format("Các hÕ mua %d cái %s",tostring(nMaterialNum),GetItemName(sceneId,nItemID)))	
end
--**********************************
--Ôª±¦ÉÌ³ÇµÀ¾ß¿ìËÙ¹ºÂò
--**********************************
--ItemID ²ÄÁÏID
--nMaterialNum ²ÄÁÏÊýÁ¿
--nPayCheck ÊÇ·ñÈ·ÈÏ 0 ²»È·ÈÏ 1 È·ÈÏ
--ret nPosID ¹ºÂòºóµÄ²ÄÁÏÎ»ÖÃ
function x900022_LuaFnBuyNotEnoughMaterial(sceneId,selfId,ItemID,nMaterialNum,nPayCheck,nExMsg)
	--x900022_g_ShopItemTable[shopA][shopB][nRealIndex]
	local nItemPrice = LuaFnGetNotEnoughMaterialPrice(sceneId,ItemID);
	if nItemPrice == 0 then
		x900022_NotifyTip( sceneId, selfId, format("Kim nguyên bäo cØa hàng tÕm th¶i ko có %s tiêu thø, vui lòng ðªn cái khác cách giao d¸ch, phó bän, hoÕt ðµng thu hoÕch!",GetItemName(sceneId,ItemID)) )
		return -1
	end
	BeginAddItem(sceneId)
	AddItem(sceneId,ItemID,nMaterialNum)
	if EndAddItem(sceneId,selfId) <= 0 then
		x900022_NotifyTip( sceneId, selfId,StringTable_GetData(342) )
		return 	
	end
	if nPayCheck ~= nil and nPayCheck >= 1 then

		--SetMissionDataEx(sceneId,selfId,MD_SHOPSYS_ID,ItemID);Òò½Ó¿ÚÒì³£·ÏÆú
		--SetMissionDataEx(sceneId,selfId,MD_SHOPSYS_NUM,nMaterialNum);
		--SetMissionDataEx(sceneId,selfId,MD_SHOPSYS_PRICE,nItemPrice);
        --¸ÄÁÙÊ±£¬ÕâÀï¿ì½Ý¹ºÂò¶«Î÷²»»á´æÔÚ¹ý³¡¾°Ö®¼äµÄ²Ù×÷
		LuaFnSetGlobalPlayerData(sceneId,selfId,1,ItemID)
		LuaFnSetGlobalPlayerData(sceneId,selfId,2,nMaterialNum)
		LuaFnSetGlobalPlayerData(sceneId,selfId,3,nItemPrice)
		BeginUICommand(sceneId)
		if nExMsg == nil then
			UICommand_AddString(sceneId,"#cfff263Các hÕ xác nh§n tiêu phí #G"..nItemPrice.." #cfff263Kim nguyên bäo ðªn mua #G"..nMaterialNum.." Ki®n "..GetItemName(sceneId,ItemID).." #cfff263Sao?")
		else
			UICommand_AddString(sceneId,nExMsg)
		end
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000000002)
		return -1
	else
		local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
		if nYuanBao < nItemPrice then
			x900022_NotifyTip( sceneId, selfId, format(StringTable_GetData(341),nItemPrice) )	
			return -1
		end
		LuaFnCostYuanBao(sceneId,selfId,nItemPrice)
		local nItemPos = -1
		for i = 1,nMaterialNum do
			nItemPos = TryRecieveItem(sceneId,selfId,ItemID,1)
		end		
		x900022_NotifyTip( sceneId, selfId, "Các hÕ mua "..tostring(nMaterialNum).." cái "..GetItemName(sceneId,ItemID))
		return nItemPos
	end
end
--**********************************
--ÊÔ´©Ê¹ÓÃ
--**********************************
function x900022_Try(sceneId,selfId,shopA,shopB,nPage,nIndex)
	--ÉÌµêÀàÐÍÅÐ¶Ï
	local nType = floor(shopA/100);
	local nShopSign = x900022_g_CommonShop;
	if nType == 2 then
		nShopSign = x900022_g_XYZShop;
	elseif nType == 4 then
		nShopSign = x900022_g_VIPShop;
	end
	local nRealIndex = (nPage - 1)*18 + nIndex;
	local nItemID = LuaFnGetNewShopItemData(sceneId,nShopSign,shopA,shopB,nRealIndex);
	if nItemID == 0 then
		return
	end
	local nEquipPoint = GetItemEquipPoint(nItemID)
	if nEquipPoint == 2 then
		local nVisual = LuaFnGetEquipVisualAndImpactInTable(sceneId,nItemID)
		if nVisual == -1 then
			x900022_NotifyTip( sceneId, selfId, "#{ShopFitting_0}")
			return
		end
		--Ê×ÏÈ¿´¿´±³°üÓÐÃ»ÓÐ¶ÔÓ¦×°±¸
		local nFinPos = -1
		for i = 0,29 do
			if LuaFnGetBagEquipType( sceneId, selfId, i ) == 2 then
				nFinPos = i
			end
		end
		if nFinPos ~= -1 then
			BeginUICommand(sceneId)
				UICommand_AddInt(sceneId,nFinPos)
				UICommand_AddInt(sceneId,nVisual)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 2019051201)	
			return
		else
			--Ã»ÓÐÄÜÌæ»»µÄ×°±¸£¬¸ÃËÀ£¡£¡
			x900022_NotifyTip( sceneId, selfId, "Vui lòng tÕi trong túi ð° cüa ngß½i ð£t vào nh¤t ki®n Th¶i Trang")
			return
		end
	elseif nEquipPoint == 8 then
		if nVisual == -1 then
			x900022_NotifyTip( sceneId, selfId, "#{ShopFitting_0}")
			return
		end
	else
		x900022_NotifyTip( sceneId, selfId, "#{ShopFitting_0}")
		return
	end
end
--**********************************
--ºìÀûÉÌµê
--**********************************
function x900022_HongLiBuy(sceneId,selfId,shopA,shopB,nPage,nIndex)
	if x900022_CheckCanBuy(sceneId,selfId,shopA,shopB,nPage,nIndex) ~= 1 then
		return
	end
	local nRealIndex = (nPage - 1)*18 + nIndex;
	local nItemID,nItemNum,nItemPrice = LuaFnGetNewShopItemData(sceneId,x900022_g_HongLiShop,shopA,shopB,nRealIndex);
	if nItemID == 0 then
		x900022_NotifyTip( sceneId, selfId, "#{FFSDGZ_120615_39}");
		return
	end
	local nHongLi = GetMissionData(sceneId,selfId,XYJ_HONGLI)
	if nItemPrice > nHongLi then
		x900022_NotifyTip( sceneId, selfId, "#{LJSD_120508_21}") --¶Ô²»Æð£¬ÄúµÄºìÀûÊýÁ¿²»×ã£¬Íê³ÉÃ¿ÖÜµÄ¹¤×ÊÈÎÎñ¿ÉÒÔ»ñµÃºìÀû¡£
		return
	end
	BeginAddItem(sceneId,selfId);
	AddItem(sceneId,nItemID,nItemNum);
	--ºìÀû±¦Ê¯ÌØÐ´ 2019-11-24 22:24:29 åÐÒ£×Ó
	local nIsGem = LuaFnGetGemGradeInfo(nItemID);
	if EndAddItem(sceneId,selfId) <= 0 then
		x900022_NotifyTip( sceneId, selfId,StringTable_GetData(342) )
		return 	
	end
	SetMissionData(sceneId,selfId,XYJ_HONGLI,nHongLi - nItemPrice)
	if nIsGem == -1 then
		AddItemListToHuman(sceneId,selfId);
	else
		--ºìÀû±¦Ê¯ÌØÐ´°ó¶¨
		for i = 1,nItemNum do
			local nPos = TryRecieveItem(sceneId,selfId,nItemID,1)
			LuaFnItemBind(sceneId,selfId,nPos)
		end
	end
	
	x900022_NotifyTip( sceneId, selfId, format("Các hÕ mua %d cái %s",nItemNum,GetItemName(sceneId,nItemID)));
end
--**********************************
--ÅúÁ¿¹ºÂò
--**********************************
function x900022_MultiBuy(sceneId,selfId,shopA,shopB,nPage,nIndex,nNum)
	if x900022_CheckCanBuy(sceneId,selfId,shopA,shopB,nPage,nIndex) ~= 1 then
		return
	end
	if nIndex == nil then
		return
	end
	--ÉÌµêÀàÐÍÅÐ¶Ï
	local nType = floor(shopA/100);
	local nShopSign = 1;
	if nType == 2 then
		nShopSign = x900022_g_XYZShop;
	elseif nType == 4 then
		nShopSign = x900022_g_VIPShop;
	end
--	local nRealIndex = (nPage - 1)*18 + nIndex;
	local nItemID,nItemNum,nItemPrice = LuaFnGetNewShopItemData(sceneId,nShopSign,shopA,shopB,nIndex + 1);
	if nItemID == 0 then
		x900022_NotifyTip( sceneId, selfId, "#{FFSDGZ_120615_39}");
		return
	end

	local nSelfPrize = 0
	--ÐÂÉÌµê£¬»õ±ÒÔö¼Ó 2019-8-31 13:58:34 åÐÒ£×Ó
	if nType == 0 or nType == 1 then
		nSelfPrize = YuanBao(sceneId,selfId,selfId,3,0)
	elseif nType == 2 then
		nSelfPrize = XiaoYaoZhi(sceneId,selfId,2,0)
	end
	--ÅúÁ¿¹ºÂòÐÞÕý
	nItemPrice = nItemPrice * nNum 
	--ÅúÁ¿¹ºÂòÐÞÕý
	if nSelfPrize < nItemPrice then
		if nType == 0 or nType == 1 then
			x900022_NotifyTip( sceneId, selfId, format(StringTable_GetData(341),nItemPrice));
		elseif nType == 2 then
			x900022_NotifyTip( sceneId, selfId, format("Ði¬m Phúc Lµc s¯ lßþng thiªu %d không th¬ mua!",nItemPrice))
		end
		return
	end
	BeginAddItem(sceneId)
	AddItem( sceneId,nItemID, nItemNum * nNum )
	local ret = EndAddItem(sceneId,selfId)
	if ret > 0 then
		AddItemListToHuman(sceneId,selfId)
		if nType == 0 or nType == 1 then
			LuaFnCostYuanBao(sceneId,selfId,nItemPrice)
		elseif nType == 2 then
			XiaoYaoZhi(sceneId,selfId,1,nItemPrice)
		end
		x900022_NotifyTip( sceneId, selfId, "Các hÕ mua "..tostring(nItemNum * nNum).." cái "..GetItemName(sceneId,nItemID))
		--×î½ü¹ºÂòÐÂ½á¹¹
		local RecentData = x900022_GetRecentData(sceneId,selfId,nType)
		local nFinalData = {}
		--==============
		local nSameCount = 0
		for i = 1,5 do
			if RecentData[i] == nItemID then
				nSameCount = nSameCount + 1
			end
		end
		if nSameCount > 0 then
			return
		end
		--==============
		nFinalData[1] = nItemID
		for i = 2,5 do
			nFinalData[i] = RecentData[i - 1]
		end
		--x900022_SetRecentData(sceneId,selfId,nFinalData,nType)
		x900022_RefreshRecentData(sceneId,selfId,nType) --Ë¢ÐÂ
	else
		x900022_NotifyTip( sceneId, selfId, "#{FZYH_170213_30}")
	end
end
--**********************************
--×î½ü¹ºÂò»Ø¹º
--**********************************
function x900022_BuyRecentItem(sceneId,selfId,nType,nIndex)
	if 1 == 1 then
		x900022_NotifyTip( sceneId, selfId, "Mua lÕi h® th¯ng chßa ðßþc m·")
		return
	end
	if nType == 4 then --ÖÁ×ðÉÌµêË÷ÒýÐÞÕý
		nType = 1
	end
	if x900022_CheckCanBuy(sceneId,selfId) ~= 1 then
		return
	end
	if nIndex < 1 or nIndex > 5 then
		return
	end
	local nItemID = x900022_GetRecentData(sceneId,selfId,nType)
	if nItemID[nIndex] == nil or nItemID[nIndex] == 0 then
		return
	end
	--0Ôª±¦
	--1VIP
	--2¸£Â»µãÉÌµê
	local nShopSign = 0;
	if nType == 0 then
		nShopSign = x900022_g_CommonShop;
	elseif nType == 1 then
		nShopSign = x900022_g_VIPShop;
	elseif nType == 2 then
		nShopSign = x900022_g_XYZShop;
	end
	local nPrice = LuaFnGetNewShopRecentItemData(sceneId,nItemID[nIndex],nShopSign);
	local nSelfPrize = 0
	--ÐÂÉÌµê£¬»õ±ÒÔö¼Ó 2019-8-31 13:58:34 åÐÒ£×Ó
	if nType == 0 or nType == 1 then
		nSelfPrize = YuanBao(sceneId,selfId,selfId,3,0)
	elseif nType == 2 then
		nSelfPrize = XiaoYaoZhi(sceneId,selfId,2,0)
	end
	if nSelfPrize < nPrice then
		if nType == 0 or nType == 1 then
			x900022_NotifyTip( sceneId, selfId, format(StringTable_GetData(341),nPrice))
		elseif nType == 2 then
			x900022_NotifyTip( sceneId, selfId, "Ði¬m Phúc Lµc cüa bÕn s¯ lßþng thiªu "..nPrice.." Không th¬ mua!")
		end
		return
	end
	if nType == 0 or nType == 1 then
		LuaFnCostYuanBao(sceneId,selfId,nPrice)
	elseif nType == 2 then
--		local XYZ = GetMissionData(sceneId,selfId,XYJ_XYZ)
--		SetMissionData(sceneId,selfId,XYJ_XYZ,XYZ - nPrice)
		XiaoYaoZhi(sceneId,selfId,1,nPrice)
	end
	TryRecieveItem(sceneId,selfId,nItemID[nIndex],1)
	x900022_NotifyTip( sceneId, selfId, "Các hÕ mua 1 cái "..GetItemName(sceneId,nItemID[nIndex]))
end

--**********************************
--×î½ü¹ºÂòË¢ÐÂÇëÇó
--**********************************
function x900022_AskRecentItem(sceneId,selfId,nType)
	--0Ôª±¦
	--1VIP
	--2¸£Â»µãÉÌµê
	if nType < 0 or nType > 2 then
		return
	end
	local nRecentItemID = x900022_GetRecentData(sceneId,selfId,nType)
	for i = 1,5 do
		--nRecentItemID
		LuaFnUpdateMissionDataToClient(sceneId,selfId,x900022_g_Recent_Item_MD[i],nRecentItemID[i])
	end
	DispatchUICommand(sceneId,selfId,201905111)
end
--**********************************
--ÆÕÍ¨×ó¼üµã»÷¹ºÂò
--**********************************
function x900022_LClick_Buy(sceneId,selfId,shopA,shopB,nPage,nIndex)
	if x900022_CheckCanBuy(sceneId,selfId,shopA,shopB,nPage,nIndex) ~= 1 then
		return
	end
	--¸£Â»µãÏÞÖÆ 2019-11-13 19:29:49 
	if shopA and floor(shopA/100) == 2 then
		x900022_NotifyTip( sceneId, selfId,"Dæ li®u d¸ thß¶ng, không th¬ mua!" )
		return 	
	end
	local nRealIndex = (nPage - 1)*18 + nIndex
	local nItemID,nItemNum,nItemPrice = LuaFnGetNewShopItemData(sceneId,x900022_g_CommonShop,shopA,shopB,nRealIndex);
	if nItemID == 0 then
		x900022_NotifyTip( sceneId, selfId,"#{FFSDGZ_120615_39}" );
		return
	end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < nItemPrice then
		x900022_NotifyTip( sceneId, selfId, format(StringTable_GetData(341),nItemPrice));
		return
	end

	BeginAddItem(sceneId)
	AddItem(sceneId,nItemID,nItemNum)
	if EndAddItem(sceneId,selfId) <= 0 then
		x900022_NotifyTip( sceneId, selfId,StringTable_GetData(342) )
		return 	
	end
	LuaFnCostYuanBao(sceneId,selfId,nItemPrice);
	--ÎïÆ··¢·Å
	AddItemListToHuman(sceneId,selfId);
	x900022_NotifyTip( sceneId, selfId, format("Các hÕ mua %d cái %s",nItemNum,GetItemName(sceneId,nItemID)));
	
	--»Ø¹ºÎïÆ·ÁÐ±í¸üÐÂ
	local RecentData = x900022_GetRecentData(sceneId,selfId,0)
	local nFinalData = {}
	--==============
	local nSameCount = 0
	for i = 1,5 do
		if RecentData[i] == nItemID then
			nSameCount = nSameCount + 1
		end
	end
	if nSameCount > 0 then
		return
	end
	--==============
	nFinalData[1] = nItemID
	for i = 2,5 do
		nFinalData[i] = RecentData[i - 1]
	end
	--x900022_SetRecentData(sceneId,selfId,nFinalData,0)
	x900022_RefreshRecentData(sceneId,selfId,0) --Ë¢ÐÂ
end
--**********************************
--×î½ü¹ºÂòË¢ÐÂ
--**********************************
function x900022_RefreshRecentData(sceneId,selfId,nType)
	x900022_AskRecentItem(sceneId,selfId,nType)
end
--NewYuanBaoShop
function x900022_SetRecentData(sceneId,selfId,Data,nType)
	local Guid = LuaFnObjId2Guid(sceneId,selfId)
	local FinData = ""
	for i = 1,5 do
		FinData = FinData..Data[i].."\n"
	end
	local nHand = openfile("./XYD_DataBase/NewYuanBaoShop/Re"..tostring(Guid).."_"..nType..".txt", "w")
	if nHand and nil ~= nHand then
		if FinData == nil or FinData == "" then
			return
		end
		write(nHand, FinData)
		closefile(nHand)
	end
end
--**********************************
--¶ÁÈ¡×î½ü¹ºÂòÊý¾Ý¿â
--**********************************
function x900022_GetRecentData(sceneId,selfId,nType)
	--local nGuid = LuaFnGetGUID(sceneId, selfId)
	--local nHand = openfile("./XYD_DataBase/NewYuanBaoShop/Re"..tostring(nGuid).."_"..nType..".txt", "r")
	local Data = {}
	--if nHand and nil ~= nHand then
	--	for i=1, 5  do
	--		local nLineData = read(nHand, "*l")
	---		if nLineData == nil then
	--			break
	--		end
	--		Data[i] = tonumber(nLineData)
	--	end
	--	closefile(nHand)
	--else
		for i=1,5 do
			Data[i] = 0;
		end
	--end
	return Data
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900022_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end