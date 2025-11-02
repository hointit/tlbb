-- 中秋NPC
-- 小贩

x050201_g_scriptId = 050201

x050201_g_shoptableindex = 166	--暂时

--**********************************
--事件交互入口
--**********************************
function x050201_OnDefaultEvent( sceneId, selfId, targetId )
local x,z = GetWorldPos( sceneId, targetId )
	BeginEvent( sceneId )
	if x > 43 and x < 53 and z > 187 and z < 200 then
		local lsstr = {"#{TLXS_180427_164}","#{TLXS_180427_165}","#{TLXS_180427_166}","#{TLXS_180427_167}",}
		local n = random(4)
		AddText( sceneId, lsstr[n])
		AddNumText( sceneId, x050201_g_scriptId, "#H悬挂姻缘牌", 7, 2 )
	else
		AddText( sceneId, "    这位大侠，来买碗绿豆汤去去暑气吧！小店的冰镇绿豆汤方圆百里都有名啊！" )
		AddNumText( sceneId, x050201_g_scriptId, "购买绿豆汤", 7, 1 )
	end
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
--事件列表选中一项
--**********************************
function x050201_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 1 then
		DispatchShopItem( sceneId, selfId, targetId, x050201_g_shoptableindex )
		return
	end
	if LuaFnHasTeam(sceneId, selfId) == 0 then
		x050201_Tips( sceneId, selfId, "#{TLXS_180427_67}" )
		return
	end
	if LuaFnGetTeamSize(sceneId, selfId) ~= 2 then
		x050201_Tips( sceneId, selfId, "#{TLXS_180427_67}" )
		return
	end
	local nearNum = GetNearTeamCount(sceneId, selfId)
	if nearNum ~= 2 then
		return
	end
	local ObjID0 = selfId
	local ObjID1
	local ObjID2 = 0
	for i = 0, nearNum - 1 do
		ObjID1 = GetNearTeamMember( sceneId, selfId, i )
		if ObjID0 ~= ObjID1 then
			ObjID2 = ObjID1
			local	SelfGUID	= LuaFnObjId2Guid( sceneId, ObjID0 )
			local	SpouGUID	= LuaFnGetSpouseGUID( sceneId, ObjID1 )
			if LuaFnIsMarried( sceneId, ObjID0 ) ~= 0 and LuaFnIsMarried( sceneId, ObjID1 ) ~= 0 and SelfGUID == SpouGUID then			
				x050201_Tips( sceneId, selfId, "#{TLXS_180427_67}" )
				return
			end
		end
	end
	if GetNumText() == 2 then
		if GetMissionFlag(sceneId,selfId,MF_IS_WISH_IN_YIXIHU) == 1 then
			x050201_Tips( sceneId, selfId, "#{TLXS_180427_72}" )
			return
		end
		SetMissionFlag(sceneId,selfId,MF_IS_WISH_IN_YIXIHU,1)
		local lsstr = {"#{TLXS_180427_164}","#{TLXS_180427_165}","#{TLXS_180427_166}","#{TLXS_180427_167}",}
		local n = random(4)
		MonsterTalk(sceneId, targetId, "", lsstr[n])
		x050201_Tips( sceneId, selfId, "#{TLXS_180427_176}" )
	end

end
function x050201_Tips( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
