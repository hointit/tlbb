--洛阳NPC
--诸葛孔亮
--算命，以后可能成为循环任务

--脚本号
x000077_g_ScriptId = 000077

x000077_g_ControlScript = 050026


--兑换列表
x000077_g_ChangeLst	=
{
	--玩家可得到的物品，兑换所需物品，兑换所需物品数量
	--4级
	[1]	= { id = 50401002, NeedItm = 30504031, NeedNum = 72 },
	[2]	= { id = 50401001, NeedItm = 30504031, NeedNum = 72 },
	[3]	= { id = 50403001, NeedItm = 30504031, NeedNum = 72 },
	[4]	= { id = 50414001, NeedItm = 30504031, NeedNum = 72 },
	[5]	= { id = 50402006, NeedItm = 30504031, NeedNum = 72 },
	[6]	= { id = 50402007, NeedItm = 30504031, NeedNum = 72 },
	[7]	= { id = 50402005, NeedItm = 30504031, NeedNum = 72 },
	[8]	= { id = 50402008, NeedItm = 30504031, NeedNum = 72 },
	[9]	= { id = 50413006, NeedItm = 30504031, NeedNum = 72 },
	[10] = { id = 50413004, NeedItm = 30504031, NeedNum = 72 },
	
	
	--5级
	[11]	= { id = 50501002, NeedItm = 30504032, NeedNum = 72 },
	[12]	= { id = 50501001, NeedItm = 30504032, NeedNum = 72 },
	[13]	= { id = 50503001, NeedItm = 30504032, NeedNum = 72 },
	[14]	= { id = 50514001, NeedItm = 30504032, NeedNum = 72 },
	[15]	= { id = 50502006, NeedItm = 30504032, NeedNum = 72 },
	[16]	= { id = 50502007, NeedItm = 30504032, NeedNum = 72 },
	[17]	= { id = 50502005, NeedItm = 30504032, NeedNum = 72 },
	[18]	= { id = 50502008, NeedItm = 30504032, NeedNum = 72 },
	[19]	= { id = 50513006, NeedItm = 30504032, NeedNum = 72 },
	[20]	= { id = 50513004, NeedItm = 30504032, NeedNum = 72 },
	
	--6级
	[21]	= { id = 50601002, NeedItm = 30504033, NeedNum = 72 },
	[22]	= { id = 50601001, NeedItm = 30504033, NeedNum = 72 },
	[23]	= { id = 50603001, NeedItm = 30504033, NeedNum = 72 },
	[24]	= { id = 50614001, NeedItm = 30504033, NeedNum = 72 },
	[25]	= { id = 50602006, NeedItm = 30504033, NeedNum = 72 },
	[26]	= { id = 50602007, NeedItm = 30504033, NeedNum = 72 },
	[27]	= { id = 50602005, NeedItm = 30504033, NeedNum = 72 },
	[28]	= { id = 50602008, NeedItm = 30504033, NeedNum = 72 },
	[29]	= { id = 50613006, NeedItm = 30504033, NeedNum = 72 },
	[30]	= { id = 50613004, NeedItm = 30504033, NeedNum = 72 },
	
	--7级
	[31]	= { id = 50701002, NeedItm = 30504034, NeedNum = 72 },
	[32]	= { id = 50701001, NeedItm = 30504034, NeedNum = 72 },
	[33]	= { id = 50703001, NeedItm = 30504034, NeedNum = 72 },
	[34]	= { id = 50714001, NeedItm = 30504034, NeedNum = 72 },
	[35]	= { id = 50702006, NeedItm = 30504034, NeedNum = 72 },
	[36]	= { id = 50702007, NeedItm = 30504034, NeedNum = 72 },
	[37]	= { id = 50702005, NeedItm = 30504034, NeedNum = 72 },
	[38]	= { id = 50702008, NeedItm = 30504034, NeedNum = 72 },
	[39]	= { id = 50713006, NeedItm = 30504034, NeedNum = 72 },
	[40]	= { id = 50713004, NeedItm = 30504034, NeedNum = 72 },
}
x000077_g_BeiYeJin = {30505254,30505258}
x000077_g_ShuiXuanJin = 20700074 --水玄晶
x000077_g_MuXuanJin = 30900098 --木玄晶
x000077_g_HuoXuanJin = 20700065 --火玄晶
x000077_g_JinXuanJin = 20800047 --金玄晶
--**********************************
--事件交互入口
--**********************************
function x000077_OnDefaultEvent( sceneId, selfId,targetId )

	BeginEvent(sceneId)
	
		AddNumText( sceneId, x000077_g_ControlScript, "用宝石碎片兑换4级宝石", 6, 100 )
		AddNumText( sceneId, x000077_g_ControlScript, "用宝石碎片兑换5级宝石", 6, 200 )
		AddNumText( sceneId, x000077_g_ControlScript, "用宝石碎片兑换6级宝石", 6, 300 )
		AddNumText( sceneId, x000077_g_ControlScript, "用宝石碎片兑换7级宝石", 6, 400 )
		--贝叶经残片开放
		AddNumText( sceneId, x000077_g_ControlScript, "#{CJG_090413_33}", 6, 500 )
		--玄晶奖励兑换开放 2019-8-23 09:17:15 逍遥子
		AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_13}", 6, 600 )
		AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_111025_01}", 6, 700 )
		AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_05}", 6, 800 )
		AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_20}", 6, 900 )
		
		AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_14}", 11, 1000 )
		AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_111025_02}", 11, 1001 )
		AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_06}", 11, 1002 )
		AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_19}", 11, 1003 )
		
		
	  if CallScriptFunction( x000077_g_ControlScript, "CheckRightTime", sceneId) == 1 then
			AddText(sceneId, "#{CHRISTMAS_LUOYANG_HTJS_1}")
			CallScriptFunction( x000077_g_ControlScript, "OnEnumerate",sceneId, selfId, targetId )
		else
			local	i=random(0,1)
		  if	i<=0	 then
			  AddText(sceneId,"#{OBJ_luoyang_0023}")
		  else
			  AddText(sceneId,"多么大富大贵的宝相啊！你这么有福的人不介意付十两卦金吧？")
		  end
		end		
			
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

function x000077_OnEventRequest( sceneId, selfId, targetId, eventId )

	local key = GetNumText();
	if 100 == key or 200 == key or 300 == key or 400 == key then
		BeginEvent(sceneId)
		AddText( sceneId, "#{CHANGE_BAOSHI_KONGMIMG}" )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换虎眼石", 6, 1 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换猫眼石", 6, 2 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换紫玉", 6, 3 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换祖母绿", 6, 4 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换纯净蓝晶石", 6, 5 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换纯净红晶石", 6, 6 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换纯净黄晶石", 6, 7 + key )
		AddNumText( sceneId, x000077_g_ControlScript, "兑换纯净绿晶石", 6, 8 + key )
		--AddNumText( sceneId, x000077_g_ControlScript, "兑换血精石", 6, 9 + key )
		--AddNumText( sceneId, x000077_g_ControlScript, "兑换红宝石", 6, 10 + key )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
	else
		if key == 500 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{CJG_090413_34}" )
				AddNumText( sceneId, x000077_g_ControlScript, "#{CJG_090413_38}", 6, 1 + key )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		--水玄晶
		if key == 600 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{XFQXZ_150325_15}" )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_16}", 6, 1 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_17}", 6, 2 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_18}", 6, 3 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_41}", 6, 4 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_19}", 6, 5 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_20}", 6, 6 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQXZ_150325_21}", 6, 7 + key )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		--木玄晶
		if key == 700 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{XBXYH_111025_10}" )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_111025_06}", 6, 1 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_111025_07}", 6, 2 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_111025_08}", 6, 3 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_111025_09}", 6, 4 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_130506_1}", 6, 5 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XBXYH_130506_2}", 6, 6 + key )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		--火玄晶
		if key == 800 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{XFQ_140210_07}" )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_08}", 6, 1 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_09}", 6, 2 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_10}", 6, 3 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_11}", 6, 4 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_12}", 6, 5 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_13}", 6, 6 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{XFQ_140210_26}", 6, 7 + key )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		--金玄晶
		if key == 900 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{QXMZ_160219_21}" )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_22}", 6, 1 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_23}", 6, 2 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_24}", 6, 3 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_25}", 6, 4 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_26}", 6, 5 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_27}", 6, 6 + key )
				AddNumText( sceneId, x000077_g_ControlScript, "#{QXMZ_160219_28}", 6, 7 + key )
			EndEvent( sceneId )
			DispatchEventList( sceneId, selfId, targetId )
			return
		end
		if key == 1000 then
			x000077_MsgBox( sceneId, selfId, targetId, "#{XFQXZ_150325_22}" )
			return
		end
		if key == 1001 then
			x000077_MsgBox( sceneId, selfId, targetId, "#{XBXYH_111025_03}" )
			return
		end
		if key == 1002 then
			x000077_MsgBox( sceneId, selfId, targetId, "#{XFQ_140210_25}" )
			return
		end
		if key == 1003 then
			x000077_MsgBox( sceneId, selfId, targetId, "#{QXMZ_160219_18}" )
			return
		end
		
		x000077_OnMyChange( sceneId, selfId, targetId, key )		
	end
	
	if eventId == x000077_g_ControlScript then
		CallScriptFunction( x000077_g_ControlScript, "OnDefaultEvent",sceneId, selfId, targetId )
		return
	end

end


--**********************************
--兑换
--**********************************
function x000077_OnMyChange( sceneId, selfId, targetId, key )

	local num = floor(key/100);
	local numMod = mod(key,100);
	local index = (num-1)*10 + numMod
	--贝叶经特写 2019-8-23 09:13:10 逍遥子
	if num == 5 then
		if LuaFnMtl_GetCostNum(sceneId,selfId,x000077_g_BeiYeJin[1],x000077_g_BeiYeJin[2]) < 40 then
			x000077_MsgBox( sceneId, selfId, targetId, "#{CJG_090413_35}" )
			return
		end
		if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
			x000077_MsgBox( sceneId, selfId, targetId, "#{CJG_090413_36}" )
			return
		end
		
		local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,40,x000077_g_BeiYeJin[1],x000077_g_BeiYeJin[2])
		if nRet ~= 1 then
			BeginEvent( sceneId )
				AddText( sceneId, StringTable_GetData(347) )
			EndEvent( sceneId )
			DispatchMissionTips( sceneId, selfId )
			return
		end
		TryRecieveItem( sceneId, selfId, 30501171, 1)
		
		x000077_MsgBox( sceneId, selfId, targetId, "#{CJG_090413_37}" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
		return
	end
	--水玄晶特写 2019-8-23 09:27:29 逍遥子
	if num == 6 then
		local nExchangeTable = {
			[1] = {ErrorStr = "#{XFQXZ_150325_23}",nPrizeItem = 20700062,nPrizeItemNum = 1,needItemNum = 1}, --离火
			[2] = {ErrorStr = "#{XFQXZ_150325_24}",nPrizeItem = 30008120,nPrizeItemNum = 1,needItemNum = 3}, --马贼密宝
			[3] = {ErrorStr = "#{XFQXZ_150325_25}",nPrizeItem = 30008127,nPrizeItemNum = 1,needItemNum = 9}, --小玄灵丹
			[4] = {ErrorStr = "#{XFQXZ_150325_42}",nPrizeItem = 20700062,nPrizeItemNum = 10,needItemNum = 10}, --离火 10
			[5] = {ErrorStr = "#{XFQXZ_150325_26}",nPrizeItem = 38001197,nPrizeItemNum = 1,needItemNum = 15}, --聚神功力丹
			[6] = {ErrorStr = "#{XFQXZ_150325_27}",nPrizeItem = 38000637,nPrizeItemNum = 1,needItemNum = 250}, --紫体符
			[7] = {ErrorStr = "#{XFQXZ_150325_28}",nPrizeItem = 38000636,nPrizeItemNum = 1,needItemNum = 1250}, --橙体符
		}
		if LuaFnGetAvailableItemCount(sceneId, selfId,x000077_g_ShuiXuanJin) < nExchangeTable[numMod].needItemNum then
			x000077_MsgBox( sceneId, selfId, targetId, nExchangeTable[numMod].ErrorStr)
			return
		end
		BeginAddItem( sceneId )
		AddItem( sceneId,nExchangeTable[numMod].nPrizeItem,nExchangeTable[numMod].nPrizeItemNum)
		if EndAddItem( sceneId, selfId ) > 0 then
			if LuaFnDelAvailableItem( sceneId, selfId,x000077_g_ShuiXuanJin,nExchangeTable[numMod].needItemNum) == 1 then
				AddItemListToHuman( sceneId, selfId )
				--小电视
				local str = format( "#Y诸葛孔亮#P欣慰的接过了#{_INFOUSR%s}#P手中的#G%s#P个#{_ITEMINFO20700074}，满意地说道：“既然你有如此诚意，那老夫就将这#G%s#P赠与你作为回报。",
							GetName(sceneId,selfId),
							nExchangeTable[numMod].needItemNum,
							GetItemName(sceneId,nExchangeTable[numMod].nPrizeItem))
				AddGlobalCountNews( sceneId,str)
			else
				x000077_MsgBox( sceneId, selfId, targetId, "    扣除物品失败！" )
				return
			end
		else
			x000077_MsgBox( sceneId, selfId, targetId, "#{XFQXZ_150325_29}" )
			return
		end
	end
	--木玄晶特写 2019-8-23 10:42:38 逍遥子
	if num == 7 then
		local nExchangeTable = {
			[1] = {ErrorStr = "#{XBXYH_111025_11}",nPrizeItem = 20310166,nPrizeItemNum = 1,needItemNum = 1}, --金蚕丝
			[2] = {ErrorStr = "#{XBXYH_111025_12}",nPrizeItem = 30008120,nPrizeItemNum = 1,needItemNum = 3}, --马贼密宝
			[3] = {ErrorStr = "#{XBXYH_111025_13}",nPrizeItem = 30008127,nPrizeItemNum = 1,needItemNum = 9}, --小玄灵丹
			[4] = {ErrorStr = "#{XBXYH_111025_14}",nPrizeItem = 30900045,nPrizeItemNum = 1,needItemNum = 20}, --天罡强化露
			[5] = {ErrorStr = "#{XBXYH_130506_3}",nPrizeItem = 38000637,nPrizeItemNum = 1,needItemNum = 250}, --紫体符
			[6] = {ErrorStr = "#{XBXYH_130506_4}",nPrizeItem = 38000636,nPrizeItemNum = 1,needItemNum = 1250}, --橙体符
		}
		if LuaFnGetAvailableItemCount(sceneId, selfId,x000077_g_MuXuanJin) < nExchangeTable[numMod].needItemNum then
			x000077_MsgBox( sceneId, selfId, targetId, nExchangeTable[numMod].ErrorStr)
			return
		end
		BeginAddItem( sceneId )
		AddItem( sceneId,nExchangeTable[numMod].nPrizeItem,nExchangeTable[numMod].nPrizeItemNum)
		if EndAddItem( sceneId, selfId ) > 0 then
			if LuaFnDelAvailableItem( sceneId, selfId,x000077_g_MuXuanJin,nExchangeTable[numMod].needItemNum) == 1 then
				AddItemListToHuman( sceneId, selfId )
				--小电视
				local str = format( "#Y诸葛孔亮#P欣慰的接过了#{_INFOUSR%s}#P手中的#G%s#P个#{_ITEMINFO30900098}，满意地说道：“既然你有如此诚意，那老夫就将这#G%s#P赠与你作为回报。",
							GetName(sceneId,selfId),
							nExchangeTable[numMod].needItemNum,
							GetItemName(sceneId,nExchangeTable[numMod].nPrizeItem))
				AddGlobalCountNews( sceneId,str)
			else
				x000077_MsgBox( sceneId, selfId, targetId, "    扣除物品失败！" )
				return
			end
		else
			x000077_MsgBox( sceneId, selfId, targetId, "#{XFQXZ_150325_29}" )
			return
		end
	end
	--火玄晶特写 2019-8-23 10:42:38 逍遥子
	if num == 8 then
		local nExchangeTable = {
			[1] = {ErrorStr = "#{XFQ_140210_15}",nPrizeItem = 20700062,nPrizeItemNum = 1,needItemNum = 1}, --离火
			[2] = {ErrorStr = "#{XFQ_140210_16}",nPrizeItem = 20700062,nPrizeItemNum = 10,needItemNum = 9}, --离火 10
			[3] = {ErrorStr = "#{XFQ_140210_17}",nPrizeItem = 20502003,nPrizeItemNum = 1,needItemNum = 21}, --3级秘银
			[4] = {ErrorStr = "#{XFQ_140210_18}",nPrizeItem = 20501003,nPrizeItemNum = 1,needItemNum = 21}, --3级棉布
			[5] = {ErrorStr = "#{XFQ_140210_19}",nPrizeItem = 20502004,nPrizeItemNum = 1,needItemNum = 120}, --4级秘银
			[6] = {ErrorStr = "#{XFQ_140210_20}",nPrizeItem = 20501004,nPrizeItemNum = 1,needItemNum = 120}, --4级棉布
			[7] = {ErrorStr = "#{XFQ_140210_27}",nPrizeItem = 38000636,nPrizeItemNum = 1,needItemNum = 1000}, --橙体符
		}
		if LuaFnGetAvailableItemCount(sceneId, selfId,x000077_g_HuoXuanJin) < nExchangeTable[numMod].needItemNum then
			x000077_MsgBox( sceneId, selfId, targetId, nExchangeTable[numMod].ErrorStr)
			return
		end
		BeginAddItem( sceneId )
		AddItem( sceneId,nExchangeTable[numMod].nPrizeItem,nExchangeTable[numMod].nPrizeItemNum)
		if EndAddItem( sceneId, selfId ) > 0 then
			if LuaFnDelAvailableItem( sceneId, selfId,x000077_g_HuoXuanJin,nExchangeTable[numMod].needItemNum) == 1 then
				AddItemListToHuman( sceneId, selfId )
				--小电视
				local str = format( "#Y诸葛孔亮#P欣慰的接过了#{_INFOUSR%s}#P手中的#G%s#P个#{_ITEMINFO20700065}，满意地说道：“既然你有如此诚意，那老夫就将这#G%s#P赠与你作为回报。",
							GetName(sceneId,selfId),
							nExchangeTable[numMod].needItemNum,
							GetItemName(sceneId,nExchangeTable[numMod].nPrizeItem))
				AddGlobalCountNews( sceneId,str)
			else
				x000077_MsgBox( sceneId, selfId, targetId, "    扣除物品失败！" )
				return
			end
		else
			x000077_MsgBox( sceneId, selfId, targetId, "#{XFQXZ_150325_29}" )
			return
		end
	end
	--金玄晶特写 2019-8-23 10:49:17 逍遥子
	if num == 9 then
		local nExchangeTable = {
			[1] = {ErrorStr = "#{XFQ_140210_15}",nPrizeItem = 20700062,nPrizeItemNum = 1,needItemNum = 1}, --离火
			[2] = {ErrorStr = "#{XFQ_140210_16}",nPrizeItem = 38000655,nPrizeItemNum = 1,needItemNum = 3}, --功力丹
			[3] = {ErrorStr = "#{XFQ_140210_17}",nPrizeItem = 30008127,nPrizeItemNum = 1,needItemNum = 9}, --小玄灵丹
			[4] = {ErrorStr = "#{XFQ_140210_18}",nPrizeItem = 20700062,nPrizeItemNum = 10,needItemNum = 10}, --离火 10
			[5] = {ErrorStr = "#{XFQ_140210_19}",nPrizeItem = 38001197,nPrizeItemNum = 1,needItemNum = 15}, --聚神功力丹
			[6] = {ErrorStr = "#{XFQXZ_150325_27}",nPrizeItem = 38000637,nPrizeItemNum = 1,needItemNum = 250}, --紫体符
			[7] = {ErrorStr = "#{XFQXZ_150325_28}",nPrizeItem = 38000636,nPrizeItemNum = 1,needItemNum = 1250}, --橙体符
		}
		if LuaFnGetAvailableItemCount(sceneId, selfId,x000077_g_JinXuanJin) < nExchangeTable[numMod].needItemNum then
			x000077_MsgBox( sceneId, selfId, targetId,"    兑换#Y"..GetItemName(sceneId,nExchangeTable[numMod].nPrizeItem).."#W需要消耗#G"..nExchangeTable[numMod].needItemNum.."#W个#Y金玄晶#W，您背包中未锁定的金玄晶数量不足。")
			return
		end
		BeginAddItem( sceneId )
		AddItem( sceneId,nExchangeTable[numMod].nPrizeItem,nExchangeTable[numMod].nPrizeItemNum)
		if EndAddItem( sceneId, selfId ) > 0 then
			if LuaFnDelAvailableItem( sceneId, selfId,x000077_g_JinXuanJin,nExchangeTable[numMod].needItemNum) == 1 then
				AddItemListToHuman( sceneId, selfId )
				--小电视
				local str = format( "#Y诸葛孔亮#P欣慰的接过了#{_INFOUSR%s}#P手中的#G%s#P个#{_ITEMINFO20800047}，满意地说道：“既然你有如此诚意，那老夫就将这#G%s#P赠与你作为回报。",
							GetName(sceneId,selfId),
							nExchangeTable[numMod].needItemNum,
							GetItemName(sceneId,nExchangeTable[numMod].nPrizeItem))
				AddGlobalCountNews( sceneId,str)
			else
				x000077_MsgBox( sceneId, selfId, targetId, "    扣除物品失败！" )
				return
			end
		else
			x000077_MsgBox( sceneId, selfId, targetId, "#{XFQXZ_150325_29}" )
			return
		end
	end
	local unt = x000077_g_ChangeLst[index]
	
	--行为日志
	
	if  unt == nil then
		return
	end
	
	if LuaFnGetAvailableItemCount( sceneId, selfId, unt.NeedItm ) < unt.NeedNum then
	
		local strMsg = format("兑换#H#{_ITEM%d}#W需要72个#H#{_ITEM%d}#W，您的材料不足。", unt.id, unt.NeedItm)
		
		x000077_MsgBox( sceneId, selfId, targetId, strMsg )
		return
	end
	
	BeginAddItem( sceneId )
	AddItem( sceneId, unt.id, 1 )
	if EndAddItem( sceneId, selfId ) > 0 then
		if LuaFnDelAvailableItem( sceneId, selfId, unt.NeedItm, unt.NeedNum ) == 1 then
			AddItemListToHuman( sceneId, selfId )
		else
			x000077_MsgBox( sceneId, selfId, targetId, "    扣除物品失败！" )
			return
		end
	else
		x000077_MsgBox( sceneId, selfId, targetId, "    对不起，您的背包已满，无法兑换。" )
		return
	end
	
	local strMsg = format("兑换成功，你获得了#H#{_ITEM%d}#W", unt.id)
	
	x000077_MsgBox( sceneId, selfId, targetId, strMsg )
	
	--行为日志
	local strLog =  format( "change gem gem:%d gem scrap:%d", unt.id, unt.NeedItm)
	AuditChangeGem(sceneId, selfId, strLog)
	  
	--local	szTran	= GetItemTransfer( sceneId, selfId, 0 )
	--local szUser	= "#{_INFOUSR"..GetName( sceneId, selfId ).."}"
	--local szItem	= "#{_INFOMSG"..szTran.."}"
	--local	szMsg		= format( "#W%s#cff99cc历尽千辛为#G洛阳（111，163）#Y龚彩丽#cff99cc找齐了#Y古瓷碎片#cff99cc，龚彩丽献上%s作为感谢。", szUser, szItem )
	--x000077_MsgBox( sceneId, selfId, targetId, "    您成功的兑换了"..GetItemName( sceneId, unt.id ).."。" )
	--BroadMsgByChatPipe( sceneId, selfId, szMsg, 4 )

end

--**********************************
--Message Box
--**********************************
function x000077_MsgBox( sceneId, selfId, targetId, str )

	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
	
end
