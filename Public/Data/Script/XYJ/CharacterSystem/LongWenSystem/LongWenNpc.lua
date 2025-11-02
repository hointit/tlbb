--ÁúÎÆÏµÍ³NPC
--åÐÒ£×ÓÔ­´´ QQ857904341

x892005_g_scriptId = 892004
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x892004_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
	AddText( sceneId, "#{KVKNPCJ_140305_04}" )
	
	AddNumText(sceneId, x892005_g_scriptId,"Tång Long Vån C¤p trß·ng thành", 6, 5)
	AddNumText(sceneId, x892005_g_scriptId,"Tång sao Long Vån", 6, 3)
	AddNumText(sceneId, x892005_g_scriptId,"T¦y lÕi Long Vån thuµc tính", 6, 4)
	AddNumText(sceneId, x892005_g_scriptId,"Long Vån h÷c thuµc tính m· rµng", 6, 1)
	AddNumText(sceneId, x892005_g_scriptId,"Long Vån thång c¤p thuµc tính m· rµng", 6, 2)
	AddNumText(sceneId, x892005_g_scriptId,"Câu thiên thái hþp thành", 6, 6)
	AddNumText(sceneId, x892005_g_scriptId,"Long Vån liên quan gi¾i thi®u", 11, 7)
--	AddNumText(sceneId, x892005_g_scriptId,"#G²âÊÔ¶Ë¿Ú", 6, 888)
	
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)

end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x892004_OnEventRequest( sceneId, selfId, targetId, eventId)
	if GetNumText() == 888 then
--	    TryRecieveItem(sceneId,selfId,38002106,1)
--		BeginAddItem(sceneId)
--			AddItem( sceneId,20310180, 10 )
--		EndAddItem(sceneId,selfId)
--		AddItemListToHuman(sceneId,selfId)
--		x892004_NotifyFailTips(sceneId,selfId,GetItemTableIndexByIndex(sceneId, selfId,118))
	end
	
	if GetNumText()==1 then
		BeginEvent(sceneId)
		AddText( sceneId,"#{LW_KVK_130326_1}")
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_130326_4}", 6, 10)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_130326_5}", 6, 30)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_130326_6}", 6, 20)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText()==10 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,selfId )
		UICommand_AddInt( sceneId,0 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110728) --ÑªÉÏÏÞÌØÊâ
	elseif GetNumText()==20 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,targetId )
		UICommand_AddInt( sceneId,2 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110729)
	elseif GetNumText()==30 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,targetId )
		UICommand_AddInt( sceneId,1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110729)
		
	elseif GetNumText()==40 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,targetId )
		UICommand_AddInt( sceneId,0 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110730)
			
	elseif GetNumText()==50 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,targetId )
		UICommand_AddInt( sceneId,1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110730)
			
	elseif GetNumText()==60 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,targetId )
		UICommand_AddInt( sceneId,2 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110730)
		
	elseif GetNumText()==2 then
--		BeginUICommand( sceneId )
--		UICommand_AddInt( sceneId, targetId )
--		EndUICommand( sceneId )
--		DispatchUICommand( sceneId, selfId,  20110730)
        
		BeginEvent(sceneId)
		AddText( sceneId,"#{LW_KVK_130326_2}")
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_130326_7}", 6, 40)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_130326_8}", 6, 50)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_130326_9}", 6, 60)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText()==3 then ---ÌáÉýÁúÎÆÐÇ¼¶
	    
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, 2 )--·ïÑôÕòÊÇ2
			--//////
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310177))	-- ³õ¼¶¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310186))	-- ³õ¼¶¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310178))	-- ÖÐ¼¶¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310187))	-- ÖÐ¼¶¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310179))	-- ¸ß¼¶¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310188))	-- ¸ß¼¶¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310196))	-- »ÃÉ«¹´Ìì²Ê
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId,20310197))	-- »ÃÉ«¹´Ìì²Ê
			--//////
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId, 20310176))--ÓñÁúËè
			UICommand_AddInt( sceneId, LuaFnGetAvailableItemCount(sceneId, selfId, 20310185))--ÓñÁúËè
			--//////
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110726)
	elseif GetNumText()==4 then ---ÖØÏ´ÁúÎÆÊôÐÔÌõ
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,targetId);
			UICommand_AddInt(sceneId,1);
		EndUICommand(sceneId )
		DispatchUICommand(sceneId,selfId, 20110727  )
		
	elseif GetNumText()==5 then
		BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, targetId )
		UICommand_AddInt( sceneId, 1 )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  20110725)
	elseif GetNumText()==6 then --¹´Ìì²ÊºÏ³É
		BeginEvent(sceneId)
		AddText( sceneId,"#{LW_KVK_130426_8}")
		AddNumText(sceneId, x892005_g_scriptId,"Hþp thành huy­n s¡c câu thiên thái", 6, 108)
		AddNumText(sceneId, x892005_g_scriptId,"Hþp thành cao c¤p câu thiên thái", 6, 109)
		AddNumText(sceneId, x892005_g_scriptId,"Hþp thành trung c¤p câu thiên thái", 6, 110)
		AddNumText(sceneId, x892005_g_scriptId,"#{GTCHC_140213_05}", 11, 107)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText()==7 then
		BeginEvent(sceneId)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_110704_42}", 11, 101)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_110704_43}", 11, 102)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_110704_44}", 11, 103)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_110704_45}", 11, 104)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_110704_46}", 11, 105)
		AddNumText(sceneId, x892005_g_scriptId,"#{LW_KVK_110704_47}", 11, 106)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText()==101 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LW_KVK_110704_48}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==102 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LW_KVK_110704_53}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==103 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LW_KVK_110704_49}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==104 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LW_KVK_110704_50}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==105 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LW_KVK_110704_51}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==106 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{LW_KVK_110704_52}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==107 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{GTCHC_140213_22}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText()==108 then
		local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)
		if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x892004_NotifyFailTips( sceneId, selfId,"cµt ðÕo cø cùng v¾i cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
			return 		 
		end
		local AllNum = LuaFnGetAvailableItemCount(sceneId, selfId,20310179)
		if LuaFnGetAvailableItemCount(sceneId, selfId,38000852) < 1 or AllNum < 5 then
		    BeginEvent( sceneId )
			AddText( sceneId, "#{GTCHC_140213_06}" )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		if LuaFnDelAvailableItem(sceneId, selfId,20310179,5) ~= 1 then
			x892004_NotifyFailTips( sceneId, selfId, "cao c¤p câu thiên thái kh¤u tr× th¤t bÕi, không th¬ hþp thành!" )
			return
		end
		if LuaFnDelAvailableItem(sceneId, selfId,38000852,1) ~= 1 then
			x892004_NotifyFailTips( sceneId, selfId, "cao c¤p câu thiên thái hþp thành phù kh¤u tr× th¤t bÕi, không th¬ hþp thành!" )
			return
		end
		TryRecieveItem(sceneId,selfId,20310197,1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x892004_NotifyFailTips( sceneId, selfId, "chúc m×ng các hÕ, huy­n s¡c câu thiên thái ð±i thành công!"  )
	elseif GetNumText() == 109 then
		local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)
		if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x892004_NotifyFailTips( sceneId, selfId,"cµt ðÕo cø cùng v¾i cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
			return 		 
		end
		local AllNum = LuaFnGetAvailableItemCount(sceneId, selfId,20310178)
		if LuaFnGetAvailableItemCount(sceneId, selfId,38000851) < 1 or AllNum < 5 then
		    BeginEvent( sceneId )
			AddText( sceneId, "#{GTCHC_140213_11}" )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		if LuaFnDelAvailableItem(sceneId, selfId,20310178,5) ~= 1 then
			x892004_NotifyFailTips( sceneId, selfId, "trung c¤p câu thiên thái kh¤u tr× th¤t bÕi, không th¬ hþp thành!" )
			return
		end
		if LuaFnDelAvailableItem(sceneId, selfId,38000851,1) ~= 1 then
			x892004_NotifyFailTips( sceneId, selfId, "trung c¤p câu thiên thái hþp thành phù kh¤u tr× th¤t bÕi, không th¬ hþp thành!" )
			return
		end
		TryRecieveItem(sceneId,selfId,20310179,1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x892004_NotifyFailTips( sceneId, selfId, "chúc m×ng các hÕ, trung c¤p câu thiên thái ð±i thành công!"  )
	elseif GetNumText() == 110 then
		local materbagspace = LuaFnGetMaterialBagSpace( sceneId, selfId)
		if materbagspace < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x892004_NotifyFailTips( sceneId, selfId,"cµt ðÕo cø cùng v¾i cµt nguyên li®u ít nh¤t c¥n 1 ch² tr¯ng" )
			return 		 
		end
		local AllNum = LuaFnGetAvailableItemCount(sceneId, selfId,20310177)
		if LuaFnGetAvailableItemCount(sceneId, selfId,38000850) < 1 or AllNum < 5 then
		    BeginEvent( sceneId )
			AddText( sceneId, "#{GTCHC_140213_18}" )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		if LuaFnDelAvailableItem(sceneId, selfId,20310177,5) ~= 1 then
			x892004_NotifyFailTips( sceneId, selfId, "s½ c¤p câu thiên thái kh¤u tr× th¤t bÕi, không th¬ hþp thành!" )
			return
		end
		if LuaFnDelAvailableItem(sceneId, selfId,38000850,1) ~= 1 then
			x892004_NotifyFailTips( sceneId, selfId, "s½ c¤p câu thiên thái hþp thành phù kh¤u tr× th¤t bÕi, không th¬ hþp thành!" )
			return
		end
		TryRecieveItem(sceneId,selfId,20310178,1)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		x892004_NotifyFailTips( sceneId, selfId, "chúc m×ng các hÕ, trung c¤p câu thiên thái ð±i thành công!"  )
	end
	
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x892004_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x892004_SendParamToClient(sceneId, selfId, param1,param2)
	if param1 == 1 then
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,param2)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 201107281)
	end
end

