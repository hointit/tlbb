--¸±±¾É¨µ´¹¦ÄÜ
--build 2019-8-21 08:34:34 åÐÒ£×Ó Ô­Âß¼­ °¢Ð¤
x891062_g_scriptId = 891062
x891062_g_nSweepData = 
{
--1¸±±¾Ãû¡¢2µÈc¤p¡¢[3ÔÝÊ±Ã»ÓÐÊ¹ÓÃ]¡¢4µã´ÎÉ¨µ´ÏûºÄµãÊý¡¢5Ã¿ÈÕ¿ÉË¢´ÎÊý
	[1]={"Thäo PhÕt Yªn TØ ‘",        60,  3,  20,  3},
	[2]={"Tô Châu TÑ Tuy®t Trang",        70,  4,  20,  2},
	[3]={"Sát Tinh",              70,  6,  20,  2},
	[4]={"S½ chiªn Phiêu Mi­u Phong",        75,  5,  20,  2},
	[5]={"Thiªu Th¤t S½n",            80,  4,  20,  2},
	[6]={"Binh Thánh KÏ Tr§n",          80,  4,  20,  1},
	[7]={"Binh Thánh KÏ Tr§n ( khó )",  80,  4,  20,  1},
	[8]={"Khiêu chiªn Phiêu Mi­u Phong",        90,  5,  20,  3},
	[9]={"Tam Th¥n Huy­n Cänh",          85,  3,  20,  1},
	[10]={"Tam Th¥n Huy­n Cänh ( khó )", 85,  3,  20,  1},
	[11]={"Lang Hoàn Phúc Ð¸a",         90,  4,  20,  1},
	[12]={"Lang Hoàn Phúc Ð¸a ( khó )", 90,  4,  20,  1},
}
--**********************************
--Ôö¼ÓÉ¨µ´µã
--**********************************

function x891062_AddSweepPoint(sceneId,playerID,nFubenID,nPoint)	--playerID£º½ÇÉ«id   £¬nFubenID£º¸±±¾id £¬nPoint£ºÔö¼ÓµÄµãÊý
	--VIPÌØÈ¨Ìí¼Ó
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)	--¶ÁÈ¡VIPµãÊý
	local nVIPLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ÐÞ¸´VIPµÈc¤p»ñÈ¡ BY Ò×Çà
	--local nVIPLevel = LuaFnGetAccoutVipLevel(sceneId,playerID)
	if nVIPLevel == 6 then	--nPoint Ä¬ÈÏ10µã£¬¸ù¾ÝVIPµÈc¤pÌáÉý½±Àø
		nPoint = nPoint + 1	--6c¤p¶îÍâÔö¼Ó1µã
	elseif nVIPLevel == 7 then
		nPoint = nPoint + 2	--7c¤p¶îÍâÔö¼Ó2µã
	elseif nVIPLevel == 8 then
		nPoint = nPoint + 3	--8c¤p¶îÍâÔö¼Ó3µã
	elseif nVIPLevel == 9 then
		nPoint = nPoint + 5	--9c¤p¶îÍâÔö¼Ó5µã
	end	
	
	local nToday = GetDayTime()	--È¡µÃµ±Ç°Ê±¼äµÄÌìÊý£¬ÀýÈç£º1140 ±íÊ¾2001ÄêµÄµÚ140Ìì£¬6099 ±íÊ¾2006ÄêµÄµÚ99Ìì
	if GetTeamSize(sceneId,playerID) > 1  then --»ñÈ¡¶ÓÎéÈËÊý
		local nPlayerNum = GetNearTeamCount(sceneId,playerID)--È¡µÃselfIdÍæ¼Ò¸½½üµÄ¶ÓÓÑÊýÁ¿(°üÀ¨×Ô¼º)£¬Èç¹ûÍæ¼Ò²»ÊôÓÚÄ³¸ö¶ÓÎé£¬Ôò·µ»Ø-1
		for i=0, nPlayerNum-1  do --Ñ­»·¸½½ü¶ÓÔ±ÊýµÄ´ÎÊý
			local nPlayerId = GetNearTeamMember(sceneId,playerID, i)--È¡µÃselfIdÍæ¼Ò¸½½ü¶ÓÓÑµÄobjid(°üÀ¨×Ô¼º)	
			local nSaveDay = x891062_GetSweepDataEx(sceneId, nPlayerId, nFubenID)
			local nid = x891062_GetSweepData( sceneId, nPlayerId, nFubenID) + (nPoint * 100)
			if nToday ~= nSaveDay then
				local nOldPoint = nid
				local nNewPoint = mod(nOldPoint,10)
				nOldPoint = floor(nOldPoint/100)
				nid = nOldPoint * 100 + nNewPoint
				x891062_SetSweepDataEx( sceneId, nPlayerId,nFubenID,nToday)
			end
			if nid < 15000 then
				x891062_SetSweepData( sceneId, nPlayerId, nFubenID,nid)
			end
		end
	else
		local nSaveDay = x891062_GetSweepDataEx(sceneId, playerID, nFubenID)
		local nid = x891062_GetSweepData( sceneId, playerID, nFubenID) + (nPoint * 100)
		if nToday ~= nSaveDay then
			local nOldPoint = nid
			local nNewPoint = mod(nOldPoint,10)
			nOldPoint = floor(nOldPoint/100)
			nid = nOldPoint * 100 + nNewPoint
			x891062_SetSweepDataEx( sceneId, playerID,nFubenID,nToday)
		end
		if nid < 15000 then
			x891062_SetSweepData( sceneId, playerID, nFubenID,nid)
		end
	end
end
--**********************************
--¼ÌÐøÉ¨µ´
--**********************************
function x891062_OnContinueFuBenSecKill(sceneId,selfId,nFubenID)
	if nFubenID > 0 and nFubenID < 13 then	--¼ì²â¸±±¾ID·¶Î§ÊÇ·ñÕýÈ·
		local nSweepPoint = x891062_GetSweepData( sceneId, selfId, fubenid)
		local nBossNum = mod(nSweepPoint,10)
		nSweepPoint = floor(nSweepPoint/10)
		local nSweepNum = mod(nSweepPoint,10)
		nSweepPoint = floor(nSweepPoint/10)
		if nBossNum == 0 then
			x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_49}"  )
			return
		else
			nSweepPoint = nSweepPoint * 100
			nSweepNum = nSweepNum * 10 + 10
			nBossNum = 0
			x891062_SetSweepData( sceneId, selfId, nFubenID,nSweepPoint + nSweepNum + nBossNum)
		end
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_63}")
		return	
	end
end
--**********************************
--¶ªÆúÈ«²¿ÎïÆ·
--**********************************
function x891062_SecKillGiveUpItem(sceneId,selfId,nFubenID)
	local nData_Item = x891062_GetSweepDataItem( sceneId, selfId)
	if nData_Item[1] < 1 then
		x891062_NotifyTip( sceneId, selfId,"Không th¬ vÑt bö b÷c r½i xu¯ng")
		return
	end
	x891062_NotifyTip( sceneId, selfId,"Toàn bµ v§t ph¦m vÑt bö thành công")
	x891062_SetSweepData( sceneId, selfId,13,0)
	x891062_SetSweepData( sceneId, selfId,14,0)
	x891062_SetSweepData( sceneId, selfId,15,0)
	x891062_SetSweepData( sceneId, selfId,16,0)
	x891062_SetSweepData( sceneId, selfId,17,0)
	x891062_SetSweepData( sceneId, selfId,18,0)
end
--**********************************
--Ê°È¡ÖÆ¶¨ÇøÓòÎïÆ·
--**********************************
function x891062_OnPutInPacketByPos(sceneId,selfId,nFubenID,nPos)
	local nMaterialSp = LuaFnGetMaterialBagSpace( sceneId, selfId)
	local nPropertySp = LuaFnGetPropertyBagSpace( sceneId, selfId )
	if nMaterialSp < 1 then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_38}")
		return
	end
	if nPropertySp < 1 then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_37}")
		return
	end
	local nItemID = x891062_GetSweepData( sceneId, selfId, nPos + 12)
	if nItemID > 10000000 and nItemID < 60000000 then
		TryRecieveItem( sceneId, selfId, nItemID, 1)
		x891062_NotifyTip( sceneId, selfId,"V§t ph¦m nh£t thành công")
		x891062_SetSweepData( sceneId, selfId, nPos + 12,0)
	else
		x891062_NotifyTip( sceneId, selfId,"V§t ph¦m ðã b¸ nh£t")
	end
end
--**********************************
--È«²¿Ê°È¡
--**********************************
function x891062_OnOkClicked(sceneId,selfId,nFubenID)
	local nMaterialSp = LuaFnGetMaterialBagSpace( sceneId, selfId)
	local nPropertySp = LuaFnGetPropertyBagSpace( sceneId, selfId )
	if nMaterialSp < 1 then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_38}")
		return
	end
	if nPropertySp < 1 then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_37}")
		return
	end
	local nData_Item = x891062_GetSweepDataItem( sceneId, selfId)
	if nData_Item[1] < 1 then
		x891062_NotifyTip( sceneId, selfId,"không th¬ vÑt bö b÷c r½i xu¯ng")
		return
	end	
	for i = 2,7 do
		if nData_Item[i] > 10000000 then
			TryRecieveItem( sceneId, selfId, nData_Item[i], 1)
		end
	end
	x891062_NotifyTip( sceneId, selfId,"toàn bµ v§t ph¦m nh£t thành công")
	x891062_SetSweepData( sceneId, selfId,13,0)
	x891062_SetSweepData( sceneId, selfId,14,0)
	x891062_SetSweepData( sceneId, selfId,15,0)
	x891062_SetSweepData( sceneId, selfId,16,0)
	x891062_SetSweepData( sceneId, selfId,17,0)
	x891062_SetSweepData( sceneId, selfId,18,0)
end
--**********************************
--¿ªÆôÉ¨µ´
--**********************************
function x891062_OnFuBenSecKill(sceneId,selfId,fubenid,nIndex,nCheck)
	local nSweepPoint = x891062_GetSweepData( sceneId, selfId, fubenid)
	local nBossNum = mod(nSweepPoint,10)
	nSweepPoint = floor(nSweepPoint/10)
	local nSweepNum = mod(nSweepPoint,10)
	nSweepPoint = floor(nSweepPoint/10)
	local CurDayTime = GetDayTime()
	local CunDayTime = x891062_GetSweepDataEx( sceneId, selfId, fubenid)
	if CunDayTime ~= CurDayTime then
		nSweepNum = 0
	end
	if nSweepNum >= x891062_g_nSweepData[fubenid][5] then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_50}"  )
		return
	end
	if GetLevel(sceneId, selfId) < x891062_g_nSweepData[fubenid][2] then
		x891062_NotifyTip( sceneId, selfId,"ð¯i v¾i phó bän tiªn hành càn quét c¥n c¤p l¾n h½n ho£c b¢ng"..x891062_g_nSweepData[fubenid][2].."c¤p"  )
		return
	end
	if nBossNum ~= nIndex - 1 then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_63}"  )
		return	
	end
	local nyb = YuanBao(sceneId,selfId,selfId,3,0)
	if nyb < 20 and nshuangbei == 1 then
		x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_56}"  )	
		return
	end
	if nBossNum == 0 then	
		if nSweepPoint < x891062_g_nSweepData[fubenid][4] then
			x891062_NotifyTip( sceneId, selfId,"#{FBSD_150126_52}")
			return
		end
		nSweepPoint = nSweepPoint - x891062_g_nSweepData[fubenid][4]
		nSweepPoint = nSweepPoint * 100
		nSweepNum = nSweepNum * 10
		nBossNum = nBossNum + 1
		x891062_SetSweepData( sceneId, selfId, fubenid,nSweepPoint + nSweepNum + nBossNum)
		if CunDayTime ~= CurDayTime then
			x891062_SetSweepDataEx( sceneId, selfId, fubenid,CurDayTime)
		end
	elseif nBossNum == x891062_g_nSweepData[fubenid][5] then	
		nSweepPoint = nSweepPoint * 100
		nSweepNum = nSweepNum * 10 + 10
		nBossNum = 0
		x891062_SetSweepData( sceneId, selfId, fubenid,nSweepPoint + nSweepNum + nBossNum)
		if CunDayTime ~= CurDayTime then
		x891062_SetSweepDataEx( sceneId, selfId, fubenid,CurDayTime)
		end
		else
		nSweepPoint = nSweepPoint * 100
		nSweepNum = nSweepNum * 10
		nBossNum = nBossNum + 1
		x891062_SetSweepData( sceneId, selfId, fubenid,nSweepPoint + nSweepNum + nBossNum)
	end
	--¿Û³ýÍê±Ï£¬ÕâÀï¸ù¾ÝµÚ¼¸¸öboss£¬°Ñ±¬ÂÊÈ¡³öÀ´¡£À´°Ñ¶«Î÷´æ½øtxt
	--È»ºó¸üÐÂµÚ¼¸¸öBoss
	--ÕâÀï»¹ÊÇºÜbtµÄ Êý¾ÝÁ¿ºÜ´ó
	--ÔÝÊ±Ö»Ð´5¸öÎïÆ·µÄ±¬ÂÊ

	local bllist = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1}
	local nsuiji1 = random(8)
	local nsuiji2 = random(9) 
	local nsuiji3 = random(8) 
	local nsuiji4 = random(9) 
	local nsuiji5 = random(8) 
	if fubenid == 1 then
	--ÌØÊâBossÔÚÀïÃæ×Ô¼º¸ù¾Ýid¸ÄÐ´±¬ÂÊ
		if nIndex == 2 then	
			local ndlitem0={30103060,30103061,30103062,20502003,20501003}
			bllist[1] = ndlitem0[random( getn(ndlitem0))]
		else
			local ndlitem0={38001565,38001568}
			local ndlitem1={38000397,38000400,20700055,30308055}
			local ndlitem2={20700055,30509014,20310167,20310167,20310168,20800037,20800039,20800041,20800043,20700053,20700055,20700062,20700063,38000396,38000397}
			local ndlitem3={50613006,50601001,50601002,50602005,50602006,50602007,50602008,50603001,50604002,50611001,50611002,50612005,50612006,50612007,50612008,50613001,50613002,50613003,50613004,50613005,50614001,}

			if nsuiji1 > 4 then
				bllist[1] = ndlitem0[random( getn(ndlitem0))]
			end
			if nsuiji2 > 6 then
				bllist[2] = ndlitem1[random( getn(ndlitem1))]
			if nIndex == 3 and nsuiji2 == 7 then
				local ndlitem4={30308055,38000396}		
				bllist[2] = ndlitem4[random( getn(ndlitem4))]
			end
			end
				bllist[3] = ndlitem2[random( getn(ndlitem2))]
				bllist[4] = 38001565
			if nsuiji3 == 3 then
				bllist[5] = ndlitem3[random( getn(ndlitem3))]
			end
		end

	elseif fubenid == 2 then
		local ndlitem1={50513006,50501001,50501002,50502005,50502006,50502007,50502008,50503001,50504002,50511001,50511002,50512005,50512006,50512007,50512008,50513001,50513002,50513003,50513004,50513005,50514001}
		local ndlitem2={30509014,20310167,20310167,20310168,20800037,20800039,20800041,20800043,20700053,20700055,20700062,20700063,38000396,38000397}
		local ndlitem3={10156101,38001565,38001565,30509014,38000571}
		local ndlitem4={38001565,38001568}

			if nsuiji1 > 4 then
				bllist[1] = ndlitem1[random( getn(ndlitem1))]
			end
				bllist[2] = ndlitem2[random( getn(ndlitem2))]
			if nIndex == 4 then
				bllist[3] = ndlitem3[random( getn(ndlitem3))]
				bllist[4] = ndlitem4[random( getn(ndlitem4))]
			end
	elseif fubenid == 3 then
		
	elseif fubenid == 4 or fubenid == 8 then
		local ndlitem1={50513006,50501001,50501002,50502005,50502006,50502007,50502008,50503001,50504002,50511001,50511002,50512005,50512006,50512007,50512008,50513001,50513002,50513003,50513004,50513005,50514001}
		local ndlitem2={20700055,30509014,20310167,20310167,20310168,20800037,20800039,20800041,20800043,20700053,20700055,20700062,20700063,38000396,38000397}
		local ndlitem3={10156101,20310122,20310131,20310140,20310149,38001565,38001565,30503118,30503115}
		local ndlitem4={38001565,38001565}
		local ndlitem5={38001565,38001565}
			if nsuiji1 > 4 then
				bllist[1] = ndlitem1[random( getn(ndlitem1))]
			end
				bllist[2] = ndlitem2[random( getn(ndlitem2))]
			if nsuiji3 > 4 then
				bllist[3] = ndlitem3[random( getn(ndlitem3))]
			end
			if nsuiji4 > 5 then
				bllist[4] = ndlitem4[random( getn(ndlitem4))]
			end
			if nsuiji5 > 4 then
				bllist[5] = ndlitem5[random( getn(ndlitem5))]
			end
	elseif fubenid == 5 then
		
	elseif fubenid == 6 then
		
		local ndlitem1={20500003, 20501007, 20502007}
		local ndlitem2={50602005, 50602006, 50602007, 50602008, 50603001, 50604002, 50611001, 50611002, 50612005, 50612006, 50612007, 50612008, 50613001, 50613002, 50613003, 50613004}
		local ndlitem3={38000164, 38001565, 10157001}
					bllist[1] = 20310184
					bllist[2] = 38001565
			if nsuiji1 > 4 then
					bllist[3] = ndlitem1[random( getn(ndlitem1))]
			end
			bllist[4] = ndlitem3[random( getn(ndlitem3))]
			if nsuiji5 < 3 then
				bllist[5] = ndlitem2[random( getn(ndlitem2))]
			end
	end
	for i=13,17 do
		if bllist[i-12] ~= -1 then
			x891062_SetSweepData( sceneId, selfId, i,bllist[i-12])
		end
	end
	local nData_Item_C = bllist[1]..","..bllist[2]..","..bllist[3]..","..bllist[4]..","..bllist[5]..","..bllist[6]..",-1,-1,-1,-1,-1"
	--ÖØÐÂ¸üÐÂui
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId,fubenid)--É¨µ´id
		UICommand_AddInt( sceneId,floor(nSweepNum/10))--µÚ¼¸´ÎÉ¨µ´
		UICommand_AddInt( sceneId,nBossNum)--É¨µ´µÚ¼¸¸öbossÁË
		UICommand_AddInt( sceneId,0)--Ë«±¶¾­Ñé·ñ
		UICommand_AddString( sceneId, nData_Item_C)			
		EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,20150212)
end
--**********************************
--´ò¿ª¸±±¾É¨µ´UI-×Ó½çÃæ
--**********************************
function x891062_OpenSecKillPage(sceneId,selfId,nIndex)
	if nIndex > 0 and nIndex < 13 then	
		local nSweepPoint = x891062_GetSweepData( sceneId, selfId, nIndex)
		local nBossNum = mod(nSweepPoint,10)
		nSweepPoint = floor(nSweepPoint/10)
		local nSweepNum = mod(nSweepPoint,10)
		nSweepPoint = floor(nSweepPoint/10)
		if nBossNum == 0 then
			if nSweepPoint < 20 then
--				x891062_NotifyTip( sceneId, selfId,"´Ë¸±±¾É¨µ´µã²»×ã20"  )
--				return
			end
		end
		local nData_Item = x891062_GetSweepDataItem( sceneId, selfId)
		local nData_Item_C  = ""
		for i = 2,11 do
			if nData_Item[i] > 0 then
				nData_Item_C  = nData_Item_C..nData_Item[i]..","
			else
				nData_Item_C  = nData_Item_C.."-1,"
			end
		end
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId,nIndex)--É¨µ´id
			UICommand_AddInt( sceneId,nSweepNum)--µÚ¼¸´ÎÉ¨µ´
			UICommand_AddInt( sceneId,nBossNum)--É¨µ´µÚ¼¸¸öbossÁË
			UICommand_AddInt( sceneId,0)--Ë«±¶¾­Ñé·ñ
			UICommand_AddString( sceneId, nData_Item_C)			
			EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,20150212)
		return	
	end
end
--**********************************
--´ò¿ª¸±±¾É¨µ´UI
--**********************************
function x891062_OpenSecKillList(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 60 then
		x891062_NotifyTip( sceneId, selfId, "#{FBSD_150126_09}" )
		return
	end
	BeginUICommand( sceneId )
	    for i= 1,12 do
			local nSweepPoint = x891062_GetSweepData( sceneId, selfId, i)
			nSweepPoint = floor(nSweepPoint/10)
            UICommand_AddInt( sceneId, nSweepPoint)
	    end
	    EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId,2015101902 )	
    return	
end
--**********************************
--¸±±¾É¨µ´Êý¾Ý¿â
--**********************************
function x891062_CheckSweepData( sceneId, selfId)
	local IdCard = LuaFnGetGUID( sceneId, selfId);
	local nHand = openfile("./XYD_DataBase/Sweep/"..IdCard..".txt", "r")
	if nil == nHand then
		local nFinalData = ""
		for i= 1,22 do
			nFinalData = nFinalData.."0\n"
		end
		local nHand2 = openfile("./XYD_DataBase/Sweep/"..IdCard..".txt", "w")
		if nil ~= nHand2 then
			write(nHand2, nFinalData)
			closefile(nHand2)
		end
	end
end
function x891062_GetSweepData( sceneId, selfId, key)
	if key < 1 and key > 22 then
		return 0
	end
	x891062_CheckSweepData( sceneId, selfId)
	--Ç°12¸ö¶¼ÊÇ¸±±¾Öµ£¬¾­Ñé£¬×Ü´ÎÊý£¬bossn
	--13-22ÊÇÎïÆ·
	local IdCard = LuaFnGetGUID( sceneId, selfId);
	local nData = 0
	local nHand = openfile("./XYD_DataBase/Sweep/"..IdCard..".txt", "r")
	if nil ~= nHand then
		for i= 1,22 do
			local line = read(nHand, "*l")
			if key == i then
				if line == nil or line == "" then
					line = "0"
				end
				nData = tonumber(line)
				break
			end
		end
		closefile(nHand)
	end
	return nData
end
function x891062_GetSweepDataItem( sceneId, selfId)
	x891062_CheckSweepData( sceneId, selfId)
	local IdCard = LuaFnGetGUID( sceneId, selfId);
	local nNum = 0
	local nHand = openfile("./XYD_DataBase/Sweep/"..IdCard..".txt", "r")
	local nData = {}
	nData[1] = 0
	if nil ~= nHand then
		for i=1, 22 do
			local line=read(nHand, "*l")
			if i > 12 then
				if line==nil or line=="" then
					line = "0"
				end
				local nData_Ex = tonumber(line)
				nData[i-11] = nData_Ex
				if nData_Ex > 0 then
					nNum = nNum + 1
				end
			end
		end
		closefile(nHand)
	end
	nData[1] = nNum
	return nData
end

--**********************************
--»ñÈ¡É¨µ´Êý¾Ý
--**********************************
function x891062_GetSweepDataEx( sceneId, selfId, key)
	if key < 1 and key > 14 then --keyÒªÇó·¶Î§1-14£¬·ñÔò½áÊøº¯Êý
		return 0
	end
	local IdCard = LuaFnGetGUID( sceneId, selfId);--µÃµ½µ÷ÓÃÕßµÄGUID
	local nNum = 0
	local nHand = openfile("./XYD_DataBase/Sweep/Ex"..IdCard..".txt", "r")--¶ÁÈ¡txtÎÄ¼þ
	if nil ~= nHand then
		for i=1, 14 do
			local line=read(nHand, "*l")
			if key == i then
				if line==nil or line=="" then
					line = "0"
				end
				nNum = tonumber(line)
				break
			end
		end
		closefile(nHand)
	end
	return nNum
end
function x891062_SetSweepData( sceneId, selfId,key,num)
	if key < 1 and key > 22 then
		return 0
	end
	local IdCard = LuaFnGetGUID( sceneId, selfId);
	local nHand = openfile("./XYD_DataBase/Sweep/"..IdCard..".txt", "r")
	local nFinalData = ""
	if nil ~= nHand then
		for i=1, 22 do
			local line=read(nHand, "*l")
			if key == i then
				nFinalData = nFinalData..num.."\n"
			else
				if line==nil then
					line = ""
				end
				nFinalData = nFinalData..line.."\n"
			end
		end
		closefile(nHand)
	else
		for i=1, 22 do
			if key == i then
				nFinalData=nFinalData..num.."\n"
			else
				nFinalData=nFinalData.."\n"
			end
		end
	end
	local nHand2 = openfile("./XYD_DataBase/Sweep/"..IdCard..".txt", "w")
	if nil ~= nHand2 then
		write(nHand2, nFinalData)
		closefile(nHand2)
	end
end
function x891062_SetSweepDataEx( sceneId, selfId,key,num)
	if key < 1 and key > 14 then
		return 0
	end
	local IdCard = LuaFnGetGUID( sceneId, selfId);
	local nHand = openfile("./XYD_DataBase/Sweep/Ex"..IdCard..".txt", "r")
	local nFinalData = ""
	if nil ~= nHand then
		for i=1, 14 do
			local line=read(nHand, "*l")
				if key == i then
					nFinalData=nFinalData..num.."\n"
				else
					if line==nil then
						line = ""
					end
				nFinalData=nFinalData..line.."\n"
			end
		end
		closefile(nHand)
	else
		for i=1, 14 do
			if key == i then
				nFinalData=nFinalData..num.."\n"
			else
				nFinalData=nFinalData.."\n"
			end
		end
	end
	local nHand2 = openfile("./XYD_DataBase/Sweep/Ex"..IdCard..".txt", "w")
	if nil ~= nHand2 then
		write(nHand2, nFinalData)
		closefile(nHand2)
	end
end
--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x891062_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end