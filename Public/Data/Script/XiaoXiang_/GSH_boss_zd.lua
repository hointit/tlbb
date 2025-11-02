--潇湘制作原创QQ1400003003
--皇冠二开 QQ31230021300
x904609_g_ScriptId	= 904609
--物品{物品ID,物品数量,爆率},{物品ID,物品数量,爆率},{物品ID,物品数量,爆率},{物品ID,物品数量,爆率},
--1-100层的爆率
x904609_g_BL={
	--红利票1000	--灶王节礼包	--2万点元宝票    --醒目酒 500
[1]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--第一关掉落
[2]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--唐门额外观山海令
[3]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--第二关掉落
[4]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--额外掉落【魁元弟子令】、10Wyb票、名士礼包
[5]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--陶华潘涂掉落
[6]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--负伤陶华潘涂掉落
[7]={{38001565,1,50},{38002012,1,15},{30008088,1,100},{38004354,1,30}},--暴怒陶华潘涂掉落

}


function x904609_OnDie( sceneId, selfId, killerId )
	-- local CengShu=LuaFnGetCopySceneData_Param(sceneId, 8)	--获取层数
	-- local DiaoLuoID=x904609_g_BL[CengShu]					--获取掉落包数据
	-- local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)	--返回当前场景里面的玩家数量
	-- for i=0,nHumanCount-1 do
	-- local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i)	----读取场景玩家参数信息
		-- for e=1,getn(DiaoLuoID) do
			-- if random(1,100)<=DiaoLuoID[e][3] then
				-- local pos
				-- for w=1,DiaoLuoID[e][2] do
					-- pos=TryRecieveItem(sceneId,nHumanId,DiaoLuoID[e][1],1)
				-- end
				-- local str = format( "#P".."#{_INFOUSR%s}在观山海"..CengShu.."层和队友齐心协力大战["..GetName(sceneId,selfId).."]获得了%s个#{_INFOMSG%s}", GetName(sceneId,nHumanId),DiaoLuoID[e][2],GetBagItemTransfer(sceneId,nHumanId,pos) )
				-- BroadMsgByChatPipe( sceneId, nHumanId, str, 4 )	--发系统公告
			-- end
		-- end
	-- end

end
