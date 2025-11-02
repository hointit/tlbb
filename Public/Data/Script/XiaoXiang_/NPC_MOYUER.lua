--¹ÛÉ½º£¹ÛÉÍÐÔNPC 
--»Ê¹Ú 2021-8-7 22:47:31

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
-- function x807110_OnDefaultEvent( sceneId, selfId,targetId )
	-- BeginEvent(sceneId)
		-- AddText(sceneId,"  ÔÙ¹ý¼¸ÈÕ¾ÍÊÇÇåÃ÷½ÚÁË£¬ÄÇÊ±ºòËÕÖÝÂëÍ·¿Ï¶¨»áÈÈÄÖÎÞ±È.ÈôÄÜ°ÑÕâËÕÖÝµÄÃÀ¾°¸¶ÓÚµ¤ÇàÖ®ÖÐ£¬ÄÇ¸Ã¶àºÃ°.¡")
	-- EndEvent(sceneId)
	-- DispatchEventList(sceneId,selfId,targetId)
-- end

--½Å±¾ºÅ
x807110_g_ScriptId = 807110

x807110_g_eventList={931121,931122,931123}

--**********************************
--ÊÂ¼þÁÐ±í 
--**********************************
function x807110_OnDefaultEvent( sceneId, selfId,targetId )
	if  LuaFnGetName( sceneId, targetId ) == "Tr¥m Hàn Châu" then
		BeginEvent(sceneId)
			AddText( sceneId,"          #cFF0000[Quan S½n Häi Phó Bän] chßa hoàn thành." )
			AddText( sceneId,"#GTúy Giang H°: ðµc nh¤t vô nh¸ Quan S½n Häi" )
			AddText( sceneId,"Phó bän ðµ khó r¤t cao, yêu c¥u l§p nhóm tiªn vào." )
			AddText( sceneId,"#YPhó bän t±ng cµng chia làm ba t¥ng ðµ khó" )
			AddText( sceneId,"#c66ccffT¥ng 1: C± Ð°ng Tß¾c Ðài (m²i ngày vào mµt l¥n)" )
			AddText( sceneId,"#c66ccffT¥ng 2: Thiên Nh§n Hoàng S½n (khó!)" )
			AddText( sceneId,"#c66ccffT¥ng 3: Lång Vân ÐÕi Ph§t (khó!)" )
			for i, eventId in x807110_g_eventList do
				CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
			end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)

	end

	--¹ÅÍ­È¸Ì¨£º
	if  LuaFnGetName( sceneId, targetId ) == "Ninh ºc" then
		AddText( sceneId, "#e336600#gfff0f5Hi®p chi ðÕi giä, vì nß¾c vì dân, sinh tØ không tiªc. th¤y b¤t bình ta cái bang ð® tØ ti®n ðªn quän thßþng quan tâm!" )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Hi®p Du®" then
		AddText( sceneId, "#e660066#gFFFF00Ta biªt giang h° gian r¤t nhi«u sñ tình, không phäi mµt thanh ðao có th¬ giäi quyªt . Nhßng sau khi nhìn th¤y r¤t nhi«u h¡c ám v¾i máu tß½i, Minh Tôn nói cho ta biªt, ta mu¯n giªt ngß¶i." )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Mµ Dung CØu" then
		AddText( sceneId, "#e0000ff#g0ceff3Ta mµ dung s½n trang tuy nói dî hòa vi quý, nhßng môn hÕ ð® tØ g£p nÕn ta có th¬ nào khoanh tay ðÑng nhìn, sß ð® các hÕ ch¶, sß huynh này t¾i cÑu ngß½i!" )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Chu Linh Vû" then
		AddText( sceneId, "#e0000ff#g28f1ffXem ra võ lâm s¾m quên ta phái t± sß Thiên S½n Ð°ng Lão oai danh, Hß cung chü có l®nh, các hÕ tr¯n không thoát ðâu!" )
		return
	end
	--Ç§Øð»ÆÉ½£º
	if  LuaFnGetName( sceneId, targetId ) == "Quách ÐÕi B¢ng" then
		AddText( sceneId, "#e006699#gFF00FFTiêu dao t¥m ð¸ch l®nh tìm chính là các hÕ? Ngoan ngoãn theo ta ði mµt chuyªn nào!" )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Ðß¶ng Thiên Xuyên" then
		AddText( sceneId, "#e6633ff#g9F9F9FHôm nay ta t¾i n½i này, chính là b·i vì ta mu¯n nói cho các hÕ, ta ð¯i v¾i ngß½i, r¤t b¤t mãn." )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Tào Kì" then
		AddText( sceneId, "#eFFFF00#g11Cc3FC¯c chü s¾m có l¶i tiên ðoán, tråm nåm khó g£p Sát Tinh, hôm nay ngay tÕi ðây ch¤m dÑt nào!" )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Tô Kính Trì" then
		AddText( sceneId, "#e336600#gFFF0F5Ðinh chß·ng môn qua ð¶i sau ðó, luôn luôn cäm th¤y ta Phái Tinh Túc m²i ngß¶i có th¬ khi, nhßng nhæng ngß¶i này thß¶ng thß¶ng s¯ng nhi«u nh¤t không quá mµt ðêm, ta xem các hÕ cûng tß·ng nªm thØ ta tinh túc Trùng Ðµc lþi hÕi!" )
		return
	end
	
	--ÁèÔÆ´ó·ð£º
	if  LuaFnGetName( sceneId, targetId ) == "Minh L® ÐÕi Sß" then
		AddText( sceneId, "#e996666#gff6f00Trong lúc xu¤t tñ , phß½ng trßþng nói, sát gi¾i, nên hß thì hß, nªu là bá tánh, b¥n tång nh§n." )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Lê Tø Phong" then
		AddText( sceneId, "#e6600ff#gFF00FFMµt khi ðã nhß v§y, không c¥n nhi«u l¶i. B¥n ðÕo nguy®n l¤y trong tay ba thß¾c kiªm, xin vui lòng ðªn hoàng tuy«n trên ðß¶ng u¯ng chén trà." )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "Thiên Nham ÐÕi Sß" then
		AddText( sceneId, "#e998800#gFFFFF0Ta tuân theo tñ nµi mµt ðß¶ng truy tìm ðªn t§n ðây, thí chü, ta Thiên Long Tñ cùng ngß½i không oán không thù, các hÕ tÕi sao t±n hÕi lão sß huynh ta nåm ¤y, nÕp mÕng ði!" )
		return
	end
	if  LuaFnGetName( sceneId, targetId ) == "T¯ng Thiên Thu" then
		AddText( sceneId, "#ecc6699#gffff88Cho cä thª nhân biªt, ta Nga Mi ð® tØ song kiªm TÕo Hóa, nØa ph¥n không sþ máu tß½i d½ b¦n cüa ác nhân!" )
		return
	end
  end


--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x807110_OnEventRequest( sceneId, selfId, targetId, eventId )
	for i, findId in x807110_g_eventList do
		if eventId == findId then
			CallScriptFunction( eventId, "OnEventRequest",sceneId, selfId, targetId, GetNumText(),x807110_g_ScriptId )
		return
		end
	end
	--ÁÙÊ±²âÊÔ
	-- if GetNumText()  == 20 then
		-- CallScriptFunction((920310), "XiaoXiang_ServerCall",sceneId, 3000, 1 )
	-- end
end