--By.焚尽铅华
--仅供娱乐交流
--脚本内容:纳气葫芦
--**********************************
--事件交互入口
--**********************************
x197049_g_MissionId = 1645;
x197049_g_ItemId = 40004674;

x197049_g_Tab = {};
x197049_g_Tab[15709] = {1,"#{HDYD_120822_151}"};				--乾元九黎元气
x197049_g_Tab[15711] = {2,"#{HDYD_120822_190}"};				--太坤九黎元气
x197049_g_Tab[15712] = {3,"#{HDYD_120822_191}"};				--荒日九黎元气
x197049_g_Tab[15713] = {4,"#{HDYD_120822_192}"};				--古月九黎元气
x197049_g_Tab[15714] = {5,"#{HDYD_120822_193}"};				--绝星九黎元气
x197049_g_Tab[15715] = {6,"#{HDYD_120822_194}"};				--苍云九黎元气

function x197049_OnDefaultEvent( sceneId, selfId, bagIndex )
-- 不需要这个接口，但要保留空函数
end

--**********************************
--这个物品的使用过程是否类似于技能：
--系统会在执行开始时检测这个函数的返回值，如果返回失败则忽略后面的类似技能的执行。
--返回1：技能类似的物品，可以继续类似技能的执行；返回0：忽略后面的操作。
--**********************************
function x197049_IsSkillLikeScript( sceneId, selfId)
	return 1; --这个脚本需要动作支持
end

--**********************************
--直接取消效果：
--系统会直接调用这个接口，并根据这个函数的返回值确定以后的流程是否执行。
--返回1：已经取消对应效果，不再执行后续操作；返回0：没有检测到相关效果，继续执行。
--**********************************
function x197049_CancelImpacts( sceneId, selfId )
	return 0; --不需要这个接口，但要保留空函数,并且始终返回0。
end

--**********************************
--条件检测入口：
--系统会在技能检测的时间点调用这个接口，并根据这个函数的返回值确定以后的流程是否执行。
--返回1：条件检测通过，可以继续执行；返回0：条件检测失败，中断后续执行。
--**********************************
function x197049_OnConditionCheck( sceneId, selfId )
	--校验使用的物品
	if(1~=LuaFnVerifyUsedItem(sceneId, selfId)) then
		return 0
	end
	if 1 ~= IsHaveMission(sceneId, selfId, x197049_g_MissionId) then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_149}" )
		return 0
	end
	local ItemId = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x197049_g_ItemId ~= ItemId then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_148}" )
		return 0
	end
	local nPos = GetBagPosByItemSn(sceneId, selfId, x197049_g_ItemId);
	--TarId,posx,posz
	local _,ItemInfo = LuaFnGetItemCreator(sceneId,selfId,nPos);
	local _,_,targetId,DataId = strfind(ItemInfo,"(%d+),(%d+)")
	targetId = tonumber(targetId);
	DataId = tonumber(DataId);
	if not targetId or not DataId then
		return 0
	end
	if LuaFnIsCharacterLiving(sceneId, targetId) ~= 1 then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_163}" )
		return 0
	end
	if IsInDist( sceneId, selfId, targetId, 3 ) ~= 1 then
		return 0
	end
	local Ft = x197049_g_Tab[DataId];
	if not Ft then
		return 0
	end
	local misIndex = GetMissionIndexByID(sceneId,selfId,x197049_g_MissionId)
	local Isok = GetMissionParam(sceneId,selfId,misIndex,Ft[1])
	if Isok == 1 then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_155}" )
		return 0
	end
	return 1; --不需要任何条件，并且始终返回1。
end

--**********************************
--消耗检测及处理入口：
--系统会在技能消耗的时间点调用这个接口，并根据这个函数的返回值确定以后的流程是否执行。
--返回1：消耗处理通过，可以继续执行；返回0：消耗检测失败，中断后续执行。
--注意：这不光负责消耗的检测也负责消耗的执行。
--**********************************
function x197049_OnDeplete( sceneId, selfId )
	-- if(0<LuaFnDepletingUsedItem(sceneId, selfId)) then
		-- return 1;
	-- end
	return 1;
end

--**********************************
--只会执行一次入口：
--聚气和瞬发技能会在消耗完成后调用这个接口（聚气结束并且各种条件都满足的时候），而引导
--技能也会在消耗完成后调用这个接口（技能的一开始，消耗成功执行之后）。
--返回1：处理成功；返回0：处理失败。
--注：这里是技能生效一次的入口
--**********************************
function x197049_OnActivateOnce( sceneId, selfId )
	if 1 ~= IsHaveMission(sceneId, selfId, x197049_g_MissionId) then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_149}" )
		return 0
	end
	local ItemId = LuaFnGetItemIndexOfUsedItem( sceneId, selfId );
	if x197049_g_ItemId ~= ItemId then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_148}" )
		return 0
	end
	local nPos = GetBagPosByItemSn(sceneId, selfId, x197049_g_ItemId);
	local _,ItemInfo = LuaFnGetItemCreator(sceneId,selfId,nPos);
	local _,_,targetId,DataId = strfind(ItemInfo,"(%d+),(%d+)")
	targetId = tonumber(targetId);
	DataId = tonumber(DataId);
	if not targetId or not DataId then
		return 0
	end
	if LuaFnIsCharacterLiving(sceneId, targetId) ~= 1 then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_163}" )
		return 0
	end
	if IsInDist( sceneId, selfId, targetId, 3 ) ~= 1 then
		return 0
	end
	local Ft = x197049_g_Tab[DataId];
	if not Ft then
		return 0
	end
	local misIndex = GetMissionIndexByID(sceneId,selfId,x197049_g_MissionId)
	local Isok = GetMissionParam(sceneId,selfId,misIndex,Ft[1])
	if Isok == 1 then
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_155}" )
		return 0
	end
	SetMissionByIndex(sceneId, selfId,misIndex,Ft[1],1)
	x197049_Tip( sceneId,selfId,Ft[2] );
	Isok = 1;
	for i = 1,6 do
		if 1 ~= GetMissionParam(sceneId,selfId,misIndex,i) then
			Isok = nil;
			break
		end
	end
	if Isok == 1 then
		SetMissionByIndex(sceneId, selfId,misIndex,0,Isok);
		x197049_Tip( sceneId,selfId,"#{HDYD_120822_144}" )
	end
	return 1	
end

--**********************************
--引导心跳处理入口：
--引导技能会在每次心跳结束时调用这个接口。
--返回：1继续下次心跳；0：中断引导。
--注：这里是技能生效一次的入口
--**********************************
function x197049_OnActivateEachTick( sceneId, selfId)
	return 1; --不是引导性脚本, 只保留空函数.
end

function x197049_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end


