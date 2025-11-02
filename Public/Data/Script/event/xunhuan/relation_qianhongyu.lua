-- ÁìÈ¡Ç®ºêÓî³ÆºÅ

-- ½Å±¾ºÅ
x050106_g_scriptId = 050106

-- ³ÆºÅÁÐ±í
x050106_g_TitleList = {
	{
		relation = 100,
		title = "Di®t phï Nghîa sî",
		failMsg = "    Mu¯n ÐÕt ðßþc nh¤t c¤p Danh hi®u, Các hÕ Ta Trong lúc ðó  Quan h® Giá tr¸ Ít nh¤t Mu¯n ÐÕt t¾i 1000, Có l¨ nhi«u Hoàn thành Vài l¥n Di®t phï LÕi ðªn Tìm ta Nào.",
		succMsg = "    Các hÕ Võ công R¤t cao, TÕi hÕ Th§p ph¥n Kính n¬, Giang h° Nghe ð°n Các hÕ Là #RDi®t phï Nghîa sî #W, Ta xem Hoàn toàn xÑng ðáng!",
	},
	{
		relation = 200,
		title = "phá phï Hi®p sî",
		failMsg = "    Mu¯n ÐÕt ðßþc C¤p 2 Danh hi®u, Các hÕ Ta Trong lúc ðó  Quan h® Giá tr¸ Ít nh¤t Mu¯n ÐÕt t¾i 2000, Có l¨ nhi«u Hoàn thành Vài l¥n Di®t phï LÕi ðªn Tìm ta Nào.",
		succMsg = "    Các hÕ Võ công R¤t cao, TÕi hÕ Th§p ph¥n  Kính n¬, Giang h° Nghe ð°n Các hÕ Là #Rphá phï Hi®p sî #W, Ta xem Hoàn toàn xÑng ðáng!",
	},
	{
		relation = 400,
		title = "tr¤n phï anh hi®p",
		failMsg = "    Mu¯n ÐÕt ðßþc Ba c¤p Danh hi®u, Các hÕ Ta Trong lúc ðó  Quan h® Giá tr¸ Ít nh¤t Mu¯n ÐÕt t¾i 4000, Có l¨ nhi«u Hoàn thành Vài l¥n Di®t phï LÕi ðªn Tìm ta Nào.",
		succMsg = "    Các hÕ Võ công R¤t cao, TÕi hÕ Th§p ph¥n  Kính n¬, Giang h° Nghe ð°n Các hÕ Là #Rtr¤n phï anh hi®p #W, Ta xem Hoàn toàn xÑng ðáng!",
	},
	{
		relation = 650,
		title = "Thiên hÕ phï Kiªn s¥u",
		failMsg = "    Mu¯n ÐÕt ðßþc TÑ c¤p Danh hi®u, Các hÕ Ta Trong lúc ðó  Quan h® Giá tr¸ Ít nh¤t Mu¯n ÐÕt t¾i 6500, Có l¨ nhi«u Hoàn thành Vài l¥n Di®t phï LÕi ðªn Tìm ta Nào.",
		succMsg = "    Các hÕ Võ công R¤t cao, TÕi hÕ Th§p ph¥n  Kính n¬, Giang h° Nghe ð°n Các hÕ Là #RThiên hÕ phï Kiªn s¥u #W, Ta xem Hoàn toàn xÑng ðáng!",
	},
}

--**********************************
-- ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x050106_OnDefaultEvent( sceneId, selfId, targetId )
	local opt = GetNumText()
	if opt == 7 then							-- ÁìÈ¡³ÆºÅ
		x050106_GetTitleOptions( sceneId, selfId, targetId )
	elseif opt == 8 then						-- ÁìÈ¡ÐÂµÄ³ÆºÅ
		x050106_GetNewTitle( sceneId, selfId, targetId )
	end
end

--**********************************
-- ÁÐ¾ÙÊÂ¼þ
--**********************************
function x050106_OnEnumerate( sceneId, selfId, targetId )
	AddNumText( sceneId, x050106_g_scriptId, "Lînh Danh hi®u", 8, 7 )
end

--**********************************
-- µã»÷ÁìÈ¡³ÆºÅÑ¡Ïî
--**********************************
function x050106_GetTitleOptions( sceneId, selfId, targetId )
	local str = format( "    A,%s, Ta Ð¯i v¾i Hoàn thành Truy b¡t Di®t phï Nhi®m vø  Anh hùng Luôn R¤tlà Bµi phøc, Hi®n tÕi Các hÕ Cüa tôi Quan h® Giá tr¸ Là %d, ðß½ng Các hÕ Cüa tôi Quan h® Giá tr¸ ÐÕt t¾i 1000,2000,4000,6500 Ð«u có th¬ L¤y tÕi Ta N½i này Ð±i Danh hi®u.",
		GetName( sceneId, selfId ), GetMissionData( sceneId, selfId, MD_RELATION_QIANHONGYU ) )

	BeginEvent( sceneId )
		AddText( sceneId, str )
		AddNumText( sceneId, x050106_g_scriptId, "Lînh Danh hi®u M¾i", 8, 8 )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- µã»÷ÁìÈ¡ÐÂ³ÆºÅÑ¡Ïî
--**********************************
function x050106_GetNewTitle( sceneId, selfId, targetId )
	BeginEvent( sceneId )
		local str = ""
		local curTitle = GetQHYTitle( sceneId, selfId )
		local relation = GetMissionData( sceneId, selfId, MD_RELATION_QIANHONGYU )
		local loc = 1

		for i = 1, getn( x050106_g_TitleList ) do
			if curTitle == x050106_g_TitleList[i].title then
				loc = i
				break
			end
		end

		if loc == getn( x050106_g_TitleList ) then
			str = "    Các hÕ Nay Ðã là danh quan Giang h° Thiên hÕ phï Kiªn s¥u , Trên giang h° D° b§y bÕ vån Các hÕ Tên M²i ngß¶i Táng ðäm, Ngß¶i ngß¶i Kinh tâm A. Ðã Ko có R¤t cao Danh hi®u Có th¬ Bi¬u ðÕt Nång lñc cüa ngß½i."
		else
			for i = loc, getn( x050106_g_TitleList ) do
				if relation < x050106_g_TitleList[i].relation then
					str = x050106_g_TitleList[i].failMsg
					break
				elseif x050106_g_TitleList[i].title ~= GetQHYTitle( sceneId, selfId ) then		-- µ±Ç°³ÆºÅ²»ÊÇ±¾³ÆºÅ
					SetQHYTitle( sceneId, selfId, x050106_g_TitleList[i].title )
					DispatchAllTitle( sceneId, selfId )
					str = x050106_g_TitleList[i].succMsg
					break
				end
			end
		end

		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
