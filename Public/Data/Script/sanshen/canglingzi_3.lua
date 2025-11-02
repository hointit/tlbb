--ÈýÉñ»Ã¾³¸±±¾....
--¹þ´ó°Ô¶Ô»°½Å±¾....

--½Å±¾ºÅ
x894003_g_ScriptId = 894003

--¸±±¾Âß¼­½Å±¾ºÅ....
x894003_g_FuBenScriptId = 894000

--**********************************
--ÈÎÎñÈë¿Úº¯Êý....
--**********************************
function x894003_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent(sceneId)
	  local bossId = CallScriptFunction( x894003_g_FuBenScriptId, "FindBOSS", sceneId, "HUAYAO_FENGYIN" )
          if bossId >= 0 then
		AddText( sceneId, "    Tam th¥n thú huy­n tßþng chï dß thÑ nh¤t, chß v¸ cñ #G ngû hành chi bäo #W chï có t×ng bß¾c xa, này ðÆng kh¦n yªu quan ð¥u, chß v¸ vÕn vÕn không th¬ l½i löng.#r ngü say nhß thª  chính là #r nhiªp linh c± hoa #W chi äo giác, tuy ko có bän th¬ hành ôn thiên hÕ kinh sþ thiên ð¸a chi ðµc, di®c c¥n võ ngh® siêu qu¥n hÕng ngß¶i có th¬ ð¸ch n±i. TÕi hÕ t¤t nhiên là tin tß·ng chß v¸ khä nång, nhßng nhßng phäi nh¡c nh· chß v¸ c¦n th§n này hung v§t." )
		AddNumText( sceneId, x894003_g_ScriptId, "M· thí luy®n", 6, 1 )
		AddNumText( sceneId, x894003_g_ScriptId, "R¶i khöi phó bän", 6, 2 )
          else
		AddText( sceneId,  "    Không h± là ÐÕi Vû h§u nhân, quä nhiên dûng mãnh d¸ thß¶ng. Thiªu hi®p hôm nay s· hành vi®c tình, ð¸nh Ðúng tÕo phúc vÕn dân to l¾n kª. Ðây là xã t¡c chi phúc, thß½ng sinh chi hÕnh. Mong r¢ng thiªu hi®p A tiªp tøc tinh tiªn, Tång lên tu vi, ti«n ð° ±n thöa không th¬ s¯ lßþng!" )
		AddNumText( sceneId, x894003_g_ScriptId, "R¶i khöi phó bän", 6, 2 )
          end
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)

end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x894003_OnEventRequest( sceneId, selfId, targetId, eventId )

	if GetNumText() == 2 then
           NewWorld(sceneId, selfId,500,168,183)
        return
        end

	--Èç¹ûÕýÔÚ¼¤»îBOSSÔò·µ»Ø....
	if 1 == CallScriptFunction( x894003_g_FuBenScriptId, "IsPMFTimerRunning", sceneId ) then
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
	local ret, msg = CallScriptFunction( x894003_g_FuBenScriptId, "CheckHaveBOSS", sceneId )
	if 1 == ret then
		BeginEvent(sceneId)
			AddText( sceneId, msg )
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	--¿ªÆôçÎç¿·å¼ÆÊ±Æ÷À´¼¤»î×Ô¼º....
	CallScriptFunction( x894003_g_FuBenScriptId, "OpenPMFTimer", sceneId, 7, x894003_g_ScriptId, -1 ,-1 )

	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000)

end

--**********************************
--çÎç¿·å¼ÆÊ±Æ÷µÄOnTimer....
--**********************************
function x894003_OnPMFTimer( sceneId, step, data1, data2 )

	local bossId = CallScriptFunction( x894003_g_FuBenScriptId, "FindBOSS", sceneId, "HUAYAO_FENGYIN" )
        if bossId < 0 then
		return    --ÕâÀïÓÃÀ´¶Ô¸¶²Ùµ°Íæ¼Ò
	end

	if 7 == step then
		--É¾³ýNPC....
		CallScriptFunction( x894003_g_FuBenScriptId, "DeleteBOSS", sceneId, "CANGLINGZI_3" )
		CallScriptFunction( x894003_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 5 giây b¡t ð¥u" )
		return
	end

	if 6 == step then
		CallScriptFunction( x894003_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 4 giây b¡t ð¥u" )
		return
	end

	if 5 == step then
		CallScriptFunction( x894003_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 3 giây b¡t ð¥u" )
		return
	end

	if 4 == step then
		CallScriptFunction( x894003_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 2 giây b¡t ð¥u" )
		return
	end

	if 3 == step then
		CallScriptFunction( x894003_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u sau 1 giây b¡t ð¥u" )
		return
	end

	if 2 == step then
		--ÌáÊ¾Õ½¶·¿ªÊ¼....
		CallScriptFunction( x894003_g_FuBenScriptId, "TipAllHuman", sceneId, "Chiªn ð¤u b¡t ð¥u" )
		return
	end

	if 1 == step then
		CallScriptFunction( x894003_g_FuBenScriptId, "DeleteBOSS", sceneId, "HUAYAO_FENGYIN" )
		--½¨Á¢BOSS....
		CallScriptFunction( x894003_g_FuBenScriptId, "CreateBOSS", sceneId, "HUAYAO_BOSS", -1, -1 )
		return
	end

end



