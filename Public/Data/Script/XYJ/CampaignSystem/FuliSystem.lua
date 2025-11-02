--**********************************
--¸£ÀûÏµÍ³
--åÐÒ£×Ó
--20181125
--¼«ÖÂÐÞ¸Ä
--ºÃ
--**********************************
x990006_g_ScriptId = 990006

--Ã¿ÖÜÌØ»Ý
x990006_g_WeekGift = {}
x990006_g_WeekGiftPrize={}
x990006_g_WeekGift[0] = {{30700242,10},{38002016,1},{38001595,10},{38002047,20}} 
x990006_g_WeekGift[1] = {{30700242,10},{38002016,1},{38001595,10},{38002047,20}} 
x990006_g_WeekGift[2] = {{30700242,10},{38002016,1},{38001595,10},{38002047,20}} 
x990006_g_WeekGift[3] = {{30700242,10},{38002016,1},{38001595,10},{38002047,20}} 
x990006_g_WeekGiftPrize[0] = {999,4999,500}
x990006_g_WeekGiftPrize[1] = {999,4999,500}
x990006_g_WeekGiftPrize[2] = {999,4999,500}
x990006_g_WeekGiftPrize[3] = {999,4999,500}

--Ç©µ½½±Àø
x990006_g_QianDaoGift = {}
x990006_g_QianDaoGift[1] = 	{{30008117,1},{30503118,10},{38000655,10}}
x990006_g_QianDaoGift[2] = 	{{30008117,1},{30503140,10},{38001197,5},{30505706,1}}
x990006_g_QianDaoGift[3] = 	{{30008117,1},{20502008,20},{20501008,20},{20700054,100}}
x990006_g_QianDaoGift[4] = 	{{30008117,1},{20310181,10},{20310182,10},{20310183,10}}
x990006_g_QianDaoGift[5] = 	{{30008117,1},{20800033,50},{20310176,50},{38002553,1}}


x990006_g_Holiday={}
x990006_g_Holiday[0405]={1,38002017} --ÇåÃ÷
x990006_g_Holiday[0501]={2,38002001} --ÀÍ¶¯½Ú
x990006_g_Holiday[0525]={3,38002002} --¶ËÎç
x990006_g_Holiday[0601]={4,38002003} --¶ùÍ¯½Ú
x990006_g_Holiday[0211]={5,38002014} --´º½Ú
x990006_g_Holiday[1001]={6,38002005} --¹úÇì
x990006_g_Holiday[0807]={7,38002004} --ÆßÏ¦
x990006_g_Holiday[0214]={8,38002013} --ÇéÈË½Ú
x990006_g_Holiday[1225]={9,38002009} --Ê¥µ®½Ú
x990006_g_Holiday[0101]={10,38002010} --Ôªµ©
x990006_g_Holiday[0219]={11,38002015} --ÔªÏü½Ú
x990006_g_Holiday[0913]={12,38002006} --ÖÐÇï½Ú
x990006_g_Holiday[1007]={13,38002007} --ÖØÑô½Ú
x990006_g_Holiday[0113]={14,38002011} --À°°Ë½Ú
x990006_g_Holiday[1222]={15,38002008} --¶¬ÖÁ
x990006_g_Holiday[0128]={16,38002012} --ÔîÍõ½Ú
--x990006_g_Holiday[0308]={17,10302458} --¶þÔÂ¶þ

x990006_g_ReQianDao = 20000 --²¹Ç©Ôª±¦ÏûºÄÊýÁ¿
--**********************************
--½ÚÈÕ½±ÀøÏµÍ³
--**********************************
function x990006_GetHolidayGift(sceneId, selfId)
    local Data = GetMissionData(sceneId,selfId,MD_HOLIDAY_PRIZE)
    local holTaday = mod(GetTime2Day(),10000)
    if x990006_g_Holiday[holTaday] ~= nil then
        if Data == 0 then
            if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 2 then
                x990006_NotifyTips( sceneId, selfId, "Vui lòng ðem cµt ðÕo cø tr¯ng xu¤t ít nh¤t hai cái v¸ trí" )
                return
            end
            TryRecieveItem( sceneId,selfId,x990006_g_Holiday[holTaday][2], 1)--·¢½±ÀøÎïÆ· 
			GetMissionData(sceneId,selfId,MD_HOLIDAY_PRIZE,GetDayTime())
            x990006_NotifyTips( sceneId, selfId, "Chúc m×ng bÕn, lînh thành công!" )
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
        else
            x990006_NotifyTips( sceneId, selfId, "Các hÕ ðã lînh quá l­ bao này" )
            return
        end
    else
        x990006_NotifyTips( sceneId, selfId, "Hôm nay không phäi ngày hµi, ko có l­ bao cho ngß½i!" )
        return
    end
end
function x990006_OpenHolidayGift(sceneId,selfId)
	local happyday = 0
    local TimeData = GetMissionData(sceneId,selfId,MD_HOLIDAY_PRIZE)
    local holTaday = mod(GetTime2Day(),10000)
    if TimeData ~= 0 and TimeData ~= GetDayTime() then
        GetMissionData(sceneId,selfId,MD_HOLIDAY_PRIZE,0)
        TimeData = 0
    end
    if x990006_g_Holiday[holTaday] ~= nil then
        happyday = x990006_g_Holiday[holTaday][1]
    end
	--x990006_NotifyTips( sceneId, selfId, happyday )
    if happyday > 0 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, happyday )
			UICommand_AddInt( sceneId, x990006_g_Holiday[holTaday][2] )
			UICommand_AddInt( sceneId, TimeData ) --ÁìÈ¡¿ª¹Ø
			EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 2017012401 ) 
    else
        x990006_NotifyTips( sceneId, selfId, "#{JRJL_170207_11}" )
    end
end
--**********************************
--Ã¿ÖÜÌØ»ÝÏµÍ³
--**********************************
function x990006_WeekTeHuiBuy(sceneId,selfId,nIndex)
	if nIndex < 1 or nIndex > 3 then
		return
	end
	if GetLevel(sceneId,selfId) < 15 then
		x990006_NotifyTips(sceneId,selfId,"#{MRLB_170623_03}")
		return
	end
	local status1,status2,status3,num,time = x990006_GetGETWeekTeHuiData(sceneId,selfId)
	if num >= 3 then
		x990006_NotifyTips(sceneId,selfId,"#{MRLB_170623_15}")
		return
	end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	local needYuanBao = x990006_g_WeekGiftPrize[tonumber(time)][nIndex]
	if nYuanBao < needYuanBao then
		x990006_NotifyTips( sceneId, selfId, "Kim nguyên bäo cüa ngß½i thiªu"..needYuanBao..",Vui lòng có ðßþc ðü kim nguyên bäo sau ðó lÕi ðªn mua!" )	
		return
	end
	if nIndex == 1 then
		local ItemID = x990006_g_WeekGift[tonumber(time)][1][1]
		if ItemID == nil or ItemID < 10000000 or ItemID > 99999999 then --Òì³£ÎïÆ·
			x990006_NotifyTips(sceneId,selfId,"Ngß¶i sØ døng dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERROR:JYMB-00215")
			return
		end
		BeginAddItem(sceneId)
		AddItem( sceneId,ItemID,x990006_g_WeekGift[tonumber(time)][1][2])
		if EndAddItem(sceneId,selfId) <= 0 then
			x990006_NotifyTips( sceneId, selfId, "#{MRLB_170623_11}" )
			return
		end
	
		LuaFnCostYuanBao(sceneId,selfId,needYuanBao)--¿Û³ýÔª±¦
		for i = 1,x990006_g_WeekGift[tonumber(time)][1][2] do
			local pos = TryRecieveItem(sceneId,selfId,ItemID,1)
			if pos >= 0 and pos <= 99 then
				if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
				   LuaFnItemBind(sceneId,selfId,pos)
				end
			end
		end
		num = num + 1
		x990006_SaveWeekTeHuiData(sceneId,selfId,"1",status2,status3,num,time)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	    x990006_NotifyTips(sceneId,selfId,"Chúc m×ng các hÕ l¤y"..needYuanBao.."kim nguyên bäo giá th¤p cú ð¡c tâm nghi thß½ng ph¦m!")
		x990006_WeekTeHui(sceneId,selfId)
	end
	if nIndex == 2 then
		local ItemID = x990006_g_WeekGift[tonumber(time)][2][1]
		local ItemID2 = x990006_g_WeekGift[tonumber(time)][3][1]
		if ItemID < 10000000 or ItemID > 99999999 then --Òì³£ÎïÆ·
			x990006_NotifyTips(sceneId,selfId,"Ngß¶i sØ døng dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERROR:JYMB-00215")
			return
		end
		if ItemID2 < 10000000 or ItemID2 > 99999999 then --Òì³£ÎïÆ·
			x990006_NotifyTips(sceneId,selfId,"Ngß¶i sØ døng dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERROR:JYMB-00215")
			return
		end
		BeginAddItem(sceneId)
		AddItem( sceneId,ItemID,x990006_g_WeekGift[tonumber(time)][2][2])
		AddItem( sceneId,ItemID2,x990006_g_WeekGift[tonumber(time)][3][2])
		if EndAddItem(sceneId,selfId) <= 0 then
			x990006_NotifyTips( sceneId, selfId, "#{MRLB_170623_11}" )
			return
		end
		
		LuaFnCostYuanBao(sceneId,selfId,needYuanBao)--¿Û³ýÔª±¦
		for i = 1,x990006_g_WeekGift[tonumber(time)][2][2] do
			local pos = TryRecieveItem(sceneId,selfId,ItemID,1)
			if pos >= 0 and pos <= 99 then
				if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
				   LuaFnItemBind(sceneId,selfId,pos)
				end
			end
		end
		for i = 1,x990006_g_WeekGift[tonumber(time)][3][2] do
			local pos2 = TryRecieveItem(sceneId,selfId,ItemID2,1)
			if pos2 >= 0 and pos2 <= 99 then
				if LuaFnGetItemBindStatus(sceneId,selfId,pos2) ~= 1 then
				   LuaFnItemBind(sceneId,selfId,pos2)
				end
			end
		end
		num = num + 1
		x990006_SaveWeekTeHuiData(sceneId,selfId,status1,"1",status3,num,time)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	    x990006_NotifyTips(sceneId,selfId,"Chúc m×ng các hÕ l¤y"..needYuanBao.."kim nguyên bäo giá th¤p cú ð¡c tâm nghi thß½ng ph¦m!")
		x990006_WeekTeHui(sceneId,selfId)
	end
	if nIndex == 3 then
		local ItemID = x990006_g_WeekGift[tonumber(time)][4][1]
		if ItemID < 10000000 or ItemID > 99999999 then --Òì³£ÎïÆ·
			x990006_NotifyTips(sceneId,selfId,"Ngß¶i sØ døng dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi! ERROR:JYMB-00215")
			return
		end
		BeginAddItem(sceneId)
		AddItem( sceneId,ItemID,x990006_g_WeekGift[tonumber(time)][4][2])
		if EndAddItem(sceneId,selfId) <= 0 then
			x990006_NotifyTips( sceneId, selfId, "#{MRLB_170623_11}" )
			return
		end
		LuaFnCostYuanBao(sceneId,selfId,needYuanBao)--¿Û³ýÔª±¦
		for i = 1,x990006_g_WeekGift[tonumber(time)][4][2] do
			local pos = TryRecieveItem(sceneId,selfId,ItemID,1)
			if pos >= 0 and pos <= 99 then
				if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
				   LuaFnItemBind(sceneId,selfId,pos)
				end
			end
		end
		num = num + 1
		x990006_SaveWeekTeHuiData(sceneId,selfId,status1,status2,"1",num,time)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	    x990006_NotifyTips(sceneId,selfId,"Chúc m×ng các hÕ l¤y"..needYuanBao.."kim nguyên bäo giá th¤p cú ð¡c tâm nghi thß½ng ph¦m!")
		x990006_WeekTeHui(sceneId,selfId)
	end
	
end
function x990006_WeekTeHui(sceneId,selfId)
    --x990006_NotifyTips(sceneId,selfId,"WeekTeHui")
	local nWeek = mod(GetWeekTime(),4)
	local status1,status2,status3,num,time = x990006_GetGETWeekTeHuiData(sceneId,selfId)
	if tonumber(time) ~= nWeek then --Êý¾Ý²»Ò»ÖÂ
		x990006_SaveWeekTeHuiData(sceneId,selfId,tostring(0),tostring(0),tostring(0),tostring(0),nWeek)
	end
	--x990006_NotifyTips(sceneId,selfId,"AA"..time)
	BeginUICommand(sceneId)
	    UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][1][1]);--ÎïÆ·1
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][2][1]);--ÎïÆ·2
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][3][1]);--ÎïÆ·3
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][4][1]);--ÎïÆ·4
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][1][2]);--ÊýÁ¿1
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][2][2]);--ÊýÁ¿2
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][3][2]);--ÊýÁ¿3
		UICommand_AddInt(sceneId,x990006_g_WeekGift[tonumber(nWeek)][4][2]);--ÊýÁ¿4
		UICommand_AddInt(sceneId,tonumber(num));--¹ºÂò´ÎÊý
		local StrData = tostring(x990006_g_WeekGiftPrize[tonumber(nWeek)][1])..","..tostring(x990006_g_WeekGiftPrize[tonumber(nWeek)][2])..","..tostring(x990006_g_WeekGiftPrize[tonumber(nWeek)][2])
		UICommand_AddString(sceneId,StrData)
	EndUICommand(sceneId)
    DispatchUICommand(sceneId,selfId, 201811252)
end
function x990006_SaveWeekTeHuiData(sceneId,selfId,status1,status2,status3,num,time)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local FinData = ""
	FinData = status1.."\n"..status2.."\n"..status3.."\n"..num.."\n"..time.."\n"
	local nHandle = openfile("./XYD_DataBase/DataCenter/MZTH"..tostring(Guid)..".txt", "w")
	if nHandle and nil ~= nHandle then
		if FinData ~= nil and FinData ~= "" then
			write(nHandle, FinData);
		end
		closefile(nHandle);
	end
end
function x990006_GetGETWeekTeHuiData(sceneId,selfId)
	--daytime 
	x990006_CreateDataBase(sceneId,selfId)
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local nHandle = openfile("./XYD_DataBase/DataCenter/MZTH"..tostring(myGuid)..".txt", "r")
	local Data = {0,0,0,0,0}
	if nHandle and nil ~= nHandle then
		for i = 1,5 do
			local nLineData = read(nHandle, "*l");
			if nLineData ~= nil then
				Data[i] = tonumber(nLineData);
			end
		end
		closefile(nHandle)
	end
	return Data[1],Data[2],Data[3],Data[4],Data[5]
end
function x990006_CreateDataBase(sceneId,selfId)
	--±êÇ©1
	--±êÇ©2
	--±êÇ©3
	--¹ºÂò´ÎÊý
	--¼ÇÂ¼Ê±¼ä
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local nWeek = mod(GetWeekTime(),4)
	local DataStr =""
    for i =1,4 do 
        DataStr = DataStr.."0".."\n"
    end
	DataStr = DataStr..tostring(nWeek).."\n"
	local handle = openfile("./XYD_DataBase/DataCenter/MZTH"..tostring(Guid)..".txt", "r")
	if handle == nil then
		local handle = openfile("./XYD_DataBase/DataCenter/MZTH"..tostring(Guid)..".txt", "wb")
		if nil ~= handle  then
			write(handle,tostring(DataStr))
			closefile(handle)
		end
    end
end
--**********************************
--³¬Öµ»ØÀ¡ÏµÍ³
--**********************************
function x990006_GetHuiKuiGift(sceneId,selfId,type,nIndex)
	if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 2 then
		x900011_NotifyTips( sceneId, selfId,"#HTúi ð° cµt ðÕo cø còn lÕi thiªu ch² tr¯ng, vui lòng ít nh¤t giæ lÕi 1 ch² tr¯ng." )
		return	
    end
	local QianYuanNum = GetMissionData(sceneId,selfId,MWSD_QY_DYNUM) 
	local KWJDYuanNum = GetMissionData(sceneId,selfId,MD_KWJD_NUM) 
	local ncurLevel, ncurPos = GetShenDingLevelAndPos( QianYuanNum )
	local ncurLevel1, ncurPos1 = GetShenDingLevelAndPos( KWJDYuanNum )
	
	--///////////////////////////////////////////////////
	if type == 3 then --ÌØÐ´
	    if nIndex < 4 or nIndex > 7 then
			return
		end
		nIndex = nIndex - 3
		local DWGroup4,DWGroup5,DWGroup6,DWGroup7 = x990006_GetDW_Select(sceneId,selfId) --È¡µÃÌõ¼þ
		local ButtonState = {1,1,1,1}
		local Data = GetMissionData(sceneId,selfId,MD_SJDW_NUM)
		ButtonState[1] = mod(floor(Data/1000),10)
		ButtonState[2] = mod(floor(Data/100),10)
		ButtonState[3] = mod(floor(Data/10),10)
		ButtonState[4] = mod(floor(Data/1),10)
		if ButtonState[nIndex] == 2 then --ÁìÈ¡¹ýÁË
		    x990006_NotifyTips( sceneId, selfId,"#YBÕn ðã lînh quá"..nIndex.."tái tri ân!" )
			return
		end
		if DWGroup4 < 8 and nIndex == 1 then
			x990006_NotifyTips( sceneId, selfId,format("#HÐiêu vån c¤p ðÕt t¾i c¤p %s trang b¸ thiªu 8 ki®n, không th¬ lînh ph¥n thß·ng!",4) )
			return
		end
		if DWGroup5 < 8 and nIndex == 2 then
			x990006_NotifyTips( sceneId, selfId,format("#HÐiêu vån c¤p ðÕt t¾i c¤p %s trang b¸ thiªu 8 ki®n, không th¬ lînh ph¥n thß·ng!",5) )
			return
		end
		if DWGroup6 < 8 and nIndex == 3 then
			x990006_NotifyTips( sceneId, selfId,format("#HÐiêu vån c¤p ðÕt t¾i c¤p %s trang b¸ thiªu 8 ki®n, không th¬ lînh ph¥n thß·ng!",6) )
			return
		end
		if DWGroup7 < 8 and nIndex == 4 then
			x990006_NotifyTips( sceneId, selfId,format("#HÐiêu vån c¤p ðÕt t¾i c¤p %s trang b¸ thiªu 8 ki®n, không th¬ lînh ph¥n thß·ng!",7) )
			return
		end
		--//////////////////////////////////////////////
		ButtonState[nIndex] = 2
		Data = ButtonState[1] * 1000 + ButtonState[2] * 100 + ButtonState[3] * 10 + ButtonState[4]
		SetMissionData(sceneId,selfId,MD_SJDW_NUM,Data) --´æ´¢Êý¾Ý
		--//////////////////////////////////////////////
		local Pos
		for i = 1,2 do
		    Pos = TryRecieveItem( sceneId, selfId,38001003,1)
		end
		LuaFnItemBind( sceneId, selfId, Pos )
		local bagintem = GetBagItemTransfer( sceneId, selfId, Pos )
		local Msg = format("#HTÕi m÷i ngß¶i hâm mµ nhìn chåm chú #G#{_INFOUSR%s}#H lßþng ra trên ngß¶i #G8#Hki®n ðiêu vån ðÕt t¾i #G c¤p %s #Htrang b¸, chï th¤y mµt mänh kim quang lóng lánh #G2 cái #{_INFOMSG%s}#Hthª nhßng tñ ðµng bay vào trong lòng, th§t sñ là ghen t¸ ngß¶i bên ngoài!",GetName( sceneId, selfId),tostring(nIndex + 3),bagintem)
		BroadMsgByChatPipe( sceneId, selfId,Msg, 4 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x990006_NotifyTips( sceneId, selfId,"#{JZJL_140816_43}")
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,ButtonState[1] - 1);
			UICommand_AddInt(sceneId,ButtonState[2] - 1);
			UICommand_AddInt(sceneId,ButtonState[3] - 1);
			UICommand_AddInt(sceneId,ButtonState[4] - 1);
			--×°±¸ÊýÁ¿
			UICommand_AddInt(sceneId,DWGroup4);
			UICommand_AddInt(sceneId,DWGroup5);
			UICommand_AddInt(sceneId,DWGroup6);
			UICommand_AddInt(sceneId,DWGroup7);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 8909291)
		return
	end
	--///////////////////////////////////////////////////
    if nIndex < 4 or nIndex > 9 then
        return
    end
	nIndex = nIndex - 3
	local GiftNum = {1,1,2,2,2,2}
	if type == 1 then --Ç¬Ôª½ðµ¤
	    -- 1 1 1 1 1 1 
		-- 1 1 2 2 2 2 ÁìÈ¡ÊýÁ¿
	local QianYuanNum = GetMissionData(sceneId,selfId,MWSD_QY_DYNUM) 
	local ncurLevel, ncurPos = GetShenDingLevelAndPos( QianYuanNum )		
		local ButtonState = {1,1,1,1,1,1}
		local Data = GetMissionData(sceneId,selfId,MD_QYJD_NUM)
		ButtonState[1] = mod(floor(Data/100000),10)
		ButtonState[2] = mod(floor(Data/10000),10)
		ButtonState[3] = mod(floor(Data/1000),10)
		ButtonState[4] = mod(floor(Data/100),10)
		ButtonState[5] = mod(floor(Data/10),10)
		ButtonState[6] = mod(floor(Data/1),10)
		if ButtonState[nIndex] == 2 then --ÁìÈ¡¹ýÁË
		    x990006_NotifyTips( sceneId, selfId,"#{YMQK_140612_42}" )
			return
		end
		if x990006_GetShenDingGiftState(ncurLevel,ncurPos) ~= 1 then
		    x990006_NotifyTips( sceneId, selfId,"#HCàn nguyên Ðan Nhãn bên trong"..nIndex.."ph¦m thành ðan toàn bµ ngßng ðan hoàn thành, m¾i có th¬ lînh tr÷ng hào l­." )
			return
		end
		--//////////////////////////////////////////////
		ButtonState[nIndex] = 2
		Data = ButtonState[1] * 100000 + ButtonState[2] * 10000 + ButtonState[3] * 1000 + ButtonState[4] * 100 + ButtonState[5] * 10 + ButtonState[6]
		SetMissionData(sceneId,selfId,MD_QYJD_NUM,Data) --´æ´¢Êý¾Ý
		--//////////////////////////////////////////////
		local Pos
		for i = 1,GiftNum[nIndex] do
		    Pos = TryRecieveItem( sceneId, selfId,38000943,1)
		end
		LuaFnItemBind( sceneId, selfId, Pos )
		local bagintem = GetBagItemTransfer( sceneId, selfId, Pos )
		local Msg = format("#{_INFOUSR%s}#PKhông ngÕi cñc kh± toàn bµ tinh th¥n ngßng ðan, chung làm #G th¥n mµc vß½ng ðïnh #P bên trong #G%s ph¦m thành ðan #P toàn bµ ngßng luy®n hoàn thành, thêm ðã ðÕt ðßþc#G%s#Pviên#{_INFOMSG%s}#P.",GetName( sceneId, selfId),nIndex,GiftNum[nIndex],bagintem)
		BroadMsgByChatPipe( sceneId, selfId,Msg, 4 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x990006_NotifyTips( sceneId, selfId,format("#HDñ mãn Càn Khôn %s tr÷ng hào l­ lînh thành công, ðÕt ðßþc %s viên Càn Nguyên Kim Ðan!",nIndex,GiftNum[nIndex]) )
		BeginUICommand(sceneId) --Ö±½ÓË¢ÐÂ£¬±ÜÃâ¶à´Î¶ÁÈ¡Êý¾Ý¿â
			UICommand_AddInt(sceneId,QianYuanNum); --ncurChengDan
			UICommand_AddInt(sceneId,ncurLevel); --ncurLevel
			UICommand_AddInt(sceneId,ncurPos); --ncurPos
			--ÁìÈ¡×´Ì¬
			UICommand_AddInt(sceneId,ButtonState[1] - 1);
			UICommand_AddInt(sceneId,ButtonState[2] - 1);
			UICommand_AddInt(sceneId,ButtonState[3] - 1);
			UICommand_AddInt(sceneId,ButtonState[4] - 1);
			UICommand_AddInt(sceneId,ButtonState[5] - 1);
			UICommand_AddInt(sceneId,ButtonState[6] - 1);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 8908922)
	end
	if type == 2 then --À¥Îá½ðµ¤
	local KunWuNum = GetMissionData(sceneId,selfId,MWSD_KW_DYNUM) 
	local ncurLevel, ncurPos = GetShenDingLevelAndPos( KunWuNum )			
	    local ButtonState = {1,1,1,1,1,1}
		local Data = GetMissionData(sceneId,selfId,MD_KWJD_NUM)
		ButtonState[1] = mod(floor(Data/100000),10)
		ButtonState[2] = mod(floor(Data/10000),10)
		ButtonState[3] = mod(floor(Data/1000),10)
		ButtonState[4] = mod(floor(Data/100),10)
		ButtonState[5] = mod(floor(Data/10),10)
		ButtonState[6] = mod(floor(Data/1),10)
		if ButtonState[nIndex] == 2 then --ÁìÈ¡¹ýÁË
		    x990006_NotifyTips( sceneId, selfId,"#{YMQK_140612_42}" )
			return
		end
		if x990006_GetShenDingGiftState(ncurLevel,ncurPos) ~= 1 then
		    x990006_NotifyTips( sceneId, selfId,"#HCôn Ngô Ðan Nhãn bên trong"..nIndex.."ph¦m thành ðan toàn bµ ngßng ðan hoàn thành, m¾i có th¬ lînh tr÷ng hào l­." )
			return
		end
		--//////////////////////////////////////////////
		ButtonState[nIndex] = 2
		Data = ButtonState[1] * 100000 + ButtonState[2] * 10000 + ButtonState[3] * 1000 + ButtonState[4] * 100 + ButtonState[5] * 10 + ButtonState[6]
		SetMissionData(sceneId,selfId,MD_KWJD_NUM,Data) --´æ´¢Êý¾Ý
		--//////////////////////////////////////////////
		local Pos
		for i = 1,GiftNum[nIndex] do
		    Pos = TryRecieveItem( sceneId, selfId,38000944,1)
		end
		LuaFnItemBind( sceneId, selfId, Pos )
		local bagintem = GetBagItemTransfer( sceneId, selfId, Pos )
		local Msg = format("#{_INFOUSR%s}#PKhông ngÕi cñc kh± toàn bµ tinh th¥n ngßng ðan, chung làm #G th¥n mµc vß½ng ðïnh #P bên trong #G%s ph¦m thành ðan #Ptoàn bµ ngßng luy®n hoàn thành, thêm ðã ðÕt ðßþc#G%s#Pviên#{_INFOMSG%s}#P.",GetName( sceneId, selfId),nIndex,GiftNum[nIndex],bagintem)
		BroadMsgByChatPipe( sceneId, selfId,Msg, 4 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
		x990006_NotifyTips( sceneId, selfId,format("#HDñ mãn Càn Khôn %s tr÷ng hào l­ lînh thành công, ðÕt ðßþc %s viên Côn Ngô kim ðan!",nIndex,GiftNum[nIndex]) )
		BeginUICommand(sceneId) --Ö±½ÓË¢ÐÂ£¬±ÜÃâ¶à´Î¶ÁÈ¡Êý¾Ý¿â
			UICommand_AddInt(sceneId,KunWuNum); --ncurChengDan
			UICommand_AddInt(sceneId,ncurLevel); --ncurLevel
			UICommand_AddInt(sceneId,ncurPos); --ncurPos
			--ÁìÈ¡×´Ì¬
			UICommand_AddInt(sceneId,ButtonState[1] - 1);
			UICommand_AddInt(sceneId,ButtonState[2] - 1);
			UICommand_AddInt(sceneId,ButtonState[3] - 1);
			UICommand_AddInt(sceneId,ButtonState[4] - 1);
			UICommand_AddInt(sceneId,ButtonState[5] - 1);
			UICommand_AddInt(sceneId,ButtonState[6] - 1);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20151204)
	end
end
function x990006_GetDW_Select(sceneId,selfId)
    local DWGroup4,DWGroup5,DWGroup6,DWGroup7 = 0,0,0,0
	local level1,level2 = 0,0
	for i = 100,118 do
		if i ~= 102 and i ~= 108 then --¹ýÂËÊ±×°ºÍ×øÆï£¬×¢ÒâÊ±×°Îª2
			level1,level2 = CallScriptFunction(900014,"DWShikeJC",sceneId,selfId,i)
			if level1 > 0 then --µ¥Ò»µñÎÄ
				if level1 >= 4 then
					DWGroup4 = DWGroup4 + 1
				end
				if level1 >= 5 then
					DWGroup5 = DWGroup5 + 1
				end
				if level1 >= 6 then
					DWGroup6 = DWGroup6 + 1
				end
				if level1 >= 7 then
					DWGroup7 = DWGroup7 + 1
				end
			end
			if level1 > 0 and level2 > 0 then --Ë«¼«µñÎÄ£¬´Ë´¦µ¥¶ÀÌáÈ¡
				if level1 >= 4 or level2 >= 4 then
					DWGroup4 = DWGroup4 + 1
				end
				if level1 >= 5 or level2 >= 5 then
					DWGroup5 = DWGroup5 + 1
				end
				if level1 >= 6 or level2 >= 6 then
					DWGroup6 = DWGroup6 + 1
				end
				if level1 >= 7 or level2 >= 7 then
					DWGroup7 = DWGroup7 + 1
				end
			end
--		else
--			local itemId=LuaFnGetItemTableIndexByIndex( sceneId, selfId, 117 )
--			local LevelDW_117 = 0
--			if (itemId >=10155011 and itemId <= 10155020)  then  --±ùÆÇÉñÕëÌØÐ´
--				LevelDW_117 = itemId - 10155010
--			end	
--			if itemId >10155020 then 
--				LevelDW_117 = 10	
--			end
--			if LevelDW_117 >= 4 then
--				DWGroup4 = DWGroup4 + 1
--			end
--			if LevelDW_117 >= 5 then
--				DWGroup5 = DWGroup5 + 1
--			end
--			if LevelDW_117 >= 6 then
--				DWGroup6 = DWGroup6 + 1
--			end
--			if LevelDW_117 >= 7 then
--				DWGroup7 = DWGroup7 + 1
--			end
		end
	end
	return DWGroup4,DWGroup5,DWGroup6,DWGroup7
end
function x990006_OpenHuiKui(sceneId,selfId,nIndex)
	if nIndex == 1 then --Ë«¼«µñÎÄ½çÃæ
	    local DWGroup4,DWGroup5,DWGroup6,DWGroup7 = x990006_GetDW_Select(sceneId,selfId)
		local ButtonState = {1,1,1,1}
		local Data = GetMissionData(sceneId,selfId,MD_SJDW_NUM)
		ButtonState[1] = mod(floor(Data/1000),10)
		ButtonState[2] = mod(floor(Data/100),10)
		ButtonState[3] = mod(floor(Data/10),10)
		ButtonState[4] = mod(floor(Data/1),10)
	    BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,ButtonState[1] - 1);
			UICommand_AddInt(sceneId,ButtonState[2] - 1);
			UICommand_AddInt(sceneId,ButtonState[3] - 1);
			UICommand_AddInt(sceneId,ButtonState[4] - 1);
			--×°±¸ÊýÁ¿
			UICommand_AddInt(sceneId,DWGroup4);
			UICommand_AddInt(sceneId,DWGroup5);
			UICommand_AddInt(sceneId,DWGroup6);
			UICommand_AddInt(sceneId,DWGroup7);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 8909291)
--		x990006_NotifyTips( sceneId, selfId,"DWGroup4 "..DWGroup4..DWGroup5..DWGroup6..DWGroup7)
	end
	if nIndex == 2 then --ÓþÂúÇ¬À¤1 
        local QianYuanNum = GetMissionData(sceneId,selfId,MWSD_QY_DYNUM) 
		local level, pos = GetShenDingLevelAndPos( QianYuanNum )
		--/////////////////////
        local ButtonState = {1,1,1,1,1,1}
		local Data = GetMissionData(sceneId,selfId,MD_QYJD_NUM)
		if Data == 0 or Data < 111111 then
		    SetMissionData(sceneId,selfId,MD_QYJD_NUM,111111)
			Data = GetMissionData(sceneId,selfId,MD_QYJD_NUM)
		end
		ButtonState[1] = mod(floor(Data/100000),10)
		ButtonState[2] = mod(floor(Data/10000),10)
		ButtonState[3] = mod(floor(Data/1000),10)
		ButtonState[4] = mod(floor(Data/100),10)
		ButtonState[5] = mod(floor(Data/10),10)
		ButtonState[6] = mod(floor(Data/1),10)
		--/////////////////////
	    BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,QianYuanNum); --ncurChengDan
			UICommand_AddInt(sceneId,level); --ncurLevel
			UICommand_AddInt(sceneId,pos); --ncurPos
			--ÁìÈ¡×´Ì¬
			UICommand_AddInt(sceneId,ButtonState[1] - 1);
			UICommand_AddInt(sceneId,ButtonState[2] - 1);
			UICommand_AddInt(sceneId,ButtonState[3] - 1);
			UICommand_AddInt(sceneId,ButtonState[4] - 1);
			UICommand_AddInt(sceneId,ButtonState[5] - 1);
			UICommand_AddInt(sceneId,ButtonState[6] - 1);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 8908922)
	end
	if nIndex == 3 then --ÓþÂúÇ¬À¤2
	    local KunWuNum = GetMissionData(sceneId,selfId,MWSD_KW_DYNUM)
		local level, pos = GetShenDingLevelAndPos( KunWuNum )
		--/////////////////////
        local ButtonState = {1,1,1,1,1,1}
		local Data = GetMissionData(sceneId,selfId,MD_KWJD_NUM)
		if Data == 0 or Data < 111111 then
		    SetMissionData(sceneId,selfId,MD_KWJD_NUM,111111)
			Data = GetMissionData(sceneId,selfId,MD_KWJD_NUM)
		end
		ButtonState[1] = mod(floor(Data/100000),10)
		ButtonState[2] = mod(floor(Data/10000),10)
		ButtonState[3] = mod(floor(Data/1000),10)
		ButtonState[4] = mod(floor(Data/100),10)
		ButtonState[5] = mod(floor(Data/10),10)
		ButtonState[6] = mod(floor(Data/1),10)
		--/////////////////////
	    BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,KunWuNum); --ncurChengDan
			UICommand_AddInt(sceneId,level); --ncurLevel
			UICommand_AddInt(sceneId,pos); --ncurPos
			--ÁìÈ¡×´Ì¬
			UICommand_AddInt(sceneId,ButtonState[1] - 1);
			UICommand_AddInt(sceneId,ButtonState[2] - 1);
			UICommand_AddInt(sceneId,ButtonState[3] - 1);
			UICommand_AddInt(sceneId,ButtonState[4] - 1);
			UICommand_AddInt(sceneId,ButtonState[5] - 1);
			UICommand_AddInt(sceneId,ButtonState[6] - 1);
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20151204)
	end
end
function GetShenDingLevelAndPos( nDanYaoCount )
	local g_ChengDanParam={
		[1] = { MaxCount=1},
		[2] = { MaxCount=2},
		[3] = { MaxCount=3},
		[4] = { MaxCount=4},
		[5] = { MaxCount=5},
		[6] = { MaxCount=6},
		[7] = { MaxCount=7},
		[8] = { MaxCount=8},
		[9] = { MaxCount=9},
		}
	local level = 0;
	local pos = 0;    
	if nDanYaoCount ~= 0 then
       for i = 1,9 do
	      if nDanYaoCount <= g_ChengDanParam[i].MaxCount then
		     pos = i
			 level = nDanYaoCount
			 break
		  end
		  nDanYaoCount = nDanYaoCount - g_ChengDanParam[i].MaxCount
	   end
	end
    if pos < 4 then
	level, pos = 0,0
	end
	return level, pos;
end
function x990006_GetShenDingGiftState(ncurLevel,ncurPos)
	if ncurLevel > 4 then
		--µÚ4²ãÒÑµãÈ«
		return 1
	elseif ncurLevel < 4 then
		--µÚ4²ãÎ´¿ªÆô
		return 0
	else
		--µÚ4²ãÎªµ±Ç°²ã
		if ncurPos == ncurLevel then
			--ÒÑÍê³É
			return 1
		else
			--Î´Íê³É
			return 0
		end
	end

	if ncurLevel > 5 then
		--µÚ5²ãÒÑµãÈ«
		return 1
	elseif ncurLevel < 5 then
		--µÚ5²ãÎ´¿ªÆô
		return 0
	else
		--µÚ5²ãÎªµ±Ç°²ã
		if ncurPos == ncurLevel then
			--ÒÑÍê³É
			return 1
		else
			--Î´Íê³É
			return 0
		end
	end

	if ncurLevel > 6 then
		--µÚ6²ãÒÑµãÈ«
		return 1
	elseif ncurLevel < 6 then
		--µÚ6²ãÎ´¿ªÆô
		return 0
	else
		--µÚ6²ãÎªµ±Ç°²ã
		if ncurPos == ncurLevel then
			--ÒÑÍê³É
			return 1
		else
			--Î´Íê³É
			return 0
		end
	end

	if ncurLevel > 7 then
		--µÚ7²ãÒÑµãÈ«
		return 1
	elseif ncurLevel < 7 then
		--µÚ7²ãÎ´¿ªÆô
		return 0
	else
			--µÚ7²ãÎªµ±Ç°²ã
		if ncurPos == ncurLevel then
			--ÒÑÍê³É
			return 1
		else
			--Î´Íê³É
			return 0
		end
	end

		if ncurLevel > 8 then
			--µÚ8²ãÒÑµãÈ«
			return 1
		elseif ncurLevel < 8 then
			--µÚ8²ãÎ´¿ªÆô
			return 0
		else
			--µÚ8²ãÎªµ±Ç°²ã
			if ncurPos == ncurLevel then
				--ÒÑÍê³É
                return 1
			else
				--Î´Íê³É
                return 0
			end
		end
		if ncurLevel > 9 then
			--µÚ9²ãÒÑµãÈ«
            return 1
		elseif ncurLevel < 9 then
			--µÚ9²ãÎ´¿ªÆô
            return 0
		else
			--µÚ9²ãÎªµ±Ç°²ã
			if ncurPos == ncurLevel then
				--ÒÑÍê³É
				return 1
			else
				--Î´Íê³É
				return 0
			end
		end
end
--**********************************
--Ô¶³Ìµ÷ÓÃ
--**********************************

function x990006_QianDaoOpen(sceneId,selfId)  --´ò¿ªÇ©µ½½çÃæ
    x990006_MonthCheck(sceneId, selfId) ---ÏÈ¼ì²âµ±Ç°ÔÂ·Ý
	local status1,status2,status3,status4,status5 = x990006_GetQianDaoItemS(sceneId,selfId)
    local nMonth,nDays,nQianDao = x990006_ReadTxt(sceneId,selfId)
    --local QiandaoBiaoji = GetMissionData(sceneId,selfId,XYJ_QIANDAO) --ÕâÖÖÉè¼Æ±ØÐë·Ï³ý
	--local QiandaoBiaoji = "0,0,0,0,0"
    local nToday = GetTodayDate()
    local sData = ""
    BeginUICommand(sceneId)
		UICommand_AddInt(sceneId,nToday);  --½ñÌì
		UICommand_AddInt(sceneId,nMonth);  --¼¸ÔÂ
		UICommand_AddInt(sceneId,nDays);   --±¾ÔÂ×ÜÌìÊý
		UICommand_AddInt(sceneId,tonumber(status1)); --±ê¼Ç1
		UICommand_AddInt(sceneId,tonumber(status2)); --±ê¼Ç2
		UICommand_AddInt(sceneId,tonumber(status3)); --±ê¼Ç3
		UICommand_AddInt(sceneId,tonumber(status4)); --±ê¼Ç4
		UICommand_AddInt(sceneId,tonumber(status5)); --±ê¼Ç5
		--UICommand_AddInt(sceneId,QiandaoBiaoji);
        UICommand_AddString(sceneId,nQianDao);
		--UICommand_AddString(sceneId,sData);
	EndUICommand(sceneId)
    DispatchUICommand(sceneId,selfId, 201810061)
end


function x990006_QianDaoWrite(sceneId,selfId) --¿ªÊ¼Ç©µ½
    x990006_MonthCheck(sceneId,selfId) ---ÏÈ¼ì²âµ±Ç°ÔÂ·Ý
    local nMonth,nDays,nQianDao = x990006_ReadTxt(sceneId,selfId)
    local nToday = GetTodayDate()  --½ñÌìµÄÈÕÆÚ
    local myGuid = LuaFnGetGUID(sceneId, selfId)

    if tonumber(strsub(nQianDao,nToday,nToday)) ~= 0 then
        x990006_NotifyTips(sceneId,selfId,"BÕn hôm nay ðã ðánh d¤u qua!")
        return
    end

    local string = ""
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "r")
    if nil ~= handle then
	    for i=1, nDays do
		    local line=read(handle, "*l")
		    if line==nil then
			    line=0
		    end
            if nToday == i then
		        line=1
		    end
            string = string..tonumber(line).."\n"
	    end
        closefile(handle)
    end
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "wb")
    if nil ~= handle  then
	    write(handle,tostring(string))
	    closefile(handle)
    end		

    x990006_NotifyTips(sceneId,selfId,"Chúc m×ng, ðánh d¤u thành công!")
	XiaoYaoZhi(sceneId,selfId,0,5)--»ñÈ¡åÐÒ£Öµ
    x990006_QianDaoOpen(sceneId,selfId)  --ÖØÐÂ´ò¿ªÇ©µ½½çÃæ
    LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
    return
end

function x990006_QianDaoReWrite(sceneId,selfId,Index)
    BeginUICommand(sceneId)
		UICommand_AddString(sceneId,"#cfff263xác nh§n ký tên")
		UICommand_AddString(sceneId,"#cfff263BÕn s¨ tiêu phí#G"..x990006_g_ReQianDao.."Kim nguyên bäo #cfff263ðªn tiªn hành ký tên, nhßng là bÕn không th¬ ðÕt ðßþc m²i ngày Tiêu Dao giá tr¸ ph¥n thß·ng, bÕn xác nh§n làm nhß v§y sao?")
		UICommand_AddInt(sceneId,63)
		UICommand_AddInt(sceneId,Index)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
	return
end
function x990006_QianDaoReWrite_OK(sceneId,selfId,Index) --²¹Ç©
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < x990006_g_ReQianDao then
		x990006_NotifyTips(sceneId,selfId,"Kim nguyên bäo thiªu"..x990006_g_ReQianDao.."không th¬ ký tên.")
		return
	end
	LuaFnCostYuanBao(sceneId,selfId,x990006_g_ReQianDao)
	x990006_MonthCheck(sceneId,selfId) ---ÏÈ¼ì²âµ±Ç°ÔÂ·Ý
    local nMonth,nDays,nQianDao = x990006_ReadTxt(sceneId,selfId)
    local nToday = GetTodayDate()  --½ñÌìµÄÈÕÆÚ
	if Index >= nToday then
	    x990006_NotifyTips(sceneId,selfId,"ký tên th¤t bÕi: BÕn gØi ði dæ li®u d¸ thß¶ng!!!")
		return
	end
    local myGuid = LuaFnGetGUID(sceneId, selfId)
    local Data = ""
    --x990006_CostYuanBao(0,1)
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "r")
    if nil ~= handle then
	    for i=1, nDays do
		    local line=read(handle, "*l")
		    if line==nil then
			    line=0
		    end
            if Index == i then
		        line=1
		    end
            Data = Data..tonumber(line).."\n"
	    end
        closefile(handle)
    end
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "wb")
    if nil ~= handle  then
	    write(handle,tostring(Data))
	    closefile(handle)
    end		

    x990006_NotifyTips(sceneId,selfId,"Chúc m×ng, ký tên thành công!")
	x990006_NotifyTips(sceneId,selfId,"B·i vì bÕn Ðúng ký tên ðánh d¤u, các hÕ nên vì ko có ðúng hÕn ðánh d¤u mà b¸ xØ phÕt. L¥n này ðánh d¤u chßa ðÕt ðßþc Tiêu Dao giá tr¸ ph¥n thß·ng!")
    x990006_QianDaoOpen(sceneId,selfId)  --ÖØÐÂ´ò¿ªÇ©µ½½çÃæ
    LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
    return
end
function x990006_QianDaoReWriteALL(sceneId,selfId)
	x990006_MonthCheck(sceneId,selfId) ---ÏÈ¼ì²âµ±Ç°ÔÂ·Ý
    local nMonth,nDays,nQianDao = x990006_ReadTxt(sceneId,selfId)
    local nToday = GetTodayDate()  --½ñÌìµÄÈÕÆÚ
    local myGuid = LuaFnGetGUID(sceneId, selfId)
    local Data = ""
	local Num = 0
	--x990006_CostYuanBao(1,Index)
	local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "r")
    if nil ~= handle then
	    for i=1, nToday - 1 do
		    local line = read(handle, "*l")
		    if line == nil then
			    line = 0
		    end
            if tonumber(line) == 0 then
		        Num = Num + 1
		    end
	    end
        closefile(handle)
    end
	BeginUICommand(sceneId)
		UICommand_AddString(sceneId,"#cfff263xác nh§n ký tên")
		UICommand_AddString(sceneId,"#cfff263BÕn s¨ tiêu phí#G"..tostring(Num * x990006_g_ReQianDao).."Kim nguyên bäo #cfff263ðªn tiªn hành ký tên, nhßng là bÕn không th¬ ðÕt ðßþc m²i ngày Tiêu Dao giá tr¸ ph¥n thß·ng, bÕn xác nh§n làm nhß v§y sao?")
		UICommand_AddInt(sceneId,64)
		UICommand_AddInt(sceneId,9999)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,201812311)
	return
end
function x990006_QianDaoReWriteALL_OK(sceneId,selfId)
	x990006_MonthCheck(sceneId,selfId) ---ÏÈ¼ì²âµ±Ç°ÔÂ·Ý
    local nMonth,nDays,nQianDao = x990006_ReadTxt(sceneId,selfId)
    local nToday = GetTodayDate()  --½ñÌìµÄÈÕÆÚ
    local myGuid = LuaFnGetGUID(sceneId, selfId)
    local Data = ""
	local Num = 0
	--x990006_CostYuanBao(1,Index)
	--*************************************************ÏÈ¼ÆËã×Ü¹²ÏûºÄ*************************************************
	local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "r")
    if nil ~= handle then
	    for i=1, nToday - 1 do
		    local line = read(handle, "*l")
		    if line == nil then
			    line = 0
		    end
            if tonumber(line) == 0 then
		        Num = Num + 1
		    end
	    end
        closefile(handle)
    end
	local nYuanBao = YuanBao(sceneId,selfId,selfId,3,0)
	if nYuanBao < x990006_g_ReQianDao * Num then
		x990006_NotifyTips(sceneId,selfId,"Kim nguyên bäo thiªu"..tostring(x990006_g_ReQianDao * Num).."không th¬ ký tên.")
		return
	end
	LuaFnCostYuanBao(sceneId,selfId,x990006_g_ReQianDao * Num)
	--*************************************************ÏÈ¼ÆËã×Ü¹²ÏûºÄ*************************************************
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "r")
    if nil ~= handle then
	    for i=1, nDays do
		    local line=read(handle, "*l")
		    if line == nil then
			    line = 0
		    end
			if i < nToday then
			    if tonumber(line) == 0 then
					line = 1
				end
			end
            Data = Data..tonumber(line).."\n"
	    end
        closefile(handle)
    end
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "wb")
    if nil ~= handle  then
	    write(handle,tostring(Data))
	    closefile(handle)
    end		
    x990006_NotifyTips(sceneId,selfId,"Chúc m×ng, toàn bµ ký tên thành công!")
    x990006_QianDaoOpen(sceneId,selfId)  --ÖØÐÂ´ò¿ªÇ©µ½½çÃæ
    LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
    return
end

function x990006_QianDaoGetGift(sceneId,selfId,type) --Ç©µ½ÁìÈ¡ÀñÆ·
    if type < 1 or type > 5 then
        return
    end
    local nMonth,nDays,nQianDao,QianDaoDays = x990006_ReadTxt(sceneId,selfId)
	local status1,status2,status3,status4,status5,month = x990006_GetQianDaoItemS(sceneId,selfId)
	if status1 == "" or status2 == "" or status3 == "" or status4 == "" or status5 == "" then
		x990006_NotifyTips( sceneId, selfId, "Tài khoän ðánh d¤u dæ li®u d¸ thß¶ng! Vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi giäi quyªt này v¤n ð«!" )	
        return
	end
	local status = {}
	status[1] = tonumber(status1)
	status[2] = tonumber(status2)
	status[3] = tonumber(status3)
	status[4] = tonumber(status4)
	status[5] = tonumber(status5)
	if status[type] == 1 then
	    x990006_NotifyTips( sceneId, selfId, "#{MYQD_150513_22}" )	
        return
	end
	--ÐÂÎïÆ·Âß¼­£¬2019-10-25 15:51:40 åÐÒ£×Ó
	BeginAddItem(sceneId)
	local cnt = getn(x990006_g_QianDaoGift[type])
    for i = 1,cnt do
		AddItem( sceneId,x990006_g_QianDaoGift[type][i][1],x990006_g_QianDaoGift[type][i][2])
	end
	if EndAddItem(sceneId,selfId) <= 0 then
		x990006_NotifyTips( sceneId, selfId, "#{LJSJ_160308_19}" )
		return
	end
    for i = 1,cnt do
        for j = 1,x990006_g_QianDaoGift[type][i][2] do
            local pos = LuaFnTryRecieveItemIgnoreFatigueState( sceneId, selfId, x990006_g_QianDaoGift[type][i][1], 0)
	        if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
	            LuaFnItemBind(sceneId,selfId,pos)
	        end
        end
    end
	status[type] = 1
	x990006_SaveQianDaoItemData(sceneId,selfId,status[1],status[2],status[3],status[4],status[5],month)
   ------------------------------------------------------------------
    if tonumber(QianDaoDays) < 25 then
		x990006_NotifyTips(sceneId,selfId,"#{MYQD_150513_23}")
	end
    x990006_QianDaoOpen(sceneId,selfId)  --ÖØÐÂ´ò¿ªÇ©µ½½çÃæ
    LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --ÌØÐ§
    return
end




function x990006_ReadTxt(sceneId,selfId) --¶Á±í

    local nMonth = {31,28,31,30,31,30,31,31,30,31,30,31}
    local nYear = GetTodayYear()
    local nMonthDay = tonumber(GetTodayMonth()+1)
    local myGuid = LuaFnGetGUID( sceneId, selfId)
    local myQianDao = ""
    local QianDaoDays = 0
    local string = ""
    if floor(nYear/4) == 0 and nMonthDay == 2 then
        nMonth[nMonthDay] = nMonth[nMonthDay] + 1
    end
    local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "r")
    if nil ~= handle then
		for i=1, nMonth[nMonthDay] do
			local line=read(handle, "*l")
			if line==nil then
				line=0
			end
			myQianDao = myQianDao..tonumber(line)
			if tonumber(line) == 1 then 
			   QianDaoDays = QianDaoDays +1
			end
		end
	closefile(handle)
     else
        for j =1,nMonth[nMonthDay] do 
            string = string.."0".."\n"
            myQianDao = myQianDao.."0"
        end
        local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "wb")
        if nil ~= handle  then
			write(handle,tostring(string))
			closefile(handle)
        end		
     end
	--LuaFnGetDayOfThisMonth(sceneId,selfId)--½ñÌìÊÇ¼¸ºÅ
     --x990006_NotifyTips( sceneId, selfId, "ÏÖÔÚµÄÔÂ·ÝÊÇ"..nMonthDay.."ÔÂ£¬±¾ÔÂ¹²ÓÐ"..nMonth[nMonthDay].."Ìì£¬ÒÑÀÛ¼ÆÇ©µ½"..QianDaoDays.."Ìì" )
    return  nMonthDay,nMonth[nMonthDay],myQianDao,QianDaoDays   --¼¸ÔÂ£¬×ÜÌìÊý£¬Ç©µ½Çé¿ö
end


function x990006_MonthCheck(sceneId, selfId) ---ÏÈ¼ì²âµ±Ç°ÔÂ·Ý
	local status1,status2,status3,status4,status5,month = x990006_GetQianDaoItemS(sceneId,selfId)
    local myGuid = LuaFnGetGUID(sceneId,selfId)
    if tonumber(month) ~= tonumber(GetTodayMonth()+1) then
		month = tostring(tonumber(GetTodayMonth()+1))
		x990006_SaveQianDaoItemData(sceneId,selfId,"0","0","0","0","0",month)--Êý¾Ý¹éÁãÒ»´Î
        local string =""
        for j =1,31 do 
            string=string.."0".."\n"
        end
        local handle = openfile("./XYD_DataBase/QianDao/QD"..tostring(myGuid)..".txt", "wb")
        if nil ~= handle  then
	        write(handle,tostring(string))
	        closefile(handle)
        end		
    end
end
function x990006_SaveQianDaoItemData(sceneId,selfId,status1,status2,status3,status4,status5,month)
	local Guid = LuaFnObjId2Guid(sceneId,selfId) ---µÃµ½ID
	local FinData = ""
	FinData = status1.."\n"..status2.."\n"..status3.."\n"..status4.."\n"..status5.."\n"..month.."\n"
	local nHandle = openfile("./XYD_DataBase/QianDao/ITEM"..tostring(Guid)..".txt", "w")
	if nHandle and nil ~= nHandle then
		if FinData ~= nil and FinData ~= "" then
			write(nHandle, FinData)
		end
		closefile(nHandle)
	end
	return
end
function x990006_GetQianDaoItemS(sceneId,selfId)
	--daytime
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local nHandle = openfile("./XYD_DataBase/QianDao/ITEM"..tostring(nGuid)..".txt", "r")
	local Data = {0,0,0,0,0,0}
	if nHandle and nil ~= nHandle then
		for i = 1,6 do
			local nLineData = read(nHandle, "*l");
			if nLineData ~= nil then
				Data[i] = nLineData
			end
		end
		closefile(nHandle)
	end
	return Data[1],Data[2],Data[3],Data[4],Data[5],Data[6]
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x990006_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end







