--¶ÔÏóÐÅÏ¢»ñÈ¡
--build 2019-04-24 19:34:12 åÐÒ£×Ó Q857904341
x900005_g_scriptId = 900005
--**********************************
--¶ÔÏóÕæÔªÅÌ
--**********************************
function x900005_OpenTargetPneuma(sceneId,selfId,TargetID)
	if tonumber(TargetID) == 0 or tonumber(TargetID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local nObjID = LuaFnGuid2ObjId( sceneId,TargetID)
	if tonumber(nObjID) == 0 or tonumber(nObjID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end	
	local objType = GetCharacterType( sceneId, nObjID )
	if objType ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	if LuaFnIsObjValid(sceneId,nObjID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nObjID) ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	CallScriptFunction(990020,"OpenPneumaLayout_Target",sceneId,selfId,nObjID)
	return
end
--**********************************
--¶ÔÏóÍ·Ïñ¿òÊý¾ÝË¢ÐÂ
--**********************************
function x900005_AskTargetFrame(sceneId,selfId,nGuid,nUIcommandId)
	if nUIcommandId == nil or nUIcommandId < 0 then
		return
	end
	if tonumber(nGuid) == 0 or tonumber(nGuid) == -1 then
	    return
	end
	local nObjID = LuaFnGuid2ObjId( sceneId,nGuid)
	if tonumber(nObjID) == 0 or tonumber(nObjID) == -1 then
	    return
	end
	local objType = GetCharacterType( sceneId, nObjID )
	if objType ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId,nObjID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nObjID) ~= 1 then
		return
	end
	SetMissionData(sceneId,selfId,MD_TARTGET_GUID,nObjID)
	local nIndex = GetMissionData(sceneId,nObjID,HEAD_IMAGE)
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nIndex)
    EndUICommand(sceneId)
    DispatchUICommand(sceneId,selfId,nUIcommandId)
end
--**********************************
--¶ÔÏóÉñÆ÷½çÃæ²é¿´
--**********************************
function x900005_GetTargetSuperWeapon9(sceneId,selfId,TargetID)
	if tonumber(TargetID) == 0 or tonumber(TargetID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local nObjID = LuaFnGuid2ObjId( sceneId,TargetID)
	if tonumber(nObjID) == 0 or tonumber(nObjID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local objType = GetCharacterType( sceneId, nObjID )
	if objType ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	if LuaFnIsObjValid(sceneId,nObjID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nObjID) ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	CallScriptFunction( 892471, "SuperWeaponDIYSkill_OpenUI_Target",sceneId,selfId,nObjID)
	return
end
--**********************************
--¶ÔÏó¾­ÂöÐÅÏ¢²é¿´
--**********************************
function x900005_GetTargetJingMaiData(sceneId,selfId,TargetID)
	if tonumber(TargetID) == 0 or tonumber(TargetID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local nObjID = LuaFnGuid2ObjId( sceneId,TargetID)
	if tonumber(nObjID) == 0 or tonumber(nObjID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local objType = GetCharacterType( sceneId, nObjID )
	if objType ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	if LuaFnIsObjValid(sceneId,nObjID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nObjID) ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	CallScriptFunction( 900003, "JingMai_Target",sceneId,selfId,nObjID)
	return
end
--**********************************
--¶ÔÏóÎä»êÐÅÏ¢²é¿´
--**********************************
function x900005_GetTargetWuHunData(sceneId,selfId,TargetID)
	if tonumber(TargetID) == 0 or tonumber(TargetID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")

	    return
	end
	local nObjID = LuaFnGuid2ObjId( sceneId,TargetID)
	if tonumber(nObjID) == 0 or tonumber(nObjID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		
	    return
	end
	local objType = GetCharacterType( sceneId, nObjID )
	if objType ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
				x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	if LuaFnIsObjValid(sceneId,nObjID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nObjID) ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	local nKfsLife = 0
	local nKfsVisual = 0
	local nKfsID = LuaFnGetItemTableIndexByIndex( sceneId, nObjID, 110 )
	if nKfsID ~= 0 then
		nKfsLife = GetBagItemDur(sceneId,nObjID,110)
		nKfsVisual = LuaFnGetEquipVisual(sceneId,nObjID,110)
		
	end
	local _,Creator = LuaFnGetItemCreator(sceneId, nObjID,110);
	if Creator == nil then
		Creator = "0"
	end
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nKfsLife)
		UICommand_AddInt(sceneId,nKfsVisual)
	    UICommand_AddString(sceneId,Creator)
    EndUICommand(sceneId)
    DispatchUICommand(sceneId,selfId,2019012101)
end
--**********************************
--¶ÔÏóÎäÒâÐÅÏ¢²é¿´
--**********************************
function x900005_GetTargetWuYiData(sceneId,selfId,TargetID)
	if tonumber(TargetID) == 0 or tonumber(TargetID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local GuildID = LuaFnGuid2ObjId( sceneId,TargetID)
	if tonumber(GuildID) == 0 or tonumber(GuildID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
end
--**********************************
--¶ÔÏóÕäÊÞÐÅÏ¢²é¿´
--**********************************
function x900005_GetTargetPetData(sceneId,selfId,TargetID)
	if tonumber(TargetID) == 0 or tonumber(TargetID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local nObjID = LuaFnGuid2ObjId( sceneId,TargetID)
	if tonumber(nObjID) == 0 or tonumber(nObjID) == -1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local objType = GetCharacterType( sceneId, nObjID )
	if objType ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
	if LuaFnIsObjValid(sceneId,nObjID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nObjID) ~= 1 then
		x900005_NotifyTip( sceneId, selfId,"#{ResultText_8}")
		return
	end
    local Pet1 = GetMissionData( sceneId, nObjID, EQUIP_PET_HEAD )
    local Pet2 = GetMissionData( sceneId, nObjID, EQUIP_PET_HAND )
    local Pet3 = GetMissionData( sceneId, nObjID, EQUIP_PET_LORI )
    local Pet4 = GetMissionData( sceneId, nObjID, EQUIP_PET_RING )
    local Pet5 = GetMissionData( sceneId, nObjID, EQUIP_PET_HUFU )
	local YuShouPoint = GetMissionData( sceneId, nObjID, YISHOU_POINT )
	BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,Pet1);
		UICommand_AddInt(sceneId,Pet2);
		UICommand_AddInt(sceneId,Pet3);
		UICommand_AddInt(sceneId,Pet4);
		UICommand_AddInt(sceneId,Pet5);
		UICommand_AddInt(sceneId,YuShouPoint);
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId,201901206)
end
--**********************************
--ÓÒ¼ü²Ëµ¥£¬²é¿´¶ÔÏó×ÊÁÏ
--**********************************
function x900005_GetTargetData( sceneId, selfId,nTargetGUID,tapy)
	if nTargetGUID == nil or nTargetGUID < 1000 then
		x900005_NotifyTip( sceneId, selfId, "Møc tiêu ngß¶i ch½i dæ li®u d¸ thß¶ng, vui lòng mµt l¥n næa thu hoÕch ð¯i phß½ng dæ li®u E-TARGET-ID-LONG" )
		return
	end
    local nTargetID = LuaFnGuid2ObjId( sceneId,nTargetGUID)
	if nTargetID == nil or nTargetID <= 0 then
		x900005_NotifyTip( sceneId, selfId, "Møc tiêu ngß¶i ch½i dæ li®u d¸ thß¶ng, vui lòng mµt l¥n næa thu hoÕch ð¯i phß½ng dæ li®u E-TARGET-ID-ILL" )
		return
	end
	--ÐÞÕý 2019-10-28 18:02:50 åÐÒ£×Ó
	local objType = GetCharacterType( sceneId, nTargetID )
	if objType ~= 1 then
		return
	end
	if LuaFnIsObjValid(sceneId,nTargetID) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,nTargetID) ~= 1 then
		return
	end
	LuaFnUpdateMissionDataToClient(sceneId,selfId,0,GetMissionData( sceneId, nTargetID,XYJ_EQUIP_GRADE))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,1,GetMissionData( sceneId, nTargetID,XYJ_EQUIP_GRADE_HISTORY))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,2,GetMissionData( sceneId, nTargetID,SYS_BAIBINGJINGTONG))
	--ÊÔ½£ÌìÏÂ
	LuaFnUpdateMissionDataToClient(sceneId,selfId,33,GetMissionData( sceneId, nTargetID,SJTX_DUANWEI))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,34,GetMissionData( sceneId, nTargetID,SJTX_COUNT))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,35,GetMissionData( sceneId, nTargetID,SJTX_REWARD))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,36,GetMissionData( sceneId, nTargetID,SJTX_WUYUZHI))
	--ÌìÈñµØÅÍÊý¾Ý+´©´ÌÉËº¦
	LuaFnUpdateMissionDataToClient(sceneId,selfId,7,GetMissionData( sceneId, nTargetID,TRDP_DATA))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,5,GetMissionData( sceneId, nTargetID,CHUANCI_SH))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,6,GetMissionData( sceneId, nTargetID,CHUANCI_JM))
	--ÎåÐÐ±¦¼øÊý¾Ý
	for i = 0,5 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,57 + i,GetMissionData( sceneId, nTargetID,186 + i))
	end
	--ÉñÄ¾Íõ¶¦Êý¾Ý
	for i = 0,5 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,39 + i,GetMissionData( sceneId, nTargetID,242 + i))
	end
	LuaFnUpdateMissionDataToClient(sceneId,selfId,37,GetMissionData( sceneId, nTargetID,238))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,38,GetMissionData( sceneId, nTargetID,239))
--	LuaFnXYZEngineInXYJ(sceneId,selfId,711,GetMissionData( sceneId, nTargetID,240))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,45,GetMissionData( sceneId, nTargetID,241))
	--ÖÁ×ð×°±¸Êý¾Ý	
	local TDWQ1,TDWQ2 = x900005_GetWQTDtem(sceneId,selfId,nTargetID)	
	LuaFnUpdateMissionDataToClient(sceneId,selfId,3,TDWQ1)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,4,TDWQ2)
	--Íò±¦ËæÉí»»Êý¾Ý
	for i = 0,23 do --32
		LuaFnUpdateMissionDataToClient(sceneId,selfId,9 + i,GetMissionData( sceneId, nTargetID,312 + i))
	end
	--ÖÁ×ð×°±¸ÐÅÏ¢
	LuaFnUpdateMissionDataToClient(sceneId,selfId,8,GetMissionData(sceneId,nTargetID,EQUIP_ZHIZUN))
	--ÎäÒâÊý¾Ý
	for i = 0,10 do
		LuaFnUpdateMissionDataToClient(sceneId,selfId,46 + i,GetMissionData( sceneId, nTargetID,263 + i))
	end
    DispatchUICommand(sceneId,selfId,201810071)
end
function x900005_GetWQTDtem(sceneId,selfId,nTargetID)
       local handle = openfile("./XYD_DataBase/WQTDtem/"..tostring(LuaFnObjId2Guid(sceneId,nTargetID))..".txt", "r")	   
	   if handle == nil then
          closefile(handle) 	   
	      return 0,0
	   end
	   local Data_Line = read(handle, "*l")
	   local _,_,nUM1,nUM2 = strfind(Data_Line,"(.*),(.*)")
	   closefile(handle)
	   if nUM1 ~= nil and nUM2 ~= nil then	      
	      return tonumber(nUM1),tonumber(nUM2)
	   end
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900005_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end