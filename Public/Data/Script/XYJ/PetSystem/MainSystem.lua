--**********************************
--¡¶Ò×ÇàÍøµ¥£º×í½­É½¡·ÕäÊÞÏµÍ³
--AUTHOR:SUNYAN
--QQ857904341
--**********************************
x900009_g_ScriptId = 900009
x900009_g_UseUnit = {400,800,1400,1600}
--***************************
--ÕäÊÞÊÞÀ¸Ôö¼Ó
--***************************
function x900009_PetAddItem(sceneId,selfId,sell)
	if sell ~= 9999 then
	    if GetPetNumExtra( sceneId, selfId ) >= 4 then
			x900009_NotifyTip( sceneId, selfId, "không gian PET mang theo ðã ðÕt gi¾i hÕn, không th¬ tái tång không gian m¾i." )
			return
		end
		local curShouLanLevel = GetPetNumExtra( sceneId, selfId )
		local needYuanBao = x900009_g_UseUnit[curShouLanLevel + 1]
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,"#cfff263Xác nh§n mua")
			UICommand_AddString(sceneId,"#cfff263BÕn ðem tiêu phí#G"..needYuanBao.."Kim nguyên bäo #cfff263ðªn tång không gian PET mang theo, bÕn xác nh§n làm nhß v§y sao")
			UICommand_AddInt(sceneId,105)
			UICommand_AddInt(sceneId,9999)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,201812311)
		return
	else
		if GetPetNumExtra( sceneId, selfId ) >= 4 then
			x900009_NotifyTip( sceneId, selfId, "không gian PET mang theo ðã ðÕt gi¾i hÕn, không th¬ tái tång không gian m¾i." )
			return
		end
		local curShouLanLevel = GetPetNumExtra( sceneId, selfId )
		local needYuanBao = x900009_g_UseUnit[curShouLanLevel + 1]
		local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
		if nYuanBao < needYuanBao then
			x900009_NotifyTip(sceneId,selfId,"Thñc xin l²i, kim nguyên bäo cüa bÕn thiªu"..needYuanBao.."Không th¬ tiªp tøc mua huy­n trang!")
			return
		end
		YuanBao(sceneId,selfId,selfId,2,needYuanBao)
		local numExtra = curShouLanLevel + 1
		if SetPetNumExtra( sceneId, selfId, numExtra ) == 1 then
			if numExtra == 1 then	--modify by xindefeng
				x900009_NotifyTip( sceneId, selfId, "không gian PET mang theo tång ðªn"..GetPetNumMax(sceneId, selfId).."Nªu mu¯n lÕi tång không gian PET mang theo vui lòng sØ døng r¤t cao c¤p thú cµt." )	--modify by xindefeng
				strMsg = format("#W#{_INFOUSR%s}#HSØ døng  #W%s kim nguyên bäo #Hsau ðó,#Hrõ r®t cäi thi®n các pet d×ng chân ði«u ki®n,#Hcó th¬ mang the s¯ lßþng pet ðÕt t¾i #W%d#H cái.", LuaFnGetName(sceneId, selfId), needYuanBao, GetPetNumMax(sceneId, selfId))
			elseif numExtra == 2 then
				x900009_NotifyTip( sceneId, selfId, "không gian PET mang theo tång ðªn"..GetPetNumMax(sceneId, selfId).."Nªu mu¯n lÕi tång không gian PET mang theo vui lòng sØ døng r¤t cao c¤p thú cµt." )	--modify by xindefeng
				strMsg = format("#W#{_INFOUSR%s}#HSØ døng  #W%s kim nguyên bäo #Hsau ðó,#Hr¯t cøc thành công kiªn thành phøc thÑc pet ¯c,#Hcó th¬ mang theo s¯ lßþng pet ðÕt t¾i #W%d#H cái.", LuaFnGetName(sceneId, selfId), needYuanBao, GetPetNumMax(sceneId, selfId))
			elseif numExtra == 3 then
				x900009_NotifyTip( sceneId, selfId, "không gian PET mang theo tång ðªn"..GetPetNumMax(sceneId, selfId).."Nªu mu¯n lÕi tång không gian PET mang theo vui lòng sØ døng r¤t cao c¤p thú cµt." )	--modify by xindefeng
				strMsg = format("#W#{_INFOUSR%s}#HSØ døng  #W%s kim nguyên bäo #Hsau ðó,#Hpet bi®t thñ thành công lÕc thành,#Hcó th¬ mang theo s¯ lßþng pet ðÕt t¾i #W%d#H cái.", LuaFnGetName(sceneId, selfId), needYuanBao, GetPetNumMax(sceneId, selfId))
			elseif numExtra == 4 then
				x900009_NotifyTip( sceneId, selfId, "không gian PET mang theo tång ðªn"..GetPetNumMax(sceneId, selfId).."s¯ lßþng thú cµt ðã ðÕt t¾i gi¾i hÕn." )	--modify by xindefeng
				strMsg = format("#W#{_INFOUSR%s}#HTiêu phí #W%s kim nguyên bäo #Hsau ðó,#Hr¯t cøc hoàn thành pet quy¬n ð¸a v§n ðµng,#Hcó th¬ mang theo s¯ lßþng pet ðÕt t¾i #W%d#H cái.", LuaFnGetName(sceneId, selfId), needYuanBao, GetPetNumMax(sceneId, selfId))
			end
			AddGlobalCountNews( sceneId, strMsg )	--·¢ÏµÍ³¹«¸æ
		end
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
end
--***************************
--ÕäÊÞ×°±¸Ë¢ÐÂ
--***************************
function x900009_PenEquipRefresh( sceneId, selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201810283)
end
--***************************
--ÕäÊÞ×°±¸´©Ð¶
--***************************
function x900009_PenEquipOnOff( sceneId, selfId, Index ,PetID,EquipIndex)
	if Index == 0 then--µ¥Ò»×°±¸
		if EquipIndex == 1 then
			local equipid=GetMissionData( sceneId, selfId, EQUIP_PET_HEAD )	
			if equipid == 0 then
			    x900009_NotifyTip(sceneId, selfId, "Ko có trang b¸ có th¬ gÞ bö!")
				return
			end
			local FreeSpace = LuaFnGetPropertyBagSpace( sceneId, selfId )
			if FreeSpace < 1 then
				x900009_NotifyTip(sceneId, selfId, "Vui lòng tÕi túi ð° dñ lßu mµt cái ch² tr¯ng")
				return
			end
			if equipid >= 39975111 and equipid <=39995365 then
				SetMissionData(sceneId, selfId, EQUIP_PET_HEAD, 0);
				TryRecieveItem(sceneId, selfId, equipid, 1)
				x900009_PenEquipRefresh( sceneId, selfId)
			end
	
		elseif EquipIndex == 2 then
			local equipid=GetMissionData( sceneId, selfId, EQUIP_PET_HAND )	
			if equipid == 0 then
			    x900009_NotifyTip(sceneId, selfId, "Ko có trang b¸ có th¬ gÞ bö!")
				return
			end
			local FreeSpace = LuaFnGetPropertyBagSpace( sceneId, selfId )
			if FreeSpace < 1 then
				x900009_NotifyTip(sceneId, selfId, "Vui lòng tÕi túi ð° dñ lßu mµt cái ch² tr¯ng")
				return
			end
			if equipid >= 39975111 and equipid <=39995365 then
				TryRecieveItem(sceneId, selfId, equipid, 1)
				SetMissionData(sceneId, selfId, EQUIP_PET_HAND, 0);
				x900009_PenEquipRefresh( sceneId, selfId)
			end
	
		elseif EquipIndex == 3 then
			local equipid=GetMissionData( sceneId, selfId, EQUIP_PET_LORI )	
			if equipid == 0 then
			    x900009_NotifyTip(sceneId, selfId, "Ko có trang b¸ có th¬ gÞ bö!")
				return
			end
			local FreeSpace = LuaFnGetPropertyBagSpace( sceneId, selfId )
			if FreeSpace < 1 then
				x900009_NotifyTip(sceneId, selfId, "Vui lòng tÕi túi ð° dñ lßu mµt cái ch² tr¯ng")
				return
			end
			if equipid >= 39975111 and equipid <=39995365 then
				TryRecieveItem(sceneId, selfId, equipid, 1)
				SetMissionData(sceneId, selfId, EQUIP_PET_LORI, 0);
				x900009_PenEquipRefresh( sceneId, selfId)
			end
	
		elseif EquipIndex == 4 then
			local equipid=GetMissionData( sceneId, selfId, EQUIP_PET_RING )	
			if equipid == 0 then
			    x900009_NotifyTip(sceneId, selfId, "Ko có trang b¸ có th¬ gÞ bö!")
				return
			end
			local FreeSpace = LuaFnGetPropertyBagSpace( sceneId, selfId )
			if FreeSpace < 1 then
				x900009_NotifyTip(sceneId, selfId, "Vui lòng tÕi túi ð° dñ lßu mµt cái ch² tr¯ng")
				return
			end
			if equipid >= 39975111 and equipid <=39995365 then
				TryRecieveItem(sceneId, selfId, equipid, 1)
				SetMissionData(sceneId, selfId, EQUIP_PET_RING, 0);
				x900009_PenEquipRefresh( sceneId, selfId)
			end
		elseif EquipIndex == 5 then
			local equipid=GetMissionData( sceneId, selfId, EQUIP_PET_HUFU )	
			if equipid == 0 then
			    x900009_NotifyTip(sceneId, selfId, "Ko có trang b¸ có th¬ gÞ bö!")
				return
			end
			local FreeSpace = LuaFnGetPropertyBagSpace( sceneId, selfId )
			if FreeSpace < 1 then
				x900009_NotifyTip(sceneId, selfId, "Vui lòng tÕi túi ð° dñ lßu mµt cái ch² tr¯ng")
				return
			end
			if equipid >= 39975111 and equipid <=39995365 then
				TryRecieveItem(sceneId, selfId, equipid, 1)
				SetMissionData(sceneId, selfId, EQUIP_PET_HUFU, 0);
				x900009_PenEquipRefresh( sceneId, selfId)
			end
		end
    end
	if Index == 1 then--È«²¿Õª³ý
	    local equipid1=GetMissionData( sceneId, selfId, EQUIP_PET_HEAD )
		local equipid2=GetMissionData( sceneId, selfId, EQUIP_PET_HAND )
		local equipid3=GetMissionData( sceneId, selfId, EQUIP_PET_LORI )
		local equipid4=GetMissionData( sceneId, selfId, EQUIP_PET_RING )
		local equipid5=GetMissionData( sceneId, selfId, EQUIP_PET_HUFU )	
		if equipid1 == 0 and equipid2 == 0 and equipid3 == 0 and equipid4 == 0 and equipid5 == 0 then
			x900009_NotifyTip(sceneId, selfId, "Ko có trang b¸ có th¬ gÞ bö!")
			return
		end
		local FreeSpace = LuaFnGetPropertyBagSpace( sceneId, selfId )
			if FreeSpace < 5 then
				x900009_NotifyTip(sceneId, selfId, "Vui lòng tÕi túi ð° dñ lßu 5 ch² tr¯ng")
				return
			end
			for i = 279, 283 do
				if  GetMissionData(sceneId, selfId, i ) > 0  then
					TryRecieveItem(sceneId, selfId, GetMissionData(sceneId, selfId, i ), 1)
				end
			end
			SetMissionData(sceneId, selfId, EQUIP_PET_HEAD, 0)
			SetMissionData(sceneId, selfId, EQUIP_PET_HAND, 0)
			SetMissionData(sceneId, selfId, EQUIP_PET_LORI, 0)
			SetMissionData(sceneId, selfId, EQUIP_PET_RING, 0)
			SetMissionData(sceneId, selfId, EQUIP_PET_HUFU, 0)
			SetMissionData(sceneId, selfId, EQUIP_PETTAO, 0)
		x900009_PenEquipRefresh( sceneId, selfId)
	end
end
--***************************
--¼¼ÄÜ´¥·¢
--***************************
function x900009_OnImpactFadeOut( sceneId, selfId, ImpactId )
    if GetLevel(sceneId, selfId) < 45 then
        x900009_NotifyTip(sceneId, selfId, "c¤p 45 tr· lên m¾i có th¬ sØ døng chÑc nång thú h°n phø th¬")
        return
    end
    if ImpactId == 1399 then
        local IDTemp = GetMissionData(sceneId,selfId,PETID_ITEM)
        if IDTemp > 0 then
			x900009_PetCurrent(sceneId,selfId,1,IDTemp)
        else
          x900009_NotifyTip(sceneId, selfId, "Vui lòng nh¤p chuµt Trân Thú giao di®n Phø th¬ Nút b¤m tiªn hành Trân Thú phø th¬")
        end
    else
       x900009_NotifyTip(sceneId, selfId, "Dæ li®u d¸ thß¶ng, không th¬ hoàn thành phø th¬! Vui lòng liên h® Túy Giang S½n!")
    end
end
--***************************
--ÕäÊÞ¸½Ìå¡¤Òýµ¼
--***************************
function x900009_PetCurrent(sceneId,selfId,Index,PetGUID)
	local HetiPet = GetMissionData(sceneId, selfId, PET_HETI)
	local HetiBuff = GetMissionData(sceneId, selfId, PET_BUFF)
	if Index == 0 then
		if HetiPet ~= 0 then
			x900009_NotifyTip( sceneId, selfId, "Các hÕ hi®n tÕi ðã có Trân Thú phø th¬, vui lòng tiên tiªn hành phân ly" )
			return
		end
		local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
		if PetGUID == pgL then
			x900009_NotifyTip( sceneId, selfId, "Không th¬ sØ døng ðang xu¤t chiªn Trân Thú tiªn hành phø th¬" )
			return
		end
		if GetLevel(sceneId, selfId) < 45 then
			x900009_NotifyTip( sceneId, selfId, "c¤p 45 tr· lên m¾i có th¬ sØ døng chÑc nång thú h°n phø th¬" )
			return
		end
		SetMissionData(sceneId,selfId,PETID_ITEM,PetGUID)--´Ë´¦ËùÓÃÎªÁÙÊ±´æ´¢
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,238)
			UICommand_AddString(sceneId,"petft")
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,201810281)
	end
	if Index == 1 then --¸½Ìå³É¹¦
	    if HetiBuff < 1401 or HetiBuff > 1436 then
            HetiBuff = 1400
        end
        --¿ÉÓÃÓÚ¼ì²âÉíÉÏµÄÕäÊÞÓÐµ±Ç°ÕäÊÞµÄmyguid
        SetMissionData(sceneId, selfId, PET_HETI, PetGUID )
		SetMissionData(sceneId, selfId, PET_BUFF, HetiBuff )
        LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,HetiBuff,0)
        x900009_NotifyTip( sceneId, selfId, "Chúc m×ng, phø th¬ thành công" )
        SetMissionData(sceneId,selfId,PETID_ITEM,0)
        BeginUICommand( sceneId )
            EndUICommand( sceneId )
        DispatchUICommand( sceneId, selfId, 201810282 )--Ë¢ÐÂÕäÊÞ½çÃæ
	end
	if Index == 2 then--·ÖÀë²Ù×÷
	    local pgH , pgL = LuaFnGetCurrentPetGUID(sceneId, selfId)
		if PetGUID == pgL then
			x900009_NotifyTip( sceneId, selfId, "An toàn h® th¯ng ki¬m tra ðªn cüa bÕn dæ li®u d¸ thß¶ng, vui lòng mµt l¥n næa ðång nh§p!" )
			x900009_NotifyTip( sceneId, selfId, "Nªu ð± bµ sau khi v¤n ð« nhßng không th¬ giäi quyªt, vui lòng liên h®" )
			return
		end
		if HetiPet == nil or HetiPet == 0 then
	        x900009_NotifyTip( sceneId, selfId, "Các hÕ hi®n tÕi lña ch÷n Trân Thú không phäi phía trß¾c phø th¬ Trân Thú, vui lòng mµt l¥n næa lña ch÷n." )
			return
		end
		if HetiPet ~= PetGUID then
			x900009_NotifyTip( sceneId, selfId, "Các hÕ hi®n tÕi ko có Trân Thú tiªn hành phø th¬, không th¬ phân ly!" )
			return
	    end
		LuaFnCancelSpecificImpact(sceneId,selfId,HetiBuff)
		SetMissionData(sceneId, selfId, PET_HETI, 0 )
		x900009_NotifyTip( sceneId, selfId, "Chúc m×ng, phø th¬ phân ly thành công" )
		BeginUICommand( sceneId )
            EndUICommand( sceneId )
        DispatchUICommand( sceneId, selfId, 201810282 )--Ë¢ÐÂÕäÊÞ½çÃæ
	end
end
--***************************
--ÐÞ¸ÄÕäÊÞÊôÐÔ¹¥»÷Êý¾Ý
--***************************
function x900009_SavePetSpeciaData(sceneId,selfId,Index,Datas)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local Data = {}
	local nullnum = 0
	local FinData = ""
    for i=1,12 do
		Data[i] = x900009_GetPetSpecialData_S(sceneId,selfId,i)
	end	
	Data[Index] = Datas
	for i2 = 1,12 do
		FinData = FinData..Data[i2].."\n"
	end
	local 	Coldfile = openfile("./XYD_DataBase/PetSystem/CharPetSpeData/"..tostring(Guid)..".txt", "w")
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
--***************************
--»ñÈ¡ÕäÊÞÊôÐÔ¹¥»÷Êý¾Ý¡¾Server¡¿
--***************************
function x900009_GetPetSpecialData_S(sceneId,selfId,nIndex)
	x900009_CreatePETDatabase(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/PetSystem/CharPetSpeData/"..tostring(myGuid)..".txt", "r")
	local Data = {}
	if savetxt and nil ~= savetxt then
		for i=1, 12  do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			Data[i] = line1
		end
		closefile(savetxt)
	else
		x900009_NotifyTip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-PET-001")
		return
	end
	return Data[nIndex]
end
--***************************
--»ñÈ¡ÕäÊÞÊôÐÔ¹¥»÷Êý¾Ý¡¾Client¡¿
--***************************
function x900009_GetPetSpecialData(sceneId,selfId)
	x900009_CreatePETDatabase(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local savetxt = openfile("./XYD_DataBase/PetSystem/CharPetSpeData/"..tostring(myGuid)..".txt", "r")
	local Data = ""
	if savetxt and nil ~= savetxt then
		for i=1, 12  do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			if i == 12 then
				Data = Data..line1
			else
				Data = Data..line1..","
			end
		end
		closefile(savetxt)
	else
		x900009_NotifyTip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-PET-001")
		return
	end
	return Data
end
--***************************
--´´½¨Êý¾Ý¿â
--***************************
function x900009_CreatePETDatabase(sceneId,selfId)
	--TIME
	--NULL
	--±ùÊôÐÔ 0
	--»ðÊôÐÔ 0
	--ÐþÊôÐÔ 0
	--¶¾ÊôÐÔ 0
	--±ùÊôÐÔ ·À 0 
	--»ðÊôÐÔ ·À 0
	--ÐþÊôÐÔ ·À 0
	--¶¾ÊôÐÔ ·À 0
	--±ùÊôÐÔ ¼õ¿¹ 0
	--»ðÊôÐÔ ¼õ¿¹ 0
	--ÐþÊôÐÔ ¼õ¿¹ 0
	--¶¾ÊôÐÔ ¼õ¿¹ 0
	local Guid = LuaFnGetGUID(sceneId,selfId)
	--*****************************************ÊôÐÔ¹¥»÷Êý¾Ý¿â*****************************************
	local DataStr =""
    for i =1,12 do 
        DataStr = DataStr.."0".."\n"
    end
	local handle = openfile("./XYD_DataBase/PetSystem/CharPetSpeData/"..tostring(Guid)..".txt", "r")
	if handle == nil then
		local handle = openfile("./XYD_DataBase/PetSystem/CharPetSpeData/"..tostring(Guid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end 
	--*****************************************ÊôÐÔ¹¥»÷Êý¾Ý¿â*****************************************
	--*****************************************¶îÍâÊý¾ÝÊý¾Ý¿â*****************************************
--  GUID
--	¹óÖØÓë·ñ¡¾¡¿
--	ÁéÐÔ¡¾¡¿
--	ÁéÐÔ¼Ó³É ¡¾¡¿
--	ÈÚºÏ¶È ¡¾¡¿
--	ÊÇ·ñÓÐ×°±¸¡¾¡¿
--	½ø½×½×Êý¡¾¡¿
--	½ø½×µÈ¼¶¼¶Êý¡¾¡¿
--	½ø½×Á¦Á¿¡¾¡¿
--	½ø½×ÁéÆø¡¾¡¿
--	½ø½×Éí·¨¡¾¡¿
--	½ø½×ÌåÁ¦¡¾¡¿
--	½ø½×¶¨Á¦¡¾¡¿
--	PetEquip1
--	PetEquip2
--	PetEquip3
--	PetEquip4
--	PetEquip5
--  NULL
--  NULL
--  NULL
    local DataPet = ""
	for i =1,20 do 
        DataPet = DataPet.."0".."\n"
    end
	for i2 = 1,10 do
		local handle = openfile("./XYD_DataBase/PetSystem/Pet"..tostring(i2).."/"..tostring(Guid)..".txt", "r")
		if handle == nil then
			local handle = openfile("./XYD_DataBase/PetSystem/Pet"..tostring(i2).."/"..tostring(Guid)..".txt", "wb")
		    if nil ~= handle  then
			    write(handle,tostring(DataPet))
			    closefile(handle)
		    end
		end
	end
	--*****************************************¶îÍâÊý¾ÝÊý¾Ý¿â*****************************************
end
--***************************
--ÕäÊÞÌØÊâÊôÐÔÊý¾ÝË¢ÐÂ
--***************************
function x900009_Refresh_SpecialData(sceneId, selfId)
	local Generation = "0,0,0,0,0,0,0,0,0,0,"
	local IsPetHaveEquip = "1,1,1,1,1,1,1,1,1,1"
	local FitValue = "10,20,30,40,50,60,70,80,90,10," --ÈÚºÏ¶È
	local IsGoodsProtect_Pet = "0,0,0,0,0,0,0,0,0,0"
    local Lixing = "0,0,0,0,0,0,0,0,0,0,"
	local Percent_Lx = "0,0,0,0,0,0,0,0,0,0"
    BeginUICommand(sceneId)
		UICommand_AddString(sceneId,x900009_GetPetSpecialData(sceneId,selfId))--ÊôÐÔ¹¥»÷Êý¾Ý
		UICommand_AddString(sceneId,Generation..IsPetHaveEquip)
		UICommand_AddString(sceneId,FitValue..IsGoodsProtect_Pet)
		UICommand_AddString(sceneId,Lixing..Percent_Lx)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201810271)
	return
end
--***************************
--ÕäÊÞ½ø½×Êý¾ÝË¢ÐÂ
--***************************
function x900009_Refresh_UpdateData(sceneId, selfId)
	local JinJieGrade = "0,0,0,0,0,0,0,0,0,0"
	local JinJieLvl = "0,0,0,0,0,0,0,0,0,0"
	local JinJieStr = "0,0,0,0,0,0,0,0,0,0"
	local JinJieSpr = "0,0,0,0,0,0,0,0,0,0"
	local JinJieDex = "0,0,0,0,0,0,0,0,0,0"
	local JinJieCon = "0,0,0,0,0,0,0,0,0,0"
	local JinJieINT = "0,0,0,0,0,0,0,0,0,0"
	
    BeginUICommand(sceneId)
		UICommand_AddString(sceneId,JinJieGrade)
		UICommand_AddString(sceneId,JinJieLvl..JinJieStr)
		UICommand_AddString(sceneId,JinJieSpr..JinJieDex)
		UICommand_AddString(sceneId,JinJieCon..JinJieINT)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201810272)
	return
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900009_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end