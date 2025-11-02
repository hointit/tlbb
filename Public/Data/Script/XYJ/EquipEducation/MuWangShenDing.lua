--////////////////////////////////////////////

--ÉñÄ¾Íõ¶¦ AUTHOR:SUNYAN DESIGN FOR XYJ Q 857904341

--////////////////////////////////////////////
--[MODYFY 2019-5-30 12:18:01 åÐÒ£×Ó ÐÞ¸Äº¯Êýµ÷ÓÃ·½Ê½£¬¸ÄÎªÒýÇæÖ±´«]
--½Å±¾ºÅ
x900019_g_ScriptId = 900019

x900019_g_SD_TILI = {
[1] = {200,15,"Nh¤t Ph¦m Thành Ðan",10},
[2] = {500,17,"Nh¸ Ph¦m Thành Ðan",14 },
[3] = {500,17,"Nh¸ Ph¦m Thành Ðan",14 },
[4] = {1000,19,"Tam Ph¦m Thành Ðan",18 },
[5] = {1000,19,"Tam Ph¦m Thành Ðan",18 },
[6] = {1000,19,"Tam Ph¦m Thành Ðan",18 },
[7] = {2500,24,"TÑ Ph¦m Thành Ðan",22 },
[8] = {2500,24,"TÑ Ph¦m Thành Ðan",22 },
[9] = {2500,24,"TÑ Ph¦m Thành Ðan",22 },
[10] = {2500,24,"TÑ Ph¦m Thành Ðan",22 },
[11] = {5000,29,"Ngû Ph¦m Thành Ðan",26 },
[12] = {5000,29,"Ngû Ph¦m Thành Ðan",26 },
[13] = {5000,29,"Ngû Ph¦m Thành Ðan",26 },
[14] = {5000,29,"Ngû Ph¦m Thành Ðan",26 },
[15] = {5000,29,"Ngû Ph¦m Thành Ðan",26 },
[16] = {10000,34,"Løc Ph¦m Thành Ðan",31},
[17] = {10000, 34,"Løc Ph¦m Thành Ðan",31 },
[18] = {10000, 34,"Løc Ph¦m Thành Ðan",31 },
[19] = {10000, 34,"Løc Ph¦m Thành Ðan",31 },
[20] = {10000, 34,"Løc Ph¦m Thành Ðan",31 },
[21] = {10000, 34,"Løc Ph¦m Thành Ðan",31 },
[22] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[23] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[24] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[25] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[26] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[27] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[28] = {30000, 39,"Th¤t Ph¦m Thành Ðan",36 },
[29] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[30] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[31] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[32] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[33] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[34] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[35] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[36] = {80000, 45,"Bát Ph¦m Thành Ðan",41 },
[37] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[38] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[39] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[40] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[41] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[42] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[43] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[44] = {150000,51,"CØu Ph¦m Thành Ðan",46 },
[45] = {150000,51,"CØu Ph¦m Thành Ðan",46 }
}
function x900019_ComposeKWJD(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 15 then
		x900019_MsgBox(sceneId,selfId,"#{XLDL_140606_35}")
		return
	end
    local NowKWJDNum = GetMissionData(sceneId, selfId, MWSD_KW)
	local MaxNum = GetMaxNum(GetMissionData(sceneId, selfId, MWSD_KW_DYNUM))
	if NowKWJDNum + 1 > MaxNum then
	    x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_93}"  )	
		return
	end
	local ItemNum = LuaFnGetAvailableItemCount(sceneId, selfId,38000944)
	if ItemNum < 1 then
	    x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_95}"  )	
		return
	end
	LuaFnDelAvailableItem(sceneId, selfId,38000944,1)
	SetMissionData(sceneId, selfId, MWSD_KW,NowKWJDNum + 1)
	--½ðµ¤ÌØÐ´
	local QNNum = GetMissionData(sceneId, selfId, MWSD_QIANNENG)
	local KWJDNum = GetMissionData(sceneId, selfId, MWSD_KW)
	QNNum = QNNum + (KWJDNum - NowKWJDNum) * 80
	SetMissionData(sceneId, selfId, MWSD_QIANNENG,QNNum)
	--½ðµ¤ÌØÐ´
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x900019_MsgBox( sceneId, selfId, "#HKhôn Võ Kim Ðan dung hþp thành công, khôn võ ði¬m s¯ Tång lên 80 ði¬m.")
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,1)
		UICommand_AddInt( sceneId,1)
	EndUICommand(sceneId)
	DispatchUICommand( sceneId,selfId, 2019020802)
	return
end
function x900019_ComposeQYJD(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 15 then
		x900019_MsgBox(sceneId,selfId,"#{XLDL_140606_35}")
		return
	end
    local NowQYJDNum = GetMissionData(sceneId, selfId, MWSD_QY)
	local MaxNum = GetMaxNum(GetMissionData(sceneId, selfId, MWSD_QY_DYNUM))
	if NowQYJDNum + 1 > MaxNum then
	    x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_47}"  )	
		return
	end
	local ItemNum = LuaFnGetAvailableItemCount(sceneId, selfId,38000943)
	if ItemNum < 1 then
	    x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_48}"  )	
		return
	end
	LuaFnDelAvailableItem(sceneId, selfId,38000943,1)
	SetMissionData(sceneId, selfId, MWSD_QY,NowQYJDNum + 1)
	x900019_ComputeAllTiLi(sceneId,selfId)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
	x900019_MsgBox( sceneId, selfId, "#HCàn Nguyên Kim Ðan dung hþp thành công, Th¬ Lñc Tång lên 100")
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,1)
		UICommand_AddInt( sceneId,0)
	EndUICommand(sceneId)
	DispatchUICommand( sceneId,selfId, 2019020802)
	
	return
end
function x900019_OnLianDanLuQianNengReset(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 15 then
		x900019_MsgBox(sceneId,selfId,"#{XLDL_140606_35}")
		return
	end
	local YaoChenNum = GetMissionData(sceneId, selfId, MWSD_YAOCHENG)
	if YaoChenNum < 2000 then
	    x900019_MsgBox( sceneId, selfId, "#Hð£t lÕi c¥n 2000 ði¬m dßþc tr¥n giá tr¸, dßþc tr¥n giá tr¸ cüa bÕn không ðü ð¬ tiªn hành ð£t lÕi l¥n này"  )	
		return
	end
	local nToday = GetDayTime()
	if GetMissionDataEx(sceneId, selfId, MWSD_RESET_TIME) ==  nToday then
	    x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_149}"  )	
		return
	end
	local IceNum = GetMissionData(sceneId,selfId,MWSD_ICE)
	local FireNum = GetMissionData(sceneId,selfId,MWSD_FIRE)
	local ThunderNum = GetMissionData(sceneId,selfId,MWSD_XUAN)
	local PoisonNum = GetMissionData(sceneId,selfId,MWSD_DU)
	if IceNum == 0 and FireNum == 0 and ThunderNum == 0 and PoisonNum == 0 then
	    x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_103}"  )	
		return
	end
	--/////¿ªÊ¼¼ÆËãËùÓÐÇ±ÄÜµãÊý
	local QNNum = GetMissionData(sceneId, selfId, MWSD_KW_DYNUM)
    local AllQianNeng = 0
	for i = 1,QNNum do
	    AllQianNeng = AllQianNeng + x900019_g_SD_TILI[i][4]
	end
	--2019-11-4 23:25:09 åÐÒ£×ÓÐÞÕý À¤Îä½ðµ¤Ôö¼Ó
	local NowKWJDNum = GetMissionData(sceneId, selfId, MWSD_KW)
	AllQianNeng = AllQianNeng + NowKWJDNum * 80
	--
	SetMissionData(sceneId,selfId,MWSD_ICE,0)
	SetMissionData(sceneId,selfId,MWSD_FIRE,0)
	SetMissionData(sceneId,selfId,MWSD_XUAN,0)
	SetMissionData(sceneId,selfId,MWSD_DU,0)	
	SetMissionData(sceneId,selfId,MWSD_QIANNENG,AllQianNeng)
	SetMissionData(sceneId, selfId, MWSD_YAOCHENG,YaoChenNum - 2000)
	SetMissionDataEx(sceneId, selfId, MWSD_RESET_TIME,nToday)
	x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_105}" )	
	x900019_RefreshAttarkLayout(sceneId,selfId)
	
	LuaFnRefreshHumanData(sceneId,selfId)
	return
end
function x900019_OnLianDanLuQianNengAccept(sceneId,selfId,Ice,Fire,Thunder,Poison)
	if GetLevel(sceneId,selfId) < 15 then
		x900019_MsgBox(sceneId,selfId,"#{XLDL_140606_35}")
		return
	end
	--x900019_MsgBox( sceneId, selfId, Ice.."  "..Fire.."  "..Thunder.."  "..Poison  )	
	local IceNum = GetMissionData(sceneId,selfId,MWSD_ICE)
	local FireNum = GetMissionData(sceneId,selfId,MWSD_FIRE)
	local ThunderNum = GetMissionData(sceneId,selfId,MWSD_XUAN)
	local PoisonNum = GetMissionData(sceneId,selfId,MWSD_DU)
	--///////////////È¡µÃÕâÒ»´Î¸Ä¶¯µÄÊý¾Ý
	local NowIce = Ice - IceNum
	local NowFire = Fire - FireNum
	local NowThunder = Thunder - ThunderNum
	local NowPoison = Poison - PoisonNum
	--///////////////È¡µÃÕâÒ»´Î¸Ä¶¯µÄÊý¾Ý
	local QianNengNum = GetMissionData(sceneId,selfId,MWSD_QIANNENG)
	if tonumber(NowIce + NowFire + NowThunder + NowPoison) > QianNengNum then
	    x900019_MsgBox( sceneId, selfId, "#Hhi®n tÕi không ðü ði¬m khôn võ có th¬ phân ph¯i"  )	
		return
	end	
	
	SetMissionData(sceneId,selfId,MWSD_ICE,Ice)
	SetMissionData(sceneId,selfId,MWSD_FIRE,Fire)
	SetMissionData(sceneId,selfId,MWSD_XUAN,Thunder)
	SetMissionData(sceneId,selfId,MWSD_DU,Poison)	
	SetMissionData(sceneId,selfId,MWSD_QIANNENG,QianNengNum - (NowIce + NowFire + NowThunder + NowPoison))
	x900019_RefreshAttarkLayout(sceneId,selfId)
	
	LuaFnRefreshHumanData(sceneId,selfId)
end
function x900019_OnLianDanLuNingLianAttr(sceneId,selfId)
	 if GetLevel(sceneId,selfId) < 15 then
		x900019_MsgBox(sceneId,selfId,"#{XLDL_140606_35}")
		return
	end
	if GetMissionData(sceneId, selfId, MWSD_KW_DYNUM) >= 45 then
		x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_36}"  )	
		return
	end	
	local YaoChenNum = GetMissionData(sceneId, selfId, MWSD_YAOCHENG)
	local KWNum = GetMissionData(sceneId, selfId, MWSD_KW_DYNUM)
	if YaoChenNum >= x900019_g_SD_TILI[KWNum + 1][1] then
		local NewQYNum = KWNum + 1
	    SetMissionData(sceneId, selfId, MWSD_KW_DYNUM,KWNum + 1)
		SetMissionData(sceneId, selfId, MWSD_YAOCHENG,YaoChenNum - x900019_g_SD_TILI[NewQYNum][1])
        --¸üÐÂÇ±ÄÜ
        x900019_ComputeAllQianNeng(sceneId,selfId)
	    x900019_MsgBox( sceneId, selfId, "#HbÕn thành công ngßng luy®n mµt viên "..x900019_g_SD_TILI[KWNum + 1][3].."."  )
		x900019_MsgBox( sceneId, selfId, "#Hkhôn võ ði¬m cüa bÕn tång r°i "..x900019_g_SD_TILI[KWNum + 1][4].." #Hði¬m, có th¬ tñ mình phân ph¯i ðªn mu¯n Tång lên thuµc tính t¤n công giæa.")
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
		x900019_RefreshAttarkLayout(sceneId,selfId)
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId,1)
			UICommand_AddInt( sceneId,1)
		EndUICommand(sceneId)
		DispatchUICommand( sceneId,selfId, 2019020806)
		if NewQYNum == 28 or NewQYNum == 36 or NewQYNum == 45 then
		    local ServerMsg = format("#YcØu chuy¬n linh ðan cu¯i cùng luy®n thành, tÕo hóa kÏ tuy®t quan CØu Châu!#P#{_INFOUSR%s}#P ðÕi hi®p träi qua cØu chuy¬n tám mß½i m¯t,#Y th¥n mµc vß½ng ðïnh #P phøt ra xu¤t ngû thäi quang mang, r¯t cøc hoàn thành t¤t cä khôn võ Ðan Nhãn #G%s#P ngßng kªt!",LuaFnGetName(sceneId, selfId),x900019_g_SD_TILI[NewQYNum][3])
			AddGlobalCountNews( sceneId,ServerMsg)
		end
	else
		x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_37}" )
		return
	end
	return
end
function x900019_OnLianDanLuNingLian(sceneId,selfId)
	if GetLevel(sceneId,selfId) < 15 then
		x900019_MsgBox(sceneId,selfId,"#{XLDL_140606_35}")
		return
	end
	if GetMissionData(sceneId, selfId, MWSD_QY_DYNUM) >= 45 then
		x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_36}"  )	
		return
	end	
	local YaoChenNum = GetMissionData(sceneId, selfId, MWSD_YAOCHENG)
	local QYNum = GetMissionData(sceneId, selfId, MWSD_QY_DYNUM)
	if YaoChenNum >= x900019_g_SD_TILI[QYNum + 1][1] then
		local NewQYNum = QYNum + 1
	    SetMissionData(sceneId, selfId, MWSD_QY_DYNUM,QYNum + 1)
		SetMissionData(sceneId, selfId, MWSD_YAOCHENG,YaoChenNum - x900019_g_SD_TILI[NewQYNum][1])
        --¸üÐÂÌåÁ¦
        x900019_ComputeAllTiLi(sceneId,selfId)
	    x900019_MsgBox( sceneId, selfId, "#HbÕn thành công ngßng luy®n mµt viên "..x900019_g_SD_TILI[QYNum + 1][3].."."  )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 151, 0)
		x900019_RefreshTiLiLayout(sceneId,selfId)
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId,1)
			UICommand_AddInt( sceneId,0)
		EndUICommand(sceneId)
		DispatchUICommand( sceneId,selfId, 2019020806)
		if NewQYNum == 28 or NewQYNum == 36 or NewQYNum == 45 then
		    local ServerMsg = format("#YcØu chuy¬n linh ðan cu¯i cùng luy®n thành, tÕo hóa kÏ tuy®t quan CØu Châu! #P#{_INFOUSR%s} #PðÕi hi®p träi qua cØu chuy¬n tám mß½i m¯t,#Y th¥n mµc vß½ng ðïnh #P phøt ra xu¤t ngû thäi quang mang, r¯t cøc hoàn thành t¤t cä càn nguyên Ðan Nhãn #G%s#P ngßng kªt!",LuaFnGetName(sceneId, selfId),x900019_g_SD_TILI[NewQYNum][3])
			AddGlobalCountNews( sceneId,ServerMsg)
		end
	else
		x900019_MsgBox( sceneId, selfId, "#{XLDL_140606_37}" )
		return
	end
	return
end
function x900019_ComputeAllQianNeng(sceneId,selfId)
    local QNNum = GetMissionData(sceneId, selfId, MWSD_QIANNENG)
	local KWNum = GetMissionData(sceneId, selfId, MWSD_KW_DYNUM)
	QNNum = QNNum + x900019_g_SD_TILI[KWNum][4]
	SetMissionData(sceneId, selfId, MWSD_QIANNENG,QNNum)
end
function x900019_ComputeAllTiLi(sceneId,selfId)
	local QYNum = GetMissionData(sceneId, selfId, MWSD_QY_DYNUM)
	local QYDY = GetMissionData(sceneId, selfId, MWSD_QY)--µ¤Ò©Ìí¼Ó
    local AllTili = QYDY * 100
	for i = 1,QYNum do
	    AllTili = AllTili + x900019_g_SD_TILI[i][2]
	end
    SetMissionData(sceneId,selfId,MWSD_TILI,AllTili)
	LuaFnRefreshHumanData(sceneId,selfId)
end
function x900019_RefreshAttarkLayout(sceneId,selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019020807) 
	
	x900019_RefreshClient(sceneId,selfId)
end
function x900019_RefreshTiLiLayout(sceneId,selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2019020805) 
	
	x900019_RefreshClient(sceneId,selfId)
end

function x900019_RefreshClient(sceneId,selfId)
	x900019_RefreshYaoCheng(sceneId,selfId)
	x900019_RefreshRongHeData(sceneId,selfId)
end
function x900019_RefreshRongHeData(sceneId,selfId)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand( sceneId,selfId, 2019020804)
end
function x900019_RefreshYaoCheng(sceneId,selfId)
	--Ë¢ÐÂÒ©³¾ÊýÁ¿
	local YaoChenNum = GetMissionData(sceneId, selfId, MWSD_YAOCHENG)
	if YaoChenNum > 9999999 then
	    YaoChenNum = 9999999
	end
	SetMissionData(sceneId, selfId, MWSD_YAOCHENG,YaoChenNum)
    BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand( sceneId,selfId, 2019020803)
end
function GetMaxNum(Num)
	if Num >= 15 and Num < 21 then
		return 1
	elseif Num >= 21 and Num < 28 then
		return 3
	elseif Num >= 28 and Num < 36 then
		return 5
	elseif Num >= 36 and Num <= 45 then
		return 10
	else
        return 0
	end
end

function x900019_MsgBox( sceneId, selfId, str )	
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end