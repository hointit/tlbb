--Ðé¿Õ»Ã¾µ
--2019-11-3 21:29:12 åÐÒ£×Ó
x890059_g_scriptId = 890059
x890059_g_DanrenFB_ComboList =
{
	[1]={text="#{DRFB_130111_212}", tooltip="#{DRFB_130111_49}",rate=1,message="#{DRFB_130111_52}"},
	[2]={text="#{DRFB_130111_213}", tooltip="#{DRFB_130111_50}",rate=2,message="#{DRFB_130111_53}"},
	[3]={text="#{DRFB_130111_214}", tooltip="#{DRFB_130111_51}",rate=5,message="#{DRFB_130111_54}"},
	[4]={text="#{DRFB_130111_220}", tooltip="#{DRFB_130111_222}",rate=10,message="#{DRFB_130111_249}"},
	[5]={text="#{DRFB_130111_221}", tooltip="#{DRFB_130111_223}",rate=25,message="#{DRFB_130111_250}"},
}
x890059_DanrenFB_Ticket_NoBind=38000527
x890059_DanrenFB_Ticket_Bind=38000528
--**********************************
-- ¿ªÊ¼ÌôÕ½
--**********************************
function x890059_SaoDangChallenge(sceneId,selfId,objId,nRate,nType)
	if objId == nil or GetName(sceneId,objId) == "" then
		x890059_NotifyFailTips( sceneId, selfId, "#{HJYH_151202_32}" )	
		return
	end
	if GetLevel(sceneId,selfId) < 75 then
		x890059_NotifyFailTips( sceneId, selfId, "#{HJYH_151202_33}" )	
		return
	end
	if IsPilferLockFlag(sceneId,selfId) <= 0 then
		x890059_NotifyFailTips( sceneId, selfId, "#{HJYH_151202_36}" )	
		return
	end
	if x890059_g_DanrenFB_ComboList[nType].rate ~= nRate then
		return
	end
	
	local nNeedTicket = nRate * 10
	local nItemNum = LuaFnMtl_GetCostNum(sceneId,selfId,x890059_DanrenFB_Ticket_NoBind,x890059_DanrenFB_Ticket_Bind)
	if nItemNum < nNeedTicket then
		x890059_NotifyFailTips(sceneId,selfId,"#{HJYH_151202_38}")
		return
	end
	--±³°ü¿Õ¼äÌ½²â
	if LuaFnGetPropertyBagSpace(sceneId,selfId) < 1 then
		x890059_NotifyFailTips(sceneId,selfId,"#{HJYH_151202_41}")
		return
	end
	local nLineData = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )
	if nLineData < 1 then
		x890059_NotifyFailTips(sceneId,selfId,"#{HJYH_151202_46}")
		return
	end
	--²ÄÁÏ¿ÉÏûºÄ¶È¼ì²é
	local  nTodayTime = mod(GetMissionDataEx( sceneId, selfId, MD_DANRENFB_DAYTIME ),100)
	local  ItemUseNum = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_ITEMTIME )
	local  nowdata = GetDayTime()
	local  missdata = floor(ItemUseNum/1000)
	if nowdata ~= missdata then
		ItemUseNum = 0
	end
	--Òì³£ÖµÐÞÕý 2019-12-3 12:48:45 åÐÒ£×Ó
	if x890059_g_DanrenFB_ComboList[nLineData + 1] == nil then
		nLineData = 0;
	end
	local cennustimes = (x890059_g_DanrenFB_ComboList[nLineData + 1].rate - nTodayTime) + 25 - mod(ItemUseNum,1000)
	if cennustimes < 0 then
		cennustimes = 0
	end
	if cennustimes < nNeedTicket then
		x890059_NotifyFailTips(sceneId,selfId,"#{HJYH_151202_37}")
		return
	end
	--²ÄÁÏÏûºÄ
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nNeedTicket,x890059_DanrenFB_Ticket_Bind,x890059_DanrenFB_Ticket_NoBind)
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--¿ªÊ¼É¨µ´
	local nCanYeNum = 0;
	local nWuXueValue = 0;
	local nMonsterNum = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )*5 + 5
	if nMonsterNum > 25 then
		nMonsterNum = 25
	end
	
	local nXindeValue = GetMissionDataEx( sceneId, selfId, MD_LILIAN );
	for i = 1,nMonsterNum do
		nWuXueValue = nWuXueValue + (nLineData * 5 + 5 + nLineData * 5 * nRate)
		local dropitem = 0
		local nEnlargeNum = nRate * (nLineData + 1) * 360 + 1000
		local nDropNumber = 1
		if floor(nEnlargeNum/1000) >=50 then 
			nDropNumber =5 
		elseif floor(nEnlargeNum/1000) >=20 then 
			nDropNumber = 4
		elseif floor(nEnlargeNum/1000) >=9 then 
			nDropNumber = 3
		elseif floor(nEnlargeNum/1000) >=3 then 
			nDropNumber = 2	
		elseif floor(nEnlargeNum/1000) >=1 then 
			nDropNumber = 1	
		end
		nCanYeNum = nCanYeNum + nDropNumber;
	end
	if nWuXueValue + nXindeValue > 99999999 then
		SetMissionDataEx( sceneId, selfId,MD_LILIAN,99999999)
		x890059_NotifyFailTips(sceneId,selfId,format("#HCàn quét thành công, võ h÷c tâm ð¡c ðã ðÕt gi¾i hÕn, các hÕ ðÕt ðßþc %s cái bí t¸ch tàn di®p.",nCanYeNum))
	else
		SetMissionDataEx( sceneId, selfId,MD_LILIAN,nXindeValue + nWuXueValue)
		x890059_NotifyFailTips(sceneId,selfId,format("#HCàn quét thành công, các hÕ ðÕt ðßþc %s ði¬m võ h÷c tâm ð¡c,%s cái bí t¸ch tàn di®p.",nWuXueValue,nCanYeNum))
	end
	BeginAddItem(sceneId)
		AddItem( sceneId,38000529, nCanYeNum )
	EndAddItem(sceneId,selfId)
	AddItemListToHuman(sceneId,selfId)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 152, 0)
end
--**********************************
-- É¨µ´
--**********************************
function x890059_BeginChallenge(sceneId,selfId,Msg_1,Msg_2,Msg_3,Msg_4,Msg_5,Msg_6)
	if (not Msg_1) or  (not Msg_2) or  (not Msg_3) or  (not Msg_4) or  (not Msg_5) or  (not Msg_6) then
		return
	end
	if GetLevel(sceneId,selfId) < 75 then
		x890059_NotifyFailTips( sceneId, selfId, "#{DRFB_130111_38}" )
		return
	end
	local nMonsterNum = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )*5 + 5
	if nMonsterNum > 25 then
		nMonsterNum = 25
	end
	--
	if LuaFnHasTeam(sceneId,selfId) == 1 then
		x890059_NotifyFailTips( sceneId, selfId, "#{DRFB_130111_62}" )
		return
	end
	if Msg_6 < 1 or Msg_6 > nMonsterNum or Msg_2 < 1 or Msg_2 > nMonsterNum or Msg_3 < 1 or Msg_3 > nMonsterNum or Msg_4 < 1 or Msg_4 > nMonsterNum or Msg_5 < 1 or Msg_5 > nMonsterNum then
		return
	end
	local nLineData = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )
	local nRateData = mod(Msg_1,100)
	if nLineData < 0 then
		nLineData = 0
	elseif nLineData > 4 then
		nLineData = 4
	end
	local nRate = 0	 
	for i,item in x890059_g_DanrenFB_ComboList do	 
		if item.rate == nRateData then
			nRate = i
			break;
		end
	end
	if nRate == 0 then
		x890059_NotifyFailTips( sceneId, selfId, "Dæ li®u d¸ thß¶ng! Vui lòng mµt l¥n næa tiªn hành lña ch÷n." )
		return
	end
	local nItemNum = LuaFnMtl_GetCostNum(sceneId,selfId,x890059_DanrenFB_Ticket_NoBind,x890059_DanrenFB_Ticket_Bind)
	local nChallangeTime = mod(GetMissionDataEx( sceneId, selfId, MD_DANRENFB_CHANGETIME ),100)
	local nLineData = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_LINE )
	local g_DanrenFB_LeftFreeTimes = 0
	if nLineData < 0 then
		nLineData = 0
	elseif nLineData > 4 then
		nLineData = 4
	end
	if nChallangeTime < x890059_g_DanrenFB_ComboList[nLineData+1].rate then
		g_DanrenFB_LeftFreeTimes = 1
	else
		g_DanrenFB_LeftFreeTimes = 0
	end
	local ticket = (x890059_g_DanrenFB_ComboList[nRate].rate - g_DanrenFB_LeftFreeTimes) * 10
	local ItemUseNum = GetMissionDataEx( sceneId, selfId, MD_DANRENFB_ITEMTIME )
	local cennustimes = (x890059_g_DanrenFB_ComboList[nLineData+1].rate - nChallangeTime) + 25 -- ItemUseNum
	if cennustimes < 0 then	
		x890059_NotifyFailTips( sceneId, selfId, "#{DRFB_130111_216}" )
		return
	end
	if nItemNum < ticket then
		x890059_NotifyFailTips( sceneId, selfId, "#{DRFB_130111_217}" )
		return
	end
	--²ÄÁÏÏûºÄ
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,ticket,x890059_DanrenFB_Ticket_Bind,x890059_DanrenFB_Ticket_NoBind)
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
--	
	local nearmembercount = GetNearTeamCount( sceneId, selfId )
--	local cc =0
--	if nRateData ==1 then 
--		lastDayTime = GetMissionDataEx( sceneId, selfId, WJMISSyy )
--		local CurDayTime = GetDayTime()
--		if CurDayTime > lastDayTime then
--			cc =1
--		end
--		if cc ~= 1 then 
--			x890059_NotifyFailTips( sceneId, selfId, "Ã¿ÌìÖ»ÓÐÒ»´Î»ù´¡´ÎÊý" )	
--			return
--		end		
--		SetMissionDataEx( sceneId, selfId, WJMISSyy,GetDayTime() )	
--	end 	
	CallScriptFunction(890057, "MakeCopyScene", sceneId,selfId,nearmembercount,GetTeamLeader(sceneId,selfId),floor(ticket/10),Msg_2,Msg_3,Msg_4,Msg_5,Msg_6) 
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x890059_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
