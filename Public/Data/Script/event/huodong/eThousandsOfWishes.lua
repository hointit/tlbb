--循环任务
--一千零一夜
--逍遥子重写 QQ857904341
--************************************************************************
--MisDescBegin
--脚本号
x808131_g_ScriptId = 808131

x808131_g_MinBoomNum = 1001 --爆发奖励的次数
x808131_g_ItemMsg = {50313001,50313002,50313003,50313004,50313005,50313006} --爆发的时候的奖励包

--接受任务NPC属性
x808131_g_Position_X=282
x808131_g_Position_Z=276
x808131_g_SceneID=1
x808131_g_AccomplishNPC_Name="梁道士"

--上一个任务的ID
--x808131_g_MissionIdPre = 

--任务号
x808131_g_MissionId = 1161

--任务目标npc
x808131_g_Name	="梁道士"

x808131_g_ItemId	= 30505255

--任务归类
x808131_g_MissionKind = 12

--任务等级
x808131_g_MissionLevel = 10000

--是否是精英任务
x808131_g_IfMissionElite = 0

--********下面几项是动态显示的内容，用于在任务列表中动态显示任务情况******
x808131_g_IsMissionOkFail = 0					--变量的第0位
--**********************************以上是动态****************************


--任务文本描述
x808131_g_MissionName="#{SQXY_09061_4}"
x808131_g_MissionInfo="#{SQXY_09061_39}"  --任务描述至于什么地方合适，你只要打开#Y背包#W里的任务道具栏，右键点一下这个#Y愿灵泉#W，它就能给你相关的提示。
x808131_g_MissionTarget="#{SQXY_09061_11}"		--任务目标
x808131_g_ContinueInfo="#{SQXY_09061_19}"		--未完成任务的npc对话
x808131_g_MissionComplete="#{SQXY_09061_36}"					--完成任务npc说话的话
x808131_g_ItemBonus={{id=20502010,num=1}} --许愿果 暂用
x808131_g_SignPost = {x = 282, z = 276, tip = "梁道士"}
x808131_g_MoneyBonus=20000
x808131_g_SignPost_1 = {x = 157, z = 188, tip = "许愿点"}
x808131_g_Custom	= { {id="向许愿树许愿",num=1} }  --原来是5

--MisDescEnd
--************************************************************************

--角色Mission变量说明
--0号：任务状态
--1号：
--2号：所在场景编号
--3号：指定x坐标
--4号：指定z坐标
--5号：未用
--6号：未用
--7号：未用

--宝藏位置
x808131_g_TreasureAddress = {	{scene=4,x=157,z=188}}
--**********************************
--任务入口函数
--**********************************
function x808131_OnDefaultEvent( sceneId, selfId, targetId )	--点击该任务后执行此脚本
	if IsHaveMission(sceneId,selfId,x808131_g_MissionId) > 0 then
		--发送任务需求的信息
		BeginEvent(sceneId)
			AddText(sceneId,x808131_g_MissionName)
			AddText(sceneId,x808131_g_ContinueInfo)
			AddMoneyBonus( sceneId, x808131_g_MoneyBonus )
		EndEvent( )
		bDone = x808131_CheckSubmit( sceneId, selfId )
		DispatchMissionDemandInfo(sceneId,selfId,targetId,x808131_g_ScriptId,x808131_g_MissionId,bDone)
	--满足任务接收条件
	elseif x808131_CheckAccept(sceneId,selfId) > 0 then
		--发送任务接受时显示的信息
		BeginEvent(sceneId)
			AddText(sceneId,x808131_g_MissionName)
			AddText(sceneId,x808131_g_MissionInfo)
			AddText(sceneId,"#{M_MUBIAO}#r")
			AddText(sceneId,x808131_g_MissionTarget)
			for i, item in x808131_g_ItemBonus do
				AddItemBonus( sceneId, item.id, item.num )
			end
			AddMoneyBonus( sceneId, x808131_g_MoneyBonus )
		EndEvent( )
		DispatchMissionInfo(sceneId,selfId,targetId,x808131_g_ScriptId,x808131_g_MissionId)
	end
end

--**********************************
--列举事件
--**********************************
function x808131_OnEnumerate( sceneId, selfId, targetId )

    --如果玩家还未完成上一个任务
    --if 	IsMissionHaveDone(sceneId,selfId,g_MissionIdPre) <= 0 then
    --	return
    --end
    --如果玩家完成过这个任务
    if IsMissionHaveDone(sceneId,selfId,x808131_g_MissionId) > 0 then
    	return 
    --如果已接此任务
    elseif IsHaveMission(sceneId,selfId,x808131_g_MissionId) > 0 then
		AddNumText(sceneId,x808131_g_ScriptId,x808131_g_MissionName,2,-1);  --这里屏蔽掉，不让他继续增加任务号
        return 

    --满足任务接收条件
    elseif x808131_CheckAccept(sceneId,selfId) > 0 then

		AddNumText(sceneId,x808131_g_ScriptId,x808131_g_MissionName,1,-1);

      end
end

--**********************************
--检测接受条件
--**********************************
function x808131_CheckAccept( sceneId, selfId )
	--需要30级以上才能接
	if GetLevel( sceneId, selfId ) >= 30 then
		return 1
	else
		return 0
	end
end

--**********************************
--接受
--**********************************
function x808131_OnAccept( sceneId, selfId )

	local nDayCount = GetMissionDataEx( sceneId, selfId,MISSION_XUYUAN )
	local nLastDay = GetHighWord( nDayCount )
	local nCount = GetLowWord( nDayCount )
	local nToday = GetDayTime()
	if x808131_CheckAccept(sceneId, selfId )<=0 then
		return
	end
	--看看等级够不够
	if GetLevel(sceneId,selfId) < 30 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{SQXY_09061_8}")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
    --检测今天是否超过1次	
	if nLastDay == nToday and nCount >= 1 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{SQXY_09061_7}")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	SceneNum = x808131_g_TreasureAddress[1].scene
	X		 = x808131_g_TreasureAddress[1].x
	Z		 = x808131_g_TreasureAddress[1].z
--	if LuaFnGetTaskItemBagSpace(sceneId,selfId) < 1 then
--		Msg2Player(  sceneId, selfId,"#Y你的任务背包已经满了。", MSG2PLAYER_PARA )
--	else
		--加入任务到玩家列表
		local ret1 = AddMission( sceneId,selfId, x808131_g_MissionId, x808131_g_ScriptId, 0, 0, 1 )
		local nData_xy = 0
		if nLastDay ~= nToday then
			nCount=0
			nData_xy = SetHighWord( nData_xy, nToday )
			nData_xy = SetLowWord( nData_xy, 1 )
		else
			nData_xy = SetHighWord( nData_xy, nToday )
			nData_xy = SetLowWord( nData_xy, nCount + 1 )
		end
		SetMissionDataEx( sceneId, selfId, MISSION_XUYUAN, nData_xy )
		if ret1 > 0  then
			--设置任务变量宝物的场景编号和坐标位置
			misIndex = GetMissionIndexByID(sceneId,selfId,x808131_g_MissionId)		--得到任务在20个任务中的序列号
			SetMissionByIndex(sceneId,selfId,misIndex,0,0)					--根据序列号把任务变量的第一位置0	第一位是完成/失败情况
			SetMissionByIndex(sceneId,selfId,misIndex,2,SceneNum)		--把第三位置为宝物的场景编号
			SetMissionByIndex(sceneId,selfId,misIndex,3,X)					--把第四位置为宝物的X坐标
			SetMissionByIndex(sceneId,selfId,misIndex,4,Z)					--把第五位置为宝物的Z坐标
			--AddItemListToHuman(sceneId,selfId)
			Msg2Player( sceneId, selfId,"#Y接受任务：一千零一个愿望",MSG2PLAYER_PARA )
		    Msg2Player( sceneId, selfId, "@*;flagPOS;" .. sceneId .. ";" .. X .. ";" .. Z .. ";".."许愿点", MSG2PLAYER_PARA )
			Msg2Player( sceneId, selfId, "@*;flashPOS;" .. sceneId .. ";" .. X .. ";" .. Z .. ";" .. "许愿点", MSG2PLAYER_PARA )
			SetMissionDataEx(sceneId,selfId,MD_WISHTREE_NUM,0)--重置数据
--			BeginEvent(sceneId)
--				AddText(sceneId, "你得到了愿灵泉。");
--			EndEvent(sceneId)
--			DispatchMissionTips(sceneId,selfId)
			CallScriptFunction( SCENE_SCRIPT_ID, "AskTheWay", sceneId, selfId, sceneId, x808131_g_SignPost_1.x, x808131_g_SignPost_1.z, x808131_g_SignPost_1.tip )
		else
			Msg2Player( sceneId, selfId,"#{SQXY_09061_9}", MSG2PLAYER_PARA )
		end
--	end
end

--**********************************
--放弃
--**********************************
function x808131_OnAbandon( sceneId, selfId )
	--删除玩家任务列表中对应的任务
    res = DelMission( sceneId, selfId, x808131_g_MissionId )
	if res > 0 then
		--移去任务物品
	    Msg2Player( sceneId, selfId, "@*;flagNPCdel;" .. sceneId .. ";" .. "许愿点", MSG2PLAYER_PARA )
	    Msg2Player( sceneId, selfId, "@*;flashNPCdel;" .. sceneId .. ";" .. "许愿点", MSG2PLAYER_PARA )
	end
end

--**********************************
--继续
--**********************************
function x808131_OnContinue( sceneId, selfId, targetId )
	--提交任务时的说明信息
    BeginEvent(sceneId)
		AddText(sceneId,x808131_g_MissionName)
		AddText(sceneId,x808131_g_MissionComplete)
		AddMoneyBonus( sceneId, x808131_g_MoneyBonus )
		for i, item in x808131_g_ItemBonus do
			AddItemBonus( sceneId,item.id, item.num )
		end
    EndEvent( )
    DispatchMissionContinueInfo(sceneId,selfId,targetId,x808131_g_ScriptId,x808131_g_MissionId)
end

--**********************************
--检测是否可以提交
--**********************************
function x808131_CheckSubmit( sceneId, selfId )
	if GetMissionDataEx(sceneId,selfId,MD_WISHTREE_NUM) >= 5 then
        return	1
    else
        return	0
    end
end

--**********************************
--提交
--**********************************
function x808131_OnSubmit( sceneId, selfId, targetId,selectRadioId )
	if x808131_CheckSubmit( sceneId, selfId, selectRadioId ) == 1 then
    	BeginAddItem(sceneId)
			for i, item in x808131_g_ItemBonus do
				AddItem( sceneId,item.id, item.num )
			end
		ret = EndAddItem(sceneId,selfId)
		--添加任务奖励
		if ret > 0 then
			AddMoney(sceneId,selfId,x808131_g_MoneyBonus );
			LuaFnAddExp( sceneId, selfId,80000)
			ret = DelMission( sceneId, selfId, x808131_g_MissionId )
			if ret > 0 then
				MissionCom( sceneId, selfId, x808131_g_MissionId )
				AddItemListToHuman(sceneId,selfId)
				Msg2Player(  sceneId, selfId,"#Y完成任务：一千零一个愿望",MSG2PLAYER_PARA )
					BeginEvent(sceneId)
						AddText(sceneId,"#{SQXY_09061_21}")
					EndEvent(sceneId)
					DispatchMissionTips(sceneId,selfId)
					--CallScriptFunction( 210212, "OnDefaultEvent",sceneId, selfId, targetId)
				--======================================================
				--ACTIVE SYSTEM 20181230 ADD
				CallScriptFunction( 990012, "AddActivePoint", sceneId, selfId,4,20)
				--======================================================
				--======================================================
				--SALARY SYSTEM 20181230 ADD
				CallScriptFunction( 002102, "AddSalary", sceneId, selfId,8,8)
				--======================================================
			end
		else
			--任务奖励没有加成功
			BeginEvent(sceneId)
				AddText(sceneId,"#{SQXY_09061_20}");
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		end
	end
end

--**********************************
--杀死怪物或玩家
--**********************************
function x808131_OnKillObject( sceneId, selfId, objdataId )
end

--**********************************
--进入区域事件
--**********************************
function x808131_OnEnterArea( sceneId, selfId, zoneId )
end

--**********************************
--道具改变
--**********************************
function x808131_OnItemChanged( sceneId, selfId, itemdataId )
end

--**********************************
--道具使用
--**********************************
function x808131_OnUseItem( sceneId, selfId, BagIndex )
	--如果任务已经完成
	
	misIndex = GetMissionIndexByID(sceneId,selfId,x808131_g_MissionId)
	x808131_g_MissionCondition = GetMissionParam(sceneId,selfId,misIndex,0)		--获得任务状态
	scene = GetMissionParam(sceneId,selfId,misIndex,2)					--获得宝物场景号
	treasureX = GetMissionParam(sceneId,selfId,misIndex,3)				--获得宝物X坐标
	treasureZ = GetMissionParam(sceneId,selfId,misIndex,4)				--获得宝物Z坐标
	
	if x808131_g_MissionCondition == 1 then
		BeginEvent(sceneId)
			AddText(sceneId,"许愿已经完成，快去梁道士处交还任务吧！")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	--取得玩家当前坐标
	PlayerX = GetHumanWorldX(sceneId,selfId)
	PlayerZ = GetHumanWorldZ(sceneId,selfId)
	--计算玩家与宝藏的距离
	Distance = floor(sqrt((treasureX-PlayerX)*(treasureX-PlayerX)+(treasureZ-PlayerZ)*(treasureZ-PlayerZ)))
	if sceneId==scene or sceneId==71 or sceneId==72 then
	else
		BeginEvent(sceneId)
			AddText(sceneId,"数据异常，许愿失败！请联系《易青网单：醉江山》运营团队解决此问题！")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	if Distance > 5 then
		BeginEvent(sceneId)
			AddText(sceneId,"#{SQXY_09061_14}".."当前坐标距离许愿树还有"..Distance.."米")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif Distance <= 5 then
		--x808131_g_MinBoomNum
		local nSuccessNum = GetMissionDataEx(sceneId,selfId,MD_WISHTREE_NUM)
		if nSuccessNum < 5 then
			local nWishNumber = LuaFnGetWorldGlobalData(WG_XuYuanShuNumTime)
			if nWishNumber == 500 then
				BeginEvent(sceneId)
				AddText(sceneId,"恭喜你感动了许愿树，这颗红宝石(3级)是你诚意的结晶。")
				EndEvent(sceneId)
                DispatchMissionTips(sceneId,selfId)
				TryRecieveItem( sceneId, selfId, 50313004, 1 )--给红宝石3级
				AddGlobalCountNews( sceneId,LuaFnGetName(sceneId,selfId).."#{SQXY_09061_1}")	
			elseif nWishNumber == 800 then
				BeginEvent(sceneId)
				AddText(sceneId,"恭喜你感动了许愿树，这颗红宝石(4级)是你诚意的结晶。")
				EndEvent(sceneId)
                DispatchMissionTips(sceneId,selfId)
				TryRecieveItem( sceneId, selfId, 50413004, 1 )--给红宝石4级
				AddGlobalCountNews( sceneId,LuaFnGetName(sceneId,selfId).."#{SQXY_09061_2}")	
			elseif nWishNumber == 1000 then
				--1001个愿望的时候该发奖了
				AddGlobalCountNews( sceneId,LuaFnGetName(sceneId,selfId).."#{SQXY_09061_3}")	
				BeginEvent(sceneId)
				AddText(sceneId,"恭喜你感动了许愿树，这颗红宝石(6级)是你诚意的结晶。")
				EndEvent(sceneId)
                DispatchMissionTips(sceneId,selfId)
				TryRecieveItem( sceneId, selfId, 50613004, 1 )--给红宝石6级
				x808131_SendGiftToAllPeople(sceneId,selfId,x808131_g_ItemMsg) --给大家发奖
			end
			LuaFnSetWorldGlobalData(WG_XuYuanShuNumTime,nWishNumber+1)
			CallScriptFunction( SCENE_SCRIPT_ID, "AskTheWay", sceneId, selfId, sceneId, x808131_g_SignPost.x, x808131_g_SignPost.z, x808131_g_SignPost.tip )
            DelItem( sceneId, selfId, x808131_g_ItemId, 1 )
            if nSuccessNum == 5 then
				BeginEvent(sceneId)
					AddText(sceneId,"你已经完成5次许愿，快回去找梁道士提交任务领取奖励吧。")
				EndEvent(sceneId)
				DispatchMissionTips(sceneId,selfId)
				SetMissionByIndex(sceneId,selfId,misIndex,0,1)		--把任务状态变量设置为1,表示已经完成  40001113
				SetMissionByIndex(sceneId,selfId,misIndex,1,1)		--把任务状态变量设置为1,表示已经完成
				return
			end
			if nSuccessNum < 5 then
                BeginEvent(sceneId)
				AddText(sceneId,"#{SQXY_09061_18}".."你已经完成第"..tostring(nSuccessNum + 1).."次许愿。")
				EndEvent(sceneId)
                DispatchMissionTips(sceneId,selfId)
				SetMissionDataEx(sceneId,selfId,MD_WISHTREE_NUM,nSuccessNum+1)
			end
		end
	end
end
--**********************************
--给大家发奖
--**********************************
function x808131_SendGiftToAllPeople(sceneId,objID,nItemID)
	local nMaxItemNum = getn(nItemID);		--掉落包最多出现数量
	local nSpaceX = 20;	--X方向正负方向 偏移范围
	local nSpaceZ = 20;	--Z方向正负方向 偏移范围
	local nDropNum = 20;	--生成掉落包数量
	local nDropTime = 60*1000;--掉落包消失时间 单位毫秒
	local nObjX, nObjZ = GetWorldPos(sceneId, objID);
	nObjX = floor(nObjX)
	nObjZ = floor(nObjZ)
	local nObjZ_Min = nObjX -nSpaceX;
	local nObjZ_Max;
	if nObjZ_Min < 0 then 
		nObjZ_Max = nObjX+nSpaceX-nObjZ_Min;
		nObjZ_Min = 0;
	else
		nObjZ_Max = nObjX+nSpaceX;
	end
	local nSpace_Min = nObjZ -nSpaceZ;
	local nSpace_Max;
	if nSpace_Min < 0 then 
		nSpace_Max = nObjZ +nSpaceZ-nSpace_Min;
		nSpace_Min = 0;
	else
		nSpace_Max = nObjZ +nSpaceZ;
	end
	local nSpace_X_Tab = {};
	local nSpace_Z_Tab = {};
	for i = nObjZ_Min,nObjZ_Max do
		tinsert(nSpace_X_Tab,i)
	end
	for i = nSpace_Min,nSpace_Max do
		tinsert(nSpace_Z_Tab,i)
	end
	local nSpace_Z_Tab_Tract = {};
	local nSpace_X_Tab_Tract = {};
	nObjX = getn(nSpace_X_Tab)
	for i=1,nDropNum do
		nObjZ = random(nObjX)
		tinsert(nSpace_Z_Tab_Tract,nSpace_X_Tab[nObjZ])
		tremove(nSpace_X_Tab,nObjZ)
		nObjX=nObjX-1
	end
	nObjX = getn(nSpace_Z_Tab)
	for i=1,nDropNum do
		nObjZ = random(nObjX)
		tinsert(nSpace_X_Tab_Tract,nSpace_Z_Tab[nObjZ])
		tremove(nSpace_Z_Tab,nObjZ)
		nObjX=nObjX-1
	end
	local nDropItemNum = getn(nItemID)
	local nDropItem_ID,nDropItem_NUMB,nDropItem_BOXID;
	for i=1,nDropNum do
		nDropItem_ID=random(nDropItemNum)
		nDropItem_ID=nItemID[nDropItem_ID]
		nDropItem_NUMB=random(nMaxItemNum)
		nDropItem_BOXID = LuaFnItemBoxEnterSceneEx(sceneId, nSpace_Z_Tab_Tract[i], nSpace_X_Tab_Tract[i], 773, nDropTime);
		if nDropItem_BOXID and nDropItem_BOXID ~= -1 then
			for i=1,nDropItem_NUMB do
				AddItemToBox(sceneId, nDropItem_BOXID, QUALITY_MUST_BE_CHANGE, 1, nDropItem_ID);
			end
		end
	end
	
end
