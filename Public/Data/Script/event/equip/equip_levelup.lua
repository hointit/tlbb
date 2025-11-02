--×°±¸Éý¼¶
--½Å±¾ºÅ
x809263_g_ScriptId = 809263

--×°±¸Éý¼¶UI 1003

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x809263_OnEnumerate( sceneId, selfId, targetId )

end


--**********************************
--×°±¸Éý¼¶
--**********************************
function x809263_EquipLevelUp( sceneId, selfId, nItemIndex1, nItemIndex2)
	ret = LuaFnIsItemAvailable( sceneId, selfId, nItemIndex1 )
	if ret ~= 1 then
		BeginEvent(sceneId)
		AddText(sceneId,"trang b¸ không th¬ sØ døng.");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	ret = LuaFnIsItemAvailable( sceneId, selfId, nItemIndex2 )
	if ret ~= 1 then
		BeginEvent(sceneId)
		AddText(sceneId,"Thång c¤p Bäo ThÕch không th¬ sØ døng.");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	equip_level = GetBagItemLevel( sceneId, selfId, nItemIndex1 )
	if equip_level < 60 then
		BeginEvent(sceneId)
		AddText(sceneId,"Trang b¸ dß¾i c¤p 60 không th¬ thång c¤p.");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	gem_index = LuaFnGetItemTableIndexByIndex( sceneId, selfId, nItemIndex2 )
	if gem_index ~= 30900008 then
		--Éý¼¶±¦Ê¯
		BeginEvent(sceneId)
		AddText(sceneId,"Trang b¸ thång c¤p c¥n thång c¤p Bäo ThÕch.");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	money = GetMoney( sceneId, selfId )
	need_money = GetBagItemLevel( sceneId, selfId, nItemIndex1 ) * 20000
	if money < need_money then
		BeginEvent(sceneId)
		AddText(sceneId,"Ti«n vàng thiªu.");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	ret = GetGemEmbededCount( sceneId, selfId, nItemIndex1 )
	if ret ~= 0 then
		BeginEvent(sceneId)
		AddText(sceneId,"Khäm nÕm Bäo ThÕch trang b¸ không th¬ thång c¤p.");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end

	ret, arg0 = LuaFnEquipLevelUp( sceneId, selfId, nItemIndex1, nItemIndex2 )
	
	local text="Trang b¸ thång c¤p thành công!"
	if ret == 0 then
		LuaFnEraseItem( sceneId, selfId, nItemIndex2 )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		LuaFnCostMoney( sceneId, selfId, need_money )
		if arg0 == 0 then
			text="Chúc m×ng! Trang b¸ thành công thång c¤p, mau nhìn xem thång c¤p qua ði trang b¸ m¾i nào."
		else
			text="Chúc m×ng! Trang b¸ thành công thång c¤p, nhßng là cß¶ng hóa c¤p giäm 1, hi®n tÕi trang b¸ c¤p cß¶ng hóa là"..tostring(arg0)
		end
	end

	if ret == -1 then
		text="Chßa biªt l²i."
	end

	if ret == -2 then
		text="Trang b¸ không th¬ sØ døng."
	end
	
	if ret == -3 then
		text="Thång c¤p Bäo ThÕch không th¬ sØ døng."
	end

	if ret == -6 then
		text="Chßa biªt l²i."
	end

	if ret == -7 then
		LuaFnEraseItem( sceneId, selfId, nItemIndex2 )
		LuaFnCostMoney( sceneId, selfId, need_money )
		text="Quä không g£p may m¡n, trang b¸ cüa bÕn thång c¤p th¤t bÕi!"
	end

	if ret == -8 then
		text="Trang b¸ không th¬ thång c¤p."
	end

	BeginEvent(sceneId)
	AddText(sceneId,text)
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)
end
