--build 2019-8-13 17:32:52 åÐÒ£×Ó
--µ÷ÕûÍ·Ïñ¿ò
--½Å±¾ºÅ
x892425_g_ScriptId = 892425
--"./XYD_DataBase/HeadFrame/HF"..GUID..".txt"
--**********************************
-- Í·Ïñ¿òÉ¾³ý
--**********************************
function x892425_DelHeadFrame(sceneId,selfId,nId)
	--ÏÈ¿´¿´ÊÇ²»ÊÇÒ»ÑùµÄ
	local nNowHeadFrame = GetMissionData(sceneId,selfId,HEAD_IMAGE)
	if nNowHeadFrame == nId then
		x892425_NotifyTip(sceneId,selfId,"#{TXKS_170208_25}")
		return
	end
	--¿´¿´ÊÇ²»ÊÇM£c ð¸nhµÄ
	if nId == 1 then
		x892425_NotifyTip(sceneId,selfId,"#{TXKS_170208_45}")
		return
	end
	--
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local nIndex = 0
	for i = 1,10 do
		if nIndexData[i] == nId then
			nIndex = i
			break;
		end
	end
	if nIndex ~= 0 then
		nIndexData[nIndex] = 0
		nIndexTime[nIndex] = 0
		x892425_SetHeadFrame(sceneId,selfId,nIndexData,nIndexTime)
		x892425_NotifyTip(sceneId,selfId,"#{TXKS_170208_34}")
		local nIndexDataStr,nIndexTimeStr = "",""
		for i = 1,10 do
			nIndexDataStr = nIndexDataStr..nIndexData[i]..","
			nIndexTimeStr = nIndexTimeStr..LuaFnDayTime2DateTime(sceneId,selfId,tonumber(nIndexTime[i]))..","
		end
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,nIndexDataStr);
			UICommand_AddString(sceneId,nIndexTimeStr);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,1000000090)--Ë¢ÐÂÑ¡Ôñ½çÃæ
	else
		x892425_NotifyTip(sceneId,selfId,"#{TXKS_170208_36}")
		return
	end
end
--**********************************
-- Í·Ïñ¿ò¸ü»»--Ò×ÈÝ¸ó
--**********************************
function x892425_FinishAdjust_YRG(sceneId,selfId,nIndex)
	if nIndex == nil then
		return
	end
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	if nIndexData[nIndex] == nil then
		return
	end
	local nNowHeadFrame = GetMissionData(sceneId,selfId,HEAD_IMAGE)
	if nNowHeadFrame == nIndexData[nIndex] then
		return
	end
	SetMissionData(sceneId,selfId,HEAD_IMAGE,nIndexData[nIndex])
	DispatchUICommand(sceneId,selfId, 201810121)
end
--**********************************
-- Í·Ïñ¿ò¸ü»»
--**********************************
function x892425_ChangeHeadFrame(sceneId,selfId,nId,null)
	--ÏÈ¿´¿´ÊÇ²»ÊÇÒ»ÑùµÄ
	local nNowHeadFrame = GetMissionData(sceneId,selfId,HEAD_IMAGE)
	if nNowHeadFrame == nId then
		x892425_NotifyTip(sceneId,selfId,"#{TXKS_170208_22}")
		return
	end
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local isHave = 0
	for i = 1,10 do
		if nIndexData[i] == nId then
			isHave = 1
			break;
		end
	end
	if isHave == 1 then
		local _,_,_,nFrameName = Lua_GetHeadFrameData(nId)
		x892425_NotifyTip(sceneId,selfId,"BÕn thành công thay ð±i khung hình ðÕi di®n:"..nFrameName)
		SetMissionData(sceneId,selfId,HEAD_IMAGE,nId)
		DispatchUICommand(sceneId,selfId, 201810121)
	end
end
--**********************************
-- Í·Ïñ¿òÐø·Ñ
--**********************************
function x892425_ExtendHeadFrame(sceneId,selfId,nId,nItemPos)
	if nItemPos == nil or nItemPos == -1 then
		return
	end
	--ºË¶Ô¼¤»îÎïÆ·ÐÅÏ¢
	local nItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId,nItemPos)
	--¿´¿´ÊÇ²»ÊÇËø¶¨ÁË
	if LuaFnIsItemLocked(sceneId, selfId, nItemPos) ~= 0 then
		x892425_NotifyTip( sceneId, selfId, "Cüa bÕn"..GetItemName(sceneId,nItemID).."Ðã b¸ khóa." )
	    return
	end
	local ret,nCanUseTime,nExpiryDate = Lua_GetHeadFrameTimeFromTable(sceneId,selfId,nItemID)
	if ret < 1 then
		x892425_NotifyTip( sceneId, selfId, "#{TXKS_170208_47}" )
	    return
	end
	--¿´¿´ÊÇ²»ÊÇ¶ÔÓ¦
	if ret ~= nId then
		x892425_NotifyTip( sceneId, selfId, "#{TXKS_170208_49}" )
	    return
	end
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local nIndex = 0
	for i = 1,10 do
		if nIndexData[i] == nId then
			nIndex = i
			break;
		end
	end
	local nFinTime = 0
	if nIndex ~= 0 then
		--Ê±¼ä¼ì²â
		if nCanUseTime == -1 then
			--ÓÀ¾Ã
			nFinTime = -1
		else
			nFinTime = getNewDate(sceneId,nIndexTime[nIndex],floor(nCanUseTime/24));
		end
	end
	nIndexTime[nIndex] = nFinTime
	--¿ÛµÀ¾ß
	LuaFnEraseItem(sceneId,selfId,nItemPos)
	--´¢´æÊý¾Ý
	x892425_SetHeadFrame(sceneId,selfId,nIndexData,nIndexTime)
	--Ñ¡Ôñ½çÃæË¢ÐÂ
	local nIndexDataStr,nIndexTimeStr = "",""
	for i = 1,10 do
		nIndexDataStr = nIndexDataStr..nIndexData[i]..","
		nIndexTimeStr = nIndexTimeStr..LuaFnDayTime2DateTime(sceneId,selfId,tonumber(nIndexTime[i]))..","
	end
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,nIndexDataStr);
		UICommand_AddString(sceneId,nIndexTimeStr);
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000090)--Ë¢ÐÂÑ¡Ôñ½çÃæ
end
--**********************************
-- Í·Ïñ¿òÊ±¼ä¼ì²â
--**********************************
function x892425_CheckHeadFrameDate(sceneId,selfId)
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local nNowHeadFrame = GetMissionData(sceneId,selfId,HEAD_IMAGE)
	local nHave = 0
	local nIsDelete = 0 
	for i = 1,10 do
		if nIndexData[i] ~= 0 then
			if nIndexTime[i] ~= 0 and nIndexTime[i] ~= -1 then
				local nToday = LuaFnDayTime2DateTime(sceneId,selfId,GetDayTime());
				local nSaveday = LuaFnDayTime2DateTime(sceneId,selfId,nIndexTime[i]);
				if nSaveday < nToday then
					if nNowHeadFrame == nIndexData[i] then
						SetMissionData(sceneId,selfId,HEAD_IMAGE,1)
					end
					nIsDelete = nIndexData[i]
					nIndexTime[i] = 0
					nIndexData[i] = 0
					--·¢ÓÊ¼þ
					local _,_,_,nFrameName = Lua_GetHeadFrameData(nIsDelete)
					LuaFnSendSystemMail(sceneId,GetName(sceneId,selfId),"    Ç×°®µÄÍæ¼Ò£¬ÓÉÓÚCüa bÕn#YÍ·Ïñ¿ò:"..nFrameName.."#{TXKS_170208_55}");
				end
			end
		end
	end
	if nIsDelete ~= 0 then
		--´¢´æÊý¾Ý	
		x892425_SetHeadFrame(sceneId,selfId,nIndexData,nIndexTime)
	end
end
--**********************************
-- ´ò¿ªÐø·Ñ½çÃæ
--**********************************
function x892425_OpenExtendHeadFrame(sceneId,selfId,nId)
	
end
--**********************************
-- ¼¤»îÍ·Ïñ¿ò
-- ×¢Òâ£¬ÕâÀïÖ»ÄÜ¼¤»î£¬²»ÄÜ×öÐø·Ñ²Ù×÷
--**********************************
function x892425_ActiveHeadFrame(sceneId,selfId,nId,nItemPos)
	if nItemPos == nil or nItemPos == -1 then
		return
	end
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local isHave,nActivedNum = 0,0
	for i = 1,10 do
		if nIndexData[i] == nId then
			isHave = 1
		end
		if nIndexData[i] ~= 0 then
			nActivedNum = nActivedNum + 1
		end
	end
	if isHave == 1 then
		local _,_,_,nFrameName = Lua_GetHeadFrameData(nId)
		x892425_NotifyTip(sceneId,selfId,"BÕn ðã có ðßþc khung hình ðÕi di®n:"..nFrameName..",Không th¬ kích hoÕt lÕi, vui lòng tøc phí ho£c xóa!")
		return
	end
	--¿´¿´ÊÇ²»ÊÇµ½ÉÏÏÞÁË
	if nActivedNum >= 10 then
		x892425_NotifyTip( sceneId, selfId, "#{TXKS_170208_17}" )
	    return
	end
	--ÆäËûÐÅÏ¢ºË¶Ô
	local _,_,_,nFrameName,_,nCostMoney = Lua_GetHeadFrameData(nId)
	if GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId) < nCostMoney then
		x892425_NotifyTip( sceneId, selfId, "#{TXKS_170208_19}" )
	    return
	end
	--ºË¶Ô¼¤»îÎïÆ·ÐÅÏ¢
	local nItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId,nItemPos)
	--¿´¿´ÊÇ²»ÊÇËø¶¨ÁË
	if LuaFnIsItemLocked(sceneId, selfId, nItemPos) ~= 0 then
		x892425_NotifyTip( sceneId, selfId, "Cüa bÕn"..GetItemName(sceneId,nItemID).."Ðã b¸ khóa." )
	    return
	end
	local ret,nCanUseTime,nExpiryDate = Lua_GetHeadFrameTimeFromTable(sceneId,selfId,nItemID)
	if ret < 1 then
		x892425_NotifyTip( sceneId, selfId, "#{TXKS_170208_47}" )
	    return
	end
	--¿´¿´ÊÇ²»ÊÇ¶ÔÓ¦
	if ret ~= nId then
		x892425_NotifyTip( sceneId, selfId, "#{TXKS_170208_49}" )
	    return
	end
	--Ê±¼ä¼ì²â
	local nFinTime = 0
	if nCanUseTime == -1 then
		--ÓÀ¾Ã
		nFinTime = -1
	else
		nFinTime = getNewDate(sceneId,GetDayTime(),floor(nCanUseTime/24));
	end
	for i = 1,10 do
		if nIndexData[i] == 0 then
			nIndexData[i] = nId
			nIndexTime[i] = nFinTime
			break;
		end
	end
	--¿ÛÇ®
	LuaFnCostMoneyWithPriority( sceneId, selfId, nCostMoney)
	--¿ÛµÀ¾ß
	LuaFnEraseItem(sceneId,selfId,nItemPos)
	--´¢´æÊý¾Ý
	x892425_SetHeadFrame(sceneId,selfId,nIndexData,nIndexTime)
	x892425_NotifyTip( sceneId, selfId, "BÕn thành công kích hoÕt và thay ð±i khung hình ðÕi di®n:"..nFrameName )
	SetMissionData(sceneId,selfId,HEAD_IMAGE,nId)
	DispatchUICommand(sceneId,selfId, 201810121)
	--Ñ¡Ôñ½çÃæË¢ÐÂ
	local nIndexDataStr,nIndexTimeStr = "",""
	for i = 1,10 do
		nIndexDataStr = nIndexDataStr..nIndexData[i]..","
		nIndexTimeStr = nIndexTimeStr..LuaFnDayTime2DateTime(sceneId,selfId,tonumber(nIndexTime[i]))..","
	end
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,nIndexDataStr);
		UICommand_AddString(sceneId,nIndexTimeStr);
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000090)--Ë¢ÐÂÑ¡Ôñ½çÃæ
	--À´¸ö´ó¹«¸æ
	AddGlobalCountNews( sceneId,format("#HNgß¶i ch½i #{_INFOUSR%s} thay ð±i m¾i khung hình ðÕi di®n, cä ngß¶i ð«u phong cách!",GetName(sceneId,selfId)))
end
--**********************************
-- Í·Ïñ¿ò½çÃæ´ò¿ª
--**********************************
function x892425_OpenSelectHeadFrame(sceneId,selfId,targetId)
	if GetLevel(sceneId,selfId) < 10 then
		x892425_NotifyTip(sceneId,selfId,"#{TXKS_170208_16}")
		return
	end
	
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local nIndexDataStr,nIndexTimeStr = "",""
	for i = 1,10 do
		nIndexDataStr = nIndexDataStr..nIndexData[i]..","
		nIndexTimeStr = nIndexTimeStr..LuaFnDayTime2DateTime(sceneId,selfId,tonumber(nIndexTime[i]))..","
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,targetId);
		UICommand_AddString(sceneId,nIndexDataStr);
		UICommand_AddString(sceneId,nIndexTimeStr);
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201702171)
end
end
--**********************************
-- Í·Ïñ¿ò½çÃæ--Ò×ÈÝ¸ó
--**********************************
function x892425_OpenSelectHeadFrame_YRG(sceneId,selfId)
	local nIndexData,nIndexTime = x892425_GetHeadFrame(sceneId,selfId)
	local nIndexDataStr,nIndexTimeStr = "",""
	for i = 1,10 do
		nIndexDataStr = nIndexDataStr..nIndexData[i]..","
		nIndexTimeStr = nIndexTimeStr..LuaFnDayTime2DateTime(sceneId,selfId,tonumber(nIndexTime[i]))..","
	end
	return nIndexDataStr,nIndexTimeStr
end
--**********************************
-- Í·Ïñ¿òÊý¾Ý´æ´¢
--**********************************
function x892425_SetHeadFrame(sceneId,selfId,nIndexData,nIndexTime)
	local nGuid = LuaFnGetGUID(sceneId,selfId)
	local nFinData = ""
	for i = 1,10 do
		nFinData = nFinData..tostring(nIndexData[i]).."\t"..tostring(nIndexTime[i]).."\n"
	end
	local handle = openfile("./XYD_DataBase/HeadFrame/HF"..tostring(nGuid)..".txt", "w")
	if handle and nil ~= handle then
		if nFinData == nil or nFinData == "" then
			return
		end
		write(handle, nFinData)
		closefile(handle);
	end
	return
end
--**********************************
-- Í·Ïñ¿òÊý¾Ý¿â»ñÈ¡
--**********************************
function x892425_GetHeadFrame(sceneId,selfId)
	local nGuid = LuaFnGetGUID(sceneId,selfId)
	local handle = openfile("./XYD_DataBase/HeadFrame/HF"..tostring(nGuid)..".txt", "r")
	local nIndexData,nIndexTime = {},{}
	if handle and nil ~= handle then
		for i = 1,10 do
			local nData = read(handle, "*l")
			if nData == nil then
				break
			end
			local pos1,pos2,ItemIndex,ItemTime = strfind(nData,"(.*)\t(.*)")
			if pos1 ~= nil and pos2 ~= nil then
				nIndexData[i] = tonumber(ItemIndex);
				nIndexTime[i] = tonumber(ItemTime);
			else
				nIndexData[i] = 0;
				nIndexTime[i] = 0;
			end
		end
		closefile(handle)
	else
		nIndexData[1] = 1;
		nIndexTime[1] = 0;
		for i = 2,10 do
			nIndexData[i] = 0;
			nIndexTime[i] = 0;
		end
	end
	return nIndexData,nIndexTime
end
--**********************************
-- ÆÁÄ»ÉÏµÄÐÑÄ¿ÌáÊ¾
--**********************************
function x892425_NotifyTip( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

function Lua_GetHeadFrameData(nIndex)
	local nFrameData = {
		{"M£c ð¸nh",-1,0,"#YM£c ð¸nh ðÕt ðßþc","CharHeadFrame1_DefaultPlayer","CharHeadFrame1_DefaultTarget",-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"ta là næ th¥n",-1,0,"#Yta là næ th¥n  ph¥n thß·ng hoÕt ðµng khung änh","CharHeadFrame1_GirlPlayer","CharHeadFrame1_GirlTarget",-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Long Ð¢ng HÕ Thiên",39921205,50000,"#Yð¥y nåm ngày l­ kÖ ni®m khung änh","CharHeadFrame1_1_Player","CharHeadFrame1_1_Target",38010001,168,-1,38010002,360,-1,38010003,720,-1,38010004,2160,-1,38010005,-1,-1,38010007,-1,-1,38010008,-1},
		{"C¦m Ðình Tú Các",39921214,50000,"#YquÏnh lâu Hoa phü bäng ð® nh¤t danh","CharHeadFrame1_2_Player","CharHeadFrame1_2_Target",38010006,168,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Ngân Tiêu Thß¾c Vû",39921250,50000,"#YL­ tình nhân kÖ ni®m khung änh","CharHeadFrame1_9","CharHeadFrame1_10",38010012,720,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Tuy®t Tr§n Nhung Ngû",39921257,50000,"#Ynåm 2017 toàn c¥u tranh bá tái 32 cß¶ng","CharHeadFrame2_ZBS2017_5Player","CharHeadFrame2_ZBS2017_5Target",38010017,4320,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Bách Chiªn Tiên Phong",39921256,50000,"#Ynåm 2017 toàn c¥u tranh bá tái tÑ cß¶ng","CharHeadFrame2_ZBS2017_4Player","CharHeadFrame2_ZBS2017_4Target",38010016,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Siêu Phàm Chiªn Læ",39921255,50000,"#Ynåm 2017 toàn c¥u tranh bá mùa quân","CharHeadFrame1_ZBS2017_3Player","CharHeadFrame1_ZBS2017_3Target",38010015,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Cái Thª Hùng Binh",39921254,50000,"#Ynåm 2017 toàn c¥u tranh bá Tái Á quân","CharHeadFrame1_ZBS2017_2Player","CharHeadFrame1_ZBS2017_2Target",38010014,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Vô Song Thiên Ðoàn",39921253,50000,"#Ynåm 2017 toàn c¥u tranh bá tái quán quân","CharHeadFrame1_ZBS2017_1Player","CharHeadFrame1_ZBS2017_1Target",38010013,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Ký ºc Giáng Sinh",39921314,50000,"#Yl­ Giáng Sinh kÖ ni®m khung änh","CharHeadFrame2_SDTX2017_Player","CharHeadFrame2_SDTX2017_Target",38010018,168,-1,38010019,360,-1,38010020,720,-1,38010021,2160,-1,38010022,-1,-1,38010023,720,-1,-1,-1},
		{"Phúc Thøy Tri®u Tß¶ng",39921331,50000,"#Ytªt kÖ ni®m khung änh","CharHeadFrame2_CJTX2017_Player","CharHeadFrame2_CJTX2017_Target",38010024,720,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Hoa Gian Nh¸ Ý",39921333,50000,"#YL­ Tình Nhân kÖ ni®m khung änh","CharHeadFrame2_QRJ2017_Player","CharHeadFrame2_QRJ2017_Target",38010025,720,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Hoa DÕng Bäo B¯i",39921409,50000,"#Ythiên hÕ hµi võ tái sñ bäo b¯i ph¥n thß·ng hoÕt ðµng","CharHeadFrame2_TXHWBB2018_Player","CharHeadFrame2_TXHWBB2018_Target",38010026,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Bách Luy®n Tinh Anh",39921410,50000,"#Ynåm 2018 thiên hÕ hµi võ 32 cß¶ng","CharHeadFrame3_TXHW201805_Player","CharHeadFrame3_TXHW201805_Target",38010027,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Thiên Kiêu Kì Minh",39921411,50000,"#Ynåm 2018 thiên hÕ hµi võ thÑ b¯n danh","CharHeadFrame3_TXHW201804_Player","CharHeadFrame3_TXHW201804_Target",38010028,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"H± Bí Kiêu Doanh",39921412,50000,"#Ynåm 2018 thiên hÕ hµi võ ð® tam danh","CharHeadFrame3_TXHW201803_Player","CharHeadFrame3_TXHW201803_Target",38010029,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Thiªt Huyªt Tung Ðµi",39921413,50000,"#Ynåm 2018 thiên hÕ hµi võ thÑ hai danh","CharHeadFrame2_TXHW201802_Player","CharHeadFrame2_TXHW201802_Target",38010030,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Th¥n Sách Thiên Quân",39921414,50000,"#Ynåm 2018 thiên hÕ hµi võ ð® nh¤t danh","CharHeadFrame2_TXHW201801_Player","CharHeadFrame2_TXHW201801_Target",38010031,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Tuy®t Tr§n Nhung Ngû",39921480,50000,"#Ynåm 2018 toàn c¥u tranh bá tái 32 cß¶ng","CharHeadFrame3_ZBS201805_Player","CharHeadFrame3_ZBS201805_Target",38010032,4320,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Bách Chiªn Tiên Phong",39921481,50000,"#Ynåm 2018 toàn c¥u tranh bá tái tÑ cß¶ng","CharHeadFrame3_ZBS201804_Player","CharHeadFrame3_ZBS201804_Target",38010033,8760,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Siêu Phàm Chiªn Læ",39921482,50000,"#Ynåm 2018 toàn c¥u tranh bá mùa quân","CharHeadFrame3_ZBS201803_Player","CharHeadFrame3_ZBS201803_Target",38010034,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Cái Thª Hùng Binh",39921483,50000,"#Ynåm 2018 toàn c¥u tranh bá Tái Á quân","CharHeadFrame3_ZBS201802_Player","CharHeadFrame3_ZBS201802_Target",38010035,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		{"Vô Song Thiên Ðoàn",39921484,50000,"#Ynåm 2018 toàn c¥u tranh bá tái quán quân","CharHeadFrame3_ZBS201801_Player","CharHeadFrame3_ZBS201801_Target",38010036,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
	}
	local nId,nImg,nImgTarget,nFrameName,nDisplayItem,nCostMoney,nGetInfo,nIconFile = 0,"","","",0,0,"",""
	if nFrameData[nIndex] ~= nil then
		nId = nIndex
		nImg = nFrameData[nIndex][5]
		nImgTarget = nFrameData[nIndex][6]
		nFrameName = nFrameData[nIndex][1]
		nDisplayItem = nFrameData[nIndex][7]
--		nDisplayItem = nFrameData[nIndex][2]
		nCostMoney = nFrameData[nIndex][3]
		nGetInfo = nFrameData[nIndex][4]
		nIconFile = nImg
	end
	return nImg,nImgTarget,nId,nFrameName,nDisplayItem,nCostMoney,nGetInfo,nIconFile
end

function Lua_GetHeadFrameTimeFromTable(sceneId,selfId,nItemID)
	local nFrameItem = {
		[38010001] = {168,3},
		[38010006] = {168,4},
		[38010012] = {720,5},
		[38010017] = {4320,6},
		[38010016] = {8760,7},
		[38010015] = {-1,8},
		[38010014] = {-1,9},
		[38010013] = {-1,10},
		[38010018] = {168,11},
		[38010024] = {720,12},
		[38010025] = {720,13},
		[38010026] = {-1,14},
		[38010027] = {8760,15},
		[38010028] = {8760,16},
		[38010029] = {8760,17},
		[38010030] = {8760,18},
		[38010031] = {8760,19},
		[38010032] = {4320,20},
		[38010033] = {8760,21},
		[38010034] = {-1,22},
		[38010035] = {-1,23},
		[38010036] = {-1,24},
		[38010002] = {360,3},
		[38010003] = {720,3},
		[38010004] = {2160,3},
		[38010005] = {-1,3},
		[38010007] = {-1,3},
		[38010008] = {-1,3},
		[38010019] = {360,11},
		[38010020] = {720,11},
		[38010021] = {2160,11},
		[38010022] = {-1,11},
		[38010023] = {720,11},

	}
	local ret,nCanUseTime,nExpiryDate = 0,0,0
	if nFrameItem[nItemID] ~= nil then
		ret = nFrameItem[nItemID][2]
		nCanUseTime = nFrameItem[nItemID][1]
		if nCanUseTime < 1 then
			nExpiryDate = -1
		else
			nExpiryDate = LuaFnDayTime2DateTime(sceneId,selfId,getNewDate(GetDayTime(),floor(nCanUseTime/24)));
		end
	end
	return ret,nCanUseTime,nExpiryDate
end
