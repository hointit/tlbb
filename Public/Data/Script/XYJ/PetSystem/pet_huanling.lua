--ÕäÊÞ»ÃÁé
--build 2019-8-8 16:26:48 åÐÒ£×Ó
x892940_g_ScriptId = 892940
x892940_g_HuanLingItem = {
[38002567] = 0,
[38002568] = 0,
[38002569] = 1,
[38002570] = 1,
[38002684] = 4,
[38002685] = 4,
[38002686] = 6,
[38002687] = 6,
[38002688] = 8,
[38002689] = 8,
[38002690] = 10,
[38002691] = 10,
[38002692] = 11,
[38002693] = 11,
[38002704] = 5,
[38002705] = 5,
[38002706] = 7,
[38002707] = 7,
[38002708] = 9,
[38002709] = 9,
[38002710] = 3,
[38002711] = 3,
[38002712] = 12,
[38002713] = 12,
[38002843] = 13,
[38002844] = 13,
[38002882] = 17,
[38002883] = 18,
[38002905] = 14,
[38002906] = 15,
[38002907] = 16,
}
g_PetMaxHuanLingNumber = 19 --´Ë´¦×¢ÒâÍ¬¿Í»§¶ËÍ¬²½
--**********************************
-- »ÃÓñÊ¹ÓÃ
--**********************************
function x892940_HuanYuItemUsed(sceneId,selfId,nPos)
	local nMaterialID = GetItemTableIndexByIndex(sceneId, selfId, nPos)
	if x892940_g_HuanLingItem[nMaterialID] == nil then
		return
	end
	local nPetIndex = x892940_g_HuanLingItem[nMaterialID] + 1
	--ÒÑ¾­¼¤»îÁË
	local nPetData = x892940_GetHuanLingDataBase(sceneId,selfId)
	if nPetData[nPetIndex] ~= 0 then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_88}" )
		return
	end
	nPetData[nPetIndex] = 1
	--µÀ¾ßÉ¾³ý
	LuaFnEraseItem(sceneId,selfId,nPos)
	--Êý¾Ý´¢´æ
	x892940_SetHuanLingDataBase(sceneId,selfId,nPetData)
	x892940_AskHuanling(sceneId,selfId)
end
--**********************************
-- ¿Í»§¶ËÇëÇó»ÃÁéÐÅÏ¢
--**********************************
function x892940_AskHuanling(sceneId,selfId)
	--Ë¢ÐÂ»ÃÁéÁÐ±íËùÐèµÄÊý¾Ý
	CallScriptFunction(900009, "GetHuanLingDataId", sceneId, selfId)
	local nData = ""
	local nPetData = x892940_GetHuanLingDataBase(sceneId,selfId)
	for i = 1,g_PetMaxHuanLingNumber do
		nData = nData..nPetData[i]
	end
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,nData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000082)
end
--**********************************
-- »ÃÁéÈ¡Ïû
--**********************************
function x892940_Pet_Cancel_Huanling(sceneId,selfId,hid,lid)
	if hid == nil or lid == nil then
		return
	end
	local petGUID_H, petGUID_L = 0,0--LuaFnGetPetGUID(sceneId,selfId,0)
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = 0;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = 1;
			break;
		end
	end
	if nIsExist == 0 then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_53}" )
		return
	end
	--¿´¿´ÓÐÃ»ÓÐ³öÕ½
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	if petGUID_H == pgH and petGUID_L == pgL then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_55}" )
		return
	end
	--¿´¿´ÓÐÃ»ÓÐ¸½Ìå
	local ret = CallScriptFunction(900009, "IsInPossessionEx", sceneId, selfId,petGUID_H,petGUID_L)
	if ret == 1 then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_56}" )
		return
	end
	local nPetData = x892940_GetHuanLingDataBase(sceneId,selfId)
	local nret,nModelID = CallScriptFunction(900009, "CancelPetHuanLing", sceneId, selfId,petGUID_H,petGUID_L)
	if nret == 1 then
		nPetData[nModelID] = 1
		x892940_SetHuanLingDataBase(sceneId,selfId,nPetData)
		x892940_AskHuanling(sceneId,selfId)
	end
end
--**********************************
-- »ÃÁé¿ªÊ¼
--**********************************
function x892940_Pet_Huanling(sceneId,selfId,hid,lid,nModelID)
	if hid == nil or lid == nil or nModelID == nil then
		return
	end
--	nModelID = nModelID + 1
	--ÏÈ¼ì²é¿´¿´ÓÐÃ»ÓÐÕâ¸ö»ÃÁé
	local nPetData = x892940_GetHuanLingDataBase(sceneId,selfId)
--	x892940_NotifyTips(sceneId,selfId,"nPetData[nModelID + 1] "..nPetData[nModelID])
	if nPetData[nModelID + 1] == 0 then	
		x892940_NotifyTips(sceneId,selfId,"#{ZSHP_180814_39}")
		return
	end
	--¿´¿´µ±Ç°»ÃÁéÓÐÎÞ±»Ê¹ÓÃ
	if nPetData[nModelID + 1] == 2 then	
		x892940_NotifyTips(sceneId,selfId,"BÕn hi®n tÕi ðã có cái khác Trân Thú ðã kích hoÕt huy­n linh, vui lòng hüy bö kích hoÕt sau ðó tái ch¤p hành thao tác này.")
		return
	end
	local petGUID_H, petGUID_L = 0,0--LuaFnGetPetGUID(sceneId,selfId,0)
	local nPetNum = LuaFnGetPetCount( sceneId, selfId )
	local nIsExist = -1;
	for i = 0,nPetNum -1 do
		petGUID_H, petGUID_L = LuaFnGetPetGUID(sceneId,selfId,i)
		if petGUID_H == hid and lid == petGUID_L then
			nIsExist = i;
			break;
		end
	end
	if nIsExist == -1 then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_40}" )
		return
	end
	--¿´¿´ÓÐÃ»ÓÐ³öÕ½
	local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
	if petGUID_H == pgH and petGUID_L == pgL then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_49}" )
		return
	end
	--¿´¿´ÓÐÃ»ÓÐ¸½Ìå
	local ret = CallScriptFunction(900009, "IsInPossessionEx", sceneId, selfId,petGUID_H,petGUID_L)
	if ret == 1 then
		x892940_NotifyTips( sceneId, selfId, "#{ZSHP_180814_50}" )
		return
	end
	--ÎòÐÔ¼ì²é
	local PetName = LuaFnGetPetNameByGUID( sceneId, selfId, petGUID_H, petGUID_L )
	local nSayy = GetPetSavvy(sceneId,selfId,petGUID_H,petGUID_L)
	local nNeedSayy = Lua_GetPetHuanLingInfoFromList(nModelID,"ReqSavvy")
	if nNeedSayy > nSayy then
		x892940_NotifyTips( sceneId, selfId, PetName.."ngµ tính thiªu, không th¬ huy­n linh ngoÕi hình." )
		return
	end
	--ÁéÐÔÔÝ²»¼ì²é
	--ÕäÊÞÆ·ÖÊ¼ì²é
	local nStrPer = LuaFnGetPet_StrPerception(sceneId,selfId,nIsExist);
	local nSprPer = LuaFnGetPet_SprPerception(sceneId,selfId,nIsExist);
	local nConPer = LuaFnGetPet_ConPerception(sceneId,selfId,nIsExist);	
	local nIntPer = LuaFnGetPet_IntPerception(sceneId,selfId,nIsExist);
	local nDexPer = LuaFnGetPet_DexPerception(sceneId,selfId,nIsExist);
	
	local nQuality = max(nStrPer,nSprPer,nConPer,nIntPer,nDexPer)
	if strlen(nQuality) == 3 then
		nQuality = floor(nQuality/100)
	elseif strlen(nQuality) == 4 then
		nQuality = floor(nQuality/1000)
	elseif strlen(nQuality) == 5 then
		nQuality = floor(nQuality/10000)
	end
	if nQuality > 7 then
		nQuality =  7
	end
	local nNeedQual = Lua_GetPetHuanLingInfoFromList(nModelID,"Quality")
	if nNeedQual > nQuality then
		x892940_NotifyTips( sceneId, selfId, PetName.."Trân Thú ph¦m ch¤t thiªu, không th¬ huy­n linh ngoÕi hình." )
		return
	end
	
	local nModel = Lua_GetPetHuanLingInfoFromList(nModelID,"ModelID")
--	x892940_NotifyTips( sceneId, selfId, "nModelID "..nModel )
	local nret = CallScriptFunction(900009, "PetHuanLing", sceneId, selfId,petGUID_H,petGUID_L,nModel,nModelID)
	if nret == 1 then
		nPetData[nModelID + 1] = 2
		x892940_SetHuanLingDataBase(sceneId,selfId,nPetData)
		x892940_AskHuanling(sceneId,selfId)
	end
end
--**********************************
-- »ÃÁéÊý¾Ý¿âÐ´Èë
--**********************************
function x892940_SetHuanLingDataBase(sceneId,selfId,nPetData)
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local DataStr = ""
	for i = 1,30 do
		DataStr = DataStr..nPetData[i].."\n"
	end
	local handle = openfile("./XYD_DataBase/PetSystem/HuanLing/"..tostring(nGuid)..".txt", "wb")
	if nil ~= handle  then
		write(handle,tostring(DataStr))
		closefile(handle)
	end
end
--**********************************
-- »ÃÁéÊý¾Ý¿â¶ÁÈ¡
--**********************************
function x892940_GetHuanLingDataBase(sceneId,selfId)
	x892940_CreateHuanLingDataBase(sceneId,selfId)
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local handle = openfile("./XYD_DataBase/PetSystem/HuanLing/"..tostring(nGuid)..".txt", "r")
	local nPetData = {}
	if handle and nil ~= handle then
		local nLineData = ""
		for i = 1,30 do
			nLineData = read(handle, "*l")
			if nLineData == nil then
				return
			end
			nPetData[i] = tonumber(nLineData);
		end
		closefile(handle)
	else
		x900009_NotifyTip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-PET-DATA-HUANLING")
		return
	end
	return nPetData
end
--**********************************
-- »ÃÁéÊý¾Ý¿â´´½¨
--**********************************
function x892940_CreateHuanLingDataBase(sceneId,selfId)
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local DataStr = ""
	local handle = openfile("./XYD_DataBase/PetSystem/HuanLing/"..tostring(nGuid)..".txt", "r")
	if handle == nil then
		for i = 1,30 do
			DataStr = DataStr.."0".."\n"
		end
		local handle = openfile("./XYD_DataBase/PetSystem/HuanLing/"..tostring(nGuid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end 
end
--**********************************
-- »ÃÁéÅä±í²éÑ¯
--**********************************
function Lua_GetPetHuanLingInfoFromList(nIndex,nType)
	local nPetHuanLing = {
		[0] = {0,"thö chï yêu yêu",8,"set:PetHeader8 image:PetHeader8_20",31460,1,4,0,0,"#cbe38ffphong cách quý hiªm"},
		[1] = {0,"chiêu tài c¦m h°",8,"set:PetHeader8 image:PetHeader8_17",31308,3,7,4,8,"#cbe38ffBiªn d¸ c¤p 8 phong cách"},
		--µ°µ°¼¦¿ª·Å 
		[2] = {0,"ðän ðän kê",8,"set:PetHeader8 image:PetHeader8_18",31373,3,7,4,8,"#cbe38ffBiªn d¸ c¤p 3 phong cách"},
		[3] = {0,"niên",6,"set:PetHeader8 image:PetHeader8_23",53100,3,7,4,6,"#Gbình minh phong cách"},
		[4] = {0,"niên",6,"set:PetHeader8 image:PetHeader8_24",53109,3,7,4,6,"#Bdiêu änh h°ng phong cách"},
		[5] = {0,"niên",6,"set:PetHeader8 image:PetHeader8_25",53101,3,7,4,6,"#BThß½ng Lãng nhai phong cách"},
		[6] = {0,"niên",7,"set:PetHeader9 image:PetHeader9_1",53102,3,7,4,6,"#Bch¦m hoàng lß½ng phong cách"},
		[7] = {0,"niên",7,"set:PetHeader9 image:PetHeader9_2",53103,3,7,4,6,"#Bthu thüy kiªm phong cách"},
		[8] = {0,"niên",8,"set:PetHeader9 image:PetHeader9_3",53104,3,7,4,6,"#Bphong ba kh·i phong cách"},
		[9] = {0,"niên",8,"set:PetHeader9 image:PetHeader9_4",53105,1,4,0,0,"#cbe38ffTiêu Long Ngâm phong cách"},
		[10] = {0,"niên",6,"set:PetHeader9 image:PetHeader9_5",53106,1,4,0,0,"#cbe38ffTiêu Long Ngâm - tân xuân hÕn ð¸nh"},
		[11] = {0,"niên",6,"set:PetHeader9 image:PetHeader9_6",53107,1,4,0,0,"#cbe38ffcôn phßþng âm phong cách"},
		[12] = {0,"niên",6,"set:PetHeader9 image:PetHeader9_7",53108,1,4,0,0,"#cbe38ffcôn phßþng âm - tân xuân hÕn ð¸nh"},
		[13] = {0,"Ma Hát NhÕo",8,"set:PetHeader9 image:PetHeader9_11",53110,1,4,0,0,"#cbe38ffðoÕn ki«u tình phong cách"},
		--ÐÂÐÞÕý
		[14] = {0,"thái bÕch lµc linh",4,"set:PetHeader9 image:PetHeader9_10",34524,1,4,0,0,"#BBiªn d¸ c¤p 4 phong cách"},
		[15] = {0,"thái bÕch lµc linh",5,"set:PetHeader9 image:PetHeader9_10",34525,1,4,0,0,"#BBiªn d¸ c¤p 5 phong cách"},
		[16] = {0,"thái bÕch lµc linh",5,"set:PetHeader9 image:PetHeader9_10",34526,1,4,0,0,"#BBiªn d¸ c¤p 6 phong cách"},
		[17] = {0,"thái bÕch lµc linh",7,"set:PetHeader9 image:PetHeader9_10",34527,1,4,0,0,"#cbe38ffBiªn d¸ c¤p 7 phong cách"},
		[18] = {0,"thái bÕch lµc linh",8,"set:PetHeader9 image:PetHeader9_10",34528,1,4,0,0,"#cbe38ffBiªn d¸ c¤p 8 phong cách"},	
	}
	if nType == "ReqSavvy" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][7]
		end
	end
	if nType == "ReqLing" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][8]
		end
	end
	if nType == "ReqVLevel" then
		if nPetHuanLing[nIndex] ~= nil then
			return 0--nPetHuanLing[nIndex][10]
		end
	end
	if nType == "Quality" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][8] + 1
		end
	end
	if nType == "Name" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][2]
		end
	end
	if nType == "QualText" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][10]
		end
	end
	if nType == "ExText" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][10]
		end
	end
	if nType == "ModelID" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][5]
		end
	end
	if nType == "Icon" then
		if nPetHuanLing[nIndex] ~= nil then
			return nPetHuanLing[nIndex][4]
		end
	end
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x892940_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
