--洛阳NPC
--苏辙
--普通
x000000_g_scriptId = 000000
--modify 2019-8-22 17:50:42 逍遥子
--以下是批量兑换系统
x000000_g_ExchangeItem = {
	[100] = {needItem = 38000856,needItemNum = 10,nPrizeItem = {38000571},nPrizeItemNum = 1}, --至尊强化精华
	[101] = {needItem = 38000856,needItemNum = 32,nPrizeItem = {38001554},nPrizeItemNum = 1}, --天罡强化精华
	[102] = {needItem = 38000856,needItemNum = 42,nPrizeItem = {20502003,20501003},nPrizeItemNum = 1}, --3级秘银、棉布
	[103] = {needItem = 38000856,needItemNum = 45,nPrizeItem = {30008117},nPrizeItemNum = 1}, --玄灵丹
	[104] = {needItem = 38000856,needItemNum = 60,nPrizeItem = {38000381},nPrizeItemNum = 1}, --真元灵珀
}
x000000_g_ExchangeMaterial = {
	[38000571] = {needItem = 38000856,needItemNum = 10,nPrizeItemNum = 1},
	[38001554] = {needItem = 38000856,needItemNum = 32,nPrizeItemNum = 1},
	[20502003] = {needItem = 38000856,needItemNum = 42,nPrizeItemNum = 1},
	[20501003] = {needItem = 38000856,needItemNum = 42,nPrizeItemNum = 1},
	[30008117] = {needItem = 38000856,needItemNum = 45,nPrizeItemNum = 1},
	[38000381] = {needItem = 38000856,needItemNum = 60,nPrizeItemNum = 1},
}
x000000_g_ExchangeAgname = {
	[1] = {AgnameID = 1137,Agname = "#{YWBOSS_140117_91}",needItem = 38000856,needItemNum = 20,needItem_2 = 0,needItemNum_2 = 0},
	[2] = {AgnameID = 1138,Agname = "#{YWBOSS_140117_92}",needItem = 38000856,needItemNum = 300,needItem_2 = 0,needItemNum_2 = 0},
	[3] = {AgnameID = 1139,Agname = "#{YWBOSS_140117_93}",needItem = 38000856,needItemNum = 1000,needItem_2 = 38001954,needItemNum_2 = 4},
	[4] = {AgnameID = 1140,Agname = "#{YWBOSS_140117_94}",needItem = 38000856,needItemNum = 3000,needItem_2 = 38001954,needItemNum_2 = 12},
	[5] = {AgnameID = 1141,Agname = "#{YWBOSS_140117_95}",needItem = 38000856,needItemNum = 7000,needItem_2 = 38000856,needItemNum_2 = 28},
}
--**********************************
--事件交互入口
--**********************************
function x000000_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{YWBOSS_140117_06}")
		AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_07}",6,0)
		AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_72}",6,1)
		AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_08}",11,2)
		AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_26}",11,3)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--事件列表选中一项
--**********************************
function x000000_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nNum = GetNumText()
	if nNum == 0 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{YWBOSS_140117_09}")
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_10}",6,100)
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_11}",6,101)
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_12}",6,102)
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_71}",6,103)
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_24}",6,104)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nNum == 1 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{YWBOSS_140117_73}")
			for i = 1,5 do
				AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_"..tostring(73 + i).."}",6,200 + i)
			end
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_79}",11,4)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nNum == 2 then
		x000000_NotifyWind(sceneId,selfId,targetId,"#{YWBOSS_140117_14}")
		return
	end
	if nNum == 3 then
		x000000_NotifyWind(sceneId,selfId,targetId,"#{LFMX_170109_27}")
		return
	end
	if nNum == 4 then
		x000000_NotifyWind(sceneId,selfId,targetId,"#{YWBOSS_140117_84}")
		return
	end
	--兑换部分
	if nNum >= 100 and nNum <= 104 then
		if x000000_g_ExchangeItem[nNum] ~= nil then
			BeginEvent(sceneId)	
			local c_Str = format("    少侠为国出力，得此封赏理所应当！若是少侠愿意缴上#G%s个#Y乱匪密函#W，便可将其收入囊中。",
								x000000_g_ExchangeItem[nNum].needItemNum)
			AddText(sceneId,c_Str)
			for i = 1,getn(x000000_g_ExchangeItem[nNum].nPrizeItem) do
				AddRadioItemBonus( sceneId, x000000_g_ExchangeItem[nNum].nPrizeItem[i], x000000_g_ExchangeItem[nNum].nPrizeItemNum )
			end
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			DispatchMissionContinueInfo(sceneId,selfId,targetId, x000000_g_scriptId, 0)
			return
		end
	end
	--称号部分
	if nNum >= 201 and nNum <= 202 then
		BeginEvent(sceneId)
			local c_Str = format("    若要获得#G%s#W称号，需要交予我#G%s个#Y乱匪密函#W，以便我向朝廷请功为你赐封，您确定要获封此称号吗？",
								x000000_g_ExchangeAgname[nNum - 200].Agname,
								x000000_g_ExchangeAgname[nNum - 200].needItemNum)
			AddText(sceneId,c_Str)
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_81}",6,nNum + 100)
			AddNumText(sceneId,x000000_g_scriptId,"#{YWBOSS_140117_82}",0,1)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	--需要密匣的称号部分
	if nNum == 203 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{LFMX_170109_07}")
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_08}",6,nNum + 100)
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_09}",6,nNum + 200)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nNum == 204 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{LFMX_170109_10}")
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_11}",6,nNum + 100)
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_12}",6,nNum + 200)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nNum == 205 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{LFMX_170109_13}")
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_14}",6,nNum + 100)
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_15}",6,nNum + 200)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	--LFMX_170109_07
	if nNum >= 301 and nNum <= 305 then
		local nNeedItemID = x000000_g_ExchangeAgname[nNum - 300].needItem
		local nNeedItemNum = x000000_g_ExchangeAgname[nNum - 300].needItemNum
		if LuaFnGetAvailableItemCount(sceneId,selfId,nNeedItemID) < nNeedItemNum then
			local c_Str = format("    这位大侠，您持有的#Y乱匪密函#W数量好像不够吧？是不是被您上锁了？想要获封#Y%s#W称号需要交给我#G%s个#Y乱匪密函#W，我好以此为证帮您邀功。",
								x000000_g_ExchangeAgname[nNum - 300].Agname,
								nNeedItemNum)
			x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
			return
		end
		--称号查重
		local nWillAgnameID = x000000_g_ExchangeAgname[nNum - 300].AgnameID
		if LuaFnCheckIsHaveTitleByIndex(sceneId,selfId,nAgnameID) == 1 then
			local c_Str = format("    这位大侠，您已获封#G更高等级#W的称号，何苦还来换取这#Y%s#W称号呢？",
								x000000_g_ExchangeAgname[nNum - 300].Agname)
			x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
			return
		end
		--更高级的查重
		if nNum > 301 then
			for i = tonumber(nNum - 300),5 do
				if LuaFnCheckIsHaveTitleByIndex(sceneId,selfId,x000000_g_ExchangeAgname[i].AgnameID) == 1 then
					local c_Str = format("    这位大侠，您已获封更高等级的称号，何苦还来换取这#G%s#W称号呢？",
								x000000_g_ExchangeAgname[nNum - 300].Agname)
					x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
					return
				end
			end
		end
		--具体称号划分,从第二级开始
		if nNum > 301 then
			local nAgnameID = x000000_g_ExchangeAgname[nNum - 301].AgnameID
			local nAgname = x000000_g_ExchangeAgname[nNum - 301].Agname
			local nAgname_Have = LuaFnCheckIsHaveTitleByIndex(sceneId,selfId,nAgnameID)
			if nAgname_Have ~= 1 then
				
				local c_Str = format("    想要获封#Y%s#W称号，除了要交给我#G%s个#Y乱匪密函#W，您还必须已获封#Y%s#W称号，此二者缺一不可。",
								x000000_g_ExchangeAgname[nNum - 300].Agname,
								nNeedItemNum,
								nAgname)
				x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
				return
			end
			LuaFnDeleteTitleEx(sceneId, selfId,nAgnameID)
		end
		LuaFnAwardTitleEx(sceneId, selfId,nWillAgnameID,-1)
		x000000_NotifyTip( sceneId, selfId, "上缴"..nNeedItemNum.."个乱匪密函，获封"..tostring(x000000_g_ExchangeAgname[nNum - 300].Agname).."称号")
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
	if nNum >= 403 and nNum <= 405 then
		BeginEvent(sceneId)
			local c_Str = format("    若要获得#G%s#W称号，需要交予我#G%s#W个#Y乱匪密匣#W，以便我向朝廷请功为你赐封，您#G确定#W要获封此称号吗？",
								x000000_g_ExchangeAgname[nNum - 400].Agname,
								x000000_g_ExchangeAgname[nNum - 400].needItemNum_2)
			AddText(sceneId,c_Str)
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_17}",6,nNum + 100)
			AddNumText(sceneId,x000000_g_scriptId,"#{LFMX_170109_18}",0,1)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	if nNum >= 503 and nNum <= 505 then
		local nNeedItemID = x000000_g_ExchangeAgname[nNum - 500].needItem
		local nNeedItemNum = x000000_g_ExchangeAgname[nNum - 500].needItemNum_2
		if LuaFnGetAvailableItemCount(sceneId,selfId,nNeedItemID) < nNeedItemNum then
			local c_Str = format("    这位大侠，您持有的#Y乱匪密匣#W数量好像不够吧？是不是被您上锁了？想要获封#G%s#W称号需要交给我#G%s#W个#Y乱匪密匣#W，我好以此为证帮您邀功。",
								x000000_g_ExchangeAgname[nNum - 500].Agname,
								nNeedItemNum)
			x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
			return
		end
		--称号查重
		local nWillAgnameID = x000000_g_ExchangeAgname[nNum - 500].AgnameID
		if LuaFnCheckIsHaveTitleByIndex(sceneId,selfId,nAgnameID) == 1 then
			local c_Str = format("    这位大侠，您既已获封#G%s#W称号，为何还要朝廷再次赐封？眼下内乱纷起，您理应为国为民剿匪平乱，声名这等身外之物自会随之而来。",
								x000000_g_ExchangeAgname[nNum - 500].Agname)
			x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
			return
		end
		--更高级的查重
		if nNum > 503 then
			for i = tonumber(nNum - 500),5 do
				if LuaFnCheckIsHaveTitleByIndex(sceneId,selfId,x000000_g_ExchangeAgname[i].AgnameID) == 1 then
					local c_Str = format("    这位大侠，您已获封更高等级的称号，何苦还来换取这#G%s#W称号呢？",
								x000000_g_ExchangeAgname[nNum - 500].Agname)
					x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
					return
				end
			end
		end
		--具体称号划分
		local nAgnameID = x000000_g_ExchangeAgname[nNum - 501].AgnameID
		local nAgname = x000000_g_ExchangeAgname[nNum - 501].Agname
		local nAgname_Have = LuaFnCheckIsHaveTitleByIndex(sceneId,selfId,nAgnameID)
		if nAgname_Have ~= 1 then
			
			local c_Str = format("    想要获封#G%s#W称号，除了要交给我#G%s#W个#Y乱匪密匣#W，您还必须已获封#G%s#W称号，此二者缺一不可。",
							x000000_g_ExchangeAgname[nNum - 500].Agname,
							nNeedItemNum,
							nAgname)
			x000000_NotifyWind(sceneId,selfId,targetId,c_Str)
			return
		end
		LuaFnDeleteTitleEx(sceneId, selfId,nAgnameID)
		LuaFnAwardTitleEx(sceneId, selfId,nWillAgnameID,-1)
		x000000_NotifyTip( sceneId, selfId, "上缴"..nNeedItemNum.."个乱匪密函，获封"..tostring(x000000_g_ExchangeAgname[nNum - 500].Agname).."称号")
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	end
end
--**********************************
--提交已做完的任务
--**********************************
function x000000_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )
	if x000000_g_ExchangeMaterial[selectRadioId] ~= nil then
		local nNeedItemID = x000000_g_ExchangeMaterial[selectRadioId].needItem
		local nNeedItemNum = x000000_g_ExchangeMaterial[selectRadioId].needItemNum
		local nPrizeItem = selectRadioId
		local nPrizeItemNum = x000000_g_ExchangeMaterial[selectRadioId].nPrizeItemNum
		if LuaFnGetAvailableItemCount(sceneId,selfId,nNeedItemID) < nNeedItemNum then
			x000000_NotifyTip( sceneId, selfId, "#{YWBOSS_140117_23}" )
			x000000_NotifyWind(sceneId,selfId,targetId,"#{YWBOSS_140117_18}")
			return
		end
		BeginAddItem( sceneId )
		AddItem( sceneId, nPrizeItem, nPrizeItemNum )
		local nSpace = EndAddItem( sceneId, selfId )
		if nSpace <= 0 then 
			x000000_NotifyTip( sceneId, selfId, "#{YWBOSS_140117_21}" )
			x000000_NotifyWind(sceneId,selfId,targetId,"#{YWBOSS_140117_20}")
			return
		end
		--现在开始扣除物品
		LuaFnDelAvailableItem(sceneId,selfId,nNeedItemID,nNeedItemNum)
		--玄灵丹绑定特写
		--2019-10-24 09:18:40 逍遥子
		if nPrizeItem == 30008117 then
			local pos = TryRecieveItem( sceneId, selfId,nPrizeItem, 1)
			if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
				LuaFnItemBind(sceneId,selfId,pos)
			end
		else
			AddItemListToHuman(sceneId,selfId)
		end
		x000000_NotifyTip( sceneId, selfId, "奖励兑换成功，获得"..nPrizeItemNum.."个"..GetItemName(sceneId,nPrizeItem).."。" )
		LuaFnAuditExchangeLog(sceneId, selfId,nPrizeItem,nPrizeItemNum) --记录一下
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		--小电视走一波
		local PlayerName = GetName(sceneId,selfId)
	    local str = format( "#Y苏辙#P：少侠#{_INFOUSR%s}#P为朝廷平乱有功，并上缴#G%s#P个#G%s#P以作证明。本官遵奉圣命，特将#G%s#P个#G%s#P赏赐与他！望诸位侠士皆以其为楷模，为国之安康献力献策。",
					GetName(sceneId,selfId),
					nNeedItemNum,
					GetItemName(sceneId,nNeedItemID),
					nPrizeItemNum,
					GetItemName(sceneId,nPrizeItem))
	    AddGlobalCountNews( sceneId,str)
	end
end
--**********************************
--继续
--**********************************
function x000000_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
--	ApplyPlayerShop( sceneId, selfId, targetId )
end
--**********************************
-- 提示窗口
--**********************************
function x000000_NotifyWind(sceneId,selfId,targetId,Msg)
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
--**********************************
-- 屏幕中间提示
--**********************************
function x000000_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

