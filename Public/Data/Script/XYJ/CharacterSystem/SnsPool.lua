--SNS
--2019-9-1 09:55:44 逍遥子
x900032_g_ScriptId = 900032
--**********************************
-- 向添加SNS池中添加数据
--**********************************
function x900032_AddNewMsgToSnsPool(sceneId,selfId,nData)
	--此处参数及其他详见 SNS系统规划.xlsx
	local nSelfGuid = LuaFnGetGUID(sceneId,selfId)
	local nHand = openfile("./XYD_DataBase/SnsPool/"..tostring(nSelfGuid)..".txt", "r")
	if nHand and nil ~= nHand then
		local nAllData = read(nHand, "*a")
		nAllData = nData.."\n"..nAllData
		nHand = openfile("./XYD_DataBase/SnsPool/"..tostring(nSelfGuid)..".txt", "wb")
		if nil ~= nHand  then
			write(nHand,nAllData)
			closefile(nHand)
		end
	else
		nHand = openfile("./XYD_DataBase/SnsPool/"..tostring(nSelfGuid)..".txt", "wb")
		if nil ~= nHand  then
			write(nHand,nData.."\n")
			closefile(nHand)
		end
	end
end
--**********************************
-- 请求SNS信息
--**********************************
function x900032_SnsDataPoolRequestSnsList(sceneId,selfId,nGuid,nPage)
	--0 0 是第一次刷新
	if nPage == 0 then
		nPage = 1
	end
	local nSelfGuid = LuaFnGetGUID(sceneId,selfId)
	local nLine = 0
	local nDataPoolTab = {}
	local nHand = openfile("./XYD_DataBase/SnsPool/"..tostring(nSelfGuid)..".txt", "r")
	if nHand and nil ~= nHand then
		for i = 1,1000 do
			local nData = read(nHand, "*l")  --R
			if nData == nil then
				break
			else
				nDataPoolTab[i] = nData
				nLine = nLine + 1
			end
		end
		closefile(nHand)
	end
	local nCurrentNum = 0
	if nLine > 6 then
		nCurrentNum = 6
	else
		nCurrentNum = nLine
	end
	local nTotalPage = ceil(nLine/6)
--	x900032_NotifyTip( sceneId, selfId, "nCurrentNum "..nCurrentNum )
	BeginUICommand( sceneId )
		local nFinalCurrentNum = 0
		--DATA POOL MAX IS 6
		for i = 1,nCurrentNum do
			if nDataPoolTab[((nPage - 1) * 6) + i] ~= nil then
				nFinalCurrentNum = nFinalCurrentNum + 1
			end
		end
		--g_CurrNum
		UICommand_AddInt(sceneId,nFinalCurrentNum)
		UICommand_AddInt(sceneId,nPage) --当前页
		UICommand_AddInt(sceneId,nTotalPage) --总页数
		UICommand_AddInt(sceneId,nSelfGuid)
		--isopen
		UICommand_AddInt(sceneId,1)
		--
		UICommand_AddString( sceneId,GetName(sceneId,selfId))
		--DATA POOL MAX IS 6
		for i = 1,nCurrentNum do
			if nDataPoolTab[((nPage - 1) * 6) + i] ~= nil then
				nFinalCurrentNum = nFinalCurrentNum + 1
				UICommand_AddString( sceneId,nDataPoolTab[((nPage - 1) * 6) + i])
			end
		end
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000105)
end
--**********************************
-- 聚宝盆祈福
--**********************************
function x900032_SnsGameDoPray(sceneId,selfId,nType)
	--0 self 1 target
	local nExp = GetMissionDataEx(sceneId,selfId,MD_SNS_GAME_EXP)
	if nExp >= 20 then
		x900032_NotifyTip( sceneId, selfId, "#{JBP_110221_38}" )
		return
	end
	local nTime = GetMissionDataEx(sceneId,selfId,MD_SNS_GAME_TIME)
	if nTime == GetDayTime() then
		x900032_NotifyTip( sceneId, selfId, "#{JBP_110223_45}" )
		return
	end
	nExp = nExp + 1
	LuaFnUpdateMissionDataToClient(sceneId,selfId,2,0)
	BeginUICommand( sceneId )
		UICommand_AddInt(sceneId,0)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000104)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,0,nExp)
	SetMissionDataEx(sceneId,selfId,MD_SNS_GAME_EXP,nExp)
	SetMissionDataEx(sceneId,selfId,MD_SNS_GAME_TIME,GetDayTime())
	x900032_NotifyTip( sceneId, selfId, "#{JBP_110221_39}" )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	--此处参数及其他详见 SNS系统规划.xlsx
	--此处IMGINDEX均用1
	local nTime = LuaFnDayTime2DateTime(sceneId,selfId,GetDayTime())
	x900032_AddNewMsgToSnsPool(sceneId,selfId,"1,0,-1,-1,"..nTime..",1")
--	x900032_SnsDataPoolRequestSnsList(sceneId,selfId,LuaFnGetGUID(sceneId,selfId),1)
	return
end
--**********************************
-- 领取聚宝盆奖励
--**********************************
function x900032_SnsGameTakePrize(sceneId,selfId)
	local nExp = GetMissionDataEx(sceneId,selfId,MD_SNS_GAME_EXP)
	if nExp ~= 20 then
		return
	end
	--发放奖励
	YuanBao(sceneId,selfId,selfId,1,200)
	--数据重置
	SetMissionDataEx(sceneId,selfId,MD_SNS_GAME_EXP,0)
	x900032_NotifyTip( sceneId, selfId, "#{JBP_110223_44}" )
	
	local nTime = GetMissionDataEx(sceneId,selfId,MD_SNS_GAME_TIME)
	local nCanReply = 0
	if nTime ~= GetDayTime() then
		nCanReply = 1;
	end
	LuaFnUpdateMissionDataToClient(sceneId,selfId,2,nCanReply)
	BeginUICommand( sceneId )
		UICommand_AddInt(sceneId,0)
		--
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000104)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
end
--**********************************
-- 打开SNSGAME
--**********************************
function x900032_OpenSnsGame(sceneId,selfId,nType,nX,nY)
	local nGuid = LuaFnGetGUID(sceneId,selfId)
	local nExp = GetMissionDataEx(sceneId,selfId,MD_SNS_GAME_EXP)
	local nTime = GetMissionDataEx(sceneId,selfId,MD_SNS_GAME_TIME)
	local nCanReply = 0
	if nTime ~= GetDayTime() then
		nCanReply = 1;
	end
	--这里发现数据粘包情况，所以采用MD传输
	LuaFnUpdateMissionDataToClient(sceneId,selfId,0,nExp)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,1,nGuid)
	LuaFnUpdateMissionDataToClient(sceneId,selfId,2,nCanReply)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nType)
		UICommand_AddInt( sceneId, nX)
		UICommand_AddInt( sceneId, nY)
		--
		UICommand_AddString( sceneId,GetName(sceneId,selfId))
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000103)
	--刷新SNS数据
	x900032_SnsDataPoolRequestSnsList(sceneId,selfId,nGuid,1)
end
--**********************************
-- 屏幕中间信息提示
--**********************************
function x900032_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
	AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end