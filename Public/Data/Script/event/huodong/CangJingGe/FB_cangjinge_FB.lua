-- 807005
-- 临时写的脚本，存在bug，只作单机娱乐，若用于商业，后果自负--by 烟囱

--************************************************************************
x807005_g_ScriptId = 807005

--************************************************************************

--x807005_g_Item = 39910005

x807005_g_CopySceneName = "藏经阁"

x807005_g_CopySceneType = FUBEN_PORTECT_PET 	--副本类型，定义在ScriptGlobal.lua里面

x807005_g_CloseTime = 30*60   -----副本存在时间
x807005_g_XiaoGuaiCount = 13   -----小怪刷怪数量
x807005_g_XiaoGuaiTime = 60   -----每波小怪的相隔时间 
x807005_g_CopySceneMap = "cangjingge.nav"
x807005_g_Exit = "cangjingge.ini"
x807005_g_LimitMembers = 1				--可以进副本的最小队伍人数
x807005_g_TickTime = 1						--回调脚本的时钟时间（单位：秒/次）
x807005_g_LimitTotalHoldTime = 360  --副本可以存活的时间（单位：次数）,如果此时间到了，则任务将会失败
x807005_g_LimitTimeSuccess = 500	--副本时间限制（单位：次数），如果此时间到了，任务完成
x807005_g_CloseTick = 3						--副本关闭前倒计时（单位：次数）
x807005_g_NoUserTime = 10				--副本中没有人后可以继续保存的时间（单位：秒）
x807005_g_DeadTrans = 0						--死亡转移模式，0：死亡后还可以继续在副本，1：死亡后被强制移出副本
x807005_g_Fuben_X = 64						--进入副本的位置X
x807005_g_Fuben_Z = 103						--进入副本的位置Z
x807005_g_Back_X = 264							--源场景位置X
x807005_g_Back_Z = 278							--源场景位置Z
x807005_g_Back_SceneId = 18			--源场景Id

-- 场景Id
x807005_g_PetSceneId = 18

x807005_g_SetpTime = 1

x807005_g_SetpWaiteTime_1 = 15
x807005_g_SetpWaiteTime_2 = 25
x807005_g_SetpWaiteTime_3 = 35 
x807005_g_SetpWaiteTime_4 = 45
x807005_g_SetpWaiteTime_5 = 55
x807005_g_SetpWaiteTime_6 = 65
x807005_g_SetpWaiteTime_7 = 75
x807005_g_SetpWaiteTime_8 = 85 

------为军官 左
x807005_g_MonsterInfo_1 = {id=13583,x=23,z=47,ai=9,ai_f=0,p=0 }

---  为军官 右
x807005_g_MonsterInfo_2 = {id=13583,x=103,z=48,ai=9,ai_f=0, p=1 }
						   
 ----盗书恶僧左
x807005_g_MonsterInfo_3 = {id=13574,x=23,z=47,ai=9 ,ai_f=0, p=0 }
						   
 ----盗书恶僧右
x807005_g_MonsterInfo_4 = {id=13574,x=103,z=48,ai=9 ,ai_f=0, p=1 }
						   
 ----BOSS
x807005_g_MonsterInfo_5 = {id=13592,x=64,z=32 ,ai=9 ,ai_f=234, p=0 }
						   
 



------------少林武僧的ID---------------
x807005_g_MonsterAI = { {id=13565,ai=226}, 
						{id=13566,ai=226},
						{id=13567,ai=226},
						{id=13568,ai=226},
						{id=13569,ai=226},
						{id=13570,ai=226},
						{id=13571,ai=226},
						{id=13572,ai=226},
						{id=13573,ai=226},
}
x807005_g_MonsterInfo_Count_1 = 10
x807005_g_MonsterInfo_Count_2 = 7
x807005_g_MonsterInfo_Count_3 = 8
x807005_g_MonsterInfo_Count_4 = 5
x807005_g_MonsterInfo_Count_5 = 5
x807005_g_MonsterInfo_Count_6 = 8
x807005_g_MonsterInfo_Count_7 = 20
--**********************************
--任务入口函数
--**********************************
function x807005_OnDefaultEvent( sceneId, selfId, targetId )
 
	
	if GetNumText()==1010 then
		BeginEvent(sceneId)
				AddText(sceneId,"    贫僧近来通过演算和打探江湖消息，了解到有一群恶僧多次侵入少林欲夺取少林武学典籍。而少林云游武僧多在#G雁南#W集结，然后回寺援助。每天的#G10：45、16：30、21：30和23：00#W就是我们集结的时间。");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	-- 0
	if LuaFnHasTeam(sceneId,selfId) < 1  then
		BeginEvent(sceneId)
			AddText(sceneId,"#B藏经阁");
			AddText(sceneId,"   进入副本需要一支队伍。");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	-- 2，检测队伍是不是够人数
	if GetTeamSize(sceneId,selfId) < 1  then
		BeginEvent(sceneId)
			AddText(sceneId,"#B藏经阁");
			AddText(sceneId,"  进入副本需要一支队伍。");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	-- 3，检测玩家是不是队长
	if GetTeamLeader(sceneId,selfId) ~= selfId    then
		BeginEvent(sceneId)
			AddText(sceneId,"#B藏经阁");
			AddText(sceneId,"  进入副本需要一支队伍。");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	-- 4，检测是不是人都到位了
	if GetTeamSize(sceneId,selfId) ~= GetNearTeamCount(sceneId,selfId)  then
		BeginEvent(sceneId)
			AddText(sceneId,"#B藏经阁");
			AddText(sceneId,"  进入副本需要一支队伍。");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	-- 1，玩家等级
	local nPlayerNum = GetNearTeamCount(sceneId,selfId)
	local strName = {}
	strName[1] = ""
	strName[2] = ""
	strName[3] = ""
	strName[4] = ""
	strName[5] = ""
	strName[6] = ""
	local ret = 1
 	
	for i=0, nPlayerNum-1  do
		local nPlayerId = GetNearTeamMember(sceneId,selfId, i)
		if GetLevel(sceneId, nPlayerId) < 40  then
			ret = 0
			strName[i+1] = GetName(sceneId, nPlayerId)
		end
	end
	
	local nCount = 0
	if ret == 0  then
		local szAllName = ""
		for i=1, 6  do
			if strName[i] ~= ""  then
				if nCount == 0  then
					szAllName = strName[i]
				else
					szAllName = szAllName .. "、" .. strName[i]
				end
				nCount = nCount+1
			end
		end
		BeginEvent(sceneId)
			AddText(sceneId,"#B藏经阁");
			AddText(sceneId,"  您队伍中有成员（" .. szAllName .. "）等级低于40级，不能参加藏经阁。");
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	 
		x807005_MakeCopyScene(sceneId, selfId, targetId)
		LuaFnDeleteMonster(sceneId, targetId)
	 
end

--**********************************
--列举事件
--**********************************
function x807005_OnEnumerate( sceneId, selfId, targetId )
 
        AddText(sceneId,"    贫僧近来通过演算和打探江湖消息，了解到有一群恶僧多次侵入少林欲夺取少林武学典籍。而少林云游武僧多在#G雁南#W集结，然后回寺援助。每天的#G10：45、16：30、21：30和23：00#W就是我们集结的时间。");
	AddNumText( sceneId, x807005_g_ScriptId, "藏经阁",10 ,-1  )
	AddNumText( sceneId, x807005_g_ScriptId, "关于藏经阁",11 ,1010  )

end

--**********************************
--检测接受条件
--**********************************
function x807005_CheckAccept( sceneId, selfId )
	
end

--**********************************
--询问玩家是否要进入副本
--**********************************
function x807005_AskEnterCopyScene( sceneId, selfId )
	
end

--**********************************
--接受
--**********************************
function x807005_OnAccept( sceneId, selfId, targetId )
	
end

--**********************************
--玩家同意进入副本
--**********************************
function x807005_AcceptEnterCopyScene( sceneId, selfId )
	
end

--**********************************
--创建副本
--**********************************
function x807005_MakeCopyScene( sceneId, selfId, targetId )
	
	-- 使用队员的等级来算出怪物的等级
	local param0 = 4;
	local param1 = 3;

	--最终结果
	local mylevel = 0;

	--临时变量
	local memId;
	local tempMemlevel = 0;
	local level0 = 0;
	local level1 = 0;
	local i;
	
	local nearmembercount = GetNearTeamCount(sceneId,selfId)
	for	i = 0, nearmembercount - 1 do
		memId = GetNearTeamMember(sceneId, selfId, i);
		tempMemlevel = GetLevel(sceneId, memId);
		level0 = level0 + (tempMemlevel ^ param0);
		level1 = level1 + (tempMemlevel ^ param1);
	end
	
	if level1 == 0 then
		mylevel = 0
	else
		mylevel = level0/level1;
	end
	
	if nearmembercount == -1  then  --没有队伍
		mylevel = GetLevel(sceneId, selfId)
	end
	
	leaderguid=LuaFnObjId2Guid(sceneId,selfId)
	LuaFnSetSceneLoad_Map(sceneId, "cangjingge.nav"); --地图是必须选取的，而且必须在Config/SceneInfo.ini里配置好
	LuaFnSetCopySceneData_TeamLeader(sceneId, leaderguid);
	LuaFnSetCopySceneData_NoUserCloseTime(sceneId, x807005_g_NoUserTime*1000);
	LuaFnSetCopySceneData_Timer(sceneId, x807005_g_TickTime*1000);
	LuaFnSetCopySceneData_Param(sceneId, 0, x807005_g_CopySceneType);--设置副本数据，这里将0号索引的数据设置为999，用于表示副本号999(数字自定义)
	LuaFnSetCopySceneData_Param(sceneId, 1, x807005_g_ScriptId);--将1号数据设置为副本场景事件脚本号
	LuaFnSetCopySceneData_Param(sceneId, 2, 0);		--设置定时器调用次数
	LuaFnSetCopySceneData_Param(sceneId, 3, -1);	--设置副本入口场景号, 初始化
	LuaFnSetCopySceneData_Param(sceneId, 4, 0);		--设置副本关闭标志, 0开放，1关闭
	LuaFnSetCopySceneData_Param(sceneId, 5, 0);		--设置离开倒计时次数
	LuaFnSetCopySceneData_Param(sceneId, 6, GetTeamId(sceneId,selfId)); --保存队伍号
	LuaFnSetCopySceneData_Param(sceneId, 7, 0) ;	--杀死Boss的数量
	
	-- 剧情用到的变量清空
	for i=8, 31 do
		LuaFnSetCopySceneData_Param(sceneId, i, 0)
	end
	
	local PlayerMaxLevel = GetHumanMaxLevelLimit()
	local iniLevel;
	if mylevel < 10 then
		iniLevel = 1;
	elseif mylevel < PlayerMaxLevel then
		iniLevel = floor(mylevel/10);
	else
		iniLevel = floor(PlayerMaxLevel/10);
	end
	
	-- 使用第8位，记录怪物实际的等级
	LuaFnSetCopySceneData_Param(sceneId,8, mylevel)  ---实际等级
	LuaFnSetCopySceneData_Param(sceneId,9, iniLevel) ---取整的等级
	
	LuaFnSetCopySceneData_Param(sceneId,10, GetMonsterDataID(sceneId, targetId))

	local x,z = GetWorldPos(sceneId,selfId)
	LuaFnSetCopySceneData_Param(sceneId,16, x)
	LuaFnSetCopySceneData_Param(sceneId,17, z)
	
	

	local bRetSceneID = LuaFnCreateCopyScene(sceneId)

	BeginEvent(sceneId)
		if bRetSceneID>0 then
			AddText(sceneId,"副本创建成功！")
		else
			AddText(sceneId,"副本数量已达上限，请稍候再试！")
		end
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)
	
end

--**********************************
--副本事件
--**********************************
function x807005_OnCopySceneReady( sceneId, destsceneId )
	
	--进入副本的规则
	-- 1，如果这个文件没有组队，就传送这个玩家自己进入副本
	-- 2, 如果玩家有队伍，但是玩家不是队长，就传送自己进入副本
	-- 3，如果玩家有队伍，并且这个玩家是队长，就传送自己和附近队友一起进去

	LuaFnSetCopySceneData_Param(destsceneId, 3, sceneId) --设置副本入口场景号
	leaderguid  = LuaFnGetCopySceneData_TeamLeader(destsceneId)
	leaderObjId = LuaFnGuid2ObjId(sceneId,leaderguid)
	
	if LuaFnIsCanDoScriptLogic( sceneId, leaderObjId ) ~= 1 then			-- 处于无法执行逻辑的状态
		return
	end
	
	-- 检测玩家是不是有队伍
	if LuaFnHasTeam( sceneId, leaderObjId ) == 0  then   -- 没有队伍
		x807005_GotoScene(sceneId, leaderObjId, destsceneId)
	else
		if IsCaptain(sceneId, leaderObjId) == 0  then
			x807005_GotoScene(sceneId, leaderObjId, destsceneId)
		else
			local	nearteammembercount = GetNearTeamCount( sceneId, leaderObjId) 
			local mems = {}
			for	i=0,nearteammembercount-1 do
				mems[i] = GetNearTeamMember(sceneId, leaderObjId, i)
				x807005_GotoScene(sceneId, mems[i], destsceneId)
			end
		end
	end

end

function x807005_GotoScene(sceneId, ObjId, destsceneId)
	NewWorld( sceneId, ObjId, destsceneId, x807005_g_Fuben_X, x807005_g_Fuben_Z) ;
end


--**********************************
--有玩家进入副本事件
--**********************************
function x807005_OnPlayerEnter( sceneId, selfId )
	SetPlayerDefaultReliveInfo( sceneId, selfId, "%10", -1, "0", sceneId, x807005_g_Fuben_X, x807005_g_Fuben_Z )
	SetUnitCampID(sceneId, selfId, selfId, 100)
	x807005_TipAllHuman( sceneId, "窃书恶僧将于15秒后开始进攻，注意在20分钟将他们全部击退！" )
	---AddGlobalCountNews ( sceneId, "窃书恶僧将于15秒后开始进攻，注意在20分钟将他们全部击退！" )	
end

--**********************************
--有玩家在副本中死亡事件
--**********************************
function x807005_OnHumanDie( sceneId, selfId, killerId )
	
end

--**********************************
--放弃
--**********************************
function x807005_OnAbandon( sceneId, selfId )
	
end

--**********************************
-- 回城，只有城市任务副本可以调用此接口
--**********************************
function x807005_BackToCity( sceneId, selfId )
	
end

--**********************************
--继续
--**********************************
function x807005_OnContinue( sceneId, selfId, targetId )
	
end	

--**********************************
--检测是否可以提交
--**********************************
function x807005_CheckSubmit( sceneId, selfId, selectRadioId )
	
end

--**********************************
--提交
--**********************************
function x807005_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	
end

 
--**********************************
--提示所有副本内玩家
--**********************************
function x807005_TipAllHuman( sceneId, Str )
	-- 获得场景里头的所有人
	local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
	
	-- 没有人的场景，什么都不做
	if nHumanNum < 1 then
		return
	end
	
	for i=0, nHumanNum-1  do
		local PlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
		BeginEvent(sceneId)
			AddText(sceneId, Str)
		EndEvent(sceneId)
		DispatchMissionTips(sceneId, PlayerId)
	end
end

--**********************************
--杀死怪物或玩家
--**********************************
function x807005_OnKillObject( sceneId, selfId, objdataId, objId )
	
end

--**********************************
--进入区域事件
--**********************************
function x807005_OnEnterZone( sceneId, selfId, zoneId )
	
end

--**********************************
--道具改变
--**********************************
function x807005_OnItemChanged( sceneId, selfId, itemdataId )
	
end

--**********************************
--副本场景定时器事件
--**********************************
function x807005_OnCopySceneTimer( sceneId, nowTime )
	
		
	--副本时钟读取及设置
	--取得已经执行的定时次数
	local TickCount = LuaFnGetCopySceneData_Param( sceneId, 2 )
	TickCount = TickCount + 1
	--设置新的定时器调用次数
	LuaFnSetCopySceneData_Param( sceneId, 2, TickCount )
	--副本关闭标志
	local leaveFlag = LuaFnGetCopySceneData_Param( sceneId, 4 )
    local nLastTime = x807005_g_CloseTime
	
	-- 计时器主要要按照时间来安排刷怪
	local nPreTime = LuaFnGetCopySceneData_Param(sceneId, 11)
	local nCurTime = LuaFnGetCurrentTime()
	
		
	local shijianTime = LuaFnGetCopySceneData_Param(sceneId,13)  ---记录
	 
	local nPreTime_1 = LuaFnGetCopySceneData_Param(sceneId, 14)   
	
	local NndTime = LuaFnGetCopySceneData_Param(sceneId, 21)   -------结束时间标志
	local nBeginTimeFlag = LuaFnGetCopySceneData_Param(sceneId, 22)  ----开始时间标志

	if TickCount == 1  then
		local nMonterLevel = LuaFnGetCopySceneData_Param(sceneId, 8)
		local nMonterIniID = LuaFnGetCopySceneData_Param(sceneId, 9)
		local nMonterID  = LuaFnGetCopySceneData_Param(sceneId, 10)		
		local nAi = 0
		for i=1, 5  do
			if x807005_g_MonsterAI[i].id == nMonterID  then
				nAi = x807005_g_MonsterAI[i].ai
			end
		end
		
		local nRetrievalMonterID = 0
		if nMonterIniID >= 11 then
		   nRetrievalMonterID = nMonterID + 8	
		else
		   nRetrievalMonterID = nMonterID + nMonterIniID - 3		
		end		
		local nNpcId = LuaFnCreateMonster(sceneId, nRetrievalMonterID,64, 105, 9 , 226 , -1 )
		SetUnitCampID(sceneId, nNpcId, nNpcId, 100)
		SetCharacterTitle(sceneId, nNpcId, "少林高僧")
		SetMonsterFightWithNpcFlag(sceneId, nNpcId, 1)
		local nStep = LuaFnGetCopySceneData_Param(sceneId, 12)		 			 
		LuaFnSetCopySceneData_Param(sceneId, 15, nNpcId)
	end
	
	
 
	if  TickCount == 10   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第一次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将开始下一次进攻！" )
		x807005_CreateNpcBOSS(sceneId,0  )	
		x807005_CreateXiaoBOSS(sceneId,0 )
	end
		
	if  TickCount == x807005_g_XiaoGuaiTime*2    then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由右上角开始第二次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将开始下一次进攻！" )
		x807005_CreateNpcBOSS(sceneId,1  ) 
		x807005_CreateXiaoBOSS(sceneId,1 )
		 
	end
 
	if  TickCount ==  x807005_g_XiaoGuaiTime*3     then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第三次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将开始下一次进攻！" )
		x807005_CreateNpcBOSS(sceneId ,0 ) 
		x807005_CreateXiaoBOSS(sceneId,0 )
		 
	end
		 

	if  TickCount ==  x807005_g_XiaoGuaiTime*4      then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由右上角开始第四次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将开始下一次进攻！" )
		x807005_CreateNpcBOSS(sceneId ,1 ) 
		x807005_CreateXiaoBOSS(sceneId,1 )
		 
	end
	 
	if TickCount ==  x807005_g_XiaoGuaiTime*5       then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第五次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将开始下一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,0 )
		x807005_CreateXiaoBOSS(sceneId,0 )
		 
	end
		 

	if TickCount ==  x807005_g_XiaoGuaiTime*6  then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由右上角开始第六次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将开始下一次进攻！" )
		x807005_CreateXiaoBOSS(sceneId,1 ) 
		x807005_CreateNpcBOSS(sceneId ,1 )
		  
	end
	 
	if TickCount ==  x807005_g_XiaoGuaiTime*7   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第七次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将进行后一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,0 )
		x807005_CreateXiaoBOSS(sceneId ,0)
		 
	end
	if TickCount ==  x807005_g_XiaoGuaiTime*8   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由右上角开始第八次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将进行后一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,1 )
		x807005_CreateXiaoBOSS(sceneId ,1)
		 
	end
	if TickCount ==  x807005_g_XiaoGuaiTime*9   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第九次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将进行后一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,0 )
		x807005_CreateXiaoBOSS(sceneId ,0)
		 
	end
	if TickCount ==  x807005_g_XiaoGuaiTime*10   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由右上角开始第十次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将进行后一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,1 )
		x807005_CreateXiaoBOSS(sceneId ,1)
		 
	end
	if TickCount ==  x807005_g_XiaoGuaiTime*11   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第十一次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将进行后一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,0 )
		x807005_CreateXiaoBOSS(sceneId ,0)
		 
	end
	if TickCount ==  x807005_g_XiaoGuaiTime*12  then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由右上角开始第十二次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后窃书恶僧将进行后一次进攻！" )		 
	    x807005_CreateNpcBOSS(sceneId ,1 )
		x807005_CreateXiaoBOSS(sceneId ,1)
		 
	end
	if TickCount ==  x807005_g_XiaoGuaiTime*13   then
		x807005_TipAllHuman( sceneId, "窃书恶僧将由左上角开始第十三次攻击！" )
		x807005_TipAllHuman( sceneId,  "30秒后头目蒙面恶僧将出现！" )		 
	    x807005_CreateNpcBOSS(sceneId ,0 )
		x807005_CreateXiaoBOSS(sceneId ,0)
	end
	
	if TickCount ==  (x807005_g_XiaoGuaiTime*13 + 30)   then		 
		local Npc = x807005_g_MonsterInfo_5 		 
		local nNpcId = x807005_CreateNpc(sceneId, Npc.id, Npc.x, Npc.z,	Npc.ai, Npc.ai_f, 807005 )
		SetUnitCampID(sceneId, nNpcId, nNpcId, 101)
		SetMonsterFightWithNpcFlag(sceneId, nNpcId, 1)
		SetCharacterTitle(sceneId, nNpcId, "妙手空空")
		x807005_TipAllHuman( sceneId, "头目蒙面恶僧出现！！" )
		LuaFnSetCopySceneData_Param(sceneId, 13, nNpcId)
	end
	
	local bOk = 0	
	local nNpcId = LuaFnGetCopySceneData_Param(sceneId, 15)
	local nMonsterCount = GetMonsterCount(sceneId)
	for i=0, nMonsterCount-1   do
		    local nMontserid = GetMonsterObjID(sceneId, i)
			if nNpcId == nMontserid    then				 
				bOk = 1
			end
			
	end
	
	if bOk == 0  then
		x807005_TipAllHuman(sceneId, "守护僧死亡，挑战失败")		
		local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
		for i=0, nHumanNum-1  do
			local nPlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
			 x807005_KickOut( sceneId, nPlayerId )
		end		
	end	
	
	if TickCount >= nLastTime - 20   then
		local nNpcId = LuaFnGetCopySceneData_Param(sceneId, 15)
		local bOk = 0
		local nMonsterCount = GetMonsterCount(sceneId)
		for i=0, nMonsterCount-1   do
			local nMontserid = GetMonsterObjID(sceneId, i)
			if nNpcId == nMontserid   then
				-- 完成
				bOk = 1
			end
		end
		
		if bOk == 1  and  NndTime ==0  then
			local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
			if nHumanNum < 1 then
				return
			end
			x807005_TipAllHuman(sceneId, "藏经阁挑战成功！")	
			LuaFnSetCopySceneData_Param(sceneId, 21, 1) 		
			local nLeaderId = 0			
			for i=0, nHumanNum-1  do
				local nPlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
				if GetTeamLeader(sceneId, nPlayerId) == nPlayerId  then
					nLeaderId = nPlayerId
				end
			end
			if nLeaderId == 0  then
				return
			end
			
			local szLeaderName = GetName(sceneId, nLeaderId)
			local str = format("#G藏经阁内#P，#{_INFOUSR%s}#P带领众江湖好汉挫败了恶僧盗取少林绝技的阴谋，将恶僧偷盗的秘笈完璧归赵。真是武林豪杰的典范啊！！",szLeaderName)
			BroadMsgByChatPipe(sceneId, nLeaderId, str, 4)
		end
	end
	
	if TickCount == nLastTime - 15  then
		x807005_TipAllHuman(sceneId, "副本将在15秒后关闭。")
		 
	end

	if TickCount == nLastTime - 10  then
		x807005_TipAllHuman(sceneId, "副本将在10秒后关闭。")
		 
	end
	
	-- 时间结束，
	if TickCount == nLastTime - 5  then
		x807005_TipAllHuman(sceneId, "副本将在5秒后关闭。")
		 
	end
	
	-- 时间结束，
	if TickCount == nLastTime  then
		local nHumanNum = LuaFnGetCopyScene_HumanCount(sceneId)
		for i=0, nHumanNum-1  do
			local nPlayerId = LuaFnGetCopyScene_HumanObjId(sceneId, i)
			 x807005_KickOut( sceneId, nPlayerId )
		end
	end
	
end


function x807005_OnDie(sceneId, objId, killerId)
     
	       LuaFnSetCopySceneData_Param(sceneId, 2, (x807005_g_CloseTime - 20) ) 
			 

end


function x807005_KickOut( sceneId, objId )
    local oldsceneId = LuaFnGetCopySceneData_Param( sceneId, 3 )	--取得副本入口场景号
	local x = LuaFnGetCopySceneData_Param( sceneId, 16 ) --进入时的坐标X
	local z = LuaFnGetCopySceneData_Param( sceneId, 17 ) --进入时的坐标Z
	
	if LuaFnIsObjValid( sceneId, objId ) == 1 then
	    NewWorld( sceneId, objId, oldsceneId, x, z )
	end
	
end

function x807005_CreateNpcBOSS(sceneId,fangxiang  )
        local Npc = x807005_g_MonsterInfo_1   ---左
		if fangxiang ==1 then 
			Npc = x807005_g_MonsterInfo_2   ---左
	    end
		
		
		for i=1, x807005_g_XiaoGuaiCount  do
		        local nNpcId = x807005_CreateNpc(sceneId, Npc.id, Npc.x, Npc.z,	Npc.ai, Npc.ai_f, -1)
				if nNpcId > 0 then
				SetUnitCampID(sceneId, nNpcId, nNpcId, 101)
				SetMonsterFightWithNpcFlag(sceneId, nNpcId, 1)
				SetPatrolId(sceneId, nNpcId, Npc.p)	
			    end	
	    end
end

function  x807005_CreateXiaoBOSS(sceneId,fangxiang )
	   if fangxiang ==0 then
		 local nMonsterIda = LuaFnCreateMonster(sceneId, 13579, 23 , 47, 9, -1, -1)
		 SetUnitCampID(sceneId, nMonsterIda, nMonsterIda, 101)
		 SetMonsterFightWithNpcFlag(sceneId, nMonsterIda, 1)
		 SetPatrolId(sceneId, nMonsterIda, 0 )
	   else
		  local nMonsterIdb = LuaFnCreateMonster(sceneId, 13579, 103 , 48, 9, -1, -1)
		  SetUnitCampID(sceneId, nMonsterIdb, nMonsterIdb, 101)
		  SetMonsterFightWithNpcFlag(sceneId, nMonsterIdb, 1)
		  SetPatrolId(sceneId, nMonsterIdb, 1 )
	   end	 

end

--**********************************
-- 通用创建怪物函数
--**********************************
function x807005_CreateNpc(sceneId, NpcId, x, y, Ai, AiFile, Script)
	local PlayerLevel = LuaFnGetCopySceneData_Param(sceneId, 8)
	local ModifyLevel = LuaFnGetCopySceneData_Param(sceneId, 9)
	local nNpcId = 0	
	if ModifyLevel >= 11 then
	   nNpcId = NpcId + 8 
	else
	   nNpcId = NpcId + ModifyLevel-3
	end	
	
	local nMonsterId = LuaFnCreateMonster(sceneId, nNpcId, x, y, Ai, AiFile, Script)
	SetLevel(sceneId, nMonsterId, PlayerLevel)
	return nMonsterId
end

 