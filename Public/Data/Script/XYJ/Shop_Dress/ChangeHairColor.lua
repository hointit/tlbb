--**********************************
--Ò×ÈÝ¸ó
--Author£ºSunyan
--QQ£º857904341
--**********************************
--½Å±¾ºÅ
x801011_g_ScriptId = 801011

--µ÷Õû·¢É«UI 22

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x801011_OnEnumerate(sceneId,selfId,targetId )
	x801011_OpenLayout(sceneId,selfId,targetId)
	return
end
function x801011_DelHairColor(sceneId,selfId)
    
end
--**********************************
--´ò¿ª½çÃæ
--**********************************
function x801011_OpenLayout(sceneId,selfId,targetId)
	x801011_InitHairColor(sceneId,selfId)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,targetId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,20181011)
	return
end
--**********************************
--»ñÈ¡·¢É«Êý¾Ý_OGRE
--**********************************
function x801011_GetHairColorRGB(sceneId,selfId,nOgreColor)
	local nRed,nBlue,nGreen = 0,0,0
	for i = 1,10 do
		local nHairColor = x801011_ReadHairColor(sceneId,selfId,i)
		if nHairColor[4] == nOgreColor then
			nRed = nHairColor[1]
			nBlue = nHairColor[2]
			nGreen = nHairColor[3]
			break
		end
	end
	return nRed,nBlue,nGreen
end
--**********************************
--³õÊ¼»¯·¢É«Êý¾Ý
--**********************************
function x801011_InitHairColor(sceneId,selfId)
	local nMDIndex = {
		{11,12,13},
		{14,15,16},
		{17,18,19},
		{20,21,22},
		{23,24,25},
		{26,27,28},
		{29,30,31},
		{32,33,34},
		{35,36,37},
		{38,39,40},
	}
	x801011_CreateDataGroup(sceneId,selfId)
	local nHandle = openfile("./XYD_DataBase/HairColor/HC"..tostring(LuaFnGetGUID(sceneId, selfId))..".txt", "r")
	local Number = 1;--Ä¬ÈÏ·¢É«ÎªºÚ
	if nHandle and nil ~= nHandle then
		for i = 1, 10  do
			local line1 = read(nHandle, "*l")  --R
			if line1 == nil then
				break
			end
			
			local line2 = read(nHandle, "*l")  --G
			if line2 == nil then
				break
			end
			
			local line3 = read(nHandle, "*l")  --B
			if line2 == nil then
				break
			end
			
			local line4 = read(nHandle, "*l")  --O
			if line4 == nil then
				break
			end	
			if tonumber(line4) ~= 0 then
				Number = Number + 1
			end
			LuaFnUpdateMissionDataToClient(sceneId,selfId,nMDIndex[i][1],tonumber(line1));
			LuaFnUpdateMissionDataToClient(sceneId,selfId,nMDIndex[i][2],tonumber(line2));
			LuaFnUpdateMissionDataToClient(sceneId,selfId,nMDIndex[i][3],tonumber(line3));
		end
		closefile(nHandle)
		LuaFnUpdateMissionDataToClient(sceneId,selfId,41,Number)
	else
		x801011_NotifyTips(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-COLOR-SHOPDRESS")
		return
	end
end
--**********************************
--¶ÁÈ¡·¢É«Êý¾Ý[Server]
--**********************************
function x801011_ReadHairColor(sceneId,selfId,nIndex)
	x801011_CreateDataGroup(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/HairColor/HC"..tostring(myGuid)..".txt", "r")
	local Data = {}
	if savetxt and nil ~= savetxt then
		for i=1, 10  do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			
			local line2=read(savetxt, "*l")  --G
			if line2==nil then
				break
			end
			
			local line3=read(savetxt, "*l")  --B
			if line2==nil then
				break
			end
			
			local line4=read(savetxt, "*l")  --O
			if line4==nil then
				break
			end	
			Data[i] = {tonumber(line1),tonumber(line2),tonumber(line3),tonumber(line4)}
		end
		closefile(savetxt)
	else
		x801011_NotifyTips(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-000000001")
		return
	end
	return Data[nIndex]
end

--**********************************
--´æ´¢·¢É«Êý¾Ý
--**********************************
function x801011_SaveHairColor(sceneId,selfId,Red,Green,Blue,OgreColor)
	x801011_CreateDataGroup(sceneId,selfId)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local Data = {{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0},{0,0,0,0}}
	local Line = 0
	local FinData = ""
    for i=1,10 do
		Data[i]=x801011_ReadHairColor(sceneId,selfId,i)
		local nullnum = 0
		for i2 =1,4 do
			if Data[i][i2]==0 then
				nullnum = nullnum + 1
			end
		end
		if nullnum == 4 and Line ==0 then
			Data[i]={Red,Green,Blue,OgreColor}
			Line = Line + 1
		end
	end
	if Line == 0 then
		x801011_NotifyTips(sceneId,selfId,"Trên ngß¶i màu tóc gi¾i hÕn là 10, hi®n tÕi h® th¯ng tñ ðµng là bÕn thay ði®u bÕn lßu giæ cái màu tóc thÑ nh¤t!")
		Data[1] = {Red,Green,Blue,OgreColor}
		return
	end
	for i3 = 1,10 do
		for i4 = 1,4 do
			FinData = FinData..Data[i3][i4].."\n"
		end
		--FinData = FinData..Data[i3].."\n"
	end
	local nHandle = openfile("./XYD_DataBase/HairColor/HC"..tostring(Guid)..".txt", "w")
	if nHandle and nil ~= nHandle then
		if FinData ~= nil and FinData ~= "" then
			write(nHandle, FinData)
		end
		closefile(nHandle)
	end
	x801011_OpenLayout(sceneId,selfId)
end
--**********************************
--³õÊ¼»¯·¢É«Êý¾Ý
--**********************************
function x801011_CreateDataGroup(sceneId,selfId)
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local DataStr =""
    for i =1,40 do 
        DataStr=DataStr.."0".."\n"
    end
	local handle = openfile("./XYD_DataBase/HairColor/HC"..tostring(Guid)..".txt", "r")
	if handle == nil then
		local handle = openfile("./XYD_DataBase/HairColor/HC"..tostring(Guid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end 
end
--**********************************
--µ÷Õû·¢É«-·¢É«ÊÕ²Ø
--**********************************
function x801011_ModifyColorIndex(sceneId,selfId,nIndex)
	if nIndex == nil or nIndex < 0 then
		return
	end
	x801011_CreateDataGroup(sceneId,selfId)
	local nHandle = openfile("./XYD_DataBase/HairColor/HC"..tostring(LuaFnGetGUID(sceneId, selfId))..".txt", "r")
	local OgreColor = 0
	if nIndex > 10 or nIndex < 0 then
		return
	end
	if nHandle and nil ~= nHandle then
		for i=1, nIndex do
			local line1=read(nHandle, "*l")  --R
			if line1==nil then
				break
			end
			
			local line2=read(nHandle, "*l")  --G
			if line2==nil then
				break
			end
			
			local line3=read(nHandle, "*l")  --B
			if line2==nil then
				break
			end
			
			local line4=read(nHandle, "*l")  --O
			if line4==nil then
				break
			end
--			if tonumber(line4) == 0 then --×¢Òâ£¬ºÚÉ«·¢É«ÊÇ´æÔÚµÄ0
--				x801011_NotifyTips(sceneId,selfId,"Äúµ±Ç°Î´ÓµÓÐ³ýºÚÉ«Ö®ÍâµÄÆäËû·¢É«£¬ËæÉí·¢É«¸ü»»Ê§°Ü!")
--		        return
--			end
			OgreColor = tonumber(line4)
		end
		closefile(nHandle)
	else
		x801011_NotifyTips(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-000000001")
		return
	end
	LuaFnSetHumanHairColorEx(sceneId,selfId,OgreColor)
	x801011_NotifyTips(sceneId,selfId,"D¸ Dung Các ði«u chïnh thành công!")
end
--**********************************
--µ÷Õû·¢É«
--**********************************
function x801011_FinishAdjust(sceneId,selfId,Red,Green,Blue,OgreColor,nYuanBaoCheck )
	-- È¾·¢¼Á
	item = {20307001, 20307002} -- zchw

	-- ¼ì²é¿ÉÓÃµÀ¾ß
	itemCount = LuaFnGetAvailableItemCount ( sceneId, selfId, item[1] ); -- zchw
	itemCount2 = LuaFnGetAvailableItemCount ( sceneId, selfId, item[2] ); 
	if (itemCount < 1) and (itemCount2 < 1) then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,item[1],1,nYuanBaoCheck)
--		x801011_NotifyTips( sceneId, selfId, "Ã»ÓÐ×ã¹»µÄÈ¾·¢¼Á.");
		return
	end
	
	-- ¼ì²é½ðÇ®
	local money = GetMoney(sceneId, selfId);
	local moneyJZ = GetMoneyJZ(sceneId, selfId);
	
	if (money + moneyJZ) >= 50000 then
		-- ¿Û³ý½»×ÓºÍ½ðÇ®	
		local costMoneyJZ, costMoney = LuaFnCostMoneyWithPriority (sceneId, selfId, 50000)
		
		-- Èç¹ûÈë¿Ú²ÎÊý´íÎó
		if costMoneyJZ == -1 then
			return
		end
		
		-- ½»×ÓºÍ½ðÇ®ÊýÄ¿×ã¶î¿Û³ý
		if (costMoneyJZ + costMoney == 50000) then		
			-- ÏûºÄÎïÆ·
			if (itemCount2 >= 1) then
				ret = DelItem( sceneId, selfId, item[2], 1 ); -- zchw ÓÅÏÈÉ¾³ý°ó¶¨µÄÈ¾·¢¼Á
			else
				ret = DelItem( sceneId, selfId, item[1], 1 );
			end

			-- ÉèÖÃÐÂ·¢É«
			x801011_SaveHairColor(sceneId,selfId,Red,Green,Blue,OgreColor)
			LuaFnSetHumanHairColorEx( sceneId, selfId, OgreColor )
			x801011_NotifyTips( sceneId, selfId, "#{GXHDZ_141121_43}" )
			x801011_NotifyTips(sceneId,selfId,"Nh¡c nh·: Thay ð±i màu tóc sau ðó lÕi mµt l¥n næa ðång nh§p m¾i ho£c là thay ð±i Bän Ð° phía sau có th¬ có hi®u quä!")
			
			-- ·¢ËÍ¹ã²¥
			local message;	
			local randMessage = random(3);	
			if randMessage == 1 then		
	   		message = format("#W#{_INFOUSR%s}#{FaSe_00}", LuaFnGetName(sceneId, selfId));
			elseif randMessage == 2 then
				message = format("#{FaSe_01}#W#{_INFOUSR%s}#{FaSe_02}", LuaFnGetName(sceneId, selfId));
			else
				message = format("#{FaSe_03}#W#{_INFOUSR%s}#{FaSe_04}", LuaFnGetName(sceneId, selfId));
			end
			BroadMsgByChatPipe(sceneId, selfId, message, 4);
		else
			x801011_NotifyTips( sceneId, selfId, "Trên ngß¶i bÕn mang theo ti«n vàng thiªu." )
			return		
		end
	-- Ç®Êý²»¹»£¬Ö±½Ó·µ»Ø
	else
		x801011_NotifyTips( sceneId, selfId, "Trên ngß¶i bÕn mang theo ti«n vàng thiªu.")		
		return	
	end
	
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x801011_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
