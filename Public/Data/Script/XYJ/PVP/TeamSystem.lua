--Æ½·²µÄÈËÉú
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
x900006_g_ScriptId = 900006
function x900006_OnDefaultEvent( sceneId, selfId,targetId )

end
function x900006_OnEventRequest( sceneId, selfId, targetId, eventId )
end
function x900006_Tip(sceneId, selfId,str)
	BeginEvent( sceneId )
		AddText( sceneId,str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function x900006_OnSceneTimer(sceneId)
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
	if nHumanCount ==0 then --ÀïÃæÃ»ÈË¾Í·µ»Ø
	return	
	end
	for i=0, nHumanCount-1 do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		x900006_DoAutoGetExpLogicc( sceneId, nHumanId )
	end
end
function x900006_DoAutoGetExpLogicc( sceneId, selfId )

end

function x900006_OnScenePlayerEnter(sceneId, playerId)
SetUnitCampID(sceneId, playerId, playerId, LuaFnGetMenPai(sceneId, playerId)+ 10)
end
function x900006_OnDie(sceneId, selfId, killerId)

end
function x900006_OnInitScene(sceneId, selfId)

end




function x900006_Tuan_Duis(sceneId, selfId,tepa,tagauid,beishenq) --ÍÅ´¦ÀíÊÂ¼þ  1ÊÇ½¨Á¢ 0ÊÇÉêÇë
	--x900006_Tip(sceneId, selfId,"Server::XYJCore TeamSystem Ban !!!")
    --return
    if tepa == 0 then
		staren = LuaFnGuid2ObjId( sceneId,tagauid)
        ZJtaren = LuaFnGuid2ObjId( sceneId,beishenq)
        if GetUnitCampID(sceneId, staren, staren) == -1 then 
            x900006_Tip(sceneId, selfId,"Ð¯i phß½ng không có m· quân ðoàn")
            return 0	
        end
        if GetUnitCampID(sceneId, ZJtaren, ZJtaren) ~= -1 then 
            x900006_Tip(sceneId, selfId,"Tñ các hÕ có quân ðoàn")
            return 0		
        end	
        if GetUnitCampID(sceneId, staren, staren) ~= -1 then
			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId, tagauid);
			UICommand_AddInt(sceneId, beishenq);
			UICommand_AddString(sceneId, GetName(sceneId, selfId ).." ðang gØi yêu c¥u ðªn quân ðoàn...");
			EndUICommand(sceneId)
			DispatchUICommand(sceneId,staren, 20151102) --Õâ¸ö½è¿Ú·ÏÆú
            return
        end
    end

  if tepa ==300 then
    if GetTeamSize( sceneId, selfId )	<7 then
	 x900006_Tip(sceneId, selfId,"Chuy¬n ð±i quân ðoàn ít nh¤t c¥n 7 ngß¶i")
	 return 0
    end
	
		--ÊÇ·ñ¶¼ÔÚ¸½½ü....
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	if GetTeamSize(sceneId,selfId) ~= NearTeamSize then
	 x900006_Tip(sceneId, selfId,"Có ðµi viên không · g¥n")	
		return 0
	end
	
	local NearTeamSize = GetNearTeamCount(sceneId,selfId)
	for i=0, NearTeamSize-1 do
	local PlayerId = GetNearTeamMember( sceneId, selfId, i )
	local nTeamId = GetTeamId(sceneId, PlayerId)
	local nCampID = nTeamId + 500
	SetUnitCampID(sceneId, PlayerId, PlayerId, nCampID)
	x900006_Tip(sceneId, PlayerId,"Chuy¬n quân ðoàn thành công")	
	SetMissionData( sceneId, PlayerId, XIEZI_TUANDUI,nCampID)
	end
end	
	------------------------------
	
	
	
	
	
	
	
	


end
function x900006_Tuan_Dux_s(sceneId,selfId,uido,tagauid,beishenq)
staren = LuaFnGuid2ObjId( sceneId,tagauid)
ZJtaren = LuaFnGuid2ObjId( sceneId,beishenq)	

if uido == 50 then
local idd =GetUnitCampID(sceneId, staren, staren)
SetUnitCampID(sceneId, ZJtaren, ZJtaren, idd)
x900006_Tip(sceneId, ZJtaren,"Thành công yêu c¥u ðªn "..GetName(sceneId, staren ).." Ðang trong quân ðoàn")
x900006_Tip(sceneId, staren,GetName(sceneId, ZJtaren).." ðang gØi yêu c¥u cüa ngß½i ðªn quân ðoàn")	
--------------Í¬Òâ
SetMissionData( sceneId, selfId, XIEZI_TUANDUI,idd)
end	
if uido == 60 then
x900006_Tip(sceneId, ZJtaren,GetName(sceneId, staren ).." T× ch¯i thïnh c¥u cüa ngß½i")
end


end


function x900006_Tuan_Dux_LK(sceneId,selfId)  --ÍËÁË
local idd = GetUnitCampID(sceneId, selfId, selfId)	
if idd 	< 0 then
		x900006_Tip(sceneId, selfId,"Các hÕ ko có quân ðoàn")
	return
end	
SetUnitCampID(sceneId, selfId, selfId,-1)		
x900006_Tip(sceneId, selfId,"Thành công thoát quân ðoàn")	
return
end	 


function x900006_Tuan_Dux_SSX(sceneId,selfId)  --ÍËÁË
local idd = GetUnitCampID(sceneId, selfId, selfId)	
if idd 	< 0 then
		x900006_Tip(sceneId, selfId,"Các hÕ vçn chßa có quân ðoàn")
	return
end		
----------------
srtingiuis = GetName( sceneId, selfId)
local ida = GetMissionData( sceneId, selfId, XIEZI_TUANDUI)
BeginUICommand(sceneId)
UICommand_AddInt(sceneId, idd);	
UICommand_AddInt(sceneId, ida);	
UICommand_AddString(sceneId, srtingiuis.."#r");
EndUICommand(sceneId)
DispatchUICommand(sceneId,selfId, 20151027) --Õâ¸ö½è¿Ú·ÏÆú	
end

function x900006_GetSameCampCount(sceneId)
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
	local Humanlistid = {}
	local nCount = 0
	local Humanlist = {}
	local nHumanNum = 0
	for i=0, nHumanCount-1  do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		if GetUnitCampID(sceneId, nHumanId, nHumanId)  >0 then
			Humanlistid[nCount] = GetUnitCampID(sceneId, nHumanId, nHumanId)
			nCount = nCount+1
			Humanlist[nHumanNum] =GetName( sceneId, nHumanId )
     		nHumanNum = nHumanNum + 1
		end
		
	end
	return Humanlist{},Humanlistid {}
end
