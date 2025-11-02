--ÈýÉñ»Ã¾³¸±±¾....
--¹þ´ó°Ô¶Ô»°½Å±¾....

--½Å±¾ºÅ
x894001_g_ScriptId = 894001

--¸±±¾Âß¼­½Å±¾ºÅ....
x894001_g_FuBenScriptId = 894000

--**********************************
--ÈÎÎñÈë¿Úº¯Êý....
--**********************************
function x894001_OnDefaultEvent( sceneId, selfId, targetId )

        --RestoreHp( sceneId, selfId ) ------ÂúÑª
        --RestoreMp( sceneId, selfId ) ------ÂúÆø
        --RestoreRage( sceneId, selfId ) ------ÂúÅ­

	BeginEvent(sceneId)
	  local bossId = CallScriptFunction( x894001_g_FuBenScriptId, "FindBOSS", sceneId, "XUANXI_FENGYIN" )
          if bossId >= 0 then
		AddText( sceneId, "    Huy­n cänh ðã thành, tÕi hÕ phøng m®nh lúc này bäo trì huy­n cänh ±n ð¸nh.#r   Huy­n cänh này ch¸u täi tam th¥n thú chi äo giác, thiªu hi®p døc thü #Gngû hành chi bäo #W, không ngÕi trß¾c ðánh bÕi này #RLi®t Häi Huy«n Tích #W, kì bän th¬ có ðóng bång ngàn d£m khä nång, äo giác cûng không có th¬ khinh thß¶ng, vçn vui lòng c¦n th§n kì hàn bång lñc.#r   nªu Ñng phó không ðªn, tÕi hÕ có th¬ chß v¸ #Gv§n chuy¬n tr· v« thành #W, l¤y hµ các v¸ chu toàn." )
		AddNumText( sceneId, x894001_g_ScriptId, "M· thí luy®n", 6, 1 )
          end
		AddNumText( sceneId, x894001_g_ScriptId, "R¶i khöi phó bän", 6, 2 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x894001_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 2 then
           NewWorld(sceneId, selfId,580,286,81)
        return
        end

	--Èç¹ûÕýÔÚ¼¤»îBOSSÔò·µ»Ø....
	if 1 == CallScriptFunction( x894001_g_FuBenScriptId, "IsPMFTimerRunning", sceneId ) then
		return
	end

	--ÊÇ²»ÊÇ¶Ó³¤....
	if GetTeamLeader(sceneId,selfId) ~= selfId then
		BeginEvent(sceneId)
			AddText( sceneId, "#{PMF_20080521_07}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end

	--Èç¹ûÕýÔÚºÍ±ðµÄBOSSÕ½¶·Ôò·µ»Ø....
	local ret, msg = CallScriptFunction( x894001_g_FuBenScriptId, "CheckHaveBOSS", sceneId )
	if 1 == ret then
		BeginEvent(sceneId)
			AddText( sceneId, msg )
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	--¿ªÆôçÎç¿·å¼ÆÊ±Æ÷À´¼¤»î×Ô¼º....
	CallScriptFunction( x894001_g_FuBenScriptId, "OpenPMFTimer", sceneId, 7, x894001_g_ScriptId, -1 ,-1 )

	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)

end

--**********************************
--çÎç¿·å¼ÆÊ±Æ÷µÄOnTimer....
--**********************************
function x894001_OnPMFTimer( sceneId, step, data1, data2 )

	local bossId = CallScriptFunction( x894001_g_FuBenScriptId, "FindBOSS", sceneId, "XUANXI_FENGYIN" )
        if bossId < 0 then
		return    --ÕâÀïÓÃÀ´¶Ô¸¶²Ùµ°Íæ¼Ò
	end

	if 7 == step then
		--É¾³ýNPC....
		CallScriptFunction( x894001_g_FuBenScriptId, "DeleteBOSS", sceneId, "CANGLINGZI_1" )
		CallScriptFunction( x894001_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 5 giây b¡t ð¥u" )
		return
	end

	if 6 == step then
		CallScriptFunction( x894001_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 4 giây b¡t ð¥u" )
		return
	end

	if 5 == step then
		CallScriptFunction( x894001_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 3 giây b¡t ð¥u" )
		return
	end

	if 4 == step then
		CallScriptFunction( x894001_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 2 giây b¡t ð¥u" )
		return
	end

	if 3 == step then
		CallScriptFunction( x894001_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 1 giây b¡t ð¥u" )
		return
	end

	if 2 == step then
		--ÌáÊ¾Õ½¶·¿ªÊ¼....
		CallScriptFunction( x894001_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u b¡t ð¥u" )
		return
	end

	if 1 == step then
		CallScriptFunction( x894001_g_FuBenScriptId, "DeleteBOSS", sceneId, "XUANXI_FENGYIN" )
		--½¨Á¢BOSS....
	  local MstId = CallScriptFunction( x894001_g_FuBenScriptId, "CreateBOSS", sceneId, "XUANXI_BOSS", -1, -1 )
	  LuaFnNpcChat(sceneId, MstId, 0, "    Là ai ðem ta tïnh lÕi? Ta ðây mßþn ngß½i t¾i làm mÛ thñc ån no nê nào!")
		return
	end

end


