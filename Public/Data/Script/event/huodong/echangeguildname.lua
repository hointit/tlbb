--°ï»á¸üÃû

--½Å±¾ºÅ
x808009_g_ScriptId	= 808009

x808009_g_Key				=
{
	["ChgG"]					= 200,	--ÎÒÒª¸Ä°ï»áÃû×Ö
	["ChgG_Y"]				= 201,	--ÎÒÒª¸Ä°ï»áÃû×Ö£¬È·ÈÏ
}

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x808009_OnDefaultEvent( sceneId, selfId, targetId )

	--ÊÇ·ñ´¦ÓÚÎÞ·¨Ö´ÐÐÂß¼­µÄ×´Ì¬
	if LuaFnIsCanDoScriptLogic( sceneId, selfId ) ~= 1 then
		return 0
	end
	
	local	key	= GetNumText()
	if key == x808009_g_Key["ChgG"] then
		BeginEvent( sceneId )
			AddText( sceneId, "#{ChangeName_ChgG}" )
			AddNumText( sceneId, x808009_g_ScriptId, "Xác nh§n", 6, x808009_g_Key["ChgG_Y"] )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif key == x808009_g_Key["ChgG_Y"] then
		if x808009_IsCanChangeGuildName( sceneId, selfId ) == 1 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
			EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 5424 )
		end
	end
	
end

--**********************************
--ÊÂ¼þÁÐ±í
--**********************************
function x808009_OnEnumerate( sceneId, selfId, targetId )
	
	AddNumText( sceneId, x808009_g_ScriptId, "Ta mu¯n ð±i tên Bang Hµi", 6, x808009_g_Key["ChgG"] )

end

--**********************************
--ÊÇ·ñÓÐ×Ê¸ñÉêÇë°ï»á¸üÃû
--**********************************
function x808009_IsCanChangeGuildName( sceneId, selfId )

	--ÊÇ·ñ´¦ÓÚÎÞ·¨Ö´ÐÐÂß¼­µÄ×´Ì¬
	if LuaFnIsCanDoScriptLogic( sceneId, selfId ) ~= 1 then
		return 0
	end

	if GetGuildLevel( sceneId, selfId ) < 0 then
		x808009_MsgBox( sceneId, selfId, "BÕn vçn chßa xin Bang Hµi" )
		return 0
	end
	if GetGuildPos( sceneId, selfId ) ~= GUILD_POSITION_CHIEFTAIN then
		x808009_MsgBox( sceneId, selfId, "c¥n Bang Chü m¾i có th¬ chïnh sØa tên Bang Hµi" )
		return 0
	end
	local	GuildName	= LuaFnGetGuildName( sceneId, selfId )
	local	i, _			= strfind( GuildName, "*" )
	if i == nil then
		x808009_MsgBox( sceneId, selfId, "bÕn không phäi là di dân ngß¶i ch½i, ho£c là bÕn ðã chïnh sØa tên r°i" )
		return 0
	end
	
	return 1

end

--**********************************
--°ï»áÉêÇë¸üÃûÇ°Ìõ¼þ¼ì²é
--**********************************
function x808009_CallBackChangeGuildNameBefore( sceneId, selfId )

	if x808009_IsCanChangeGuildName( sceneId, selfId ) == 0 then
		return 0
	end

	return 1

end

--**********************************
--°ï»áÉêÇë¸üÃûºó½á¹û·µ»Ø
--**********************************
function x808009_CallBackChangeGuildNameAfter( sceneId, selfId, nRetType )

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
		x808009_MsgBox( sceneId, selfId, "ð±i tên th¤t bÕi" )
	elseif nRetType == 2 then
		x808009_MsgBox( sceneId, selfId, "DB áp lñc quá ðÕi, vui lòng mµt l¥n næa thØ" )
	elseif nRetType == 3 then
		x808009_MsgBox( sceneId, selfId, "Không th¬ nh§n tên m¾i" )
	elseif nRetType == 4 then
		x808009_MsgBox( sceneId, selfId, "Tên l£p lÕi" )
	else
		x808009_MsgBox( sceneId, selfId, "chúc m×ng bÕn, tên Bang Hµi cüa bÕn chïnh sØa thành công!" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
	return 1

end

--**********************************
--ÐÑÄ¿ÌáÊ¾
--**********************************
function x808009_MsgBox( sceneId, selfId, str )

	if str == nil then
		return
	end

	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )

end
