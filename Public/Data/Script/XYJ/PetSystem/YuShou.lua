---===================================================
--ÓùÊÞÖ®µÀ
--Author£ºXYZ
--QQ:857904341
---===================================================
x900000_g_scriptId = 900000

--**********************************
--ÓùÊÞ¼Óµã
--**********************************
function x900000_PetMasterActive (sceneId,selfId,nIndex)
	-- XYZ rewrited the function 20180312
	--x900000_NotifyTip( sceneId, selfId,"AAAA")
	if GetLevel(sceneId,selfId) > 84 then  
		  local PointState = GetMissionData(sceneId,selfId,YISHOU_POINT)
		  if nIndex<0 or nIndex >115 then
			x900000_NotifyTip( sceneId, selfId,"Dæ li®u d¸ thß¶ng, vui lòng bÕn ki¬m tra Client cüa bÕn là b¸ phi pháp chïnh sØa!")
			return
		  end
		  if PointState<0 or PointState >116 or PointState == nil then
			x900000_ResultData(sceneId,selfId)
			return
		  end--Resule Data
		  if PointState == nIndex then
				local nQiLin = GetMissionData(sceneId,selfId,YUSHOU_QILING)
				local nLost = x900000_GetQiLinCost(sceneId,selfId,nIndex)
				--x900000_NotifyTip( sceneId, selfId, nLost)
			  if nQiLin>=nLost then
				nQiLin = nQiLin-nLost
				PointState = PointState+1
				SetMissionData(sceneId, selfId, YUSHOU_QILING,nQiLin)
				SetMissionData(sceneId, selfId, YISHOU_POINT,PointState)
				if PointState == 29 or PointState == 58 or PointState == 87 or PointState == 116 then
					local mess ={}
					if PointState == 29 then
						mess[1] = "Chu Tß¾c quyªt"
						mess[2] = "Huy«n Vû quyªt"
					end
					if PointState == 58 then
						mess[1] = "Huy«n Vû quyªt"
						mess[2] = "Thanh long quyªt"
					end
					if PointState == 87 then
						mess[1] = "Thanh long quyªt"
						mess[2] = "BÕch h± quyªt"
					end
					if PointState == 116 then
						local PlayerName = GetName(sceneId,selfId)
						local str = format("#P#{_INFOUSR%s}#PðÕi hi®p say mê ngñ thú chi ðÕo cØu hî, hôm nay c½ duyên thiên giáng, cu¯i cùng l¤y ðßþc hoàn thành, tÑ thánh thú quyªt t¤t cä ð«u n¡m giæ, ít ngày næa sau ðó, kì ngñ hÕ Trân Thú uy danh ti®n ðem quét sÕch giang h°.",PlayerName)
	                    BroadMsgByChatPipe( sceneId, selfId, str, 4 )
					end
					if PointState ~= 116 then
						x900000_NotifyTip( sceneId, selfId, "#HChúc m×ng bÕn ðã ðã kích hoÕt"..mess[1].."quyªt t¤t cä huy®t v¸, hi®n tÕi các hÕ có th¬ tiªp tøc kích hoÕt"..mess[2].."quyªt huy®t v¸.")
						--the world notice is needed emmm....
						local PlayerName = GetName(sceneId,selfId)
						local str = format("#P#{_INFOUSR%s}#PÐÕi hi®p träi qua mµt phen bª quan tu luy®n, chân khí v§n chuy¬n, thª nhßng ðä thông #G%s#Ptoàn bµ huy®t v¸, ngày sau thành tñu, t¤t nhiên không th¬ s¯ lßþng hÕn chª.",PlayerName,mess[1])
	                    BroadMsgByChatPipe( sceneId, selfId, str, 4 )
					else
						x900000_NotifyTip( sceneId, selfId, "#Hchúc m×ng bÕn, t¤t cä ngñ thú huy®t v¸ ðã kích hoÕt.")
					end
				else
					x900000_NotifyTip( sceneId, selfId, "#Hchúc m×ng bÕn ðã kích hoÕt mµt cái huy®t v¸.")
				end
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
				x900000_UpdateLayout( sceneId, selfId, nIndex)
				
			  else
				x900000_NotifyTip( sceneId, selfId, "#Hkhª linh giá tr¸ cüa bÕn thiªu.")
			  end
		  else 
			x900000_NotifyTip( sceneId, selfId,"l²i nµi bµ Code:YuShou_01")
			return	
		  end
	else
		x900000_NotifyTip( sceneId, selfId,"#Hc¤p cüa bÕn thiªu c¤p 85, tÕm th¶i không th¬ sØ døng ngñ thú quyªt.")
	end
  
end
--**********************************
--ÓùÊÞÊý¾Ý³õÊ¼»¯
--**********************************
function x900000_ResultData(sceneId,selfId)
        SetMissionData( sceneId, selfId, YUSHOU_QILING,0)
        SetMissionData( sceneId, selfId, YISHOU_POINT,0)
end
--**********************************
--Éý¼¶ÆõÁéÖµÏûºÄ¼ÆËã
--**********************************
function x900000_GetQiLinCost(sceneId,selfId,p_index)
	--at client it has bug :(
	--wainting to be checked
if p_index>=0 and p_index<=28  then
--ÖìÈ¸»¨·Ñ
     if p_index == 28  then
        return 2000
     else
        local cost = 100+p_index*50
        return cost
     end
end
if p_index>=29 and p_index<=57  then
--ÐþÎä»¨·Ñ
     if p_index == 57  then
        return 5500
     else
        local cost = 1600+(p_index-29)*100
        return cost
     end
end
  if p_index>=58 and p_index<=86  then
--ÇàÁú»¨·Ñ
     if p_index == 86  then
        return 10000
     else
        local cost = 4500+(p_index-58)*150
        return cost
     end
  end
  if p_index>=87 and p_index<=115  then
--°×»¢»¨·Ñ
     if p_index == 115  then
        return 20000
     else
        local cost = 9000+(p_index-87)*200
        return cost
     end
  end

end
--**********************************
--½çÃæË¢ÐÂ
--**********************************
function x900000_UpdateLayout( sceneId, selfId, PointIndex)
  local id = 0

  if PointIndex>=0 and PointIndex<=28 then
    id = 201803041
  end
  if PointIndex>=29 and PointIndex<=57 then
    id = 201803042
  end
  if PointIndex>=58 and PointIndex<=86 then
    id = 201803043
  end
  if PointIndex>=87 and PointIndex<=115 then
    id = 201803044
  end

  if id~=0 then
    BeginUICommand(sceneId)
	   UICommand_AddInt(sceneId,PointIndex);
	   EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,id)
	return
  else
    x900000_NotifyTip( sceneId, selfId,"l²i nµi bµ Code:YuShou_Resresh")
  end

end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x900000_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end