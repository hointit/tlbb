--Ω≈±æ∫≈
x990005_g_scriptId = 990005

--**********************************
-- ¬º˛Ωªª•»Îø⁄
--**********************************
function x990005_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId, "    "..GetName(sceneId,selfId)..":#rCh‡o m◊ng thi™u hiÆp ™n, M·y Ch¸ g•n nhﬂ khÙi ph¯c nhﬂ trﬂæc Ban i´u h‡nh.")
		AddNumText( sceneId, x990005_g_scriptId, "#b#cffcc00KÌch tÏnh o’t b‰o ’o c¯ qu˝ hi™m", 1, 2 )		
		AddNumText( sceneId, x990005_g_scriptId, "Ng‚n khØ c¸a ngﬂ∂i chΩi", 1, 695314 )
		AddNumText( sceneId, x990005_g_scriptId, "#G#b–±i ch‚n - Tr˘ng L‚u", 1, 666 )
		AddNumText( sceneId, x990005_g_scriptId, "3D Ph˙c l˛i vßn may", 1, 888 )
		AddNumText( sceneId, x990005_g_scriptId, "–i¨m ta ph¯c h∞i v§n ´ trÚ chΩi", 5, 50 )
		--AddNumText( sceneId, x990005_g_scriptId, "Get missiondata!", 1, 997 )
		--AddNumText( sceneId, x990005_g_scriptId, "Set missiondata!", 1, 991 )
		-- AddNumText( sceneId, x990005_g_scriptId, "KÌch ho’t t‡i ph˙ thÎ (VÙ h’n kim nguyÍn b‰o)", 2, 11 )	
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)

end

--**********************************
-- ¬º˛¡–±Ì—°÷–“ªœÓ
--**********************************
function x990005_OnEventRequest( sceneId, selfId, targetId, eventId)
	--–ﬁ∏¥”Œœ∑Œ Ã‚ºØ∫œ
	if GetNumText() == 50 then
		BeginEvent(sceneId)
			AddText(sceneId, "    "..GetName(sceneId,selfId)..":#rCh‡o m◊ng ™n, nΩi n‡y l‡ b’n ph¯c h∞i c·c lo’i trÚ chΩi nghi nan t’p ch—ng. N™u khÙng th¨ ph¯c h∞i cÛ th¨ liÍn hÆ")
			AddNumText( sceneId, x990005_g_scriptId, "#cFF0000Tu sÿa khÙng th¨ v‡o Quan SΩn H‰i", 1, 1000 )
			AddNumText( sceneId, x990005_g_scriptId, "#cFF0000Tu sÿa Ch‚n NguyÍn cµng thÍm", 1, 998 )
			AddNumText( sceneId, x990005_g_scriptId, "#cFF0000Trang b∏ sÿa chÊa", 1, 1 )		
			AddNumText( sceneId, x990005_g_scriptId, "#cFF0000ThiÍn cÙng s’n ph¯c h∞i", 1, 4 )		
		--	AddNumText( sceneId, x990005_g_scriptId, "T’m th∂i ki¨m tra mßt m„ (khÛa t‡i kho‰n ip)", 1, 999 )
			AddNumText( sceneId, x990005_g_scriptId, "#HT˙i ∞ d˜n d©p to‡n bµ nhanh", 1, 3 )	
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	
	if GetNumText() == 695314 then
		CallScriptFunction( 229026, "OpenJZServerNewData", sceneId, selfId,3)
		return
	end
	
	--–ﬁ∏¥π€…Ω∫£∏±±æ ±º‰
	if GetNumText() == 1000 then
		local lastTime = GetMissionData( sceneId, selfId, XiaoXiang_GuanSanHaiTimes )	--°æ»´æ÷±‰¡ø°ø£¨º¥µ√µΩHuman»´æ÷ ˝æ›øÈ÷–µƒnIndex∏ˆ ˝æ›÷µ
		local lastDayTime,lastDayCount=floor( lastTime/100),mod(lastTime,100) --lastDayTime ◊Ó∫Û“ª¥ŒÀ¢∏±±æµƒ ±º‰ £¨ lastDayCount ƒ«ÃÏÀ¢∏±±æµƒ¥Œ ˝
		x990005_NotifyFailTips( sceneId, selfId,"DÊ liÆu cÛ th¨ gÿi i cho ch¸ nhÛm, •y ¸ dÊ liÆu: "..lastTime)
		x990005_NotifyFailTips( sceneId, selfId,"DÊ liÆu cÛ th¨ gÿi i cho ch¸ nhÛm, ki¨m tra hiÆn t’i ng‡y l‡: "..GetDayTime().."  Ki¨m tra nh‚n vßt"..GetName(sceneId,selfId))
		x990005_NotifyFailTips( sceneId, selfId,"DÊ liÆu cÛ th¨ gÿi i cho ch¸ nhÛm, ng‡y quÈt l•n trﬂæc l‡: "..lastDayTime.."  Ki¨m tra nh‚n vßt"..GetName(sceneId,selfId))
		
		if (lastTime / 10000) > (GetDayTime()/100) then
			local nFinalData = GetDayTime() * 100
			SetMissionData(sceneId,selfId,XiaoXiang_GuanSanHaiTimes,nFinalData);
			x990005_NotifyFailTips( sceneId, selfId," Quan SΩn H‰i dÊ liÆu c¸a b’n c•n ph¯c h∞i, ang ph¯c h∞i....[WXSJ-ERROE -1] - "..(lastTime / 10000).."-"..(GetDayTime()/100).."-"..nFinalData)
		else 
			x990005_NotifyFailTips( sceneId, selfId," Ko cÛ ki¨m tra d∏ thﬂ∂ng, ng‡y mai mæi cÛ th¨ v‡o phÛ b‰n, n™u ng‡y mai khÙng th¨ v‡o, vui lÚng liÍn hÆ ch¸ nhÛm ")
		end
		return
	end
	
	-- ≤‚ ‘”√-------------------------------
	if GetNumText() == 999 then
		-- local TDWQ_maxhp,TDWQ_maxmp,TDWQ_attack_cold,TDWQ_attack_fire,TDWQ_attack_light,TDWQ_attack_poison,TDWQ_attack_p,TDWQ_attack_m,TDWQ_defence_p,TDWQ_defence_m,TDWQ_hit,TDWQ_miss,TDWQ_2attack,TDWQ_str,TDWQ_spr,TDWQ_con,TDWQ_int,TDWQ_dex,TDWQ_all,TDWQ_equip_yuliu,TDWQ_resistother_cold,TDWQ_resistother_fire,TDWQ_resistother_light,TDWQ_resistother_poison = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
		
-- TDWQ_maxhp,TDWQ_maxmp,TDWQ_attack_cold,TDWQ_attack_fire,TDWQ_attack_light,TDWQ_attack_poison,TDWQ_attack_p,TDWQ_attack_m,TDWQ_defence_p,TDWQ_defence_m,TDWQ_hit,TDWQ_miss,TDWQ_2attack,TDWQ_str,TDWQ_spr,TDWQ_con,TDWQ_int,TDWQ_dex,TDWQ_all,TDWQ_equip_yuliu,TDWQ_resistother_cold,TDWQ_resistother_fire,TDWQ_resistother_light,TDWQ_resistother_poison = CallScriptFunction(999991,"GetEuquipAttrForZhiZun",sceneId,selfId)
	
	-- BroadMsgByChatPipe(sceneId, selfId,"--—™…œœﬂ" ..TDWQ_maxhp	, 4	);				
	-- BroadMsgByChatPipe(sceneId, selfId,"--∂æºıøπ" ..TDWQ_resistother_poison	, 4	);				
--===========================================ŒÂ––±¶º¯º”≥…ªÒ»°ø™ º===========================================
	local FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR,FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR,FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF,FE_CC_AT,FE_CC_DE,FE_BLOOD,FE_MINGZHONG = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

		FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR,FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR,FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF,FE_CC_AT,FE_CC_DE,FE_BLOOD,FE_MINGZHONG = CallScriptFunction(990018,"GetFiveElementsData",sceneId,selfId)
	BroadMsgByChatPipe(sceneId, selfId,"--B‰o kiÆn µc gi‰m kh·ng" ..FE_BLOOD	, 4	);				

--===========================================ŒÂ––±¶º¯º”≥…ªÒ»°Ω· ¯===========================================

	end	
	if GetNumText() == 998 then
		---------------Œﬁ◊÷∆◊≤‚ ‘---------------
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpen", sceneId, selfId,1)
		local XiaoXiang_nFbtb,str=XiaoXiang_WZPGetAtt1(sceneId, selfId)										
		local XiaoXiang_nFbtb2,str2=XiaoXiang_WZPGetAtt2(sceneId, selfId)
		x990005_NotifyFailTips( sceneId, selfId, "Ch‚n NguyÍn ph¯c h∞i...T±ng cµng 4 l•n, l•n th— 1 bµ ho‡n th‡nh, to‡n bµ ho‡n th‡nh tÌnh to·n ho‡n th‡nh!! N™u chÔ hi¨n th∏ n‡y nh°c nh∑, vui lÚng ph‰n h∞i l’i ch¸ nhÛm" )				
		local WZP_XSX	=	XiaoXiang_nFbtb[1]+XiaoXiang_nFbtb2[1]--Giæi h’n SL	
		local WZP_GB	=	XiaoXiang_nFbtb[2]+XiaoXiang_nFbtb2[2]--±˘	π•ª˜
		x990005_NotifyFailTips( sceneId, selfId, "Ch‚n NguyÍn ph¯c h∞i...l•n th— 2 trÏnh tÒ ho‡n th‡nh" )	
		local WZP_GH	=	XiaoXiang_nFbtb[3]+XiaoXiang_nFbtb2[3]--ª	π•ª˜
		local WZP_GX	=	XiaoXiang_nFbtb[4]+XiaoXiang_nFbtb2[4]	--–˛	π•ª˜
		local WZP_GD	=	XiaoXiang_nFbtb[5]+XiaoXiang_nFbtb2[5]	--∂æ	π•ª˜
		local WZP_FB	=	XiaoXiang_nFbtb[6]+XiaoXiang_nFbtb2[6]	--±˘	∑¿”˘
		local WZP_FH	=	XiaoXiang_nFbtb[7]+XiaoXiang_nFbtb2[7]	--ª	∑¿”˘
		local WZP_FX	=	XiaoXiang_nFbtb[8]+XiaoXiang_nFbtb2[8]	--–˛	∑¿”˘
		local WZP_FD	=	XiaoXiang_nFbtb[9]+XiaoXiang_nFbtb2[9]	--∂æ	∑¿”˘
		x990005_NotifyFailTips( sceneId, selfId, "Ch‚n NguyÍn ph¯c h∞i...l•n th— 3 trÏnh tÒ ho‡n th‡nh" )	
		local WZP_JKB	=	XiaoXiang_nFbtb[10]+XiaoXiang_nFbtb2[10]	--±˘	ºıøπ–‘
		local WZP_JKH	=	XiaoXiang_nFbtb[11]+XiaoXiang_nFbtb2[11]	--ª	ºıøπ–‘
		local WZP_JKX	=	XiaoXiang_nFbtb[12]+XiaoXiang_nFbtb2[12]	--–˛	ºıøπ–‘
		local WZP_JKD	=	XiaoXiang_nFbtb[13]+XiaoXiang_nFbtb2[13]	--∂æ	ºıøπ–‘
		local WZP_MZ	=	XiaoXiang_nFbtb[14]+XiaoXiang_nFbtb2[14]	--ChÌnh X·c	
		local WZP_SB	=	XiaoXiang_nFbtb[15]+XiaoXiang_nFbtb2[15]	--NÈ Tr·nh	
		local WZP_TL	=	XiaoXiang_nFbtb[16]+XiaoXiang_nFbtb2[16]	--Th¨ LÒc	
		local WZP_SF	=	XiaoXiang_nFbtb[17]+XiaoXiang_nFbtb2[17]	--Th‚n Ph·p	
		local WZP_HX	=	XiaoXiang_nFbtb[18]+XiaoXiang_nFbtb2[18]	--ChÌ M’ng
		local WZP_HF	=	XiaoXiang_nFbtb[19]+XiaoXiang_nFbtb2[19]	--ª·–ƒ∑¿”˘	
							
		local WZP_XXB	=	 XiaoXiang_nFbtb[20]+XiaoXiang_nFbtb2[20]			--±˘	ºıøπœ¬œﬁ
		local WZP_XXH	=	 XiaoXiang_nFbtb[21]+XiaoXiang_nFbtb2[21]			--ª	ºıøπœ¬œﬁ
		local WZP_XXX	=	 XiaoXiang_nFbtb[22]+XiaoXiang_nFbtb2[22]			--–˛	ºıøπœ¬œﬁ
		local WZP_XXD	=	 XiaoXiang_nFbtb[23]+XiaoXiang_nFbtb2[23]			--∂æ	ºıøπœ¬œﬁ
		x990005_NotifyFailTips( sceneId, selfId, "Ch‚n NguyÍn ph¯c h∞i...l•n th— 4 trÏnh tÒ ho‡n th‡nh"..WZP_XXB )	
		
		BroadMsgByChatPipe(sceneId, selfId,"--Giæi h’n SL"..	WZP_XSX	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--BÂng cÙng"..	WZP_GB	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Hˆa cÙng"..	WZP_GH	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Huy´n cÙng"..	WZP_GX	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--–µc cÙng"..	WZP_GD	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--BÂng phÚng ngÒ"..	WZP_FB	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Hˆa phÚng ngÒ"..	WZP_FH	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Huy´n phÚng ngÒ"..	WZP_FX	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--µc phÚng ngÒ"..	WZP_FD	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--BÂng gi‰m kh·ng tÌnh"..	WZP_JKB	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Hˆa gi‰m kh·ng tÌnh"..	WZP_JKH	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Huy´n gi‰m kh·ng tÌnh"..	WZP_JKX	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--µc gi‰m kh·ng tÌnh"..	WZP_JKD	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--ChÌnh X·c"..	WZP_MZ	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--NÈ Tr·nh"..	WZP_SB	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Th¨ LÒc"..	WZP_TL	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Th‚n Ph·p"..	WZP_SF	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--ChÌ M’ng"..	WZP_HX	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Kh·ng chÌ m’ng * t‚n gia"..	WZP_HF	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--BÂng gi‰m kh·ng ‚m"..	WZP_XXB	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Hˆa gi‰m kh·ng ‚m"..	WZP_XXH	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--Huy´n gi‰m kh·ng ‚m"..	WZP_XXX	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"--µc gi‰m kh·ng ‚m"..	WZP_XXD	, 	4	);
		BroadMsgByChatPipe(sceneId, selfId,"nµi dung d∏ch thanh ki¨m tra", 4);
		x990005_NotifyFailTips( sceneId, selfId, "ch˙c m◊ng ph¯c h∞i ho‡n th‡nh, vui lÚng gﬁ bˆ Ch‚n NguyÍn, mµt l•n nÊa eo l’i" )	

		---------------Œﬁ◊÷∆◊≤‚ ‘---------------
	end	

	if GetNumText() == 991 then
	SetMissionData(sceneId,selfId,469,1234567890)
	return
	end
	if GetNumText() == 997 then
		--TryRecieveItem(sceneId,selfId,10159133,1)
		-- TryRecieveItem(sceneId,selfId,10159134,1)
		-- TryRecieveItem(sceneId,selfId,10159135,1)
		-- TryRecieveItem(sceneId,selfId,10553100,1)
		-- TryRecieveItem(sceneId,selfId,10553101,1)
		-- TryRecieveItem(sceneId,selfId,10553102,1)
		-- TryRecieveItem(sceneId,selfId,10553103,1)
		-- TryRecieveItem(sceneId,selfId,10553104,1)
		-- TryRecieveItem(sceneId,selfId,10553105,1)
		-- TryRecieveItem(sceneId,selfId,10553108,1)
		-- TryRecieveItem(sceneId,selfId,10553109,1)
		-- TryRecieveItem(sceneId,selfId,10553110,1)
		-- TryRecieveItem(sceneId,selfId,10553111,1)
		-- x990005_NotifyFailBox( sceneId, selfId, targetId, "¡Ï»°≥…π¶" )
		 x990005_NotifyFailBox( sceneId, selfId,targetId,"== "..GetMissionData(sceneId,selfId,471).."--"..GetMissionData(sceneId,selfId,482).."--"..GetMissionData(sceneId,selfId,483).."--"..GetMissionData(sceneId,selfId,484).."--"..GetMissionData(sceneId,selfId,485).."--"..GetMissionData(sceneId,selfId,486) .."--"..GetMissionData(sceneId,selfId,487).."--"..GetMissionData(sceneId,selfId,488).."--"..GetMissionData(sceneId,selfId,489).."--"..GetMissionData(sceneId,selfId,490).."--"..GetMissionData(sceneId,selfId,491).."--"..GetMissionData(sceneId,selfId,492))
		--AddExp(sceneId,selfId,90000000)
	end	

	-- ≤‚ ‘”√Ω· ¯ ------------------------
   if GetNumText() == 888 then
      --AddMission( sceneId, selfId, x050100_g_MissionId, x050100_g_ScriptId, 1, 0, 0 )
      --CallScriptFunction( 808037, "OnDefaultEvent", sceneId, selfId, 36)
	 --NewWorld( sceneId, selfId, 47, 60, 9 )
	--StartOneActivity( sceneId, 36, floor(60*10) )			
	--SetActivityParam( sceneId, 36, 0, 1 );
	-- DispatchUICommand(sceneId,selfId, 20191218)
    -- TryRecieveItem(sceneId,selfId,10553120,1)
	CallScriptFunction( 229026, "OpenFuLiCaiPiao", sceneId, selfId)
   end
    if GetNumText() == 666 then
	BeginEvent(sceneId)
        AddText(sceneId,"    ’i hiÆp, ±i ch‚n - Tr˘ng L‚u c•n 255 c·i Ng˚ th·i tinh th’ch, cÛ th¨ ±i ch‚n Tr˘ng L‚u!")
	   	AddNumText( sceneId, x990005_g_scriptId, "ch‚n - Tr˘ng L‚u LiÍn", 6, 6001 )
	   	AddNumText( sceneId, x990005_g_scriptId, "ch‚n - Tr˘ng L‚u Giæi", 6, 6002 )
	   	AddNumText( sceneId, x990005_g_scriptId, "ch‚n - Tr˘ng L‚u Ng˜c", 6, 6003 )
	   --	AddNumText( sceneId, x990005_g_scriptId, "ch‚n - Tr˘ng L‚u KiÍn", 6, 6004 )
	   	AddNumText( sceneId, x990005_g_scriptId, "ch‚n - Tr˘ng L‚u Gi·p", 6, 6005 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)	   
       -- TryRecieveItem(sceneId,selfId,30103056,1)
    end
   if GetNumText() > 6000 then
	  local UpChongLou = {10553103,10553104,10553105,10553109,10553111}
	  local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)  -----µ√µΩ≤ƒ¡œ¿∏ø’º‰
	  if LuaFnGetAvailableItemCount(sceneId, selfId,38000347) < 255 then
	     x990005_NotifyFailBox( sceneId, selfId,targetId,"thi™u ’o c¯ c•n, vui lÚng ki¨m tra" )
	     return
	  end
	  if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
		 x990005_NotifyFailBox( sceneId, selfId,targetId,"cµt ’o c¯ c˘ng væi cµt nguyÍn liÆu Ìt nh§t c•n 1 ch≤ trØng" )
		 return 		 
	  end	
      if LuaFnDelAvailableItem(sceneId,selfId,38000347,255) ~= 1 then
	     x990005_NotifyFailBox( sceneId, selfId,targetId,"nguyÍn liÆu kh§u tr◊ th§t b’i" )
         return
      end	
	  --ºÏ≤È--÷±Ω”∏¯∞….≤ª”√Ω¯Ω◊
	     TryRecieveItem(sceneId,selfId,UpChongLou[GetNumText()-6000],1)	  
      return
   end
     
   if GetNumText() == 11 then
	BeginEvent(sceneId)
          AddText(sceneId,"    t‡i ph˙ thÎ ˙ng l‡ ·p t’ qu‰ng ’i ngﬂ∂i chΩi, £c biÆt khai thÙng cdk ±i t£ng ph¶m ho’t µng, ngﬂ∂i chΩi thÙng qua nhßp cdk cÛ th¨ lÓnh vÙ h’n kim nguyÍn b‰o.")
	   	AddNumText( sceneId, x990005_g_scriptId, "kÌch ho’t thÎ t‡i ph˙", 2, 101 )
	   	--AddNumText( sceneId, x990005_g_scriptId, "LÓnh kim nguyÍn b‰o", 7, 202 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
   end
   if GetNumText() == 101 then
      BeginUICommand( sceneId )
        UICommand_AddInt( sceneId, targetId )
        EndUICommand( sceneId )
      DispatchUICommand( sceneId, selfId, 20170430 )
   end   
   if GetNumText() == 202 then
     -- if GetMissionFlag(sceneId,selfId,MD_GAME_FLAG9) ~= 1 then
	    -- x990005_NotifyFailBox( sceneId, selfId, targetId, "√ª”–ªÒµ√CDKµƒ¡Ï»°»®œﬁ«Îœ»ªÒµ√" )
	    -- return
	 -- end
	 -- if YuanBao(sceneId,selfId,-1,3,0) >= 50000000 then
	    -- x990005_NotifyFailBox( sceneId, selfId, targetId, "…Ì…œ‘™±¶π˝∂‡£¨«Î π”√∫Û‘Ÿ¿¥¡Ï»°" )
	    -- return
	 -- end
     --YuanBao(sceneId,selfId,-1,1,50000000)
	 --LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
   end   
	if GetNumText() == 2 then---≥ÈΩ±
       DispatchUICommand( sceneId, selfId,  20200134)
	end
	if GetNumText() == 3 then
	BeginEvent(sceneId)
	AddText(sceneId, "    #Hsÿ d¯ng t˙i ∞ tÒ µng d˜n d©p ch—c nÂng, to‡n bµ t˙i ∞ ’o c¯ ´u „ bi™n m§t khÙng th§y! Vui lÚng C¶n Thßn thao t·c, sau khi m§t i khÙng th¨ l§y l’i.")
	AddNumText( sceneId, x990005_g_scriptId, "#HT˙i ’o c¯ d˜n d©p", 6, 31 )
	AddNumText( sceneId, x990005_g_scriptId, "#HT˙i nguyÍn liÆu d˜n d©p", 6, 32 )
	AddNumText( sceneId, x990005_g_scriptId, "r∂i khˆi..", 6, 33 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)	    	   
	end	
    if 	GetNumText() == 31 then
	   for i = 0,29 do
	      LuaFnEraseItem(sceneId,selfId,i)
	   end
	end
    if 	GetNumText() == 32 then
	   for i = 30,59 do
	      LuaFnEraseItem(sceneId,selfId,i)
	   end
	end
    if 	GetNumText() == 33 then
       DispatchUICommand(sceneId,selfId, 1000)
	end
	if GetNumText() == 4 then
			   for i = 0,29 do
			      local nItemIndex = LuaFnGetItemTableIndexByIndex(sceneId,selfId,i)
				  if nItemIndex == 38004041 then
				     CallScriptFunction( 229020, "ProduceItemParamDataEx", sceneId, selfId, i)
				  end
			   end
			BeginEvent(sceneId)
		AddText(sceneId, "    to‡n bµ t˙i ∞ thiÍn cÙng s’n sÿa chÊa th‡nh cÙng, thÙng tin „ ph·t sinh thay ±i")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)	 	   
	end
	
	--◊∞±∏ Ù–‘–ﬁ∏¥
	if GetNumText() == 1 then
	   if LuaFnGetItemTableIndexByIndex(sceneId,selfId,0) > 19999999 or LuaFnGetItemTableIndexByIndex(sceneId,selfId,0) < 1000 then
	BeginEvent(sceneId)
		AddText(sceneId, "    #Yvui lÚng em thuµc tÌnh b’n c•n l‡ 0 trang b∏ c•n ph¯c h∞i £t v‡o t˙i ∞ nh§t c·ch, ¨ ph¯c h∞i")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)	       
	      return
	   end
	   LuaFnNotifyEquipAttr( sceneId, selfId, 0 )
	end
end

--**********************************
-- ∂‘ª∞¥∞ø⁄–≈œ¢Ã· æ
--**********************************
function x990005_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ∆¡ƒª÷–º‰–≈œ¢Ã· æ
--**********************************
function x990005_NotifyFailTips( sceneId, selfId, Tip )

	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )

	DispatchMissionTips( sceneId, selfId )
end