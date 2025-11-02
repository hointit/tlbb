--ËÕÖÝNPC
--ÕÅÔñ¶Ë
--Ò»°ã

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
-- function x001011_OnDefaultEvent( sceneId, selfId,targetId )
	-- BeginEvent(sceneId)
		-- AddText(sceneId,"  ÔÙ¹ý¼¸ÈÕ¾ÍÊÇÇåÃ÷½ÚÁË£¬ÄÇÊ±ºòËÕÖÝÂëÍ·¿Ï¶¨»áÈÈÄÖÎÞ±È¡£ÈôÄÜ°ÑÕâËÕÖÝµÄÃÀ¾°¸¶ÓÚµ¤ÇàÖ®ÖÐ£¬ÄÇ¸Ã¶àºÃ°¡£¡")
	-- EndEvent(sceneId)
	-- DispatchEventList(sceneId,selfId,targetId)
-- end



--**********************************
--ÊÂ¼þÁÐ±í 
--**********************************
function x001011_OnDefaultEvent( sceneId, selfId,targetId )
    local nam = LuaFnGetName( sceneId, selfId )
    if nam ~="D¸ch Thanh LO" and nam ~="áo ð£c b¤t nång mÕn" then
		AddText( sceneId, " m¤y ngày næa chính là tiªt thanh minh , khi ðó Tô Châu bªn tàu khÆng ð¸nh hµi náo nhi®t vô cùng. Nªu có th¬ ðem cái này Tô Châu cüa cänh ð©p phó ðan thanh bên trong, th§t là t¯t biªt bao A! " )
        return
    end
    BeginEvent( sceneId )
          AddText(sceneId,"GM kh¯ng chª ðài, có th¬ sØ døng GM chÑc nång. ") 
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Bäo trì thông cáo", 6, 10 )
          AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Thêm nhóm thông báo", 6, 11 )
          AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Dành cho v§t ph¦m", 6, 13 )
          AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Tång kinh nghi®m", 6, 14 )
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Ki¬m tra buff", 6, 15 )
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Xóa buff", 6, 16 )
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Ki¬m tra hi®n tÕi Bän Ð° nhân s¯", 6,17)
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00TÕo boss npc", 6,18)
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00Xóa boss npc", 6,19)
		  AddNumText( sceneId, x001011_g_scriptId, "#cffcc00ki¬m tra toàn cøc lßþng biªn ð±i", 6,20)
        EndEvent(sceneId)
        DispatchEventList(sceneId,selfId,targetId)

  end


--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x001011_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText()  == 10 then
        local    str    = format ("@*;SrvMsg;SCA:Máy chü bình thß¶ng bäo trì kh·i ðµng lÕi, bäo trì th¶i gian 5-15 phút, vui lòng m÷i ngß¶i an toàn logout, phòng ng×a dæ li®u m¤t ði! " )
        BeginEvent( sceneId )
        AddGlobalCountNews( sceneId, str )
        EndEvent( sceneId )
        DispatchEventList( sceneId, selfId, targetId )
    end
	
	if GetNumText()  == 11 then
        local    str    = format ("@*;SrvMsg;SCA:Máy chü trß¶ng kÏ m·, hy v÷ng m÷i ngß¶i vui vë! " )
        BeginEvent( sceneId )
        AddGlobalCountNews( sceneId, str )
        EndEvent( sceneId )
        DispatchEventList( sceneId, selfId, targetId )
    end

	if GetNumText() == 13 then			
				-- ÅúÁ¿·¢ÎïÆ·
				--for i = 1,100 do
				 TryRecieveItem( sceneId, selfId, 39901017, 1)
				-- TryRecieveItem( sceneId, selfId, 38002042, 1)
				-- TryRecieveItem( sceneId, selfId, 38002044, 1)
				 
				-- end
				

				--TryRecieveItem( sceneId, selfId, 20501003, 1)

			  --TryRecieveItem( sceneId, selfId, 380210001140210001140464, 1)


			  

			  
            return
    end

	if GetNumText() == 14 then
            -- --LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 56, 0 )
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)
			AddExp(sceneId,selfId,500000)

            return
    end
	
	--¼ì²âµ±Ç°½ÇÉ«ÉíÉÏµÄBUFF
	if GetNumText() == 15 then
	--buff id 0-32598
	local id = 1 
					for id=1,20000 do
						if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, id) == 1   then
							--x001011_NotifyTip( sceneId, selfId, id ) 
							str = format("Nhân v§t t°n tÕi BUFF ID:%s", id);
							AddGlobalCountNews( sceneId, str)
							--return
						end
					end
				
	end
	--È¡ÏûÄ³¸öBUFF
	if GetNumText() == 16 then
		LuaFnCancelSpecificImpact(sceneId, selfId, 10488 )
		AddGlobalCountNews( sceneId, "Xóa nhân v§t buff thành công")
	end

	--²éÑ¯µ±Ç°³¡¾°´æÔÚµÄÈËÊý
	if GetNumText() == 17 then
		local memberCount = LuaFnGetCopyScene_HumanCount(sceneId)
		local memberCount2 = LuaFnGetCopyScene_HumanCount(0)
		AddGlobalCountNews( sceneId,"Hi®n tÕi Tô Châu Bän Ð° nhân s¯:"..memberCount.." ngß¶i")
		AddGlobalCountNews( sceneId,"Hi®n tÕi LÕc Dß½ng Bän Ð° nhân s¯:"..memberCount2.." ngß¶i")
 	end
	
	--´´½¨BOSS
	if GetNumText() == 18 then
		local MstId = LuaFnCreateMonster(sceneId, 16624, 178, 170, 21, -1, -1)
		-- SetCharacterTitle(sceneId, MstId, '#738')
		-- SetCharacterName(sceneId, MstId, 'Ò»ÊåÊå')
		LuaFnCreateMonster(sceneId, 45410, 178, 180, 21, -1, -1)
		AddGlobalCountNews( sceneId,"M§t mã ki¬m tra: TÕi Tô Châu boss tÕo hoàn t¤t")
	  end
	  --É¾³ýboss
	if GetNumText() == 19 then
       local nMonsterNum = GetMonsterCount(sceneId)
       for i=0, nMonsterNum-1 do
        local MonsterId = GetMonsterObjID(sceneId,i)
        local MosDataID = GetMonsterDataID( sceneId, MonsterId )
        if MosDataID == 16624 or MosDataID == 45410 then
            --Çå¹Ö
           LuaFnDeleteMonster(sceneId, MonsterId)
        end       
      end
		  AddGlobalCountNews( sceneId,"M§t mã ki¬m tra: TÕi Tô Châu boss xóa hoàn t¤t")
	end
	
	--ÁÙÊ±²âÊÔ
	if GetNumText()  == 20 then
		CallScriptFunction((920310), "XiaoXiang_ServerCall",sceneId, 3000, 1 )
	end
end