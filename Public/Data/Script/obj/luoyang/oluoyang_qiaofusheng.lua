--ÂåÑôNPC
--ÇÇ¸´Ê¢
--ÆÕÍ¨
x000109_g_scriptId=000109

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000109_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  bÕn có mu¯n mình m· cØa ti®m làm ông chü? Ta có th¬ dÕy cho các hÕ.")
		AddNumText(sceneId,x000109_g_scriptId,"Ki¬m tra t¤t cä cØa ti®m",6,2)
		if IsShutout( sceneId, selfId, ONOFF_T_PSHOP ) == 0 then
			AddNumText(sceneId,x000109_g_scriptId,"Thành l§p cØa ti®m cüa mình",6,0)
		else
			AddNumText(sceneId,x000109_g_scriptId,"Hüy bö cØa ti®m cüa tôi",6,7)
		end
		AddNumText(sceneId,x000109_g_scriptId,"Quän lý cØa ti®m cüa mình",6,1)
		AddNumText(sceneId,x000109_g_scriptId,"Ki¬m tra cØa ti®m ðang chu¦n b¸ phá sän",6,3)
		AddNumText(sceneId,x000109_g_scriptId,"Ngß¶i ch½i cØa ti®m gi¾i thi®u",11,6)
		AddNumText(sceneId,x000109_g_scriptId,"V« thu mua nguyên li®u",11,10)

	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************

--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî

--**********************************

function x000109_OnEventRequest( sceneId, selfId, targetId, eventId )

--0.½¨Á¢×Ô¼ºµÄÉÌµê->ÏÔÊ¾½¨µêÌõ¿î->ÓÉ¿Í»§¶ËÇëÇó½¨µê
		if	GetNumText()==0	then

			BeginEvent(sceneId)

				AddText(sceneId,"#{PS_OPEN_SHOP_NOTICE}")

			EndEvent(sceneId)

			DispatchMissionDemandInfo(sceneId,selfId,targetId,x000109_g_scriptId,0,1)


		--1.¹ÜÀí×Ô¼ºcØa ti®m
		elseif	GetNumText()==1	then

			--1.0Í¨¹ýcØa ti®mÃûÀ´ÅÐ¶¨ÊÇ·ñ´ËµêÒÑ¾­´ò¿ª
			strShop0Name = LuaFnGetShopName(sceneId, selfId, 0)
			strShop1Name = LuaFnGetShopName(sceneId, selfId, 1)

			--1.1Ã»cØa ti®mÖ±½Ó·¢´íÎóÌáÊ¾
			if((strShop0Name == "")and(strShop1Name == "")) then
				BeginEvent(sceneId)

					strText = "Thñc xin l²i, ngß½i dß¶ng nhß không có cØa ti®m."

					AddText(sceneId,strText);

				EndEvent(sceneId)

				DispatchMissionTips(sceneId,selfId)

			--1.2ÓÐcØa ti®m¸ù¾Ý²»Í¬Çé¿ö²»Í¬´¦Àí
			else
				--1.2.1ÓÐÁ½¸öcØa ti®m£¬µÈ´ý½øÒ»²½Ñ¡Ôñ
				if((strShop0Name ~= "") and (strShop1Name ~= "")) then
						BeginEvent(sceneId)

							AddText(sceneId,"nga nga, nguyên lai là chß·ng qu¥y cüa ðªn, xin höi bÕn mu¯n ði ðâu gian cØa ti®m nhìn xem?")

							if GetPlayerShopFrezeType(sceneId, selfId, 0) == 1 then
								AddNumText(sceneId,x000109_g_scriptId,"#cCCCCCCcØa ti®m 1  "..strShop0Name,-1,4)
							else
								AddNumText(sceneId,x000109_g_scriptId,"cØa ti®m 1  "..strShop0Name,-1,4)
							end
							if GetPlayerShopFrezeType(sceneId, selfId, 1) == 1 then
								AddNumText(sceneId,x000109_g_scriptId,"#cCCCCCCcØa ti®m 2  "..strShop1Name,-1,5)
							else
								AddNumText(sceneId,x000109_g_scriptId,"cØa ti®m 2  "..strShop1Name,-1,5)
							end

						EndEvent(sceneId)
						DispatchEventList(sceneId,selfId,targetId)

				--1.2.2Ö»ÓÐÒ»¸öÖ±½Ó´ò¿ªÕâ¸ö
				elseif(strShop0Name ~= "") then
						LuaFnOpenPlayerShop(sceneId, selfId, targetId, 0)

				--1.2.3Ö»ÓÐÒ»¸öÖ±½Ó´ò¿ªÕâ¸ö
				elseif(strShop1Name ~= "") then
						LuaFnOpenPlayerShop(sceneId, selfId, targetId, 1)
				end

			end

		--2.²ì¿´ËùÓÐÉÌµêµÄÁÐ±í

		elseif	GetNumText()==2	then

			DispatchPlayerShopList( sceneId, selfId, targetId )

		--3.²ì¿´ËùÓÐÅÌ³öÉÌµêµÄÁÐ±í
		elseif	GetNumText()==3	then

			DispatchPlayerShopSaleOutList( sceneId, selfId, targetId )

		--4.²ì¿´×Ô¼ºÉíÉÏµÄÖ¸¶¨ÉÌµê
		elseif	GetNumText()==4	then

			LuaFnOpenPlayerShop(sceneId, selfId, targetId, 0)

		--5.²ì¿´×Ô¼ºÉíÉÏµÄÖ¸¶¨ÉÌµê
		elseif	GetNumText()==5	then

			LuaFnOpenPlayerShop(sceneId, selfId, targetId, 1)
		
		--6.Íæ¼ÒÉÌµê½éÉÜ
		elseif	GetNumText()==6	then

			BeginEvent(sceneId)
				AddText( sceneId, "#{function_help_048}" )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)

		--7.ÔÙ´ÎÈ·ÈÏÊÇ·ñÉ¾µê
		elseif	GetNumText()==7	then
	
			--1.0Í¨¹ýcØa ti®mÃûÀ´ÅÐ¶¨ÊÇ·ñ´ËµêÒÑ¾­´ò¿ª
			local strShop0Name = LuaFnGetShopName(sceneId, selfId, 0)
			local strShop1Name = LuaFnGetShopName(sceneId, selfId, 1)

			--1.1Ã»cØa ti®mÖ±½Ó·¢´íÎóÌáÊ¾
			if((strShop0Name == "")and(strShop1Name == "")) then
				BeginEvent(sceneId)
					strText = "BÕn ít nh¤t c¥n có ðßþc mµt qu¥y cØa ti®m."
					AddText(sceneId,strText);
				EndEvent(sceneId)
				DispatchMissionTips(sceneId,selfId)
			else
				BeginEvent(sceneId)
					AddText(sceneId,"#{UnregisterShopHelp}")
					AddNumText(sceneId,x000109_g_scriptId,"xác nh§n",6,8)
					AddNumText(sceneId,x000109_g_scriptId,"r¶i khöi",6,9)
				EndEvent(sceneId)
				DispatchEventList(sceneId,selfId,targetId)
			end

		--7.É¾!
		elseif	GetNumText()==8	then
			local canErase = CanErasePlayerShop(sceneId, selfId)
			if(canErase == 1) then
				BeginUICommand(sceneId)
				EndUICommand(sceneId)
				DispatchUICommand(sceneId,selfId, 1000)
				ErasePlayerShop(sceneId,selfId)
				local msg = format("Chúc m×ng bÕn hüy bö thành công, ti«n v¯n bên trong cØa ti®m ðã trä v« cho ngài, vui lòng chú ý ki¬m tra và nh§n.");
				BeginEvent( sceneId )
					AddText( sceneId, msg )
				EndEvent( sceneId )
				DispatchMissionTips( sceneId, selfId )
				
				msg = format("BÕn ðã thành công hüy bö cØa ti®m cá nhân");
				BeginEvent( sceneId )
					AddText( sceneId, msg )
				EndEvent( sceneId )
				DispatchMissionTips( sceneId, selfId )
				
				BeginUICommand(sceneId)
				EndUICommand(sceneId)
				DispatchUICommand(sceneId,selfId, 19810222)
			elseif canErase == -1 then
				local msg = format("cØa ti®m cüa bÕn ðã b¸ ðóng bång.");
				BeginEvent( sceneId )
					AddText( sceneId, msg )
				EndEvent( sceneId )
				DispatchMissionTips( sceneId, selfId )
			else
				local msg = format("trong qu¥y cüa bÕn còn có bán ra thông tin ho£c thu mua thông tin ðang tuyên b¯, vui lòng xóa sau ðó lÕi ðªn.");
				BeginEvent( sceneId )
					AddText( sceneId, msg )
				EndEvent( sceneId )
				DispatchMissionTips( sceneId, selfId )
			end
		elseif	GetNumText()==9	then
			BeginUICommand(sceneId)
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,selfId, 1000)
		elseif	GetNumText()==10	then
			BeginEvent(sceneId)
				AddText( sceneId, "#{function_help_101}" )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end

end



--**********************************

--¼ÌÐø

--**********************************

function x000109_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )

	ApplyPlayerShop( sceneId, selfId, targetId )

end
