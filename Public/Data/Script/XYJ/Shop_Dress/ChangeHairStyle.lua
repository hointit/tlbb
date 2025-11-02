--µ÷Õû·¢ÐÍ
--½Å±¾ºÅ
x801010_g_ScriptId = 801010
x801010_g_MaxHairStyle = 10 --ËæÉí·¢ÐÍÊýÁ¿ÉÏÏÞ£»×¢Òâ´Ë´¦¸ü¸ÄÐè½«¿Í»§¶ËÒ»Æð¸ü¸Ä
--µ÷Õû·¢ÐÍUI 21

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x801010_OnEnumerate( sceneId, selfId, targetId )
	x801010_InitHairStyleData(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,targetId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201810171)
	return
end
--**********************************
--±äÐÔÊý¾Ý×ª»»
--2019-9-20 15:48:51 åÐÒ£×Ó
--**********************************
function x801010_OnChangeSex(sceneId,selfId)
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local DataStr = GetHumanHairModel(sceneId,selfId).."\n"
    for i = 2,x801010_g_MaxHairStyle do
        DataStr = DataStr.."-1".."\n"
    end
	local handle = openfile("./XYD_DataBase/HairStyle/HS"..tostring(Guid)..".txt", "wb")
	if nil ~= handle  then
		write(handle,tostring(DataStr))
		closefile(handle)
	end
end
--**********************************
-- ³õÊ¼»¯·¢ÐÍÊý¾Ý_Client
--**********************************
function x801010_InitHairStyleData(sceneId,selfId)
	local nHairIDTable = x801010_GetFaceStyle(sceneId,selfId)
	local nNum = 0
	for i = 1,10 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,41 + i,nHairIDTable[i])
		if nHairIDTable[i] ~=0 then
			nNum = nNum + 1
		end
	end
	LuaFnUpdateMissionDataToClient(sceneId,selfId,52,nNum)
end
--**********************************
--´æ´¢·¢ÐÍÊý¾Ý
--**********************************
function x801010_SaveHairStyleData(sceneId,selfId,Kind)
	x801010_CreateHairStyleData(sceneId,selfId)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local Data = x801010_GetFaceStyle(sceneId,selfId)
	local nullnum = 0
	local FinData = ""
    for i=1,x801010_g_MaxHairStyle do
		--Data[i] = x801010_GetFaceStyle(sceneId,selfId,i)
		if tonumber(Data[i]) == Kind then
			x801010_NotifyTips(sceneId,selfId,"ERROR::SaveHairStyleData Fail !!!")
			return
		end
		if Data[i] == -1 then
			nullnum = nullnum + 1
		end
	end
	if nullnum == 0 then
		x801010_NotifyTips(sceneId,selfId,"Trên ngß¶i ki¬u tóc gi¾i hÕn là 10, hi®n tÕi h® th¯ng tñ ðµng là bÕn thay ði®u bÕn lßu giæ cái ki¬u tóc thÑ nh¤t ki¬u tóc!")
		Data[1] = Kind
		--return
	else
		Data[(x801010_g_MaxHairStyle + 1) - nullnum] = Kind
	end
	
	for i2 = 1,x801010_g_MaxHairStyle do
		FinData = FinData..Data[i2].."\n"
	end
	local nHandle = openfile("./XYD_DataBase/HairStyle/HS"..tostring(Guid)..".txt", "w")
	if nHandle and nil ~= nHandle then
		if FinData ~= nil and FinData ~= "" then
			write(nHandle, FinData)
		end
		closefile(nHandle)
	end
end
--**********************************
--¶ÁÈ¡·¢ÐÍÊý¾Ý[Server]
--**********************************
function x801010_GetFaceStyle(sceneId,selfId)
	x801010_CreateHairStyleData(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/HairStyle/HS"..tostring(myGuid)..".txt", "r")
	local Data = {}
	if savetxt and nil ~= savetxt then
		for i=1, x801010_g_MaxHairStyle  do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			Data[i] = tonumber(line1)
		end
		closefile(savetxt)
	else
		x801010_NotifyTips(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-000000006")
		return
	end
	return Data
end
--**********************************
--½¨Á¢Êý¾Ý¿â
--**********************************
function x801010_CreateHairStyleData(sceneId,selfId)
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local DataStr = GetHumanHairModel(sceneId,selfId).."\n"
    for i = 2,x801010_g_MaxHairStyle do
        DataStr = DataStr.."-1".."\n"
    end
	local handle = openfile("./XYD_DataBase/HairStyle/HS"..tostring(Guid)..".txt", "r")
	if handle == nil then
		local handle = openfile("./XYD_DataBase/HairStyle/HS"..tostring(Guid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end 
end
--**********************************
--µ÷Õû·¢ÐÍ-¡¾Ò×ÈÝ¸ó¡¿
--**********************************
function x801010_FinishAdjust_YRG( sceneId, selfId, nIndex)
	if nIndex == nil or nIndex < 0 then
		return
	end
	--×¢Òâ£º´Ë´¦styleidÎª´æ´¢Î»ÖÐµÄÊý¾Ý
	local nStyleIDTable = x801010_GetFaceStyle(sceneId,selfId)
	local styleId = nStyleIDTable[nIndex]
	if styleId == nil then
		return
	end
	if styleId < 0 then														
		return
	end
    if nStyleIDTable[nIndex] > 0 then
		LuaFnSetHumanHairStyleEx( sceneId, selfId, styleId )
	end	
end
--**********************************
--µ÷Õû·¢ÐÍ
--**********************************
function x801010_FinishAdjust( sceneId, selfId, styleId,nYuanBaoCheck )
	
	-- ·¢ÐÍÎ´Ñ¡ÖÐ»òÑ¡ÖÐÎÞÐ§
	if styleId < 0 then														
		x801010_NotifyTips( sceneId, selfId, "BÕn ko có lña ch÷n mu¯n thay ð±i ki¬u tóc.");
		return
	end
	
	-- µÃµ½µ÷Õû·¢ÐÍËùÐèÎïÆ·µÄid¼°ÆäÊýÁ¿
	local ItemId, ItemCount = GetChangeHairItemIdAndItemCount(styleId)
	
	-- ·µ»ØÖµ·Ç·¨
	if ItemId < 0 or ItemCount < 0 then		
		return
	end
	
	local nItemNum = LuaFnGetAvailableItemCount( sceneId, selfId, ItemId )
	local nStyleIDTable = x801010_GetFaceStyle(sceneId,selfId)
	local nIsHave = 0
	for i = 1,10 do
		if nStyleIDTable[i] == styleId then
			nIsHave = 1
		end
	end
    if nIsHave == 1 then
		local ret = LuaFnSetHumanHairStyleEx( sceneId, selfId, styleId )
		if ret == 0  then
			x801010_NotifyTips(sceneId,selfId,"Thay ð±i ki¬u tóc thành công.")
			x801010_NotifyTips(sceneId,selfId,"Nh¡c nh·: Thay ð±i ki¬u tóc sau ðó lÕi mµt l¥n næa ðång nh§p m¾i ho£c là thay ð±i Bän Ð° phía sau có th¬ có hi®u quä!")
			return
		elseif ret == 1 then
			x801010_NotifyTips(sceneId,selfId,"Vui lòng lña ch÷n mµt loÕi ki¬u tóc m¾i")
			x801010_NotifyTips(sceneId,selfId,"Nªu bÕn ðã sØa ð±i ki¬u tóc, vui lòng chuy¬n ð±i Bän Ð° ho£c mµt l¥n næa có th¬ vào trò ch½i!")
		end
		return
	end	
	
	-- ÎïÆ·ÊÇ·ñ¹»ÓÃ»òËø¶¨
	if ItemCount > nItemNum then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,ItemId,1,nYuanBaoCheck)
--		x801010_NotifyTips( sceneId, selfId, "ÄúÃ»ÓÐ·¢ÐÍÍ¼£¬»òÕß·¢ÐÍÍ¼±»Ëø¶¨.");
		return
	end
	
	-- ÎïÆ·¼ì²âÍ¨¹ý£¬ÔÙ¼ì²éÍæ¼Ò½ðÇ®
	local moneyJZ = GetMoneyJZ (sceneId, selfId)
	local money = GetMoney (sceneId, selfId)
	
	-- ÎïÆ·ºÍ½ðÇ®¼ì²â¶¼Í¨¹ý
	if (moneyJZ + money >= 50000)	then
		-- ÉèÖÃÍæ¼ÒÐÂ·¢ÐÍ[modify 2019-7-4 15:33:43 ÒýÇæÐÞÕý£¬´Ë¹ý³Ì²»ÏûºÄÎïÆ·]
		LuaFnSetHumanHairStyleEx( sceneId, selfId, styleId )
		x801010_NotifyTips( sceneId, selfId, "Thay ð±i ki¬u tóc thành công.")
		
		LuaFnDelAvailableItem(sceneId,selfId,ItemId,ItemCount) --²ÄÁÏ¿Û³ý
		LuaFnCostMoneyWithPriority( sceneId, selfId,50000) --¿ÛÇ®
		
		x801010_SaveHairStyleData(sceneId,selfId,styleId)
		--******************************************************
		x801010_InitHairStyleData(sceneId,selfId)
		DispatchUICommand(sceneId,selfId, 201810172)
	-- ½ðÇ®²»×ã
	else
		x801010_NotifyTips( sceneId, selfId, "Trên ngß¶i bÕn mang theo ti«n vàng thiªu.");
		return
	end
	
	-- ·¢ËÍÒ»ÌõËæ»úµÄ¹ã²¥ÏûÏ¢
	local message;	
	local randMessage = random(3);
		
	if randMessage == 1 then	
		message = format("#{FaXing_00}#{_INFOUSR%s}#{FaXing_01}", LuaFnGetName(sceneId, selfId));
	elseif randMessage == 2 then
		message = format("#{FaXing_02}#{_INFOUSR%s}#{FaXing_03}", LuaFnGetName(sceneId, selfId));
	else
		message = format("#{FaXing_04}#{_INFOUSR%s}#{FaXing_05}", LuaFnGetName(sceneId, selfId));
	end
		
	BroadMsgByChatPipe(sceneId, selfId, message, 4);
	
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x801010_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
