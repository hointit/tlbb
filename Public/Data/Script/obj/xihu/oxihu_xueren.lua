-- 中秋NPC
-- 雪人

x050200_g_scriptId = 050200

--**********************************
--事件交互入口
--**********************************
function x050200_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )
	if sceneId == 0 then
		local lsstr = {"#{TLXS_180427_164}","#{TLXS_180427_165}","#{TLXS_180427_166}","#{TLXS_180427_167}",}
		local n = random(4)
		AddText( sceneId, lsstr[n])
		AddNumText( sceneId, x050200_g_scriptId, "#H许愿", 7, 2 )
	else
		AddText( sceneId, "    我……我是个雪人哎！" )
	end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end


--**********************************
--事件列表选中一项
--**********************************
function x050200_OnEventRequest( sceneId, selfId, targetId, eventId )
	local HumanMoney = LuaFnGetMoney( sceneId, selfId )
	local HumanMoneyJZ = GetMoneyJZ( sceneId, selfId ) + HumanMoney
	if HumanMoneyJZ < 99990000 then
		x000094_Tips( sceneId, selfId, "金钱不足9999金，使用本功能需要金币" )
		return
	end
	if LuaFnHasTeam(sceneId, selfId) == 0 then
		x050200_Tips( sceneId, selfId, "#{TLXS_180427_67}" )
		return
	end
	if LuaFnGetTeamSize(sceneId, selfId) ~= 2 then
		x050200_Tips( sceneId, selfId, "#{TLXS_180427_67}" )
		return
	end
	local nearNum = GetNearTeamCount(sceneId, selfId)
	if nearNum ~= 2 then
		return
	end
	local ObjID0 = selfId
	local ObjID1
	local ObjID2 = 0
	for i=0, nNearTeamCount-1 do
		ObjID1 = GetNearTeamMember( sceneId, selfId, i )
		if ObjID0 ~= ObjID1 then
			ObjID2 = ObjID1
			local	SelfGUID	= LuaFnObjId2Guid( sceneId, ObjID0 )
			local	SpouGUID	= LuaFnGetSpouseGUID( sceneId, ObjID1 )
			if LuaFnIsMarried( sceneId, ObjID0 ) ~= 0 and LuaFnIsMarried( sceneId, ObjID1 ) ~= 0 and SelfGUID == SpouGUID then			
				x050200_Tips( sceneId, selfId, "#{TLXS_180427_67}" )
				return
			end
		end
	end
	
	local ncg1 = GetMissionFlag(sceneId,selfId,MF_IS_WISH_IN_EMS)
	local ncg2 = GetMissionFlag(sceneId,ObjID2,MF_IS_WISH_IN_EMS)
	local lsstr1 = {"#{TLXS_180427_162}","#{TLXS_180427_163}","#{TLXS_180427_164}",}
	local lsstr2 = {"#{TLXS_180427_164}","#{TLXS_180427_165}","#{TLXS_180427_166}",}

	local n1 = random(3)
	local selfName = GetName(sceneId, selfId)
	local oterName = GetName(sceneId, ObjID2)
	local n2 = random(3)


	local str1 = selfName.."牵着"..oterName.."的手："..lsstr1[n1]
	local str2 = oterName.."绕着鲜艳的情人花，许下心愿："..oterName..lsstr2[n2]
	local message = format("@*;SrvMsg;SCA:#H" );
	if ncg1 == 0 then
		str1 = message..str1
	end
	if ncg2 == 0 then
		str2 = message..str2
	end
	AddGlobalCountNews( sceneId, str1 )
	AddGlobalCountNews( sceneId, str2 )
	--肉麻的话，为难我这单身狗了，使用本功能，请向本策划支付9999金币
	--接过一次婚，，就没有誓言，，专业对付渣男渣女
	LuaFnCostMoneyWithPriority(sceneId, selfId, 99990000)
	
	SetMissionFlag(sceneId,selfId,MF_IS_WISH_IN_EMS,1)
	SetMissionFlag(sceneId,ObjID2,MF_IS_WISH_IN_EMS,1)
	
	BeginEvent( sceneId )
		AddText( sceneId, "    成功许愿！" )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )

end
function x050200_Tips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
