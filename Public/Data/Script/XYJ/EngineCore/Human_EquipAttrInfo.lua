--装备属性获取
--2019-10-5 17:06:34 逍遥子
--**********************************
-- 获取天道王权所需的属性
--**********************************
function x999991_GetEuquipAttrForZhiZun(sceneId,selfId)
	local nWangQuan,nTianDao = 0,0
	local nClientData = {1,16,3,4,5,6,7,11,12,13,14,15}
	local nTianDaoStr = {0,0,0,0,0,0,0,0,0,0,0,0}
	local EQ_A_maxhp,EQ_A_maxmp,EQ_A_attack_cold,EQ_A_attack_fire,EQ_A_attack_light,EQ_A_attack_poison,EQ_A_attack_p,EQ_A_attack_m,EQ_A_defence_p,EQ_A_defence_m,EQ_A_hit,EQ_A_miss,EQ_A_2attack,EQ_A_str,EQ_A_spr,EQ_A_con,EQ_A_int,EQ_A_dex,EQ_A_all,equip_yuliu,EQ_A_resistother_cold,EQ_A_resistother_fire,EQ_A_resistother_light,EQ_A_resistother_poison = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	for i = 100,118 do
		if i ~= 102 and i ~= 108 then 
			local _,Data = LuaFnGetItemCreator(sceneId, selfId, i)
			if Data ~= nil and Data ~= "" then
				local nPos_1,nPos_2,nAddPer = strfind(Data,"&ZZ(%w%w)");
				if nPos_1 ~= nil and nPos_2 ~= nil then
					local nPerAdd = tonumber(nAddPer);
					--天道王权统计
					if nPerAdd > 0 and nPerAdd <= 19 then
						for j = 1,12 do
							if nClientData[j] == i - 100 then
								nTianDaoStr[j] = 1;
							end
						end
					end
					if nPerAdd > 19 and nPerAdd < 60 then
						nWangQuan = nWangQuan + 1;
						for j = 1,12 do
							if nClientData[j] == i - 100 then
								nTianDaoStr[j] = 2;
							end
						end
					end
					if nPerAdd >= 60 then
						nTianDao = nTianDao + 1
						for j = 1,12 do
							if nClientData[j] == i - 100 then
								nTianDaoStr[j] = 3;
							end
						end
					end
					if nPerAdd <= 0 then
						for j = 1,12 do
							if nClientData[j] == i - 100 then
								nTianDaoStr[j] = 0;
							end
						end
					end
					--
					for j = 0,15 do
						local nAttrType,nAttrVal = LuaFnGetEquipAttrDataByIndex(sceneId,selfId,i,j);
						nAttrVal = ceil(nAttrVal * (nPerAdd / 100))
						if nAttrType == 0 then
							EQ_A_maxhp = EQ_A_maxhp + nAttrVal;
							----BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_maxhp:" ..EQ_A_maxhp	, 4	);	
						elseif nAttrType == 3 then
							EQ_A_maxmp = EQ_A_maxmp + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_maxmp:" ..EQ_A_maxmp	, 4	);	
						elseif nAttrType == 6 then
							EQ_A_attack_cold = EQ_A_attack_cold + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_attack_cold:" ..EQ_A_attack_cold	, 4	);	
						elseif nAttrType == 9 then
							EQ_A_attack_fire = EQ_A_attack_fire + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_attack_fire:" ..EQ_A_attack_fire	, 4	);	
						elseif nAttrType == 12 then
							EQ_A_attack_light = EQ_A_attack_light + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_attack_light:" ..EQ_A_attack_light	, 4	);	
						elseif nAttrType == 15 then
							EQ_A_attack_poison = EQ_A_attack_poison + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_attack_poison:" ..EQ_A_attack_poison	, 4	);	
						elseif nAttrType == 19 then
							EQ_A_attack_p = EQ_A_attack_p + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_attack_p:" ..EQ_A_attack_p	, 4	);	
						-- elseif nAttrType == 19 then
							-- EQ_A_attack_p = EQ_A_attack_p + nAttrVal;	
						elseif nAttrType == 22 then
							EQ_A_defence_p = EQ_A_defence_p + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_defence_p:" ..EQ_A_defence_p	, 4	);	
						elseif nAttrType == 26 then
							EQ_A_attack_m = EQ_A_attack_m + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_attack_m:" ..EQ_A_attack_m	, 4	);	
						elseif nAttrType == 29 then
							EQ_A_defence_m = EQ_A_defence_m + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_defence_m:" ..EQ_A_defence_m	, 4	);	
						elseif nAttrType == 35 then
							EQ_A_hit = EQ_A_hit + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_hit:" ..EQ_A_hit	, 4	);	
						elseif nAttrType == 36 then
							EQ_A_miss = EQ_A_miss + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_miss:" ..EQ_A_miss	, 4	);	
						elseif nAttrType == 37 then
							EQ_A_2attack = EQ_A_2attack + nAttrVal;	
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_2attack:" ..EQ_A_2attack	, 4	);	
						elseif nAttrType == 42 then
							EQ_A_str = EQ_A_str + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_str:" ..EQ_A_str	, 4	);	
						elseif nAttrType == 43 then
							EQ_A_spr = EQ_A_spr + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_spr:" ..EQ_A_spr	, 4	);	
						elseif nAttrType == 44 then
							EQ_A_con = EQ_A_con + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_con:" ..EQ_A_con	, 4	);	
						elseif nAttrType == 45 then
							EQ_A_int = EQ_A_int + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_int:" ..EQ_A_int	, 4	);	
						elseif nAttrType == 46 then
							EQ_A_dex = EQ_A_dex + nAttrVal;
							--BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_dex:" ..EQ_A_dex	, 4	);	
						elseif nAttrType == 47 then
							equip_yuliu = equip_yuliu + nAttrVal;
							------BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--equip_yuliu:" ..equip_yuliu	, 4	);	
						elseif nAttrType == 48 then
							EQ_A_all = EQ_A_all + nAttrVal;
							----BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_all:" ..EQ_A_all	, 4	);	
						--减抗
						elseif nAttrType == 54 then
							EQ_A_resistother_cold = EQ_A_resistother_cold + nAttrVal;
							----BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_resistother_cold:" ..EQ_A_resistother_cold	, 4	);	
						elseif nAttrType == 55 then
							EQ_A_resistother_fire = EQ_A_resistother_fire + nAttrVal;
							------BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_resistother_fire:" ..EQ_A_resistother_fire	, 4	);	
						elseif nAttrType == 56 then
							EQ_A_resistother_light = EQ_A_resistother_light + nAttrVal;
							----BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_resistother_light:" ..EQ_A_resistother_light	, 4	);	
						elseif nAttrType == 57 then
							EQ_A_resistother_poison = EQ_A_resistother_poison + nAttrVal;
							----BroadMsgByChatPipe(sceneId, selfId,"nAttrType:"..nAttrType.."--EQ_A_resistother_poison:" ..EQ_A_resistother_poison	, 4	);	
						end
									
					end
			   else
				for j = 1,12 do
					if nTianDaoStr[j] == i - 100 then
						nTianDaoStr[j] = 0;
						break
					end
				end					
				end
			end
		end
	end
	--帽子,盔甲,护腕,鞋,腰带,戒指,项链,戒指2,护符,护符2,护腕,护肩
	--1 16 3 4 5 6 7 11 12 13 14 15
--	local nClientData = {1,16,3,4,5,6,7,11,12,13,14,15}
	local nZhiZunData_1 = ""
	local nZhiZunData_2 = ""
	for i = 1,7 do
		if nTianDaoStr[i] ~= 0 and nTianDaoStr[i] ~= 1 and nTianDaoStr[i] ~= 2 and nTianDaoStr[i] ~= 3 then
			nTianDaoStr[i] = 0;
		end
		nZhiZunData_1 = nZhiZunData_1..nTianDaoStr[i]--..","
	end
	for i = 8,12 do
		if nTianDaoStr[i] ~= 0 and nTianDaoStr[i] ~= 1 and nTianDaoStr[i] ~= 2 and nTianDaoStr[i] ~= 3 then
			nTianDaoStr[i] = 0;
		end
		nZhiZunData_2 = nZhiZunData_2..nTianDaoStr[i]--..","
	end
	x999991_SetWQTDtem(sceneId,selfId,nZhiZunData_1..","..nZhiZunData_2)
	x999991_SetWQTDnum(sceneId,selfId,nZhiZunData_1..","..nZhiZunData_2) --[BUG 99]
	LuaFnUpdateMissionDataToClient(sceneId,selfId,XYJ_EQUIP_ZHIZUN_1,tonumber(nZhiZunData_1))
	LuaFnUpdateMissionDataToClient(sceneId,selfId,XYJ_EQUIP_ZHIZUN_2,tonumber(nZhiZunData_2))
	DispatchUICommand(sceneId,selfId,1000000054)
	return EQ_A_maxhp,EQ_A_maxmp,EQ_A_attack_cold,EQ_A_attack_fire,EQ_A_attack_light,EQ_A_attack_poison,EQ_A_attack_p,EQ_A_attack_m,EQ_A_defence_p,EQ_A_defence_m,EQ_A_hit,EQ_A_miss,EQ_A_2attack,EQ_A_str,EQ_A_spr,EQ_A_con,EQ_A_int,EQ_A_dex,EQ_A_all,equip_yuliu,EQ_A_resistother_cold,EQ_A_resistother_fire,EQ_A_resistother_light,EQ_A_resistother_poison
end
--//////////////////////////////////临时代码修复，临时存储
function x999991_SetWQTDtem(sceneId,selfId,nData)
       local handle = openfile("./XYD_DataBase/WQTDtem/"..tostring(LuaFnObjId2Guid(sceneId,selfId))..".txt", "w")
	   write(handle,nData)
	   closefile(handle) 
end
--//////////////////////////////////宝鉴天道王权加持修复 2020-06-10 18：5:30 极致Q546528533
function x999991_SetWQTDnum(sceneId,selfId,nData)
        ---数据分离
		local EquipData = {}
		local TD,WQ = 0,0
		for i = 1,strlen(nData) do
		    EquipData[i] = tonumber(strsub(nData,i,i))
		end
		for i = 1,getn(EquipData) do
		    if EquipData[i] == 2 then
			    TD = TD + 1
			end
		    if EquipData[i] == 3 then
			    WQ = WQ + 1
			end
			
		end
		SetMissionData(sceneId,selfId,EQUIP_ZHIZUN, TD*100 + WQ)
		-- x999991_NotifyTip( sceneId, selfId, EquipData[2] )
        -- 
end
--//////////////////////////////////
function x999991_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
--**********************************
-- 获取真元需要的属性
--**********************************
function x999991_GetEuquipAttrForPneuma(sceneId,selfId,nPoint)
	local EQ_A_maxhp,EQ_A_maxmp,EQ_A_attack_cold,EQ_A_attack_fire,EQ_A_attack_light,EQ_A_attack_poison,EQ_A_attack_p,EQ_A_attack_m,EQ_A_defence_p,EQ_A_defence_m,EQ_A_hit,EQ_A_miss,EQ_A_2attack,EQ_A_str,EQ_A_spr,EQ_A_con,EQ_A_int,EQ_A_dex,EQ_A_all,equip_yuliu,EQ_A_resistother_cold,EQ_A_resistother_fire,EQ_A_resistother_light,EQ_A_resistother_poison = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0;
	for i = 0,15 do
		local nAttrType,nAttrVal = LuaFnGetEquipAttrDataByIndex(sceneId,selfId,nPoint,i);
		if nAttrType == 0 then
			EQ_A_maxhp = nAttrVal;
		elseif nAttrType == 3 then
			EQ_A_maxmp = nAttrVal;
		elseif nAttrType == 6 then
			EQ_A_attack_cold = nAttrVal;
		elseif nAttrType == 9 then
			EQ_A_attack_fire = nAttrVal;
		elseif nAttrType == 12 then
			EQ_A_attack_light = nAttrVal;	
		elseif nAttrType == 15 then
			EQ_A_attack_poison = nAttrVal;	
		elseif nAttrType == 19 then
			EQ_A_attack_p = nAttrVal;	
		elseif nAttrType == 19 then
			EQ_A_attack_p = nAttrVal;	
		elseif nAttrType == 22 then
			EQ_A_defence_p = nAttrVal;	
		elseif nAttrType == 26 then
			EQ_A_attack_m = nAttrVal;
		elseif nAttrType == 29 then
			EQ_A_defence_m = nAttrVal;	
		elseif nAttrType == 35 then
			EQ_A_hit = nAttrVal;	
		elseif nAttrType == 36 then
			EQ_A_miss = nAttrVal;
		elseif nAttrType == 37 then
			EQ_A_2attack = nAttrVal;	
		elseif nAttrType == 42 then
			EQ_A_str = nAttrVal;
		elseif nAttrType == 43 then
			EQ_A_spr = nAttrVal;
		elseif nAttrType == 44 then
			EQ_A_con = nAttrVal;
		elseif nAttrType == 45 then
			EQ_A_int = nAttrVal;
		elseif nAttrType == 46 then
			EQ_A_dex = nAttrVal;
		elseif nAttrType == 47 then
			equip_yuliu = nAttrVal;
		end
	end
	return EQ_A_maxhp,EQ_A_maxmp,EQ_A_attack_cold,EQ_A_attack_fire,EQ_A_attack_light,EQ_A_attack_poison,EQ_A_attack_p,EQ_A_attack_m,EQ_A_defence_p,EQ_A_defence_m,EQ_A_hit,EQ_A_miss,EQ_A_2attack,EQ_A_str,EQ_A_spr,EQ_A_con,EQ_A_int,EQ_A_dex,EQ_A_all,equip_yuliu,EQ_A_resistother_cold,EQ_A_resistother_fire,EQ_A_resistother_light,EQ_A_resistother_poison
end