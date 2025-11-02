--提现相关玩法数据站 Q546528533

--脚本号
x229026_g_scriptId = 229026

--**********************************
----////////开服时候需要重置的信息（先不管了吧）
          --LuaFnRewashEquipAttr(sceneId,selfId,0)---////手工装备属性重置
		  
		  --LuaFnGetEquipAttrDataByIndex(sceneId,selfId,nPos,i) --///////获取装备属性详细参数（返回参数ID和Val），这里用作重洗后属性显示参数使用
		  ---0  血上限
		  ---3  气上限
		  ---6  冰攻击
		  ---7  冰抗性		  
		  ---9  火攻击
		  ---10 火抗性
		  ---12 玄攻击
		  ---13 玄抗性
		  ---15 毒攻击
		  ---16 毒抗性
		  ---19 外功攻击
		  ---22 外功防御
		  ---26 内功攻击
		  ---29 内功防御
		  ---35 命中
		  ---36 闪避
		  ---37 会心
		  ---42 力量
		  ---43 灵气
		  ---44 体力
		  ---45 定力
		  ---46 身法
		  ---48 所有属性
		  ---/////注释下，其余的参数手工暂时不需要。这里就不做声明了
		  
	--local nTestEcho = ""	
	--local nAttrTypeTab,nAttrValTab = {},{};
	--for i = 0,15 do
	--	nAttrTypeTab[i + 1],nAttrValTab[i + 1] = LuaFnGetEquipAttrDataByIndex(sceneId,selfId,nPos,i)
	--	if nAttrTypeTab[i + 1] ~= -1 then
	--		nTestEcho = nTestEcho.."nAttrType "..nAttrTypeTab[i + 1].." nAttrVal "..nAttrValTab[i + 1].."\n"
	--	end
	--end		  
     --    AddGlobalCountNews( sceneId,nTestEcho)
function LuaFnGetHumPos(sceneId,selfId,ret)
	if LuaFnGetMaterialBagSpace(sceneId, selfId) < ret  then
		x229026_NotifyTip( sceneId, selfId, "材料栏要至少"..ret.."个空格，请确认" )
		return 1
	end
	if LuaFnGetPropertyBagSpace(sceneId, selfId) < ret  then
		x229026_NotifyTip( sceneId, selfId, "道具栏要至少"..ret.."个空格，请确认" )
		return 1
	end    
	return 0
end
--**********************************
-- 增加一个金坷垃的调用吧，后面就不用那么麻烦了
--**********************************
function LuaFnJinKeLa(sceneId,selfId,nType,nNum) --1为读取 2为增加 3为减少 后面是写入值
    local JinKeLa = GetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie)
    if nType == 1 then
	   return JinKeLa
	end
	if nType == 2 then
	   SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,JinKeLa+nNum)
	   return -1 
	end
	if nType == 3 then
	   SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,JinKeLa-nNum)
	   return -1 
	end 	
end

function x229026_CheckPlayerBankIsok(sceneId,selfId)
   local handle = openfile("./NewBank/"..tostring(LuaFnObjId2Guid(sceneId,selfId))..".txt", "w")---这里直接开通银行吧，懒得去写什么密码界面了
   if handle == nil then
		write(handle,"")
	    closefile(handle)      
   else
      closefile(handle)
      return
   end
end

--**********************************
-- 脚本中转中心
--**********************************
function x229026_OpenJZServerNewData(sceneId,selfId,arg1,arg2,arg3,arg4,arg5,arg6,arg7)--差不多就行了
         --TryRecieveItem(sceneId,selfId,30505706,1)
		--LuaFnCreateMonster(1, 15207, 162, 150, 3, -1, 894075 )
		--SetMissionData(sceneId,selfId,MD_PayRewardButtonState,0)
		--SetMissionData(sceneId,selfId,MD_PayRewardPrzie,0)

		 if arg1 == 1 then--/////彩票
		    -- x229026_OpenFuLiCaiPiao(sceneId,selfId)
			DispatchUICommand(sceneId,selfId, 20191218)
		    return
		 end
		 if arg1 == 2 then--/////先做市场吧，这里懒得重写数据结构，能借鉴的借鉴下
		    x229026_OpenYuanbaoMaske(sceneId,selfId)
		    return
		 end		 
		 if arg1 == 3 then--/////玩家银行中心
		    x229026_CheckPlayerBankIsok(sceneId,selfId)
		    x229026_OpenNewBank(sceneId,selfId)
		    return
		 end
		 if arg1 == 4 then--/////背包快捷每日按钮
            DispatchUICommand(sceneId,selfId,8898532)
		    return
		 end
		 --///////////////////5往后都是功能性
		 if arg1 == 5 then--///////打开彩票界面
		    x229026_Get3DCilen(sceneId,selfId,arg2,arg3,arg4)
		    return
		 end
		 if arg1 == 6 then--///////领取彩票奖励
		    x229026_Get3DCilenGift(sceneId,selfId)
		    return
		 end
		 if arg1 == 7 then--///////市场管理商品
		    x229026_Management_market(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 8 then--///////市场上架商品
		    x229026_Goods_on_shelves(sceneId,selfId,arg2,arg3,arg4)
		    return
		 end
		 if arg1 == 9 then--///////市场翻页
		    x229026_YuanBaoMarsketpage(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 10 then--///////市场购买
		    x229026_BuyToYuanBao(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 11 then--///////市场物品管理翻页
		    x229026_MarketSalePage(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 12 then--///////市场物品取回
		    x229026_MarketSaleGetItem(sceneId,selfId,arg2)
		    return
		 end
		 
		 if arg1 == 13 then--///////执行玩家间的转账  ----[BUG 162]屏蔽掉以恢复金坷垃转账
		    --================================================================================================================
			--////这里做一个简单的发送GM道具的功能
			--////GM名字和GUID判断，GUID就是收款号，收款码界面里面输入需要的物品数量，转账金额可以写物品ID/////给自己刷道具
			--////收款码写对方的GUID，下面写物品ID，/////给同场景的玩家刷，就懒得重写UI了 点一次刷一个，///切记 10个就点10次
			--////以下为GM刷道具代码，屏蔽就可以恢复金坷垃转账，取消屏蔽后转账功能就会失效！！ BY 易青 2021-2-19 22:21:44 
			--================================================================================================================
			-- local isGM = x229026_IsGmok(sceneId,selfId,arg2)
			-- if isGM > 0  then
			   -- x229026_OnLineGM(sceneId,selfId,arg2,arg3,isGM)
               -- return
			-- end
		    x229026_NewBankToPlayer(sceneId,selfId,arg2,arg3) --金坷垃转账功能
		    return
		 end
		 
		 if arg1 == 14 then--///////提现到账户
		    x229026_NewBankTiXian(sceneId,selfId,arg2,arg3,arg4,arg5)
		    return
		 end
		 if arg1 == 15 then--///////提现到账户
		    x229026_ShouQutoPlayer(sceneId,selfId)
		    return
		 end
		 if arg1 == 16 then--///////提现到账户
		    x229026_ShouGong(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 17 then--///////珍兽单人繁殖修复。。。这里不开放吧，不能继承成长和不能有繁殖信息
		    CallScriptFunction( 800103, "OnSignalPetProcreateRegister", sceneId, selfId, arg2,arg3)
		    return
		 end
		 if arg1 == 18 then--///////手工装备属性重洗
		    x229026_EquipAttributeChange(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 19 then--///////获取装备属性
		    x229026_EquipAttrChangeForUI(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 20 then--///////新排行榜，数据刷新。1-5
		    x229026_SetPaiHang(sceneId,selfId,arg2)
		    return
		 end
		 if arg1 == 21 then--///////刷新自己的评分（废弃，这里写到和帮会的一起刷新了）
		    x229026_SetMyGuidCordText(sceneId,selfId)
		    return
		 end
		 if arg1 == 22 then--///////获得自己帮会所有人的评分
		    x229026_GetMyGuidAllCord(sceneId,selfId)
		    return
		 end		 
		 if arg1 == 23 then--///////寻奇使用物品。
		    x229026_XunQiItemParam(sceneId,selfId)
		    return
		 end		 
		 if arg1 == 24 then--///////抽奖获得天工铲特写
		    x229026_TianGongChanItemParam(sceneId,selfId)
		    return
		 end
		 if arg1 == 25 then--///////抽奖获得天工铲特写
			x229026_ChouJiang(sceneId,selfId,arg2)
		    return
		 end		 
		 if arg1 == 26 then--///////购买抽奖券


		    x229026_ChouJiangBuyItem(sceneId,selfId,arg2)
		    return
		 end		 
		 if arg1 == 27 then--///////通知服务端可以发奖励了
		    x229026_SetChouJiangItme(sceneId,selfId)
		    return
		 end		
		 if arg1 == 28 then--///////每日充值请求按钮状态
		    x229026_PayReward_UpdateButtonReq(sceneId,selfId)
		    return
		 end		
		 if arg1 == 29 then--///////每日充值请求按钮状态
		    x229026_PayReward_GetNewPrizes(sceneId,selfId,arg2)
		    return
		 end		
		 if arg1 == 30 then--///////帮会捐献
		    CallScriptFunction( 805012, "PutGuildMoney", sceneId, selfId, arg2*10000)
		    return
		 end		
		 
end


--**********************************
-- 每日充值请求按钮状态
--**********************************
function x229026_PayReward_GetNewPrizes(sceneId,selfId,arg2)
         local anniu = GetMissionData(sceneId,selfId,MD_PayRewardButtonState)
         local jinrichongzhi = GetMissionData(sceneId,selfId,MD_PayRewardPrzie)
         local anniutable = {mod(floor(anniu/1000),10),mod(floor(anniu/100),10),mod(floor(anniu/10),10),mod(anniu,10)}	-- 100,50,30,10
		 local chongzhi = {10,30,50,100}
		 local itemNum = {8,12,16,20}
		 if anniutable[arg2] == 2 then
		    x229026_NotifyTip(sceneId,selfId,"已经领取过了")
		    return
		 end		 
         for i = 1,4 do
		    if jinrichongzhi >= chongzhi[i] and anniutable[i] == 0 then
			   anniutable[i] = 1		       		   
			end
		 end
		 --SetMissionData(sceneId,selfId,MD_PayRewardButtonState,(anniutable[1]*1000)+(anniutable[2]*100)+(anniutable[3]*10)+(anniutable[4]))	
		 if anniutable[arg2] ~= 1 then
		    x229026_NotifyTip(sceneId,selfId,"无法领取")
		    return
		 end
		 if jinrichongzhi < chongzhi[arg2] then
		    x229026_NotifyTip(sceneId,selfId,"今日充值不够领取条件")
		    return
		 end
		 local g_myitemlist = {
							  [ 1 ] = {{item=20700054,num=20},{item=20700054,num=20},{item=30103056,num=1},{item=38000347,num=1},},
							  [ 2 ] = {{item=20310166,num=40},{item=20310166,num=40},{item=31000004,num=1},{item=38000347,num=1},},
							  [ 3 ] = {{item=20700054,num=40},{item=20700054,num=40},{item=38000539,num=1},{item=38000347,num=1},},
							  [ 4 ] = {{item=20310101,num=1 },{item=20310102,num=1 },{item=38001375,num=1},{item=38000539,num=1},},
							  }	 
		 for i = 1,getn(g_myitemlist[arg2])do
           for k = 1,g_myitemlist[arg2][i].num do
		      local nPos = TryRecieveItem(sceneId,selfId,g_myitemlist[arg2][i].item,1)
			  LuaFnItemBind(sceneId,selfId,nPos)
		   end	 
		 end
		 anniutable[arg2] = 2
		 local newanniu = (anniutable[1]*1000)+(anniutable[2]*100)+(anniutable[3]*10)+(anniutable[4])
		 SetMissionData(sceneId,selfId,MD_PayRewardButtonState,newanniu)
		 x229026_NotifyTip(sceneId,selfId,"领取成功")
		 x229026_PayReward_UpdateButtonReq(sceneId,selfId)
		 AddGlobalCountNews(sceneId,"#H#{_INFOUSR"..GetName(sceneId,selfId).."}每日充值"..chongzhi[arg2].."元，成功领取了大量奖励。")
end

function x229026_PayReward_UpdateButtonReq(sceneId,selfId)
         local anniu = GetMissionData(sceneId,selfId,MD_PayRewardButtonState)        
         local jinrichongzhi = GetMissionData(sceneId,selfId,MD_PayRewardPrzie)
		 local anniutable = {mod(floor(anniu/1000),10),mod(floor(anniu/100),10),mod(floor(anniu/10),10),mod(anniu,10)}
		 local chongzhi = {10,30,50,100}
         for i = 1,4 do
		    if jinrichongzhi >= chongzhi[i] and anniutable[i] == 0 then
			   anniutable[i] = 1		       		   
			end
		 end
				BeginUICommand(sceneId)
	            UICommand_AddInt( sceneId,anniutable[1])
	            UICommand_AddInt( sceneId,anniutable[2])
	            UICommand_AddInt( sceneId,anniutable[3])
	            UICommand_AddInt( sceneId,anniutable[4])
	            UICommand_AddInt( sceneId,jinrichongzhi)
	            EndUICommand(sceneId)
	            DispatchUICommand(sceneId,selfId,88985321)
end

--**********************************
-- 激情抽奖、通知服务端可以发奖励了
--**********************************
function x229026_SetChouJiangItme(sceneId,selfId)--通知服务端可以发奖励了
       local nItem = tonumber(LuaFnGetGlobalPlayerData(sceneId,selfId,1))
	   if LuaFnGetGlobalPlayerData(sceneId,selfId,2) ~= nil and tonumber(LuaFnGetGlobalPlayerData(sceneId,selfId,2)) > 0 then
	       local itemname = {}
		   for i = 1,5 do
		      local pos = TryRecieveItem(sceneId,selfId,tonumber(LuaFnGetGlobalPlayerData(sceneId,selfId,i)),1)
	          if tonumber(LuaFnGetGlobalPlayerData(sceneId,selfId,i)) == 38004041 then
	            x229026_TianGongChanItemParam(sceneId,selfId,pos)
	          end
              itemname[i] = GetItemName(sceneId,tonumber(LuaFnGetGlobalPlayerData(sceneId,selfId,i)))			  
			  LuaFnItemBind(sceneId,selfId,pos)
		   end
		   AddGlobalCountNews(sceneId,"#c00ffff#{_INFOUSR"..GetName(sceneId,selfId).."}通过激情夺宝5连抽，幸运的获得了大量的珍稀道具"..itemname[1]..","..itemname[2]..","..itemname[3]..","..itemname[4]..","..itemname[5].."!") 
	   for i = 1,5 do
	      LuaFnSetGlobalPlayerData(sceneId,selfId,i,0)
	   end		   
	   return
	   end
	   for i = 1,5 do
	      LuaFnSetGlobalPlayerData(sceneId,selfId,i,0)
	   end

	   local nPos = TryRecieveItem(sceneId,selfId,nItem,1)
	   if nItem == 38004041 then
	      x229026_TianGongChanItemParam(sceneId,selfId,nPos)
	   end	   
	   LuaFnItemBind(sceneId,selfId,nPos)
   AddGlobalCountNews(sceneId,"#c00ffff#{_INFOUSR"..GetName(sceneId,selfId).."}通过激情夺宝，幸运的获得珍稀道具#{_INFOMSG"..GetBagItemTransfer( sceneId, selfId, nPos ).."}！")   
end

function x229026_ChouJiangBuyItem(sceneId,selfId,arg2)
     local Have = LuaFnJinKeLa(sceneId,selfId,1)
	 if Have < arg2 then
	    x229026_NotifyTip(sceneId,selfId,"金坷垃不足以支付")
	    return
	 end
	 LuaFnJinKeLa(sceneId,selfId,3,arg2)
	 for i =1,arg2 do
	    TryRecieveItem(sceneId,selfId,38002203,1)
	 end
end

function x229026_ChouJiang(sceneId,selfId,arg2)
local nItemTable = {
			30900130,
			38004041,
			30900131,
			38000347,
			38004041,
			38000347,
			20310101,
			38004041,
			38001375,
			30900132,
			38004041,
			30900131,
			38001098,
			38004041,
			38000347,
			30900131,
			38004041,
			30900131,
			30008089,
			38004041,
			38000347,
			20310101,
			30900131,
			30103056,
			38004041,
			30900131,
			38000347,
			38001375,
			38001097,
			30900131,
			38004041,
			30900131,
			30900131,
			38004041,
			20310102,
			30008088,
			30900132,
			20310102,
			38004041,
			}  
         if GetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM) >= 100 then
		    x229026_NotifyTip(sceneId,selfId,"今日抽奖已达100次上限，请明日再来")
		    return
		 end
         if arg2 == 1 then---单次抽奖部分
			local ret =  LuaFnGetHumPos(sceneId,selfId,2) 
			if ret == 1 then
			   return
			end
            local ItemCount = LuaFnGetAvailableItemCount(sceneId,selfId,38002203)			
		    if ItemCount < 1 then--背包没有抽奖券通知购买
			   	BeginUICommand(sceneId)
	            UICommand_AddInt( sceneId,1)
	            UICommand_AddInt( sceneId,0)
	            EndUICommand(sceneId)
	            DispatchUICommand(sceneId,selfId,1020200403)
			   return
			end
			if LuaFnDelAvailableItem(sceneId,selfId,38002203,1) ~= 1 then
			   x229026_NotifyTip(sceneId,selfId,"请检查是否拥有抽奖券！或已锁定")
			   return
			end
			local ItemPos = random(1,getn(nItemTable))
			   	--/////通知界面开始摇奖
				BeginUICommand(sceneId)
	            UICommand_AddInt( sceneId,ItemPos)
	            UICommand_AddInt( sceneId,0)
	            EndUICommand(sceneId)
	            DispatchUICommand(sceneId,selfId,1020200404)
				LuaFnSetGlobalPlayerData(sceneId,selfId,1,nItemTable[ItemPos])
				SetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM,GetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM) + 1 )
				BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:今日已抽奖"..GetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM).."次", 0);
		    return
		 end
		 
         if arg2 == 2 then---十连抽
			local ret =  LuaFnGetHumPos(sceneId,selfId,5) 
			if ret == 1 then
			   return
			end
            local ItemCount = LuaFnGetAvailableItemCount(sceneId,selfId,38002203)			
		    if ItemCount < 5 then--背包没有抽奖券通知购买
			   	BeginUICommand(sceneId)
	            UICommand_AddInt( sceneId,5)
	            EndUICommand(sceneId)
	            DispatchUICommand(sceneId,selfId,1020200403)
			   return
			end
			if LuaFnDelAvailableItem(sceneId,selfId,38002203,5) ~= 1 then
			   x229026_NotifyTip(sceneId,selfId,"请检查是否拥有抽奖券！或已锁定")
			   return
			end
			local ItemPosTable = {}
            --////为了达到随机不重复数。
    local ItemPosTable = {}
    for i = 1,5 do
        ItemPosTable[i] = random(1,getn(nItemTable))
    end
    local num,tmp
    for i = 1,5 do
       for k = 1,5 do
          if ItemPosTable[i] == ItemPosTable[k] then
		     ItemPosTable[k] = random(1,getn(nItemTable))
		  end
       end	   
    end			
			--////
			   	--/////通知界面开始摇奖
				BeginUICommand(sceneId)
	            UICommand_AddInt( sceneId,ItemPosTable[1])
	            UICommand_AddInt( sceneId,ItemPosTable[2])
	            UICommand_AddInt( sceneId,ItemPosTable[3])
	            UICommand_AddInt( sceneId,ItemPosTable[4])
	            UICommand_AddInt( sceneId,ItemPosTable[5])
	            EndUICommand(sceneId)
	            DispatchUICommand(sceneId,selfId,1020200404)
				for i = 1,5 do
				LuaFnSetGlobalPlayerData(sceneId,selfId,i,nItemTable[ItemPosTable[i]])
				end
				SetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM,GetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM) + 5 )
				BroadMsgByChatPipe(sceneId, selfId, "@*;SrvMsg;DBD:今日已抽奖"..GetMissionData(sceneId,selfId,MD_DATCHOUJIANGNUM).."次", 0);
		    return
		 end

end

function x229026_TianGongChanItemParam(sceneId,selfId,nPos)
--直接采用挖宝图的坐标位置吧。方便点
         local ret = CallScriptFunction( 229020, "ProduceItemParamDataEx", sceneId, selfId, nPos)
		 if ret == 0 then
		    x229026_NotifyTip(sceneId,selfId,"ERRO！")
		 end
end


--**********************************
-- 天工铲使用物品
--**********************************
function x229026_XunQiItemParam(sceneId,selfId)
         local GitfItemA = {20310101,20310102,10157001,10156001,10156002,38000539,38001375,38000347,10159133,10159134,10159135}
         local GitfItemB = {50601001,50601002,50602001,50602002,50602003,50602004,50603001,50604002,50608001,50611002,50612001,50612002,50612003,50612004,50613004,50613006,50613003,50614001,50613002,50613001}
         local HaveItem = LuaFnGetAvailableItemCount(sceneId,selfId,38004041)
		 if HaveItem < 1 then--没有物品是打不开这个界面的，所以直接断，不用提示
		    return
		 end
		 --背包遍历，扣除对应的物品。
		 local PlayerX,PlayerZ = GetWorldPos(sceneId,selfId)--玩家当前的位置
		 local nPosisOk = -1--坐标场景位置是否oK
		 for i = 0,29 do
		    local nItemIndex = LuaFnGetItemTableIndexByIndex(sceneId,selfId,i)
			if nItemIndex == 38004041 then
			   -- local nscene = GetBagItemParam(sceneId, selfId, i, 4, 2)
			   -- local scenePos = GetBagItemParam(sceneId, selfId, i, 8, 2)
			   -- zPos = floor(scenePos/1000)
			   -- xPos = mod(scenePos,1000)
			   -- local Distance = floor(sqrt((zPos-PlayerX)*(zPos-PlayerX)+(xPos-PlayerZ)*(xPos-PlayerZ)))
			   --修复天工铲只能在洛阳使用且到达坐标后无法使用的文件，详见文件BUG：4 by易青 2021-1-2 22:20:48
			   local nscene = GetBagItemParam(sceneId, selfId, i, 1, 1)
			   local Param1 = GetBagItemParam(sceneId, selfId, i, 3, 1)
			   local Param2 = GetBagItemParam(sceneId, selfId, i, 5, 1)
			   local Distance = floor(sqrt((Param1-PlayerX)*(Param1-PlayerX)+(Param2-PlayerZ)*(Param2-PlayerZ)))
			   if nscene == sceneId and Distance <= 5 then
			      nPosisOk = i
			   end
			end
		 end
         if nPosisOk == -1 then
		    x229026_NotifyTip(sceneId,selfId,"没有到达指定位置或者到达指定坐标"..Distance)
		    return
		 end
		 LuaFnEraseItem(sceneId,selfId,nPosisOk)
		 ---处理奖励物品。这里的话做个暗处理吧。由充值决定几率满回馈玩家才有资格触发最上面的奖励
		 --local nVipLevel,nVipPoint = LuaFnGetAccoutVipLevel(sceneId,selfId)
		 local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT) --by易青 修复VIP
		 local nVipLevel,nVipPoint = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] 修复VIP等级获取 BY 易青
		 local nSelefVale = 10
		 local ItemIndex = random(2)
		 local Insettable = {GitfItemA,GitfItemB}
		 if nVipPoint < 800 then
		    ItemIndex = 2
		 end		 
		 if random(100) < nSelefVale then
		    ItemIndex = Insettable[ItemIndex][random(getn(Insettable[ItemIndex]))]
		 else
		    x229026_NotifyTip(sceneId,selfId,"您什么都没有得到，获得5000元宝慰问奖")
			YuanBao(sceneId,selfId,-1,1,5000)
			if random(100) < 30 then
			    local isboss= random(1,3)
			    for i = 1,isboss do
			       local MonsterID = LuaFnCreateMonster(sceneId, 11353, PlayerX+random(10), PlayerZ+random(10), 22, 259, 501000 )
				   SetCharacterTitle(sceneId, MonsterID, "吞噬玄兽")
				end
				-- 坐标简化
				if tonumber(PlayerX) >= 100 then
					PlayerX = strsub(PlayerX,1,3)
				else
					PlayerX = strsub(PlayerX,1,2)
				end
		
				if tonumber(PlayerZ) >= 100 then
					PlayerZ = strsub(PlayerZ,1,3)
				else
					PlayerZ = strsub(PlayerZ,1,2)
				end

                AddGlobalCountNews(sceneId,"#b#ccc33cc#{_INFOUSR"..GetName(sceneId,selfId).."}在【"..GetSceneName(sceneId).."】"..PlayerX..","..PlayerZ.."附近突遇古墓吞噬玄兽，被打的无法招架！击杀他的玩家可获得9级宝石、8级宝石、五彩晶石、抽奖券！")							   
			end
			return
		 end
		 local nPos = TryRecieveItem(sceneId,selfId,ItemIndex,1)
		 AddGlobalCountNews(sceneId,"#G#{_INFOUSR"..GetName(sceneId,selfId).."}在"..GetSceneName(sceneId).."。顿时鬼火四起，获得#{_INFOMSG"..GetBagItemTransfer( sceneId, selfId, nPos ).."}。")
 
end

--**********************************
-- 获得自己帮会所有人的评分
--**********************************
function x229026_GetMyGuidAllCord(sceneId,selfId)
         x229026_SetMyGuidCordText(sceneId,selfId)
         local MyGuid = GetHumanGuildID(sceneId, selfId)
         local GUIID = LuaFnGetGUID(sceneId,selfId)
		 local handle = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "r")
		 local GuildCordTable = {}
		 local GuildCordName = {}
		 for i =1,25 do
		    GuildCordTable[i] = "0"
		    GuildCordName[i] = "0"
		 end
		 if handle ~= nil then
		    for i = 1,25 do--假设帮会有100个玩家
			   local Data_Line = read(handle, "*l")
			   if Data_Line == nil then
			      break
			   end
               local _,_,isGUIID,isMyEquip = strfind(Data_Line,"(.*)\t(.*)")			   
			   GuildCordTable[i] =  isMyEquip--缩短下字符串的长度
			   GuildCordName[i] = tostring(tonumber(isGUIID) - 1010000000)
			end
			closefile(handle)			 
		 end
		 local GuiLDA = ""--评分
		 local GuiLDB = ""--玩家ID
		 for i = 1 , getn(GuildCordTable) do
		    GuiLDA = GuiLDA..GuildCordTable[i]..","
		    GuiLDB = GuiLDB..GuildCordName[i]..","
		 end
		
	BeginUICommand(sceneId)
	UICommand_AddString( sceneId,GuiLDA) --   评分
	UICommand_AddString( sceneId,GuiLDB) --   玩家ID
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,20200329)		
end

function x229026_SetOutGuidCordText(sceneId,selfId)
---------//////每名玩家在退出帮会的时候就触发这个，去除自己的评分
         local MyGuid = GetHumanGuildID(sceneId, selfId)
		 local GUIID = LuaFnGetGUID(sceneId,selfId)
		 local MyEquip = GetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE_HISTORY)
         local handle = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "r")
		 local GuildCordTable = {}
		 if handle ~= nil then
		    for i = 1,25 do--假设帮会有100个玩家
			   local Data_Line = read(handle, "*l")
			   if Data_Line == nil then
			      break
			   end			   
			   GuildCordTable[i] = Data_Line
			end
			closefile(handle)		
		 end
		 local isMyEquip = 0
         for i = 1, getn(GuildCordTable) do
		    local _,_,isGUIID,isMyEquip = strfind(GuildCordTable[i],"(.*)\t(.*)")
			if isGUIID == MyGuid then--找到了存在自己
			   isMyEquip = i--自己的信息在第几位
			   break
			end
		 end
		 ---////数据重组
		 local nSetFile = ""
		 for i= 1,getn(GuildCordTable) do
		    if isMyEquip ~= i then--排除掉自己的
		       nSetFile = nSetFile..GuildCordTable[i].."\n"
			end
		 end
		 local nhande = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "w")
	   	 write(hande,nSetFile)
	     closefile(nhande)	         
end

--**********************************
-- 刷新自己的评分（废弃，这里写到和帮会的一起刷新了）
--**********************************
function x229026_SetMyGuidCordText(sceneId,selfId)
---------//////每名玩家在打开帮会的时候就触发这个，写入自己的评分，如果存在则修改，如果不存在则增加
         local MyGuid = GetHumanGuildID(sceneId, selfId)
		 if MyGuid < 0 then
		    return
		 end
		 local GUIID = LuaFnGetGUID(sceneId,selfId)
		 local MyEquip = GetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE_HISTORY)
         local handle = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "r")
		 local GuildCordTable = {}
		 if handle == nil then
	        local hande = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "w")
	   	    write(hande,GUIID.."\t"..MyEquip.."\n")
	        closefile(hande)		 
		 else
		    for i = 1,25 do--假设帮会有100个玩家
			   local Data_Line = read(handle, "*l")
			   if Data_Line == nil then
			      break
			   end			   
			   GuildCordTable[i] = Data_Line
			end
			closefile(handle)		
		 end
		 local findselef = 0
         for i = 1, getn(GuildCordTable) do
		    local _,_,isGUIID,isMyEquip = strfind(GuildCordTable[i],"(.*)\t(.*)")
			if tonumber(isGUIID) == GUIID then--找到了存在自己
			   GuildCordTable[i] = tostring(GUIID.."\t"..MyEquip.."")
			   findselef = 1
			   break
			end
		 end
		 if findselef == 0 then
		    GuildCordTable[getn(GuildCordTable)+1] = tostring(GUIID.."\t"..MyEquip.."")--没有找到自己？
		 end
		 ---////数据重组
		 local nSetFile = ""
		 for i= 1,getn(GuildCordTable) do
		    nSetFile = nSetFile..GuildCordTable[i].."\n"
		 end
		 if getn(GuildCordTable) == 0 then
		    nSetFile = GUIID.."\t"..MyEquip.."\n"
		 end		 
		 local nhande = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "w")
	   	 write(nhande,nSetFile)
	     closefile(nhande)			 
end

function x229026_GetMyGuidCordText(sceneId,selfId)
         x229026_SetMyGuidCordText(sceneId,selfId)
         local MyGuid = GetHumanGuildID(sceneId, selfId)
         local GUIID = LuaFnGetGUID(sceneId,selfId)
		 local handle = openfile("./XYD_DataBase/GuidCord/"..MyGuid..".txt", "r")
		 local GuildCordTable = {}
		 for i =1,25 do
		    GuildCordTable[i] = "0"
		 end
		 if handle ~= nil then
		    for i = 1,25 do--假设帮会有100个玩家
			   local Data_Line = read(handle, "*l")
			   if Data_Line == nil then
			      break
			   end
               local _,_,isGUIID,isMyEquip = strfind(Data_Line,"(.*)\t(.*)")			   
			   GuildCordTable[i] =  isMyEquip--缩短下字符串的长度
			end
			closefile(handle)			 
		 end
		 local MyGuidCord = 0--评分
		 for i = 1 , getn(GuildCordTable) do
		    MyGuidCord = MyGuidCord + tonumber(GuildCordTable[i])--所有成员的总分
		 end		 
   return MyGuidCord
end

function x229026_GetCordText(sceneId,selfId,arg2)
    local GetConstn = {"EquipCord.txt","GemCord.txt","PayCord.txt","XiuLianCord.txt","JiShaCord.txt","GuildCord.txt"}
	local MingCi = 0
	local Guid = LuaFnGetGUID(sceneId,selfId)
    local handle = openfile("./XYD_DataBase/NewPaiHang/"..GetConstn[arg2], "r")
	local Str = {"","","","","","","","","",""}
	local MiStr = {}
	if handle ~= nil then
	   for i = 1,10 do
	   local Data_Line = read(handle, "*l")
	      if Data_Line ~= "" and Data_Line ~= nil then	      
		     Str[i] = Data_Line
		  end
	   end
	   closefile(handle)
	   else
	   local hande = openfile("./XYD_DataBase/NewPaiHang/"..GetConstn[arg2], "w")
	   	write(hande,"")
	    closefile(hande)
	end
	local handlea = openfile("./XYD_DataBase/NewPaiHang/"..GetConstn[arg2], "r")
	if handlea ~= nil then
	   for i = 1,1000 do
	   local Data_Line = read(handlea, "*l")
	      if Data_Line == "" and Data_Line == nil then	      
		     break
		  end
		  MiStr[i] = Data_Line
	   end
	   closefile(handlea)
	end
	for i = 1,getn(MiStr) do
	   		local _,_,ID,name,gname,jifen = strfind(MiStr[i],"(.*),(.*),(.*),(.*)")	  
		  if tonumber(ID)== Guid then
              MingCi = i
			 break
		  end
	end
	
   return Str,MingCi
end

function x229026_SetPaiHang(sceneId,selfId,arg2)
	LuaSetNewPaiHangText(sceneId,selfId,arg2)
    local Data_Line,MingCi = x229026_GetCordText(sceneId,selfId,arg2)
	BeginUICommand(sceneId)
	UICommand_AddInt( sceneId,MingCi)
	for i = 1,10 do
	   UICommand_AddString( sceneId,Data_Line[i]..",") --   Data_Line
	end
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,1000000167)  
end

--**********************************
-- 手工装备重洗后属性刷新
--**********************************
function x229026_EquipAttrChangeForUI(sceneId,selfId,arg2)--服务端判断不方便这里改成服务器判断吧
         local AttrStr = {
		 [0]="血上限",
		 [3]="气上限",
		 [6]="冰攻击",
		 [7]="冰抗性",
		 [9]="火攻击",
		 [10]="火抗性",
		 [12]="玄攻击",
		 [13]="玄抗性",
		 [15]="毒攻击",
		 [16]="毒抗性",
		 [19]="外功攻击",
		 [22]="外功防御",
		 [26]="内功攻击",
		 [29]="内功防御",
		 [35]="命中",
		 [36]="闪避",
		 [37]="会心",
		 [42]="力量",
		 [43]="灵气",
		 [44]="体力",
		 [45]="定力",
		 [46]="身法",
		 [48]="所有属性",
		 }
		 local nAttrTypeTab,nAttrValTab = {},{}
		 local nTestEcho = ""
		 for i = 0,15 do
		    nAttrTypeTab[i + 1],nAttrValTab[i + 1] = LuaFnGetEquipAttrDataByIndex(sceneId,selfId,arg2,i)
			if nAttrTypeTab[i + 1] ~= -1 then
			   nTestEcho = nTestEcho.."#cFFCC00 "..AttrStr[nAttrTypeTab[i + 1]].." +"..nAttrValTab[i + 1].."\n"
		    end
         end
		 BeginUICommand(sceneId)
		 UICommand_AddString( sceneId,nTestEcho)--该装备拥有属性。。
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 20200320)
end

--**********************************
-- 手工装备重洗
--**********************************
function x229026_EquipAttributeChange(sceneId,selfId,arg2)

         if arg2 == nil or arg2 == -1 then
		    x229026_NotifyTip(sceneId,selfId,"请放入正确的装备")
		    return
		 end
		 local EquipPoint = LuaFnGetBagEquipType( sceneId, selfId, arg2 )
		 if EquipPoint == 0 or EquipPoint == 18 or EquipPoint == 9 or EquipPoint == 21 or EquipPoint == 10 or EquipPoint == 17 then--#H无法对武器进行扩展属性重铸。
		    x229026_NotifyTip(sceneId,selfId,"#{ZBCZ_140618_18}")
		    return
		 end
		 local ret_judge = LuaFnIsJudgeApt( sceneId, selfId, arg2 )
		 if ret_judge ~= 1 then
		    x229026_NotifyTip(sceneId,selfId,"#{ZBCZ_140618_30}")
		    return
		 end
		 local g_binditem = {38000953,38000956}
		 local nQual = LuaFnGetItemQual(sceneId,selfId,arg2)
		 local nEquipLevel = GetBagItemLevel(sceneId,selfId,arg2)
		 if nQual < 7  or nEquipLevel < 80 then
		      x229026_NotifyTip(sceneId,selfId,"#{ZBCZ_140618_19}")
			return
		 end		 
		 local index = 1
		 if nQual == 7 then
			 index = 1
		 elseif nQual >= 8 then
			 index = 2
		 end
         local needItem = LuaFnGetAvailableItemCount(sceneId,selfId,g_binditem[index])
		--TryRecieveItem(sceneId,selfId,g_binditem[index],1)
		 if needItem < 1 then
		    x229026_NotifyTip(sceneId,selfId,format("#H缺少道具#{ITEM_%d}或者背包中的#{ITEM_%d}已加锁！",g_binditem[index],g_binditem[index]))
		    return
		 end
		 LuaFnDelAvailableItem(sceneId,selfId,g_binditem[index],1)
		 LuaFnRewashEquipAttr(sceneId,selfId,arg2)
		 local nMaterial = LuaFnGetItemTableIndexByIndex( sceneId, selfId, arg2 )
		 AddGlobalCountNews(sceneId,"#H乾坤造化，#{_INFOUSR"..GetName(sceneId,selfId).."}手捧珍贵的#Y"..GetItemName(sceneId,nMaterial).."#H前往#G苏州（367，249）#Y朱锋#H处，凭借后者鬼斧神工的铸造技艺，#H重铸为#{_INFOMSG"..GetBagItemTransfer( sceneId, selfId, arg2 ).."}。")
		 x229026_NotifyTip(sceneId,selfId,"#{ZBCZ_140618_33}")		
         --x229026_EquipAttrChangeForUIbefore(sceneId,selfId,arg2) --Server提示空函数，情情BUG 6，by舞舞
		 BeginUICommand(sceneId)
		 UICommand_AddInt( sceneId,arg2)
		 UICommand_AddInt( sceneId,nQual)
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 20200322)
         x229026_EquipAttrChangeForUI(sceneId,selfId,arg2)		 
end

--**********************************
-- 在线GM功能判断，这里GM号不允许对外转账，懒得麻烦了
--**********************************
function x229026_IsGmok(sceneId,selfId,arg2)--大于1是GM
   local GMtable = {1010000012}
   local isGM = 0
   for i = 1,getn(GMtable) do
      if GMtable[i] == LuaFnGetGUID(sceneId,selfId) then
	     isGM = 1
		 break
	  end
   end
   if strlen(arg2) == 10 then
      isGM = 2
   end   
   return isGM   
end

--**********************************
-- 在线GM功能 发道具功能
--**********************************
function x229026_OnLineGM(sceneId,selfId,arg2,arg3,inDex)
   
   if inDex == 1 then
     for i = 1,arg2 do---这是给自己刷道具的办法
        TryRecieveItem(sceneId,selfId,arg3,1)
     end
	 x229026_NotifyTip(sceneId, selfId, "成功" )
   end
   
   if inDex == 2 then
        local NearTeamSize = GetNearTeamCount(sceneId,selfId)
		if NearTeamSize < 0 then
		   x229026_NotifyTip(sceneId, selfId, "没有组队，请把要刷道具的玩家组进来" )
		   return
		end
		local nType = 0
		for i=0, NearTeamSize-1 do
		   local PlayerId = GetNearTeamMember( sceneId, selfId, i )
		   if LuaFnGetGUID(sceneId,PlayerId) == arg2 then
		      nType = PlayerId
		      break
			else
			 x229026_NotifyTip(sceneId, selfId, "队伍里面不存在要刷道具的玩家" )
            return			
		   end
        end
			TryRecieveItem(sceneId,nType,arg3,1)
            x229026_NotifyTip(sceneId, selfId, "成功" )			
	end	
end

--**********************************
-- 手工鉴定
--**********************************
function x229026_ShouGong(sceneId,selfId,arg2)
    if arg2 < 0 or arg2 == nil then
	   return
	end
	local nQual = LuaFnGetItemQual(sceneId,selfId,arg2)
	local ItemLevel = GetBagItemLevel(sceneId, selfId, arg2)
	local _,str = LuaFnGetItemCreator(sceneId, selfId,arg2);
	if nQual < 7 or ItemLevel <= 50 or str == nil then--////////不足7星，装备等级不够50，且排除手工，手工装备默认都有制作者名字的，顺便排除下重楼吧重楼刚好是50级 等于50也不行
       return
    end	
	local nData = strfind(str,"&NJD")
	if nData ~= nil then--//////////当字符存在说明已经鉴定过了
	   return
	end
    LuaFnSetItemCreator( sceneId, selfId,arg2,str.."&NJD")--/////原有字符串+鉴定字符串
	local str = format("#{_INFOUSR%s}#P手持鉴定符念念有词，语毕时但见#{_INFOMSG%s}#P显出#G%d星#P本色，此间灵光闪耀，着实令人欣羡。",GetName(sceneId,selfId),GetBagItemTransfer(sceneId,selfId,arg2),nQual)
    BroadMsgByChatPipe( sceneId, selfId, str, 4 )		 
end

--**********************************
-- 玩家收取转账所得金坷垃
--**********************************
function x229026_ShouQutoPlayer(sceneId,selfId)
        local toTarget = x229026_GetNewBankToPlayer(sceneId,selfId,LuaFnObjId2Guid(sceneId,selfId))
		if toTarget <= 0 then
		   x229026_NotifyTip(sceneId, selfId, "目前没有任何人向你转账" )	
           return
		end
		local hand = openfile("./NewBank/"..LuaFnObjId2Guid(sceneId,selfId)..".txt", "w")
		if hand ~= nil then
		write(hand,"")
	    closefile(hand)
		else
		    x229026_NotifyTip(sceneId, selfId, "数据异常错误，请联系管理。" )
		    return
		end
		LuaFnJinKeLa(sceneId,selfId,2,toTarget)
		x229026_NotifyTip(sceneId, selfId, "收取成功" )		
end

--**********************************
-- 得到目前所有提现信息  WithDrawal.txt
--**********************************
function x229026_SetNewBankTiXian(sceneId,nStr)
   local hand = openfile("./NewBank/WithDrawal.txt", "w")
		 if hand ~= nil then
		    write(hand,nStr)
	        closefile(hand)
		 else
            x229026_NotifyTip(sceneId, selfId, "数据异常错误，请联系管理。" )	
            return
		 end
end

--**********************************
-- 得到目前所有提现信息  WithDrawal.txt
--**********************************
function x229026_GetSelefNewBankTiXian(sceneId,arg2)
   local handle = openfile("./NewBank/WithDrawal.txt", "r")
   local nData = 0
   if handle then
       for i = 1,200 do --///每天累计没处理的信息应该不会到200 ，这里处理提现信息快点就没问题了
	      local LineData = read(handle, "*l")
		  if LineData ~= nil and i ~= 1 then
		    local _,_,_,_,Number,GUID = strfind(LineData,"(.*)\t(.*)\t(.*)\t(.*)")
			if tonumber(GUID) == arg2 then
			   nData = nData + tonumber(Number)
			end
		  end
	   end
       closefile(handle)
   else
      x229026_NotifyTip(sceneId, selfId, "数据异常错误，请联系管理。" )
      return nData
   end
   return nData
end

--**********************************
--得到目前所有提现信息  WithDrawal.txt
--**********************************
function x229026_GetNewBankTiXian(sceneId)
   local handle = openfile("./NewBank/WithDrawal.txt", "r")
   local nData = {}
   if handle then
       for i = 1,200 do --///每天累计没处理的信息应该不会到200 ，这里处理提现信息快点就没问题了
	      local LineData = read(handle, "*l")
		  if LineData ~= nil then
			nData[i] = LineData
		  end
	   end
       closefile(handle)
   else
      x229026_NotifyTip(sceneId, selfId, "数据异常错误，请联系管理。" )
      return nData
   end
   return nData
end

--**********************************
-- 用户提现
--**********************************
function x229026_NewBankTiXian(sceneId,selfId,arg2,arg3,arg4,arg5)--这里arg5暂时不用 用来拆分那个手机号码吧
--///////////////////////////////
--参数说明 arg2 账户 arg3 金额 arg4 提现方式(0微信 1支付宝) arg5 账号类型(0手机号码)--这个目前只支持手机号码吧
--///////////////////////////////
        local JinKeLa = LuaFnJinKeLa(sceneId,selfId,1)
		if JinKeLa < arg3 then
		   x229026_NotifyTip(sceneId, selfId, "提现请求失败，您的金坷垃不足！" )
		   return
		end
		local nType = {[0] = "微信",[1] = "支付宝"}
        local nData = arg2..arg5.."\t"..nType[arg4].."\t"..arg3.."\t"..GetName(sceneId,selfId).."\n"
		local nDatap = ""
		local TiXianStr = x229026_GetNewBankTiXian(sceneId)
        if TiXianStr[1] == nil then
		   local nStr = "手机号码\t收款类型\t金额\t玩家姓名\n"..nData
		   x229026_SetNewBankTiXian(sceneId,nStr)
		   LuaFnJinKeLa(sceneId,selfId,3,arg3)
		   return
		end
        for i = 1,getn(TiXianStr) do
		   nDatap = nDatap..TiXianStr[i].."\n"
		end
        x229026_SetNewBankTiXian(sceneId,nDatap..nData)
		LuaFnJinKeLa(sceneId,selfId,3,arg3)
		x229026_NotifyTip(sceneId, selfId, "提现成功，等待管理审批。" )
end

--**********************************
-- SET被转账玩家文本
--**********************************
function x229026_SetNewBankToPlayer(sceneId,selfId,arg2,nStr)
		 local hand = openfile("./NewBank/"..arg2..".txt", "w")
		 if hand ~= nil then
		    write(hand,nStr)
	        closefile(hand)
		 else
            x229026_NotifyTip(sceneId, selfId, "数据异常错误，请联系管理。" )	
            return 1
		 end
	return 0	  
end
--**********************************
-- GET被转账玩家文本
--**********************************
function x229026_GetNewBankToPlayer(sceneId,selfId,arg2)
    local handle = openfile("./NewBank/"..tostring(arg2)..".txt", "r")
		 local nData = 0
		 if handle then
		    local LineData = read(handle, "*l")
			if LineData ~= nil then
			   nData = tonumber(LineData)
			end			
		 closefile(handle)
		 else
            return nData		 
		 end
   return nData		 
end

--**********************************
-- 玩家转账
--**********************************
function x229026_NewBankToPlayer(sceneId,selfId,arg2,arg3)
         local Target = arg2
		 local Amountofmoney = arg3
		 local JinKeLa = LuaFnJinKeLa(sceneId,selfId,1)
		 local nData = 0
         if Amountofmoney > JinKeLa then
		    x229026_NotifyTip(sceneId, selfId, "转账请求失败，您的金坷垃不足！" )	
		    return
		 end
         ---//////金坷垃够不够，和对方的银行数据是否存在都通过
		 local handle = openfile("./NewBank/"..tostring(Target)..".txt", "r")
		 if handle then
		    local LineData = read(handle, "*l")
			if LineData ~= nil then
			   nData = nData + tonumber(LineData)
			end			
		 closefile(handle)
		 else
            x229026_NotifyTip(sceneId, selfId, "对方还没有开通银行功能，无法进行转账" )	
            return		 
		 end
		 if nData == 0 then
		    nData = Amountofmoney
		 else
		    nData = nData + Amountofmoney
		 end		          
		 if x229026_SetNewBankToPlayer(sceneId,selfId,arg2,nData) == 1 then
		    x229026_NotifyTip(sceneId, selfId, "数据异常错误，请联系管理。" )
		    return
		 end
		 LuaFnJinKeLa(sceneId,selfId,3,Amountofmoney)
		 x229026_NotifyTip(sceneId, selfId, "转账成功！" )
end

--**********************************
-- 玩家银行中心
--**********************************
function x229026_OpenNewBank(sceneId,selfId)
      	 local toTarget = x229026_GetNewBankToPlayer(sceneId,selfId,LuaFnObjId2Guid(sceneId,selfId))
		 local TiXian = x229026_GetSelefNewBankTiXian(sceneId,LuaFnObjId2Guid(sceneId,selfId))
		 BeginUICommand(sceneId)
		 UICommand_AddInt( sceneId, LuaFnJinKeLa(sceneId,selfId,1)) --拥有的金坷垃
		 UICommand_AddInt(sceneId,LuaFnGetGUID(sceneId,selfId))		--我的收款编号
		 UICommand_AddInt( sceneId, TiXian)							--提现中的金额
		 UICommand_AddInt( sceneId, toTarget)						--别人转账过来的金额
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 20000009)	
end

function x229026_MarketSaleGetItem(sceneId,selfId,arg2)
   local strun = arg2
    if strun == nil or strun < 1 then
	x229026_NotifyTip(sceneId, selfId, "非法物品" )
    return
	end
	local string =""
	local str =0
	local strn =0
	local strnyb =0
	local account =0
	local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "r")	
	if handle ~= nil then 
	    local line = ""
		while line ~= nil do
        line =read(handle, "*l")		
		if 	line ==nil then 
		break
		end 
		local x,y,id,name,itm1,itm2,yb1,shijian,ybz,itemkeyid,number =strfind(line,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
                --if number ~= nil then
                --   account = tonumber(number)
	        --end
		if x ~= nil and y ~= nil then 
		   if tostring(LuaFnGetGUID( sceneId, selfId)) == id and strun == tonumber(itemkeyid) then
		   if yb1 == "0"  then 
                str =1   --走卖出流程
			strnyb =ybz 
		   else
		     if tonumber(itm1) >0 then 
			itm1 =itm1
			else
			itm1 =itm2	
			 end
		   strn = itm1
                   account = tonumber(number)  ---蝎子测试加入
		   end 
		  line =""
		   end 
		end 	
		if line =="" then 
		string=string..line
		else
		string=string..line.."\n"	
		end
		end
		closefile(handle)	
	end	
	if str ==0 then   --取回流程
		if tonumber(strn) ~= nil then 
			if tonumber(strn)  >100000 then 
	if LuaFnGetMaterialBagSpace(sceneId, selfId) < 3  then
		x229026_NotifyTip( sceneId, selfId, "材料栏要至少3个空格，请确认" )
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId, selfId) < 3  then
		x229026_NotifyTip( sceneId, selfId, "道具栏要至少3个空格，请确认" )
		return
	end
        for i = 1,account do
		    TryRecieveItem( sceneId, selfId,tonumber(strn), i )
        end
		x229026_NotifyTip(sceneId, selfId,"物品取回成功")
		x229026_UK_WiteFile( sceneId, selfId, string)  	
		end
	end
	end
	if str ==1 then   --卖出流程
		if tonumber(strnyb) ~= nil then 
			if tonumber(strnyb)  >=1 then
                YuanBao(sceneId,selfId,-1,1,tonumber(strnyb))				
			    x229026_NotifyTip(sceneId, selfId,"取回元宝成功")
			x229026_UK_WiteFile( sceneId, selfId, string)  	
			end
		end
	end
    x229026_Management_market(sceneId,selfId,1)	
end

function x229026_MarketSalePage(sceneId,selfId,arg2)
  local strun = arg2
  if strun == nil or strun < 1 then
  x229026_NotifyTip(sceneId, selfId, "非法页面" )
  return
  end

	local string =""
	local str = ""
	local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "r")
	if handle ~= nil then 
		local 	line = ""
		local copyline = 0
		while line ~= nil do 
		line =read(handle, "*l")
		if 	line ==nil then 
		break
		end
		local x,y,id,name,itm1,itm2,yb1,shijian,ybz,itemkeyid,number =strfind(line,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")	
		if x ~= nil and y ~= nil then 
		   if tostring(LuaFnGetGUID( sceneId, selfId)) == id then
		     if tonumber(itm1) >0 then 
			itm1 =itm1
			else
			itm1 =itm2	
			 end
		if yb1 == "0"  then 
			yb1 = ybz
		str ="#cFF0000已卖出"	
		else
		 if LuaFnGetCurrentTime()- tonumber(shijian) <7200 then
		 str ="#cFF0000热卖中"	
		 else
		str ="#cFF0000已过期"	
		 end
		end 
		 
		 
		 copyline = copyline + 1
		 if copyline >= (strun-1)*10 and copyline <= strun*10 then
		 string = string..""..itm1..","..yb1..","..str..","..itemkeyid..","
		 end
		   end 
		end	
        if 	copyline >= strun*10 then
        break
        end		
		end
		
		closefile(handle)	
	end	
	
		 BeginUICommand(sceneId)
		 if string == "" then
		 UICommand_AddInt( sceneId, 0)
		 else
		 UICommand_AddInt( sceneId, 1)
		 end
		 UICommand_AddInt( sceneId, strun)
	     UICommand_AddString(sceneId,tostring(string ));
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 701902)			
end

function x229026_BuyToYuanBao(sceneId,selfId,arg2)
	local strun = arg2
	if strun == nil or strun < 1 then
		x229026_NotifyTip(sceneId, selfId, "非法物品" )
		return
	end

	local string =""
	local str = 0 
	local struna = 0
	local account =0
	local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "r")     
	if handle ~= nil then
	    local line = ""
		while line ~= nil do
		line =read(handle, "*l")
		if 	line ==nil then 
		break
		end 
		local x,y,id,name,itm1,itm2,yb1,shijian,ybz,itemkeyid,number =strfind(line,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
		if x ~= nil and y ~= nil then 
		 if tonumber(itemkeyid) == strun  then
                    str = tonumber(yb1)
		 struna = tonumber(itm1)
                 account = tonumber(number)
		  line =id.."\t"..name.."\t0\t"..itm1.."\t0\t"..shijian.."\t"..yb1.."\t"..itemkeyid.."\t"..number
		  end 
		end 	
		string=string..line.."\n"
		end
		closefile(handle)	
	end	

	if LuaFnGetMaterialBagSpace(sceneId, selfId) < 3  then
		x229026_NotifyTip( sceneId, selfId, "材料栏要至少3个空格，请确认" )
		return
	end
	if LuaFnGetPropertyBagSpace(sceneId, selfId) < 3  then
		x229026_NotifyTip( sceneId, selfId, "道具栏要至少3个空格，请确认" )
		return
	end

	if str >0 then 
			if str > YuanBao(sceneId,selfId,-1,3,0)  then 
			x229026_NotifyTip(sceneId, selfId, "您身上不足"..(str ).."元宝无法购买" )
			return
		   end 		
	end 
	if struna >0 then 
           for i = 1,account do
	      TryRecieveItem( sceneId, selfId,tonumber(struna), i )
           end
	   x229026_NotifyTip(sceneId, selfId,"物品购买成功")	
        else
	   x229026_NotifyTip(sceneId, selfId,"别人抢先买走了，你没有购买到。放心，没有扣除你的元宝！")	
	end
    YuanBao(sceneId,selfId,-1,2,str) 
	x229026_UK_WiteFile( sceneId, selfId, string)
    x229026_OpenYuanbaoMaske(sceneId,selfId)
end

function x229026_YuanBaoMarsketpage(sceneId,selfId,arg2)
	local strun = arg2
	if strun == nil or strun < 1 then
		x229026_NotifyTip(sceneId, selfId, "非法页面" )
		return
	end
  local itemcon,allpagecon,UKstring = x229026_Goto_N_Page( sceneId, selfId, strun)
  if itemcon == 0 or allpagecon == 0 then
     x229026_NotifyTip(sceneId, selfId, "非法页面" )
  end   
      local MyYuanBao = YuanBao(sceneId,selfId,-1,3,0)
	  BeginUICommand(sceneId)
		 UICommand_AddInt( sceneId, allpagecon)
		 UICommand_AddInt( sceneId, strun)
		 UICommand_AddInt( sceneId, MyYuanBao)
		 UICommand_AddString(sceneId,UKstring);
	  EndUICommand( sceneId )
      DispatchUICommand(sceneId,selfId, 701900)	
end	

function x229026_Goods_on_shelves(sceneId,selfId,arg2,arg3,arg4)--///////价格，pos，数量
    
	local itmidx = LuaFnGetItemTableIndexByIndex( sceneId, selfId, arg3)
	local number = arg4
	local strun = arg2
    if strun == nil or strun < 1 or strun > 999998 then
	x229026_NotifyTip(sceneId, selfId,"物品价格错误")
	return
	end
	local bindStatus = tonumber(LuaFnGetItemBindStatus(sceneId, selfId, arg3));
	if bindStatus == 1 then
	   x229026_NotifyTip(sceneId, selfId,"不能上架绑定的物品。")
	   return
	end
	local string = "" 
	if not arg3 or arg3 ==-1 then  return end
        if itmidx < 20000000 then
		   if itmidx ~= 10159133 and itmidx ~= 10159134 and itmidx ~= 10159135 and itmidx ~= 10553100 and itmidx ~= 10553101 and itmidx ~= 10553102 and itmidx ~= 10553108 and  itmidx ~= 10553110  then
	          x229026_NotifyTip(sceneId, selfId,"装备除重楼（不包含真重楼）外，其余不支持上架交易。")		   
		      return 
           end 		   
        end	
        if itmidx > 50000000 and number > 1 then
	       x229026_NotifyTip(sceneId, selfId,"宝石只能单个上架")
           return
        end	

	local cumzai =0 
	local cumzaicc =0 
	local cumzaik =0 
	local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "r")     
	if handle ~= nil then 
		local itemkeyid2 = 0
		local 	line = ""
		while line ~= nil do 
		if 	line ==nil then 
		break
		end 
		line =read(handle, "*l")
		if 	line ==nil then 
		if itemkeyid2 == 0 then 
		string = LuaFnGetGUID( sceneId, selfId).."\t"..GetName(sceneId,selfId).."\t"..itmidx.."\t0".."\t"..strun.."\t"..LuaFnGetCurrentTime().."\t0".."\t"..(itemkeyid2+1).."\t"..number.."".."\n"
		else
		string =string.. LuaFnGetGUID( sceneId, selfId).."\t"..GetName(sceneId,selfId).."\t"..itmidx.."\t0".."\t"..strun.."\t"..LuaFnGetCurrentTime().."\t0".."\t"..(itemkeyid2+1).."\t"..number.."".."\n"
		end
		break
		end 
		local x,y,id,name,itm1,itm2,yb1,shijian,ybz,itemkeyid,number =strfind(line,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")
		itemkeyid2 = tonumber(itemkeyid)		
		if x ~= nil and y ~= nil then 
		   if tostring(LuaFnGetGUID( sceneId, selfId)) == id then
		   cumzai =1 
		   end 
		   if LuaFnGetCurrentTime()- tonumber(shijian) <7200  and  itm1 ~= "0" then
		   cumzaicc = cumzaicc +1
		   end
		end 
	   string = string..line.."\n"  
	   end
	   closefile(handle)	
	end
	---#--if cumzai ==1 then 
	---#--  x229026_NotifyTip(sceneId, selfId,"每人限制上架一个商品,请先管理你的商品")	
	---#--	return
	---#--end
	---#--if cumzaicc >=15 then 
	---#--  x229026_NotifyTip(sceneId, selfId,"交易数据池已满,请过会再来吧")	
	---#--	return
	---#--end	
	
        if LuaFnGetAvailableItemCount(sceneId, selfId, itmidx) < number then
           x229026_NotifyTip( sceneId, selfId, "你背包里哪有这么多[#{_ITEM"..itmidx.."}]，你这智商还想糊弄我吗？" )	
           return
        end

        if  LuaFnDelAvailableItem(sceneId,selfId,itmidx, number) ~= 1 then
            x229026_NotifyTip( sceneId, selfId, "物品上架失败，你可能存在作弊嫌疑，物品被扣除！" )
            return
        end

     x229026_NotifyTip(sceneId, selfId,"商品上架成功")
	 AddGlobalCountNews(sceneId,"#b#H不愿透露姓名的玩家在市场上架了"..GetItemName(sceneId,itmidx).."，感兴趣的侠士可前去购买！")
     x229026_UK_WiteFile( sceneId, selfId, string)	
     x229026_OpenYuanbaoMaske(sceneId,selfId)
	 return
end

function x229026_Management_market(sceneId,selfId,arg2)
  local strun = arg2
  if strun == nil or strun < 1 then
  x229026_NotifyTip(sceneId, selfId, "非法页面" )
  return
  end

	local string =""
	local str = ""
	local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "r")
	if handle ~= nil then 
		local 	line = ""
		local copyline = 0
		while line ~= nil do 
		line =read(handle, "*l")
		if 	line ==nil then 
		break
		end
		local x,y,id,name,itm1,itm2,yb1,shijian,ybz,itemkeyid,number =strfind(line,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")	
		if x ~= nil and y ~= nil then 
		   if tostring(LuaFnGetGUID( sceneId, selfId)) == id then
		     if tonumber(itm1) >0 then 
			itm1 =itm1
			else
			itm1 =itm2	
			 end
		if yb1 == "0"  then 
			yb1 = ybz
		str ="#cFF0000已卖出"	
		else
		 if LuaFnGetCurrentTime()- tonumber(shijian) <7200 then
		 str ="#cFF0000热卖中"	
		 else
		str ="#cFF0000已过期"	
		 end
		end 
		 
		 
		 copyline = copyline + 1
		 if copyline >= (strun-1)*10 and copyline <= strun*10 then
		 string = string..""..itm1..","..yb1..","..str..","..itemkeyid..","
		 end
		   end 
		end	
        if 	copyline >= strun*10 then
        break
        end		
		end
		
		closefile(handle)	
	end	
	
		 BeginUICommand(sceneId)
		 if string == "" then
		 UICommand_AddInt( sceneId, 0)
		 else
		 UICommand_AddInt( sceneId, 1)
		 end
		 UICommand_AddInt( sceneId, strun)
	     UICommand_AddString(sceneId,tostring(string ));
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 701902)			
end

function x229026_g_YUANBAOJIAOYI(sceneId, selfId)  --有效时间2小时
	local stringc =""
	local string =""
	local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "r")     --
	if handle ~= nil then 
	    local 	line = ""
		while line ~= nil do 
			 line =read(handle, "*l")
             if line ==nil then break end 	
	
		     local x,y,id,name,itm1,itm2,yb1,shijian,ybz,itemkeyid,number =strfind(line,"(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)\t(.*)")	
             if x ~= nil and y ~= nil then 
             if LuaFnGetCurrentTime()- tonumber(shijian) <7200  and  itm1 ~= "0" then
			  if yb1 ~= "0"  then 			 
	          stringc= stringc..name..","..itm1..","..yb1..","..itemkeyid..","..number..","
			  end
			  else
			  if   itm1 ~= "0" then 
			  line =id.."\t"..name.."\t0\t"..itm1.."\t"..yb1.."\t"..shijian.."\t"..ybz.."\t"..itemkeyid.."\t"..number
			  end
			 end
	         end
            string=string..line.."\n"
			end 
		  closefile(handle)	
	end
    x229026_UK_WiteFile( sceneId, selfId, string)   
	return stringc
end
function x229026_UK_WiteFile( sceneId, selfId, Filestring)
     if Filestring == nil then
	 Filestring = ""
	 end
     local handle = openfile("./YbMarket/YuanBaoJiaoYi.txt", "wb")
     if nil ~= handle  then
	 write(handle,tostring( Filestring))
	 closefile(handle)
     end	
end

function x229026_Goto_N_Page( sceneId, selfId, Pageidx)
	local shujubiao ={}
	local stringc  =  x229026_g_YUANBAOJIAOYI(sceneId, selfId)
	shujubiao=lua_string_split(stringc, ",")
	local allstirng = getn(shujubiao)
	local itemnum = floor(allstirng/5)
	if itemnum < 1 then
	return 0,0,""
	end
	local allpagenum = floor(itemnum/10)
	local buiguopage = mod(itemnum,10)
	if buiguopage ~= 0 then
	allpagenum = allpagenum + 1
	end
	if itemnum > 0 and allpagenum < 1 then
	allpagenum = 1
	end
	if Pageidx > allpagenum or Pageidx == nil or Pageidx < 1 then
	return 0,0,""
	end
	local gotopageitem = (Pageidx-1)*10*5+1
	local mystring = ""
	local maxitemcon = gotopageitem+50
	if allstirng < maxitemcon then
	maxitemcon = allstirng
	end
	for i = gotopageitem,maxitemcon do
	mystring = mystring..shujubiao[i]..","
	end
	return itemnum,allpagenum,mystring
end

--**********************************
-- 打开元宝市场
--**********************************
function x229026_OpenYuanbaoMaske(sceneId,selfId)
  if GetLevel(sceneId, selfId) < 45 then
      x229026_NotifyTip(sceneId, selfId,"元宝市场仅对45级以上的玩家开放，你的级别不够！")
      return
  end
  local itemcon,allpagecon,UKstring = x229026_Goto_N_Page( sceneId, selfId, 1)
  local MyYuanBao = YuanBao(sceneId,selfId,-1,3,0)
		 BeginUICommand(sceneId)
		 UICommand_AddInt( sceneId, allpagecon)
		 UICommand_AddInt( sceneId, 1)
		 UICommand_AddInt( sceneId, MyYuanBao)
		 UICommand_AddString(sceneId,UKstring);
	     EndUICommand( sceneId )
         DispatchUICommand(sceneId,selfId, 701900)	   
end

--**********************************
--彩票领取奖励处理
--**********************************
function x229026_Get3DCilenGift(sceneId,selfId)
   --/////先得到自己买的类型、数字和注
   local Leixing,SelfNumber,Selfzhu = x229026_Get3DText(sceneId,selfId)
   --/////得到今天开奖的数字
   local DayLottey1,DayLottey2,DayLottey3 = x229026_Get3DLottery(sceneId,selfId)
   local JinKeLa = GetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie)
   if DayLottey1 == 0 then--没有开奖信息，等于没开奖
      x229026_NotifyTip( sceneId, selfId, "还没有开奖，无法领取" )
      return
   end
   if x229026_Set3DLottery(sceneId,selfId) == 1 then--没有到点，等于没开奖
      x229026_NotifyTip( sceneId, selfId, "还没有开奖，无法领取" )
      return 
   end   
   if SelfNumber == 0 then--////能没下注就到这里的，肯定改了补丁 直接断
      return
   end
   --//豹子(3个数字相同)
   if Leixing == 0 then
      local DayLottey = DayLottey1*10+DayLottey2*10+DayLottey3
	  local Number = {floor(SelfNumber/100),mod(floor(SelfNumber/10),10),mod(SelfNumber,10)}
      --//////先判断下自己买的三个数字是不是一样，这里防止意外吧
      local isLike = 0
	  for i = 1,3 do
	     if Number[i] ~= Number[1] then
		    isLike = 1
		 end
	  end
	  if isLike == 1 then
	     return
	  end
	  if DayLottey == SelfNumber then
	     SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,JinKeLa + Selfzhu*1000)
		 AddGlobalCountNews(sceneId,"#G#{_INFOUSR"..GetName(sceneId,selfId).."}通过3D福利彩票成功压中豹子，获得了"..Selfzhu*1000 .. "金坷垃！")
		 else
		 x229026_NotifyTip( sceneId, selfId, "没有中奖，再接再厉" )
	  end	  
   end
   
   --//组3，三个数字相同，顺序且一样
   if Leixing == 1 then
      local DayLottey = DayLottey1*10+DayLottey2*10+DayLottey3
	  if DayLottey == SelfNumber then
	     SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,JinKeLa + Selfzhu*300)
		 AddGlobalCountNews(sceneId,"#G#{_INFOUSR"..GetName(sceneId,selfId).."}通过3D福利彩票成功压中豹子，获得了"..Selfzhu*300 .. "金坷垃！")
		 else
		 x229026_NotifyTip( sceneId, selfId, "没有中奖，再接再厉" )
	  end	 
   end
   --//组6，三个数字相同，顺序不一样
   if Leixing == 2 then
      local DayLottey ={DayLottey1,DayLottey2,DayLottey3}
	  local Number = {floor(SelfNumber/100),mod(floor(SelfNumber/10),10),mod(SelfNumber,10)}
	  local isok = 0
	  for i = 1,3 do
	     for j = 1,3 do
		    if DayLottey[i] == Number[j] then
			   isok = isok + 1
			end
		 end
	  end
	  if isok == 3 then
	     SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,JinKeLa + Selfzhu*100)
		 AddGlobalCountNews(sceneId,"#G#{_INFOUSR"..GetName(sceneId,selfId).."}通过3D福利彩票成功压中豹子，获得了"..Selfzhu*100 .. "金坷垃！")
		 else
		 x229026_NotifyTip( sceneId, selfId, "没有中奖，再接再厉" )
	  end
   end 
   
end

--**********************************
-- 彩票开奖，由8点后打开界面的人调用吧
--**********************************
function x229026_Set3DLottery(sceneId,selfId)
   local nHour	 = GetHour()
   local nMinute = GetMinute()
   if nHour*100+ nMinute < 2000 then
      return 1
   end
   local nHand = openfile("./3Dcaipiao/"..GetDayTime().."3DLottery.txt", "r")   
   if nHand == nil then
      local nHandle = openfile("./3Dcaipiao/"..GetDayTime().."3DLottery.txt", "wb")
        write(nHandle, tostring(random(1,9).."\t"..random(1,9).."\t"..random(1,9)))
		closefile(nHandle)
	 else
      closefile(nHand) 
   end

end
function x229026_Get3DLottery(sceneId,selfId)
   local nHand = openfile("./3Dcaipiao/"..GetDayTime().."3DLottery.txt", "r")   
   if nHand then
      local LineData = read(nHand, "*l")
	  if LineData ~= nil then
	     local _,_,Number4,Number5,Number6 = strfind(LineData,"(%w)\t(%w)\t(%w)")
		 return tonumber(Number4),tonumber(Number5),tonumber(Number6)
	  end
      closefile(nHand) 
   end
   return 0,0,0
end

--**********************************
-- 彩票相关的时间判断
--**********************************
function x229026_Get3DTime(sceneId,selfId)
   --////首先是否是第二天
   local nDayTime = GetMissionDataEx(sceneId,selfId,MD_SHOPSYS_NUM)--元宝商城应该是天天都会打开的。这里判断下
   if nDayTime ~= GetDayTime() then
      local nData = tostring(0).."\t"..tostring(0).."\t"..tostring(0)
      x229026_Set3DText(sceneId,selfId,nData)
      SetMissionDataEx(sceneId,selfId,MD_SHOPSYS_NUM,GetDayTime())	  
   end     
   --////其次是否是下注时间
   local nHour	 = GetHour()
   local nMinute = GetMinute()
   if nHour*100+ nMinute < 1200 or nHour*100+ nMinute >=1900 then
      return 1	  
   end
   return 0
end

--**********************************
-- 个人彩票信息读取&写入
--**********************************
function x229026_Set3DText(sceneId,selfId,nData)
     local Guid = LuaFnObjId2Guid(sceneId,selfId)
	 local Str = "投注类型\t投注数字\t投注数量\n"
	 local nHandle = openfile("./3Dcaipiao/"..tostring(Guid)..".txt", "wb")
	 local nNewData = Str..nData
        write(nHandle, nNewData)
		closefile(nHandle)     	 
end

--**********************************
-- 3D彩票
--**********************************
function x229026_Get3DText(sceneId,selfId)
   local Guid = LuaFnObjId2Guid(sceneId,selfId)
   local nHand = openfile("./3Dcaipiao/"..tostring(Guid)..".txt", "r")   
   local arg2,arg3,arg4 = 0,0,0
   if nHand ~= nil then
       for i = 1,2 do
	      local LineData = read(nHand, "*l")
		  if LineData ~= nil and i == 2 then
		      _,_,arg2,arg3,arg4 = strfind(LineData,"(.*)\t(.*)\t(.*)")--组类型，购买的数字，注数
			  closefile(nHand)
			  return tonumber(arg2),tonumber(arg3),tonumber(arg4)		  
		  end
	   end       	   
   end
   return arg2,arg3,arg4
end

--**********************************
-- 3D福利彩票客户端传递
--**********************************
function x229026_Get3DCilen(sceneId,selfId,arg2,arg3,arg4)--一注2金坷垃       
       if arg2 == nil then
	       return
	   end
       if arg3 == 0 or strlen(tostring(arg3))< 3 then
	       return
	   end
       if arg4 == nil then
	       return
	   end
	   --//////////增加个特殊情况，如果是选豹子 还购买123之类的数字的话给断掉
	   if arg2 == 0 then
	      local Number = {floor(arg3/100),mod(floor(arg3/10),10),mod(arg3,10)}
		  for i =1,3 do
		     if Number[i] ~= Number[1] then
			    x229026_NotifyTip( sceneId, selfId, "购买豹子，必须是三个一样的数字！" )
			    return
			 end
		  end
	   end
	   local JinKeLa = GetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie)
	   if JinKeLa < arg4*2 then
	      x229026_NotifyTip( sceneId, selfId, "你拥有的金坷垃不足以购买这么多注！" )
	      return
	   end
	   --/////////检查是否已经购买过
	   if x229026_Get3DTime(sceneId,selfId) == 1 then
	      x229026_NotifyTip( sceneId, selfId, "还没有到达可购买彩票的时间，请在12:00到19:00之间购买！" )
	      --return
	   end	   
	   local org1,org2,org3 = x229026_Get3DText(sceneId,selfId)
	   if org2 ~= 0 then
		  x229026_NotifyTip( sceneId, selfId, "今天你已经购买过彩票了，请第二天前来购买" )
	      return
	   end
	   --/////////扣除相应的金坷垃
	   SetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie,JinKeLa - arg4*2)
	   local nData = tostring(arg2).."\t"..tostring(arg3).."\t"..tostring(arg4)
	   x229026_Set3DText(sceneId,selfId,nData)
       x229026_NotifyTip( sceneId, selfId, "下注成功，祝你好运" )
       AddGlobalCountNews(sceneId,"#G#{_INFOUSR"..GetName(sceneId,selfId).."}通过3D福利彩票成功下注，人生难得起起落落。祝你好运")
       x229026_OpenFuLiCaiPiao(sceneId,selfId)       
end

--**********************************
-- 3D福利彩票
--**********************************
function x229026_OpenFuLiCaiPiao(sceneId,selfId)            						
			local isDayNumber1,isDayNumber2,isDayNumber3 = x229026_Get3DLottery(sceneId,selfId) --当前开奖的数字是多少
			local Cumulative = GetDayTime() - 20097 --当前是第几期  20071为开始日期，可以按需求修改吧。这里
			local _,SelfNumber,Selfzhu = x229026_Get3DText(sceneId,selfId)--自己买的数字是多少 买了多少注
			local JinKeLa = GetMissionDataEx(sceneId,selfId,MD_JinkelaPrzie)--自己拥有的金坷垃数量
			BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,isDayNumber1*100+isDayNumber2*10+isDayNumber3)
			UICommand_AddInt(sceneId,Cumulative)
			UICommand_AddInt(sceneId,Selfzhu*1000 + SelfNumber)
			UICommand_AddInt(sceneId,JinKeLa)
			EndUICommand(sceneId)
			if SelfNumber ~= 0 then
			DispatchUICommand(sceneId,selfId, 200000002)
			else
			DispatchUICommand(sceneId,selfId, 200000001)
            end			
			--AddGlobalCountNews(sceneId,"打开福利彩票"..Selfzhu*1000 + SelfNumber)
			x229026_Get3DTime(sceneId,selfId)
			x229026_Set3DLottery(sceneId,selfId)
end
--**********************************
--醒目提示
--**********************************
function x229026_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
function lua_string_split(szFullString, szSeparator)
	local nFindStartIndex = 1
	local nSplitIndex = 1
	local nSplitArray = {}
	while 1 do
		local nFindLastIndex = strfind(szFullString, szSeparator, nFindStartIndex)
		if not nFindLastIndex then
			nSplitArray[nSplitIndex] = strsub(szFullString, nFindStartIndex, strlen(szFullString))
			break
		end
	nSplitArray[nSplitIndex] = strsub(szFullString, nFindStartIndex, nFindLastIndex - 1)
	nFindStartIndex = nFindLastIndex + strlen(szSeparator)
	nSplitIndex = nSplitIndex + 1
	end
	return nSplitArray
 end