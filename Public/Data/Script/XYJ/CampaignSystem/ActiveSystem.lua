--XYJ
--»îÔ¾ÖµÏµÍ³
--QQ 857904341
--20190502:1.·ÖÀëìÅ×°ÏµÍ³
--		   	2.ÐÞ¸Ä»îÔ¾Öµ´æ´¢·½Ê½
---===================================================
--ÒÔÏÂÊÇµ±Ç°ÒÑ´æÔÚµÄsignÀûÓÃ
--1 Ã¿ÈÕ³õ´ÎµÇÂ¼ÓÎÏ· ¡¾OK¡¿
--2  Ê¦ÃÅÈÎÎñ-Ã¿»·¡¾OK¡¿
--3  ÐÒÔË¿ì»îÈý¡¾OK¡¿
--4  Ò»Ç§ÁãÒ»¸öÔ¸Íû¡¾OK¡¿
--5  ÕäççÆå¾Ö¡¾OK¡¿´ý²âÊÔ
--6  õí¾Ï¡¾OK¡¿
--7  °Ù±äÁ³Æ×¡¾OK¡¿
--8  ÍµÏ®ÃÅÅÉ¡¾OK¡¿
--9  Ôô±øÈëÇÖ¡¾OK¡¿
--10  ÌÖ·¥Ñà×ÓÎë¡¾OK¡¿
--11  É±ÐÇ¡¾OK¡¿
--12  ËÄ¾ø×¯¡¾OK¡¿
--13  Â¥À¼Ñ°±¦¡¾OK¡¿
--14  ³õÕ½çÎç¿·å¡¾OK¡¿
--15  ¾öÕ½çÎç¿·å¡¾OK¡¿
--16  ÀÅ‹Ö¸£µØ
--17  ÉÏ¹ÅÍõÁê
--18  ÈýÉñ»Ã¾³
--19  ¾öÕ½ÉÙÊÒÉ½¡¾OK¡¿
x990012_g_scriptId = 990012
x990012_g_ActiveCountLimted = {
    [1] = 1,
	[2] = 20,
	[3] = 1,
	[4] = 1,
	[5] = 1,
	[6] = 1,
	[7] = 1,
	[8] = 2,
	[9] = 2,
	[10] = 1,
	[11] = 3,
	[12] = 2,
	[13] = 1,
	[14] = 2,
	[15] = 2,
	[16] = 1,
	[17] = 1,
	[18] = 1,
	[19] = 1,
}
x990012_g_TextWeekBox = {
	[1] = {"#{ZHYTS_120105_20}",1},
	[2] = {"#{ZHYTS_120105_21}",3},
	[3] = {"#{ZHYTS_120105_22}",5},
	[4] = {"#{ZHYTS_120105_23}",7},
}
--**********************************
--ÖÜ»îÔ¾½±ÀøÁìÈ¡
--**********************************
function x990012_WeekHuoyuePrize(sceneId,selfId,nPos)
--	if nPos == nil or nPos < 1 or nPos > 3 then
--		return
--	end
--	local mWeekActiveNum = GetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_NUM);
--	if mWeekActiveNum < x990012_g_TextWeekBox[nPos][2] then
--		x990012_NotifyTip(sceneId,selfId,"±¾ÖÜµÄ»îÔ¾ÌìÊýÉÐÎ´´ïµ½"..x990012_g_TextWeekBox[nPos][2].."Ìì£¬ÎÞ·¨ÁìÈ¡"..x990012_g_TextWeekBox[nPos][1].."ÖÐÕä²ØµÄ»îÔ¾ºÃÀñ")
--		return
--	end
--	--¼ì²éÁìÈ¡×´Ì¬
--	local nWeekActivePrizeData = GetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_DATA);
--	local nDataTable = {mod(nWeekActivePrizeData,10),mod(floor(nWeekActivePrizeData/10),10),floor(nWeekActivePrizeData/100)}
--	if nDataTable[nPos] == 1 then
--		x990012_NotifyTip(sceneId,selfId,"±¾ÖÜÒÑÁìÈ¡¹ý"..x990012_g_TextWeekBox[nPos][1].."ÖÐµÄ»îÔ¾ºÃÀñ£¬ÇëÏÂÖÜÔÙÀ´ÁìÈ¡")
--		return
--	end
--	--ÕâÀï°´ÃèÊöÀ´Ð´
--	BeginAddItem(sceneId)
--	if nPos == 1 then
--		AddItem( sceneId,20800033, 4) --¾ÅÌìÓñËébind
--	elseif nPos == 2 then
--		AddItem( sceneId,20800033, 10)
--		AddItem( sceneId,20310168, 50)--½ð²ÏË¿bind
--	elseif nPos == 3 then
--		AddItem( sceneId,20800033, 16)
--		AddItem( sceneId,38001523, 1) --ÎÞÏàÁéÊ¯
--	end
--	if EndAddItem(sceneId,selfId) <= 0 then
--		x990012_NotifyTip(sceneId,selfId,"#{ZZFP_150908_13}")
--		return
--	end
--	AddItemListToHuman(sceneId,selfId)
--	--±£´æ±¦ÏäÊý¾Ý
--	nDataTable[nPos] = 1;
--	local nFinalData = (nDataTable[3] * 100) + (nDataTable[2] * 10) + nDataTable[1]
--	SetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_DATA,nFinalData);
--	--
--	x990012_NotifyTip(sceneId,selfId,"³É¹¦»ñµÃ"..x990012_g_TextWeekBox[nPos][1].."ÖÐÕä²ØµÄ»îÔ¾ºÃÀñ")
--	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
--	--Ë¢ÐÂ±¦Ïä×´Ì¬
--	BeginUICommand( sceneId )
--		UICommand_AddInt( sceneId, nPos )
--		for i = 1,3 do
--			UICommand_AddInt( sceneId, nDataTable[i])
--		end
--	EndUICommand( sceneId )
--	DispatchUICommand( sceneId, selfId, 20130115 ) 
end
--**********************************
--ÖÜ»îÔ¾½±Àø
--åÐÒ£×Ó 2019-8-21 19:50:23
--**********************************
function x990012_OpenWeekHuoyuehaoli(sceneId,selfId)
--	local mWeekActiveNum = GetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_NUM);
--	local nWeekActivePrizeData = GetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_DATA);
--	local nDataTable = {mod(nWeekActivePrizeData,10),mod(floor(nWeekActivePrizeData/10),10),floor(nWeekActivePrizeData/100)}
--	BeginUICommand( sceneId )
--		UICommand_AddInt( sceneId, mWeekActiveNum )
--		for i = 1,3 do
--			UICommand_AddInt( sceneId, nDataTable[i])
--		end
--	EndUICommand( sceneId )
--	DispatchUICommand( sceneId, selfId, 1000000095 ) 
end
--**********************************
--Áì½±
--**********************************
function x990012_GetHuoYueHaoLi(sceneId,selfId,nIndex)
	if nIndex < 1 or nIndex > 4 then
	    return
	end
	local ActPoint = GetMissionData(sceneId,selfId,PLAYER_ACTIVE_POINT)
	local TimeSign,_,ActItem,ActiveData = x990012_GetActiveData(sceneId,selfId)
	local ActPointNeed = {1,50,150,450}
	local BoxName = {"Thanh Ð°ng bäo rß½ng","BÕch Ngân bäo rß½ng","Hoàng Kim bäo rß½ng","Phï Thúy bäo rß½ng"}
	if tonumber(ActPoint) < ActPointNeed[nIndex] then
	    x990012_NotifyTip(sceneId,selfId,"BÕn hôm nay ðÕt ðßþc ði¬m nång ðµng t±ng cµng ðÕt t¾i "..ActPointNeed[nIndex].." ði¬m sau ðó, m¾i có th¬ lînh "..BoxName[nIndex].." trân quý nång ðµng häo l­ ")
		return
	end
	--ActItemµ¥¶À´¦Àí"0 0 0 0" --MMPÊý¾Ý½á¹¹²¿·ÖÃ»¿¼ÂÇµ½£¬½ô¼±²¹¾È SUNYAN 20181228
	local pos1,pos2,Box1,Box2,Box3,Box4 = strfind(ActItem,"(.*)\t(.*)\t(.*)\t(.*)")
	local BoxData = {tonumber(Box1),tonumber(Box2),tonumber(Box3),tonumber(Box4)}
	if BoxData[nIndex] == 1 then
	    x990012_NotifyTip(sceneId,selfId,"Hôm nay ðã lînh quá "..BoxName[nIndex].." Bên trong nång ðµng häo l­, vui lòng ngày mai lÕi ðªn lînh.")
		return
	end
	BoxData[nIndex] = 1 --ÕâÀïÊÇ¼ÇÂ¼ÒÑÁìÈ¡µÄÇé¿ö
	ActItem = BoxData[1].."\t"..BoxData[2].."\t"..BoxData[3].."\t"..BoxData[4]
	--
	--¿ªÊ¼¹æ»®¸Ã¸øÊ²Ã´
	local nLevel = GetLevel(sceneId,selfId)
	if nIndex == 1 then
		local nExp = 0
		if nLevel <= 40 then
		    nExp = 1443
		end
		if nLevel>40 and nLevel <= 60 then
		    nExp = 1443 * 2
		end
		if nLevel>60 and nLevel <= 80 then
		    nExp = 1443 * 4
		end
		if nLevel>80 and nLevel <= 100 then
		    nExp = 1443 * 8
		end
		if nLevel>100 and nLevel <= 119 then
		    nExp = 1443 * 12
		end
	    AddExp(sceneId,selfId,nExp)
	end
	if nIndex == 2 then
        local nExp = 0
		if nLevel <= 40 then
		    nExp = 3668
		end
		if nLevel>40 and nLevel <= 60 then
		    nExp = 3668 * 2
		end
		if nLevel>60 and nLevel <= 80 then
		    nExp = 3668 * 4
		end
		if nLevel>80 and nLevel <= 100 then
		    nExp = 3668 * 8
		end
		if nLevel>100 and nLevel <= 119 then
		    nExp = 3668 * 12
		end
	    AddExp(sceneId,selfId,nExp)	
        TryRecieveItem( sceneId, selfId, 30505214,1) --À´¿ÅÌìÁéµ¤	
        x990012_NotifyTip(sceneId,selfId,"ÐÕt ðßþc 1 cái thiên linh ðan")		
	end
	if nIndex == 3 then
	    local nExp = 0
		if nLevel <= 40 then
		    nExp = 5228
		end
		if nLevel>40 and nLevel <= 60 then
		    nExp = 5228 * 2
		end
		if nLevel>60 and nLevel <= 80 then
		    nExp = 5228 * 4
		end
		if nLevel>80 and nLevel <= 100 then
		    nExp = 5228 * 8
		end
		if nLevel>100 and nLevel <= 119 then
		    nExp = 5228 * 12
		end
	    AddExp(sceneId,selfId,nExp)	
		for i = 1,10 do
		    TryRecieveItem( sceneId, selfId, 20310168,1) --À´µã½ð²ÏË¿	
		end
        x990012_NotifyTip(sceneId,selfId,"ÐÕt ðßþc 10 cái kim tàm ti")
		local num = random(1,100)
		if num > 80 then
			local num2 = random(1,2)
		    local WuHun = {10156100,10156200}
			local WuHunName = {"Ngñ Dao Bàn","Lßu Ly Di­m"}
            TryRecieveItem( sceneId, selfId, WuHun[num2],1)	
			x990012_NotifyTip(sceneId,selfId,"Nh§n ðßþc võ h°n:"..WuHunName[num2])
			local str = format("#PLàm mµt nång ðµng bên trong Hào Hi®p #{_INFOUSR%s} #PD­ dàng tích lûy ðü m· #G"..BoxName[nIndex].." #PC¥n hôm nay nång ðµng giá tr¸, m· bäo rß½ng trong nháy m¡t, mµt ðÕo linh quang hi®n lên "..WuHunName[num2].." #PTi®n xu¤t hi®n · tÕi trß¾c m£t h¡n, xem ra giang h° ð°n ðãi Nång ðµng nhi«u h½n Quä phi hß ngôn.",GetName(sceneId,selfId))
            BroadMsgByChatPipe(sceneId, selfId, str, 4) 
		end
	end
	if nIndex == 4 then
	    local item = {20310168,30503122,20501002,20502002}
		local itemName = {"Kim Tàm Ti","Th¥n di®c thÕch","Väi Bông c¤p 2","Bí Ngân c¤p 2"}
		local num = random(1,4)
		for i = 1,10 do
		    TryRecieveItem( sceneId, selfId, item[num],1)	
		end
		x990012_NotifyTip(sceneId,selfId,"nh§n ðßþc "..itemName[num])
	end
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x990012_SaveActiveData(sceneId,selfId,TimeSign,0,ActItem,ActiveData)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nIndex )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  20110104)
end
--**********************************
--´ò¿ªÁì½±½çÃæ
--**********************************
function x990012_OpenHaoLiLayout(sceneId,selfId,nType)
--	if GetLevel(sceneId,selfId) < 30 then
--	    
--	end
	local ActPoint = GetMissionData(sceneId,selfId,PLAYER_ACTIVE_POINT)
	local _,_,ActItem,ActiveData = x990012_GetActiveData(sceneId,selfId)
    local Data1,Data2,Data3,Data4,Data5,Data6 = "","","","","",""
    for i = 1,100 do --ÕâÀïÏÈ¿ª·Å100¸ö£¬Ê£ÓàµÄ100¸öÔÝ²»¿ª·Å
	    if i <= 15 then
		    Data1 = Data1..tostring(ActiveData[i][1])..","
		end
		if i > 15 and i <= 30 then
		    Data2 = Data2..tostring(ActiveData[i][1])..","
		end
		if i > 30 and i <= 45 then
		    Data3 = Data3..tostring(ActiveData[i][1])..","
		end
		if i > 45 and i <= 60 then
		    Data4 = Data4..tostring(ActiveData[i][1])..","
		end
		if i > 60 and i <= 75 then
		    Data5 = Data5..tostring(ActiveData[i][1])..","
		end
		if i > 75 and i < 90 then
		    Data6 = Data6..tostring(ActiveData[i][1])..","
		end
		if i == 90 then
		    Data6 = Data6..tostring(ActiveData[i][1])
		end
	end
	--
	local pos1,pos2,Box1,Box2,Box3,Box4 = strfind(ActItem,"(.*)\t(.*)\t(.*)\t(.*)")
	if pos1 == nil or pos2 == nil then
	    x990012_NotifyTip(sceneId,selfId,"ERROR:Dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! XYJ-SERVER-ERR-01")
		return
	end 
	local BoxData = Box1..","..Box2..","..Box3..","..Box4
	--Ð¡ºìµãÏµÍ³ 2019-8-21 20:46:41 åÐÒ£×Ó
	local ActPointNeed = {1,50,150,450}
	local nBoxState = {tonumber(Box1),tonumber(Box2),tonumber(Box3),tonumber(Box4)}
	for i = 1,4 do
		if tonumber(ActPoint) >= ActPointNeed[i] and nBoxState[i] == 0 then
--			LuaFnXYZEngineInXYJ(sceneId,selfId,MD_XYJ_SYSTEM_REDPOINT_1,1)
			break;
		end
	end
--	local mWeekActiveNum = GetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_NUM);
--	if mWeekActiveNum >= 1 then
--		LuaFnXYZEngineInXYJ(sceneId,selfId,MD_XYJ_SYSTEM_REDPOINT_2,1)
--	end
    BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, ActPoint )
		UICommand_AddInt( sceneId, nType )
		UICommand_AddString(sceneId,Data1)--1
		UICommand_AddString(sceneId,Data2)--2
		UICommand_AddString(sceneId,Data3)--3
		UICommand_AddString(sceneId,Data4)--4
		UICommand_AddString(sceneId,Data5)--5
		UICommand_AddString(sceneId,Data6)--6
		UICommand_AddString(sceneId,BoxData)--6
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  201812281)
end
--**********************************
--´ò¿ª»î¶¯ÈÕ³Ì
--**********************************
function x990012_OpenCampaginList(sceneId,selfId)
	local ActPoint = GetMissionData(sceneId,selfId,PLAYER_ACTIVE_POINT)
    BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, ActPoint )
		UICommand_AddInt( sceneId, ActPoint )
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,  2015022191)
end
--**********************************
--Ôö¼Ó»îÔ¾Öµ
--**********************************
function x990012_AddActivePoint(sceneId,selfId,actsign,point)
    --»î¶¯¶¨Î»µã »îÔ¾ÖµÊýÁ¿
	local TimeSign,_,ActItem,ActiveData = x990012_GetActiveData(sceneId,selfId)
	if ActiveData[tonumber(actsign)][1] >= x990012_g_ActiveCountLimted[tonumber(actsign)] then
		return
	end
	local ActPoint = GetMissionData(sceneId,selfId,PLAYER_ACTIVE_POINT)
	local nYesActPoint = ActPoint
	ActPoint = ActPoint + tonumber(point)
	SetMissionData(sceneId,selfId,PLAYER_ACTIVE_POINT,ActPoint)
	ActiveData[tonumber(actsign)] = {(tonumber(ActiveData[tonumber(actsign)][1])+1),tonumber(ActiveData[tonumber(actsign)][2])}
    x990012_SaveActiveData(sceneId,selfId,TimeSign,0,ActItem,ActiveData)
	x990012_NotifyTip(sceneId,selfId,"ði¬m nång ðµng cüa ngß½i tång r°i "..point.." Ði¬m")
	--
	--ÖÐÇï»î¶¯µ÷ÓÃ 2019-9-20 12:19:00 åÐÒ£×Ó
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_CARROT,GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_CARROT) + point)
	--
	--ÐÞÎäÖ®Ô¼ 2019-11-14 18:40:08 åÐÒ£×Ó
	local nDayXWpoint = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_DAY)
	if nDayXWpoint >= 200 then
		x990012_NotifyTip(sceneId,selfId,format("BÕn ðã ðÕt ðßþc %s, bÕn hôm nay thu hoÕch lûy ðã ðÕt gi¾i hÕn, không th¬ ðÕt ðßþc tích lûy.",point))
	else
		local nMonthXWpoint = GetMissionDataEx(sceneId,selfId,MD_ZHENLING_MONTH)
		if nMonthXWpoint >= 2000 then
			x990012_NotifyTip(sceneId,selfId,format("BÕn ðã ðÕt ðßþc %s, bÕn ðã ðÕt c¤p cao nh¤t, không th¬ ðÕt ðßþc tích lûy.",point))
		else
			local nMonthAdd = 0
			if nDayXWpoint + point > 200 then
				SetMissionDataEx(sceneId,selfId,MD_ZHENLING_DAY, 200)
				nMonthAdd = nDayXWpoint + point - 200
			else
				SetMissionDataEx(sceneId,selfId,MD_ZHENLING_DAY, nDayXWpoint + point)
				nMonthAdd = point
			end
			SetMissionDataEx(sceneId,selfId,MD_ZHENLING_MONTH, nMonthXWpoint + nMonthAdd)
		end
	end
	

	if actsign == 1 and point == 1 then
		--ÖÜ»îÔ¾ÌØÐ´
--		if nYesActPoint >= 150 then
--			SetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_NUM,GetMissionDataEx(sceneId,selfId,MD_WEEK_ACTIVE_NUM) + 1);
--		end
		CallScriptFunction(900016,"LuaFnNewDay",sceneId, selfId)
	end
end
--**********************************
--Ð´Èë»îÔ¾ÖµÊý¾Ý
--**********************************
function x990012_SaveActiveData(sceneId,selfId,TimeSign,ActPoint,ActItem,ActiveData)
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local FinData = ""
	FinData = tostring(TimeSign).."\n"..tostring(ActPoint).."\n"..tostring(ActItem).."\n"
	for i = 1,200 do
		FinData = FinData..tostring(ActiveData[i][1]).."\t"..tostring(ActiveData[i][2]).."\n"
	end
	local 	Coldfile = openfile("./XYD_DataBase/ActiveSys/ACT"..tostring(Guid)..".txt", "w")
	if Coldfile and nil ~= Coldfile then
		if FinData == nil or FinData == "" then
			return
		end
		write(Coldfile, FinData)
		closefile(Coldfile)
	else
		return
	end
	return
end
--**********************************
--¶ÁÈ¡»îÔ¾ÖµÊý¾Ý
--**********************************
function x990012_GetActiveData(sceneId,selfId)
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local nHandle = openfile("./XYD_DataBase/ActiveSys/ACT"..tostring(nGuid)..".txt", "r")
	local ActiveData = {}
	local TimeSign,ActPoint,ActItem = 0,0,""
	if nHandle and nil ~= nHandle then
		local line1=read(nHandle, "*l")  --R
		if line1==nil then
			return
		end
		TimeSign = tonumber(line1)
		local line2=read(nHandle, "*l")  --R
		if line2==nil then
			return
		end
		ActPoint = tonumber(line2)
		local line3=read(nHandle, "*l")  --R
		if line3==nil then
			return
		end
		ActItem = line3
		local line4 = ""
		for i = 1,200 do
			line4 = read(nHandle, "*l")  --R
			if line4==nil then
				return
			end
			local pos1,pos2,Actsign,ActCount = strfind(line4,"(.*)\t(.*)")
			if pos1~= nil and pos2~=nil then
			    ActiveData[i] = {tonumber(Actsign),tonumber(ActCount)}
			else
				ActiveData[i] = {0,0}
			end
		end
		closefile(nHandle)
	else
		for i = 1,200 do
			ActiveData[i] = {0,0}
		end
	end
	--ÖØÖÃÊý¾Ý
	--local TimeSign,ActPoint,ActItem,ActiveData = x990012_GetActiveData(sceneId,selfId)
	if GetDayTime(sceneId,selfId) ~= TimeSign then
	    TimeSign = GetDayTime(sceneId,selfId)
		ActPoint = 0
		ActItem = "0\t0\t0\t0"
		for i = 1,200 do
		    ActiveData[i] = {0,0}
		end
		SetMissionData(sceneId,selfId,PLAYER_ACTIVE_POINT,0)
	end
    x990012_SaveActiveData(sceneId,selfId,TimeSign,ActPoint,ActItem,ActiveData)
	--ÖØÖÃÊý¾Ý
	return TimeSign,ActPoint,ActItem,ActiveData
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x990012_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end