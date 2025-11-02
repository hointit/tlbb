
x229036_g_scriptId = 229036
x229036_g_MaxUseCount = 1		-- 最大使用次数20次
x229036_g_Cost_YuanBao = {}			--不同类型宝石，消耗元宝配表
x229036_g_Cost_YuanBao[5] = {1108,3454}
x229036_g_Cost_YuanBao[6] = {4800,14600}
x229036_g_Cost_YuanBao[7] = {24039,72415}
x229036_g_Cost_YuanBao[8] = {120195,365000}
x229036_g_Cost_YuanBao[9] = {500,1500}

--**********************************
--事件交互入口
--**********************************
function x229036_OnDefaultEvent( sceneId, selfId, bagIndex )
-- 不需要这个接口，但要保留空函数
end

--**********************************
--这个物品的使用过程是否类似于技能：
--系统会在执行开始时检测这个函数的返回值，如果返回失败则忽略后面的类似技能的执行。
--返回1：技能类似的物品，可以继续类似技能的执行；返回0：忽略后面的操作。
--**********************************
function x229036_IsSkillLikeScript( sceneId, selfId)
	return 1; --这个脚本需要动作支持
end

--**********************************
--直接取消效果：
--系统会直接调用这个接口，并根据这个函数的返回值确定以后的流程是否执行。
--返回1：已经取消对应效果，不再执行后续操作；返回0：没有检测到相关效果，继续执行。
--**********************************
function x229036_CancelImpacts( sceneId, selfId )
	return 0; --不需要这个接口，但要保留空函数,并且始终返回0。
end

--**********************************
--条件检测入口：
--系统会在技能检测的时间点调用这个接口，并根据这个函数的返回值确定以后的流程是否执行。
--返回1：条件检测通过，可以继续执行；返回0：条件检测失败，中断后续执行。
--**********************************
function x229036_OnConditionCheck( sceneId, selfId )
   -- if sceneId ~= 0 then
      -- x229036_ShowNotice( sceneId, selfId, "请在场景"..GetSceneName(tonumber(CheckParam1)).."中使用天工铲。")
      -- return
   -- end
   -- --校验使用的物品
   -- if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
      -- return 0
   -- end
   -- --////使用场景检测，这里永远不让他通过，因为要通过UI点击寻奇扣除物品信息之类的。这里只做一个打开UI的界面
   -- local bagId	 = LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
   -- if bagId >= 0 then
      -- if GetBagItemParam(sceneId, selfId, bagId, 8, 2) <= 100000 then
         -- SetBagItemParam( sceneId, selfId, bagId, 4, 2, 0) --设置场景ID
         -- local zPos = random(200,300)
         -- local xPos = random(90,315)
         -- local CurValue = tonumber(zPos..xPos)
         -- SetBagItemParam( sceneId, selfId, bagId, 8, 2, CurValue) --设置地图坐标
      -- end

      -- local CheckParam1 = GetBagItemParam(sceneId, selfId, bagId, 4, 2)   --设置场景ID，
      -- local CheckParam2 = GetBagItemParam(sceneId, selfId, bagId, 8, 2)   --场景坐标   
      -- BeginUICommand( sceneId )
         -- UICommand_AddInt( sceneId,1)---1开启2关闭
         -- UICommand_AddInt( sceneId,tonumber(CheckParam1))---场景ID
         -- UICommand_AddInt( sceneId,floor(CheckParam2/1000))---挖宝地点的x
         -- UICommand_AddInt( sceneId,mod(CheckParam2,1000))---挖宝地点的y
      -- EndUICommand( sceneId )
      -- DispatchUICommand( sceneId, selfId,  40208301)
   -- end	 
   
    --修复天工铲只能在洛阳使用且到达坐标后无法使用的文件，详见文件BUG：4 by易青 2021-1-2 22:20:48
	--校验使用的物品
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
    --////使用场景检测，这里永远不让他通过，因为要通过UI点击寻奇扣除物品信息之类的。这里只做一个打开UI的界面
    local bagId	 = LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
	if bagId >= 0 then
	local CheckParam1 = GetBagItemParam(sceneId, selfId, bagId, 1, 1)   --设置场景ID，
	local CheckParam2 = GetBagItemParam( sceneId, selfId, bagId, 3, 1 )   --场景坐标
	local CheckParam3 = GetBagItemParam( sceneId, selfId, bagId, 5, 1 )   --场景坐标
    if sceneId ~=  CheckParam1 then
	   x229036_ShowNotice( sceneId, selfId, "请在场景"..GetSceneName(tonumber(CheckParam1)).."中使用天工铲。")
	else
	   BeginUICommand( sceneId )
	   UICommand_AddInt( sceneId,1)---1开启2关闭
	   UICommand_AddInt( sceneId,CheckParam1)---场景ID
	   UICommand_AddInt( sceneId,CheckParam2)---挖宝地点的x
	   UICommand_AddInt( sceneId,CheckParam3)---挖宝地点的y
	   EndUICommand( sceneId )
	   DispatchUICommand( sceneId, selfId,  40208301)	 
      --AddGlobalCountNews(sceneId,"X:"..CheckParam2)	   
    end
	   return 0
	end
	return 1; --不需要任何条件，并且始终返回1。   
end

--**********************************
--提示函数
--**********************************
function x229036_tips(sceneId, selfId, Tip)
	BeginEvent(sceneId)
		AddText(sceneId, Tip)
	EndEvent(sceneId)
	DispatchMissionTips(sceneId, selfId)
end



--**********************************
--消耗检测及处理入口：
--系统会在技能消耗的时间点调用这个接口，并根据这个函数的返回值确定以后的流程是否执行。
--返回1：消耗处理通过，可以继续执行；返回0：消耗检测失败，中断后续执行。
--注意：这不光负责消耗的检测也负责消耗的执行。
--**********************************
function x229036_OnDeplete( sceneId, selfId )
	if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		return 1;
	end
	return 0;
end

--**********************************
--只会执行一次入口：
--聚气和瞬发技能会在消耗完成后调用这个接口（聚气结束并且各种条件都满足的时候），而引导
--技能也会在消耗完成后调用这个接口（技能的一开始，消耗成功执行之后）。
--返回1：处理成功；返回0：处理失败。
--注：这里是技能生效一次的入口
--**********************************
function x229036_OnActivateOnce( sceneId, selfId )

   local bagId	 = LuaFnGetBagIndexOfUsedItem( sceneId, selfId )
   
   SetBagItemParam( sceneId, selfId, bagId, 0, 4, 999) --设置最大次数
   SetBagItemParam( sceneId, selfId, bagId, 1, 8, 500) --设置已用次数   
	return 1;
end

--**********************************
--引导心跳处理入口：
--引导技能会在每次心跳结束时调用这个接口。
--返回：1继续下次心跳；0：中断引导。
--注：这里是技能生效一次的入口
--**********************************
function x229036_OnActivateEachTick( sceneId, selfId)
	return 1; --不是引导性脚本, 只保留空函数.
end

function x229036_ShowNotice( sceneId, selfId, strNotice)
	BeginEvent( sceneId )
		AddText( sceneId, strNotice )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )    
end


function x229036_GemChange(sceneId,selfId,packetId,NewGemId)--两个有用的值

local costYuanbao = 99999
local LockOrNot = 0

if packetId == nil or (packetId < 30 or packetId > 59) or NewGemId == nil then
   return
end

if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 2 then
   x229036_ShowNotice( sceneId, selfId, "请保持材料栏至少2个空位" )
   return	
end

local OldGemId = LuaFnGetItemTableIndexByIndex(sceneId,selfId,packetId)

--判断首位是不是宝石
if floor(OldGemId/10^7) ~= 5 then
   x229036_ShowNotice( sceneId, selfId, "你放入了个啥JB玩意儿？" )
   return
end

if floor(NewGemId/10^7) ~= 5 then
   x229036_ShowNotice( sceneId, selfId, "你想转换成个啥JB玩意儿？" )
   return
end


--判断几级宝石
if floor(mod(OldGemId,10^6)/10^5) < 5 then
   return
end

if floor(mod(NewGemId,10^6)/10^5) < 5 then
   return
end

if floor(mod(OldGemId,10^6)/10^5) ~= floor(mod(NewGemId,10^6)/10^5) then
   return
end

   costYuanbao = x229036_g_Cost_YuanBao[floor(mod(NewGemId,10^6)/10^5)][1]

--剔除晶石
if floor(mod(OldGemId,1000)/100) ~= 0 or floor(mod(NewGemId,1000)/100) ~= 0 then
   x229036_ShowNotice( sceneId, selfId, "冥晶石暂不支持转换，请分离后再来" )
   return
end


--如果是晶石
--这里要先判断产物是不是晶石。没必要先判断源石，产物更值钱！
if mod(NewGemId,10^5) == 21001 or mod(NewGemId,10^5) == 21002 or mod(NewGemId,10^5) == 21003 or mod(NewGemId,10^5) == 21004 then
   if mod(OldGemId,10^5) ~= 21001 and mod(OldGemId,10^5) ~= 21002 and mod(OldGemId,10^5) ~= 21003 and mod(OldGemId,10^5) ~= 21004 then
   x229036_ShowNotice( sceneId, selfId, "ERRO！" )
   return
   end
   costYuanbao = x229036_g_Cost_YuanBao[floor(mod(OldGemId,10^6)/10^5)][2]
end
 
--如果是纯净石头
--同样是先判断产物
if mod(NewGemId,10000) == 2005 or mod(NewGemId,10000) == 2006 or mod(NewGemId,10000) == 2007 or mod(NewGemId,10000) == 2008 then
   if mod(OldGemId,10000) ~= 2005 and mod(OldGemId,10000) ~= 2006 and mod(OldGemId,10000) ~= 2007 and mod(OldGemId,10000) ~= 2008 then
   x229036_ShowNotice( sceneId, selfId, "ERRO！" )
   return
   end
end

--前面判断都通过，剩下的没啥正经石头，一个价，客户端是否被修改，毫无意义
local yuanItem = GetBagItemTransfer( sceneId, selfId, packetId )
if LuaFnGetItemBindStatus(sceneId,selfId,packetId) ==1 then
   LockOrNot = 1
end

--判断元宝
local myYuanbao = YuanBao(sceneId,selfId,targetId,3,0)
  if myYuanbao < costYuanbao then
    x229036_ShowNotice( sceneId, selfId,"您元宝不足"..costYuanbao.."点" )	
  return
  end	

--删除宝石
if  LuaFnEraseItem(sceneId,selfId,packetId) ~= 1 then
   x229036_ShowNotice( sceneId, selfId, "源宝石删除失败了，骚年！" )
   return
end

--扣钱+二次判断
    local strun =  YuanBao(sceneId,selfId,targetId,2,costYuanbao)	
    if strun ~= 0 then
	x229036_ShowNotice( sceneId, selfId,"您元宝不足"..costYuanbao.."点" )	
	return
    end

--删除成功，给宝石
   x229036_ShowNotice( sceneId, selfId, "转换成功，您获得了#{_ITEM"..NewGemId.."}" )
   local pos = TryRecieveItem( sceneId, selfId, NewGemId, 1 )
   local transfer = GetBagItemTransfer(sceneId,selfId,pos)
   if LockOrNot ~= 0 then
	LuaFnItemBind( sceneId, selfId, pos )
   end
   LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0) --特效

--上电视
    local str = ""
    str = format( "#{_INFOUSR%s}#H在洛阳#R彭怀玉#H处花费#W"..costYuanbao.."点元宝#H将#{_INFOMSG%s1}#H转换成了#{_INFOMSG%s2}#H。",GetName(sceneId,selfId),yuanItem,transfer)
    BroadMsgByChatPipe( sceneId, selfId,str, 4 )

end
