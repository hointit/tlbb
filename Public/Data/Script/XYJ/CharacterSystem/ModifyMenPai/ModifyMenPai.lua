--ÃÅÅÉ×ª»»-Ö÷Âß¼­
--build 2019-8-10 18:09:32 åÐÒ£×Ó
--½Å±¾ºÅ
x900030_g_ScriptId = 900030
x900030_g_MainNPCName = "A TØ"
x900030_g_ItemYiGuDan = {38002553,38002572} --ÒÆ¹Çµ¤
--¹æÔòÁÐ±í
x900030_g_switchMPList = {
  [MP_SHAOLIN] = {MP_WUDANG, MP_EMEI, MP_DALI, MP_GUSU, MP_TANGMEN},
  [MP_MINGJIAO] = {MP_GAIBANG, MP_DALI, MP_XIAOYAO},
  [MP_GAIBANG] = {MP_MINGJIAO, MP_XINGSU, MP_DALI, MP_XIAOYAO, MP_TANGMEN},
  [MP_WUDANG] = {MP_SHAOLIN, MP_EMEI, MP_DALI, MP_TIANSHAN, MP_GUSU, MP_TANGMEN},
  [MP_EMEI] = {MP_SHAOLIN, MP_WUDANG, MP_DALI, MP_TIANSHAN, MP_GUSU, MP_TANGMEN},
  [MP_XINGSU] = {MP_GAIBANG, MP_DALI, MP_XIAOYAO, MP_TANGMEN},
  [MP_DALI] = {MP_SHAOLIN, MP_MINGJIAO, MP_GAIBANG, MP_WUDANG, MP_EMEI, MP_XINGSU, MP_TIANSHAN, MP_XIAOYAO, MP_GUSU, MP_TANGMEN},
  [MP_TIANSHAN] = {MP_WUDANG, MP_EMEI, MP_DALI},
  [MP_XIAOYAO] = {MP_MINGJIAO, MP_GAIBANG, MP_XINGSU, MP_DALI, MP_TANGMEN},
  [MP_GUSU] = {MP_SHAOLIN, MP_WUDANG, MP_EMEI, MP_DALI, MP_TANGMEN },
  [MP_TANGMEN] = {MP_SHAOLIN, MP_GAIBANG, MP_WUDANG, MP_EMEI, MP_XINGSU, MP_DALI, MP_XIAOYAO, MP_GUSU},
  [MP_GUIGU] = {MP_SHAOLIN, MP_MINGJIAO, MP_GAIBANG, MP_WUDANG, MP_EMEI, MP_DALI, MP_XIAOYAO, MP_GUSU, MP_TANGMEN},
  [MP_TAOHUADAO] = {MP_GAIBANG, MP_WUDANG, MP_EMEI,MP_XIAOYAO, MP_GUSU, MP_TANGMEN},
}
--ÃÅÅÉÃû³Æ
x900030_g_MenPaiName = {"Thiªu Lâm","Minh Giáo","Cái Bang","Võ Ðang","Nga Mi","Tinh Túc","Thiên Long","Thiên S½n","Tiêu Dao","NULL","Mµ Dung","Ðß¶ng Môn","QuÖ C¯c","Ðào Hoa Ðäo"}
--ÃÅÅÉÖ÷ÊôÐÔ
x900030_g_MenPaiMainAttr = {"Huy«n","Höa","Ðµc","Huy«n","Bång","Ðµc","Höa","Bång","Höa","NULL","Huy«n","Ðµc","Huy«n","Bång"}
x900030_g_XinFaData = {
		[0] = {1,2,3,4,5,6,55,72},
		[1] = {7,8,9,10,11,12,56,73},
		[2] = {13,14,15,16,17,18,57,74},
		[3] = {19,20,21,22,23,24,58,75},
		[4] = {25,26,27,28,29,30,59,76},
		[5] = {31,32,33,34,35,36,60,77},
		[6] = {37,38,39,40,41,42,61,78},
		[7] = {43,44,45,46,47,48,62,79},
		[8] = {49,50,51,52,53,54,63,80},
		[9] = {0,0,0,0,0,0,0,0},
	    [10] = {64,65,66,67,68,69,70,71},
        [11] = {81,82,83,84,85,86,87,88},
		[12] = {89,90,91,92,93,94,95,96},--ÐÂÔö¹í¹È
		[13] = {97,98,99,100,101,102,103,104}, -- ÐÂÔöÌÒ»¨µº
    }
--**********************************
-- ÃÅÅÉ³£×¤BUFFÇåÀí [BUG 10]
--**********************************
function x900030_CleanMenPaiBuff(sceneId,selfId)
        for i = 200,32767 do
		    if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId,i ) == 1 then
			   LuaFnCancelSpecificImpact(sceneId,selfId,i)
			end
		end

       AddSkill( sceneId, selfId, 2 )
	   AddSkill( sceneId, selfId, 147 )
	   AddSkill( sceneId, selfId, 148 )
	   AddSkill( sceneId, selfId, 0 )
	   AddSkill( sceneId, selfId, 1 )
	   AddSkill( sceneId, selfId, 21 )
	   AddSkill( sceneId, selfId, 22 )
	   AddSkill( sceneId, selfId, 34 )
	   AddSkill( sceneId, selfId, 35 )
	   AddSkill( sceneId, selfId, 104 )
	   AddSkill( sceneId, selfId, 105 )
	   AddSkill( sceneId, selfId, 106 )
	   AddSkill( sceneId, selfId, 107 )
	   AddSkill( sceneId, selfId, 108 )
	   AddSkill( sceneId, selfId, 109 )
	   AddSkill( sceneId, selfId, 110 )
	   AddSkill( sceneId, selfId, 111 )
	   AddSkill( sceneId, selfId, 112 )
	   AddSkill( sceneId, selfId, 113 )
	   AddSkill( sceneId, selfId, 114 )
	   AddSkill( sceneId, selfId, 115 )
	   AddSkill( sceneId, selfId, 116 )

end 
--**********************************
-- ÃÅÅÉ×ª»»·´»Ú
--**********************************
function x900030_OnRegretCheck(sceneId,selfId,targetId)
	local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	local nLastTime = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_TIME);
	if nCurrentTime > nLastTime then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_65}" )
		return
	end
	local nNotifyMsg = "#{MPZH_180719_68}"
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 6)
		UICommand_AddInt( sceneId, targetId)
		UICommand_AddInt( sceneId, GetMenPai(sceneId,selfId))
		UICommand_AddString( sceneId, nNotifyMsg)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 2115)
end
--**********************************
-- ÃÅÅÉ×ª»»Ìá½»
--**********************************
function x900030_OnContinueCheck(sceneId,selfId,targetId,nMenPaiID)
	if targetId == nil or nMenPaiID == nil then
		return
	end
	if GetName(sceneId,targetId) ~= x900030_g_MainNPCName then
		return
	end
	--¹í¹ÈÃÅÅÉ±£»¤
	if nMenPaiID == 12 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_129}" )
		return
	end
	--Ê±¼ä¼ì²â byÒ×Çà×¢ÊÍ
	-- local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	-- local nLastTime = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_TIME);
	-- if nCurrentTime < nLastTime then
		-- x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_36}" )
		-- return
	-- end
	--µÈ¼¶
	if GetLevel(sceneId,selfId) < 90 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_38}" )
		return
	end
	--×î¸ßÀúÊ·ÆÀ·Ö
	local nHisGrade = GetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE_HISTORY);
	if nHisGrade < 200000 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_40}" )
		return
	end
	--Ê¦ÃÅÈÎÎñ¼ì²â
	
	local nMenPai = GetMenPai(sceneId,selfId)
	if nMenPai == nil or  nMenPai == -1 or nMenPai == 9 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_83}" )
		return
	end
	
	if IsHaveMission(sceneId,selfId,MENPAI_SHIMEN_MISID[nMenPai]) > 0 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_46}" )
		return
	end
	
	--ÆäËûÈÎÎñ¼ì²â
	--¼ì²â¶ÓÎé
	if LuaFnHasTeam(sceneId,selfId) == 1 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_85}" )
		return
	end
	
	--¼ì²â³ËÆï
	if LuaFnIsModelOrMount( sceneId, selfId ) == 1 then --ÊÇ²»ÊÇ±äÉí
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_87}" )
		return 
	end
	
	--¼ì²âÒÆ¹Çµ¤
	if LuaFnMtl_GetCostNum(sceneId,selfId,x900030_g_ItemYiGuDan[1],x900030_g_ItemYiGuDan[2]) < 1 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_99}" )
		return
	end

	--ÐÂÃÅÅÉµÄºÏ·¨ÐÔ¼ì²â
	local nIsIllgial = 0;
	for i = 1,getn(x900030_g_switchMPList[nMenPai]) do
		if x900030_g_switchMPList[nMenPai][i] == nMenPaiID then
			nIsIllgial = 1;
			break;
		end
	end

	if nIsIllgial == 0 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_109}" )
		return 
	end
	--¿Í»§¶ËÌáÐÑ-µÚÒ»´ÎÈ·ÈÏ
	local nNewMenpaiName = x900030_g_MenPaiName[nMenPaiID + 1]
	if nNewMenpaiName == nil then
		return
	end
	
	local nNotifyMsg = "#cfff263    BÕn mu¯n chuy¬n nh§p môn phái là:#G"..nNewMenpaiName.."#{MPZH_180719_107}"
--	for i = 0,5 do
--		nNotifyMsg = nNotifyMsg.."#{MPZH_180719_11"..tostring(3 + i).."}#r"
--	end
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 44)
		UICommand_AddInt( sceneId, targetId)
		UICommand_AddInt( sceneId, nMenPaiID)
		UICommand_AddString( sceneId, nNotifyMsg)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 2115)
end
--**********************************
-- ·´»ÚÃÅÅÉµÚ¶þ´ÎÈ·ÈÏ
--**********************************
function x900030_OnRegretContinueSwitch(sceneId,selfId,targetId)
	if GetName(sceneId,targetId) ~= x900030_g_MainNPCName then
		return
	end
	local nMenPaiID = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_OLDID)
	local nNewMenpaiName = x900030_g_MenPaiName[nMenPaiID + 1]
	if nNewMenpaiName == nil then
		return
	end
	local nNewMenpaiAttr = x900030_g_MenPaiMainAttr[nMenPaiID + 1]
	if nNewMenpaiAttr == nil then
		return
	end
	local nIceAttr = GetHumanAttr(sceneId, selfId, 3)
	local nFireAttr = GetHumanAttr(sceneId, selfId, 4)
	local nLightAttr = GetHumanAttr(sceneId, selfId, 5)
	local nPosionAttr = GetHumanAttr(sceneId, selfId, 6)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 8)
		UICommand_AddInt( sceneId, targetId)
		UICommand_AddInt( sceneId, GetMenPai(sceneId,selfId))
		UICommand_AddInt( sceneId, nMenPaiID)--newmenpai
		
		UICommand_AddInt( sceneId, nIceAttr)--ice
		UICommand_AddInt( sceneId, nFireAttr)--fire
		UICommand_AddInt( sceneId, nLightAttr)--light
		UICommand_AddInt( sceneId, nPosionAttr)--posion
		
		UICommand_AddString( sceneId, "#GVui lòng bÕn làm lÕi cu¯i cùng xác nh§n")--bot str
		UICommand_AddString( sceneId, "#cfff263BÕn mu¯n chuy¬n nh§p môn phái là"..nNewMenpaiName.."thuµc tính chü là:"..nNewMenpaiAttr)--img str
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 2115)
end
--**********************************
-- ·´»ÚÃÅÅÉ×îÖÕÈ·ÈÏ
--**********************************
function x900030_OnFinalConfirmRegret(sceneId,selfId,targetId)
	if GetName(sceneId,targetId) ~= x900030_g_MainNPCName then
		return
	end
	local nMenPaiID = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_OLDID);
	if nMenPaiID == GetMenPai(sceneId,selfId) or nMenPaiID == 9 then
		x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_65}" )
		return
	end
	SetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_OLDID,9)
	local nNewMenpaiName = x900030_g_MenPaiName[nMenPaiID + 1]
	if nNewMenpaiName == nil then
		return
	end
	--¿ªÊ¼ÃÅÅÉ×ª»»
	LuaFnWashPoints(sceneId,selfId);
	--¾ÉÐÄ·¨Êý¾Ý
	local nOldMenpai = GetMenPai(sceneId,selfId)
	local XinFaLevel = {}
	for i = 1,8 do
        if HaveXinFa(sceneId,selfId,x900030_g_XinFaData[nOldMenpai][i]) > 0 then
            XinFaLevel[i] = LuaFnGetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nOldMenpai][i])
		else
			if i < 7 then
                XinFaLevel[i] = 1
            else
                XinFaLevel[i] = 0
            end
        end
	end
	-- ×ª»»ÃÅÅÉÇ°Çå³ýËùÓÐÉíÉÏBUFF --[bug 10]¸ü»»buffÇåÀí´úÂë
	--for i =1 ,50000 do 
	--	if  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then 
	--		x666889_tips(sceneId, selfId, i)
	--		LuaFnCancelSpecificImpact(sceneId, selfId, i)
	--	end
	--end

	LuaFnJoinMenpai(sceneId, selfId, selfId, nMenPaiID)
	--ÐÂÐÄ·¨Êý¾Ý
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][1],XinFaLevel[1])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][2],XinFaLevel[2])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][3],XinFaLevel[3])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][4],XinFaLevel[4])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][5],XinFaLevel[5])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][6],XinFaLevel[6])
    if XinFaLevel[7] >= 1 then
	    LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][7],XinFaLevel[7])
    end
    if XinFaLevel[8] >= 1 then
	    LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][8],XinFaLevel[8])
    end
	x900030_CleanMenPaiBuff(sceneId,selfId)--[bug 10] ÇåÀíbuff
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x900030_NotifyTip( sceneId, selfId, "BÕn ðã ðem môn phái chuy¬n ð±i tr· lÕi"..nNewMenpaiName.."!" )
	--·¢ËÍÓÊ¼þ
	LuaFnSendSystemMail( sceneId, GetName( sceneId, selfId ), "    BÕn ðã thành công quay lÕi#G"..nNewMenpaiName.."#WMôn hÕ, sß môn hi v÷ng có các hÕ." )
	LuaFnAskRefreshHumanObject(sceneId,selfId,"#cfff263Ð±i m¾i xác nh§n","#cfff263BÕn ðã ðem môn phái chuy¬n ð±i tr· lÕi"..nNewMenpaiName.."!#r    Vui lòng bÕn tÑc thì mµt l¥n næa ð±i m¾i dæ li®u  cüa bÕn, ð¬ tránh mi­n dæ li®u ð±i m¾i tr­ làm cho v¤n ð«.#r nh¤p chuµt xác nh§n, s¨ là bÕn mµt l¥n næa vào lÕi trß¶ng cänh.")
end
--**********************************
-- ×ª»»ÃÅÅÉ×îÖÕÈ·ÈÏ
--**********************************
function x900030_OnFinalConfirmSwitch(sceneId,selfId,targetId,nMenPaiID)
	if GetName(sceneId,targetId) ~= x900030_g_MainNPCName then
		return
	end
	local nNewMenpaiName = x900030_g_MenPaiName[nMenPaiID + 1]
	if nNewMenpaiName == nil then
		return
	end
	--Ê±¼ä¼ì²â byÒ×Çà×¢ÊÍ
	-- local nCurrentTime = tonumber(date("%Y%m%d",GetGameTime(sceneId,selfId)))
	-- local nLastTime = GetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_TIME);
	-- if nCurrentTime < nLastTime then
		-- x900030_NotifyTip( sceneId, selfId, "#{MPZH_180719_36}" )
		-- return
	-- end
	--±£´æ¾ÉÃÅÅÉ±àºÅ
	local nNowMenPai = GetMenPai(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_OLDID,nNowMenPai)
	--Ê±¼ä¸ü¸Ä
	local nTime = LuaFnDayTime2DateTime(sceneId,selfId,getNewDate(sceneId,GetDayTime(),2))
	
	--ÒÆ¹Çµ¤´¦Àí
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,1,x900030_g_ItemYiGuDan[1],x900030_g_ItemYiGuDan[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	--¿ªÊ¼ÃÅÅÉ×ª»»
	LuaFnWashPoints(sceneId,selfId);
	SetMissionDataEx(sceneId,selfId,MD_LAST_MODIFYMENPAI_TIME,nTime)--[bug 10] ÒÆ¶¯µ½ÕâÀï·ÀÖ¹¿Û³ýÊ§°Ü »¹ÊÇÌáÊ¾ÒÑ¾­×ª»»ÐèµÈ´ý7Ìì
	--¾ÉÐÄ·¨Êý¾Ý
	local XinFaLevel = {}
	for i = 1,8 do
        if HaveXinFa(sceneId,selfId,x900030_g_XinFaData[nNowMenPai][i]) > 0 then
            XinFaLevel[i] = LuaFnGetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nNowMenPai][i])
		else
			if i < 7 then
                XinFaLevel[i] = 1
            else
                XinFaLevel[i] = 0
            end
        end
	end
	--[BUG 10]·ÏÆúÆôÓÃÐÂ´úÂë
	-- ×ª»»ÃÅÅÉÇ°Çå³ýËùÓÐÉíÉÏBUFF
	--for i =1 ,50000 do 
	--	if  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then 
	--		x666889_tips(sceneId, selfId, i)
	--		LuaFnCancelSpecificImpact(sceneId, selfId, i)
	--	end
	--end

	LuaFnJoinMenpai(sceneId, selfId, selfId, nMenPaiID);
	--ÐÂÐÄ·¨Êý¾Ý
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][1],XinFaLevel[1])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][2],XinFaLevel[2])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][3],XinFaLevel[3])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][4],XinFaLevel[4])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][5],XinFaLevel[5])
	LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][6],XinFaLevel[6])
    if XinFaLevel[7] >= 1 then
	    LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][7],XinFaLevel[7])
    end
    if XinFaLevel[8] >= 1 then
	    LuaFnSetXinFaLevel(sceneId,selfId,x900030_g_XinFaData[nMenPaiID][8],XinFaLevel[8])
    end
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	x900030_NotifyTip( sceneId, selfId, "BÕn ðã ðem môn phái chuy¬n ð±i là"..nNewMenpaiName.."!" )
	x900030_CleanMenPaiBuff(sceneId,selfId)--ÇåÀíbuff
	CallScriptFunction(999994,"ActionSkill",sceneId,selfId)--ÊôÐÔ½áËã
	--·¢ËÍÓÊ¼þ
	LuaFnSendSystemMail( sceneId, GetName( sceneId, selfId ), "    Chúc m×ng thiªu hi®p ðã thành công chuy¬n nh§p#G"..nNewMenpaiName.."#WMôn hÕ!#{MPZH_180719_61}" )
	LuaFnAskRefreshHumanObject(sceneId,selfId,"#cfff263Ð±i m¾i xác nh§n","#cfff263bÕn ðã ðem môn phái chuy¬n ð±i ðªn"..nNewMenpaiName.."!#r    Vui lòng bÕn tÑc thì mµt l¥n næa ð±i m¾i dæ li®u  cüa bÕn, ð¬ tránh mi­n dæ li®u ð±i m¾i tr­ làm cho v¤n ð«.#r nh¤p chuµt xác nh§n, s¨ là bÕn mµt l¥n næa vào lÕi trß¶ng cänh.")
end
--**********************************
-- µÚÒ»´Î×ª»»È·ÈÏ
--**********************************
function x900030_OnConfirmSwitch(sceneId,selfId,targetId,nMenPaiID)
	if GetName(sceneId,targetId) ~= x900030_g_MainNPCName then
		return
	end
	local nNewMenpaiName = x900030_g_MenPaiName[nMenPaiID + 1]
	if nNewMenpaiName == nil then
		return
	end
	local nNewMenpaiAttr = x900030_g_MenPaiMainAttr[nMenPaiID + 1]
	if nNewMenpaiAttr == nil then
		return
	end
	
	local nIceAttr = GetHumanAttr(sceneId, selfId, 3)
	local nFireAttr = GetHumanAttr(sceneId, selfId, 4)
	local nLightAttr = GetHumanAttr(sceneId, selfId, 5)
	local nPosionAttr = GetHumanAttr(sceneId, selfId, 6)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, 77)
		UICommand_AddInt( sceneId, targetId)
		UICommand_AddInt( sceneId, GetMenPai(sceneId,selfId))
		UICommand_AddInt( sceneId, nMenPaiID)--newmenpai
		
		UICommand_AddInt( sceneId, nIceAttr)--ice
		UICommand_AddInt( sceneId, nFireAttr)--fire
		UICommand_AddInt( sceneId, nLightAttr)--light
		UICommand_AddInt( sceneId, nPosionAttr)--posion
		
		UICommand_AddString( sceneId, "#GVui lòng bÕn làm lÕi cu¯i cùng xác nh§n")--bot str
		UICommand_AddString( sceneId, "#cfff263BÕn mu¯n chuy¬n nh§p môn phái là"..nNewMenpaiName.."thuµc tính chü là:"..nNewMenpaiAttr)--img str
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 2115)
end
--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x900030_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end