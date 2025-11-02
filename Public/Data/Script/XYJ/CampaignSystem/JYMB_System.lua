--»úÔµÃØ±¦ÏµÍ³ åÐÒ£×Ó
--[20190314]ÖØÖÆ£¬¸ü»»Ð´·¨£¬¸ü¼ÓÍêÉÆÁË
--**********************************
x990009_g_ScriptId = 990009
x990009_JYMB_ITEM = {
{50701001,5000},
{50701002,5000},
{50702001,5000},
{50702002,5000},
{50702003,5000},
{50702004,5000},
{50703001,5000},
{50902003,5000},
{50704002,5000},
{50711001,5000},
{50711002,5000},
{50712001,5000},
{50712002,5000},
{50712003,5000},
{50712004,5000},
{50712005,5000},
{50712006,5000},
{50712007,5000},
{50712008,5000},
{30309859,5000},
{30309838,5000},
{10141846,5000},
{10141835,5000},
{10141836,5000},
{10141837,5000},
{10141838,5000},
{10141839,5000},
{10141840,5000},
{10141841,5000},
{10141842,5000},
{10141843,5000},
{10141844,5000},
{10141845,5000},
{10141846,5000},
{10141847,5000},
{10141848,5000},
{10141849,5000},
{10124357,5000},
{10124353,5000},
{10124354,5000}
}
--**********************************
--»úÔµÃØ±¦¹ºÂò
--**********************************
function x990009_BuyFromJYMB(sceneId, selfId ,Index)
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,"#cfff263Xác nh§n mua")
		UICommand_AddString(sceneId,"#cfff263BÕn ðem tiêu phí #G100 Tiêu Dao giá tr¸ ðÕt t¾i tß½ng Ñng kim nguyên bäo #cfff263ðªn mua c½ duyên bí bäo bên trong thß½ng ph¦m, bÕn xác nh§n làm nhß v§y sao?")
		UICommand_AddInt(sceneId,65)
		UICommand_AddInt(sceneId,Index)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
	return
end
function x990009_BuyFromJYMB_OK(sceneId, selfId ,Index)
	if Index < 1 or Index > 6  then
		x990009_NotifyTip(sceneId,selfId,"Thao tác d¸ thß¶ng, không th¬ hoàn thành c½ duyên bí bäo mua!")
		return
	end
	local ItemID,ItemNum,ItemPrize,ItemType = x990009_GetGETJYMBData(sceneId,selfId)
	if ItemType[Index] ~= 0 then
		x990009_NotifyTip(sceneId,selfId,"BÕn hôm nay ðã mua quá thß½ng ph¦m, không th¬ tiªp tøc mua!")
		x990009_NotifyTip(sceneId,selfId,"Nh¡c nh·: C½ duyên bí bäo thß½ng ph¦m m²i ki®n m²i ngày chï có th¬ mua mµt l¥n!")
		return
	end
	if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
        x990009_NotifyTip( sceneId, selfId, "Cµt ðÕo cø ít nh¤t dñ lßu 1 không gian" )	
        return
    end

    if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 1 then
        x990009_NotifyTip( sceneId, selfId, "Cµt nguyên li®u ít nh¤t dñ lßu 1 không gian" )	
        return
    end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	local needYuanBao = ItemPrize[Index]
	if nYuanBao < needYuanBao then
		x990009_NotifyTip( sceneId, selfId, "Kim nguyên bäo cüa bÕn thiªu"..needYuanBao.."Vui lòng có ðü kim nguyên bäo sau ðó lÕi ðªn mua!" )	
        return
	end
	--·¢ËÍÎïÆ·¸øÓÃ»§
	if ItemID[Index] < 10000000 or ItemID[Index] > 99999999 then --Òì³£ÎïÆ·
	    x990009_NotifyTip(sceneId,selfId,"Ngß¶i sØ døng dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERROR:JYMB-00215")
		return
	end
	local ret = XiaoYaoZhi(sceneId,selfId,1,100)
    if ret == 1 then
		return
	end
	
	ItemType[Index] = 1
	x990009_SaveJYMBData(sceneId,selfId,ItemID,ItemNum,ItemPrize,ItemType)
	
	--YuanBao(sceneId,selfId,selfId,2,needYuanBao)--¿Û³ýÔª±¦
	LuaFnCostYuanBao(sceneId,selfId,needYuanBao);
	
	local pos
	for i = 1,ItemNum[Index] do
	    pos = TryRecieveItem(sceneId,selfId,ItemID[Index],1)
		LuaFnItemBind(sceneId,selfId,pos)	
	end
	   
	x990009_ShowJYMBOnClient(sceneId, selfId)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x990009_NotifyTip(sceneId,selfId,"Chúc m×ng các hÕ l¤y"..needYuanBao.."Kim nguyên bäo giá th¤p tÕi c½ duyên bí bäo ð¡c tâm nghi thß½ng ph¦m!")
end
--**********************************
--Ë¢ÐÂ»úÔµÃØ±¦Êý¾Ý¡¾Ã¿ÈÕÁãµã¡¿[20190314ÖØÖÃ]
--**********************************
function x990009_RefreshJYMBData(sceneId, selfId)
	local DayTime = GetDayTime()
	if DayTime ~= GetMissionData_XYJ(sceneId,selfId,MD_JYMB_TIME) then
		SetMissionData_XYJ(sceneId,selfId,MD_JYMB_TIME,DayTime)
		local ItemID,ItemNum,ItemPrize,ItemType = x990009_GetGETJYMBData(sceneId,selfId)
        for i = 1,6 do
            MBNUM = random(1,getn(x990009_JYMB_ITEM))
			ItemID[i] = x990009_JYMB_ITEM[i][1]
			ItemNum[i] = random(1,3)
			ItemPrize[i] = x990009_JYMB_ITEM[i][2]
			ItemType[i] = 0
        end
		x990009_SaveJYMBData(sceneId,selfId,ItemID,ItemNum,ItemPrize,ItemType)
    end
end
--**********************************
--»ñÈ¡»úÔµÃØ±¦Êý¾Ý¡¾Client¡¿[20190314ÖØÖÃ]
--**********************************
function x990009_ShowJYMBOnClient(sceneId, selfId)
	x990009_RefreshJYMBData(sceneId, selfId)--ÐèÒª»ñÈ¡Ò»´ÎÊý¾Ý
	local ItemID,ItemNum,ItemPrize,ItemType = x990009_GetGETJYMBData(sceneId,selfId)
	local ItemIDData,ItemNumData,ItemPrizeDta,ItemTypeDta = "","","",""
	for i = 1,6 do
		ItemIDData = ItemIDData..ItemID[i]..","
		ItemNumData = ItemNumData..ItemNum[i]..","
		ItemPrizeDta = ItemPrizeDta..ItemPrize[i]..","
		ItemTypeDta = ItemTypeDta..ItemType[i]..","
    end
	local RecentData = x990009_GetRecentData(sceneId,selfId)
	local nEchoData = ""
	for i = 1,5 do
		nEchoData = nEchoData..RecentData[i]..","
	end
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,ItemIDData) --ItemID
		UICommand_AddString(sceneId,ItemPrizeDta) --PRIZE
		UICommand_AddString(sceneId,ItemTypeDta) --TYPE
		UICommand_AddString(sceneId,ItemNumData) --NUM
		--20190511ÐÂÔö×î½ü¹ºÂò
		UICommand_AddString(sceneId,nEchoData) --NUM
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 20181026)
end
--**********************************
--¶ÁÈ¡×î½ü¹ºÂòÊý¾Ý¿â
--**********************************
function x990009_GetRecentData(sceneId,selfId)
	CallScriptFunction(900022, "CreateRecentData", sceneId, selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/NewYuanBaoShop/Re"..tostring(myGuid)..".txt", "r")
	local Data = {}
	if savetxt and nil ~= savetxt then
		for i=1, 5  do
			local line1 = read(savetxt, "*l")  --R
			if line1 == nil then
				break
			end
			Data[i] = tonumber(line1)
		end
		closefile(savetxt)
	else
		x990009_NotifyTip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-000000006")
		return
	end
	return Data
end
--**********************************
--´æ´¢»úÔµÃØ±¦Êý¾Ý[20190314ÖØÖÃ]
--**********************************
function x990009_SaveJYMBData(sceneId,selfId,ItemID,ItemNum,ItemPrize,ItemType)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local FinData = ""
    for i = 1,6 do
	    FinData = FinData..ItemID[i].."\t"..ItemNum[i].."\t"..ItemPrize[i].."\t"..ItemType[i].."\n"
	end
	local Coldfile = openfile("./XYD_DataBase/JYMB_DataBase/MB"..tostring(Guid)..".txt", "w")
	if Coldfile and nil ~= Coldfile then
		if FinData == nil or FinData == "" then
			return -3  ---Ð´ÈëÎÄ¼þ´íÎó
		end
		write(Coldfile, FinData)
		closefile(Coldfile)
	else
		return -4  ---´ò¿ªÎÄ¼þ´íÎó
	end
	return---·µ»Ø³É¹¦
end
--**********************************
--»ñÈ¡»úÔµÃØ±¦Êý¾Ý[20190314ÖØÖÃ]
--**********************************
function x990009_GetGETJYMBData(sceneId,selfId)
	--daytime 
	x990009_CreateJYMBDatabase(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/JYMB_DataBase/MB"..tostring(myGuid)..".txt", "r")
	local ItemID,ItemNum,ItemPrize,ItemType = {},{},{},{}
	if savetxt and nil ~= savetxt then
		for i=1,6 do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			local pos1,pos2,ItemID_G,ItemNum_G,ItemPrize_G,ItemType_G = strfind(line1,"(.*)\t(.*)\t(.*)\t(.*)")
			if pos1 ~= nil and pos2 ~= nil then --²åÈëÊý×é£¬·ÀÖ¹¿ÉÄÜµÄÊý¾ÝÒì³£
			    tinsert(ItemID,tonumber(ItemID_G))
				tinsert(ItemNum,tonumber(ItemNum_G))
				tinsert(ItemPrize,tonumber(ItemPrize_G))
				tinsert(ItemType,tonumber(ItemType_G))
			end
			--x990009_NotifyTip(sceneId,selfId,ItemType_G)			
		end
		closefile(savetxt)
	else
		x990009_NotifyTip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-JYMB-001")
		return
	end
	return ItemID,ItemNum,ItemPrize,ItemType
end
--**********************************
--´´½¨»úÔµÃØ±¦Êý¾Ý¿â[20190314ÖØÖÃ]
--**********************************
function x990009_CreateJYMBDatabase(sceneId,selfId)
	--TIME
	--NULL
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local DataStr =""
    for i =1,6 do 
        DataStr = DataStr.."0".."\t".."0".."\t".."0".."\t".."0".."\n" --ÐÂ½á¹¹
    end
	local handle = openfile("./XYD_DataBase/JYMB_DataBase/MB"..tostring(Guid)..".txt", "r")
	if handle == nil then
		local handle = openfile("./XYD_DataBase/JYMB_DataBase/MB"..tostring(Guid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end 
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x990009_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end