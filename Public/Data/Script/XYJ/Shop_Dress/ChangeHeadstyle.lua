--[ ´´½¨ÈË QUFEI 2007-12-15 16:40 UPDATE BugID 26242 ]
--[mofify 2019-7-4 15:46:35 XYZ QQ857904341]
--µ÷ÕûÍ·Ïñ
--½Å±¾ºÅ
x805030_g_ScriptId = 805030
--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x805030_OnEnumerate( sceneId, selfId, targetId )	
	x805030_InitHeadStyleData(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,targetId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 112730)
	return
end
--**********************************
--±äÐÔÊý¾Ý×ª»»
--2019-9-20 15:48:51 åÐÒ£×Ó
--**********************************
function x805030_OnChangeSex(sceneId,selfId)
	local DataStr = LuaFnGetPlayerHeadImage(sceneId,selfId).."\n"
    for i = 2,10 do
        DataStr = DataStr.."0".."\n"
    end
	local handle = openfile("./XYD_DataBase/HeadStyle/HDS"..tostring(Guid)..".txt", "wb")
	if nil ~= handle  then
		write(handle,tostring(DataStr))
		closefile(handle)
	end
end
--**********************************
--Í·ÏñÊý¾Ý³õÊ¼»¯
--**********************************
function x805030_InitHeadStyleData(sceneId,selfId)
	local nStyleIDTable = x805030_GetFaceStyle(sceneId,selfId)
	local nNum = 0
	for i = 1,10 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,52 + i,nStyleIDTable[i])
		if nStyleIDTable[i] ~=0 then
			nNum = nNum + 1
		end
	end
	LuaFnUpdateMissionDataToClient(sceneId,selfId,63,nNum)
end
--**********************************
--Ò×ÈÝ¸óÍ·Ïñ¸ü»»
--**********************************
function x805030_FinishAdjust_YRG(sceneId,selfId,nIndex)
	if nIndex == nil or nIndex < 0 then
		return
	end
	local nStyleIDTable = x805030_GetFaceStyle(sceneId,selfId)
	local styleId = nStyleIDTable[nIndex]
	if styleId == nil or styleId < 0 then														
		--x805030_NotifyTip( sceneId, selfId, "ÄúÃ»ÓÐÑ¡ÔñÏëÒª¸ü»»µÄÍ·Ïñ¡£");
		return
	end	
    if styleId ~= nil and nStyleIDTable[nIndex] > 0 then
		ChangePlayerHeadImage( sceneId, selfId, styleId )
	end	
	DispatchUICommand(sceneId,selfId, 1000000026)
end
--**********************************
--´æ´¢Í·ÏñÊý¾Ý
--**********************************
function x805030_SaveHeadStyleData(sceneId,selfId,Kind)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local Data = x805030_GetFaceStyle(sceneId,selfId)
	local nullnum = 0
	local FinData = ""
    for i=1,10 do
		if tonumber(Data[i]) == Kind then --ÕâÀïÅÐ¶ÏÊÇ·ñÊÇÍ¬Ò»¸öÍ·Ïñ£¬ÎÒÕâÀïÈ¡ÏûÅÐ¶Ï BY Ò×Çà 2021-2-2 23:18:41 [BUG 127]
			x805030_NotifyTip(sceneId,selfId,"ERROR::SaveHairStyleData Fail !!!")
			--return  
		end
		if Data[i] == 0 then
			nullnum = nullnum + 1
		end
	end
	if nullnum == 0 then
		x805030_NotifyTip(sceneId,selfId,"Trên ngß¶i hình ðÕi di®n gi¾i hÕn là 10, hi®n tÕi h® th¯ng tñ ðµng là bÕn thay ði®u bÕn lßu giæ cái hình ðÕi di®n thÑ nh¤t!")
		Data[1] = Kind
		--return
	else
		Data[(10 + 1) - nullnum] = Kind
	end
	
	for i2 = 1,10 do
		FinData = FinData..Data[i2].."\n"
	end
	local nHandle = openfile("./XYD_DataBase/HeadStyle/HDS"..tostring(Guid)..".txt", "w")
	if nHandle and nil ~= nHandle then
		if FinData ~= nil and FinData ~= "" then
			write(nHandle, FinData)
		end
		closefile(nHandle)
	end
end
--**********************************
--¶ÁÈ¡Í·ÏñÊý¾Ý[Server]
--**********************************
function x805030_GetFaceStyle(sceneId,selfId)
	local nGuid = LuaFnGetGUID(sceneId, selfId);
	local nHand = openfile("./XYD_DataBase/HeadStyle/HDS"..tostring(nGuid)..".txt", "r")
	local Data = {}
	if nHand and nil ~= nHand then
		for i = 1,10 do
			local nLineData = read(nHand, "*l")  --R
			if nLineData == nil then
				break
			end
			Data[i] = tonumber(nLineData)
		end
		closefile(nHand)
	else
		for i = 1,10 do
			Data[i] = 0
		end
		Data[1] = LuaFnGetPlayerHeadImage(sceneId,selfId)
	end
	return Data
end

--**********************************
--µ÷ÕûÍ·Ïñ
--**********************************
function x805030_FinishAdjust( sceneId, selfId, styleId,nYuanBaoCheck )
	if nYuanBaoCheck == nil then
		x805030_NotifyTip(sceneId,selfId,"ERROR:ID-1")
		return
	end
	if nYuanBaoCheck ~= 0 and nYuanBaoCheck ~= 1 then
		x805030_NotifyTip(sceneId,selfId,"ERROR:ID-2")
		return
	end
	if styleId <= 0 then														
		x805030_NotifyTip( sceneId, selfId, "#{INTERHEAD_XML_004}" )
		return		
	end
	local ItemId, ItemCount = GetChangeHeadInfo(styleId)
	if ItemId < 0 or ItemCount < 0 then
		x805030_NotifyTip(sceneId,selfId,"ERROR:ID-3")
		return
	end
	local nItemNum = LuaFnGetAvailableItemCount( sceneId, selfId, ItemId )
	--=================================
	local Data = x805030_GetFaceStyle(sceneId,selfId)
	local nIsHave = 0
	for i = 1,10 do
		if Data[i] == styleId then
			nIsHave = 1
		end
	end
	if nIsHave == 1 then --Õâ¸ö·¢ÐÍ´æÔÚ
		local ret = ChangePlayerHeadImage( sceneId, selfId, styleId )	
		if ret == 0  then
			x805030_NotifyTip(sceneId,selfId,"Thay ð±i hình ðÕi di®n thành công.")
			return
		elseif ret == 1 then
			x805030_NotifyTip(sceneId,selfId,"Vui lòng lña ch÷n mµt loÕi hình ðÕi di®n m¾i")
		end
		return
	end
	if ItemCount > nItemNum then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,ItemId,1,nYuanBaoCheck)
--		x805030_NotifyTip( sceneId, selfId, "#{INTERHEAD_XML_005}" )
		return
	end
	local moneyJZ = GetMoneyJZ (sceneId, selfId);
	local money = GetMoney (sceneId, selfId);
	if (moneyJZ + money >= 50000)	then
		-- ÉèÖÃÍæ¼ÒÐÂÍ·Ïñ[modify 2019-7-4 15:46:03 ÒýÇæÐÞÕý£¬´Ë´¦²»»á¿Û³ýÎïÆ·]
		local ret = ChangePlayerHeadImage( sceneId, selfId, styleId )	
		if ret == 0  then																--³É¹¦
			x805030_NotifyTip( sceneId, selfId, "#{INTERHEAD_XML_010}" )		
			x805030_SaveHeadStyleData(sceneId,selfId,styleId)
			x805030_InitHeadStyleData(sceneId,selfId)
			DispatchUICommand(sceneId,selfId, 2019051903)
			LuaFnDelAvailableItem(sceneId,selfId,ItemId,ItemCount) --²ÄÁÏ¿Û³ý
			LuaFnCostMoneyWithPriority( sceneId, selfId,50000) --¿ÛÇ®
		-- ÒÔÏÂÎª²Ù×÷Ê§°ÜÊ±µÄ²¿·Ö´íÎóÐÅÏ¢
		elseif ret == 1 then														--ËùÑ¡µÄÍ·ÏñÓëÍæ¼Òµ±Ç°µÄÍ·ÏñÒ»ÖÂ
			x805030_NotifyTip( sceneId, selfId, "#{INTERHEAD_XML_009}" )				
			return
		elseif ret == 3 then														--Ã»ÓÐÐèÒªÏûºÄµÄÎïÆ·»ò¸ÃÎïÆ·±»Ëø¶¨
			x805030_NotifyTip( sceneId, selfId, "#{INTERHEAD_XML_005}" )				
			return
		else
			return
		end
	
	-- ½ðÇ®²»×ã	
	else
		x805030_NotifyTip( sceneId, selfId, "#{INTERHEAD_XML_006}" )						
		return
	end
	-- ·¢²¼¹«¸æ
	local message;
	if random(2) == 1 then
		message = format("#W#{_INFOUSR%s}#{INTERHEAD_XML_007}", LuaFnGetName(sceneId, selfId));
	else
		message = format("#W#{INTERHEAD_XML_011}#{_INFOUSR%s}#{INTERHEAD_XML_012}", LuaFnGetName(sceneId, selfId));
	end
	BroadMsgByChatPipe(sceneId, selfId, message, 4);
	-- ¼ÇÂ¼³É¹¦ÐÞ¸ÄÍ·ÏñµÄÍæ¼ÒÈÕÖ¾
	AuditChangeHead( sceneId, selfId, styleId )
end

--**********************************
-- ÆÁÄ»ÉÏµÄÐÑÄ¿ÌáÊ¾
--**********************************
function x805030_NotifyTip( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
