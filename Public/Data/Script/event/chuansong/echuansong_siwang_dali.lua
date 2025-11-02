--Íæ¼Ò½øÈëÒ»¸ö area Ê±´¥·¢
function x400928_OnEnterArea( sceneId, selfId )
	
	   if LuaFnGetLevel( sceneId, selfId )  ==0 then
			BroadMsgByChatPipe( sceneId, selfId, "M÷i ngß¶i chú ý, ngß¶i ch½i "..GetName(sceneId, selfId ).." Có 1 cái SB, thñc sñ ðªn ðây ð¬ l¤y mµt s¯ thÑ và · lÕi ð¸a phü", 4 )
		return
	   end
	CallScriptFunction((400900), "TransferFunc",sceneId, selfId, 2,241,148)
end

--Íæ¼ÒÔÚÒ»¸ö area ´ôÁËÒ»¶ÎÊ±¼äÃ»×ßÔò¶¨Ê±´¥·¢
function x400928_OnTimer( sceneId, selfId )
	-- ºÁÃë£¬¿´ÔÚÕâ¸ö area Í£Áô¶à¾ÃÁË
	StandingTime = QueryAreaStandingTime( sceneId, selfId )
	-- 5ÃëºóÈÔÎ´´«ËÍ
	if StandingTime >= 5000 then
		x400928_OnEnterArea( sceneId, selfId )
		ResetAreaStandingTime( sceneId, selfId, 0 )
	end
end

--Íæ¼ÒÀë¿ªÒ»¸ö area Ê±´¥·¢
function x400928_OnLeaveArea( sceneId, selfId )
end
