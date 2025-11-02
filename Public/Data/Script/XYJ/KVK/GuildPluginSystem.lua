--//////////////////////////////////////////
--°ï»áÏµÍ³²¹³ä
--åÐÒ£×Ó
--QQ857904341
--//////////////////////////////////////////
--2019043001 °ï»áºì°ü½çÃæ
--2019043002 REFRESH_GUILDGIFT_TAKETIMES
--2019043003 ´ò¿ªºì°ü²éÑ¯½çÃæ
--2019043004 OPEN_GUILD_GIFT_SINGLE   ÇÀÍêºócüa½á¹û
--2019043005 TOGGLE_GUILD_GIFT_BUTTON ÌáÊ¾ÓÐºì°üÇÀ
--2019043006 TOGGLE_GUILD_GIFT_BUTTON ÌáÊ¾ÓÐºì°üÇÀ[¿Í»§¶Ë×¨ÓÃ]
--2019043007 REFRESH_GUILD_GIFT_SINGLE
--2019043008 ¸üÐÂºì°ü¼ÇÂ¼£¬×ó
--2019043009 ¸üÐÂºì°ü¼ÇÂ¼£¬ÓÒ
x900020_g_ScriptId = 900020;
x900020_g_RedBagItem = {
	--Èý²ã½á¹¹
	--type ÎïÆ·ÀàÐÍ 0Ôª±¦ 1åÐÒ£Öµ 2½ð±Ò 3¾­Ñé 4ÎïÆ·
	--id   ¶ÔÓ¦cüaÊý¾Ý
	--levelÎïÆ·Ï¡ÓÐ¶È¡¢µÈ¼¶   1ÆÕÍ¨ 60%¸ÅÂÊ 2¸ß¼¶ 20%¸ÅÂÊ 3Õä¹ó 15%¸ÅÂÊ 4Ï¡ÓÐ 5%¸ÅÂÊ
	{0,1000,1},{4,30309859,1},
	{0,3000,2},{4,30309860,2},
	{0,6000,3},{4,30309861,3},
	{0,10000,4},{4,30309862,4},
}
--**************************************
--µ÷ÊÔ½Ó¿Ú
--**************************************
function x900020_Debug(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM_2,2)
--	LuaFnSendScrollInfo(sceneId,"²âÊÔ¹ö¶¯ÏûÏ¢          \n")
	--"          "
--	BeginUICommand(sceneId)
--		UICommand_AddInt(sceneId,0) --ºì°üÀàÐÍ 0V§n may 1ºé¸£
--		UICommand_AddInt(sceneId,2)--0£ºÇÀµ½ÁË 1£ºÇÀcüa´ÎÊýÌ«¶àÁË 2£ºÊÖÆø±³Ã»ÇÀ×Å 3:ºì°üÒÑÇÀ¿Õ
--	EndUICommand(sceneId)
--	DispatchUICommand(sceneId,selfId,2019043004)
	
--	BeginUICommand(sceneId)
--		UICommand_AddInt(sceneId,0)--0 hide 1 show
--		UICommand_AddInt(sceneId,1)--0 V§n may 1 ºé¸£
--	EndUICommand(sceneId)
--	DispatchUICommand(sceneId,selfId,2019043005)
end
--**************************************
--ÖØÖÃ²¿·ÖÊý¾Ý
--**************************************
function x900020_ResetData(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_1,0)
	SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_2,0)
end
--**************************************
--´ò¿ªºì°ü½á¹ûÏÔÊ¾
--**************************************
function x900020_GetRedBagResult(sceneId,selfId,nType,nResult,nRealIndex,nOwnerName)
	--nRealIndex µ±Ç°ºì°ü±àºÅ 0-9
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Log_"..nRealIndex..".txt", "r")
	local Table_Name,Table_Type,Table_Data = {},{},{}
	if Data_Handle and Data_Handle ~= nil then
		for i = 1,10 do
			local LineData = read(Data_Handle, "*l")
			if LineData ~= nil and LineData ~= "" then
				local pos1,pos2,ItemType,ItemData,CharName = strfind(LineData,"(.*)\t(.*)\t(.*)")
				if pos1 ~= nil and pos2 ~= nil then --²åÈëÊý×é£¬·ÀÖ¹¿ÉÄÜcüaÊý¾ÝÒì³£
					tinsert(Table_Type,tonumber(ItemType))
					tinsert(Table_Data,tonumber(ItemData))
					tinsert(Table_Name,CharName)
				end
			end
		end
		closefile(Data_Handle)
	end
	local ClientName,ClientType,ClientData = "","",""
	for i = 1,getn(Table_Name) do
		if i ~= getn(Table_Name) then
			ClientName = ClientName..Table_Name[i]..","
		else
			ClientName = ClientName..Table_Name[i]
		end
	end
	for i = 1,getn(Table_Type) do
		if i ~= getn(Table_Type) then
			ClientType = ClientType..Table_Type[i]..","
		else
			ClientType = ClientType..Table_Type[i]
		end
	end
	for i = 1,getn(Table_Data) do
		if i ~= getn(Table_Data) then
			ClientData = ClientData..Table_Data[i]..","
		else
			ClientData = ClientData..Table_Data[i]
		end
	end
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nType) 	--ºì°üÀàÐÍ 0V§n may 1ºé¸£
		UICommand_AddInt(sceneId,nResult) 	--0£ºÇÀµ½ÁË 1£ºÇÀcüa´ÎÊýÌ«¶àÁË 2£ºÊÖÆø±³Ã»ÇÀ×Å 3:ºì°üÒÑÇÀ¿Õ
		UICommand_AddInt(sceneId,nRealIndex)--ºì°ü±àºÅ£¬·½±ã½»»¥
		UICommand_AddString(sceneId,ClientName)
		UICommand_AddString(sceneId,ClientType)
		UICommand_AddString(sceneId,ClientData)
		UICommand_AddString(sceneId,nOwnerName)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019043004)
end
--**************************************
--¸øÖ¸¶¨objID¶ÔÏó·¢ËÍºì°üÌáÊ¾
--**************************************
function x900020_AskRedBagMsg(sceneId,selfId)
	--¿´¿´ÊÇ²»ÊÇ±¾°ïÓÐºì°üÁË
	local GulidID = GetHumanGuildID(sceneId, selfId);
	if GulidID == -1 then
		return
	end
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_0.txt", "r")
	if Data_Handle and Data_Handle ~= nil then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			closefile(Data_Handle)
			--ÓÐºì°ücüa
			BeginUICommand(sceneId)
				UICommand_AddInt(sceneId,1)--0 hide 1 show
				UICommand_AddInt(sceneId,0)--0 V§n may 1 ºé¸£
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId,2019043005)
		end
	end
	local Data_Handle_1 = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_1.txt", "r")
	if Data_Handle_1 and Data_Handle_1 ~= nil then
		local LineData = read(Data_Handle_1, "*l")
		if LineData ~= nil and LineData ~= "" then
			closefile(Data_Handle_1)
			--ÓÐºì°ücüa
			BeginUICommand(sceneId)
				UICommand_AddInt(sceneId,1)--0 hide 1 show
				UICommand_AddInt(sceneId,1)--0 V§n may 1 ºé¸£
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId,2019043005)
		end
	end
end
function x900020_SendRedBagMsg(sceneId,objID,nType,nBagType)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nType)--0 hide 1 show
		UICommand_AddInt(sceneId,nBagType)--0 V§n may 1 ºé¸£
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,objID,2019043005)
end
--**************************************
--»ñÈ¡ºì°ü£¬ÇÀºì°ü
--**************************************
function x900020_RewerdRedenvelopGift(sceneId,selfId,nType)
	--·¢·Å½±Àø¡¾½öÏÞÉÏ¼¶º¯Êýµ÷ÓÃ£¬ÆäÓà²»µÃËæÒâÊ¹ÓÃ¡¿
	--¼õÉÙÒ»¸öºì°üÊýÁ¿£¬£¬ÕâÀï±ØÐëÏÈ½«¹«¹²Êý¾Ý´¦ÀíÍê
	local GulidID = GetHumanGuildID(sceneId, selfId);
	--//////////////////////////////////////////////////////
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Num.txt", "r")
	local nDataIndex = 1 --ºì°ü±àºÅ
	if nil ~= Data_Handle  then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			nDataIndex = tonumber(LineData)
		end
		closefile(Data_Handle)
	end
	local needIndex = mod(nDataIndex,10) --10cüaÇé¿ö¼´Îª0 ÄÜ¹»¼æÈÝ tips:XYZ  20190501
	--//////////////////////////////////////////////////////
	Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..tostring(nType)..".txt", "r")
	local nOwnerName = ""
	if Data_Handle and Data_Handle ~= nil then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			nOwnerName = LineData --·¢ËÍÕßÐÕÃû²»ÒªÍüÁË
			local FinalData = nOwnerName.."\n"
			LineData = read(Data_Handle, "*l")
			if tonumber(LineData) <= 0 then
				x900020_Tip( sceneId,selfId,"#{BHHB_160516_44}" )--ÔËÆø²»¼Ñ£¬ºì°üÒÑ±»ÇÀ¹â£¬×£ÏÂÒ»´ÎºÃÔË£¡
				Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..tostring(nType)..".txt", "w")
				write(Data_Handle,"") --Ö±½ÓÇå¿Õºì°ü
				x900020_SendRedBagMsg(sceneId,selfId,0,nType)
				x900020_GetRedBagResult(sceneId,selfId,nType,3,needIndex,nOwnerName)
				return
			end
			local nFinalNum = tonumber(LineData) - 1
			FinalData = FinalData..tostring(nFinalNum)
			closefile(Data_Handle)--ÏÈ¹Ø±ÕÒ»´Î¾ä±ú
			Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..tostring(nType)..".txt", "w")
			write(Data_Handle, FinalData) --ÔÙ´æ´¢Ò»´ÎÊý¾Ý
			closefile(Data_Handle)
		end
	else
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_49}" )--ºì°üÒÑ¹ýÆÚ£¬ÎÞ·¨½øÐÐÊ¹ÓÃ£¡
		x900020_SendRedBagMsg(sceneId,selfId,0,nType)
		return
	end
	
	
	local nName = GetName(sceneId,selfId);
	Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Log_"..needIndex..".txt", "r")
	if Data_Handle and Data_Handle ~= nil then
		local LineData = read(Data_Handle, "*a")
		closefile(Data_Handle)
		if LineData ~= nil and LineData ~= "" then
			local pos1,pos2 = strfind(LineData,"\t"..nName.."\n") --ÕâÑù·ÀÖ¹ÀàËÆÃû×Ö·­³µ
			if pos1 ~= nil and pos2 ~= nil then
				x900020_Tip( sceneId,selfId,"#{BHHB_160516_33}" ) --ÄúÒÑ¾­ÇÀ¹ý´Ëºì°üÁË£¬²»ÄÜÖØ¸´ÇÀºì°üÅ¶£¡
				x900020_SendRedBagMsg(sceneId,selfId,0,nType)
				x900020_GetRedBagResult(sceneId,selfId,nType,1,needIndex,nOwnerName)
				return
			end
		end
	end
	--00000000000000000000000000000000
	local nAllGift = getn(x900020_g_RedBagItem)
	local nFinalData_Type,nFinalData = -1,-1
	local nGift_1,nGift_2,nGift_3,nGift_4 = {},{},{},{}
	local nItemLevel = 0
	--ÒòÎª½±Æ·ÄÚÈÝ¿ÉÒÔËæ»úÌîÐ´£¬ËùÒÔ°´×îÖÕµÈ¼¶½øÐÐÅÅÐò
	for i = 1,nAllGift do
		if x900020_g_RedBagItem[i][3] == 1 then
			tinsert(nGift_1,{x900020_g_RedBagItem[i][1],x900020_g_RedBagItem[i][2]})
		end
		if x900020_g_RedBagItem[i][3] == 2 then
			tinsert(nGift_2,{x900020_g_RedBagItem[i][1],x900020_g_RedBagItem[i][2]})
		end
		if x900020_g_RedBagItem[i][3] == 3 then
			tinsert(nGift_3,{x900020_g_RedBagItem[i][1],x900020_g_RedBagItem[i][2]})
		end
		if x900020_g_RedBagItem[i][3] == 4 then
			tinsert(nGift_4,{x900020_g_RedBagItem[i][1],x900020_g_RedBagItem[i][2]})
		end
	end
	local rand = random(1,100)
	if rand <= 60 then
		nItemLevel = 1
		local nGetn = getn(nGift_1)
		if nGetn ~= nil and nGetn >= 1 then
			local temp_index = random(1,nGetn)
			nFinalData_Type = nGift_1[temp_index][1]
			nFinalData = nGift_1[temp_index][2]
		end
	elseif rand > 60 and rand <= 80 then
		nItemLevel = 2
		local nGetn = getn(nGift_2)
		if nGetn ~= nil and nGetn >= 1 then
			local temp_index = random(1,nGetn)
			nFinalData_Type = nGift_2[temp_index][1]
			nFinalData = nGift_2[temp_index][2]
		end
	elseif rand > 80 and rand <= 95 then
		nItemLevel = 3
		local nGetn = getn(nGift_3)
		if nGetn ~= nil and nGetn >= 1 then
			local temp_index = random(1,nGetn)
			nFinalData_Type = nGift_3[temp_index][1]
			nFinalData = nGift_3[temp_index][2]
		end
	elseif rand > 95 and rand <= 100 then
		nItemLevel = 4
		local nGetn = getn(nGift_4)
		if nGetn ~= nil and nGetn >= 1 then
			local temp_index = random(1,nGetn)
			nFinalData_Type = nGift_1[nGift_4][1]
			nFinalData = nGift_1[nGift_4][2]
		end
	end
	--*****************************ÏÈ·¢·Å½±Àø
	if nFinalData_Type == 0 then
		YuanBao(sceneId,selfId,selfId,1,nFinalData)
	elseif nFinalData_Type == 1 then
		XiaoYaoZhi(sceneId,selfId,0,nFinalData) --Ôö¼ÓåÐÒ£Öµ
	elseif nFinalData_Type == 2 then
		AddMoney(sceneId,selfId,nFinalData)
	elseif nFinalData_Type == 3 then
		AddExp(sceneId,selfId,nFinalData)
	elseif nFinalData_Type == 4 then
		TryRecieveItem(sceneId,selfId,nFinalData,1)
	end
	--ÐÒÔË¶ù¹«¸æ
	if nItemLevel == 4 then
		local GG_Msg = "#IDøng #Yv§n may vào ð¥u #Iðªn hình dung#{_INFOUSR"..GetName(sceneId,selfId).."}Th§t sñ là không th¬ t¯t h½n , không phäi thùy ð«u có th¬ có t¯t nhß v§y v§n khí, th§t sñ là ghen t¸ ngß¶i bên ngoài!"
		AddGlobalCountNews( sceneId,GG_Msg)
	end
	--×¢Òâ£º´Ë´¦²»ÐèÒª¹Ø±ÕÐ¡´°¿ÚÌáÊ¾½çÃæ£¬Ð¡´°¿ÚÌáÊ¾½çÃæ»áÔÚÆä±»¼ì²âµ½ÎÞºì°üÊ±×Ô¶¯¹Ø±Õ
	local nResult = 0
	if nFinalData_Type ~= -1 then
		nResult = 0
	elseif nFinalData_Type == -1 then
		nResult = 2
	end
	--Ìí¼ÓÁì½±¼ÇÂ¼´úÂë
	if nFinalData_Type ~= -1 then
		x900020_AddRedBagLog(sceneId,selfId,nType,nFinalData_Type,nFinalData)
	end
	--Ôö¼Ó½ñÈÕºì°üÊý
	if GetName(sceneId,selfId) ~= nOwnerName then --×Ô¼ºÊÇ²»Ôö¼Ó´ÎÊýcüa
		if nType == 0 then
			SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_2,GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_2)+1)
		elseif nType == 1 then
			SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_1,GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_1)+1)
		end
	end
	x900020_SendRedBagMsg(sceneId,selfId,0,nType) --¹Ø±Õºì°üÏûÏ¢
	--0£ºÇÀµ½ÁË 1£ºÇÀcüa´ÎÊýÌ«¶àÁË 2£ºÊÖÆø±³Ã»ÇÀ×Å 3:ºì°üÒÑÇÀ¿Õ
	x900020_GetRedBagResult(sceneId,selfId,nType,nResult,needIndex,nOwnerName)
end
--**************************************
--Ìí¼Óºì°ü»ñÈ¡½á¹ûºì°ü
--**************************************
function x900020_AddRedBagLog(sceneId,selfId,nType,nItemType,nItemData)
	--°ï»áºì°üÁìÈ¡¼ÇÂ¼
	--Êý¾Ý½á¹¹ £ºRedBag_0_0_Log_1 V§n may £ºRedBag_0_1_Log_1 h°ng phúc
	--REDBAG_ID
	--ITEMTYPE(int) ITEMID(int) USERNAME(char)
	
	--·þÎñ¶Ë½ö´æ·Å10¸öºì°ü¼ÇÂ¼£¬Ã¿¸öºì°ü<20¸ö½±Æ·
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local nName = GetName(sceneId,selfId);
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Num.txt", "r")
	local nDataIndex = 1
	if nil ~= Data_Handle  then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			nDataIndex = tonumber(LineData)
		end
		closefile(Data_Handle)
	end
	--\t
	local needIndex = mod(nDataIndex,10)
	local nFindalData =tostring(nItemType).."\t"..tostring(nItemData).."\t"..nName.."\n"
	Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Log_"..needIndex..".txt", "r")
	if Data_Handle and Data_Handle ~= nil then
		local LineData = read(Data_Handle, "*a")
		if LineData ~= nil and LineData ~= "" then
			nFindalData = LineData..nFindalData
		end
		closefile(Data_Handle)
		Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Log_"..needIndex..".txt", "w")
		write(Data_Handle,nFindalData)
		closefile(Data_Handle)
	else
		Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Log_"..needIndex..".txt", "w")
		write(Data_Handle,nFindalData)
		closefile(Data_Handle)
	end
end
function x900020_RedenvelopeTakeGift(sceneId,selfId,nType)
	--ÏÈ¼ì²â°ï»á×´Ì¬
	local GulidID = GetHumanGuildID(sceneId, selfId);
	if GulidID == -1 then
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_40}" )--HÄúÉÐÎÞ°ï»á¹éÊô£¬ÎÞ·¨ÁìÈ¡ºì°ü£¡
		x900020_SendRedBagMsg(sceneId,selfId,0,nType)--ÕâÀïcüaÊ§°ÜÌõ¼þÈ«²¿¹Ø±Õ
		return
	end
	--¿´¿´ºì°üÊÇ²»ÊÇÁì¹»Èý¸öÁË
	if nType == 0 then
		local n_GETNUM_2 = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_2) --½ñÈÕÁìÈ¡V§n mayºì°üÊý
		if n_GETNUM_2 >= 3 then
			x900020_Tip( sceneId,selfId,"#{BHHB_160516_45}" )--HÍÛ£¡½ñÌìÒÑ¾­ÇÀ3´Îºì°üÀ²£¬×£¸£Ã÷ÈÕºÃÔË£¡
			x900020_SendRedBagMsg(sceneId,selfId,0,nType)
			return
		end
	elseif nType == 1 then
		local n_GETNUM_1 = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_1) --½ñÈÕÁìÈ¡h°ng phúcºì°üÊý
		if n_GETNUM_1 >= 3 then
			x900020_Tip( sceneId,selfId,"#{BHHB_160516_45}" )
			x900020_SendRedBagMsg(sceneId,selfId,0,nType)
			return
		end
	end
	--¿ªÊ¼´¦Àí¹«¹²Êý¾Ý
	local sRedBagName = {[0] = "V§n may",[1] = "h°ng phúc"}
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..tostring(nType)..".txt", "r")
	if Data_Handle and Data_Handle ~= nil then
		local LineData = read(Data_Handle, "*l")
		if LineData == nil or LineData == "" then
			closefile(Data_Handle)
			x900020_Tip( sceneId,selfId,"Hi®n tÕi Bang Hµi tÕm th¶i ko có Bang Chúng phát"..sRedBagName[nType].."ºì°ü")
			x900020_SendRedBagMsg(sceneId,selfId,0,nType)
			return
		else
			--ÓÐºì°ücüa
			x900020_RewerdRedenvelopGift(sceneId,selfId,nType)
			return
		end
	else
		x900020_Tip( sceneId,selfId,"Hi®n tÕi Bang Hµi tÕm th¶i ko có Bang Chúng phát"..sRedBagName[nType].."ºì°ü")
		x900020_SendRedBagMsg(sceneId,selfId,0,nType)
		return
	end
	
end
--**************************************
--Ë¢ÐÂºì°ü»ñÈ¡½á¹ûºì°ü
--**************************************
function x900020_RefreshRedenvelope(sceneId,selfId,nType,nRealIndex)
	--REFRESH_GUILD_GIFT_SINGLE
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Log_"..nRealIndex..".txt", "r")
	local Table_Name,Table_Type,Table_Data = {},{},{}
	if Data_Handle and Data_Handle ~= nil then
		for i = 1,10 do
			local LineData = read(Data_Handle, "*l")
			if LineData ~= nil and LineData ~= "" then
				local pos1,pos2,ItemType,ItemData,CharName = strfind(LineData,"(.*)\t(.*)\t(.*)")
				if pos1 ~= nil and pos2 ~= nil then --²åÈëÊý×é£¬·ÀÖ¹¿ÉÄÜcüaÊý¾ÝÒì³£
					tinsert(Table_Type,tonumber(ItemType))
					tinsert(Table_Data,tonumber(ItemData))
					tinsert(Table_Name,CharName)
				end
			end
		end
		closefile(Data_Handle)
	end
	local ClientName,ClientType,ClientData = "","",""
	for i = 1,getn(Table_Name) do
		if i ~= getn(Table_Name) then
			ClientName = ClientName..Table_Name[i]..","
		else
			ClientName = ClientName..Table_Name[i]
		end
	end
	for i = 1,getn(Table_Type) do
		if i ~= getn(Table_Type) then
			ClientType = ClientType..Table_Type[i]..","
		else
			ClientType = ClientType..Table_Type[i]
		end
	end
	for i = 1,getn(Table_Data) do
		if i ~= getn(Table_Data) then
			ClientData = ClientData..Table_Data[i]..","
		else
			ClientData = ClientData..Table_Data[i]
		end
	end
--	x900020_Tip( sceneId,selfId,"ClientName "..ClientName )
--	x900020_Tip( sceneId,selfId,"ClientType "..ClientType )
--	x900020_Tip( sceneId,selfId,"ClientData "..ClientData )
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,ClientName)
		UICommand_AddString(sceneId,ClientType)
		UICommand_AddString(sceneId,ClientData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019043007)
end
--**************************************
--»ñµÃV§n mayºì°ü
--**************************************
function x900020_StartHongYunBag(sceneId,selfId)
	--¸±±¾³õÊ¼»¯Ê±µ÷ÓÃ
	local rand = random(1,100)
	if rand <= GMDATA_CopyScene_Lucky then
		SetMissionFlag(sceneId,selfId,MF_IS_COPYSCENE_LUCKY,1)
		x900020_Tip( sceneId,selfId,"Phó bän kÏ ngµ: TÕi giªt phó bän cu¯i cùng boss sau ðó s¨ nh§n ðßþc mµt cái bao lì xì v§n may!" )
	end
end
function x900020_EndHongYunBag(sceneId,selfId,nType)
	--¸±±¾½áÊøºóµ÷ÓÃ
	--nType 1 »÷É±ÁËboss 2Î´»÷É±
	local nState = GetMissionFlag(sceneId,selfId,MF_IS_COPYSCENE_LUCKY)
	if nState == 1 then
		if nType == 1 then
			--½±Àø·¢·Å
			--#HÄú»ñµÃh°ng phúcºì°ü£¬´ò¿ª°ï»á-°ï»áºì°ü½çÃæ£¬±ã¿É²é¿´²¢·¢·Åºì°ü.
			x900020_Tip( sceneId,selfId,"BÕn ðÕt ðßþc v§n may bao lì xì, m· Bang Hµi - Bang Hµi bao lì xì giao di®n, ti®n có th¬ ki¬m tra ð°ng phát thä bao lì xì." )
			SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM_2,GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM_2) + 1) --Ôö¼ÓV§n mayºì°üÊýÁ¿
			SetMissionFlag(sceneId,selfId,MF_IS_COPYSCENE_LUCKY,0)
		elseif nType == 2 then
			SetMissionFlag(sceneId,selfId,MF_IS_COPYSCENE_LUCKY,0)
		end
	end
end
--**************************************
--»ñµÃºé¸£ºì°ü
--**************************************
function x900020_GetBLV(sceneId,selfId,nYuanBao)
	local nBLV = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_NUM)
	if (nYuanBao + nBLV) >= GMDATA_MaxBigLuckyValue then
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_13}" )--#HÄú»ñµÃh°ng phúcºì°ü£¬´ò¿ª°ï»á-°ï»áºì°ü½çÃæ£¬±ã¿É²é¿´²¢·¢·Åºì°ü.
		local nRGDIC = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM)
		nRGDIC = nRGDIC + 1
		SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM,nRGDIC) --Ôö¼Óºé¸£ºì°üÊýÁ¿
	end
	nBLV = (nYuanBao + nBLV) - GMDATA_MaxBigLuckyValue --»ñµÃÐÂcüaºé¸£Öµ
	SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_NUM,nBLV)
end
--**************************************
--°ï»áºì°üÏµÍ³
--**************************************
function x900020_OpenRedenvelope(sceneId,selfId)
	local nBLV = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_NUM)
	local nRGDIC = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nBLV) --h°ng phúcÖµ
		UICommand_AddInt(sceneId,nRGDIC) --¿É·¢ËÍh°ng phúcºì°üÊý
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019043001)
	
	local n_REDENVELOPE_BAG_GETNUM_1 = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_1) --½ñÈÕÁìÈ¡h°ng phúcºì°üÊý
	local n_REDENVELOPE_BAG_GETNUM_2 = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_GETNUM_2) --½ñÈÕÁìÈ¡V§n mayºì°üÊý
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,n_REDENVELOPE_BAG_GETNUM_2) --ÁìÈ¡V§n may½±Àø
		UICommand_AddInt(sceneId,n_REDENVELOPE_BAG_GETNUM_1) --ÁìÈ¡h°ng phúc½±Àø
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019043002)
end
--**************************************
--·¢°ï»áºì°ü
--**************************************
function x900020_SendRedenvelope(sceneId,selfId,nType)
	--°ï»áºì°ü
	--Êý¾Ý½á¹¹ £ºRedBag_0_0 V§n may RedBag_0_1 h°ng phúc
	--USERNAME
	--NUMBER 10
	
	--
	--RedBag_0.txt
	--°ï»á×Ü¹²·¢ÁË¶àÉÙºì°ü
	local sRedBagName = {[0] = "V§n may",[1] = "h°ng phúc"}
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..tostring(nType)..".txt", "r")
	if Data_Handle and Data_Handle ~= nil then
		local LineData = read(Data_Handle, "*l")
		if LineData == nil or LineData == "" then
			closefile(Data_Handle)
			x900020_SendRedenvelope_Server(sceneId,selfId,nType)
			return
		else
			closefile(Data_Handle)
			x900020_Tip( sceneId,selfId,"Bang Hµi hi®n tÕi ðã có"..sRedBagName[nType].."Bao lì xì ðang phát, vui lòng sau ðó lÕi thØ." )
			return
		end
	else
		x900020_SendRedenvelope_Server(sceneId,selfId,nType)
		return
	end
end
function x900020_SendRedenvelope_Server(sceneId,selfId,nType)
	--´Ë´¦Ö±½ÓÖ´ÐÐ·¢ËÍºì°ü²Ù×÷
	local sRedBagName = {[0] = "V§n may",[1] = "h°ng phúc"} --ÕâÀï¸ÄÓÃ×Öµä
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..tostring(nType)..".txt", "w")
	local nFinalData = GetName(sceneId,selfId).."\n".."10" --Ä¿Ç°Ä¬ÈÏ10¸öºì°ü¾ÍÐÐÁË
	if nil ~= Data_Handle  then
		write(Data_Handle,tostring(nFinalData))
		closefile(Data_Handle)
	end
	--/////´Ë´¦ÊÇ¼ÇÂ¼Ä³¸ö°ï»á·¢³öºì°ücüaÊýÁ¿
	Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Num.txt", "r")
	if nil ~= Data_Handle  then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			local LineData_num = tonumber(LineData) + 1
			closefile(Data_Handle) 
			Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Num.txt", "w")
			write(Data_Handle,tostring(LineData_num))
			closefile(Data_Handle)
		end
	else
		Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Num.txt", "w")
		write(Data_Handle,tostring(1))
		closefile(Data_Handle)
	end
	--/////
	if nType == 0 then
		local nHongYunNum = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM_2)
		nHongYunNum = nHongYunNum - 1
		SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM_2,nHongYunNum)
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_52}" )
	elseif nType == 1 then
		local nHongFuNum = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM)
		nHongFuNum = nHongFuNum - 1
		SetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM,nHongFuNum)
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_53}" )
	end
	--´Ë´¦±éÀú¸øÈ«°ïÔÚÏß½ÇÉ«
	--£..¡´Ë´¦È±ÉÙ±éÀú·¢ËÍ²¿·Ö£..¡
	local AD_Data = "#H"..LuaFnGetGuildName(sceneId, selfId).."cüa"..GetName(sceneId,selfId).."Hß¾ng toàn bang phái thành viên phát ra mµt cái#G"..sRedBagName[nType].."Bao lì xì #Hmau mau ðªn vây xem!"
	LuaFnSendScrollInfo(sceneId,AD_Data.."          \n")
end
function x900020_DeliverGuildGift(sceneId,selfId,nType)
	--0 ×ó 1 ÓÒ
	if GetLevel(sceneId,selfId) < 50 then
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_16}")--HÄúcüaµÈ¼¶²»×ã50¼¶£¬ÎÞ·¨·¢·Åºì°ü£¡
		return
	end
	local PlayerGUID = GetHumanGuildID(sceneId, selfId);
	if PlayerGUID == -1 then
		x900020_Tip( sceneId,selfId,"#{BHHB_160516_15}" )--HÄúÉÐÎÞ°ï»á¹éÊô£¬ÎÞ·¨·¢·Åºì°ü£¡
		return
	end
	if nType == 0 then
		local nHongYunNum = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM_2)
		if nHongYunNum <= 0 then
			x900020_Tip( sceneId,selfId,"#{BHHB_160516_17}" )--HÄúÉÐÎÞV§n mayºì°ü£¬ÎÞ·¨·¢·Åºì°ü£¡
			return
		end
		--·¢ºì°ücüa¾ßÌå²Ù×÷
		x900020_SendRedenvelope(sceneId,selfId,0)
	elseif nType == 1 then
		local nHongYunNum = GetMissionDataEx(sceneId,selfId,MD_REDENVELOPE_BAG_NUM)
		if nHongYunNum <= 0 then
			x900020_Tip( sceneId,selfId,"#{BHHB_160516_37}" )--HÄúÉÐÎÞh°ng phúcºì°ü£¬ÎÞ·¨·¢·Åºì°ü£¡
			return
		end
		--·¢ºì°ücüa¾ßÌå²Ù×÷
		x900020_SendRedenvelope(sceneId,selfId,1)
	end
end
--**************************************
--ÇëÇó°ï»áºì°ü¼ÇÂ¼¡¾×ó¡¿
--**************************************
function x900020_AskRedBagLog_Left(sceneId,selfId,nIndex)
	nIndex = nIndex + 1
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local nRealIndex = mod(nIndex,10)
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_0_Log_"..nRealIndex..".txt", "r")
	local Table_Name,Table_Type,Table_Data = {},{},{}
	if Data_Handle and Data_Handle ~= nil then
		for i = 1,10 do
			local LineData = read(Data_Handle, "*l")
			if LineData ~= nil and LineData ~= "" then
				local pos1,pos2,ItemType,ItemData,CharName = strfind(LineData,"(.*)\t(.*)\t(.*)")
				if pos1 ~= nil and pos2 ~= nil then --²åÈëÊý×é£¬·ÀÖ¹¿ÉÄÜcüaÊý¾ÝÒì³£
					tinsert(Table_Type,tonumber(ItemType))
					tinsert(Table_Data,tonumber(ItemData))
					tinsert(Table_Name,CharName)
				end
			end
		end
		closefile(Data_Handle)
	end
	local ClientName,ClientType,ClientData = "","",""
	for i = 1,getn(Table_Name) do
		if i ~= getn(Table_Name) then
			ClientName = ClientName..Table_Name[i]..","
		else
			ClientName = ClientName..Table_Name[i]
		end
	end
	for i = 1,getn(Table_Type) do
		if i ~= getn(Table_Type) then
			ClientType = ClientType..Table_Type[i]..","
		else
			ClientType = ClientType..Table_Type[i]
		end
	end
	for i = 1,getn(Table_Data) do
		if i ~= getn(Table_Data) then
			ClientData = ClientData..Table_Data[i]..","
		else
			ClientData = ClientData..Table_Data[i]
		end
	end
	--///////////////////////////Ò³Êý¡¢×ÜÊý
	Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_0_Num.txt", "r")
	local nDataIndex = 0 --ºì°ü±àºÅ
	if nil ~= Data_Handle  then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			nDataIndex = tonumber(LineData)
		end
		closefile(Data_Handle)
	else
		nDataIndex = 0
	end
	if nDataIndex > 10 then --´Ë´¦ÎªÏÞÖÆ
		nDataIndex = 10
	end
	--///////////////////////////Ò³Êý¡¢×ÜÊý
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,ClientName)
		UICommand_AddString(sceneId,ClientType)
		UICommand_AddString(sceneId,ClientData)
		UICommand_AddInt(sceneId,nDataIndex)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019043008)
	
--	x900020_Tip( sceneId,selfId,"AskRedBagLog_Left "..nIndex )
end

--**************************************
--ÇëÇó°ï»áºì°ü¼ÇÂ¼¡¾ÓÒ¡¿
--**************************************
function x900020_AskRedBagLog_Right(sceneId,selfId,nIndex)
	nIndex = nIndex + 1
	local GulidID = GetHumanGuildID(sceneId, selfId);
	local nRealIndex = mod(nIndex,10)
	local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_1_Log_"..nRealIndex..".txt", "r")
	local Table_Name,Table_Type,Table_Data = {},{},{}
	if Data_Handle and Data_Handle ~= nil then
		for i = 1,10 do
			local LineData = read(Data_Handle, "*l")
			if LineData ~= nil and LineData ~= "" then
				local pos1,pos2,ItemType,ItemData,CharName = strfind(LineData,"(.*)\t(.*)\t(.*)")
				if pos1 ~= nil and pos2 ~= nil then --²åÈëÊý×é£¬·ÀÖ¹¿ÉÄÜcüaÊý¾ÝÒì³£
					tinsert(Table_Type,tonumber(ItemType))
					tinsert(Table_Data,tonumber(ItemData))
					tinsert(Table_Name,CharName)
				end
			end
		end
		closefile(Data_Handle)
	end
	local ClientName,ClientType,ClientData = "","",""
	for i = 1,getn(Table_Name) do
		if i ~= getn(Table_Name) then
			ClientName = ClientName..Table_Name[i]..","
		else
			ClientName = ClientName..Table_Name[i]
		end
	end
	for i = 1,getn(Table_Type) do
		if i ~= getn(Table_Type) then
			ClientType = ClientType..Table_Type[i]..","
		else
			ClientType = ClientType..Table_Type[i]
		end
	end
	for i = 1,getn(Table_Data) do
		if i ~= getn(Table_Data) then
			ClientData = ClientData..Table_Data[i]..","
		else
			ClientData = ClientData..Table_Data[i]
		end
	end
	--///////////////////////////Ò³Êý¡¢×ÜÊý
	Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_1_Num.txt", "r")
	local nDataIndex = 0 --ºì°ü±àºÅ
	if nil ~= Data_Handle  then
		local LineData = read(Data_Handle, "*l")
		if LineData ~= nil and LineData ~= "" then
			nDataIndex = tonumber(LineData)
		end
		closefile(Data_Handle)
	else
		nDataIndex = 0
	end
	if nDataIndex > 10 then --´Ë´¦ÎªÏÞÖÆ
		nDataIndex = 10
	end
	--///////////////////////////Ò³Êý¡¢×ÜÊý
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,ClientName)
		UICommand_AddString(sceneId,ClientType)
		UICommand_AddString(sceneId,ClientData)
		UICommand_AddInt(sceneId,nDataIndex)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019043009)
	
--	x900020_Tip( sceneId,selfId,"AskRedBagLog_Right "..nIndex )
end

--**************************************
--²é¿´°ï»áºì°ü
--**************************************
function x900020_AskGuildGiftLog(sceneId,selfId,nType)
	--0 ×ó 1 ÓÒ
	if nType == 0 then
		x900020_AskRedBagLog_Left(sceneId,selfId,0)
	elseif nType == 1 then
		x900020_AskRedBagLog_Right(sceneId,selfId,0)
	end

	-- local GulidID = GetHumanGuildID(sceneId, selfId);
	-- local Data_Handle = openfile("./XYD_DataBase/GUILD/RedBag_"..tostring(GulidID).."_"..nType.."_Num.txt", "r")
	-- local nDataIndex = 0 --ºì°ü±àºÅ
	-- if nil ~= Data_Handle  then
		-- local LineData = read(Data_Handle, "*l")
		-- if LineData ~= nil and LineData ~= "" then
			-- nDataIndex = tonumber(LineData)
		-- end
		-- closefile(Data_Handle)
	-- else
		-- nDataIndex = 0
	-- end
	-- if nDataIndex > 10 then --´Ë´¦ÎªÏÞÖÆ
		-- nDataIndex = 10
	-- end
	-- BeginUICommand(sceneId)
		-- UICommand_AddInt(sceneId,nType) --nType
		-- UICommand_AddInt(sceneId,nDataIndex) --nGiftCount
	-- EndUICommand(sceneId)
	-- DispatchUICommand(sceneId,selfId,2019043003)
end
function x900020_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end