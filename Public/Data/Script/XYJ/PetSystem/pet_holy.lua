--ÕäÊÞ»Ã»¯
--build 2019-8-6 11:43:09 åÐÒ£×Ó
x800124_g_ScriptId = 800124
x800124_g_HHD = {30502005,30502006} --ÕäÊÞ»Ã»¯µ¤
x800124_g_ChangeModelneedMoney = 50000
x800124_g_HYD = {30502007,30502008} --ÕäÊÞ»»ÑÕµ¤
x800124_g_m_money = { 10000 , 12000 , 14400 ,17280 , 20736,  24883 , 29860 , 35832 ,42998 , 51598}
--ÁéÊÞ¾«»ê
x800124_g_PetJingHun = {20310116,20310160,20310175}
--**********************************
--»Ã»¯ÕäÊÞÁéÐÔ²ÄÁÏ¹ºÂò
--**********************************
function x800124_PetLingxing_Yuanbao_Pay(sceneId,selfId,nItemId,nCheck)
	if nItemId == nil or nCheck == nil then
		return
	end
	LuaFnBuyNotEnoughMaterial(sceneId,selfId,nItemId,1,nCheck)
	return
end
--**********************************
--»Ã»¯ÕäÊÞÁéÐÔ¿ìËÙÌáÉý
--**********************************
function x800124_Quick_Pet_LXUP(sceneId,selfId,hid,lid)
	if hid == nil or lid == nil then
		return
	end
	--Ôö¼Ó15¼¶ÅÐ¶Ï
	if GetLevel(sceneId,selfId) < 15 then
		x800124_NotifyTip( sceneId, selfId, "#{ZSKJT_130717_01}" )
		return
	end
	local petGUID_H, petGUID_L = 0,0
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
		x800124_NotifyTip( sceneId, selfId, "Trân Thú dæ li®u d¸ thß¶ng, không th¬ tiªn hành thêm thao tác!" )
		return
	end
	--Ö´ÐÐ¿ì½ÝÌáÉý
	CallScriptFunction(900009,"Pet_LXUP_Quick",sceneId,selfId,petGUID_H, petGUID_L)
end
--**********************************
--»Ã»¯ÕäÊÞÁéÐÔÌáÉý
--**********************************
function x800124_Pet_LXUP(sceneId,selfId,hid,lid)
	if hid == nil or lid == nil then
		return
	end
	--Ôö¼Ó15¼¶ÅÐ¶Ï
	if GetLevel(sceneId,selfId) < 15 then
		x800124_NotifyTip( sceneId, selfId, "#{ZSKJT_130717_01}" )
		return
	end
	local petGUID_H, petGUID_L = 0,0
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
		x800124_NotifyTip( sceneId, selfId, "Trân Thú dæ li®u d¸ thß¶ng, không th¬ tiªn hành thêm thao tác!" )
		return
	end
	--¼ì²é²ÄÁÏ
	if LuaFnMtl_GetCostNum(sceneId,selfId,x800124_g_PetJingHun[1],x800124_g_PetJingHun[2],x800124_g_PetJingHun[3]) < 1 then
		x800124_NotifyTip(sceneId, selfId, "#{RXZS_090804_15}");
		return
	end
	--Ö´ÐÐÌáÉý
	CallScriptFunction(900009,"Pet_LXUP",sceneId,selfId,petGUID_H, petGUID_L)
end
--**********************************
--ÕäÊÞÍâ¹Û¸ü»»
--**********************************
function x800124_Pet_ChangeModel(sceneId,selfId,hid,lid,mNewModel)
	if hid == nil or lid == nil or mNewModel == nil then
		return
	end
	if mNewModel < 0 or mNewModel > 2 then
		return
	end
	local petGUID_H, petGUID_L = 0,0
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
		x800124_NotifyTip( sceneId, selfId, "Trân Thú dæ li®u d¸ thß¶ng, không th¬ tiªn hành thêm thao tác!" )
		return
	end
	--¼ì²éÐ¯´øµÈ¼¶
	local takeLevel = LuaFnGetPet_TakeLevel(sceneId,selfId,nIsExist)
	if takeLevel < 85 then
		x800124_NotifyTip( sceneId, selfId, "#{RXZSBC_101028_10}" )
		return
	end
	--¼ì²éÕäÊÞ
	local checkPet = LuaFnIsPetAvailableByGUID(sceneId, selfId, petGUID_H, petGUID_L);
	if not checkPet or checkPet ~= 1 then
		x800124_NotifyTip(sceneId, selfId, "#{RXZS_090804_1}");
		return
	end
	--¼ì²é²ÄÁÏ
	if LuaFnMtl_GetCostNum(sceneId,selfId,x800124_g_HYD[1],x800124_g_HYD[2]) < 1 then
		x800124_NotifyTip(sceneId, selfId, "#{RXZSBC_101028_14}");
		return
	end
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < x800124_g_ChangeModelneedMoney then
        x900011_NotifyTips( sceneId, selfId,  "#{WH_090729_18}" )
        return
	end
	--Ö´ÐÐ¸ü»»
	CallScriptFunction(900009,"PetChangeModel",sceneId,selfId,petGUID_H, petGUID_L,mNewModel,x800124_g_ChangeModelneedMoney)
end
--**********************************
--Âò»Ã»¯µ¤
--**********************************
function x800124_Pet_HH_BuyHuanHuaDan(sceneId,selfId,hid,lid,mNewModel,nCheck)
	if hid == nil or lid == nil then
		return
	end
	local petGUID_H, petGUID_L = 0,0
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
		x800124_NotifyTip( sceneId, selfId, "Trân Thú dæ li®u d¸ thß¶ng, không th¬ tiªn hành thêm thao tác!" )
		return
	end
	--Ö±½ÓÂò°É
	--ZSYH_170111_31
	if LuaFnGetAvailableItemCount(sceneId, selfId,x800124_g_HHD[1]) < 1 then
		LuaFnBuyNotEnoughMaterial(sceneId,selfId,x800124_g_HHD[1],1,nCheck,"#{ZSYH_170111_31}")
		return
	end
end
--**********************************
--¿Í»§¶ËÇëÇóDataid
--**********************************
function x800124_Pet_AskDataID(sceneId,selfId,hid,lid)
	if hid == nil or lid == nil then
		return
	end
	local petGUID_H, petGUID_L = 0,0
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
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 0 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  1000000074)
		return
	end
	local petDataID = LuaFnGetPetDataIDByGUID(sceneId, selfId, petGUID_H, petGUID_L);
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, petDataID )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  1000000074)
	return
end
--**********************************
--ÕäÊÞ»Ã»¯
--**********************************
function x800124_Pet_HH(sceneId,selfId,hid,lid,mNewModel)
--	ÎòÐÔ¡Ý5#cfff263Î´»ÃÁéµÄ#G±äÒìÕäÊÞ
--	ÕäÊÞ±¦±¦
--	ÈôÕäÊÞ#GÐ¯´øµÈ¼¶¡Ý85#cfff263£¬Ôò¿ÉÑ¡ÔñÓµÓÐ#GÌØÊâµÄÍâ¹Û#cfff263¡£
--	¶ÔÓÚÐ¯´øµÈ¼¶¡Ý85µÄÕäÊÞÄúÒ²¿ÉÑ¡Ôñ¼Ì³ÐÔ­ÓÐÕäÊÞÍâ¹Û¡£
	if hid == nil or lid == nil or mNewModel == nil then
		return
	end
	if mNewModel < 0 or mNewModel > 2 then
		return
	end
	local petGUID_H, petGUID_L = 0,0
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
		x800124_NotifyTip( sceneId, selfId, "Trân Thú dæ li®u d¸ thß¶ng, không th¬ tiªn hành thêm thao tác!" )
		return
	end
	--¼ì²éÐ¯´øµÈ¼¶
	local takeLevel = LuaFnGetPet_TakeLevel(sceneId,selfId,nIsExist)
	if takeLevel < 85 then
		if mNewModel >= 1 then
			return
		end
	end
	--¼ì²éÕäÊÞ
	local checkPet = LuaFnIsPetAvailableByGUID(sceneId, selfId, petGUID_H, petGUID_L);
	if not checkPet or checkPet ~= 1 then
		x800124_NotifyTip(sceneId, selfId, "#{RXZS_090804_1}");
		return
	end
	--¼ì²é²ÄÁÏ
	if LuaFnMtl_GetCostNum(sceneId,selfId,x800124_g_HHD[1],x800124_g_HHD[2]) < 1 then
		x800124_NotifyTip(sceneId, selfId, "#{RXZS_090804_6}");
		return
	end
	--ÅÐ¶ÏÕäÊÞÀàÐÍ
	--Ê×ÏÈ¿´¿´ÊÇ²»ÊÇ±¦±¦ÕäÊÞ 0 ±¦±¦ 1 ±äÒì 2 ³ÉÄê
	local nPetType = LuaFnGetPetTypeByGUID(sceneId,selfId,petGUID_H, petGUID_L);
	if nPetType ~= 0 then
		if nPetType ~= 1 then
			x800124_NotifyTip(sceneId, selfId, "#{RXZS_090804_4}");
			return
		end
		local nSavvy = GetPetSavvy(sceneId,selfId,petGUID_H,petGUID_L);
		if nSavvy < 5 then
			x800124_NotifyTip(sceneId, selfId, "#{RXZS_090804_4}");
			return
		end
	end
	local petDataID = LuaFnGetPetDataIDByGUID(sceneId, selfId, petGUID_H, petGUID_L);
	local transfomerID1,transfomerID2,needMoney = Lua_GetHuanHuaData(petDataID)
	local nMoneySelf = GetMoney(sceneId,selfId) + GetMoneyJZ(sceneId,selfId)
	if nMoneySelf < needMoney then
        x900011_NotifyTips( sceneId, selfId,  "#{BSZK_121012_39}" )
        return
	end
	local nModel = {transfomerID1,transfomerID2}
	local nNewModel = 0
	if mNewModel ~= 0 then
		if nModel[mNewModel] == nil or nModel[mNewModel] == -1 or nModel[mNewModel] == 0 then
			return
		end
		nNewModel = nModel[mNewModel]
	else
		nNewModel = petDataID
	end
	CallScriptFunction(900009,"PetHH",sceneId,selfId,petGUID_H, petGUID_L,nNewModel,needMoney)
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x800124_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
