--ÈýÉñ»Ã¾³¸±±¾....
--¹þ´ó°Ô¶Ô»°½Å±¾....

--½Å±¾ºÅ
x894002_g_ScriptId = 894002

--¸±±¾Âß¼­½Å±¾ºÅ....
x894002_g_FuBenScriptId = 894000

--**********************************
--ÈÎÎñÈë¿Úº¯Êý....
--**********************************
function x894002_OnDefaultEvent( sceneId, selfId, targetId )

        --RestoreHp( sceneId, selfId ) ------ÂúÑª
        --RestoreMp( sceneId, selfId ) ------ÂúÆø
        --RestoreRage( sceneId, selfId ) ------ÂúÅ­

	BeginEvent(sceneId)
	  local bossId = CallScriptFunction( x894002_g_FuBenScriptId, "FindBOSS", sceneId, "HUOFENG_FENGYIN" )
          if bossId >= 0 then
		AddText( sceneId, "    Tam th¥n thú huy­n tßþng ðã bÕi thÑ nh¤t, chß v¸ cñ #G ngû hành chi bäo #w lÕi g¥n t×ng bß¾c, nhßng tôi luy®n khiêu chiªn nhßng ðem tiªp tøc.#r  mu¯n làm niên, này #r Luy®n Ngøc Phßþng Hoàng #w xu¤t ra, thiên hÕ ðÕi hÕn, ð¤t c¢n ngàn d£m, nay quan này huy­n tßþng di®c có th¬ tß·ng tßþng tßþng kì nåm ðó phong thái, thiªu hi®p còn mu¯n nhö tâm Ñng ð¯i.#r nªu Ñng phó không ðªn, tÕi hÕ có th¬ chß v¸ #G v§n chuy¬n tr· v« thành #w, l¤y hµ các v¸ chu toàn." )
		AddNumText( sceneId, x894002_g_ScriptId, "M· thí luy®n", 6, 1 )
          end
		AddNumText( sceneId, x894002_g_ScriptId, "R¶i khöi phó bän", 6, 2 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x894002_OnEventRequest( sceneId, selfId, targetId, eventId )


	if GetNumText() == 2 then
           NewWorld(sceneId, selfId,580,286,81)
        return
        end


	--Èç¹ûÕýÔÚ¼¤»îBOSSÔò·µ»Ø....
	if 1 == CallScriptFunction( x894002_g_FuBenScriptId, "IsPMFTimerRunning", sceneId ) then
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
	local ret, msg = CallScriptFunction( x894002_g_FuBenScriptId, "CheckHaveBOSS", sceneId )
	if 1 == ret then
		BeginEvent(sceneId)
			AddText( sceneId, msg )
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	--¿ªÆôçÎç¿·å¼ÆÊ±Æ÷À´¼¤»î×Ô¼º....
	CallScriptFunction( x894002_g_FuBenScriptId, "OpenPMFTimer", sceneId, 7, x894002_g_ScriptId, -1 ,-1 )

	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)

end

--**********************************
--çÎç¿·å¼ÆÊ±Æ÷µÄOnTimer....
--**********************************
function x894002_OnPMFTimer( sceneId, step, data1, data2 )

	local bossId = CallScriptFunction( x894002_g_FuBenScriptId, "FindBOSS", sceneId, "HUOFENG_FENGYIN" )
        if bossId < 0 then
		return    --ÕâÀïÓÃÀ´¶Ô¸¶²Ùµ°Íæ¼Ò
	end

	if 7 == step then
		--É¾³ýNPC....
		--CallScriptFunction( x894002_g_FuBenScriptId, "DeleteBOSS", sceneId, "CANGLINGZI_2" )
		CallScriptFunction( x894002_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 5 giây b¡t ð¥u" )
		return
	end

	if 6 == step then
		CallScriptFunction( x894002_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 4 giây b¡t ð¥u" )
		return
	end

	if 5 == step then
		CallScriptFunction( x894002_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 3 giây b¡t ð¥u" )
		return
	end

	if 4 == step then
		CallScriptFunction( x894002_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 2 giây b¡t ð¥u" )
		return
	end

	if 3 == step then
		CallScriptFunction( x894002_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 1 giây b¡t ð¥u" )
		return
	end

	if 2 == step then
		--ÌáÊ¾Õ½¶·¿ªÊ¼....
		CallScriptFunction( x894002_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u b¡t ð¥u" )
		return
	end

	if 1 == step then
		CallScriptFunction( x894002_g_FuBenScriptId, "DeleteBOSS", sceneId, "HUOFENG_FENGYIN" )
		--½¨Á¢BOSS....
		CallScriptFunction( x894002_g_FuBenScriptId, "CreateBOSS", sceneId, "HUOFENG_BOSS", -1, -1 )
		return
	end

end
