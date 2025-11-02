--½ÇÉ«¸üÃû

--½Å±¾ºÅ
x808008_g_ScriptId	= 808008

--²Ù×÷¼¯
x808008_g_Key				=
{
	["ChgU"]					= 100,	--Ta mu¯n ð±i tên
	["ChgU_Y"]				= 101,	--Ta mu¯n ð±i tên£¬È·ÈÏ
	["TitP"]					= 110,	--Ta mu¯n ð±i m¾i sß ð° danh hi®u
	["TitP_Y"]				= 111,	--Ta mu¯n ð±i m¾i sß ð° danh hi®u£¬È·ÈÏ
	["TitS"]					= 120,	--Ta mu¯n ð±i m¾i phu thê danh hi®u
	["TitS_Y"]				= 121,	--Ta mu¯n ð±i m¾i phu thê danh hi®u£¬È·ÈÏ
	["TitG"]					= 130,	--ÎÒÒª¸üÐÂ°ï»á³ÆºÅ
	["TitG_Y"]				= 131,	--ÎÒÒª¸üÐÂ°ï»á³ÆºÅ£¬È·ÈÏ
}

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x808008_OnDefaultEvent( sceneId, selfId, targetId )

	--ÊÇ·ñ´¦ÓÚÎÞ·¨Ö´ÐÐÂß¼­µÄ×´Ì¬
	if LuaFnIsCanDoScriptLogic( sceneId, selfId ) ~= 1 then
		return 0
	end
	
	local	key	= GetNumText()
	if key == x808008_g_Key["ChgU"] then
		BeginEvent( sceneId )
			AddText( sceneId, "#{ChangeName_ChgU}" )
			AddNumText( sceneId, x808008_g_ScriptId, "Xác nh§n", 6, x808008_g_Key["ChgU_Y"] )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif key == x808008_g_Key["TitP"] then
		BeginEvent( sceneId )
			AddText( sceneId, "#{ChangeName_TitP}" )
			AddNumText( sceneId, x808008_g_ScriptId, "Xác nh§n", 6, x808008_g_Key["TitP_Y"] )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif key == x808008_g_Key["TitS"] then
		BeginEvent( sceneId )
			AddText( sceneId, "#{ChangeName_TitS}" )
			AddNumText( sceneId, x808008_g_ScriptId, "Xác nh§n", 6, x808008_g_Key["TitS_Y"] )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	--dengxx
	elseif key == x808008_g_Key["TitG"] then
		BeginEvent( sceneId )
			AddText( sceneId, "#{BHJW_090217_1}" )
			AddNumText( sceneId, x808008_g_ScriptId, "Xác nh§n", 6, x808008_g_Key["TitG_Y"] )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	------	
	elseif key == x808008_g_Key["ChgU_Y"] then
		if x808008_IsCanChangeUserName( sceneId, selfId ) == 1 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 5423 )
		end
	elseif key == x808008_g_Key["TitP_Y"] then
		x808008_OnRefreshPrenticeTitle( sceneId, selfId, targetId )
	elseif key == x808008_g_Key["TitS_Y"] then
		x808008_OnRefreshSpouseTitle( sceneId, selfId, targetId )
 --dengxx
  elseif key == x808008_g_Key["TitG_Y"] then
		x808008_OnRefreshGuildContriTitle( sceneId, selfId, targetId )	
	------
	end
	
end

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x808008_OnEnumerate( sceneId, selfId, targetId )
	
	AddNumText( sceneId, x808008_g_ScriptId, "Ta mu¯n ð±i tên", 6, x808008_g_Key["ChgU"] )
	AddNumText( sceneId, x808008_g_ScriptId, "Ta mu¯n ð±i m¾i sß ð° danh hi®u", 6, x808008_g_Key["TitP"] )
	AddNumText( sceneId, x808008_g_ScriptId, "Ta mu¯n ð±i m¾i phu thê danh hi®u", 6, x808008_g_Key["TitS"] )
  AddNumText( sceneId, x808008_g_ScriptId, "#{CHANGENAME_JW}", 6, x808008_g_Key["TitG"] )
end

--**********************************
--¸üÐÂÅäÅ¼³ÆºÅ
--**********************************
function x808008_OnRefreshSpouseTitle( sceneId, selfId, targetId )

	if LuaFnIsMarried( sceneId, selfId ) == 0 then
		x808008_MsgBox( sceneId, selfId, "bÕn vçn chßa có kªt hôn" )
		return
	end
	
--local	UserTitle	= LuaFnGetSpouseTitle( sceneId, selfId )
--local	i, _			= strfind( UserTitle, "*" )
--if i == nil then
--	x808008_MsgBox( sceneId, selfId, "Äú²»·ûºÏ³ÆºÅ¸üÐÂÌõ¼þ" )
--	return
--end
	
	if LuaFnHasTeam( sceneId, selfId ) == 0 then
		x808008_MsgBox( sceneId, selfId, "BÕn c¥n cùng v¾i ð°ng ðµi cùng nhau t± ðµi tiªn ðªn" )
		return
	end
	
	if LuaFnGetTeamSize( sceneId, selfId ) ~= 2 then
		x808008_MsgBox( sceneId, selfId, "ðµi ngû c¥n phäi do phu thê hai ngß¶i tÕo thành." )
		return
	end
	
	if GetNearTeamCount( sceneId, selfId ) ~= 2 then
		x808008_MsgBox( sceneId, selfId, "ð°ng ðµi cüa bÕn không · g¥n" )
		return
	end

	local	ObjID0		= GetNearTeamMember( sceneId, selfId, 0 )
	local	ObjID1		= GetNearTeamMember( sceneId, selfId, 1 )
	local	SelfGUID	= LuaFnObjId2Guid( sceneId, ObjID0 )
	local	SpouGUID	= LuaFnGetSpouseGUID( sceneId, ObjID1 )
	if LuaFnIsMarried( sceneId, ObjID0 ) == 0 or
		LuaFnIsMarried( sceneId, ObjID1 ) == 0 or
		SelfGUID ~= SpouGUID then
		x808008_MsgBox( sceneId, selfId, "Häo hæu cüa bÕn không có trong ðµi ngû" )
		return
	end

	local	Name0			= GetName( sceneId, ObjID0 )
	local	Name1			= GetName( sceneId, ObjID1 )
	if LuaFnGetSex( sceneId, ObjID0 ) == 0 then
		LuaFnAwardSpouseTitle( sceneId, ObjID1, Name0 .. "Phu Quân" )
	else
		LuaFnAwardSpouseTitle( sceneId, ObjID1, Name0 .. "Nß½ng TØ" )
	end
	DispatchAllTitle( sceneId, ObjID1 )

	if LuaFnGetSex( sceneId, ObjID1 ) == 0 then
		LuaFnAwardSpouseTitle( sceneId, ObjID0, Name1 .. "Phu Quân" )
	else
		LuaFnAwardSpouseTitle( sceneId, ObjID0, Name1 .. "Nß½ng TØ" )
	end
	DispatchAllTitle( sceneId, ObjID0 )
	
	BeginEvent( sceneId )
		AddText( sceneId, "  chúc m×ng bÕn, danh hi®u phu thê cüa bÕn ðã ð±i m¾i!" )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )

end

--**********************************
--¸üÐÂÍ½µÜ³ÆºÅ
--**********************************
function x808008_OnRefreshPrenticeTitle( sceneId, selfId, targetId )

	if LuaFnHaveMaster( sceneId, selfId ) == 0 then
		x808008_MsgBox( sceneId, selfId, "BÕn vçn chßa có sß phø" )
		return
	end
	
--local	UserTitle	= LuaFnGetShiTuTitle( sceneId, selfId )
--local	i, _			= strfind( UserTitle, "*" )
--if i == nil then
--	x808008_MsgBox( sceneId, selfId, "Äú²»·ûºÏ³ÆºÅ¸üÐÂÌõ¼þ" )
--	return
--end
	
	if LuaFnHasTeam( sceneId, selfId ) == 0 then
		x808008_MsgBox( sceneId, selfId, "BÕn c¥n cùng v¾i sß phø cùng nhau t± ðµi tiªn ðªn" )
		return
	end
	
	if LuaFnGetTeamSize( sceneId, selfId ) ~= 2 then
		x808008_MsgBox( sceneId, selfId, "ðµi ngû c¥n phäi do sß ð° hai ngß¶i tÕo thành" )
		return
	end
	
	if GetNearTeamCount( sceneId, selfId ) ~= 2 then
		x808008_MsgBox( sceneId, selfId, "sß phø cüa bÕn không · g¥n" )
		return
	end

	local	ObjID0		= GetNearTeamMember( sceneId, selfId, 0 )
	local	ObjID1		= GetNearTeamMember( sceneId, selfId, 1 )
	local	ObjIDM
	if LuaFnIsMaster( sceneId, selfId, ObjID0 ) == 1 then
		ObjIDM				= ObjID0
	elseif LuaFnIsMaster( sceneId, selfId, ObjID1 ) == 1 then
		ObjIDM				= ObjID1
	else
		x808008_MsgBox( sceneId, selfId, "sß phø cüa bÕn không · trong ðµi ngû" )
		return
	end
	
	local	NameM			= GetName( sceneId, ObjIDM )
	AwardShiTuTitle( sceneId, selfId, NameM .. "Ð® tØ cüa" )
	DispatchAllTitle( sceneId, selfId )
	
	BeginEvent( sceneId )
		AddText( sceneId, "  chúc m×ng bÕn, sß ð° danh hi®u cüa bÕn ðã ð±i m¾i" )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )

end

--*********************************
--¸üÐÂ°ï»á¾ôÎ»³ÆºÅ dengxx
--*********************************
function x808008_OnRefreshGuildContriTitle( sceneId, selfId, targetId )
  
  --ÊÇ·ñ´¦ÓÚÎÞ·¨Ö´ÐÐÂß¼­µÄ×´Ì¬
	if LuaFnIsCanDoScriptLogic( sceneId, selfId ) ~= 1 then
		return 0
	end
  
  --ÊÇ·ñ¼ÓÈëÁË°ï»á
  if GetGuildLevel( sceneId, selfId ) < 0 then
		x808008_MsgBox( sceneId, selfId, "#{BHJW_090217_2}" )
		return 0
	end
	
	--ÒÆÃñ°ï»áÃ»¸ÄÃû£¬²»ÄÜ¸üÐÂ¾ôÎ»³ÆºÅ
	local	GuildName	= LuaFnGetGuildName( sceneId, selfId )
	local	i, _ = strfind( GuildName, "*" )
	if i ~= nil then
		x808008_MsgBox( sceneId, selfId, "#{BHJW_090217_3}" )
		return 0
	end
	
	--ÊÇ·ñÓÐ°ï»á¾ôÎ»³ÆºÅ
	local currGuildContriTitle = GetGuildContriTitle(sceneId, selfId);
	if currGuildContriTitle == "" then
		x808008_MsgBox( sceneId, selfId, "#{BHJW_090217_4}" )
		return 0
	end
	
	local i,_ = strfind(currGuildContriTitle,GuildName)
	
	--¾ôÎ»³ÆºÅÊÇ·ñÕýÈ·£º²»ÓÃ¸Ä»òÕßÒÑ¾­¸Ä¹ýÁË
	if i ~= nil then 
	  x808008_MsgBox( sceneId, selfId, "#{BHJW_090217_5}" )
		return 0
	else
	--¸üÐÂ°ï»á¾ôÎ»³ÆºÅ
	  local i,_ = strfind(currGuildContriTitle,"¡ï")
	  local str = strsub(currGuildContriTitle,i)
	  local newGuildContriTitle = GuildName..str
	  AwardGuildContriTitle( sceneId, selfId, newGuildContriTitle)
		DispatchAllTitle( sceneId, selfId )
		
		BeginEvent( sceneId )
		  AddText( sceneId, "#{BHJW_090217_6}" )
	  EndEvent( sceneId )
	  DispatchEventList( sceneId, selfId, targetId )		
	end
	
end

--**********************************
--ÊÇ·ñÓÐ×Ê¸ñÉêÇë½ÇÉ«¸üÃû
--**********************************
function x808008_IsCanChangeUserName( sceneId, selfId )

	--ÊÇ·ñ´¦ÓÚÎÞ·¨Ö´ÐÐÂß¼­µÄ×´Ì¬
	if LuaFnIsCanDoScriptLogic( sceneId, selfId ) ~= 1 then
		return 0
	end
	--ÒòÎªÎÒÃÇ²»ºÏÇø×ÔÈ»²»¿ÉÄÜ³öÏÖÒÆÃñ£¬ÔÝÊ±¾Í×¢ÊÍµô´úÂë byÒ×Çà 
	--local	UserName	= GetName( sceneId, selfId )
	--local	i, _			= strfind( UserName, "@" )
	--if i ~= nil then
		--x808008_MsgBox( sceneId, selfId, "Äú²»ÊÇÒÆÃñÍæ¼Ò£¬»òÕßÄúÒÑ¾­ÐÞ¸Ä¹ýÃû×ÖÁË" )
		--return 0
	--end
	--return 1
	
	--Í¬Ê±½â¾öËæÒâ¸ÄÃûµÄ[´úºÅ BUG 9 ÎÄµµ]
	--ÐÂÔö¸ÄÃû¿¨¹¦ÄÜ 2021-1-4 21:50:19 byÒ×Çà 
	if LuaFnGetAvailableItemCount(sceneId, selfId, 30008105) >= 1 then
		return 1
	end
    x808008_MsgBox( sceneId, selfId, "BÕn không phäi di dân ngß¶i ch½i, h½n næa trong b÷c cûng không có thë ð±i tên, không th¬ hoàn thành ð±i tên! Vui lòng ðªn cØa ti®m knb ð¬ mua." )	
	return 0
	
	

end

--**********************************
--½ÇÉ«ÉêÇë¸üÃûÇ°Ìõ¼þ¼ì²é
--**********************************
function x808008_CallBackChangeUserNameBefore( sceneId, selfId )

	if x808008_IsCanChangeUserName( sceneId, selfId ) == 0 then
		return 0
	end
	
	return 1

end

--**********************************
--½ÇÉ«ÉêÇë¸üÃûºó½á¹û·µ»Ø
--**********************************
function x808008_CallBackChangeUserNameAfter( sceneId, selfId, nRetType )

	--ÊÇ·ñ´¦ÓÚÎÞ·¨Ö´ÐÐÂß¼­µÄ×´Ì¬
	if LuaFnIsCanDoScriptLogic( sceneId, selfId ) ~= 1 then
		return 0
	end

	--¸üÃûÏûÏ¢·µ»ØÀàÐÍ
	--enum	CHANGE_NAME_RESULT
	--{
	--	CHGNAME_RE_OK					= 0 ,	// ¸üÃû³É¹¦
	--	CHGNAME_RE_ERROR ,					// ¸üÃûÊ§°Ü
	--	CHGNAME_RE_DBBUSY ,					// DBÑ¹Á¦¹ý´ó£¬ÇëÖØÐÂ³¢ÊÔ
	--	CHGNAME_RE_NAMEERROR ,			// ²»¿É½ÓÊÜµÄÐÂÃû³Æ
	--	CHGNAME_RE_REPEATED ,				// Ãû³ÆÖØ¸´
	--};
	if nRetType == 1 then
		x808008_MsgBox( sceneId, selfId, "Ð±i tên th¤t bÕi" )
	elseif nRetType == 2 then
		x808008_MsgBox( sceneId, selfId, "DB áp lñc quá ðÕi, vui lòng mµt l¥n næa thØ" )
	elseif nRetType == 3 then
		x808008_MsgBox( sceneId, selfId, "không th¬ nh§n tên m¾i" )
	elseif nRetType == 4 then
		x808008_MsgBox( sceneId, selfId, "Tên l£p lÕi" )
	else
		LuaFnDelAvailableItem(sceneId,selfId,30008105,1)
		x808008_MsgBox( sceneId, selfId, "Chúc M×ng BÕn. Ð±i tên thành công!" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0)
	end
	
	return 1

end

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x808008_MsgBox( sceneId, selfId, str )

	if str == nil then
		return
	end

	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )

end
