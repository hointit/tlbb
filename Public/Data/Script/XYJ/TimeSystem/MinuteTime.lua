--½Å±¾ºÅ
x999997_g_scriptId = 999997
--´Ë´¦Ê±ÖÓÇ£ÒýÎªÒ»·ÖÖÓ»Øµ÷Ò»´Î
x999997_g_TongTianTa = {581,582,583,584,585}
--**********************************
--Ê±ÖÓÇ£Òý
--**********************************
function x999997_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--ÅÝµã´úÂë 2019-10-27 19:21:56 åÐÒ£×Ó
--	local nHumanCount = LuaFnGetCopyScene_HumanCount(0)
--	for i=0, nHumanCount - 1 do
--		local nHumanId = LuaFnGetCopyScene_HumanObjId(0, i)
--		if nHumanId ~= nil and nHumanId > 14999 and nHumanId < 29999 then
--			YuanBao(0,nHumanId,nHumanId,1,20000)
--		end
--	end
	
	local nHour = GetHour()--Ð¡Ê±
	local nMinute = GetMinute()--·ÖÖÓ
	local nWeek = GetTodayWeek()--ÐÇÆÚ¼¸
	--Îå·½¾µ¿ªÆô
	if (nHour == 16 and nMinute == 00) or (nHour == 20 and nMinute == 00) then
		CallScriptFunction(893087,"StartJiuCengYaoTa",sceneId,selfId)
	end
	--Í¨ÌìËþÐû´«
	local nTon
	if nWeek == 1 or nWeek == 3 or nWeek == 5 then
		if nHour == 20 and nMinute == 20 then
			AddGlobalCountNews( sceneId,"#{KVKTTT_110712_01}");
		elseif nHour == 20 and nMinute == 30 then
			LuaFnSendScrollInfo(sceneId,"#{KVKTTT_110712_02}");
		elseif nHour == 22 and nMinute == 15 then
			--±ÕËþ¹«¸æ
			AddGlobalCountNews( sceneId,"#{KVKTTT_110712_03}")
		elseif nHour == 22 and nMinute == 29 then
			AddGlobalCountNews( sceneId,"#{KVKTTT_110712_04}")
		elseif nHour == 22 and nMinute == 30 then
			CallScriptFunction(889432,"CloseKVKTTT",sceneId,selfId)
		end
	end
	--ËÎÁÉ´óÕ½µÄÐû´«
	if nWeek == 2 or nWeek == 5 then
		if nHour == 19 and nMinute == 25 then
			LuaFnSendScrollInfo(sceneId,"#{SLDZ_100805_60}")
		end
		if nHour == 19 and nMinute == 30 then
			LuaFnSendScrollInfo(sceneId,"#{SLDZ_100805_61}")
		end
		if nHour == 20 and nMinute == 30 then
			LuaFnSendScrollInfo(sceneId,"#{SLDZ_100805_62}")
		end
	end
	--ÈºÐÛ·âÉÍµÄÐû´«
	if nWeek == 7 then
		--15:10·Ö¿ªÊ¼±¨Ãû 15:25½ØÖ¹
		if nHour == 15 and nMinute == 5 then
			LuaFnSendScrollInfo(sceneId,"#{BHSDZ_150310_1}")
		end
		if nHour == 15 and nMinute == 10 then
			LuaFnSendScrollInfo(sceneId,"#{BHSDZ_150310_2}")
		end
		if nHour == 15 and nMinute == 26 then
			LuaFnSendScrollInfo(sceneId,"#{BHSDZ_150310_3}")
		end
	end
	--ÆÕÍ¨¹ö¶¯ÐÅÏ¢
    if mod(nHour,3) == 0 and GetMinute() == 17 then
		local strText = "#cFF0000ti¬u thiªp sî:#Hngß¶i ch½i ðÕt t¾i c¤p 30 tr· lên, m²i ngày có th¬ tÕi #G ÐÕi Lý #H tr°ng hoa ðÕi sß #GA Lí #{_INFOAIM185,65,2, A Lí }#H ð¬ lînh hoa chüng, tr°ng tr÷t xu¤t xinh ð©p hoa tß½i, t§p t« nh¤t ð¸nh s¯ lßþng  #GHoa H°ng Ba Tß  #H, còn có th¬ ð±i h§u hînh ph¥n thß·ng"
        AddGlobalCountNews( sceneId,strText)
 	elseif mod(nHour,3) == 1 and GetMinute() == 17 then
		local strText = "#cFF0000ti¬u thiªp sî:#Hngß¶i ch½i  ðÕt t¾i c¤p 30 tr· lên, m²i ngày có th¬ tÕi #b Tô Châu #G Lß½ng ÐÕo Sî #{_INFOAIM281,276,1, Lß½ng ÐÕo Sî }#H ð¬ lînh #G Mµt ngàn linh mµt cái nguy®n v÷ng #H nhi®m vø, thông qua giªt phó bän boss thu th§p #G nguy®n linh tuy«n #H tiªn vào Thái H° hÑa nguy®n, có th¬ ðÕt ðßþc h§u hînh ph¥n thß·ng"
        AddGlobalCountNews( sceneId,strText)
 	elseif mod(nHour,3) == 2 and GetMinute() == 17 then
		local strText = "#cFF0000ti¬u thiªp sî:#Hngß¶i ch½i ðÕt t¾i 3 c¤p 5 tr· lên, có th¬ tÕi #b ÐÕi Lý #G Chúc Phú Quý #{_INFOAIM149,121,2, Chúc Phú Quý }#H ð¬ lînh #G ti«n lß½ng nhi®m vø #H, hàng tu¥n hoàn thành ti«n lß½ng nhi®m vø, có th¬ ðÕt ðßþc h§u hînh ph¥n thß·ng!"
        AddGlobalCountNews( sceneId,strText)
 	elseif mod(nHour,3) == 0 and GetMinute() == 37 then
		local strText = "#cFF0000ti¬u thiªp sî:#Hgiang h° hi¬m ác, xu¤t môn kháo b¢ng hæu, nªu các hÕ tÕi trò ch½i trung có cùng chung chí hß¾ng  b¢ng hæu, có th¬ dçn h¡n khÑ #b LÕc Dß½ng #GTr¥n Phu Chi #{_INFOAIM240,203,0, Chúc Phú Quý }#H ð¬ kªt nghîa kim lan, kªt bái sau ðó có th¬ kích hoÕt #G kim lan tr§n pháp #H kÛ nång, m²i ngày còn có th¬ mi­n phí lînh ði¬m tình nghîa, dùng ð¬ thång c¤p tr§n pháp"
        AddGlobalCountNews( sceneId,strText)		
    end
	
end
--**********************************
--¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x999997_MsgBox( sceneId, selfId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x999997_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
--¹Ø±Õ¶Ô»°¿ò
--**********************************
function x999997_CloseMe(sceneId, selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)
end



