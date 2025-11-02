--¸£½µÌìÁú
--[BUILD 2019-6-3 08:09:44 åÐÒ£×Ó QQ857904341]
--½Å±¾ºÅ
x890509_g_scriptId = 890509
x890509_g_FuJiangTianLongActivityRefix = { 0.03, 0.06, 0.10 }		-- Á¬ÐøÌìÊý¶ÔÓ¦µÄ¾­ÑéÔö³¤(»î¶¯)
x890509_g_FuJiangTianLongOriginalRefix = { 0.1, 0.2, 0.35 }		-- Á¬ÐøÌìÊý¶ÔÓ¦µÄ¾­ÑéÔö³¤(Ô­Ê¼)
-- ·Ç»î¶¯ÆÚ¼ä¸øµÄ¾­ÑéÖµ
x890509_g_FuJiangTianLongExp = { 							--×¢ÒâÂß¼­ÖÐ£¬Õâ¸ö»ù´¡ÖµÓÖ³ËÒÔÁË1.5
	565908, --50
	608880, --51
	651853, --52
	694825, --53
	737797, --54
	780769, --55
	823742, --56
	866714, --57
	909686, --58
	952659, --59
	995631, --60
	1038603, --61
	1081575, --62
	1124548, --63
	1167520, --64
	1210492, --65
	1253465, --66
	1296437, --67
	1339409, --68
	1382381, --69
	1455354, --70
	1513326, --71
	1605002, --72
	1710000, --73
	1814997, --74
	1919994, --75
	2024991, --76
	2108208, --77
	2181510, --78
	2254812, --79
	2328114, --80
	2401416, --81
	2474719, --82
	2548021, --83
	2621323, --84
	2694625, --85
	2767927, --86
	2841229, --87
	2914531, --88
	3061136, --89
	3207740, --90
	3354344, --91
	3500948, --92
	3647553, --93
	3794157, --94
	3940761, --95
	4087365, --96
	4233970, --97
	4380574, --98
	4527178, --99
	4673782, --100
	4820387, --101
	4966991, --102
	5113595, --103
	5260199, --104
	5406804, --105
	5553408, --106
	5700012, --107
	5846616, --108
	5993221, --109
	6139825, --110
	6286429, --111
	6433033, --112
	6579637, --113
	6726242, --114
	6872846, --115
	7019450, --116
	7166054, --117
	7312659, --118
	7459263, --119
}
-- »î¶¯¸øµÄ¾­ÑéÖµ
x890509_g_ActivityExp = {	-- ÕâÀïµÄ¾­ÑéÖµÒÑ¾­ÊÇ³ËÒÔ1.5±¶ÁË, ËùÒÔÂß¼­ÖÐÎÞÐèÔÙ³Ë
1376080, -- 50
1477184, -- 51
1578850, -- 52
1681092, -- 53
1783920, -- 54
1887341, -- 55
1991373, -- 56
2096022, -- 57
2201302, -- 58
2307220, -- 59
2597078, -- 60
2712223, -- 61
2828041, -- 62
2944546, -- 63
3061744, -- 64
3179651, -- 65
3298274, -- 66
3417627, -- 67
3537720, -- 68
3658565, -- 69
4114361, -- 70
4280549, -- 71
4528182, -- 72
4808488, -- 73
5089600, -- 74
5371532, -- 75
5654290, -- 76
5885764, -- 77
6094360, -- 78
6303820, -- 79
6942736, -- 80
7375404, -- 81
7834434, -- 82
8321410, -- 83
8838014, -- 84
9386030, -- 85
9967345, -- 86
10583965, -- 87
11238012, -- 88
11931735, -- 89
12749704, -- 90
13312277, -- 91
13876110, -- 92
14441215, -- 93
15007599, -- 94
15575285, -- 95
16144280, -- 96
16714602, -- 97
17286262, -- 98
17859276, -- 99
19509158, -- 100
19580206, -- 101
19651715, -- 102
19723691, -- 103
19796137, -- 104
19869057, -- 105
19942454, -- 106
20016333, -- 107
20090697, -- 108
20165551, -- 109
20240899, -- 110
20316742, -- 111
20393089, -- 112
20469940, -- 113
20547300, -- 114
20625172, -- 115
20703563, -- 116
20782474, -- 117
20861910, -- 118
20941876, -- 119
};
--Êý¾Ý½á¹¹
--12345678
--123
--23 --Á¬ÐøÌìÊý
--45678
--**********************************
--´ò¿ª¸£½µÌìÁú½çÃæ
--**********************************
function x890509_OpenLayout(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 50 then
		x890509_NotifyTip( sceneId, selfId, "#{FJTL_140305_05}")
		return
	end
	local nMDData = GetMissionDataEx(sceneId,selfId,MD_FUJIANGTIANLONG)
	local nCurrentTime = date("%Y%m%d",GetGameTime(sceneId,selfId))
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nCurrentTime )
		UICommand_AddInt( sceneId, nMDData)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 2019060302 )
	return
end
--**********************************
--¿ªÊ¼Æí¸£
--**********************************
function x890509_DoBless(sceneId,selfId,nParam)
	if GetLevel(sceneId,selfId) < 50 then
		x890509_NotifyTip( sceneId, selfId, "#{FJTL_140305_05}")
		return
	end
	local Mission_Variable = GetMissionDataEx(sceneId,selfId,MD_FUJIANGTIANLONG)
	local lastBlessDay = mod(Mission_Variable,100000)
	local curDayTime = x890509_GetDayTime(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	local MidData = floor(Mission_Variable/100000)
	local lianxuDays = mod(MidData,100)
	local diffDays = 0;
	local curDayTimeYear = floor(curDayTime/1000)
	local lastDayTimeYear = floor(lastBlessDay/1000)
	if curDayTimeYear == lastDayTimeYear then
		diffDays = curDayTime - lastBlessDay
	elseif curDayTimeYear > lastDayTimeYear then
		if curDayTimeYear == lastDayTimeYear + 1 then
			local lastYearDays = mod(lastBlessDay,1000)
			local curYearDays = mod(curDayTime,1000)
			if mod(lastDayTimeYear, 4) == 0 then
				diffDays = 366 - lastYearDays + curYearDays
			else
				diffDays = 365 - lastYearDays + curYearDays
			end
		else
			diffDays = 3 + 1; ---ÕâÀïÄ¬ÈÏx890509_g_MaxLianXuDays Õâ¸öÖµÊÇÐ¡ÓÚ365µÄ
		end
	else
		return
	end
	if diffDays > lianxuDays then
		lianxuDays = 0
	elseif diffDays > 0 then
		lianxuDays = lianxuDays - (diffDays - 1)
	end
	-- Æí¸£°´Å¥
	if curDayTime == lastBlessDay then	-- ½ñÌìÆí¸£¹ýÁË
		x890509_NotifyTip( sceneId, selfId, "#{FJTL_140305_06}") --Îª±ÜÃâ¸£ÔµÓÃ¾.¬Ã¿ÈÕ½ö¿ÉÆí¸£1´Î£¬Äú½ñÈÕÆí¸£´ÎÊýÒÑ´ïÉÏÏÞ£¬ÇëÃ÷ÈÕÔÙÀ´.
		return
	end
	local nLevel = GetLevel(sceneId,selfId)
	local baseExp = x890509_g_ActivityExp[nLevel - 49]
	if baseExp == nil then
		return
	end
	rewardExp = baseExp
	local rewardExp1 = floor(baseExp*(x890509_g_FuJiangTianLongActivityRefix[1] + 1))		--¼ÆËã¾­Ñé
	local rewardExp2 = floor(baseExp*(x890509_g_FuJiangTianLongActivityRefix[2] + 1))
	local rewardExp3 = floor(baseExp*(x890509_g_FuJiangTianLongActivityRefix[3] + 1))
	if lianxuDays > 0 and x890509_g_FuJiangTianLongActivityRefix[lianxuDays] ~= nil then
		rewardExp = floor(baseExp*(x890509_g_FuJiangTianLongActivityRefix[lianxuDays] + 1))		--¼ÆËã¾­Ñé
	end
	--¸£½µÁîÌí¼Ó 2019-11-18 12:30:34 åÐÒ£×Ó
	--38002908
	local nFJLNumber = LuaFnMtl_GetCostNum(sceneId,selfId,38002908);
	if nFJLNumber < 1 then
		--ÌìÊýÇø·Ö 2019-10-27 16:10:51 åÐÒ£×Ó
		local nNeedYuanBaoByDay = {2000,5000,20000,50000}
		local needYuanbao = nNeedYuanBaoByDay[lianxuDays + 1]--200
		if needYuanbao == nil then
			needYuanbao = 50000;
		end
		local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
		if nYuanBao < needYuanbao then
			x890509_NotifyTip( sceneId, selfId, "Kim nguyên bäo cüa bÕn thiªu"..needYuanbao.."ði¬m, không th¬ tiªn hành chúc phúc.")
			return
		end
	else
		x890509_NotifyTip( sceneId, selfId, "Túi ð° cüa bÕn t°n tÕi phúc hàng l®nh, M£c ð¸nh kh¤u tr× phúc hàng l®nh")
	end
	
	
	baseExp = floor(baseExp/10000)
	rewardExp1 = floor(rewardExp1/10000)
	rewardExp2 = floor(rewardExp2/10000)
	rewardExp3 = floor(rewardExp3/10000)
	rewardExp = floor(rewardExp/10000)
	local nSrcExp = x890509_g_FuJiangTianLongExp[ nLevel - 49 ];
	if ( nSrcExp == nil ) then
		return
	end
	nSrcExp = nSrcExp * 1.5;	-- Ô­À´µÄÂß¼­»¹ÊÇÒª³ËÒÔ1.5±¶µÄ
	if ( lianxuDays > 0 and x890509_g_FuJiangTianLongOriginalRefix[ lianxuDays ] ~= nil ) then
		nSrcExp = floor( nSrcExp * ( x890509_g_FuJiangTianLongOriginalRefix[ lianxuDays ] + 1 ) );
	end
	nSrcExp = floor( nSrcExp / 10000 );
--	x890509_NotifyTip( sceneId, selfId, "rewardExp "..rewardExp.." nSrcExp "..nSrcExp)
	rewardExp = rewardExp * 10000 --×îÖÕ¾­Ñé
	--2019-10-27 16:22:21 åÐÒ£×Ó ¾­ÑéÕÛ°ë
	rewardExp = floor(rewardExp / 2);
	
	local nShowExp = rewardExp
	nSrcExp = nSrcExp * 10000 --×îÖÕ¶îÍâ¾­Ñé¡¾´Ë´¦ÔÝ²»Ê¹ÓÃ¡¿
	--¾­Ñé²Ù×÷
	AddExp(sceneId,selfId,rewardExp) --ÒýÇæÐÞÕý£¬2019-7-7 16:11:43 Ö±½Ó¸³Öµ¾­Ñé¼´¿É
--	if rewardExp < 700000 then
--		AddExp(sceneId,selfId,700000)
--	else
--		for i = 1,floor(rewardExp/700000) do
--			AddExp(sceneId,selfId,700000)
--			rewardExp = rewardExp - 700000
--		end
--		AddExp(sceneId,selfId,rewardExp)
--	end
	--¸£½µÁî 2019-11-18 12:32:36 åÐÒ£×Ó
	if nFJLNumber > 0 then
		LuaFnDelAvailableItem(sceneId,selfId,38002908,1)
	else
		LuaFnCostYuanBao(sceneId,selfId,needYuanbao)--¿Û³ýÔª±¦
	end
	lianxuDays = mod(MidData,100) + 1 --Á¬ÐøÌìÊý
	local nFinalData = lianxuDays * 100000 + x890509_GetDayTime(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	SetMissionDataEx(sceneId,selfId,MD_FUJIANGTIANLONG,nFinalData)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x890509_NotifyTip( sceneId, selfId, format("Chúc phúc thành công, bÕn ðÕt ðßþc kinh nghi®m %s.",nShowExp))
	if lianxuDays == 2 then
		x890509_NotifyTip( sceneId, selfId, format("#{FJTL_140305_13}"))
	elseif lianxuDays == 3 then
		x890509_NotifyTip( sceneId, selfId, format("#{FJTL_140305_14}"))
	else
		x890509_NotifyTip( sceneId, selfId, format("#{FJTL_140305_12}"))
	end
	x890509_OpenLayout(sceneId,selfId)
end
--**********************************
--Ë¢ÐÂUI½çÃæ
--**********************************
function x890509_RefreshLayout(sceneId,selfId)
	local Mission_Variable = GetMissionDataEx(sceneId,selfId,MD_FUJIANGTIANLONG)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 1 )
		UICommand_AddInt( sceneId, Mission_Variable )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 890509 )
	return
end
-- *************************
-- »ñÈ¡µ±Ç°Ê±¼ä
-- *************************
function x890509_GetDayTime(ServerDayTime)
	local CurrDay = mod(ServerDayTime, 100)
	local tempData = floor(ServerDayTime/100)
	local CurrMonth = mod(tempData, 100)
	local CurrYear = floor(ServerDayTime/10000)
	local yearPart = mod(CurrYear,100)
	local dayPart = 0
	local smallMonth = {4,6,9,11}
	for i = 1, CurrMonth - 1 do
		if i == 2 then
			if mod(CurrYear,4) == 0 then
				dayPart = dayPart + 29
			else
				dayPart = dayPart + 28
			end
		else
			local findIt = 0;
			for j, TempVal in smallMonth do
				if TempVal == i then
					dayPart = dayPart + 30
					findIt = 1
					break
				end
			end
			if findIt == 0 then
				dayPart = dayPart + 31
			end
		end
	end
	return (yearPart*1000 + dayPart + CurrDay - 1)
end
--**********************************
--ÆÁÄ»ÖÐ¼äÌáÊ¾£º
--**********************************
function x890509_NotifyTip( sceneId, selfId, Tips)
	BeginEvent( sceneId )
		AddText( sceneId, Tips )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end