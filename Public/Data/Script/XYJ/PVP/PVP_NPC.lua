--ÊÔ½£ÌìÏÂ NPC
--åÐÒ£×ÓÔ­´´ Õ½¶·ºËÐÄ·Ù¾¡Ç¦»ªÔ­´´
--QQ857904341
--2019-9-9 19:53:05 ÐÞÕý£¬µÈ¼¶²»×ã²»ÏÔÊ¾Ïà¹ØÑ¡Ôñ
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
x980001_g_ScriptId = 980001;
function x980001_OnDefaultEvent( sceneId, selfId,targetId )
	--ÂåÑô 110 119 ÁúÌÚ¼¶
	--ËÕÖÝ 90  109 »¢Ð¥¼¶
	--´óÀí 80  89  Ó¥Ñï¼¶
	BeginEvent(sceneId)
		local nNeedLevel = 0
--		if sceneId == 0 then
--			AddText(sceneId,"#{BWDH_180804_21}")
--			nNeedLevel = 110
--		end
--		if sceneId == 1 then
--			AddText(sceneId,"#{BWDH_180804_09}")
--			nNeedLevel = 90
--		end
--		if sceneId == 2 then
--			AddText(sceneId,"#{BWDH_180804_20}")
--			nNeedLevel = 80
--		end
		nNeedLevel = 80
		AddText(sceneId,"    #WThiên hÕ s½ ð¸nh, Chí tôn TÕi v¸. Cái vån Vß½ng giä nhß t¥n hoàng hán Võ giä, giai C¥u ðßþc Dûng sî L¤y Uy hiªp TÑ phß½ng. Ð£c truy«n ngô quân Ý chï, chú Hoàng kim Ðài, tri®u Thiên hÕ Anh hùng Thí kiªm vu thßþng.#r h÷c Có Nh§p môn phân Trß¾c sau, hi®p L¤y C¤p ð¸nh Cänh gi¾i, Lúc này Là #GC¤p 110 Ðªn C¤p 119 #WHi®p sî T± chÑc #GC¤p Long Ð¢ng #Wdi­n Võ Thi ð¤u, Cu¯i cùng Dùng võ Danh sách.")
		local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
		if nCurrentTime <= GMDATA_SJTX_SAIJI_END and nCurrentTime >= GMDATA_SJTX_SAIJI_START then
			if GetLevel(sceneId,selfId) >= nNeedLevel then
				if sceneId == 0 then
					AddNumText( sceneId, x980001_g_ScriptId, "Tham gia di­n Võ Thi ð¤u (".."#{BWDH_180804_14}"..")",6, 1 )
				end
				if sceneId == 1 then
					AddNumText( sceneId, x980001_g_ScriptId, "Tham gia di­n Võ Thi ð¤u (".."#{BWDH_180804_13}"..")",6, 1 )
				end
				if sceneId == 2 then
					AddNumText( sceneId, x980001_g_ScriptId, "Tham gia di­n Võ Thi ð¤u (".."#{BWDH_180804_12}"..")",6, 1 )
				end
			end
		end
		--Èü¼¾½±ÀøÌáÇ°½áËã
		if GetMissionFlag(sceneId,selfId,MF_SJTX_IsLeveUpToGetPrize) == 1 then
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_214}", 6, 7 ) 
		end
		--Èü¼¾½±ÀøÕýÊ½½áËã
		if GetMissionFlag(sceneId,selfId,MF_SJTX_SeasonPrize) == 1 then
			AddNumText( sceneId, x980001_g_ScriptId, "#GLînh Ph¥n thß·ng Mùa", 6, 8 )
		end
		if GetLevel(sceneId,selfId) >= nNeedLevel then
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_16}", 6, 2 )	--¶ÎÎ»   ok
		end
		AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_15}", 6, 3 ) 	--ÖÜ½±Àø ok
		AddNumText( sceneId, x980001_g_ScriptId, "#{DWSD_180817_1}", 6, 4 )	--Ãû½£   
		AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_01}", 6, 5 )	--ÅÅÐÐ°ñ
		AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_66}", 11, 6 )	--¶ÎÎ» ok
		--AddNumText( sceneId, x980001_g_ScriptId, "#G²âÊÔ¶Ë¿Ú", 11, 888 )	--²âÊÔ½Ó¿Ú
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function SetLevelSJTX(sceneId,selfId,nBig,nSmall)
	--228
	--½±Àø3 Áì½±¾ÍÊÇ>=1£¬Ã»ÓÐ¾ÍÊÇ0 
	--½±Àø2
	--½±Àø1
	--Ó¥Ñï¼¶2
	--local nData = GetMissionData(sceneId,selfId,SJTX_DUANWEI)
	--¶ÎÎ»ÐÅÏ¢ 000 »¹Ê£5Î»
	--Ó¥Ñï¼¶1
	--»¢Ð¥¼¶2
	--»¢Ð¥¼¶1
	--ÁúÌÚ¼¶2
	--ÁúÌÚ¼¶1
	--¶ÎÎ»int 1-6
	--µÈ¼¶ int 1-5
	--ÐÇÐÇ int 
	--SetMissionData(sceneId,selfId,SJTX_DUANWEI,0)
	--x980001_NotifyTips( sceneId, selfId, nData )
		local nScoreData = ""
		local nScoreDataTab = {4,6,10,6}
		BeginUICommand( sceneId )
			UICommand_AddInt(sceneId,0) --0Ê¤Àû 1¹Ò²Ê 
			UICommand_AddInt(sceneId,0) --Ô­À´µÄ×î´óÎäÓþÖµ
			UICommand_AddInt(sceneId,5)--Ô­À´µÄL1
			UICommand_AddInt(sceneId,2)--Ô­À´µÄL2
			UICommand_AddInt(sceneId,0)--Ô­À´µÄÐÇÐÇ	
			UICommand_AddInt(sceneId,4)--»ù´¡·ÖÊý
			UICommand_AddInt(sceneId,10)--¶ªÊ§µÄ·ÖÊý
			UICommand_AddInt(sceneId,5)--ÔâÓöÇ¿µÐ
			UICommand_AddInt(sceneId,6)--Á¬Ê¤¼Ó·Ö
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,2019052201)

--		BeginUICommand( sceneId )
--			UICommand_AddInt(sceneId,2)
--		EndUICommand( sceneId )
--		DispatchUICommand( sceneId, selfId,20180912)
--	NewT = F3.."\n"..F3.."\n";
--	F1 = openfile("./XYD_DataBase/PVP/SJTX_Season.txt","wb");
--	if F1 then
--		write(F1,NewT)
--		closefile(F1);
--	end
end

function x980001_OnEventRequest( sceneId, selfId, targetId, eventId )
    local Num = GetNumText()
	if Num == 888 then
		--SetLevelSJTX(sceneId,selfId)
	end
	if Num == 1 then
		CallScriptFunction(980000, "JoinCuruanWei",sceneId,selfId)
		return
	end
	if Num == 2 then
		BeginUICommand( sceneId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,20181008)
		return
	end
	if Num == 3 then
		CallScriptFunction(980000, "TryToTakePrize_Week", sceneId, selfId,targetId,x980001_g_ScriptId)
		return
	end
	if Num == 4 then
		if GetLevel(sceneId,selfId) < 80 then
			x980001_NotifyTips_W( sceneId, selfId,targetId, "#{DWSD_180817_3}" )
			x980001_NotifyTips( sceneId, selfId, "#{DWSD_180817_3}" )
			return
		end
		local nDuanwei2 = CallScriptFunction(980000, "Lua_GetXbwData",sceneId, selfId,"LevelIndex" ) + 1 --ËùÔÚµÈ¼¶¶Î
		local nDuanwei --¶ÎÎ»
		if nDuanwei2 == 1 then
			nDuanwei = CallScriptFunction(980000, "Lua_GetXbwData",sceneId, selfId,"SeasonHighDuanWei11")
		elseif nDuanwei2 == 2 then
			nDuanwei = CallScriptFunction(980000, "Lua_GetXbwData",sceneId, selfId,"SeasonHighDuanWei21")
		elseif nDuanwei2 == 3 then
			nDuanwei = CallScriptFunction(980000, "Lua_GetXbwData",sceneId, selfId,"SeasonHighDuanWei31")
		end
		--¿ª·Å¶ÎÎ» 2019-10-27 16:08:26 åÐÒ£×Ó
		if nDuanwei ~= 6 then
--			x980001_NotifyTips_W( sceneId, selfId,targetId, "#{DWSD_180817_38}" )
--			x980001_NotifyTips( sceneId, selfId, "#{DWSD_180817_39}" )
--			return
		end
		--x980001_NotifyTips( sceneId, selfId, "nDuanwei "..nDuanwei )
		CallScriptFunction(980000, "OpenDaiBiShop",sceneId,selfId,targetId)
	end
	if Num == 5 then
		CallScriptFunction(980000, "GetRankListInfoByIndex",sceneId,selfId,sceneId + 1)
		return
	end
	if Num == 6 then
		BeginEvent( sceneId )
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_193}", 11, 100 )
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_194}", 11, 101 )
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_195}", 11, 102 )
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWDH_180804_196}", 11, 103 )
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_67}", 11, 104 )
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	--Èü¼¾½±ÀøÌáÈ¡½áËã
	if Num == 7 then
		CallScriptFunction(980000, "GetLeveUpPrize",sceneId,selfId)
		return
	end
	--Èü¼¾½áËã
	if Num == 8 then
		CallScriptFunction(980000, "TryToTakePrize_Season",sceneId,selfId)
		return
	end
	--¹ØÓÚ´°¿Ú
	if Num == 100 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_197}")
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_69}", 6, 6 )
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 101 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_198}")
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_69}", 6, 6 )
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 102 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_199}")
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_69}", 6, 6 )
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 103 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_200}")
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_69}", 6, 6 )
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 104 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWPH_180815_68}")
			AddNumText( sceneId, x980001_g_ScriptId, "#{BWPH_180815_69}", 6, 6 )
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 105 then
		BeginEvent( sceneId )
			AddText(sceneId,"#{BWDH_180804_231}")
    		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	if Num == 106 then
		CallScriptFunction(980000, "TryToTakePrize_Week_Ser", sceneId, selfId)
		return
	end
end
--**********************************
--´°¿ÚÌáÊ¾
--**********************************
function x980001_NotifyTips_W( sceneId, selfId,targetId, Msg )
	BeginEvent( sceneId )
		AddText(sceneId,Msg)
		EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x980001_NotifyTips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
