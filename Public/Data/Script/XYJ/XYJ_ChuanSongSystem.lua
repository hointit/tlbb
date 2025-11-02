--´óæäÕ¾ÏµÍ³
--Tiêu Dao×Ó

x990010_g_ScriptId	= 990010

--ÃÅÅÉÐÅÏ¢(ÃÅÅÉÃû³Æ£¬SceneID£¬PosX£¬PosY£¬ÃÅÅÉID)
x990010_g_mpInfo		= {}
x990010_g_mpInfo[0]	= { "Tinh Túc", 16,  96, 152, MP_XINGSU }
x990010_g_mpInfo[1]	= { "Tiêu Dao", 14,  67, 145, MP_XIAOYAO }
x990010_g_mpInfo[2]	= { "Thiªu Lâm",  9,  96, 127, MP_SHAOLIN }
x990010_g_mpInfo[3]	= { "Thiên S½n", 17,  95, 120, MP_TIANSHAN }
x990010_g_mpInfo[4]	= { "Thiên Long", 13,  96, 120, MP_DALI }
x990010_g_mpInfo[5]	= { "Nga Mi", 15,  89, 139, MP_EMEI }
x990010_g_mpInfo[6]	= { "Võ Ðang", 12, 103, 140, MP_WUDANG }
x990010_g_mpInfo[7]	= { "Minh Giáo", 11,  98, 167, MP_MINGJIAO }
x990010_g_mpInfo[8]	= { "Cái Bang", 10,  91, 116, MP_GAIBANG }
x990010_g_mpInfo[9]	= { "Mµ Dung", 435,  29, 135, MP_GUSU }
x990010_g_mpInfo[10]	= { "Ðß¶ng Môn", 495,  129, 71, MP_TANGMEN }
x990010_g_mpInfo[11]	= { "QuÖ C¯c", 197,  87, 151, MP_GUIGU } --¹í¹È¿ª·Å 20190225
x990010_g_mpInfo[12]	= { "Ðào Hoa Ðäo", 720,  256, 171, MP_TAOHUADAO } --ÌÒ»¨µºÔ¤±¸ 2019-11-1 19:21:05
x990010_g_Yinpiao = 40002000 

x990010_g_Impact_NotTransportList = { 5929, 5944 } -- ½ûÖ¹´«ËÍµÄImpact
--ËùÓµÓÐµÄÊÂ¼þIDÁÐ±í
x990010_g_eventList={400918}	--	È¥ÐþÎäµº
x990010_g_TalkInfo_NotTransportList = { "#{GodFire_Info_062}", "#{XSHCD_20080418_099}" } -- ½ûÖ¹´«ËÍµÄImpactÌáÊ¾ÐÅÏ¢

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x990010_OnDefaultEvent( sceneId, selfId,targetId )
	
	-- ¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓÐ¡°ÒøÆ±¡±Õâ¸ö¶«Î÷£¬ÓÐ¾Í²»ÄÜÊ¹ÓÃÕâÀïµÄ¹¦ÄÜ
	if GetItemCount(sceneId, selfId, x990010_g_Yinpiao)>=1  then
		BeginEvent( sceneId )
			AddText( sceneId, "trên ngß¶i các hÕ có ngân phiªu, ðang chÕy thß½ng nhân! Ta không th¬ giúp các hÕ." )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end

    local NPCName = GetName(sceneId,targetId)
	local	mp
	local	i		= 0
	BeginEvent( sceneId )
        if NPCName == "C½ Vû Kì" then
			AddText( sceneId, "#{HDYD_120822_183}")
				AddNumText( sceneId, x990010_g_ScriptId, "Ði Thüy Nguy®t Ðµng Thiên", 9, 999 )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		elseif NPCName == "Sào Vân Chiêu" then
			AddText( sceneId, "#{KVKNPCJ_140305_02}")
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
        elseif NPCName == "Ðoan Khánh" then
		    AddText( sceneId, "các hÕ xác ð¸nh v« Phøng Minh Tr¤n sao?")
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« Phøng Minh Tr¤n", 9, 996 )
        elseif NPCName == "La Bí" then
			AddText( sceneId, "#{KVKNPCJ_140305_01}")
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« môn phái", 9, 1000 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 1002 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - ÐÕi Lý ", 9, 1005 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
        elseif NPCName == "Ngô ÐÑc Xß½ng" or NPCName == "Uông HÕn" then
			AddText( sceneId, "#{XIYU_20071228_01}")
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« môn phái", 9, 1000 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - ÐÕi Lý ", 9, 1005 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - #G Phøng Minh Tr¤n", 9, 1020 )
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
        elseif NPCName == "Lí Th×a Phong" or NPCName == "Ð£ng M§u" then
			AddText( sceneId, "#{XIYU_20071228_01}")
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« môn phái", 9, 1000 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 1002 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - ÐÕi Lý ", 9, 1005 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - #G Phøng Minh Tr¤n", 9, 1020 )
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
        elseif NPCName == "Thôi Phùng CØu" then
			AddText( sceneId, "#{XIYU_20071228_01}")
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« môn phái", 9, 1000 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 1002 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - #G Phøng Minh Tr¤n", 9, 1020 )
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
        elseif NPCName == "T× Hà Khách" then
			AddText( sceneId, "#{SHGZ_001}")
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« môn phái", 9, 1000 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 1002 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - ÐÕi Lý ", 9, 1005 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - #G Phøng Minh Tr¤n", 9, 1020 )
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
        elseif NPCName == "Ngäi Ni Ngõa Nhî" then
			AddText( sceneId, "#{loulan_yizhan_20080329}")		 
			AddNumText( sceneId, x990010_g_ScriptId, "Tr· v« môn phái", 9, 1000 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 1002 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - ÐÕi Lý ", 9, 1005 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - #G Phøng Minh Tr¤n", 9, 1020 )
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
        elseif NPCName == "Triêu T× Vû" then
			AddText( sceneId, "#{YFZD_171012_01}")		 
			AddNumText( sceneId, x990010_g_ScriptId, "Ði Vân Phù ", 9, 301 )
        elseif NPCName == "Triêu T× Vân" then
			AddText( sceneId, "#{YFZD_171012_04}")		 
			AddNumText( sceneId, x990010_g_ScriptId, "Ði Phøng Minh Tr¤n", 9, 302 )
        elseif NPCName == "C½ Ngû Li­u" then
			AddText( sceneId, "#{YFZD_171012_02}")		 
			AddNumText( sceneId, x990010_g_ScriptId, "Ði Nhai dß ðäo", 9, 303 )
        elseif NPCName == "C½ Ngû Lång" then
			AddText( sceneId, "#{YFZD_171012_03}")		 
			AddNumText( sceneId, x990010_g_ScriptId, "Ði Phøng Minh Tr¤n", 9, 304 )
        elseif NPCName == "C½ Vân Th¥n" then
			AddText( sceneId, "Ngô Nãi C½ Tµc nhân, TÕi ðây là #GThüy Nguy®t Ðµng Thiên #WPhong ThuÖ Bäo Ð¸a, ÐÕi hi®p Có th¬ tr· lÕi?  ")		 
			AddNumText( sceneId, x990010_g_ScriptId, "Ði Phøng Minh Tr¤n", 9, 305 )
		end

	    --ÃÅÅÉNPC
        if (NPCName == "Dß½ng TÑ Nß½ng" or NPCName == "Trß½ng Toàn Tß¶ng" or NPCName == "Phß½ng Th¤t Ph§t" or NPCName == "Tu® Luân" or NPCName == "Ðß¶ng Dß Thành" or NPCName == "Phá Sân" or NPCName == "Ô Lão ÐÕi" or NPCName == "MÕc Thái Trùng" 
            or NPCName == "Lí Khôi L²i" or NPCName == "Thiên Lang TØ" or NPCName == "Ð£ng VÕn Nh§n" or NPCName == "CØu Nh§t Thông" )then
            if NPCName == "Dß½ng TÑ Nß½ng" then
				AddText(sceneId,"#{MPXL_090113_03}")
            elseif NPCName == "Trß½ng Toàn Tß¶ng" then
				AddText(sceneId,"#{MPXL_090113_06}")
            elseif NPCName == "Phß½ng Th¤t Ph§t" then
				AddText(sceneId,"#{MPXL_090113_05}")
            elseif NPCName == "Tu® Luân" then
				AddText(sceneId,"#{OBJ_shaolin_0002}")
            elseif NPCName == "Ðß¶ng Dß Thành" then
				AddText( sceneId, "ta là tu¥n s½n ð® tØ Ðß¶ng Dß Thành. Mu¯n gia nh§p Ðß¶ng Môn trong l¶i nói có th¬ Ði tìm #r Ðß¶ng Di®c Phong #{_infoaim78,35,615, Ðß¶ng Di®c Phong }#w, gia nh§p môn phái sau có th¬ Ði tìm #r Ðß¶ng NhÕc Trùng #{_infoaim38,75,615, Ðß¶ng NhÕc Trùng }#w h÷c t§p võ công")
            elseif NPCName == "Phá Sân" then
				AddText(sceneId,"#{MPXL_090113_02}")
            elseif NPCName == "Ô Lão ÐÕi" then
				AddText(sceneId,"#{MPXL_090113_01}")
            elseif NPCName == "MÕc Thái Trùng" then
				AddText(sceneId,"#{MPXL_090113_04}")
            elseif NPCName == "Lí Khôi L²i" then
				AddText(sceneId,"#{OBJ_xiaoyao_0003}")
            elseif NPCName == "Thiên Lang TØ" then
				AddText(sceneId,"#{OBJ_xingxiu_0002}")
            elseif NPCName == "Ð£ng VÕn Nh§n" then
				AddText( sceneId,"#{GUSU_MENPAI_1}")
            elseif NPCName == "CØu Nh§t Thông" then
                AddText( sceneId,"#{GGCS_160822_02}")
	        end
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - ÐÕi Lý ", 9, 1005 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 1002 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1003 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯ ", 9, 1004 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 1015 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 1016 )
			AddNumText( sceneId, x990010_g_ScriptId, "Thành th¸ - #G Phøng Minh Tr¤n", 9, 1020 )
			--[tx42913]
			for i, eventId in x990010_g_eventList do --ÐþÎäµºÐÞ¸´
				CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
			end
			AddNumText( sceneId, x990010_g_ScriptId, "Ði môn phái khác", 9, 1011 )
	    end
        if sceneId < 200 then
			-- ÎÒÔõÑù²ÅÄÜÈ¥¶Ø»ÍºÍáÔÉ½
			AddNumText( sceneId, x990010_g_ScriptId, "Tôi có th¬ ðªn Ðôn Hoàng và Tùng S½n b¢ng cách nào?", 11, 2000 )
        end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x990010_OnEventRequest( sceneId, selfId, targetId, eventId )
	for i, findId in x990010_g_eventList do
		if eventId == findId then
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		end
	end
	if GetNumText() == 1011 then
	local mp
	local i = 0
	BeginEvent( sceneId )
		for i, mp in x990010_g_mpInfo do
			AddNumText( sceneId, x990010_g_ScriptId, "Môn Phái - "..mp[1], 9, i )
		end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
	--¶ÓÎéÏà¹Ø
	if GetTeamId(sceneId,selfId)>=0 and 
		IsTeamFollow(sceneId, selfId)==1 and
		LuaFnIsTeamLeader(sceneId,selfId)==1 then
		num=LuaFnGetFollowedMembersCount( sceneId, selfId)
		local mems = {}
		for	i=0,num-1 do
			mems[i] = GetFollowedMember(sceneId, selfId, i)
			if mems[i] == -1 then
				return
			end
			if IsHaveMission(sceneId,mems[i],4021) > 0 then
				x990010_MsgBox( sceneId, selfId, targetId, "Trong ðµi ngû các hÕ có ngß¶i ðang chÕy tào v§n, trÕm d¸ch không th¬ chuy¬n cänh." )
				return
			end
		end
	end

	--äîÔËÏà¹Ø
	if IsHaveMission(sceneId,selfId,4021) > 0 then
		x990010_MsgBox( sceneId, selfId, targetId, "Các hÕ ðang chÕy tào v§n, không th¬ chuy¬n cänh khác." )
		return
	end

	--¼ì²âImpact×´Ì¬×¤ÁôÐ§¹û
	for i, ImpactId in x990010_g_Impact_NotTransportList do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactId) ~= 0 then
			x990010_MsgBox( sceneId, selfId, targetId, x990010_g_TalkInfo_NotTransportList[i] )			
			return 0
		end
	end

	--Ë³Àû´«ËÍ
	local	arg	= GetNumText()
	local	mp
	local	i		= 0
	local	id	= LuaFnGetMenPai( sceneId, selfId )
        local xiezi=GetHumanMaxVigor(sceneId,selfId) 
	if arg == 1000 then		--Tr· v« môn phái
		if id == 9 then
			x990010_MsgBox( sceneId, selfId, targetId, "Các hÕ chßa gia nh§p môn phái!" )
		else
			mp	= x990010_GetMPInfo( id )
		    if mp ~= nil then
				CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, mp[2], mp[3], mp[4] )
			end
		end
		return
	end
  	if arg == 301 then		--ÔÆ¸¡
	    CallScriptFunction((400900),"TransferFunc",sceneId,selfId,710,134,36,85);
		return
	end
  	if arg == 302 then		--ÔÆ¸¡»Ø·ïÃù
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 277, 223, 85 )
		return
	end
  	if arg == 303 then		--ÑÂÓàµº
		CallScriptFunction((400900),"TransferFunc",sceneId,selfId,708,41,165,85);
		return
	end
  	if arg == 304 then		--ÑÂÓà»Ø·ïÃù
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 276, 228, 85 )
		return
	end
	if arg == 305 then		--Ë®ÔÂ·µ»Ø·ïÃù
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 158, 120, 85 )
		return
	end

  	if arg == 9999 then		--¹í¹È
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 197, 87, 151 )
		return
	end

  	if arg == 996 then		--·ïÃù--´ÓË®ÔÂ·µ»Ø
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 158, 120, 75 )
		return
	end

	if GetNumText()== 997 then		--Ðþº£
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 544, 232, 232, 10 );
		return
	end

	if GetNumText()== 998 then		--´óöïÒÅº¡
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 545, 42, 95, 10 );
		return
	end

	if GetNumText()== 999 then		--Ë®ÔÂ¶´Ìì
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 546, 35, 71, 10 );
		return
	end

	if arg == 1001 then		--ÂåÑô
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 238, 321 )
		return
	end
	if arg == 1002 then		--ÂåÑô¾ÅÖÝ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 327, 269 )
		return
	end
	if arg == 1003 then		--ËÕÖÝ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 202, 257 )
		return
	end
	if arg == 1004 then		--ËÕÖÝÌú½³
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 333, 224 )
		return
	end

  	if arg == 1005 then		--´óÀí
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 253, 122 )
		return
	end

  	if arg == 1015 then		--Â¥À¼
        if GetLevel( sceneId, selfId ) >= 75 then  
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 288, 136, 75 )
			return
		end
		x990010_MsgBox( sceneId, selfId, targetId, "  C¤p cüa ngß½i dß¾i c¤p 75, tÕm th¶i không th¬ sØ døng." )
	end

  	if arg == 1020 then		--·ïÃù
        if GetLevel( sceneId, selfId ) >= 85 then  
		    CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 158, 120, 85 )
		    return
	    end
        x990010_MsgBox( sceneId, selfId, targetId, "C¤p b§c cüa ngß½i không ðü c¤p 85, tÕm th¶i không th¬ vào thiên Hoang C± tr¤n." )
        end
	for i, mp in x990010_g_mpInfo do
		if arg == i then
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, mp[2], mp[3], mp[4] )
			return
		end
	end

	if GetNumText()== 1016 then		--ÊøºÓ¹ÅÕò
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId, 1100);
			UICommand_AddInt(sceneId, targetId);
			UICommand_AddString(sceneId, "GotoShuHeGuZhen");
			UICommand_AddString(sceneId, "Thúc Hà C± Tr¤n là Bän Ð° không thêm sát khí, vui lòng chú ý an toàn. Các hÕ xác nh§n mu¯n Ði vào sao?");
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 24)
	        
		return
	end
		
	if GetNumText() == 2000 then		--
		BeginEvent( sceneId )
			AddText( sceneId, "#{GOTO_DUNHUANF_SONGSHAN}" ) 
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		
		return
	end
end
--  add by zchw
function x990010_GotoShuHeGuZhen( sceneId, selfId, targetId )
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 200, 211, 20 );
	return
end
--**********************************
--¸ù¾ÝÃÅÅÉID»ñÈ¡ÃÅÅÉÐÅÏ¢
--**********************************
function x990010_GetMPInfo( mpID )
	local	mp
	local	i		= 0
	for i, mp in x990010_g_mpInfo do
		if mp[5] == mpID then
			return mp
		end
	end
	return nil
end

--**********************************
--¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x990010_MsgBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

