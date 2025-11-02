--µ÷ÕûÁ³ÐÍ
--½Å±¾ºÅ
x805029_g_ScriptId = 805029

--µ÷ÕûÁ³ÐÍUI 21 Ä¿Ç°ÊÇUI 201810161

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x805029_OnEnumerate( sceneId, selfId ,targetId)
	x805029_InitFaceStyleData(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,targetId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201810161)
	return
end
--**********************************
--±äÐÔÊý¾Ý×ª»»
--2019-9-20 15:48:51 åÐÒ£×Ó
--**********************************
function x805029_OnChangeSex(sceneId,selfId)
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local Sex = LuaFnGetSex(sceneId, selfId)
	local DataStr = GetHumanFaceModel(sceneId,selfId).."\n"
    for i =2,10 do --¿ÉÄÜ·Å¶à¸öÊý¾Ý£¬¹ÊÒ»´ÎÐÔ½¨Á¢100¸öÊý¾Ý
        DataStr = DataStr.."0".."\n"
    end
	local handle = openfile("./XYD_DataBase/HeadStyle/HS"..tostring(Guid)..".txt", "wb")
	if nil ~= handle  then
		write(handle,tostring(DataStr))
		closefile(handle)
	end
end
--**********************************
--Á³ÐÍÊý¾Ý¸ü¸Ä¡¾Ò×ÈÝ¸ó¡¿
--**********************************
function x805029_FinishAdjust_YRG( sceneId, selfId, nIndex)
	if nIndex == nil or nIndex < 0 then
		return
	end
	local nStyleTable = x805029_ReadFaceStyle(sceneId,selfId)
    local styleId = nStyleTable[nIndex]
	if styleId ~= nil and styleId > 0 then
		LuaFnSetHumanFaceStyleEx( sceneId, selfId, styleId )
	end
--	DispatchUICommand(sceneId,selfId, 1000000026)
end
--**********************************
--´æ´¢Á³ÐÍÊý¾Ý
--**********************************
function x805029_SaveFaceStyleData(sceneId,selfId,Kind)
	local Sex = LuaFnGetSex(sceneId, selfId)
	if Sex == 0 then--Å®ÐÔ
	    if Kind > 100 and Kind < 201 then
			x805029_NotifyTips(sceneId,selfId,"Dæ li®u d¸ thß¶ng, không th¬ hoàn thành l¥n thao tác này!")
		    return
		end
	else
		if Kind > 0 and Kind < 101 then
			x805029_NotifyTips(sceneId,selfId,"Dæ li®u d¸ thß¶ng, không th¬ hoàn thành l¥n thao tác này!")
		    return
		end
	end
	x805029_CreateFaceStyleData(sceneId,selfId)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local Data = x805029_ReadFaceStyle(sceneId,selfId)
	local nullnum = 0
	local FinData = ""
    for i=1,10 do
		if Data[i] == 0 then
			nullnum = nullnum + 1
		end
	end
	if nullnum == 0 then
		x801011_NotifyTips(sceneId,selfId,"Trên ngß¶i khuôn m£t gi¾i hÕn là 10, hi®n tÕi h® th¯ng tñ ðµng là bÕn thay ði®u bÕn lßu giæ cái thÑ nh¤t khuôn m£t!")
		Data[1] = Kind
		--return
	else
		Data[11 - nullnum] = Kind
	end
	
	for i2 = 1,10 do
		FinData = FinData..Data[i2].."\n"
	end
	local Coldfile = openfile("./XYD_DataBase/HeadStyle/HS"..tostring(Guid)..".txt", "w")
	if Coldfile and nil ~= Coldfile then
		if FinData == nil or FinData == "" then
			return
		end
		write(Coldfile, FinData)
		closefile(Coldfile)
	else
		return
	end
	return
end
--**********************************
-- ³õÊ¼»¯Á³ÐÍÊý¾Ý_Client
--**********************************
function x805029_InitFaceStyleData(sceneId,selfId)
	local nStyleIDTable = x805029_ReadFaceStyle(sceneId,selfId)
	local nNum = 0
	for i = 1,10 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,i - 1,nStyleIDTable[i])
		if nStyleIDTable[i] ~=0 then
			nNum = nNum + 1
		end
	end
	LuaFnUpdateMissionDataToClient(sceneId,selfId,10,nNum)
end
--**********************************
--¶ÁÈ¡Á³ÐÍÊý¾Ý[Server]
--**********************************
function x805029_ReadFaceStyle(sceneId,selfId)
	x805029_CreateFaceStyleData(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/HeadStyle/HS"..tostring(myGuid)..".txt", "r")
	local Data = {}
	if savetxt and nil ~= savetxt then
		for i=1, 10  do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			Data[i] = tonumber(line1)
		end
		closefile(savetxt)
	else
		x805029_NotifyTips(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-FACE-SQL")
		return
	end
	return Data
end
--**********************************
--½¨Á¢Êý¾Ý¿â
--**********************************
function x805029_CreateFaceStyleData(sceneId,selfId)
	--×¢Òâ£º1-100ÎªÅ®ÐÔÁ³ÐÍ£¬101-200ÎªÄÐÐÔÁ³ÐÍ
	-- ¶ÔÓ¦µÄ±í¸ñCharFaceGeo.txtÄÚµÄÁ³ÐÍ±àºÅ 
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local Sex = LuaFnGetSex(sceneId, selfId)
	local DataStr = GetHumanFaceModel(sceneId,selfId).."\n"
    for i =2,10 do --¿ÉÄÜ·Å¶à¸öÊý¾Ý£¬¹ÊÒ»´ÎÐÔ½¨Á¢100¸öÊý¾Ý
        DataStr = DataStr.."0".."\n"
    end
	local handle = openfile("./XYD_DataBase/HeadStyle/HS"..tostring(Guid)..".txt", "r")
	if handle == nil then
		local handle = openfile("./XYD_DataBase/HeadStyle/HS"..tostring(Guid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end 
end
--**********************************
--µ÷ÕûÁ³ÐÍ
--**********************************
function x805029_FinishAdjust( sceneId, selfId, styleId,nYuanBaoCheck )
	
	local ItemId, ItemCount = GetChangeFaceItemIdAndItemCount(styleId)
	if ItemId < 0 or ItemCount < 0 then
		return
	end
	local nItemNum = LuaFnGetAvailableItemCount( sceneId, selfId, ItemId )
	local nStyleIDTable = x805029_ReadFaceStyle(sceneId,selfId)
	local nIsHave = 0
	for i = 1,10 do
		if nStyleIDTable[i] == styleId then
			nIsHave = 1
		end
	end
	if nIsHave == 1 then
		local ret = ChangeHumanFaceModel( sceneId, selfId, styleId )
		if ret == 0  then
			x805029_NotifyTips(sceneId,selfId,"#{GXHDZ_141121_12}")
			x805029_NotifyTips(sceneId,selfId,"Nh¡c nh·: Thay ð±i khuôn m£t sau ðó lÕi mµt l¥n næa ðång nh§p m¾i ho£c là thay ð±i Bän Ð° phía sau có th¬ có hi®u quä!")
			return
		elseif ret == 1 then
			x805029_NotifyTips(sceneId,selfId,"Vui lòng lña ch÷n mµt loÕi khuôn m£t m¾i")
		else x805029_NotifyTips(sceneId,selfId,"Khuôn m£t ðã mua, vui lòng lña ch÷n mµt loÕi khuôn m£t m¾i ho£c là tiªn vào D¸ Dung Các thay ð±i!")
		end
		return
	end
	if ItemCount > nItemNum then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,ItemId,1,nYuanBaoCheck)
--		x805029_NotifyTips(sceneId,selfId,"BÕn ko có ð¸nh nhan châu, ho£c là ð¸nh nhan châu b¸ khóa.")
		return
	end
	local ItemPos = LuaFnGetItemPosByItemDataID(sceneId, selfId, ItemId, 0)
	local szItemTransfer = GetBagItemTransfer(sceneId, selfId, ItemPos)
	local moneyJZ = GetMoneyJZ (sceneId, selfId)
	local money = GetMoney (sceneId, selfId)
	if (moneyJZ + money >= 50000)	then	
		-- ÉèÖÃÍæ¼ÒÐÂÁ³ÐÍ[modify 2019-7-4 15:56:07 ²»»á¿Û³ý²ÄÁÏºÍ½ðÇ®]
		local ret = ChangeHumanFaceModel( sceneId, selfId, styleId )
		if ret == 0  then
			LuaFnDelAvailableItem(sceneId,selfId,ItemId,ItemCount) --²ÄÁÏ¿Û³ý
			LuaFnCostMoneyWithPriority( sceneId, selfId,50000) --¿ÛÇ®
			x805029_NotifyTips(sceneId,selfId,"Thay ð±i khuôn m£t thành công.")
			x805029_SaveFaceStyleData(sceneId,selfId,styleId)
			x805029_InitFaceStyleData(sceneId,selfId)
		-- ¸Ä±äÁ³ÐÍÊ§°Ü
		elseif ret == 1 then
			x805029_NotifyTips(sceneId,selfId,"Vui lòng lña ch÷n mµt loÕi khuôn m£t m¾i.")
			return
		elseif ret == 3 then
			x805029_NotifyTips(sceneId,selfId,"BÕn ko có ð¸nh nhan châu, ho£c là ð¸nh nhan châu b¸ khóa")
			return
		elseif ret == 4 then	
			x805029_NotifyTips(sceneId,selfId,"Ti«n vàng thiªu")
			return
		else
		x805029_NotifyTips(sceneId,selfId,"Ti«n vàng thiªu"..styleId)
			return
		end

	-- Ti«n vàng thiªu
	else
		x805029_NotifyTips(sceneId,selfId,"Trên ngß¶i bÕn mang theo ti«n vàng thiªu.")
		return
	end	
	
	-- ·¢ËÍ¹ã²¥
	local message;	
	local randMessage = random(3);
	local nsex = LuaFnGetSex(sceneId, selfId)
	local str1,str2
	if nsex == 0  then
		str1 = "Tha"
		str2 = "MÛ"
	else
		str1 = "Tha"
		str2 = "Soái"
	end
	
	if randMessage == 1 then
		message = format("#HNhân sî di®n thø mu¯n bì,#w#{_INFOUSR%s}#h biªt rõ ðÕo lý này, hôm nay døng #w#{_INFOMSG%s}#h cái này nh¤t chïnh dung lÕi càng không ðßþc, quä thñc chính là tÑc chªt Phan An, ghen t¸ Ðiêu Thuy«n!", LuaFnGetName(sceneId, selfId), szItemTransfer);
	elseif randMessage == 2 then
		message = format("#HMa kính nói thª gi¾i này trên hªt" .. str2 .. "nhân sinh ra ! Thì phäi là v×a r°i nhßþng thiên thßþng chim nhÕn ðªn r½i xu¯ng  #w#{_INFOUSR%s}#h, mau ði xem mµt chút" .. str1 .. "nào, cái này #w#{_INFOMSG%s}#h døng hoàn h§u quä nhiên hi®u quä xu¤t chúng!", LuaFnGetName(sceneId, selfId), szItemTransfer);
	else
		message = format("#HDi? Nhß thª nào dòng su¯i nhö bên trong con cá phiên cái bøng? ChÆng l¨ là trúng ðµc bö mình? Không ðúng, nguyên lai là #w#{_INFOUSR%s}#h v×a m¾i ði qua khÑ, con cá môn x¤u h± ðªn hôn mê b¤t tïnh. Tr¶i ½i!" .. str1 .. "dùng #w#{_INFOMSG%s}#h v« sau thª nhßng s¨ có nhß v§y tuy®t thª dung nhan!", LuaFnGetName(sceneId, selfId), szItemTransfer);
	end

	BroadMsgByChatPipe(sceneId, selfId, message, 4);
	x805029_OnEnumerate( sceneId, selfId) --¸üÐÂ½çÃæ 20181209ÐÞ¸´
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x805029_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
