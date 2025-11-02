--By.·Ù¾¡Ç¦»ª
--½ö¹©ÓéÀÖ½»Á÷
--½Å±¾ÄÚÈÝ:ÎÞÑÂ×Ó
x760115_g_ScriptId = 760115
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x760115_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{KVKNPCJ_140305_15}")
		CallScriptFunction( 196048, "OnEnumerate", sceneId, selfId, targetId )
		CallScriptFunction( 196049, "OnEnumerate", sceneId, selfId, targetId )
		AddNumText( sceneId, x760115_g_ScriptId, "#{AZJL_120803_02}", 6, 1004 )
		AddNumText( sceneId, x760115_g_ScriptId, "#{AZJL_120803_03}", 11, 1005 )
		AddNumText( sceneId, x760115_g_ScriptId, "#{HDYD_120822_165}", 11, 1006 )
		AddNumText( sceneId, x760115_g_ScriptId, "#{HDYD_120822_166}", 11, 1007 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x760115_OnEventRequest( sceneId, selfId, targetId, eventId )
	if eventId == 196048 or eventId == 196049 then
		CallScriptFunction( eventId, "OnDefaultEvent", sceneId, selfId, targetId )
		return
	end
	local FjqhId = GetNumText();
	if FjqhId == 1004 then
		BeginEvent(sceneId)
		AddText(sceneId,"#{AZJL_120803_28}")
		AddItemDemand( sceneId, 30505818, 1 )
		EndEvent(sceneId)
		DispatchMissionContinueInfo(sceneId,selfId,targetId, x760115_g_ScriptId, 0)
		return
	end
	if FjqhId == 1005 then
		BeginEvent( sceneId )
		AddText(sceneId,"#{AZJL_120803_21}")
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if FjqhId == 1006 then
		BeginEvent( sceneId )
		AddText(sceneId,"#{HDYD_120822_167}")
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if FjqhId == 1007 then
		BeginEvent( sceneId )
		AddText(sceneId,"#{HDYD_120822_168}")
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
end
--**********************************
--½ÓÊÜ´ËNPCµÄÈÎÎñ
--**********************************
function x760115_OnMissionAccept( sceneId, selfId, targetId, Par )
	if Par == 196048 or Par == 196049 then
		CallScriptFunction( Par, "OnAccept", sceneId, selfId )
		return
	end
end

--**********************************
--¾Ü¾ø´ËNPCµÄÈÎÎñ
--**********************************
function x760115_OnMissionRefuse( sceneId, selfId, targetId, Par )
	--¾Ü¾øÖ®ºó£¬Òª·µ»ØNPCµÄÊÂ¼þÁÐ±í
	if Par == 196048 or Par == 196049 then
		x760115_OnDefaultEvent( sceneId, selfId, targetId )
		return
	end
end

--**********************************
--¼ÌÐø£¨ÒÑ¾­½ÓÁËÈÎÎñ£©
--**********************************
function x760115_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	if missionScriptId == 196048 or missionScriptId == 196049 then
		CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
		return
	end
end
--**********************************
--Ìá½»ÒÑ×öÍêµÄÈÎÎñ
--**********************************
function x760115_OnMissionSubmit( sceneId, selfId, targetId, Par0, Par1 )
	if Par0 == x760115_g_ScriptId then
		local nCurNum1 = LuaFnGetAvailableItemCount(sceneId, selfId, 30505821)
		local nCurNum2 = LuaFnGetAvailableItemCount(sceneId, selfId, 30505822)
		if nCurNum1 + nCurNum2 < 3 then
			local msg = format("Thiªu #{ITEM_%d}",30505821)
			x760115_Box( sceneId,selfId,targetId,msg )
			return
		end
		BeginAddItem( sceneId )
		AddItem( sceneId, 30505818, 1 )
		local nSpace = EndAddItem( sceneId, selfId )
		if nSpace <= 0 then return end
		local nDel;
		if nCurNum1 >= 3 then
			nDel = LuaFnDelAvailableItem(sceneId,selfId,30505821,3);
		else
			if nCurNum1 > 0 then
				nDel = LuaFnDelAvailableItem(sceneId,selfId,30505821,nCurNum1);
				if nDel ~= 1 then
					local msg = format("Vui lòng ki¬m tra #{ITEM_%d} không có ho£c ðã thêm khóa!",30505821)
					x760115_Box( sceneId,selfId,targetId,msg )
					return 
				end
			end
			nDel = LuaFnDelAvailableItem(sceneId,selfId,30505822,3-nCurNum1);
		end
		if nDel == 1 then
			AddItemListToHuman(sceneId,selfId)
			local msg = format("Ð±i thành công, các hÕ ðÕt ðßþc #{ITEM_%d}",30505818)
			x760115_Box( sceneId,selfId,targetId,msg )
		else
			local msg = format("Vui lòng ki¬m tra #{ITEM_%d} không có ho£c ðã thêm khóa!",30505821)
			x760115_Box( sceneId,selfId,targetId,msg )
		end
		return
	elseif Par0 == 196048 or Par0 == 196049 then
		CallScriptFunction( Par0, "OnSubmit", sceneId, selfId, targetId, Par1 )
		return
	end
end

--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x760115_OnDie( sceneId, selfId, killerId )
end

--**********************************
--Ê±ÖÓÊÂ¼þ
--**********************************
-- function x760115_OnCharacterTimer( sceneId, selfId, dataId, nowtime )
--³¡¾°ºÅ£¬ObjID£¬¹ÖÎï±íºÅ£¬Ê±¼äÖµ(ºÁÃë)

-- end
function x760115_Box( sceneId, selfId, targetId, Box )
	BeginEvent( sceneId )
	AddText( sceneId, Box )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

function x760115_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

