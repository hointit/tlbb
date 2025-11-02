--洛阳NPC
--杨时
--普通
x000040_g_XinFaData = {
	[0] = {1,2,3,4,5,6,55,72},
	[1] = {7,8,9,10,11,12,56,73},
	[2] = {13,14,15,16,17,18,57,74},
	[3] = {19,20,21,22,23,24,58,75},
	[4] = {25,26,27,28,29,30,59,76},
	[5] = {31,32,33,34,35,36,60,77},
	[6] = {37,38,39,40,41,42,61,78},
	[7] = {43,44,45,46,47,48,62,79},
	[8] = {49,50,51,52,53,54,63,80},
	[9] = {0,0,0,0,0,0,0,0},
	[10] = {64,65,66,67,68,69,70,71},
	[11] = {81,82,83,84,85,86,87,88},
	[12] = {89,90,91,92,93,94,95,96},--新增鬼谷
}
--**********************************
--事件交互入口
--**********************************
function x000040_OnDefaultEvent( sceneId, selfId,targetId )
    local  PlayerName=GetName(sceneId,selfId)	
	local  PlayerSex=GetSex(sceneId,selfId)
	if PlayerSex == 0 then
		PlayerSex = "姑娘"
	else
		PlayerSex = "少侠"
	end
	--旧心法数据
--	local nOldMenpai = GetMenPai(sceneId,selfId)
--	local XinFaLevel = {}
--	for i = 1,8 do
--        if HaveXinFa(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][i]) > 0 then
--            XinFaLevel[i] = LuaFnGetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][i])
--		else
--			if i < 7 then
--                XinFaLevel[i] = 1
--            else
--                XinFaLevel[i] = 0
--            end
--        end
--    end
--	LuaFnJoinMenpai(sceneId, selfId, selfId, nOldMenpai)
--	--新心法数据
--	LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][1],XinFaLevel[1])
--	LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][2],XinFaLevel[2])
--	LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][3],XinFaLevel[3])
--	LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][4],XinFaLevel[4])
--	LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][5],XinFaLevel[5])
--	LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][6],XinFaLevel[6])
--    if XinFaLevel[7] >= 1 then
--	    LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][7],XinFaLevel[7])
--    end
--    if XinFaLevel[8] >= 1 then
--	    LuaFnSetXinFaLevel(sceneId,selfId,x000040_g_XinFaData[nOldMenpai][8],XinFaLevel[8])
--    end
	
	
--	AddSkill(sceneId,selfId,286)
--	AddSkill(sceneId,selfId,287)
--	AddSkill(sceneId,selfId,288)
--	AddSkill(sceneId,selfId,289)
--	AddSkill(sceneId,selfId,290)
	
	BeginEvent(sceneId)
		AddText(sceneId,"  "..PlayerName..PlayerSex.."，你也是来拜见老师的吗？我和师兄专程来看望他老人家，不等到老师我们就一直不走。")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--洛阳鸿福宝箱刷新时间
function x000040_isSetBoxTime(sceneId,nTime)
         if nTime == 1100 then
		   return 1
		 elseif nTime == 1105 then
		   return 1
		 elseif nTime == 1110 then
		   return 1
		 elseif nTime == 1115 then
		   return 1
		 elseif nTime == 1120 then
		   return 1
		 elseif nTime == 1125 then
		   return 1
		   --////以上为11点时间节点
		 elseif nTime == 1300 then
		   return 1
		 elseif nTime == 1305 then
		   return 1
		 elseif nTime == 1310 then
		   return 1
		 elseif nTime == 1315 then
		   return 1
		 elseif nTime == 1320 then
		   return 1
		 elseif nTime == 1325 then
		   return 1
		   --*****以上13点时间节点
		 elseif nTime == 1500 then
		   return 1
		 elseif nTime == 1505 then
		   return 1
		 elseif nTime == 1510 then
		   return 1
		 elseif nTime == 1515 then
		   return 1
		 elseif nTime == 1520 then
		   return 1
		 elseif nTime == 1525 then
		   return 1
		 elseif nTime == 1700 then
		   return 1
		 elseif nTime == 1705 then
		   return 1
		 elseif nTime == 1710 then
		   return 1
		 elseif nTime == 1715 then
		   return 1
		 elseif nTime == 1720 then
		   return 1
		 elseif nTime == 1725 then
		   return 1
		 elseif nTime == 1900 then
		   return 1
		 elseif nTime == 1905 then
		   return 1
		 elseif nTime == 1910 then
		   return 1
		 elseif nTime == 1915 then
		   return 1
		 elseif nTime == 1920 then
		   return 1
		 elseif nTime == 1925 then
		   return 1
		 elseif nTime == 2100 then
		   return 1
		 elseif nTime == 2105 then
		   return 1
		 elseif nTime == 2110 then
		   return 1
		 elseif nTime == 2115 then
		   return 1
		 elseif nTime == 2120 then
		   return 1
		 elseif nTime == 2125 then
		   return 1
		 elseif nTime == 2300 then
		   return 1
		 elseif nTime == 2305 then
		   return 1
		 elseif nTime == 2310 then
		   return 1
		 elseif nTime == 2315 then
		   return 1
		 elseif nTime == 2320 then
		   return 1
		 elseif nTime == 2325 then
		   return 1
		 end  
	return 0	 
end
--**********************************
--临时洛阳鸿福宝箱刷新
--**********************************
function x000040_OnPaoDianTimer( sceneId)
         local WorldPos = {{172,309},{194,335}}--42517，42518，42519
		 local nMonster = {42517,42518,42519}
		 ---处理时间问题。。
		 local nTime = (GetHour() *100) + GetMinute()
		 if x000040_isSetBoxTime(sceneId,nTime) ~= 0 then
		   for i = 1,5 do
		      local nBox = random(1,3)
			  local nScitpID = {229033,229034,229035}
		      local monstid = LuaFnCreateMonster(sceneId, 42516+nBox, random(WorldPos[1][1],WorldPos[2][1]), random(WorldPos[1][2],WorldPos[2][2]), 3, -1, nScitpID[nBox] )
			  SetCharacterDieTime( sceneId, monstid, 60000 )
		   end
		 end
end
