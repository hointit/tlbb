--created by WTT 2009.3.2

--ÊÂ¼ş£ºv§n chuy¬n ğªn Thánh Thú S½n

--½Å±¾ºÅ
x400963_g_ScriptId = 400963

--ÈÎÎñÎÄ±¾ÃèÊö
x400963_g_MissionName="#{QSSS_090302_1}"		-- È¥Ê¥ÊŞÉ½
x400963_g_MissionInfo="#{QSSS_090302_1}"  		-- ÈÎÎñÃèÊö
x400963_g_MissionTarget="#{QSSS_090302_1}"		-- ÈÎÎñÄ¿±ê
x400963_g_ContinueInfo="#{QSSS_090302_1}"			-- Î´Íê³ÉÈÎÎñµÄnpc¶Ô»°
x400963_g_MissionComplete="#{QSSS_090302_1}"	-- Íê³ÉÈÎÎñnpcËµ»°µÄ»°

--**********************************
--Èë¿Úº¯Êı
--**********************************
function x400963_OnDefaultEvent( sceneId, selfId, targetId )	--µã»÷¸ÃÈÎÎñºóÖ´ĞĞ´Ë½Å±¾
	
	-- ¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓĞ¡°ÒøÆ±¡±Õâ¸ö¶«Î÷£¬ÓĞ¾Í²»ÄÜÊ¹ÓÃÕâÀïµÄ¹¦ÄÜ
	if GetItemCount(sceneId, selfId, 40002000) >= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, "  Trên ngß¶i các hÕ có ngân phiªu, ğang chÕy thß½ng! Ta không th¬ giúp các hÕ." )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
  
	--äîÔËÏà¹Ø
	if GetTeamId(sceneId,selfId)>=0 and 
		IsTeamFollow(sceneId, selfId)==1 and
		LuaFnIsTeamLeader(sceneId,selfId)==1 then
		num=LuaFnGetFollowedMembersCount( sceneId, selfId)
		local mems = {}
		for	i=0,num-1 do
			mems[i] = GetFollowedMember(sceneId, selfId, i)
			if mems[i] == -1 then
				return
			end
			if IsHaveMission(sceneId,mems[i],4021) > 0 then
				BeginEvent( sceneId )
					AddText( sceneId, "  Trong ğµi ngû các hÕ có ngß¶i có tào v§n chÑa hàng trong ngß¶i, chúng ta trÕm d¸ch không th¬ cho ngß½i cung c¤p v§n chuy¬n d¸ch vø." )
				EndEvent( sceneId )
				DispatchEventList( sceneId, selfId, targetId )
				return
			end
		end
	end
  
	if IsHaveMission(sceneId,selfId,4021) > 0 then
		BeginEvent( sceneId )
			AddText( sceneId, "  Các hÕ có tào v§n chÑa hàng trong ngß¶i, chúng ta trÕm d¸ch không th¬ cho ngß½i cung c¤p v§n chuy¬n d¸ch vø." )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
		return
	end
	
	-- ÒÔÉÏ¼ì²â¾ùÍ¨¹ı	
	BeginUICommand(sceneId)
			UICommand_AddInt(sceneId, x400963_g_ScriptId);			
			UICommand_AddInt(sceneId, targetId);
			UICommand_AddString(sceneId, "GotoShengShouShan");
			UICommand_AddString(sceneId, "#{QSSS_090302_2}");		-- ¡°Ê¥ÊŞÉ½Îª²»¼ÓÉ±Æø³¡¾°£¬Çë×¢Òâ°²È«.ÄãÈ·ÈÏÒª½øÈëÂğ£¿¡±
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 24)
	
end

--**********************************
--ÁĞ¾ÙÊÂ¼ş
--**********************************
function x400963_OnEnumerate( sceneId, selfId, targetId )
	
	AddNumText(sceneId,x400963_g_ScriptId,x400963_g_MissionName, 9, 1)	
	
end

--**********************************
--´«ËÍÖÁÊ¥ÊŞÉ½
--**********************************
function x400963_GotoShengShouShan( sceneId, selfId, targetId )

	CallScriptFunction((400900), "TransferFuncFromNpc", sceneId, selfId, 158, 233, 225, 21 );
	return
	
end
