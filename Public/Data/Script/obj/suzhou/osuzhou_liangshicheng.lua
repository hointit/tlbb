-- 修改[褚少微 2008.5.29 添加,魔兵天将,极品装备放出。]
-- 修改[易青 2021-2-1 修复无法重楼之芒无法兑换重楼，菜单整理][BUG 121]
-- 001067 重楼、套装兑换NPC

-- 梁师成
-- 脚本号
x001067_g_ScriptId = 001067

--所拥有的事件ID列表
x001067_g_eventList={889058, 889061}

--解决流失率兑换门派套装事件脚本
x001067_g_MenPaiTaoScriptId = 500617
x001067_g_EquipType = -1
x001067_g_EquipList={	
-- 重楼装备：10553100--重楼链 10553101--重楼戒	
-- 重楼装备：10553102--重楼玉 10553110--重楼甲
{ n= 7100,id= 10553101,tip = 1},
{ n= 7100,id= 10553102,tip = 1},
{ n= 8100,id= 10553100,tip = 2},{ n = 8100,id = 10553101,tip = 2},
{ n= 8100,id= 10553102,tip = 2},{ n = 8100,id = 10553110,tip = 2},
{ n= 6100,id=10553101,tip = 3},--所需材料重楼之泪
{ n= 9100,id=10553102,tip = 3},--所需材料重楼之芒
{ n= 11100,id=10553102,tip = 4},
}

--兑换所需材料：
x001067_g_Stone2ID = 20309018 --新增二级万灵石(绑定) 
x001067_g_StoneList={
-- 1级石头
{n=1,id=20309010,num=6,str="1级万灵石"},
-- 2级石头
{n=2,id=20309011,num=8,str="2级万灵石"},
-- 3级石头
{n=3,id=20309012,num=10,str="3级万灵石"},
-- 4级石头
{n=4,id=20309013,num=12,str="4级万灵石"},
-- 5级石头
{n=5,id=20309014,num=14,str="5级万灵石"},
-- 6级石头
{n=6,id=20309015,num=16,str="6级万灵石"},

-- 重楼兑换所需物品：
{n=7,id=38000539,num= 255,str="魔尊魂武"},
{n=8,id=38001375,num= 255,str="魔尊血玉"},	
{n=9,id=20310101,num= 100,str="重楼之泪"},--兑换重楼戒
{n=10,id=20310102,num=100,str="重楼之芒"},--兑换重楼玉
}

--**********************************
--事件列表
--**********************************
function x001067_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  #{JPZB_0610_01}")
		for i, eventId in x001067_g_eventList do
			CallScriptFunction( eventId, "OnEnumerate",sceneId, selfId, targetId )
		end
		AddNumText( sceneId, x001067_g_ScriptId, "魔兵天降介绍", 11, 10000 )		
		AddNumText( sceneId, x001067_g_ScriptId, "重楼之芒魔兵天降", 6, 6000 )
		AddNumText( sceneId, x001067_g_ScriptId, "重楼之泪魔兵天降", 6, 9000 )
		AddNumText( sceneId, x001067_g_ScriptId, "#{MDJH_141014_12}", 6, 8000 )--魔尊血玉铸重楼
		AddNumText( sceneId, x001067_g_ScriptId, "#{KVKCS_130326_22}", 6, 7000 )--魔尊魂武铸重楼
		--AddNumText( sceneId, x001067_g_ScriptId, "重楼五行令牌", 6, 11000 )--魔尊魂武铸重楼
		--AddNumText( sceneId, x001067_g_ScriptId, "战区重楼兑换", 6, 71 )
		--AddNumText( sceneId, x001067_g_ScriptId, "进阶真重楼", 6, 81 )

		
		AddNumText( sceneId, x001067_g_ScriptId, "离开……", 0, 0 )

	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--事件交互入口
--**********************************
function x001067_OnDefaultEvent( sceneId, selfId,targetId )
	x001067_UpdateEventList( sceneId, selfId, targetId )
end

--**********************************
--事件列表选中一项
--**********************************
function x001067_OnEventRequest( sceneId, selfId, targetId, eventId )
	local nNumText = GetNumText()
	
	for i, findId in x001067_g_eventList do
		if eventId == findId then			
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		end
	end
	
	if eventId == x001067_g_MenPaiTaoScriptId then
		if nNumText == 846 then
			CallScriptFunction( eventId, "OnDefaultEvent",sceneId, selfId, targetId )
			return
		elseif nNumText == 2500 or nNumText == 2600 or nNumText == 2700 then
			CallScriptFunction( eventId, "OnEventRequest",sceneId, selfId, targetId )
			return
		end
	end
	
	if nNumText == 0  then
		-- 关闭窗口
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000)
		return
	end
	if nNumText == 71  then
		-- 关闭窗口
		BeginEvent(sceneId)
			AddText(sceneId, "  #H魔尊血玉可以在我这兑换各种各样的重楼")
			AddNumText(sceneId, x001067_g_ScriptId, "#G兑换#cFF0000重楼链·侯爵", 7, 72)
			AddNumText(sceneId, x001067_g_ScriptId, "#G兑换#cFF0000重楼甲·侯爵", 7, 73)
			--AddNumText(sceneId, x001067_g_ScriptId, "#G兑换#cFF0000重楼玉·侯爵", 7, 74)
			--AddNumText(sceneId, x001067_g_ScriptId, "#G兑换#cFF0000重楼戒·侯爵", 7, 75)
			
		--	AddNumText(sceneId, x001067_g_ScriptId, "#H兑换不绑定魔尊血玉", 7, 76)
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
if nNumText == 76 then
		-- 关闭窗口
	local c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 10553102)
	if c0 > 1 then
		LuaFnDelAvailableItem(sceneId,selfId,10553102,c0)
	BeginAddItem(sceneId)
	AddItem( sceneId,30008102,c0)
	EndAddItem(sceneId,selfId)
	AddItemListToHuman(sceneId,selfId)		
		
		BeginEvent(sceneId)
			AddText(sceneId, "  #H兑换成功")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	else
		BeginEvent(sceneId)
			AddText(sceneId, "  #H魔尊血玉低于1个")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end
if nNumText == 72  then
		-- 关闭窗口
	local c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 30008102)
	if c0 > 254 then
		LuaFnDelAvailableItem(sceneId,selfId,30008102,255)
		local axpos = TryRecieveItem( sceneId, selfId, 10553240, 1)
		LuaFnItemBind( sceneId, selfId, axpos )
		BeginEvent(sceneId)
			AddText(sceneId, "  #H兑换成功")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	else
		BeginEvent(sceneId)
			AddText(sceneId, "  #H魔尊血玉不足255个")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end
if nNumText == 73  then
		-- 关闭窗口
	local c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 30008102)
	if c0 > 254 then
		LuaFnDelAvailableItem(sceneId,selfId,30008102,255)
		local axpos = TryRecieveItem( sceneId, selfId, 10553245, 1)
		LuaFnItemBind( sceneId, selfId, axpos )
		BeginEvent(sceneId)
			AddText(sceneId, "  #H兑换成功")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	else
		BeginEvent(sceneId)
			AddText(sceneId, "  #H魔尊血玉不足255个")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end
if nNumText == 74  then
		-- 关闭窗口
	local c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 30008102)
	if c0 > 254 then
		LuaFnDelAvailableItem(sceneId,selfId,30008102,255)
		local axpos = TryRecieveItem( sceneId, selfId, 10553242, 1)
		LuaFnItemBind( sceneId, selfId, axpos )
		BeginEvent(sceneId)
			AddText(sceneId, "  #H兑换成功")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	else
		BeginEvent(sceneId)
			AddText(sceneId, "  #H魔尊血玉不足255个")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end
if nNumText == 75  then
		-- 关闭窗口
	local c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 30008102)
	if c0 > 254 then
		LuaFnDelAvailableItem(sceneId,selfId,30008102,255)
		local axpos = TryRecieveItem( sceneId, selfId, 10553241, 1)
		LuaFnItemBind( sceneId, selfId, axpos )
		BeginEvent(sceneId)
			AddText(sceneId, "  #H兑换成功")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	else
		BeginEvent(sceneId)
			AddText(sceneId, "  #H魔尊血玉不足255个")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end
if nNumText == 81 then
		-- 关闭窗口
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20150511)
end	
	if nNumText == 1000 or nNumText == 2000 or nNumText == 3000 or nNumText == 4000 or nNumText == 5000   then
		BeginEvent(sceneId)
			AddText(sceneId, "  #{JPZB_0610_02}")
			AddNumText(sceneId, x001067_g_ScriptId, "兑换衣服", 0, nNumText+100)
			AddNumText(sceneId, x001067_g_ScriptId, "兑换腰带", 0, nNumText+200)
			AddNumText(sceneId, x001067_g_ScriptId, "兑换手套", 0, nNumText+300)
			AddNumText(sceneId, x001067_g_ScriptId, "兑换鞋子", 0, nNumText+400)
			if nNumText > 2000  then
				AddNumText(sceneId, x001067_g_ScriptId, "兑换护腕", 0, nNumText+500)
				if nNumText > 4000  then
					AddNumText(sceneId, x001067_g_ScriptId, "兑换衬肩", 0, nNumText+600)
				end
			end
			AddNumText( sceneId, x001067_g_ScriptId, "离开……", 0, 0 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	
	if nNumText > 1000 and nNumText < 7000  then
		BeginEvent(sceneId)
			AddText(sceneId, "  #{JPZB_0610_03}")
			
			local nLevel = 0
			if nNumText > 1000 then
				nLevel = 1
			end
			if nNumText > 2000 then
				nLevel = 2
			end
			if nNumText > 3000 then
				nLevel = 3
			end
			if nNumText > 4000 then
				nLevel = 4
			end
			if nNumText > 5000 then
				nLevel = 5
			end			
			local szStr = "  #{JPZB_0610_04}" .. x001067_g_StoneList[nLevel].str 
										.. "”“".. tostring(x001067_g_StoneList[nLevel].num) .. "#{JPZB_0610_05}"
			AddText(sceneId, szStr)
			
			for i, item in x001067_g_EquipList do
				if item.n == nNumText  then
					AddRadioItemBonus( sceneId, item.id, 4 )
				end
			end
    EndEvent(sceneId)
    --DispatchMissionDemandInfo(sceneId,selfId,targetId, x001067_g_ScriptId, x210200_g_MissionId)
    DispatchMissionContinueInfo(sceneId,selfId,targetId, x001067_g_ScriptId, 0)
		
	end
		
	-- 褚少微，2008.5.29。极品装备放出。添加两个按钮的处理事件
	-- 易青， 2021-2-1  重楼戒魔兵天降 单独选项
	if nNumText == 9000 then
		BeginEvent(sceneId)	
				local szStr = "  #{JPZB_0610_06}"
				AddText(sceneId, szStr)
				for i, item in x001067_g_EquipList do
					if item.n == 6100  then
						AddRadioItemBonus( sceneId, item.id, 4 )
					end
				end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		DispatchMissionContinueInfo(sceneId,selfId,targetId, x001067_g_ScriptId, 0)
		LuaFnSetGlobalPlayerData(sceneId,selfId,1,1)
	end	
	
	if nNumText == 6000 then --重楼之芒兑换重楼玉
		local c0 = LuaFnGetAvailableItemCount(sceneId, selfId, 20310102)
		if c0 >= 100 then
			LuaFnDelAvailableItem(sceneId,selfId,20310102,100)
		BeginAddItem(sceneId)
		EndAddItem(sceneId,selfId)
		AddItemListToHuman(sceneId,selfId)	
		local nBagIndex = TryRecieveItem( sceneId, selfId, 10553102, 1 );			
		local szTransferEquip = GetBagItemTransfer(sceneId,selfId, nBagIndex)
		message = format("#I#{_INFOUSR%s}#{JPZB_0610_14}#Y#{_INFOMSG%s}#{JPZB_0610_15}", GetName(sceneId, selfId), szTransferEquip);
		BroadMsgByChatPipe(sceneId, selfId, message, 4);--发送公告
		BeginEvent(sceneId)
			AddText(sceneId, "  #H重楼玉兑换成功")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	else
		BeginEvent(sceneId)
			AddText(sceneId, "  #H材料低于100个，请检查背包后再试！")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	end	
	
	if nNumText == 11000 then
		BeginEvent(sceneId)	
				local szStr = "蕴含五行之#G金#W神力的令牌。集齐金、木、水、火、土#G五种#Y五行令牌#W可以在#G苏州（170，138）#R梁师成#W处兑换#Y重楼玉#W。"
				AddText(sceneId, szStr)
				local str = {{"            #cFF0000×五行令牌(金)",20600010},{"            #cFF0000×五行令牌(木)",20600011},{"            #cFF0000×五行令牌(水)",20600012},{"            #cFF0000×五行令牌(火)",20600013},{"            #cFF0000×五行令牌(土)",20600014},}
				for i = 1,5 do
				   if LuaFnGetAvailableItemCount(sceneId, selfId, str[i][2]) >= 1 then
				      str[i][1] = gsub(str[i][1],"#cFF0000×","#G√")
				   end
				end
				AddText(sceneId,  str[1][1])
				AddText(sceneId,  str[2][1])
				AddText(sceneId,  str[3][1])
				AddText(sceneId,  str[4][1])
				AddText(sceneId,  str[5][1])
				for i, item in x001067_g_EquipList do
					if item.n == 11100  then
						AddRadioItemBonus( sceneId, item.id, 4 )
					end
				end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		DispatchMissionContinueInfo(sceneId,selfId,targetId, x001067_g_ScriptId, 0)
		LuaFnSetGlobalPlayerData(sceneId,selfId,1,55)
	end	
	--36217	MDJH_141014_13	    如果您拥有#G255#W枚#Y魔尊血玉#W，便可在此兑换魔界至尊：#Y重楼链（绑定）#W、#Y重楼甲（绑定）#W、#Y重楼戒（绑定）#W或#Y重楼玉（绑定）#W中的任意一个。#r    为奖励在#G名动江湖之战区重楼榜#W中，位列#G前十#W的声名远扬之士，无崖子亲铸数枚魔尊血玉，根据战区榜排名进行分发。#r    #G小提示：名动江湖活动期间，在游戏内每消费1元宝，名动值将会提升1点。累计获得的名动值达到400万点的玩家，将有机会荣登名动江湖之战区重楼榜。
	if nNumText == 8000 then
		BeginEvent(sceneId)	
				local szStr = "  #{MDJH_141014_13}"
				AddText(sceneId, szStr)
				for i, item in x001067_g_EquipList do
					if item.n == 8100  then
						AddRadioItemBonus( sceneId, item.id, 4 )
					end
				end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		DispatchMissionContinueInfo(sceneId,selfId,targetId, x001067_g_ScriptId, 0)
		LuaFnSetGlobalPlayerData(sceneId,selfId,1,2)
	end	
	--24422	KVKCS_130326_11	  如果您拥有#G255枚#Y魔尊魂武#W，便可在此兑换#Y重楼戒（绑定）#W或#Y重楼玉（绑定）#W。#r    #Y魔尊魂武#W为天地奇珍，而相传唯有身负#G天荒帝尊#W之人方可获得。#r    在#G天荒古境#W中为一大#G战盟之主#W，并将其他四个#R战盟神女#G全部俘获#W之后，方能成就“#G五行尊主·天荒帝君#W”霸名。而唯有此不世豪侠，方能在受封期间的#G每周周一#W，前往#G本战盟（212，180）#R神女#W处，领取#Y天道恩赐礼盒#W。使用#Y礼盒#W，便可获得#G5枚#Y魔尊魂武#W（共可以使用#G6次#W）。
	if nNumText == 7000 then
		BeginEvent(sceneId)	
				local szStr = "  #{KVKCS_130326_11}"
				AddText(sceneId, szStr)
				for i, item in x001067_g_EquipList do
					if item.n == 7100  then
						AddRadioItemBonus( sceneId, item.id, 4 )
					end
				end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		DispatchMissionContinueInfo(sceneId,selfId,targetId, x001067_g_ScriptId, 0)
		LuaFnSetGlobalPlayerData(sceneId,selfId,1,3)
	end
	-- 魔兵天降介绍
	if nNumText == 10000 then
		BeginEvent(sceneId)	
			AddText( sceneId, "#{JPZB_20080523_01}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	end
	
end

--**********************************
--接受此NPC的任务
--**********************************
function x001067_OnMissionAccept( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001067_g_eventList do
		if missionScriptId == findId then
			ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId )
			if ret > 0 then
				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
			end
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			ret = CallScriptFunction( missionScriptId, "CheckAccept", sceneId, selfId )
			if ret > 0 then
				CallScriptFunction( missionScriptId, "OnAccept", sceneId, selfId )
			end
			return
		end
	end
end

--**********************************
--拒绝此NPC的任务
--**********************************
function x001067_OnMissionRefuse( sceneId, selfId, targetId, missionScriptId )
	--拒绝之后，要返回NPC的事件列表
	for i, findId in x001067_g_eventList do
		if missionScriptId == findId then
			x001067_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			x001067_UpdateEventList( sceneId, selfId, targetId )
			return
		end
	end
end

--**********************************
--继续（已经接了任务）
--**********************************
function x001067_OnMissionContinue( sceneId, selfId, targetId, missionScriptId )
	for i, findId in x001067_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnContinue", sceneId, selfId, targetId )
			return
		end
	end
end
function x001067_TeXie(sceneId,selfId,selectRadioId)
   local item = {20600010,20600011,20600012,20600013,20600014}--五行令牌
   for i = 1,5 do
      if LuaFnGetAvailableItemCount(sceneId, selfId, item[i]) < 1 then
		BeginEvent(sceneId)
			strText = "材料不足"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)	  
	     return
	  end
   end
   for i = 1,5 do
      if  LuaFnDelAvailableItem(sceneId,selfId, item[i], 1) < 1 then
	     return
	  end
   end
   TryRecieveItem(sceneId,selfId,selectRadioId,1)
		BeginEvent(sceneId)
			strText = "兑换成功"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)	     
end
--**********************************
--提交已做完的任务
--**********************************
function x001067_OnMissionSubmit( sceneId, selfId, targetId, missionScriptId, selectRadioId )

	for i, findId in x001067_g_eventList do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
	
	--处理提交后的显示情况
	--为了安全，这里要仔细，不能出错
	local nItemIndex = -1
	
	if missionScriptId == x001067_g_MenPaiTaoScriptId then
		CallScriptFunction( missionScriptId, "OnMissionSubmit", sceneId, selfId, targetId, missionScriptId, selectRadioId )
		return 0
	end
	for i, item in x001067_g_EquipList do
		if item.id == selectRadioId  then
			nItemIndex = i
		end
	end
	if nItemIndex == -1  then
		return
	end
	
	-- 看完家是不是够材料提交
	local nLevel = 0
	local nType = 0 
	if  LuaFnGetGlobalPlayerData(sceneId,selfId,1) == 3 then
		nLevel = 7
	end
	if  LuaFnGetGlobalPlayerData(sceneId,selfId,1)  == 2 then
		nLevel = 8
	end
	if  LuaFnGetGlobalPlayerData(sceneId,selfId,1)  == 55  then
	    x001067_TeXie(sceneId,selfId,selectRadioId)
		return
	end    
	-- 褚少微，2008.5.29。极品装备放出。
	if LuaFnGetGlobalPlayerData(sceneId,selfId,1)  == 1 then
	if x001067_g_EquipList[nItemIndex].tip == 3 then
		if selectRadioId == 10553101 then
			nLevel = 9
		end
		if selectRadioId == 10553102 then
			nLevel = 10
		end
	end
	end

	local bStoneOk = 0
	if GetItemCount(sceneId, selfId, x001067_g_StoneList[nLevel].id) >= x001067_g_StoneList[nLevel].num  then
		bStoneOk = 1
	end
	--新增二级万灵石检测
  if nLevel == 2 then 
	  if GetItemCount(sceneId, selfId, x001067_g_StoneList[nLevel].id) + GetItemCount(sceneId, selfId, x001067_g_Stone2ID)>= x001067_g_StoneList[nLevel].num  then
		bStoneOk = 1
	  end
  end
  
	if  bStoneOk == 0 then
		BeginEvent(sceneId)
			if nLevel == 9 then
				strText = "#{JPZB_0610_07}"
			elseif nLevel == 10 then 
				strText = "#{JPZB_0610_08}"
			else
				strText = "你没有足够的".. x001067_g_StoneList[nLevel].str .."，不能换取装备。"
			end
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	-- 检查是不是有足够的石头可以扣除、背包内数量
	local StoneCount = LuaFnGetAvailableItemCount(sceneId, selfId, x001067_g_StoneList[nLevel].id)
	local Stone2Count = LuaFnGetAvailableItemCount(sceneId, selfId, x001067_g_Stone2ID)
	
	if (nLevel == 2 and StoneCount + Stone2Count < x001067_g_StoneList[nLevel].num) or 
	   (nLevel ~= 2 and StoneCount < x001067_g_StoneList[nLevel].num) then
	    
		BeginEvent(sceneId)
			-- 褚少微，2008.5.29。极品装备放出。
			if nLevel == 9 then
				strText = "#{JPZB_0610_07}"
			elseif nLevel == 10 then 
				strText = "#{JPZB_0610_08}"
			else
				strText = "#{JPZB_0610_10}"
			end
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
		
	end
	
	-- 检查背包空间
	BeginAddItem(sceneId)
		AddItem(sceneId, selectRadioId, 1)
	local bBagOk = EndAddItem(sceneId, selfId)
	
	if bBagOk < 1 then
		BeginEvent(sceneId)
			strText = "#{JPZB_0610_11}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	
	local nItemBagIndexStone = 0  
 
   --增加二级绑定万灵石判断
	if  nLevel == 2 then
     nItemBagIndexStone = GetBagPosByItemSn(sceneId, selfId, x001067_g_Stone2ID)
     if nItemBagIndexStone == -1 then --没有二级绑定万灵石
     	 nItemBagIndexStone = GetBagPosByItemSn(sceneId, selfId, x001067_g_StoneList[nLevel].id)
     end
  else 
  	 nItemBagIndexStone = GetBagPosByItemSn(sceneId, selfId, x001067_g_StoneList[nLevel].id)
  end
  
  local szTransferStone = ""
  if nItemBagIndexStone ~= -1 then
	   szTransferStone = GetBagItemTransfer(sceneId,selfId, nItemBagIndexStone)
  end
	
	local bDelOk = 0
	-- 删除相关的石头
	if nLevel == 2 and Stone2Count > 0 then --优先扣除绑定的万灵石
		if Stone2Count >= x001067_g_StoneList[nLevel].num then
			bDelOk = LuaFnDelAvailableItem(sceneId,selfId, x001067_g_Stone2ID, x001067_g_StoneList[nLevel].num)
		else 
		    bDelOk = LuaFnDelAvailableItem(sceneId,selfId, x001067_g_Stone2ID,Stone2Count) and 
		    LuaFnDelAvailableItem(sceneId,selfId, x001067_g_StoneList[nLevel].id, x001067_g_StoneList[nLevel].num - Stone2Count)
	    end
	else 
		bDelOk = LuaFnDelAvailableItem(sceneId,selfId, x001067_g_StoneList[nLevel].id, x001067_g_StoneList[nLevel].num)
    end
	
	if bDelOk < 1  then
		BeginEvent(sceneId)
			strText = "#{JPZB_0610_12}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	else
		--给完家东西，完成
		local nBagIndex = TryRecieveItem( sceneId, selfId, x001067_g_EquipList[nItemIndex].id, 1 );
		
		BeginEvent(sceneId)
			strText = "#{JPZB_0610_13}"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		
		local message;	
		local randMessage = random(3);
		local sItemName = GetItemName(sceneId, x001067_g_EquipList[nItemIndex].id)
		
		local szTransferEquip = GetBagItemTransfer(sceneId,selfId, nBagIndex)
		
		if randMessage == 1 then
		   	message = format("#W#{_INFOUSR%s}#W#{WLS_08}#Y%d#W#{WLS_09}#{_INFOMSG%s}#{WLS_10}#{_INFOMSG%s}#{WLS_11}", LuaFnGetName(sceneId, selfId), x001067_g_StoneList[nLevel].num, szTransferStone, szTransferEquip);
		elseif randMessage == 2 then
			message = format("#W#{_INFOUSR%s}#W#{WLS_03}#Y%d#W#{WLS_04}#{_INFOMSG%s}#{WLS_05}#{_INFOMSG%s}#{WLS_06}#{_INFOMSG%s}#{WLS_07}", LuaFnGetName(sceneId, selfId), x001067_g_StoneList[nLevel].num, szTransferStone, szTransferStone, szTransferEquip);
		else
			message = format("#W#{WLS_00}#Y%d#I颗#W#{_INFOMSG%s}#I由衷的赞道：“#W#{_INFOUSR%s}#{WLS_01}#{_INFOMSG%s}#{WLS_02}", x001067_g_StoneList[nLevel].num, szTransferStone, LuaFnGetName(sceneId, selfId), szTransferEquip);
		end
		
		-- 发出重楼兑换公告。
		if nLevel == 9 then
			message = format("#I#{_INFOUSR%s}#{JPZB_0610_14}#Y#{_INFOMSG%s}#{JPZB_0610_15}", GetName(sceneId, selfId), szTransferEquip);
		end
		if nLevel == 10 then
			message = format("#I#{_INFOUSR%s}#{JPZB_0610_14}#Y#{_INFOMSG%s}#{JPZB_0610_15}", GetName(sceneId, selfId), szTransferEquip);
		end
		
		BroadMsgByChatPipe(sceneId, selfId, message, 4);
		
		--兑换成功，播放特效
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,18,0)
		
		return
	end

	for i, findId in g_eventListTest do
		if missionScriptId == findId then
			CallScriptFunction( missionScriptId, "OnSubmit", sceneId, selfId, targetId, selectRadioId )
			return
		end
	end
end

--**********************************
--死亡事件
--**********************************
function x001067_OnDie( sceneId, selfId, killerId )
end