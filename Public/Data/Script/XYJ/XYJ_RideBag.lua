--坐骑背包
--build 2019-7-13 19:25:33 XYZ QQ857904341
x900023_g_scriptId = 900023
--MD_ACTIVE_RIDE_POINT 	 = 150 --目前激活的坐骑点
--MD_ACTIVE_RIDE_ID		 = 151 --目前激活的坐骑ID

x900023_g_TestTable = {10141865,10141864,10141863,10141862,10141861}
--**********************************
--背包容量检查
--**********************************
function x900023_CheckMountBagSpace(sceneId,selfId)
	local nPacketData = x900023_GetPack(sceneId,selfId)
	local nNowActiveMountNum = 0;
	for i = 1,5 do
		if nPacketData[i] ~= -1 then
			nNowActiveMountNum = nNowActiveMountNum + 1;
		end
	end
	if nNowActiveMountNum >= 5 then --装备栏满了，这步还要执行
		x900023_NotifyTip( sceneId, selfId, "#{ZQGZ_110512_07}" )
		return 0
	end
	return 1
end
--**********************************
--坐骑穿戴前验证请求
--**********************************
function x900023_AskRideBagStatus(sceneId,selfId,nIndex)
	--1000000096
end
--**********************************
--坐骑取出
--**********************************
function x900023_OutRideBag(sceneId,selfId,nIndex)
	if LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
		x900023_NotifyTip( sceneId, selfId, "#{ZQGZ_110512_12}");
		return
	end
	local nPacketData = x900023_GetPack(sceneId,selfId)
	
	if nIndex == -10 then--修正数组索引
		nIndex = 1
	else
		nIndex = nIndex + 1
	end
	
	if nPacketData[nIndex] == nil or nPacketData[nIndex] == -1 then
		return
	end
	--首先看看是不是正在激活的坐骑
	local nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 108 )
	local nNowActiveMountIndex = nPacketData[nIndex];
	local nNowActiveMountNum = 0;
	for i = 1,5 do
		if nPacketData[i] ~= -1 then
			nNowActiveMountNum = nNowActiveMountNum + 1;
		end
	end
	if nItemId == nNowActiveMountIndex then
		if nNowActiveMountNum ~= 1 then
			--x900023_NotifyTip( sceneId, selfId, "当前坐骑正在激活中，请更换激活的坐骑后再予以卸下")
			--return
		end
		LuaFnEraseItem(sceneId,selfId,108); --只有1个坐骑的时候才可以这样，必须保证容器内有一个物品存在
	end
	
	local nRetPos = TryRecieveItem( sceneId, selfId, nPacketData[nIndex], 1)
	LuaFnItemBind(sceneId,selfId,nRetPos);
	nPacketData[nIndex] = -1
	x900023_SetPack(sceneId,selfId,nPacketData);
	x900023_AskRideBag(sceneId,selfId);
end
--**********************************
--玩家坐骑刷新
--**********************************
function x900023_RefreshMount(sceneId,selfId)
	local nItemId = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 108 )
	if nItemId == 0 then --坐骑容器被清空
		return
	end
	local nPacketData = x900023_GetPack(sceneId,selfId)
	local nNowActiveMountNum = 0;
	for i = 1,5 do
		if nPacketData[i] ~= -1 then
			nNowActiveMountNum = nNowActiveMountNum + 1;
		end
	end
	local nNowActiveMountIndex = 1;
	if nNowActiveMountNum > 0 then
		--证明当前有坐骑激活
		local nNowActiveMountId = GetMissionDataEx(sceneId,selfId,MD_ACTIVE_RIDE_POINT)
		nNowActiveMountIndex = nPacketData[nNowActiveMountId]
	end
	if nNowActiveMountNum == 0 then
		--当前没有坐骑激活
		SetMissionDataEx(sceneId,selfId,MD_ACTIVE_RIDE_POINT,1)
	end
	if nNowActiveMountNum >= 5 then --装备栏满了，这步还要执行
		LuaFnEquipTransToNew(sceneId, selfId,108,nNowActiveMountIndex)
		x900023_NotifyTip( sceneId, selfId, "#{ZQGZ_110512_07}" )
		return
	end
	for i = 1,5 do
		if nPacketData[i] == -1 then
			nPacketData[i] = nItemId;
			break
		end
	end
	if nNowActiveMountIndex ~= 1 then
		LuaFnEquipTransToNew(sceneId, selfId,108,nNowActiveMountIndex)
	end
	x900023_SetPack(sceneId,selfId,nPacketData);
	x900023_AskRideBag(sceneId,selfId);
	
end
--**********************************
--请求当前坐骑状态
--**********************************
function x900023_AskRideStatus(sceneId,selfId)
	local nNowMountID = x900023_IsHaveMount(sceneId,selfId)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nNowMountID ) --现在的坐骑ID
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 1000000029 )
	--横扫乾坤特写 2019-10-28 22:12:30 逍遥子
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, 416) == 1 then
		return
	end
	LuaFnHumanUseSkill(sceneId,selfId,21,-1,-1,-1,-1)
end
--**********************************
--更换激活坐骑
--**********************************
function x900023_RefreshRideBag(sceneId,selfId,nID)
	-- nID == -10为默认
	local nNowRidePoint = 0;
	if nID == -10 then
		nID = 1
	else
		nID = nID + 1
		
	end
	nNowRidePoint = nID
	local nNowActiveMountId = GetMissionDataEx(sceneId,selfId,MD_ACTIVE_RIDE_POINT)
	if nNowActiveMountId == nID then
		return
	end
	local nPacketData = x900023_GetPack(sceneId,selfId)
	SetMissionDataEx(sceneId,selfId,MD_ACTIVE_RIDE_POINT,nNowRidePoint)
	LuaFnEquipTransToNew(sceneId, selfId,108,nPacketData[nID])
	local nNowMountID = x900023_IsHaveMount(sceneId,selfId)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nNowRidePoint - 1 )--当前激活的坐骑点
		UICommand_AddInt( sceneId, nNowMountID) --现在的坐骑ID
		--坐骑背包数据
		for i = 1,5 do
			UICommand_AddInt( sceneId, nPacketData[i])
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 1000000028 )
end
--**********************************
--请求背包数据
--**********************************
function x900023_AskRideBag(sceneId,selfId)
	local nNowActiveMountId = GetMissionDataEx(sceneId,selfId,MD_ACTIVE_RIDE_POINT)
	if nNowActiveMountId == 0 then
		nNowActiveMountId = 1;
	end
	local nNowMountID = x900023_IsHaveMount(sceneId,selfId)
	local nPacketData = x900023_GetPack(sceneId,selfId)
--	local nNowActiveMountNum = 0;
--	for i = 1,5 do
--		if LuaFnGetEquipVisualAndImpactInTable(sceneId,nPacketData[i]) ~= -1 then
--			nNowActiveMountNum = nNowActiveMountNum + 1;
--		end
--	end
--	if nNowActiveMountNum == 0 then
--		LuaFnEraseItem(sceneId,selfId,108) --防止特殊情况
--	end
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nNowActiveMountId - 1 )--当前激活的坐骑点
		UICommand_AddInt( sceneId, nNowMountID ) --现在的坐骑ID
		--坐骑背包数据
		for i = 1,5 do
			UICommand_AddInt( sceneId, nPacketData[i])
		end
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 1000000028 )
end
--**********************************
--判断有无坐骑以及坐骑ID
--**********************************
function x900023_IsHaveMount(sceneId,selfId)
	local nMountID = -1;
	if LuaFnIsModelOrMount( sceneId, selfId ) == 1 then
		local nBuffID = 0;
		for i = 5000,5200 do 
			if  LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then 
				nBuffID = i;
				break
			end
		end
		nMountID = CallScriptFunction(990007, "GetMountID", sceneId, selfId,nBuffID)
	end
	return nMountID
end
--**********************************
--写坐骑背包数据
--**********************************
function x900023_SetPack(sceneId,selfId,Data)
	local FinData = ""
	for i = 1,5 do
		FinData = FinData..tostring(Data[i]).."\n"
	end
	local nHandle = openfile("./XYD_DataBase/MountBag/"..tostring(LuaFnObjId2Guid(sceneId,selfId))..".txt", "w")
	if nHandle and nil ~= nHandle then
		if FinData ~= nil and FinData ~= "" then
			write(nHandle, FinData)
		end
		closefile(nHandle)
	end
end
--**********************************
--获取坐骑背包数据
--**********************************
function x900023_GetPack(sceneId,selfId)
	local nMountBag = {-1,-1,-1,-1,-1}
	local nHand = openfile("./XYD_DataBase/MountBag/"..tostring(LuaFnObjId2Guid(sceneId, selfId))..".txt", "r")
	if nHand and nil ~= nHand then
		for i = 1,5 do
			local LineData = read(nHand, "*l")
			if LineData ~= nil then
				nMountBag[i] = tonumber(LineData)
			end
		end
		closefile(nHand)
	else
		for i=1,5 do
			nMountBag[i] = -1;
		end
	end
	return nMountBag
end
--**********************************
--醒目提示
--**********************************
function x900023_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end