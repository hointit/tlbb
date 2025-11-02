--Ìì»ú½õÄÒ [Ô­×÷Õß£ºåÐÒ£×Ó QQ857904341]
--¹¦ÄÜÐÞ¸´ [Ò×Çà QQ ]
--[modify 2019-3-4	ÓÅ»¯£¬ÕûÈ¡Õû³ö]
--[modify 2019-6-12 00:21:49 XYZ ÓÅ»¯½Å±¾£¬Ìá¸ß´«²ÎÐ§ÂÊ]
--[modify 2019-10-4 16:52:43 åÐÒ£×Ó ÓÅ»¯ÎÄ¼þ´¦Àí]
--[modify 2021-2-16 16:37:12 Ò×ÇàÐÞ¸´µ¥Cái¸ñ×ÓÎïÆ·ÊýÁ¿¹ý¶àÎÞ·¨È¡³ö BUG 158]

--½Å±¾ºÅ
x900017_g_scriptId = 900017
x900017_g_SpecialItem = {30501036,30505215,30008006,30008114,30900045,30607000,30607001,30607002,30008048,31000000,31000001,31000002,31000003,31000004,31000005,31000006,31000100,31000101,30008038,30008012,30505216,30008007,38000572,38000571,
38001078,38001079,38001080,38001081,38001082,38001083,38001084,38001085,40004570,30000000,34000050}
--**********************************
--Ìì»ú½õÄÒÅúÁ¿È¡³ö
--**********************************
function x900017_TakeOutMToParcket(sceneId,selfId,nPos,nNum)
	x900017_NotifyTip(sceneId,selfId,"x900017_TakeOutMToParcket "..nPos.." "..nNum)
end
--**********************************
--Ìì»ú½õÄÒÈ¡³ö
--**********************************
function x900017_PacketTemporaryTakeout(sceneId,selfId,nPos)
	if nPos < 0 or nPos > 60 then --ÅÐ¶Ï¸ñ×ÓÊýÊÇ·ñÔÚºÏÀí·¶Î§ÄÚ
	    return
	end
	local ItemData = x900017_GetTJJNData(sceneId,selfId)	--¶ÁÈ¡Ìì»ú½õÄÒTXTÊý¾Ý
	if ItemData[nPos][1] == 0 then
	    return
	end
	local ItemID = ItemData[nPos][1]

	-- if ItemData[nPos][2] ~= nil and tonumber(ItemData[nPos][2]) ~= 0 then
		-- --ÕâÀï¸ü¸Ä·½°¸£¬Ò»´ÎÐÔÈ¡³öËùÓÐ¿Õ¸ñÄÚÈÝ
		-- BeginAddItem(sceneId)
		-- AddItem( sceneId,ItemID, tonumber(ItemData[nPos][2]) )
		-- if EndAddItem(sceneId,selfId) <= 0 then
			-- x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_10}")
			-- return
		-- end
		-- AddItemListToHuman(sceneId,selfId)
	-- else
		-- x900017_NotifyTip(sceneId,selfId,"Ìì»ú½õÄÒÊý¾ÝÒì³££¬Çë¾¡¿ìÁªÏµ¿Í·þ½â¾öÎÊÌâ£¡ E-TEMPPARCKET-02")
		-- return
	-- end
	
		--ÕâÀï¸ü¸Ä·½°¸£¬Ã¿´Î×î¸ßÈ¡³ö250CáiÊýÁ¿ 	ÐÂÔö´úÂë--[BUG 158]
		local nQuChu = 0
		local PanDuan = 1
		local PanDuan2 = 0
		if ItemData[nPos][2] ~= nil and tonumber(ItemData[nPos][2]) ~= 0 then
			local nShuLiang = ItemData[nPos][2]
		
			if ItemData[nPos][2] > 250 then
				nShuLiang = 250
				PanDuan2 = 1
			end
			for i = 1,tonumber(nShuLiang) do
				local nBagpos = TryRecieveItem(sceneId,selfId,ItemID,1)
				if nBagpos >= 0 then
					--LuaFnItemBind(sceneId,selfId,nBagpos) --ÎïÆ·±»Ç¿ÖÆÉèÖÃ°ó¶¨
					nQuChu = nQuChu + 1
				else
					PanDuan = 0
					break
				end
			end
	else
		x900017_NotifyTip(sceneId,selfId,"Thiên C½ C¦m Nang dæ li®u d¸ thß¶ng, vui lòng mau chóng liên h® khách phøc giäi quyªt v¤n ð«! E-TEMPPARCKET-02")
		return
	end
	
	if nQuChu == 0 then
		x900017_NotifyTip(sceneId,selfId,"#HTúi ð° không gian thiªu.")
		return
	end
	--
	if PanDuan2 == 1 then
		ItemData[nPos][1] = ItemID
	elseif PanDuan==1 then
		ItemData[nPos][1] = 0
	else
		ItemData[nPos][1] = ItemID
	end
	ItemData[nPos][2] = tonumber(ItemData[nPos][2])- nQuChu --ÎïÆ·ÊýÁ¿Çå¿Õ
	x900017_SaveTJJNData(sceneId,selfId,ItemData) --Ð´ÈëÌì»ú½õÄÒÊý¾Ý
	--Ìí¼ÓÌáÊ¾[ADD 2019-6-28 18:55:20 XYZ]
	if PanDuan2 == 1 then
		if PanDuan == 1 then
			x900017_NotifyTip(sceneId,selfId,"#HV§t ph¦m l¤y ra thành công. Ðan l¥n nhi«u nh¤t l¤y ra 250 cái")
		else
			x900017_NotifyTip(sceneId,selfId,"#HTúi ð° không gian thiªu, chï l¤y ra"..nQuChu.."Cái.")
		end
	elseif PanDuan == 1 then
		x900017_NotifyTip(sceneId,selfId,"#HV§t ph¦m l¤y ra thành công.")
	else
		x900017_NotifyTip(sceneId,selfId,"#HTúi ð° không gian thiªu, chï l¤y ra"..nQuChu.."Cái.")
	end
	if ItemData[nPos][2] > 1 then
		x900017_CGRefreshPosNum(sceneId,selfId,nPos) --¸üÐÂÄ³Ò»¸ñÄÚÈÝ
	else
		x900017_OpenPacketTemp(sceneId,selfId)
	end
end
--**********************************
--Ìì»ú½õÄÒ·ÅÈë
--**********************************
function x900017_PutInItem(sceneId,selfId,nPos)
	local nItemId = GetItemTableIndexByIndex(sceneId, selfId, nPos)
	
	if nItemId < 20000000 then
		x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_04}")--ÎÄ±¾£º#HÌì»ú½õÄÒÄÚ½ûÖ¹·ÅÈë¸ÃµÀ¾ß.
		return
	elseif nItemId >= 50000000 and nItemId < 59000000 then
	    x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_04}")
		return
	elseif nItemId >= 39975111 and nItemId <= 39995365 then --ÕäÊÞ×°±¸ÌØÐ´
		x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_04}")
		return
	elseif nItemId >= 30110001 and nItemId <= 30111600 then --µñÎÆÌí¼Ó 2019-11-26 13:07:22
		x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_04}")
		return
	end
	
	--ÌØÊâµÀ¾ß¼ÓÈë
	local special = 0
	for j = 1,getn(x900017_g_SpecialItem) do
	    if x900017_g_SpecialItem[j] == nItemId then
			special = special + 1;
			break
		end
	end
	--ÐÂÀàÐÍ¼ì²é 2019-10-9 19:39:36 åÐÒ£×Ó
	--	if GetBagItemParam(sceneId,selfId,nPos,3,1) then
	--	
	--	end
	if special > 0 then
	    x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_04}")
		return
	end
	--ÌØÊâµÀ¾ß¼ÓÈë
    --x900017_NotifyTip(sceneId,selfId,nItemId)
	local ItemData = x900017_GetTJJNData(sceneId,selfId)
	local nTJJNIndex = 0 --¿ÕÓàµÄÎ»ÖÃ
	local IsHaveItem = 0
	for i=1,60 do
		if ItemData[i][1] == nItemId then --µ±Ç°´æÔÚ¸ÃµÀ¾ß
		    IsHaveItem = 1
			nTJJNIndex = i
			if tonumber(ItemData[i][2]) >= 9999 then --ÎªÁËÃÀ¹Û£¬5Î»Êý²»ºÃ¿´ÁË
			    x900017_NotifyTip(sceneId,selfId,"v§t ph¦m tÕi Thiên C½ C¦m Nang gØi s¯lßþng ðã t¾i gi¾i hÕn")
		        return
			end
		end
		if IsHaveItem < 1 then
		    if ItemData[i][1] == 0 then
				if nTJJNIndex == 0 then
					nTJJNIndex = i
				end
			end
		end
	end
	if nTJJNIndex == 0 then
		x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_05}")
		return
	end
	--VIPÌØÈ¨Çø
	if nTJJNIndex > 25 then
	    local VIPLEVEL = LuaFnGetAccoutVipLevel(sceneId,selfId)
		--add 2019-6-15 16:11:57 ÔÂ¿¨ÌØÈ¨Ìí¼Ó
		local nWeekCardLevel = mod(GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD),10)
		if VIPLEVEL < 3 and nWeekCardLevel == 0 then
			x900017_NotifyTip( sceneId, selfId, "c¤p VIP cüa bÕn thiªu c¤p 3, không th¬ sØ døng nhi«u h½n Thiên C½ C¦m Nang ðªn gØi v§t ph¦m!" )
			return
		end
		if VIPLEVEL < 4 and nTJJNIndex > 50 then
		    x900017_NotifyTip( sceneId, selfId, "c¤p VIP cüa bÕn thiªu c¤p 4, không th¬ sØ døng nhi«u h½n Thiên C½ C¦m Nang ðªn gØi v§t ph¦m!" )
			return
		end
	end
	--VIPÌØÈ¨Çø
	local PosNum = LuaFnGetItemCountInBagPos(sceneId,selfId,nPos) --È¡µÃÎïÆ·ÊýÁ¿
	if IsHaveItem == 1 then --ÎïÆ·´æÔÚ
	    ItemData[nTJJNIndex][2] = ItemData[nTJJNIndex][2] + PosNum
	else
		ItemData[nTJJNIndex][1] = nItemId
		ItemData[nTJJNIndex][2] = ItemData[nTJJNIndex][2] + PosNum --´Ë´¦Ò²Ó¦¸Ã+PosNum£¬ÒòÎªÄ¬ÈÏÊý¾ÝÊÇ0
	end
	local delitem1 = LuaFnEraseItem(sceneId,selfId,nPos)
	if delitem1 < 1 then
		x900017_NotifyTip( sceneId, selfId, "V§t ph¦m di nh§p Thiên C½ C¦m Nang trong quá trình xu¤t hi®n l²i! Vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi ðªn giäi quyªt này v¤n ð«!" )
		return
	end
	x900017_SaveTJJNData(sceneId,selfId,ItemData)
	x900017_CGRefreshPosNum(sceneId,selfId,nTJJNIndex) --¸üÐÂÄ³Ò»¸ñÄÚÈÝ
	x900017_NotifyTip(sceneId,selfId,"Ð¬ vào thành công")
	--	if nTJJNIndex > 50 then
	--	    x900017_OpenPacketTemp_II(sceneId,selfId)
	--	else
	--		x900017_OpenPacketTemp(sceneId,selfId)
	--	end
	--	x900017_NotifyTip(sceneId,selfId,"²âÊÔ³É¹¦")
end
--**********************************
--Ìì»ú½õÄÒÉ¾³ý[È«²¿]
--**********************************
function x900017_DelALL_OK(sceneId,selfId)
	local ItemData = x900017_GetTJJNData(sceneId,selfId)
	for i = 1,60 do
		ItemData[i][1] = 0
		ItemData[i][2] = 0
	end
	x900017_SaveTJJNData(sceneId,selfId,ItemData)
	x900017_OpenPacketTemp(sceneId,selfId)
	x900017_NotifyTip(sceneId,selfId,"Thiên C½ C¦m Nang cüa bÕn ðã toàn bµ xóa!")
end
function x900017_DelAllItem(sceneId,selfId)
	BeginUICommand(sceneId)
	    UICommand_AddString(sceneId,"#{SSCK_180821_15}")
		UICommand_AddString(sceneId,"#{SSCK_180821_17}")
		UICommand_AddInt(sceneId,117)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
end
--**********************************
--Ìì»ú½õÄÒÈ¡³ö[È«²¿]
--**********************************
function x900017_TakeOutAllItem(sceneId,selfId)
	BeginUICommand(sceneId)
	    UICommand_AddString(sceneId,"L¤y ra xác nh§n")
		UICommand_AddString(sceneId,"#cffcc00Thao tác l¤y ra Thiên C½ C¦m Nang #Gtoàn bµ v§t ph¦m #cffcc00, vui lòng xác nh§n không gian túi ð° cüa bÕn có hay không ð¥y ðü! BÕn xác nh§n làm nhß v§y sao?#r#cff0000 chú ý: Nªu túi ð° không gian thiªu, bÕn s¨ m¤t ði nh¤t bµ phân v§t ph¦m, tÕm th¶i không th¬ l¤y lÕi!")
		UICommand_AddInt(sceneId,118)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
end
function x900017_OutPutALLTJJN_OK(sceneId,selfId)
	local allnum = 0
	local ItemData = x900017_GetTJJNData(sceneId,selfId)
	for i = 1,60 do
	    if ItemData[i][1] ~= 0 then
			allnum = allnum + 1
		end
	end
	BeginAddItem(sceneId)
	for i = 1,allnum do
		AddItem( sceneId,tonumber(ItemData[i][1]), tonumber(ItemData[i][2]) )
		ItemData[i][1] = 0
		ItemData[i][2] = 0
	end
	if EndAddItem(sceneId,selfId) <= 0 then
		x900017_NotifyTip(sceneId,selfId,"#{SSCK_180821_10}")
		return
	end
	AddItemListToHuman(sceneId,selfId)
	--	if LuaFnGetPropertyBagSpace( sceneId, selfId ) < allnum or LuaFnGetMaterialBagSpace( sceneId, selfId ) < allnum then 
	--		x900017_NotifyTip(sceneId,selfId,"ÄúµÄ±³°ü²»×ã"..allnum.."¸ñ£¬ÇëÔ¤Áô×ã¹»µÄ¿Õ¼äÀ´·ÅÈëÎïÆ·£¡")
	--		return
	--	end
	x900017_SaveTJJNData(sceneId,selfId,ItemData)
	--	for i = 1,getn(itemidgroup) do
	--		TryRecieveItem( sceneId, selfId, itemidgroup[i], 1 )
	--	end
	--TryRecieveItem( sceneId, selfId, ItemID, 1 )	
	x900017_OpenPacketTemp(sceneId,selfId)
end
function x900017_ArrangePacket(sceneId,selfId)
	--1 1 1 1 1 0 0 0 1 1 1 0 0 1 1 1 0 0 0 before 
	--1 1 1 1 1 1 1 1 1 1 1 1 1 0 0 0 0 0 0 after
    
    local ItemData = x900017_GetTJJNData(sceneId,selfId)	
	local NewItemData = {}
	local j = 1
	for i = 1,60 do
	    if ItemData[i][1] ~= 0 and ItemData[i][2] ~= 0 then
		    NewItemData[j] = {ItemData[i][1],ItemData[i][2]} --¶àÎ¬Êý×é²»ÍÆ¼öÊ¹ÓÃinsertÖ¸Áî
			j = j + 1
		end
	end
	--²¹³änullµÄÊý¾Ý
	if j ~= 60 then
	    for i = j,60 do
			NewItemData[i] = {0,0}
		end
	end
	--ÔÙ½øÐÐÒ»´ÎÕûÀíºóÐ£Ñé
	if ItemData == NewItemData then --·ÀÖ¹¶à´Î½øÐÐ´æ´¢
	    x900017_NotifyTip(sceneId,selfId,"Thiên C½ C¦m Nang cüa bÕn không c¥n sØa sang lÕi!")
		return
	end
	
	--x900017_NotifyTip(sceneId,selfId,"Data"..NewItemData[8][1].."  "..NewItemData[8][2])
	
	x900017_SaveTJJNData(sceneId,selfId,NewItemData)
	
    x900017_NotifyTip(sceneId,selfId,"Thiên C½ C¦m Nang cüa bÕn sØa sang lÕi hoàn t¤t!")
	
	x900017_OpenPacketTemp(sceneId,selfId)
end
--**********************************
--Ë¢ÐÂÄ³Ò»¸ñµÄÊý¾Ý
--2019-6-12 00:26:43
--**********************************
function x900017_CGRefreshPosNum(sceneId,selfId,nPos)
	if nPos < 1 or nPos > 60 then
		return
	end
	local ItemData = x900017_GetTJJNData(sceneId,selfId)
	BeginUICommand(sceneId)
	    UICommand_AddInt(sceneId,ItemData[nPos][1])
		UICommand_AddInt(sceneId,ItemData[nPos][2])
		UICommand_AddInt(sceneId,nPos)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000006)
	--x900017_CGRefreshAllNumData()
end
--**********************************
--Ë¢ÐÂÈ«²¿ÊýÁ¿Êý¾Ý
--2019-6-12 00:26:43
--**********************************
function x900017_CGRefreshAllNumData(sceneId,selfId)
	x900017_OpenPacketTemp(sceneId,selfId)
end
--**********************************
--´ò¿ªÌì»ú½õÄÒ
--**********************************
function x900017_OpenPacketTemp(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 55 then
	    x900017_NotifyTip(sceneId,selfId,"Chï có tÕi c¤p 55 sau ðó m¾i có th¬ sØ døng Thiên C½ C¦m Nang!")
		return
	end
	local ItemData = x900017_GetTJJNData(sceneId,selfId)
	local Data1,Data2,Data3,Data4,Data5,Data6 = "","","","","",""
	for i = 1,50 do
	    if i <= 10 then
		    Data1 = Data1..tostring(ItemData[i][1])..","
		end
		if i > 10 and i <= 20 then
		    Data2 = Data2..tostring(ItemData[i][1])..","
		end
		if i > 20 and i <= 30 then
		    Data3 = Data3..tostring(ItemData[i][1])..","
		end
		if i > 30 and i <= 40 then
		    Data4 = Data4..tostring(ItemData[i][1])..","
		end
		if i > 40 and i < 50 then
		    Data5 = Data5..tostring(ItemData[i][1])..","
		end
		if i == 50 then
		    Data5 = Data5..tostring(ItemData[i][1])
		end
	end
	BeginUICommand(sceneId)
	    UICommand_AddString(sceneId,Data1)
		UICommand_AddString(sceneId,Data2)
		UICommand_AddString(sceneId,Data3)
		UICommand_AddString(sceneId,Data4)
		UICommand_AddString(sceneId,Data5)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201901051)
	--x900017_NotifyTip(sceneId,selfId,Data5)
end
function x900017_OpenPacketTemp2(sceneId,selfId)
	--µÚ¶þ×éÊý¾Ý
	--201901052
	local ItemData = x900017_GetTJJNData(sceneId,selfId)
	local Data1,DataNum,Data3,Data4,Data5,Data6 = "","","","","",""
	for i = 51,60 do
	    if i < 60 then
		    Data1 = Data1..tostring(ItemData[i][1])..","
		end
		if i == 60 then
		    Data1 = Data1..tostring(ItemData[i][1])
		end
	end
	--20190219 ADD
	for i = 1,60 do
	    if i < 60 then
		    DataNum = DataNum..tostring(ItemData[i][2])..","
		end
		if i == 60 then
		    DataNum = DataNum..tostring(ItemData[i][2])
		end
	end
	--20190219 ADD
	BeginUICommand(sceneId)
	    UICommand_AddString(sceneId,Data1)
		UICommand_AddString(sceneId,DataNum)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201901052)
end
--**********************************
--Ð´ÈëÌì»ú½õÄÒÊý¾Ý
--**********************************
function x900017_SaveTJJNData(sceneId,selfId,ItemData)
	local Guid = LuaFnGetGUID(sceneId,selfId) ---µÃµ½ID
	local FinData = ""
	for i = 1,60 do
		if ItemData[i] == nil or (ItemData[i][1] == nil and ItemData[i][2] == nil) then --´Ë´¦ÎªÈÝ´í»úÖÆ£¬·ÀÖ¹¿ÉÄÜµÄbugµ¼ÖÂµÄÎÊÌâ
		    FinData = FinData.."0\t0\n"
		else
			FinData = FinData..tostring(ItemData[i][1]).."\t"..tostring(ItemData[i][2]).."\n"
		end
	end
	local Coldfile = openfile("./XYD_DataBase/TJJN_DATA/TJJN"..tostring(Guid)..".txt", "w")
	if Coldfile and nil ~= Coldfile then
		if FinData ~= nil and FinData ~= "" then
			write(Coldfile, FinData)
		end
		closefile(Coldfile)
	else
		return
	end
	return
end
--**********************************
--¶ÁÈ¡Ìì»ú½õÄÒÊý¾Ý
--**********************************
function x900017_GetTJJNData(sceneId,selfId)
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local nHandle = openfile("./XYD_DataBase/TJJN_DATA/TJJN"..tostring(nGuid)..".txt", "r")
	local ItemData = {}
	if nHandle and nil ~= nHandle then
		local nLineData = ""
		for i=1, 60 do
			nLineData = read(nHandle, "*l")  --R
			if nLineData == nil then
				return
			end
			local pos1,pos2,ItemCode,ItemNum = strfind(nLineData,"(.*)\t(.*)")
			if pos1~= nil and pos2~=nil then
			    ItemData[i] = {tonumber(ItemCode),tonumber(ItemNum)}
			else
				ItemData[i] = {0,0}
			end
		end
		closefile(nHandle)
	else
		for i = 1,60 do
			ItemData[i] = {0,0}
		end
	end
	--ÖØÖÃÊý¾Ý
	return ItemData
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900017_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

