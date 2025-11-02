--楼兰NPC....
--虫鸟坊坊主....

x001111_g_scriptId = 001111
x001111_g_shoptableindex = 27

--**********************************
--事件交互入口
--**********************************
function x001111_OnDefaultEvent( sceneId, selfId, targetId )
	BeginEvent( sceneId )
		AddText( sceneId, "#{LLGC_20080324_01}" )
		AddNumText(sceneId,x001111_g_scriptId,"看看你卖的东西",7,0)
		
--		AddNumText(sceneId,x001111_g_scriptId,"查询珍兽成长率",6,15)
		AddNumText(sceneId,x001111_g_scriptId,"珍兽幻化",6,10)
		AddNumText(sceneId,x001111_g_scriptId,"珍兽幻化丹合成",6,11)
		AddNumText(sceneId,x001111_g_scriptId,"提升幻化珍兽灵性",6,12)
		AddNumText(sceneId,x001111_g_scriptId,"改变幻化珍兽外观",6,13)
		AddNumText(sceneId,x001111_g_scriptId,"使用根骨丹提升悟性",6,14)
		
		
		AddNumText(sceneId,x001111_g_scriptId,"灵兽丹合成介绍",11,6)
		AddNumText(sceneId,x001111_g_scriptId,"如何给珍兽快速升级",11,7)
		AddNumText(sceneId,x001111_g_scriptId,"关于珍兽幻化",11,8)
		AddNumText(sceneId,x001111_g_scriptId,"关于提升幻化珍兽灵性",11,9)
		EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件列表选中一项
--**********************************
function x001111_OnEventRequest( sceneId, selfId, targetId, eventId )
	if GetNumText() == 0 then
		DispatchShopItem( sceneId, selfId, targetId, x001111_g_shoptableindex )
	elseif GetNumText() == 4 then --灵兽丹合成
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 19824 )	--调用灵兽丹合成界面
	elseif GetNumText() == 5 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{XXWD_8916_08}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 6 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{JNHC_81015_12}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 7 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{ZSKSSJ_081126_5}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 8 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{RXZS_090804_23}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 9 then
		BeginEvent( sceneId )
		AddText( sceneId, "#{RXZS_090804_24}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	elseif GetNumText() == 10 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20090804 )	--珍兽幻化
	elseif GetNumText() == 11 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{RXZS_090804_9}")
			AddNumText(sceneId,x001111_g_scriptId,"合成",6,20)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText() == 12 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20090805 )	--珍兽幻化灵性提升
	elseif GetNumText() == 13 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 20101029 )	--珍兽幻化外观更换
	elseif GetNumText() == 14 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, targetId )
			UICommand_AddInt( sceneId, 6 )				--珍兽查询分支
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 3 )	--调用珍兽界面
	
	elseif GetNumText() == 20 then
		local Num = LuaFnGetAvailableItemCount ( sceneId, selfId,20310115);
		if Num < 10 then
		    x001111_NotifyTips( sceneId, selfId,"#{RXZS_090804_10}" )
			return
		end
		local money = GetMoney(sceneId, selfId);
		local moneyJZ = GetMoneyJZ(sceneId, selfId);
		if (money+moneyJZ) < 20000 then
		    x001111_NotifyTips( sceneId, selfId,"#{RXZS_090804_11}" )
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,20310115,10)
		TryRecieveItem( sceneId, selfId, 30502005, 1 )	
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		LuaFnCostMoneyWithPriority( sceneId, selfId, 20000 )
		x001111_NotifyTips( sceneId, selfId,"#{RXZS_090804_12}" )
	end
end
--**********************************
-- 屏幕中间信息提示
--**********************************
function x001111_NotifyTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

