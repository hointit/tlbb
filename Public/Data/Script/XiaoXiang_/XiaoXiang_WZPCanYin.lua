--äìÏæÖÆ×÷qq1400003003
x903682_g_ScriptId = 903682

function x903682_OnDefaultEvent( sceneId, selfId,XiaoXiang_targetId )
	local XiaoXiang_W=LuaFnGetItemTableIndexByIndex( sceneId, selfId, XiaoXiang_targetId )
	if XiaoXiang_W>=38004354 and XiaoXiang_W<=38004356 then
		local XiaoXiang_R=GetBagItemTransfer(sceneId,selfId,XiaoXiang_targetId)
		if LuaFnGetAvailableItemCount(sceneId, selfId,XiaoXiang_W)<1 then
			return x903682_NotifyTips(sceneId, selfId, "ÐÕo cø trÕng thái d¸ thß¶ng", 0);
		end
		local XiaoXiang_nDdvc={[38004354]=500,[38004355]=5000,[38004356]=50000,}
		if LuaFnDelAvailableItem(sceneId,selfId, XiaoXiang_W, 1)~=1 then return end
		SetMissionData(sceneId,selfId,XiaoXiang_XJTW,GetMissionData(sceneId,selfId,XiaoXiang_XJTW)+XiaoXiang_nDdvc[XiaoXiang_W])
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x903682_NotifyTips(sceneId, selfId, "SØ døng thành công, tång "..XiaoXiang_nDdvc[XiaoXiang_W].." ði¬m th¬ ngµ", 0);
	end
	if XiaoXiang_W>=38004256 and XiaoXiang_W<=38004353 then
		local XiaoXiang_R=GetBagItemTransfer(sceneId,selfId,XiaoXiang_targetId)
		if LuaFnGetAvailableItemCount(sceneId, selfId,XiaoXiang_W)<1 then
			return x903682_NotifyTips(sceneId, selfId, "ÐÕo cø trÕng thái d¸ thß¶ng", 0);
		end
		if LuaFnDelAvailableItem(sceneId,selfId, XiaoXiang_W, 1)~=1 then return end
		local XiaoXiang_nHwur=x920310_XiaoXiang_GetData(sceneId, selfId, 3,XiaoXiang_W)
		x920310_XiaoXiang_SetData(sceneId, selfId,3,XiaoXiang_W,2,XiaoXiang_nHwur[1]+1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x903682_NotifyTips(sceneId, selfId, "SØ døng thành công, vui lòng m· Vô Tñ Ph± giao di®n ki¬m tra", 0);
	end
	if XiaoXiang_W>=38004517 and XiaoXiang_W<=38004614 then
		local XiaoXiang_R=GetBagItemTransfer(sceneId,selfId,XiaoXiang_targetId)
		if LuaFnGetAvailableItemCount(sceneId, selfId,XiaoXiang_W)<1 then
			return x903682_NotifyTips(sceneId, selfId, "ÐÕo cø trÕng thái d¸ thß¶ng", 0);
		end
		local XiaoXiang_nHwur=x920310_XiaoXiang_GetData(sceneId, selfId, 1,XiaoXiang_W)
		if XiaoXiang_nHwur[1]==1 then
			return x903682_NotifyTips(sceneId, selfId, "Tâm quyªt ðã lînh ngµ", 0);
		end
		if LuaFnDelAvailableItem(sceneId,selfId, XiaoXiang_W, 1)~=1 then return end
		x920310_XiaoXiang_SetData(sceneId, selfId,1,XiaoXiang_W,2,1)
		x920310_XiaoXiang_SetData(sceneId, selfId,1,XiaoXiang_W,3,1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x903682_NotifyTips(sceneId, selfId, "Lînh ngµ tâm quyªt thành công, vui lòng m· Vô Tñ Ph± giao di®n ki¬m tra", 0);
	end
	if (XiaoXiang_W>=38004221 and XiaoXiang_W<=38004247) or XiaoXiang_W==38004620 then
		local XiaoXiang_R=GetBagItemTransfer(sceneId,selfId,XiaoXiang_targetId)
		if LuaFnGetAvailableItemCount(sceneId, selfId,XiaoXiang_W)<1 then
			return x903682_NotifyTips(sceneId, selfId, "ÐÕo cø trÕng thái d¸ thß¶ng", 0);
		end
		local XiaoXiang_nHwur=x920310_XiaoXiang_GetData(sceneId, selfId, 2,XiaoXiang_W)
		if XiaoXiang_nHwur[1]==1 then
			return x903682_NotifyTips(sceneId, selfId, "Bí kÛ ðã h÷c", 0);
		end
		if LuaFnDelAvailableItem(sceneId,selfId, XiaoXiang_W, 1)~=1 then return end
		x920310_XiaoXiang_SetData(sceneId, selfId,2,XiaoXiang_W,2,1)
		x920310_XiaoXiang_SetData(sceneId, selfId,2,XiaoXiang_W,3,1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x903682_NotifyTips(sceneId, selfId, "H÷c bí kÛ thành công, vui lòng m· Vô Tñ Ph± giao di®n ki¬m tra", 0);
	end
end

function x903682_OnEventRequest( sceneId, selfId, targetId, eventId)

end

function x903682_IsSkillLikeScript( sceneId, selfId)
	return 0
end

function x903682_MsgBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
	AddText( sceneId,  msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end

function x903682_NotifyTips(sceneId, selfId, msg)
	BeginEvent( sceneId )
	AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end