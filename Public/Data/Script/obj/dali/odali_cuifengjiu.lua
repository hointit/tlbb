-- 2016Äê¾­µäÓÎÏ·¾Þ×÷¡¶Ò×ÇàÍøµ¥£º×í½­É½¡·µØÍ¼´«ËÍ½Å±¾
--**********************************
-- ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
-- QQ:482930791 Îò¿ÕÖÆ×÷±àÐ´£¬×ðÖØÀÍ¶¯³É¹û °æÈ¨Öø×÷ ±¾½Å±¾ÒÑ¾­ ×¢²á°æÈ¨
-- °æÈ¨µÇ¼ÇÉæ¼°Öø×÷È¨·¨µÚÈýÌõËùÁÐµÄ×÷Æ·£¬ÈçÎÄ×Ö×÷Æ·¡¢¿ÚÊö×÷Æ·¡¢Ó°ÊÓ×÷Æ·¡¢¹¤³ÌºÍ²úÆ·Éè¼ÆÍ¼Ö½¼°ÆäËµÃ÷µÈ

x002026_g_ScriptId	= 002026

--môn pháiÐÅÏ¢(môn pháiÃû³Æ£¬SceneID£¬PosX£¬PosY£¬môn pháiID)
x002026_g_mpInfo		= {}
x002026_g_mpInfo[0]	= { "Tinh Túc", 16,  96, 152, MP_XINGSU }
x002026_g_mpInfo[1]	= { "Tiêu Dao", 14,  67, 145, MP_XIAOYAO }
x002026_g_mpInfo[2]	= { "Thiªu Lâm",  9,  96, 127, MP_SHAOLIN }
x002026_g_mpInfo[3]	= { "Thiên S½n", 17,  95, 120, MP_TIANSHAN }
x002026_g_mpInfo[4]	= { "Thiên Long", 13,  96, 120, MP_DALI }
x002026_g_mpInfo[5]	= { "Nga Mi", 15,  89, 139, MP_EMEI }
x002026_g_mpInfo[6]	= { "Võ Ðang", 12, 103, 140, MP_WUDANG }
x002026_g_mpInfo[7]	= { "Minh Giáo", 11,  98, 167, MP_MINGJIAO }
x002026_g_mpInfo[8]	= { "Cái Bang", 10,  91, 116, MP_GAIBANG }

x002026_g_Yinpiao = 40002000
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x002026_OnDefaultEvent( sceneId, selfId, targetId )

	-- ¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓÐ¡°ÒøÆ±¡±Õâ¸ö¶«Î÷£¬ÓÐ¾Í²»ÄÜÊ¹ÓÃÕâÀïµÄ¹¦ÄÜ
	if GetItemCount(sceneId, selfId, x002026_g_Yinpiao)>=1  then
		BeginEvent( sceneId )
			AddText( sceneId, "  Các hÕ trên ngß¶i có ngân phiªu, ðang chÕy thß½ng! Ta không th¬ giúp các hÕ." )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
-- ²âÊÔ¹ÖÎïÊÇ·ñÕý³£
    if GetName(sceneId,targetId) == "´ÞÎ­" then
	    DispatchUICommand(sceneId,selfId,20170503)
	   return
	end
	 
	local	mp
	local	i		= 0
	BeginEvent( sceneId )
		if GetLevel( sceneId, selfId ) >= 1 then
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i #YTân Thiên Long." )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddNumText( sceneId, x002026_g_ScriptId, "Ð¥y máu ð¥y nµ (mi­n phí tr¸ li®u)", 1, 10000 )
			AddNumText( sceneId, x002026_g_ScriptId, "Th¶i hÕn hoÕt ðµng", 1, 10001 )
			AddNumText( sceneId, x002026_g_ScriptId, "Kích tình hoÕt ðµng", 1, 20001 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cff6633Thành th¸ v§n chuy¬n", 6, 8888 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cff6633Luy®n c¤p v§n chuy¬n", 6, 5555 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cff6633Ti«n trang v§n chuy¬n #cffcc88( kim nguyên bäo giao d¸ch bày bán giao d¸ch )", 9, 1220 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cff6633Phó bän 1 v§n chuy¬n #cffcc88( phó bän bách khoa toàn thß )", 6, 3333 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cff6633Ban ði«u hành hoÕt ðµng #cffcc88( lßþng l¾n kinh nghi®m kim nguyên bäo nguyên li®u )", 6, 9999 )
			AddNumText( sceneId, x002026_g_ScriptId, "#c00ffffTân thü hoÕt ðµng #cffcc88( lßþng l¾n kinh nghi®m kim nguyên bäo nguyên li®u )", 6, 7778 )
			AddNumText( sceneId, x002026_g_ScriptId, "#c00ffffTân thü hoÕt ðµng #cffcc88( lßþng l¾n kinh nghi®m kim nguyên bäo nguyên li®u )", 6, 181220 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cFF0000Cao c¤p hoÕt ðµng #cffcc88( lßþng l¾n kinh nghi®m kim nguyên bäo nguyên li®u )", 6, 7777 )
			AddNumText( sceneId, x002026_g_ScriptId, "Cuµc s¯ng bän ð° #cffcc88( cuµc s¯ng nguyên li®u cuµc s¯ng nguyên li®u )", 6, 1999 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cFF0000Lâm Häi Khê C¯c #cffcc88( bän ð° hoÕt ðµng )", 6, 2000 )
			for i, mp in x002026_g_mpInfo do
			end
		else
		 -- SetLevel( sceneId, selfId, 100)
			AddText( sceneId, "các hÕ c¥n c¤p t¾i c¤p 10 tr· lên, m¾i có th¬ ði thành th¸ khác, tái cái này phía trß¾c các hÕ có l¨ t¯t luy®n c¤p nào!" )
			AddNumText( sceneId, x002026_g_ScriptId, "Ð¥y máu ð¥y nµ (mi­n phí tr¸ li®u)", 1, 10000 )
			--AddNumText( sceneId, x002026_g_ScriptId, "±¾¹¥ÂÔ#G(ÐÂÊÖ±Ø¿´)", 1, 10001 )
		    AddNumText( sceneId, x002026_g_ScriptId, "Luy®n c¤p v§n chuy¬n ( nh¤p chuµt m·)", 6, 5555 )
			
		end

		
		

	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x002026_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 1011111 then
	local	mp
	local	i		= 0
		BeginEvent( sceneId )
			for i, mp in x002026_g_mpInfo do
				AddNumText( sceneId, x000128_g_ScriptId, "môn phái - "..mp[1], 9, i )
			end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
      if GetNumText() == 10000 then

              x002026_Restore_hpmp( sceneId, selfId, targetId )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 18, 0)
		BeginEvent(sceneId)
		AddText(sceneId,"tr¸ li®u thành công, m¾i nh¤t phøc c± Thiên Long chúc bÕn trò ch½i vui vë.")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
    if GetNumText() == 10001 then
			BeginEvent( sceneId )
			AddNumText( sceneId, x002026_g_ScriptId, "Thông Thiên Tháp (19:00)", 9, 10002 )
			AddNumText( sceneId, x002026_g_ScriptId, "Kính H° boss(20:00)", 9, 10003 )
			AddNumText( sceneId, x002026_g_ScriptId, "Sinh tØ lôi ðài (14:00)", 9, 10004 )
			AddNumText( sceneId, x002026_g_ScriptId, "cÕnh kî trß¶ng bäo rß½ng (21:15)", 9, 10005 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )			
		
	end
	if GetNumText() >= 10002 and GetNumText() <= 10005 then
	local ccccjj = {
	[1]={585,263,263},
	[2]={5,53,191},
	[3]={409,30,33},	
	[4]={414,143,151},
	}

	
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, ccccjj[GetNumText()-10001][1], ccccjj[GetNumText()-10001][2], ccccjj[GetNumText()-10001][3], 10 )

	end
	if GetNumText() == 20001 then

			BeginEvent( sceneId )
			--AddNumText( sceneId, x002026_g_ScriptId, "ÏÞÊ±Í¨ÌìËþ(19:00)", 9, 20002 )
			AddNumText( sceneId, x002026_g_ScriptId, "Huy«n Häi", 9, 20003 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thüy Nguy®t Ðµng Thiên", 9, 20004 )
			AddNumText( sceneId, x002026_g_ScriptId, "ÐÕi côn di hài", 9, 20005 )
			AddNumText( sceneId, x002026_g_ScriptId, "MÕc Nam Thanh Nguyên", 9, 20006 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thiên KÏ Nam Hoài", 9, 20007 )
			AddNumText( sceneId, x002026_g_ScriptId, "Vong Xuyên Hoa Häi", 9, 20008 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thánh Thú S½n", 9, 20009 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thúc hà", 9, 20010 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )		
	return
	end
   if GetNumText() >= 20002 and GetNumText() <= 20010 then
   local changJ = {
   [1]={585,263,263},
   [2]={544,196,195},
   [3]={546,43,74},
   [4]={545,37,92},
   [5]={573,156,97},
   [6]={575,51,178},
   [7]={574,52,176},
   [8]={158,83,190},
   [9]={420,167,120},
   
   }
   CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, changJ[GetNumText()-20001][1], changJ[GetNumText()-20001][2], changJ[GetNumText()-20001][3], 10 )
	end	
	
	if GetNumText() == 1110 then
	local	mp
	local	i		= 0
		BeginEvent( sceneId )
			for i, mp in x002026_g_mpInfo do
				AddNumText( sceneId, x002026_g_ScriptId, "môn phái - "..mp[1], 9, i )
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
				x002026_MsgBox( sceneId, selfId, targetId, "  trong ðµi ngû các hÕ có thành viên có tào v§n khoang hàng trong ngß¶i, chúng ta trÕm d¸ch không th¬ cho ngß½i cung c¤p v§n chuy¬n d¸ch vø." )
				return
			end
		end
	end

	--äîÔËÏà¹Ø
	if IsHaveMission(sceneId,selfId,4021) > 0 then
		x002026_MsgBox( sceneId, selfId, targetId, "  các hÕ có tào v§n khoang hàng trong ngß¶i, phäi ði bµ träi qua - Tung S½n - Thái H° - Tô Châu #G(243,79) tào v§n ð¬ giao nhi®m vø." )
		return
	end

	--Ë³Àû´«ËÍ
	local	arg	= GetNumText()
	local	mp
	local	i		= 0
	local	id	= LuaFnGetMenPai( sceneId, selfId )
	if arg == 1000 then		--·µ»Ømôn phái
		if id < 0 or id >= 9 then
			x002026_MsgBox( sceneId, selfId, targetId, "  các hÕ vçn chßa có gia nh§p môn phái!" )
		else
			mp	= x002026_GetMPInfo( id )
			if mp ~= nil then
				CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, mp[2], mp[3], mp[4], 10 )
			end
		end
		return
	end

--Ôö¼ÓµÄ´«ËÍµã¶ÔÓ¦ÏìÓ¦ÊÂ¼þÁÐ±í¡£

	if arg == 3333 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i #YTân Thiên Long." )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GThüy lao", 9, 1201 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GTúc c¥u giäi", 9, 1202 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GTrân long KÏ Cuµc", 9, 1203 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GTh§p Nh¸ Sát Tinh", 9, 1204 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GTô Châu Tam hoàn cû", 9, 1205 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GLâu Lan tam hoàn m¾i", 9, 1206 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GThäo PhÕt Yªn TØ ‘", 9, 1207 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GKhiêu chiªn phiêu mi­u phong", 9, 1208 )
			AddNumText( sceneId, x002026_g_ScriptId, "Phó bän - #GKhiêu chiªn TÑ Tuy®t Trang", 9, 1209 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	
	if arg == 3334 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i #YTân Thiên Long." )
			AddText( sceneId, "#IKhoáng thÕch sinh trß·ng tÕi các ðÕi ð¸a ð° vui lòng chú ý tra tìm nga!" )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào tr°ng tr÷t bän ð° ( LÕc Dß½ng nông trß¶ng)", 9, 1241 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào câu cá bän ð° ( Thäo Nguyên ngß ðß¶ng)", 9, 1232 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào khai khoáng bän ð° ( các ðÕi mö)", 9, 1235 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	
	if arg == 3335 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i #YTân Thiên Long." )
			AddText( sceneId, "#IKhoáng thÕch sinh trß·ng tÕi các ðÕi ð¸a ð° vui lòng chú ý tra tìm nga!" )
			AddNumText( sceneId, x002026_g_ScriptId, "Mai Lînh ( sän xu¤t long huyªt khoáng thÕch)", 9, 6588 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thäo Nguyên ( sän xu¤t long huyªt khoáng thÕch)", 9, 1232 )
			AddNumText( sceneId, x002026_g_ScriptId, "Cao Xß½ng ( sän xu¤t long huyªt khoáng thÕch)", 9, 1226 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tháp Lí Mµc ( sän xu¤t long huyªt khoáng thÕch)", 9, 6589 )
			AddNumText( sceneId, x002026_g_ScriptId, "Höa di®m s½n ( sän xu¤t long huyªt khoáng thÕch)", 9, 6590 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	

	
	
	
	if arg == 5555 then
			BeginEvent( sceneId )
			AddText( sceneId, "ngß¶i trë tu±i, xin höi các hÕ mu¯n ði làm sao?" )
			AddText( sceneId, "giang h° kh¡p n½i hi¬m ác, xu¤t thân bên ngoài có th¬ nh¤t ð¸nh phäi chú ý an toàn A" )
			
			AddNumText( sceneId, x002026_g_ScriptId, "Vô Lßþng S½n (1- c¤p 10)#Gtân thü tiªn cØ", 9, 22252 )
			AddNumText( sceneId, x002026_g_ScriptId, "Bäo Tàng Ðµng (10- c¤p 20)#Gtân thü tiªn cØ", 9, 22231 )
			AddNumText( sceneId, x002026_g_ScriptId, "Ma Nhai Ðµng (30- c¤p 40)#Gtân thü tiªn cØ", 9, 22232 )
			AddNumText( sceneId, x002026_g_ScriptId, "Yªn vß½ng c± mµ t¥ng 1 (40- c¤p 50)", 9, 1221 )
			AddNumText( sceneId, x002026_g_ScriptId, "Yªn vß½ng c± mµ t¥ng 5 (55- c¤p 60)", 9, 1222 )
			AddNumText( sceneId, x002026_g_ScriptId, "Yªn vß½ng c± mµ t¥ng 8 (60- c¤p 65)", 9, 1223 )
			AddNumText( sceneId, x002026_g_ScriptId, "T¥n Hoàng Ð¸a Cung t¥ng 1 (65-c¤p 68)", 9, 1224 )
			AddNumText( sceneId, x002026_g_ScriptId, "T¥n Hoàng Ð¸a Cung t¥ng 3(70- c¤p 90)", 9, 1225 )
			AddNumText( sceneId, x002026_g_ScriptId, "HÕn Huyªt Lînh (100-c¤p 119)#cFF0000 h§u kÏ tiªn cØ", 9, 1227 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thánh Höa Cung (100-c¤p 119)#cFF0000 h§u kÏ tiªn cØ", 9, 1226 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	
	
	
	if arg == 7777 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i thª gi¾i #YTúy Giang S½n" )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddText( sceneId, "#IHoÕt ðµng ph¤n khích không ng×ng. Ph¥n thß·ng nhi«u h½n làm ½n t¤t tham gia nga" )
			AddNumText( sceneId, x002026_g_ScriptId, "Thánh thú s½n: Niên thú ðµt kích", 9,1246 )
			AddNumText( sceneId, x002026_g_ScriptId, "Vô lßþng s½n: Siêu c¤p bÕo long", 9, 22225 )
			AddNumText( sceneId, x002026_g_ScriptId, "Ðôn Hoàng sa mÕc: Cß½ng thi ðem th¥n", 9, 22224 )
			AddNumText( sceneId, x002026_g_ScriptId, "Yªn vß½ng c± mµ: Oán ni®m quÖ linh", 9, 22226 )
			AddNumText( sceneId, x002026_g_ScriptId, "Ngân khäi Tuyªt Nguyên: CØu lê tù trß·ng", 9, 22227 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thúc Hà C± Tr¤n: Ma gi¾i sÑ giä", 9,22230 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiên vß½ng ph¥n: Ma vß½ng - Xi Vßu", 9,888 )
			AddNumText( sceneId, x002026_g_ScriptId, "Miêu nhân ðµng: Ma vß½ng - Hình Thiên", 9,88888 )
			AddNumText( sceneId, x002026_g_ScriptId, "Ðào hoa nguyên: Ma vß½ng - Khoa Phø", 9,888888 )
			AddNumText( sceneId, x002026_g_ScriptId, "Höa di­m s½n: Ma vß½ng - Cµng Công", 9,8888888 )
			AddNumText( sceneId, x002026_g_ScriptId, "HoÕt ðµng: Kính H° - Thiên Ðª giáng lâm", 9,22228 )
			AddNumText( sceneId, x002026_g_ScriptId, "HoÕt ðµng: Ð¸a cung - Xi Vßu quy lai", 9,22229 )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
			end
	if arg == 888 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 175, 123, 157, 10 )
	return
	end
		if arg == 88888 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 157, 215, 33, 10 )
	return
	end
		if arg == 888888 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 177, 106, 169, 10 )
	return
	end
		if arg == 8888888 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 423, 128, 165, 10 )
	return
	end
	if arg == 8888 then
			BeginEvent( sceneId )
			AddText( sceneId, "#{XIYU_20071228_01}" )
			--AddNumText( sceneId, x002026_g_ScriptId, "ÐíÔ¸ - #GÌ«ºþ", 9, 8878 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tr· v« môn phái", 9, 1011111 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào - Ti«n trang", 9, 1220 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - LÕc Dß½ng", 9, 1001 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - LÕc Dß½ng - CØu Châu Thß½ng Hµi", 9, 5678 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - ÐÕi Lý",  9, 1113 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - Tô Châu", 9, 1002 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - Tô Châu - Thiªt Tßþng Ph¯", 9, 3731 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - Lâu Lan", 9, 8877 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thành th¸ - Thúc Hà C± Tr¤n", 9, 8879 )
			AddNumText( sceneId, x002026_g_ScriptId, "Ðßa ta ði môn phái khác", 9, 1110 )

	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	
	if arg == 9999 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i #YTân Thiên Long." )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddText( sceneId, "#Ih¢ng ngày quái v§t ð±i m¾i h® th¯ng s¨ tñ ðµng gØi ði thông cáo." )
			AddNumText( sceneId, x002026_g_ScriptId, "Võ Di - #GBång Yêu", 9, 1251 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thß½ng s½n - #GKim cang", 9, 1252 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thäo nguyên - #GTi¬u BÕch", 9, 1253 )
			AddNumText( sceneId, x002026_g_ScriptId, "Huy«n Vû Ðäo - #GCáp Vß½ng", 9, 1254 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thánh Thú S½n - #GLong quy", 9, 1255 )
			AddNumText( sceneId, x002026_g_ScriptId, "Thánh Thú S½n - #GBäo rß½ng", 9, 1257 )
			AddNumText( sceneId, x002026_g_ScriptId, "Ngân khäi Tuyªt Nguyên - #GXí Nga Vß½ng", 9, 1256 )

	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	
	if arg == 1999 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i #YTân Thiên Long." )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddText( sceneId, "#HMáy Chü nhân lo l¡ng ðªn mµt ph¥n không th¬ tài trþ bình dân ngß¶i ch½i, vì kì sinh t°n do dó cung c¤p tr°ng tr÷t, câu cá, khai khoáng tam hÕng kÛ nång cuµc s¯ng, kªt quä quân có th¬ thay ð±i các loÕi v§t ph¦m kim nguyên bäo ph¥n thß·ng." )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào tr°ng tr÷t bän ð° ( LÕc Dß½ng nông trß¶ng)", 9, 1241 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào câu cá bän ð° ( Thäo Nguyên ngß ðß¶ng)", 9, 1232 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tiªn vào khai khoáng bän ð° ( các ðÕi mö)", 9, 3335 )

	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	return
	end
	if arg == 181220 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i thª gi¾i #YTúy Giang S½n" )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddText( sceneId, "#IhoÕt ðµng ph¤n khích không ng×ng. Ph¥n thß·ng nhi«u h½n làm ½n t¤t tham gia nga" )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( ThÕch Lâm ð±i m¾i ði¬m )", 9, 181221 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Diêm H° ð±i m¾i ði¬m )", 9, 181222 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Thái H° ð±i m¾i ði¬m )", 9, 181223 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( ma nhai ð±i m¾i ði¬m )", 9, 181224 )			
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Long Tuy«n ð±i m¾i ði¬m )", 9, 181225 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Nam Chiªu ð±i m¾i ði¬m )", 9, 181226 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Miêu Cß½ng ð±i m¾i ði¬m )", 9, 181227 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Ng÷c Khê ð±i m¾i ði¬m )", 9, 181228 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Tung S½n ð±i m¾i ði¬m )", 9, 181229 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cccccccTân thü quái v§t -( ðang ra )", 9, 546528 )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
			end
	if arg == 181221 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 26, 255, 237, 10 )
	return
	end
	if arg == 181222 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 415, 145, 134, 10 )
	return
	end
	if arg == 181223 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 255, 237, 10 )
	return
	end
	if arg == 181224 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 170, 61, 155, 10 )
	return
	end
	if arg == 181225 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 31, 232, 196, 10 )
	return
	end
	if arg == 181226 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 28, 255, 237, 10 )
	return
	end
	if arg == 181227 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 29, 251, 248, 10 )
	return
	end
	if arg == 181228 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 27, 255, 237, 10 )
	return
	end
	if arg == 181229 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 3, 235, 230, 10 )
	return
	end	
	if arg == 7778 then
			BeginEvent( sceneId )
			AddText( sceneId, "#GThân ái chào ngß¶i ch½i. Chào m×ng bÕn ðªn v¾i thª gi¾i #YTúy Giang S½n" )
			AddText( sceneId, "#IBän ð° sØ døng chª ðµ trñc tiªp toàn bän ð°. Cäm ½n bÕn ðã h² trþ." )
			AddText( sceneId, "#IhoÕt ðµng ph¤n khích không ng×ng. Ph¥n thß·ng nhi«u h½n làm ½n t¤t tham gia nga" )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Kiªm Các ð±i m¾i ði¬m )", 9, 33330 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Tây H° ð±i m¾i ði¬m )", 9, 33331 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Nh¸ Häi ð±i m¾i ði¬m )", 9, 33332 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Thß½ng S½n ð±i m¾i ði¬m )", 9, 33333 )			
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Kính H° ð±i m¾i ði¬m )", 9, 33334 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Thäo Nguyên ð±i m¾i ði¬m )", 9, 33335 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( NhÕn Nam ð±i m¾i ði¬m )", 9, 33336 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( NhÕn B¡c ð±i m¾i ði¬m )", 9, 33337 )
			AddNumText( sceneId, x002026_g_ScriptId, "Tân thü quái v§t -( Ðôn Hoàng ð±i m¾i ði¬m )", 9, 33338 )
			AddNumText( sceneId, x002026_g_ScriptId, "#cccccccTân thü quái v§t -( ðang ra )", 9, 546528 )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
			end
	
--Ôö¼ÓµÄ´«ËÍµã¶ÔÓ¦ÏìÓ¦ÊÂ¼þÁÐ±í
	local	arg	= GetNumText()
	local	mp
	local	i		= 0
	local	id	= LuaFnGetMenPai( sceneId, selfId )
	if arg == 1000 then		--·µ»Ømôn phái
		if id < 0 or id >= 9 then
			x002026_MsgBox( sceneId, selfId, targetId, "  các hÕ vçn chßa gia nh§p gì môn phái!" )
		else
			mp	= x002026_GetMPInfo( id )
			if mp ~= nil then
				CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, mp[2], mp[3], mp[4], 10 )
			end
		end
		return
	end
	if arg == 33330 then		--½£¸ó
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 7, 75, 261, 10 )
		return
	end
	if arg == 2000 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 498, 89, 155, 10 )
	return
	end
	if arg == 2001 then
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 447, 255, 237, 10 )
	return
	end
	if arg == 33331 then		--Î÷ºþ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 30, 57, 59, 10 )
		return
	end
	if arg == 33332 then		--¶ýº£
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 24, 191, 66, 10 )
		return
	end
	if arg == 33333 then		--²ÔÉ½
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 25, 165, 181, 10 )
		return
	end
	--ÐÂÔö
	if arg == 33334 then		--¾µºþ×ø±êÎ»ÖÃÒÑ¸Ä
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 76, 109, 10 )
		return
	end
	if arg == 33335 then		--²ÝÔ­×ø±êÎ»ÖÃÒÑ¸Ä
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 20, 131, 247, 10 )
		return
	end
	if arg == 33336 then		--ÑãÄÏ×ø±êÎ»ÖÃÒÑ¸Ä
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 18, 237, 162, 10 )
		return
	end
	if arg == 33337 then		--Ñã±±×ø±êÎ»ÖÃÒÑ¸Ä
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 19, 115, 151, 10 )
		return
	end
	if arg == 33338 then		--¶Ø»Í×ø±êÎ»ÖÃÒÑ¸Ä
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 8, 185, 230, 10 )
		return
	end
   -- ÐÂÔö½áÊø	
	if arg == 1001 then		--ÂåÑô
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 137, 182, 10 )
		return
	end
	if arg == 1002 then		--ËÕÖÝ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 206,257, 10 )
		return
	end
	if arg == 3731 then		--ËÕÖÝÌú½³
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 350, 239, 10 )
		return
	end
	if arg == 5678 then		--ÂåÑô - ¾ÅÖÝ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 232, 130, 10 )
		return
	end
	if arg == 56780 then		--ÂåÑô - ¾ÅÖÝ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 0, 0, 10 )
		return
	end
	if arg == 8877 then		--Â¥À¼
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 286, 130, 10 )
		return
	end
	if arg == 8878 then		--Ì«ºþÐíÔ¸Ê÷
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 161, 182, 10 )
		return
	end
	if arg == 8879 then		--ÊøºÓ¹ÅÕò
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 201, 212, 10 )
		return
	end
	if arg == 1201 then		--Ì«ºþË®ÀÎ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 63, 76, 10 )
	end
	if arg == 1202 then		--´óÀíõí¾Ï
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 278, 94, 10 )
	end
	if arg == 1203 then		--´óÀíÆå¾Ö
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 278, 94, 10 )
	end
	if arg == 1204 then		--É·ÐÇ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 131, 79, 10 )
	end
	if arg == 1205 then		--ËÕÖÝÀÏÈý»·
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 133, 260, 10 )
	end
	if arg == 1206 then		--Â¥À¼ÐÂÈý»·
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 292, 68, 10 )
	end
	if arg == 1207 then		--ÌÖ·¥Ñà×ÓÎë
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 78, 121, 10 )
		return
	end
	if arg == 1208 then		--ÌôÕ½Æ®Ãì·å
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 190, 222, 10 )
		return
	end
	if arg == 1209 then		--ÌôÕ½Æ®Ãì·å
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 195, 214, 10 )
		return
	end	
	if arg == 1211 then		--¶ëÃ¼
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 145, 46, 40, 10 )
		return
	end
	if arg == 1212 then		--åÐÒ£
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 144, 140, 41, 10 )
		return
	end
	if arg == 1213 then		--ÌìÉ½
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 147, 93, 39, 10 )
		return
	end
	if arg == 1214 then		--Ã÷½Ì
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 141, 98, 60, 10 )
		return
	end
	if arg == 1215 then		--ÐÇËÞ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 146, 142, 54, 10 )
		return
	end
	if arg == 1216 then		--ÌìÁú
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 143, 95, 35, 10 )
		return
	end
	if arg == 1217 then		--ÉÙÁÖ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 139, 46, 41, 10 )
		return
	end
	if arg == 1218 then		--Ø¤°ï
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 140, 44, 38, 10 )
		return
	end
	if arg == 1219 then		--Îäµ±
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 142, 88, 52, 10 )
		return
	end
	if arg == 1221 then		--¹ÅÄ¹Ò»²ã
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 159, 68, 93, 10 )
	end
	if arg == 1222 then		--¹ÅÄ¹Îå²ã
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 163, 25, 25, 10 )
	end
	if arg == 1223 then		--¹ÅÄ¹°Ë²ã
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 166, 25, 12, 10 )
	end
	if arg == 1224 then		--µØ¹¬Ò»²ã
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 400, 227, 221, 10 )
	end
	if arg == 1225 then		--µØ¹¬Èý²ã
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 402, 225, 217, 10 )
	end
	if arg == 1226 then		--¸ß²ýÃÔ¹¬
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 537, 99, 102, 10 )
	end
	if arg == 1227 then		--º¹ÑªÁë
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 432, 87, 89, 10 )
		return
	end
	if arg == 1228 then		--Ëþ¿ËÀ­Âê¸É
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 427, 38, 24, 10 )
		return
	end
	if arg == 1231 then		--Â¥À¼ÖÖÖ²
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 49, 210, 10 )
		return
	end
	if arg == 1232 then		--²ÝÔ­µöÓã
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 20, 215, 173, 10 )
		return
	end
	if arg == 1241 then		--ÐþÎäµº-ÖÁ×ðÃûÈË
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 273, 175, 10 )
		return
	end
	if arg == 1242 then		--ÎÞÁ¿É½-ÑýºïÏÖÊÀ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 6, 43, 172, 10 )
		return
	end
	if arg == 1243 then		--¾µºþ-ÉÏ¹ÅÄ§ÊÞ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 210, 58, 10 )
		return
	end
	if arg == 1244 then		--¾µºþ-ÏÉ²ÝÕù¶á
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 101, 41, 10 )
		return
	end
	if arg == 1245 then		--Ê¥ÊÞÉ½±¦Ïä
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 142, 114, 10 )
		return
	end
	if arg == 1246 then		--Ê¥ÊÞÉ½
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 140, 116, 10 )
		return
	end
	if arg == 1251 then		--ÎäÒÄ±ùÑý
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 32, 99, 85, 10 )
	end
	if arg == 1252 then		--²ÔÉ½½ð¸Õ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 25, 165, 54, 10 )
	end
	if arg == 1253 then		--²ÝÔ­Ð¡°×
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 20, 65, 165, 10 )
	end
	if arg == 1254 then		--ÐþÎä¸òó¡
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 39, 214, 220, 10 )
		return
	end
	if arg == 1255 then		--Ê¥ÊÞÉ½Áú¹ê
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 178, 34, 10 )
		return
	end
	if arg == 1257 then		--Ê¥ÊÞÉ½Áú¹ê
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 139, 120, 10 )
		return
	end
	if arg == 1256 then		--Òø¿­Ñ©Ô­Æó¶ìÍõ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 188, 78, 47, 10 )
		return
	end
	if arg == 1220 then		--Ç®×¯
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 181, 64, 45, 10 )
		return
	end
	if arg == 6588 then		--Ã·Áë
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 33, 64, 45, 10 )
		return
	end
	if arg == 6589 then		--ËþÀïÄ¾
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 425, 123, 127, 10 )
		return
	end
	if arg == 6590 then		--ËþÀïÄ¾
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 423, 64, 45, 10 )
		return
	end
	if arg ==22223 then		--ËþÀïÄ¾
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 84, 47, 10 )
		return
	end
	--ÐÂ¼Ó´«ËÍ
	if arg ==22224 then		--¶Ø»ÍBOSS
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 8, 157, 130, 10 )
		return
	end
	if arg ==22225 then		--ÎÞÁ¿É½BOSS
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 6, 84, 174, 10 )
		return
	end
	if arg ==22226 then		--ÑàÍõ¹ÅÄ¹BOSS
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 159, 69, 90, 10 )
		return
	end
	if arg == 22227 then	--Òø¿­Ñ©Ô­¾ÅÀèÇõ³¤
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 188, 47, 118, 10 )
		return
	end
	if arg == 22228 then		--¾µºþ-ÉÏ¹ÅÄ§ÊÞ
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 121,134, 10 )
		return
	end
	if arg == 22229 then		--µØ¹¬¶þ²ãBOSS
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 401, 191, 166, 10 )
	end
	if arg == 22230 then		--ÊøºÓ¹ÅÕò
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 201, 212, 10 )
		return
	end
	if arg == 22231 then		--ÊøºÓ¹ÅÕò
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 123, 226, 227, 10 )
		return
	end
	if arg == 22232 then		--ÊøºÓ¹ÅÕò
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 170, 24, 223, 10 )
		return
	end
	if arg ==22252 then		--ÎÞÁ¿É½BOSS
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 6, 84, 174, 10 )
		return
	end
	
	
	

	
	
	
	
	
	
	
	
	if arg == 22222 then		--ËþÀïÄ¾
		local posX, posZ;
		posX, posZ = LuaFnGetWorldPos(sceneId, selfId);
		nObjID = LuaFnCreateMonster(sceneId,3517, posX, posZ, 27, 23, 321);
		if nObjID and nObjID ~= -1 then
		--	SetCharacterDieTime(sceneId, nObjID, 600000);
			SetCharacterTitle(sceneId, nObjID, "ki¬m tra BOSS");
		--	LuaFnSetMonsterExp(sceneId, nObjID, 0);
		--	LuaFnDisableMonsterDropBox(sceneId, nObjID);
		end
            local  nam= LuaFnGetName( sceneId, selfId )
		  local strText = format ("ki¬m tra BOSS sinh thành hoàn t¤t!", nam)						
		      BroadMsgByChatPipe(sceneId, selfId, strText, 4)
		
		   return
end
	if arg == 1113 then		--´óÀí1
		--Èç¹ûÍæ¼Ò¾ÍÔÚ´óÀí1Ôò²»´«ËÍ
		if sceneId == 2 then
			x002026_MsgBox( sceneId, selfId, targetId, "  các hÕ ðã tÕi ÐÕi Lý." )
		else
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 159, 174 )
		end
		return
	end
	if arg == 1114 then		--´óÀí2
		--Èç¹ûÍæ¼Ò¾ÍÔÚ´óÀí2Ôò²»´«ËÍ
		if sceneId == 71 then
			x002026_MsgBox( sceneId, selfId, targetId, "  các hÕ ðã tÕi ÐÕi Lý 2." )
		else
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 71, 241, 138 )
		end
		return
	end
	if arg == 1115 then		--´óÀí3
		--Èç¹ûÍæ¼Ò¾ÍÔÚ´óÀí3Ôò²»´«ËÍ
		if sceneId == 72 then
			x002026_MsgBox( sceneId, selfId, targetId, "  các hÕ ðã tÕi ÐÕi Lý 3." )
		else
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 72, 241, 138 )
		end
		return
	end

	for i, mp in x002026_g_mpInfo do
		if arg == i then
			CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, mp[2], mp[3], mp[4], 10 )
			return
		end
	end

	if arg == 1010 then		--ÊøºÓ¹ÅÕò
		-- add by zchw
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId, x002026_g_ScriptId);
			-- zchw fix Transfer bug
			UICommand_AddInt(sceneId, targetId);
			UICommand_AddString(sceneId, "GotoShuHeGuZhen");
			UICommand_AddString(sceneId, "Thúc Hà C± Tr¤n là là bän ð° không gia tång sát khí, vui lòng chú ý an toàn. Các hÕ xác nh§n mu¯n ði vào sao.");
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
function x002026_GotoShuHeGuZhen( sceneId, selfId, targetId )
	CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 200, 211, 20 );
	return
end
--**********************************
--¸ù¾Ýmôn pháiID»ñÈ¡môn pháiÐÅÏ¢
--**********************************
function x002026_GetMPInfo( mpID )
	local	mp
	local	i		= 0
	for i, mp in x002026_g_mpInfo do
		if mp[5] == mpID then
			return mp
		end
	end
	return nil
end

--**********************************
-- ¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x002026_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x002026_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
--¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x002026_MsgBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
--»Ö¸´ÑªºÍÆø
--**********************************
function x002026_Restore_hpmp( sceneId, selfId, targetId )
	RestoreHp( sceneId, selfId )
	RestoreMp( sceneId, selfId )
	RestoreRage( sceneId, selfId )
end