--ÐÄ·¨ÏµÍ³
--åÐÒ£×Ó 2019-8-4 12:58:58 ÖØ¹¹
---===================================================
x990011_g_scriptId = 990011
x990011_g_XinFa = {
	[0] = {1,2,3,4,5,6,55,72},
	[1] = {7,8,9,10,11,12,56,73},
	[2] = {13,14,15,16,17,18,57,74},
	[3] = {19,20,21,22,23,24,58,75},
	[4] = {25,26,27,28,29,30,59,76},
	[5] = {31,32,33,34,35,36,60,77},
	[6] = {37,38,39,40,41,42,61,78},
	[7] = {43,44,45,46,47,48,62,79},
	[8] = {49,50,51,52,53,54,63,80},
    [10] = {64,65,66,67,68,69,70,71},
	[11] = {81,82,83,84,85,86,87,88},
	[12] = {89,90,91,92,93,94,95,96},--¹í¹È
	[13] = {97,98,99,100,101,102,103,104},--ÌÒ»¨µº
}
x990011_g_EightXinFa = {71,72,73,74,75,76,77,78,79,80,88,96,103,104}
--µÚ°Ë±¾ÐÄ·¨Éý¼¶
function x990011_AddXinFa_Eight( sceneId, selfId, XinFaID) --µÚ°Ë±¾ÐÄ·¨
	--x990011_NotifyTip( sceneId, selfId, "µ÷ÊÔµã" )
	--return
	local MenPaiID = GetMenPai(sceneId, selfId)
	--ÕâÀïÒª½øÐÐÒ»´ÎÔÙÉ¸²é ,ÓÃÊý×é
	if HaveXinFa(sceneId,selfId,XinFaID) <= 0 then
		if LuaFnGetXinFaLevel(sceneId,selfId,XinFaID) < 1 then
	        CallScriptFunction( 990000, "BanID",sceneId,selfId) --Ö±½Ó×¥ÁË£¬¿Ï¶¨ÐÞ¸Ä¿Í»§¶ËÁË£¡
		end
	end
	local check = 0
	for i=1,getn(x990011_g_EightXinFa) do
	    if x990011_g_EightXinFa[i] == XinFaID then
		    check = check + 1
		end
	end
	if check == 0 or check > 1 then --´Ë´¦´ýÑéÖ¤
	    x990011_NotifyTip( sceneId, selfId, XinFaID)
	    x990011_NotifyTip( sceneId, selfId, "Máy chü dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERR-XF-02" )
		return
	end
	local nLevel = LuaFnGetXinFaLevel(sceneId, selfId, XinFaID)
	local nLevel = nLevel + 1
	if nLevel >= 119 then
		x990011_NotifyTip( sceneId, selfId, "#{GMDataPool_Info_Xinfo_Level_Is_Top}" )
        return
	end
	local Money = 500 * 1.5 * nLevel
	--x990011_NotifyTip( sceneId, selfId, nExp )
	--ÐÄ·¨ÕÛ°ë´¦Àí 2019-11-26 14:34:33 åÐÒ£×Ó
	Money = ceil(Money / 2);
	local EXP = 2000 * nLevel
	local nExp = GetExp(sceneId, selfId)
	if nExp < EXP then
	    x990011_NotifyTip( sceneId, selfId, "Kinh nghi®m thiªu" )
        return
	end
    local ret = LuaFnCostMoneyWithPriority(sceneId, selfId, Money)
    if ret ==-1 then
        x990011_NotifyTip( sceneId, selfId, "Ti«n vàng thiªu" )
        return
    end	
	LuaFnCostMoneyWithPriority (sceneId,selfId,Money)
	LuaFnSetXinFaLevel(sceneId,selfId,XinFaID,nLevel)
    LuaFnAddExp( sceneId, selfId, -EXP)
	x990011_NotifyTip( sceneId, selfId, "Tâm pháp thång c¤p thành công" )
	DispatchUICommand( sceneId, selfId, 201812202)
	return
end
--ÆÕÍ¨ÐÄ·¨Éý¼¶
function x990011_AddXinFa( sceneId, selfId, XinFaID)
	local MenPaiID = GetMenPai(sceneId, selfId)
	if x990011_g_XinFa[MenPaiID] == nil then
	    x990011_NotifyTip( sceneId, selfId, "Máy chü dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERR-XF-02" )
		return
	end
	local check = 0
	for i=1,8 do
	    if x990011_g_XinFa[MenPaiID][i] == XinFaID then
		    check = check + 1
		end
	end
	if check == 0 or check > 1 then
	    x990011_NotifyTip( sceneId, selfId, "Máy chü dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERR-XF-01" )
		return
	end
	local nLevel = LuaFnGetXinFaLevel(sceneId, selfId, XinFaID)
	local nLevel = nLevel + 1
	if nLevel > 129 then
		x990011_NotifyTip( sceneId, selfId, "#{GMDataPool_Info_Xinfo_Level_Is_Top}" )
        return
	end
	local Money = 500 * 1.5 * nLevel
	--ÐÄ·¨ÕÛ°ë´¦Àí 2019-11-26 14:34:33 åÐÒ£×Ó
	Money = ceil(Money / 2);
	local EXP = 2000 * nLevel
	local nExp = GetExp(sceneId, selfId)
	if nExp < EXP then
	    x990011_NotifyTip( sceneId, selfId, "Kinh nghi®m thiªu" )
        return
	end
    local ret = LuaFnCostMoneyWithPriority(sceneId, selfId, Money)
    if ret ==-1 then
        x990011_NotifyTip( sceneId, selfId, "Ti«n vàng thiªu" )
        return
    end	
	LuaFnCostMoneyWithPriority (sceneId,selfId,Money)
	LuaFnSetXinFaLevel(sceneId,selfId,XinFaID,nLevel)
    LuaFnAddExp( sceneId, selfId, -EXP)
	x990011_NotifyTip( sceneId, selfId, "Tâm pháp thång c¤p thành công" )
	DispatchUICommand( sceneId, selfId, 201812202)
	return
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x990011_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end