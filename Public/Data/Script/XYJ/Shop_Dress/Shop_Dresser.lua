--易容阁
--[BUILD 2019-6-22 12:25:09 XYZ 重写]
--脚本号
x900028_g_ScriptId = 900028
--**********************************
-- 对象易容阁查看
--**********************************
function x900028_TargetEquip_OpenShopDress(sceneId,selfId,nTargetGUID,nobjID)
	if nTargetGUID == nil or tonumber(nTargetGUID) == 0 or tonumber(nTargetGUID) == -1 then
		x900028_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	local targetId = LuaFnGuid2ObjId( sceneId,nTargetGUID)
	if tonumber(targetId) == 0 or tonumber(targetId) == -1 then
		x900028_NotifyTip( sceneId, selfId,"#{ResultText_8}")
	    return
	end
	--幻饰武器
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_WEAPON,GetMissionData(sceneId,targetId,EQUIP_DECO_WEAPON))
	--脸型
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_FACEID,GetHumanFaceModel(sceneId,targetId))
	--发型
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_HAIRID,GetHumanHairModel(sceneId,targetId))
	--头像
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_HEADIMG,LuaFnGetPlayerHeadImage(sceneId,selfId)) --引擎修正
	--获取发色
	local nColor_Ogre = GetHumanHairColor(sceneId,targetId)
	local nRed,nBlue,nGreen = CallScriptFunction(801011, "GetHairColorRGB",sceneId,targetId,nColor_Ogre)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_HAIRCR,nRed)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_HAIRCG,nBlue)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_HAIRCB,nGreen)
	
	local nPossVisualID = GetMissionDataEx(sceneId,targetId,MF_PETPOSS)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,MD_TARGET_DECO_POSSID,nPossVisualID)
	DispatchUICommand(sceneId,selfId, 1000000088)
end
--**********************************
-- 易容阁调整
--**********************************
function x900028_OnChangeYRG(sceneId,selfId,nFaceModel,nHairModel,nHeadImage,nHeadFrame,nHairColor,nPossVisual)
	--首先检查安全时间
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x900028_NotifyTip( sceneId, selfId, "#{GXHDZ_141121_08}" )	
		return
	end
	if nFaceModel == nil or nHairModel == nil or nHeadImage == nil or nHeadFrame == nil or nHairColor == nil or nPossVisual == nil then
		return
	end
	CallScriptFunction(805029, "FinishAdjust_YRG",sceneId,selfId,nFaceModel)
	CallScriptFunction(801010, "FinishAdjust_YRG",sceneId,selfId,nHairModel)
	CallScriptFunction(805030, "FinishAdjust_YRG",sceneId,selfId,nHeadImage)
	CallScriptFunction(892425, "FinishAdjust_YRG",sceneId,selfId,nHeadFrame)
	CallScriptFunction(801011, "ModifyColorIndex",sceneId,selfId,nHairColor)
	CallScriptFunction(889383, "SaveGXHColorRate",sceneId,selfId,nPossVisual)
end
--**********************************
-- 易容阁数据初始化
--**********************************
function x900028_InitShopDresser(sceneId,selfId)
	CallScriptFunction(805029, "InitFaceStyleData",sceneId,selfId)
	CallScriptFunction(801010, "InitHairStyleData",sceneId,selfId)
	CallScriptFunction(805030, "InitHeadStyleData",sceneId,selfId)
	CallScriptFunction(801011, "InitHairColor",sceneId,selfId)
end
--**********************************
-- 打开易容阁
--**********************************
function x900028_OpenShopDresser(sceneId,selfId,targetId)
	
	if targetId == nil or targetId == -1 then
		local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
		local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] 修复VIP等级获取 BY 易青
		--local nVipLevel = LuaFnGetAccoutVipLevel(sceneId,selfId)
		if nVipLevel < 3 then
			--x900028_NotifyTip( sceneId, selfId, "只有逍遥纪VIP3级以上才可使用随身易容阁" )
			--return
		end
	end
	x900028_InitShopDresser(sceneId,selfId)
	BeginUICommand(sceneId)
--		UICommand_AddInt(sceneId,CallScriptFunction(801011, "GetHeadFrameNum",sceneId,selfId) + 1)
		--装饰性武器 2019-7-17 16:57:24
		local nIsDisplay = GetMissionFlag(sceneId,selfId,MF_DECOWEAPON_DISPLAY)
		if nIsDisplay == 0 then
			nIsDisplay = 1;
		elseif nIsDisplay == 1 then
			nIsDisplay = 0;
		end
		UICommand_AddInt(sceneId,nIsDisplay)
		--兽魂附体
		local nPossVisualID = GetMissionDataEx(sceneId,selfId,MF_PETPOSS)
		UICommand_AddInt(sceneId,nPossVisualID)
		--头像框特写
		local nIndexDataStr,nIndexTimeStr = CallScriptFunction(892425, "OpenSelectHeadFrame_YRG",sceneId,selfId)
		UICommand_AddString(sceneId,nIndexDataStr)
		UICommand_AddString(sceneId,nIndexTimeStr)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201812141)
end
--**********************************
-- 易容阁关闭
--**********************************
function x900028_OnCloseShopDresser(sceneId,selfId)
	if HaveItemInBag(sceneId,selfId,10211001) == 1 then
		DelItem(sceneId,selfId,10211001,1)
	end
end
--**********************************
-- 醒目提示
--**********************************
function x900028_NotifyTip( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
