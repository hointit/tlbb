-- µ÷ÊÔ½Å±¾
-- by ÐÄÓïÄÑËß<437723442@qq.com>

-- ½Å±¾ID
x666889_g_scriptId	= 666889
--**********************************
--½»»¥Èë¿Ú
--**********************************
function x666889_OnDefaultEvent(sceneId,selfId)
	if GetNumText() == 1 then
		YuanBao(sceneId,selfId,-1,1,2000000)
		x666889_tips(sceneId, selfId, "Thành công lînh 200 vÕn kim nguyên bäo")
	end
	if GetNumText() == 3 then
		TryRecieveItem(sceneId,selfId,30900125,1)
		x666889_tips(sceneId, selfId, "Phát phóng hoàn t¤t, vui lòng ki¬m tra bên trong b÷c")
	end	 
	if GetNumText() == 4 then
		RestoreHp( sceneId, selfId ) ------ÂúÑª
		RestoreMp( sceneId, selfId ) ------ÂúÆø
		RestoreRage( sceneId, selfId ) ------ÂúÅ­
		x666889_tips(sceneId, selfId, "»Ö¸´³É¹¦")
	end

	if GetNumText() == 7 then
		local    str    = format ("@*;SrvMsg;SCA:LÕc Dß½ng [mã phu nhâ](327,355) ðã ð±i m¾i 68 cái mi­n phí ðµng thái danh hi®u, ðang ki¬m tra nµi bµ, nhanh chóng lînh nào!" )
        -- local    str    = "¸ãÆðÀ´£¡£¡£¡£¡£¡"
        AddGlobalCountNews( sceneId,str )
	end
	if GetNumText() == 6 then
		  LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 2690, 100 )
		-- åÐÒ£¼Í³ÆºÅID
		local titleId = 1125
		-- ¸øÍæ¼Ò¸ü»»³ÆºÅ
		LuaFnAwardTitleEx(sceneId, selfId,titleId,-1)
		LuaFnSetCurTitleEx(sceneId,selfId,titleId)
		-- ÉèÖÃÊôÐÔBUFF£¬Èç¹ûÓÐµÄ»°
		SetMissionData(sceneId,selfId,XYJ_CURRENT_TITLE_EFFECT,titleId)
		-- ¸øÌØÐ§
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x666889_tips(sceneId, selfId, "GM TrÕng thái ðã m·")
	end
	if GetNumText() == 8 then
        AddMoney(sceneId,selfId, 20000000)
        x666889_tips(sceneId, selfId, "Nhân v§t thành công tång 2000 ti«n vàng")
	  end

	  if GetNumText() == 9 then
		LuaFnAddExp(sceneId,selfId, 1000000000)
		x666889_tips( sceneId,selfId,"Nhân v§t thành công tång 1 tri®u kinh nghi®m")
 	 end
	  if GetNumText() == 10 then
		local memberCount = LuaFnGetCopyScene_HumanCount(sceneId)
		x666889_tips( sceneId,selfId,"Hi®n tÕi nhân s¯ Bän Ð°:"..memberCount.." ngß¶i")
 	 end
	  if GetNumText() == 11 then
		local MstId = LuaFnCreateMonster("D¸ch thanh", 43535, 185, 343, 21, 271, 900047)
		SetCharacterTitle(sceneId, MstId, '#738')
		SetCharacterName(sceneId, MstId, 'D¸ch thanh')
		LuaFnCreateMonster("GM Phúc lþi", 16537, 185, 338, 21, 271, 900047)
		LuaFnCreateMonster("Tr°ng cây", 51002, 175, 342, 21, 271, 900047)
		LuaFnCreateMonster("Tr°ng cây", 51002, 194, 342, 21, 271, 900047)
		LuaFnCreateMonster("GM Phúc lþi", 39972, 183, 326, 21, 271, 900047)

		x666889_tips( sceneId,selfId,"»î¶¯BOSS·ÅÖÃÍê±Ï")
	  end
	  if GetNumText() == 12 then
          local nMonsterNum = GetMonsterCount(sceneId)
          for i=0, nMonsterNum-1 do
            local MonsterId = GetMonsterObjID(sceneId,i)
            local MosDataID = GetMonsterDataID( sceneId, MonsterId )
            if MosDataID == 43535 or MosDataID == 16537 or MosDataID == 51002 then
                 --Çå¹Ö
                 LuaFnDeleteMonster(sceneId, MonsterId)
            end       
          end
		x666889_tips( sceneId,selfId,"HoÕt ðµng boss xóa xong")
 	 end

	if GetNumText() == 16 then
		local nMonsterNum = GetMonsterCount(sceneId)
		for i=0, nMonsterNum-1 do
		  local MonsterId = GetMonsterObjID(sceneId,i)
		  local MosDataID = GetMonsterDataID( sceneId, MonsterId )
		  if MosDataID == 42548 or  MosDataID == 16537 or MosDataID == 51002 then
			   --Çå¹Ö
			   LuaFnDeleteMonster(sceneId, MonsterId)
		  end       
		end
		-- Ð£³¡
		LuaFnCreateMonster("Tr°ng cây", 51002, 187, 317, 21, 271, 900047)
		LuaFnCreateMonster("Tr°ng cây", 51002, 198, 332, 21, 271, 900047)
		LuaFnCreateMonster("Tr°ng cây", 51002, 176, 334, 21, 271, 900047)
		-- Ð£³¡Íâ
		LuaFnCreateMonster("Tr°ng cây", 51002, 212, 310, 21, 271, 900047)
		LuaFnCreateMonster("Tr°ng cây", 51002, 211, 338, 21, 271, 900047)
		-- ¹ã³¡
		LuaFnCreateMonster("Tr°ng cây", 51002, 256, 245, 21, 271, 900047)
		-- ±¦Ê¯´òÔì´¦
		LuaFnCreateMonster("Tr°ng cây", 51002, 262, 325, 21, 271, 900047)
		-- »ª¸®Èë¿Ú
		LuaFnCreateMonster("Tr°ng cây", 51002, 194, 289, 21, 271, 900047)
		-- Ç®×¯¿Ú
		LuaFnCreateMonster("Tr°ng cây", 51002, 300, 309, 21, 271, 900047)
		-- ÄÏ³ÇÃÅÍâ
		LuaFnCreateMonster("Tr°ng cây", 51002, 270, 415, 21, 271, 900047)


		-- ¶þÌß½Å 43891
		-- Ê¥µ®Ê÷  43875
		x666889_tips(sceneId, selfId, "LÕc Dß½ng tr°ng cây hoàn thành")
	end

	if GetNumText() == 17 then
		DispatchUICommand(sceneId,selfId,20170503)
	end
	if GetNumText() == 18 then
	-- local JinKeLa = LuaFnJinKeLa(sceneId,selfId,1)
	-- x666889_tips(sceneId, selfId, "Íê³É"..JinKeLa)
	
		-- ÅúÁ¿·¢ÎïÆ·
		-- BeginAddItem(sceneId)
		-- 	AddItem(sceneId, 10156003, 1)
		-- EndAddItem(sceneId,selfId)
		-- AddItemListToHuman(sceneId,selfId)

		-- SetLevel(sceneId, selfId, 119)

		-- Çå¿ÕÉíÉÏËùÓÐBUFF
		-- for i =1 ,50000 do 
		-- 	if  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then 
		-- 		x666889_tips(sceneId, selfId, i)
		-- 		LuaFnCancelSpecificImpact(sceneId, selfId, i)
		-- 	end
		-- end
		
		-- ¸ø¾­ÑéºÍ¹¦Á¦Öµ
		-- LuaFnAddExp(sceneId,selfId, 1000000000)
		-- SetMissionData(sceneId, selfId, XIULIAN_GONGLI, 10000)
		
		-- ×Ô¶¨Òå³ÆºÅ
		 --SetCharacterTitle(sceneId, selfId, '#cFF0000#33ÎÒ°®ÖúÀíÂåÆßÆß#33')

		-- ÓÎÈÐÓÐÓà(¼¼ÄÜÀäÈ´Çå³ý)
		--LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 228, 0 )
		--LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22330, 0 )

		-- local nMonsterNum = GetMonsterCount(sceneId)
		-- for i=0, nMonsterNum-1 do
		--   local MonsterId = GetMonsterObjID(sceneId,i)
		--   local MosDataID = GetMonsterDataID( sceneId, MonsterId )
		--   if MosDataID == 11353 then
		-- 	   --Çå¹Ö
		-- 	   LuaFnDeleteMonster(sceneId, MonsterId)
		--   end       
		-- end

		-- ¿ìËÙ´«ËÍ
		-- ×¯Ô°º£µ×
		-- CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 716, 136, 129, 1 )
		-- Ò»»­¿ªÌì
		-- CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 717, 31, 32, 1 )
		-- ÌÒÔ´Ö®¾³
		-- CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 707, 45, 58, 1 )
		-- ¹ÅÍ­È¸Ì¨
		-- CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 200, 95, 94, 1 )
		-- ÁèÔÆ´ó·ð
		-- CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 201, 59, 59, 1 )
		-- Ç§Øð»ÆÉ½
		-- CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 203, 65, 65, 1 )

		-- ¶¯Ì¬ÌìÆø
			-- 1 Ð¡Óê¡¢2 ´óÓê¡¢3 À×ÕóÓê¡¢4 ÏÂÑ©¡¢
		-- ¶¯Ì¬ÌìÆø
			-- 18 ´ó·çÌìÆø¡¢19 Ð¡Óê(ÐÂ)¡¢20 Ãµ¹å»¨Óê
		-- È«¾°ÑÌ»¨
			-- 5 »¨ÓêõäõÑ¡¢6 ÖñÒ¶ÇàÇà  7 ·ãÒ¶ºìºì¡¢8 »ÆÉ³ÂþÌì 9¡¢²ÆÔ´¹ö¹ö
			-- 10 ÎåÒ»ÀÍ¶¯½ÚÐÇÐÇ¡¢11 ×ÏÉ«»¨°ê¡¢12 ·ÛÉ«»¨°ê¡¢13 »ÆÉ«»¨°ê¡¢14 ½ðÉ«»¨°ê¡¢15 À¶É«»¨°ê¡¢
			-- 16 ÂÌÉ«»¨°ê¡¢20 ÂúÌìÃµ¹å¡¢21 ²ÊÉ«Àñ»¨+»¨°ê(Î´¼û¹ý)¡¢22 ÉúÈÕ¿ìÀÖ¡¢23 ÖÜÄêÇì»¨Èï¡¢24 Î¢Ð¡ÐÇ¹â
			-- 25 ´óÑ©+ÉÁµç¡¢26 ºìÉ«ÉÁµç+ÐÇ»ð+ÈÛ½¬µôÂä¡¢27 ÂúÆÁ»¨¶ä+ÉÁµç¡¢28 ×ÏÉ«ºûµû+ÐÄÐÎ¡¢29 ×ÏÉ«ÐÇÐÇ
		-- ÌØÊâÀà
			-- 30 Õ½¶·¿ªÊ¼
		-- LuaFnSetSceneWeather(sceneId, 26, 1*60*60*1000);


		-- for i =5000 ,5190 do 
		-- 	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, 15000, i) == 1 then
		-- 		LuaFnCancelSpecificImpact(sceneId, 15000, i)
		-- 	end
		-- end


		-- local targetId = 1010000004
		-- local targetObjId = LuaFnGuid2ObjId(sceneId,targetId)

		-- AddGlobalCountNews( sceneId,"#cff99ccÓÉÓÚ#G[ÌìÏÂµÚÒ»]#cff99cc°ï»á²»µÐ#G[ÍõÕßÖ®Ê¦]#cff99cc°ï»áµÄÃÍÁÒ½ø¹¥£¬Àú¾­°ëÐ¡Ê±»ìÕ½ºóÂä»Ä¶øÌÓ¡£#G[ÍõÕßÖ®Ê¦]#cff99cc°ï»áË³ÀûÄÃÏÂ±¾³¡Õ½Æì£¬#G[ÍõÕßÖ®Ê¦]#cff99ccÈ«°ï»áÍæ¼Ò½±Àø#Y[»êÎäÄ§×ð] ¡Á 5£¡" )

		--È¡µÃµ±Ç°³¡¾°ÀïµÄÈËÊý
		-- local RenNum = LuaFnGetCopyScene_HumanCount( sceneId )
		-- for i=0, RenNum-1 do
		-- 	local EveryBodyID = LuaFnGetCopyScene_HumanObjId( sceneId, i )	  --È¡µÃµ±Ç°³¡¾°ÀïÈËµÄobjId
		-- 	if GetName(sceneId, EveryBodyID) == '²âÊÔLua' then
		-- 		SetLevel(sceneId, EveryBodyID, 119)
		-- 		LuaFnSendSpecificImpactToUnit(sceneId, EveryBodyID, EveryBodyID, EveryBodyID, 49, 0)
		-- 	end
		-- end
		-- CallScriptFunction( 002102, "AddSalary", sceneId, selfId,1,9)

		--LuaFnAddSweepPointByID(sceneId, selfId,1,10)
	-- local nInfantLingQu = GetMissionDataEx(sceneId,selfId,MD_InfantLingQu)--¼ì²âÊÇ·ñÁìÈ¡×ÓÅ®
	-- x666889_tips(sceneId, selfId, "³É¹¦ÁìÈ¡200ÍòÔª±¦"..nInfantLingQu)
	-- BeginUICommand( sceneId )
	-- UICommand_AddInt( sceneId, targetId )
	-- EndUICommand( sceneId )
	-- DispatchUICommand( sceneId, selfId, 201408140 )
	
      --SetHumanMenpaiPoint(sceneId, selfId, 10020)
	  -- SetShimenTitle(sceneId, selfId, "Îäµ±ÏÀÊ¿")
	  -- LuaFnDispatchAllTitle(sceneId, selfId)
local LP_Data = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	    local LP_Data =CallScriptFunction( 999994, "GetRLData",sceneId,selfId)
	BroadMsgByChatPipe(sceneId, selfId,"--Bäo ki®n ðµc giäm kháng" ..LP_Data[29]	, 4	);				

	--x666889_tips(sceneId, selfId, "³ÆºÅ:"..aa)
	  
	  -- --Ò»¼üËÄ¿×======================
	-- local tEquipGemTable = {0,1,16,3,4,5,6,7,9,10,12,14,15,17,18,21}
    -- local bagbegin = GetBasicBagStartPos(sceneId, selfId)
    -- local bagend = GetBasicBagEndPos(sceneId, selfId)
    -- for i = 0,10 do
		-- for i=bagbegin, bagend do
			-- local itemIndex = LuaFnGetItemTableIndexByIndex( sceneId, selfId, i )	
			-- if itemIndex>0 then
				-- local ret = LuaFnIsItemLocked( sceneId, selfId, i )
				-- if ret ~= 0 then
					-- return
				-- end	
				-- local EquipType = LuaFnGetBagEquipType( sceneId, selfId, i )	
				-- local find = 0
				-- for j, gem in tEquipGemTable do
					-- if gem == EquipType then
						-- find = 1
					-- end
				-- end
				-- if find == 1 then
					-- local equipMaxGemCount = GetBagGemCount( sceneId, selfId, i )	
					-- local ret = AddBagItemSlot( sceneId, selfId, i )
					-- AddBagItemSlotFour( sceneId, selfId, i )  
					-- equipMaxGemCount = GetBagGemCount( sceneId, selfId, i )

				-- end
			-- end
		-- end
	-- end
	
	
	--XiaoYaoZhi(sceneId,selfId,0,100)
	
	end
	
	
	if GetNumText() == 19 then --´ò¿ªGM¹¤¾ß
		SetMissionFlag(sceneId,selfId,MF_ActiveJuCard,1)
	    CallScriptFunction( 990000, "OpenServerGM",sceneId,selfId)
	end
end


--**********************************
--ÌáÊ¾º¯Êý
--**********************************
function x666889_tips(sceneId, selfId, Tip)
	BeginEvent(sceneId)
		AddText(sceneId, Tip)
	EndEvent(sceneId)
	DispatchMissionTips(sceneId, selfId)
end