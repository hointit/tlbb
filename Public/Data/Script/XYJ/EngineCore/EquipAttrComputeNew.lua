--===================================================
--人物装备属性计算 EQUIP_COMPUTE
--QQ 857904341 逍遥子
--QQ   易青
--===================================================
--20190502 重写此系统，做到完美的加成效果
--[MODIFY 2019-6-19 10:58:42 优化脚本，解决变量200不足问题]
--[new build 2019-7-12 10:17:07 重写部分代码，适配新引擎]
--[BUG 101 2021-1-24 22:13:23 易青增加令牌扩展属性 ]

--脚本号
x999994_g_scriptId = 999994

--强化属性表
x999994_EnchanceSetAttr = {
	[1] = {0,0,30,0,0,0,0},
	[2] = {0,30,40,874,0,0,0},
	[3] = {0,40,50,1096,23,0,0},
	[4] = {0,50,60,1377,40,26,0},
	[5] = {0,60,-1,1881,54,46,5},
	[6] = {1,0,30,0,0,0,0},
	[7] = {1,30,40,436,0,0,0},
	[8] = {1,40,50,547,7045,0,0},
	[9] = {1,50,60,688,12586,40,0},
	[10] = {1,60,-1,940,16207,69,5},
}

--**********************************
--刷新人物属性函数
--**********************************
function x999994_StartComputeHumanData(sceneId,selfId)
	--非法参数过滤
	if sceneId < 0 or selfId < 14999 or selfId > 29999 then
		return
	end
	if LuaFnIsObjValid(sceneId,selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,selfId) ~= 1 then --LuaFnIsObjValid() 判断是否拥有objId号的Obj   LuaFnIsCanDoScriptLogic()是否可以执行脚本逻辑
		return
	end
	local nLevel = GetLevel(sceneId,selfId)		--获取玩家等级
	local MenPaiID = GetMenPai(sceneId,selfId)	--获取玩家门派ID
	if MenPaiID == 9 then	--门派ID 9 为无门派，退出更新
		return
	end

	if nLevel >= 70 then
		--同步客户端显示
		for i = 0,10 do
			LuaFnUpdateMissionDataToClient(sceneId,selfId,97 + i,LuaFnGetHumanBaseValue(sceneId,selfId,i))
		end
	end
	x999994_RefreshEquipEnchanceMsg(sceneId,selfId) --计算天锐地磐数值并储存到[全局变量 TRDP_DATA = 358 ]
--===========================================无字谱加成数据获取开始===========================================
	local WZP_XSX	=	0
	local WZP_GB	=	0
	local WZP_GH	=	0
	local WZP_GX	=	0
	local WZP_GD	=	0
	local WZP_FB	=	0
	local WZP_FH	=	0
	local WZP_FX	=	0
	local WZP_FD	=	0
	local WZP_JKB	=	0
	local WZP_JKH	=	0
	local WZP_JKX	=	0
	local WZP_JKD	=	0
	local WZP_MZ	=	0
	local WZP_SB	=	0
	local WZP_TL	=	0
	local WZP_SF	=	0
	local WZP_HX	=	0
	local WZP_HF	=	0					
	local WZP_XXB	=	0
	local WZP_XXH	=	0
	local WZP_XXX	=	0
	local WZP_XXD	=	0
	-- local XiaoXiang_nFbtb,str=XiaoXiang_WZPGetAtt1(sceneId, selfId)		--获取加成								
	-- local XiaoXiang_nFbtb2,str2=XiaoXiang_WZPGetAtt2(sceneId, selfId)	--获取加成	
	-- WZP_XSX	=	XiaoXiang_nFbtb[1]+XiaoXiang_nFbtb2[1]--血上限	
	-- WZP_GB	=	XiaoXiang_nFbtb[2]+XiaoXiang_nFbtb2[2]--冰攻击
	-- WZP_GH	=	XiaoXiang_nFbtb[3]+XiaoXiang_nFbtb2[3]--火攻击
	-- WZP_GX	=	XiaoXiang_nFbtb[4]+XiaoXiang_nFbtb2[4]	--玄攻击
	-- WZP_GD	=	XiaoXiang_nFbtb[5]+XiaoXiang_nFbtb2[5]	--毒攻击
	-- WZP_FB	=	XiaoXiang_nFbtb[6]+XiaoXiang_nFbtb2[6]	--冰防御
	-- WZP_FH	=	XiaoXiang_nFbtb[7]+XiaoXiang_nFbtb2[7]	--火防御
	-- WZP_FX	=	XiaoXiang_nFbtb[8]+XiaoXiang_nFbtb2[8]	--玄防御
	-- WZP_FD	=	XiaoXiang_nFbtb[9]+XiaoXiang_nFbtb2[9]	--毒防御
	-- WZP_JKB	=	XiaoXiang_nFbtb[10]+XiaoXiang_nFbtb2[10]	--冰减抗性
	-- WZP_JKH	=	XiaoXiang_nFbtb[11]+XiaoXiang_nFbtb2[11]	--火减抗性
	-- WZP_JKX	=	XiaoXiang_nFbtb[12]+XiaoXiang_nFbtb2[12]	--玄减抗性
	-- WZP_JKD	=	XiaoXiang_nFbtb[13]+XiaoXiang_nFbtb2[13]	--毒减抗性
	-- WZP_MZ	=	XiaoXiang_nFbtb[14]+XiaoXiang_nFbtb2[14]--命中	
	-- WZP_SB	=	XiaoXiang_nFbtb[15]+XiaoXiang_nFbtb2[15]--闪避	
	-- WZP_TL	=	XiaoXiang_nFbtb[16]+XiaoXiang_nFbtb2[16]--体力	
	-- WZP_SF	=	XiaoXiang_nFbtb[17]+XiaoXiang_nFbtb2[17]--身法	
	-- WZP_HX	=	XiaoXiang_nFbtb[18]+XiaoXiang_nFbtb2[18]--会心攻击
	-- WZP_HF	=	XiaoXiang_nFbtb[19]+XiaoXiang_nFbtb2[19]--会心防御							
	-- WZP_XXB	=	 XiaoXiang_nFbtb[20]+XiaoXiang_nFbtb2[20]			--冰减抗下限
	-- WZP_XXH	=	 XiaoXiang_nFbtb[21]+XiaoXiang_nFbtb2[21]			--火减抗下限
	-- WZP_XXX	=	 XiaoXiang_nFbtb[22]+XiaoXiang_nFbtb2[22]			--玄减抗下限
	-- WZP_XXD	=	 XiaoXiang_nFbtb[23]+XiaoXiang_nFbtb2[23]			--毒减抗下限
	if nLevel >= 70 then
		WZP_XSX = GetMissionData(sceneId,selfId,MF_WZP_XSX)
		WZP_GB = GetMissionData(sceneId,selfId,MF_WZP_GB)
		WZP_GH = GetMissionData(sceneId,selfId,MF_WZP_GH)
		WZP_GX = GetMissionData(sceneId,selfId,MF_WZP_GX)
		WZP_GD = GetMissionData(sceneId,selfId,MF_WZP_GD)
		WZP_FB = GetMissionData(sceneId,selfId,MF_WZP_FB)
		WZP_FH = GetMissionData(sceneId,selfId,MF_WZP_FH)
		WZP_FX = GetMissionData(sceneId,selfId,MF_WZP_FX)
		WZP_FD = GetMissionData(sceneId,selfId,MF_WZP_FD)
		WZP_JKB = GetMissionData(sceneId,selfId,MF_WZP_JKB)
		WZP_JKH = GetMissionData(sceneId,selfId,MF_WZP_JKH)
		WZP_JKX = GetMissionData(sceneId,selfId,MF_WZP_JKX)
		WZP_JKD = GetMissionData(sceneId,selfId,MF_WZP_JKD)
		WZP_MZ = GetMissionData(sceneId,selfId,MF_WZP_MZ)
		WZP_SB = GetMissionData(sceneId,selfId,MF_WZP_SB)
		WZP_TL = GetMissionData(sceneId,selfId,MF_WZP_TL)
		WZP_SF = GetMissionData(sceneId,selfId,MF_WZP_SF)
		WZP_HX = GetMissionData(sceneId,selfId,MF_WZP_HX)
		WZP_HF = GetMissionData(sceneId,selfId,MF_WZP_HF)
		WZP_XXB = GetMissionData(sceneId,selfId,MF_WZP_XXB)
		WZP_XXH = GetMissionData(sceneId,selfId,MF_WZP_XXH)
		WZP_XXX = GetMissionData(sceneId,selfId,MF_WZP_XXX)
		WZP_XXD = GetMissionData(sceneId,selfId,MF_WZP_XXD)
	end
--===========================================无字谱加成数据获取结束===========================================


--===========================================雕纹加成读取函数开始===========================================
	local DW_Data = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	if nLevel >= 50 then	--等级大于等于50级
	    DW_Data[1],DW_Data[2],DW_Data[3],DW_Data[4],DW_Data[5],DW_Data[6],DW_Data[7],DW_Data[8],DW_Data[9],DW_Data[10],DW_Data[11],DW_Data[12],DW_Data[13],DW_Data[14],DW_Data[15],DW_Data[16],DW_Data[17],DW_Data[18],DW_Data[19],DW_Data[20],DW_Data[21],DW_Data[22] = CallScriptFunction(900014, "GetDWAttrData", sceneId, selfId)
	end
--===========================================雕纹加成读取函数结束===========================================	
	
	
--===========================================武具、防具精通开始===========================================
	local nEquipJT = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	if nLevel >= 40 then
		nEquipJT[1],nEquipJT[2],nEquipJT[3],nEquipJT[4],nEquipJT[5],nEquipJT[6],nEquipJT[7],nEquipJT[8],nEquipJT[9],nEquipJT[10],nEquipJT[11],nEquipJT[12],nEquipJT[13],nEquipJT[14],nEquipJT[15],nEquipJT[16],nEquipJT[17],nEquipJT[18],nEquipJT[19],nEquipJT[20] = CallScriptFunction(890088,"GetAllEquipAtta",sceneId,selfId)
	end
--===========================================武具、防具精通结束===========================================


--===========================================龙纹加成获取开始===========================================
	local nLW_Data = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	if nLevel >= 70 then
		nLW_Data[1],nLW_Data[2],nLW_Data[3],nLW_Data[4],nLW_Data[5],nLW_Data[6],nLW_Data[7],nLW_Data[8],nLW_Data[9],nLW_Data[10],nLW_Data[11],nLW_Data[12],nLW_Data[13],nLW_Data[14],nLW_Data[15],nLW_Data[16],nLW_Data[17] = CallScriptFunction(892003,"GetLWPropertys",sceneId,selfId)
	end
--===========================================龙纹加成获取结束===========================================


--===========================================武魂加成获取开始===========================================
	local nKfsData = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}-- [BUG 165]一共21个属性，原因少一位0
	if nLevel >= 65 then
		nKfsData[1],nKfsData[2],nKfsData[3],nKfsData[4],nKfsData[5],nKfsData[6],nKfsData[7],nKfsData[8],nKfsData[9],nKfsData[10],nKfsData[11],nKfsData[12],nKfsData[13],nKfsData[14],nKfsData[15],nKfsData[16],nKfsData[17],nKfsData[18],nKfsData[19],nKfsData[20],nKfsData[21] = CallScriptFunction(900004,"ComputeKfs",sceneId,selfId)
	end
--===========================================武魂加成获取结束===========================================


--===========================================天道王权加成获取开始===========================================
	local TDWQ_maxhp,TDWQ_maxmp,TDWQ_attack_cold,TDWQ_attack_fire,TDWQ_attack_light,TDWQ_attack_poison,TDWQ_attack_p,TDWQ_attack_m,TDWQ_defence_p,TDWQ_defence_m,TDWQ_hit,TDWQ_miss,TDWQ_2attack,TDWQ_str,TDWQ_spr,TDWQ_con,TDWQ_int,TDWQ_dex,TDWQ_all,TDWQ_equip_yuliu,TDWQ_resistother_cold,TDWQ_resistother_fire,TDWQ_resistother_light,TDWQ_resistother_poison = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	if nLevel >= 75 then
		TDWQ_maxhp,TDWQ_maxmp,TDWQ_attack_cold,TDWQ_attack_fire,TDWQ_attack_light,TDWQ_attack_poison,TDWQ_attack_p,TDWQ_attack_m,TDWQ_defence_p,TDWQ_defence_m,TDWQ_hit,TDWQ_miss,TDWQ_2attack,TDWQ_str,TDWQ_spr,TDWQ_con,TDWQ_int,TDWQ_dex,TDWQ_all,TDWQ_equip_yuliu,TDWQ_resistother_cold,TDWQ_resistother_fire,TDWQ_resistother_light,TDWQ_resistother_poison = CallScriptFunction(999991,"GetEuquipAttrForZhiZun",sceneId,selfId)
	end
--===========================================天道王权加成获取结束===========================================	


--===========================================真元系统加成获取开始===========================================
	local nPN_Data = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	if nLevel >= 70 then
		nPN_Data[1],nPN_Data[2],nPN_Data[3],nPN_Data[4],nPN_Data[5],nPN_Data[6],nPN_Data[7],nPN_Data[8],nPN_Data[9],nPN_Data[10],nPN_Data[11],nPN_Data[12],nPN_Data[13],nPN_Data[14],nPN_Data[15],nPN_Data[16],nPN_Data[17],nPN_Data[18],nPN_Data[19],nPN_Data[20],nPN_Data[21],nPN_Data[22],nPN_Data[23],nPN_Data[24] = CallScriptFunction(990020,"GetPneumaData_Server",sceneId,selfId)
		for i = 1,24 do
			if nPN_Data[i] == nil then
				nPN_Data[i] = 0
			end
		end
	end
--===========================================真元系统加成获取结束===========================================	
	
	
--===========================================暗器系统加成获取开始===========================================
	local nDarkAttr = {0,0,0,0,0,0}
	if nLevel >= 30 then
		nDarkAttr[1],nDarkAttr[2],nDarkAttr[3],nDarkAttr[4],nDarkAttr[5],nDarkAttr[6] = CallScriptFunction(900015,"GetDarkEquipAttr",sceneId,selfId)
	end
--===========================================暗器系统加成获取结束===========================================
	
	
--===========================================称号阅历加成获取开始===========================================
	local nAgnameYueLiEffect = {0,0,0,0}
	nAgnameYueLiEffect[1],nAgnameYueLiEffect[2],nAgnameYueLiEffect[3],nAgnameYueLiEffect[4] = CallScriptFunction(900031,"GetAgnameYueLiData",sceneId,selfId)
--===========================================称号阅历加成获取结束===========================================
	
	
--===========================================称号效果加成获取开始===========================================
	local nAgnameEffect = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	nAgnameEffect[1],nAgnameEffect[2],nAgnameEffect[3],nAgnameEffect[4],nAgnameEffect[5],nAgnameEffect[6],nAgnameEffect[7],nAgnameEffect[8],nAgnameEffect[9],nAgnameEffect[10],nAgnameEffect[11],nAgnameEffect[12],nAgnameEffect[13],nAgnameEffect[14],nAgnameEffect[15] = CallScriptFunction(900031,"GetAgnameEffectData",sceneId,selfId)
--===========================================称号效果加成获取结束===========================================


--===========================================附体效果加成获取开始===========================================
	local nCurrentEffect = {0,0,0,0,0,0,0,0,0,0,0,0,0}
	nCurrentEffect[1],nCurrentEffect[2],nCurrentEffect[3],nCurrentEffect[4],nCurrentEffect[5],nCurrentEffect[6],nCurrentEffect[7],nCurrentEffect[8],nCurrentEffect[9],nCurrentEffect[10],nCurrentEffect[11],nCurrentEffect[12],nCurrentEffect[13] = CallScriptFunction(900009,"GetCurrentEffectData",sceneId,selfId)
--===========================================附体效果加成获取结束===========================================


--===========================================阵法效果加成获取开始===========================================
	local nZhenFaCurrent = {0,0,0,0,0,0,0,0}
	nZhenFaCurrent[1],nZhenFaCurrent[2],nZhenFaCurrent[3],nZhenFaCurrent[4],nZhenFaCurrent[5],nZhenFaCurrent[6],nZhenFaCurrent[7],nZhenFaCurrent[8] = CallScriptFunction(900025,"GetZhenFaAttr",sceneId,selfId)
	local nInfantCurrent = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	nInfantCurrent[1],nInfantCurrent[2],nInfantCurrent[3],nInfantCurrent[4],nInfantCurrent[5],nInfantCurrent[6],nInfantCurrent[7],nInfantCurrent[8],nInfantCurrent[9],nInfantCurrent[10],nInfantCurrent[11],nInfantCurrent[12],nInfantCurrent[13],nInfantCurrent[14],nInfantCurrent[15],nInfantCurrent[16],nInfantCurrent[17] = CallScriptFunction(229027,"GetInFantAttr",sceneId,selfId)
--===========================================阵法效果加成获取结束===========================================


--===========================================五行宝鉴加成获取开始 宝鉴总加成===========================================
	local FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR,FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR,FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF,FE_CC_AT,FE_CC_DE,FE_BLOOD,FE_MINGZHONG = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	if nLevel >= 75 then
		FE_ICE_ATTR,FE_FIRE_ATTR,FE_LIGHT_ATTR,FE_POISION_ATTR,FE_DEC_ICE_ATTR,FE_DEC_FIRE_ATTR,FE_DEC_LIGHT_ATTR,FE_DEC_POISION_ATTR,FE_ICE_DEF,FE_FIRE_DEF,FE_LIGHT_DEF,FE_POISION_DEF,FE_CC_AT,FE_CC_DE,FE_BLOOD,FE_MINGZHONG = CallScriptFunction(990018,"GetFiveElementsData",sceneId,selfId)
	end
--===========================================五行宝鉴加成获取结束===========================================

	
--===========================================天锐地磐属性加成获取开始===========================================	
	local TRLevel = x999994_Lua_GetEnchanceMinLevel(sceneId,selfId,0) --天锐等级 （30 40 50 60 四个等级）
	local DPLevel = x999994_Lua_GetEnchanceMinLevel(sceneId,selfId,1) --地磐等级
	--这里不用判断等级
	local TRDP_Blood = tonumber(x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,1,1,DPLevel))--血上限：地磐
	local TRDP_Hit = x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,0,0,TRLevel)--命中：天锐
	local TRDP_Miss = x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,1,0,DPLevel)--闪避：地磐
	local TRDP_Attr = tonumber(x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,0,1,TRLevel))--所有属性攻：天锐
	local TRDP_Defence = tonumber(x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,1,2,DPLevel))--所有属性抗：地磐
	local TRDP_SubDefence = tonumber(x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,0,2,TRLevel))--所有属性减抗：天锐
	--===========================================天锐地磐属性加成获取开始===========================================	

	

--===========================================修炼属性加成开始===========================================
	local XL_ATTR = {0,0,0,0,0}
	local ExtraAttr = {0,0,0,0,0,0}   
	if nLevel >= 70 then
		-- XL_ATTR[1] =   ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,1) * LuaFnGetXiuLian_ADD(sceneId,selfId,1))--力量
		-- XL_ATTR[2] =   ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,2) * LuaFnGetXiuLian_ADD(sceneId,selfId,2))--灵气
		-- XL_ATTR[3] =   ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,3) * LuaFnGetXiuLian_ADD(sceneId,selfId,3))--体力
		-- XL_ATTR[4] =   ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,4) * LuaFnGetXiuLian_ADD(sceneId,selfId,4))--定力
		-- XL_ATTR[5] =   ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,5) * LuaFnGetXiuLian_ADD(sceneId,selfId,5))--身法
		-- ExtraAttr[1] = ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,6) * LuaFnGetXiuLian_ADD(sceneId,selfId,6))--外功攻击
		-- ExtraAttr[2] = ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,7) * LuaFnGetXiuLian_ADD(sceneId,selfId,7))--内功攻击
		-- ExtraAttr[3] = ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,8) * LuaFnGetXiuLian_ADD(sceneId,selfId,8))--外功防御
		-- ExtraAttr[4] = ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,9) * LuaFnGetXiuLian_ADD(sceneId,selfId,9))--内功防御
		-- ExtraAttr[5] = ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,10) * LuaFnGetXiuLian_ADD(sceneId,selfId,10))--命中
		-- ExtraAttr[6] = ceil(LuaFnGetHumanAttrData_XSZL(sceneId,selfId,11) * LuaFnGetXiuLian_ADD(sceneId,selfId,11))--闪避
		--提升切换装备时的速度，但是修炼时的速度会下降一些
		XL_ATTR[1]=GetMissionData(sceneId,selfId,MF_XIULIAN_LI)
		XL_ATTR[2]=GetMissionData(sceneId,selfId,MF_XIULIAN_LING)
		XL_ATTR[3]=GetMissionData(sceneId,selfId,MF_XIULIAN_TI)
		XL_ATTR[4]=GetMissionData(sceneId,selfId,MF_XIULIAN_DING)
		XL_ATTR[5]=GetMissionData(sceneId,selfId,MF_XIULIAN_SHEN)
		ExtraAttr[1] = GetMissionData(sceneId,selfId,MF_XIULIAN_WGG)
		ExtraAttr[2] = GetMissionData(sceneId,selfId,MF_XIULIAN_NGG)
		ExtraAttr[3] = GetMissionData(sceneId,selfId,MF_XIULIAN_WGF)
		ExtraAttr[4] = GetMissionData(sceneId,selfId,MF_XIULIAN_NGF)
		ExtraAttr[5] = GetMissionData(sceneId,selfId,MF_XIULIAN_MZ)
		ExtraAttr[6] = GetMissionData(sceneId,selfId,MF_XIULIAN_SB)
	end	
--===========================================修炼属性加成开始===========================================


--===========================================[BUG 101]令牌系统附加属性开始===========================================	
	local LP_Data = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	if nLevel >= 70 then
	LP_Data = x999994_GetRLData(sceneId,selfId)
	
	-- BroadMsgByChatPipe(sceneId, selfId,"1号扩展总血上限： " ..		LP_Data[1]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"2号宝珠力量： " ..		LP_Data[2]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"3号宝珠灵力： " ..		LP_Data[3]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"4号宝珠体力： " ..		LP_Data[4]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"5号宝珠定力： " ..		LP_Data[5]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"6号宝珠身份： " ..		LP_Data[6]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"7号宝珠冰攻击： " ..		LP_Data[7]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"8号宝珠火攻击： " ..		LP_Data[8]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"9号宝珠玄攻击： " ..		LP_Data[9]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"10号宝珠毒攻击： " ..		LP_Data[10]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"11号宝珠冰抗性： " ..		LP_Data[11]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"12号宝珠火抗性： " ..		LP_Data[12]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"13号宝珠玄抗性： " ..		LP_Data[13]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"14号宝珠毒抗性： " ..		LP_Data[14]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"15号宝珠内功攻击： " ..		LP_Data[15]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"16号宝珠外功攻击： " ..		LP_Data[16]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"17号宝珠内功防御： " ..		LP_Data[17]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"18号宝珠外公防御： " ..		LP_Data[18]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"19号宝珠命中： " ..		LP_Data[19]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"20号宝珠闪避： " ..		LP_Data[20]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"21号扩展气上限： " ..		LP_Data[21]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"22号扩展减冰抗： " ..		LP_Data[22]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"23号扩展减火抗： " ..		LP_Data[23]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"24号扩展减玄抗： " ..		LP_Data[24]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"25号扩展减毒抗： " ..		LP_Data[25]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"26号扩展所有属性： " ..		LP_Data[26]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"27号扩展会心攻击： " ..		LP_Data[27]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"28号扩展会心防御： " ..		LP_Data[28]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"29号扩展基础外公： " ..		LP_Data[29]	, 4	);
	-- BroadMsgByChatPipe(sceneId, selfId,"30号扩展基础内功： " ..		LP_Data[30]	, 4	);

	---令牌基础内功修复
		-- LP_Data[29] = ceil(LP_Data[29]/100 * LuaFnGetHumanAttrData_XSZL(sceneId,selfId,6))--外功
		-- LP_Data[30] = ceil(LP_Data[30]/100 * LuaFnGetHumanAttrData_XSZL(sceneId,selfId,7))--内功
	end
--===========================================[BUG 101]令牌系统附加属性结束===========================================	

--===========================================豪侠印穿刺加成获取开始[BUG 123]===========================================
--**********************************
-- BY 易青 <QQ  > 2021/2/4 
--**********************************
	local HXY_CC_SH = 0 --豪侠印穿刺伤害值
	local HXY_SHB={} 	--自定义穿刺伤害表
	local HXY_CC_DJ = 0
	HXY_SHB={0,0,0,0,0,0,0,0,42,50,58,66,74,82,90,98,106,114,122,130,140,150,160,170,180,190,200,210,220,230,242,254,266,278,290,302,314,326,338,350,365,380,395,410,425,440,455,470,485,500,518,536,554,572,590,608,626,644,662,680,700,720,740,760,780,800,820,840,860,880,902,924,946,968,990,1012,1034,1056,1078,1100,1125,1150,1175,1200,1225,1250,1275,1300,1325,1350,1380,1410,1440,1470,1500,1530,1560,1590,1620}
	if nLevel >= 80 then
		HXY_CC_DJ = GetMissionData(sceneId,selfId,HXY_EQUIPDATA_1); --获取储存的全局变量 ：豪侠印的雕文和强化等级信息
		if  HXY_CC_DJ == nil then  --防止没强化的时候，出现ni值而服务端报错的情况
				HXY_CC_DJ = 1 
			else 
				HXY_CC_DJ = floor(mod(HXY_CC_DJ,1000)/10) --处理数据，获取强化等级
			end
			if  HXY_CC_DJ == 0  then  --再次检测，lua数组从1开始，防止错乱
				HXY_CC_DJ = 1 
			end
		HXY_CC_SH = HXY_SHB[HXY_CC_DJ] --获取穿刺伤害值
	end
--===========================================豪侠印穿刺加成获取结束[BUG 123]===========================================	
	
--**********************************
--基础属性
--**********************************
	local STR,SPR,CON,INT,DEX,HP,MP = 0,0,0,0,0,0,0 --[BUG 173]少写个个0导致血气上限没生效
	--血量：
	HP  = TRDP_Blood + TDWQ_maxhp + nPN_Data[1] + nDarkAttr[1] + nEquipJT[1] + nLW_Data[1] + nAgnameYueLiEffect[1] + nAgnameEffect[1] + nCurrentEffect[1] + nZhenFaCurrent[1] + FE_BLOOD + LP_Data[1] + WZP_XSX
		--BroadMsgByChatPipe(sceneId, selfId,"总血： " ..HP	, 4	);

	--蓝量：
	MP  = TDWQ_maxmp + nPN_Data[2] + nEquipJT[2] + LP_Data[21] 
	--力量：
	STR = DW_Data[1] + nEquipJT[7] + nEquipJT[12] + TDWQ_str + nPN_Data[14] + nPN_Data[19] + TDWQ_all + nKfsData[1] + nLW_Data[11] + nAgnameYueLiEffect[4] + nAgnameEffect[15] +XL_ATTR[1] + LP_Data[2] + LP_Data[26]
	--灵气：
	SPR = DW_Data[2] + nEquipJT[8] + nEquipJT[12] + TDWQ_spr + nPN_Data[15] + nPN_Data[19] + TDWQ_all + nKfsData[2] + nLW_Data[12] + nAgnameYueLiEffect[4] + nAgnameEffect[15] +XL_ATTR[2] + LP_Data[3] + LP_Data[26]
	--体力：
	CON = DW_Data[4] + nEquipJT[9] + nEquipJT[12] + TDWQ_con + nPN_Data[16] + nPN_Data[19] + TDWQ_all + nKfsData[3] + nLW_Data[13] + nAgnameYueLiEffect[4] + nAgnameEffect[15] + nInfantCurrent[1] +XL_ATTR[3]+LP_Data[4] + LP_Data[26] + WZP_TL
	--定力：
	INT = DW_Data[5] + nEquipJT[10]+ nEquipJT[12] + TDWQ_int + nPN_Data[17] + nPN_Data[19] + TDWQ_all + nKfsData[4] + nLW_Data[14] + nAgnameYueLiEffect[4] + nAgnameEffect[15] +XL_ATTR[4] + LP_Data[5] + LP_Data[26]
	--身法：
	DEX = DW_Data[3] + nEquipJT[11]+ nEquipJT[12] + TDWQ_dex + nPN_Data[18] + nPN_Data[19] + TDWQ_all + nKfsData[5] + nLW_Data[15] + nAgnameYueLiEffect[4] + nAgnameEffect[14] + nAgnameEffect[15] + nInfantCurrent[3] +XL_ATTR[5]+ LP_Data[6] + LP_Data[26] + WZP_SF
--**********************************
--二级属性
--**********************************
	local AttackPhysics,AttackMagic,DefencePhysics,DefenceMagic,Hit,Miss,CriticalAttack,CriticalDefence = 0,0,0,0,0,0,0,0
	--外功攻击：
	AttackPhysics = nEquipJT[13] + TDWQ_attack_p + nPN_Data[7] + nAgnameYueLiEffect[2] + nAgnameEffect[10] + nZhenFaCurrent[2]+ExtraAttr[1] + LP_Data[16] + LP_Data[29]
	--内功攻击：
	AttackMagic = nEquipJT[15] + TDWQ_attack_m + nPN_Data[8] + nAgnameYueLiEffect[3] + nAgnameEffect[12] + nZhenFaCurrent[3]+ExtraAttr[2] + LP_Data[15]  + LP_Data[30]
	--外功防御：
	DefencePhysics = nEquipJT[14] + TDWQ_defence_p + nPN_Data[9] + nCurrentEffect[10]+ExtraAttr[3] + LP_Data[18]
	--内功防御：
	DefenceMagic = nEquipJT[16] + TDWQ_defence_m + nPN_Data[10] + nCurrentEffect[11]+ExtraAttr[4]+ LP_Data[17]
	--命中：
	Hit = TRDP_Hit + nEquipJT[17] + TDWQ_hit + nPN_Data[11] + nDarkAttr[2] + nLW_Data[16] + nCurrentEffect[12] + nZhenFaCurrent[4] + nInfantCurrent[2] + FE_MINGZHONG+ExtraAttr[5] + LP_Data[19] + WZP_MZ
	--闪避：
	Miss = TRDP_Miss + nEquipJT[18] + TDWQ_miss + nPN_Data[12] + nCurrentEffect[13] + nZhenFaCurrent[5] + nInfantCurrent[4]+ExtraAttr[6]+ LP_Data[20] + WZP_SB
	--会心攻击：
	CriticalAttack = TDWQ_2attack + nPN_Data[13] + nEquipJT[19] + nLW_Data[17] + nZhenFaCurrent[6] + nInfantCurrent[5] + LP_Data[27] + WZP_HX
	--会心防御：
	CriticalDefence = TDWQ_equip_yuliu + nPN_Data[20] + nEquipJT[12] + nZhenFaCurrent[6]+ LP_Data[28] + WZP_HF

--**********************************
--冰火玄毒属性：属性攻击
--**********************************
	local IceAttack,FireAttack,LightAttack,PosionAttack = 0,0,0,0
	IceAttack = TRDP_Attr + DW_Data[6] + nEquipJT[3] + nLW_Data[3] + TDWQ_attack_cold + nPN_Data[3] + nDarkAttr[3] + nKfsData[6] + nAgnameEffect[2] + nCurrentEffect[2] + nInfantCurrent[6]+FE_ICE_ATTR + LP_Data[7] + WZP_GB
	FireAttack = TRDP_Attr + DW_Data[7] + nEquipJT[4] + nLW_Data[4] + TDWQ_attack_fire + nPN_Data[4] + nDarkAttr[4] + nKfsData[7] + nAgnameEffect[4] + nCurrentEffect[4] + nInfantCurrent[7]+FE_FIRE_ATTR + LP_Data[8] + WZP_GH
	LightAttack = TRDP_Attr + DW_Data[8] + nEquipJT[5] + nLW_Data[5] + TDWQ_attack_light + nPN_Data[5] + nDarkAttr[5] + nKfsData[8] + nAgnameEffect[6] + nCurrentEffect[6] + nInfantCurrent[8]+FE_LIGHT_ATTR  + LP_Data[9] + WZP_GX
	PosionAttack = TRDP_Attr + DW_Data[9] + nEquipJT[6] + nLW_Data[6] + TDWQ_attack_poison + nPN_Data[6] + nDarkAttr[6] + nKfsData[9] + nAgnameEffect[8] + nCurrentEffect[8] +nInfantCurrent[9]+FE_POISION_ATTR  + LP_Data[10]  + WZP_GD
	
--**********************************
--冰火玄毒属性：属性抗
--**********************************
	local IceDefence,FireDefence,LightDefence,PosionDefence = 0,0,0,0
	IceDefence = TRDP_Defence + DW_Data[14] + nKfsData[10] + nAgnameEffect[3] + nCurrentEffect[3] +nInfantCurrent[10]+FE_DEC_ICE_ATTR + LP_Data[11] + WZP_FB
	FireDefence = TRDP_Defence + DW_Data[15] + nKfsData[11] + nAgnameEffect[5] + nCurrentEffect[5] +nInfantCurrent[12]+FE_DEC_FIRE_ATTR + LP_Data[12] + WZP_FH
	LightDefence = TRDP_Defence + DW_Data[16] + nKfsData[12] + nAgnameEffect[7] + nCurrentEffect[7]+nInfantCurrent[14]+FE_DEC_LIGHT_ATTR + LP_Data[13] + WZP_FX
	PosionDefence =TRDP_Defence + DW_Data[17] + nKfsData[13] + nAgnameEffect[9] + nCurrentEffect[9]+nInfantCurrent[16]+FE_DEC_POISION_ATTR + LP_Data[14] + WZP_FD
	
--**********************************
--属性减抗
--**********************************
	local IceSubDefence,FireSubDefence,LightSubDefence,PosionSubDefence = 0,0,0,0
	IceSubDefence = TRDP_SubDefence + DW_Data[10] + TDWQ_resistother_cold + nPN_Data[21] + nKfsData[14]+nInfantCurrent[11]+FE_ICE_DEF + LP_Data[22] + WZP_JKB
	FireSubDefence = TRDP_SubDefence + DW_Data[11] + TDWQ_resistother_fire + nPN_Data[22] + nKfsData[15]+nInfantCurrent[13]+FE_FIRE_DEF  + LP_Data[23] + WZP_JKH
	LightSubDefence = TRDP_SubDefence + DW_Data[12] + TDWQ_resistother_light + nPN_Data[23] + nKfsData[16]+nInfantCurrent[15]+FE_LIGHT_DEF + LP_Data[24] + WZP_JKX
	PosionSubDefence = TRDP_SubDefence + DW_Data[13] + TDWQ_resistother_poison + nPN_Data[24] + nKfsData[17]+nInfantCurrent[17]+FE_POISION_DEF + LP_Data[25] + WZP_JKD
	
--**********************************
--属性减抗下限
--**********************************
	local IceSubDefenceLimit,FireSubDefenceLimit,LightSubDefenceLimit,PosionSubDefenceLimit = 0,0,0,0
	IceSubDefenceLimit = nLW_Data[7] + nKfsData[18] + WZP_XXB		--冰下限
	FireSubDefenceLimit = nLW_Data[8] + nKfsData[19] + WZP_XXH		--火下限
	LightSubDefenceLimit = nLW_Data[9] + nKfsData[20] + WZP_XXX		--玄下限
	PosionSubDefenceLimit = nLW_Data[10] + nKfsData[21] + WZP_XXD	--毒下限
--**********************************
--穿刺属性
--**********************************
	local nChuanCiAttack = LuaFnGetEquipChuanCi(sceneId,selfId,0);	--读取穿刺攻击
	local nChuanCiDefence = LuaFnGetEquipChuanCi(sceneId,selfId,1);	--读取穿刺防御

--===========================================武意穿刺开始===========================================
	nChuanCiAttack = nChuanCiAttack + nZhenFaCurrent[7] + FE_CC_AT		--穿刺攻击
	nChuanCiDefence = nChuanCiDefence + nZhenFaCurrent[8] + FE_CC_DE	--穿刺防御
--===========================================武意穿刺结束===========================================	
	
--===========================================天锐地磐百分比加成获取开始===========================================
	if tonumber(x999994_Lua_GetEnchanceMinLevel(sceneId, selfId,0)) == 60 then --天锐达到6件装备强化60级
	    nChuanCiAttack = tonumber(nChuanCiAttack + HXY_CC_SH) * 1.05  	--穿刺攻击 增加提升5%
	end
	if tonumber(x999994_Lua_GetEnchanceMinLevel(sceneId, selfId,1)) == 60 then --地磐达到6件装备强化60级
	    nChuanCiDefence = tonumber(nChuanCiDefence) * 1.05
	end	
--===========================================天锐地磐百分比加成获取结束===========================================

	
--**********************************
--引擎计算部分
--**********************************
	
	--===========================================百分比血量===========================================
	SetMissionData(sceneId,selfId,SYS_MAX_HP_PERSENT,nLW_Data[2])	----血上限增加百分比 如果增加60 则填写60
	SetMissionData(sceneId,selfId,SYS_MAX_HP,HP)	----MAX HP 血上限，指的是具体血量数值
	SetMissionData(sceneId,selfId,SYS_MAX_MP,MP)	----MAX MP 蓝上限，指的是具体蓝量数值
	
	--===========================================一级属性===========================================
	SetMissionData(sceneId,selfId,SYS_LILIANG,STR)
	SetMissionData(sceneId,selfId,SYS_LINGQI,SPR)
	SetMissionData(sceneId,selfId,SYS_TILI,CON)
	SetMissionData(sceneId,selfId,SYS_DINGLI,INT)
	SetMissionData(sceneId,selfId,SYS_SHENFA,DEX)
	
	--===========================================二级属性===========================================
	SetMissionData(sceneId,selfId,SYS_WG,AttackPhysics)
	SetMissionData(sceneId,selfId,SYS_WF,DefencePhysics)
	SetMissionData(sceneId,selfId,SYS_NG,AttackMagic)
	SetMissionData(sceneId,selfId,SYS_NF,DefenceMagic)
	SetMissionData(sceneId,selfId,SYS_MISS,Miss)
	SetMissionData(sceneId,selfId,SYS_HIT,Hit)
	SetMissionData(sceneId,selfId,SYS_HUIXINGONG,CriticalAttack)
	SetMissionData(sceneId,selfId,SYS_HUIXINFANG,CriticalDefence)
	
	--===========================================属性攻击===========================================
	SetMissionData(sceneId,selfId,SYS_ICE_ATTR,IceAttack)
	SetMissionData(sceneId,selfId,SYS_FIRE_ATTR,FireAttack)
	SetMissionData(sceneId,selfId,SYS_LIGHT_ATTR,LightAttack)
	SetMissionData(sceneId,selfId,SYS_POSION_ATTR,PosionAttack)
	
	--===========================================属性减免===========================================
	SetMissionData(sceneId,selfId,SYS_ICE_DEC,IceDefence)
	SetMissionData(sceneId,selfId,SYS_FIRE_DEC,FireDefence)
	SetMissionData(sceneId,selfId,SYS_LIGHT_DEC,LightDefence)
	SetMissionData(sceneId,selfId,SYS_POSION_DEC,PosionDefence)
	
	--===========================================减抗===========================================
	SetMissionData(sceneId,selfId,SYS_ICE_SUB_DEC,IceSubDefence)
	SetMissionData(sceneId,selfId,SYS_FIRE_SUB_DEC,FireSubDefence)
	SetMissionData(sceneId,selfId,SYS_LIGHT_SUB_DEC,LightSubDefence)
	SetMissionData(sceneId,selfId,SYS_POSION_SUB_DEC,PosionSubDefence)
	
	--===========================================减抗下限===========================================
	SetMissionData(sceneId,selfId,SYS_ICE_SUB_LIMIT,IceSubDefenceLimit)
	SetMissionData(sceneId,selfId,SYS_FIRE_SUB_LIMIT,FireSubDefenceLimit)
	SetMissionData(sceneId,selfId,SYS_LIGHT_SUB_LIMIT,LightSubDefenceLimit)
	SetMissionData(sceneId,selfId,SYS_POSION_SUB_LIMIT,PosionSubDefenceLimit)
	
	--===========================================穿刺属性===========================================
	SetMissionData( sceneId, selfId, CHUANCI_SH,nChuanCiAttack )
	SetMissionData( sceneId, selfId, CHUANCI_JM,nChuanCiDefence )  
	
	LuaFnRefreshEngine(sceneId,selfId)
	--引擎计算部分
	
	CallScriptFunction(900011, "RefreshEquipGemGrade_Core", sceneId, selfId) --刷新宝石评分
	LuaFnGetEquipGride(sceneId,selfId,DW_Data[22])	--刷新角色评分【引擎功能已修正，此处开启】20190422 xyz
	x999994_RefreshSepcialDiaoWen(sceneId,selfId,DW_Data[18],DW_Data[19],DW_Data[20],DW_Data[21]) --双极雕文记入
	
	--令牌技能
	if nLevel >= 50 then
		 CallScriptFunction(880010,"LP_GetSkill",sceneId,selfId) --[bug 100] 令牌相关修改 触发技能的buff 2021-1-24 20:45:51
	end
end

--**********************************
--装备评分计算
--**********************************
function LuaFnGetEquipGride(sceneId,selfId,DW_Score)
	local nHumanAttrScore = 0;
	--二级属性
	for i = 5,12 do
		if i ~= 11 and i ~= 12 then
			nHumanAttrScore = nHumanAttrScore + LuaFnGetHumanAttrData(sceneId,selfId,i)
		else
			nHumanAttrScore = nHumanAttrScore + LuaFnGetHumanAttrData(sceneId,selfId,i) * 2
		end
	end
	nHumanAttrScore = nHumanAttrScore * 2.1
	--自然属性
	local nNatureAttr = 0;
	for i = 13,24 do
		nNatureAttr = nNatureAttr + LuaFnGetHumanAttrData(sceneId,selfId,i)
	end
	nNatureAttr = nNatureAttr * 3;
	--心法评分	
	local MenPaiID = GetMenPai(sceneId,selfId)
	local XinFaData = {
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
		[13] = {97,98,99,100,101,102,103,104},--桃花岛
    }
	local Data_ACTION_ADD = {2,6,6,3,3,6,8,1} --心法评分分数
	local nXinFaScoure = 0 --心法评分
	local XinFaLevel = {}
	for i = 1,8 do
        if HaveXinFa(sceneId,selfId,XinFaData[MenPaiID][i]) > 0 then
            XinFaLevel[i] = LuaFnGetXinFaLevel(sceneId,selfId,XinFaData[MenPaiID][i])
			nXinFaScoure = nXinFaScoure + XinFaLevel[i]*Data_ACTION_ADD[i]
        end
    end
	SetMissionData(sceneId,selfId,XINFA_SCORE,nXinFaScoure)
	local Count_Equip = nHumanAttrScore + nNatureAttr + nXinFaScoure
	
	--宝石评分
	local GemGrade = GetMissionData(sceneId,selfId,GEM_GRADE) * 13
	--修炼评分
	local XiuLianGrade = GetMissionData(sceneId,selfId,XIULIAN_SCORE) * 6
	--强化评分 2019-11-3 11:48:35 逍遥子
	local nEnchanceGrade = 0;
	for i = 100,118 do
		local nEnchanceLevel = LuaFnGetEquipEnhanceLevel(sceneId,selfId,i)
		if nEnchanceLevel > 0 and nEnchanceLevel <= 99 then
			nEnchanceGrade = nEnchanceGrade + nEnchanceLevel * 9
		end
	end
	--装备星级评分
	local nQualGrade = 0;
	for i = 100,118 do
		local nQual = LuaFnGetItemQual(sceneId,selfId,i)
		if nQual > 0 and nQual <= 9 then
			nQualGrade = nQualGrade + nQual * 110
		end
	end
	--真元评分
	local nPneumaGrade = CallScriptFunction(990020,"GetPneumaGrade",sceneId,selfId)
	--雕纹评分DW_Score
	Count_Equip = Count_Equip + GemGrade + XiuLianGrade + nPneumaGrade + ceil(DW_Score/100) + nEnchanceGrade + nQualGrade
	Count_Equip = ceil(Count_Equip);
	SetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE,Count_Equip)
	--刷新历史评分
	if GetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE_HISTORY) < Count_Equip then
		SetMissionData(sceneId,selfId,XYJ_EQUIP_GRADE_HISTORY,Count_Equip)
	end
	DispatchUICommand(sceneId,selfId, 2019050601) --通知客户端刷新了
--	x999994_NotifyTip(sceneId,selfId,"Count_Equip "..Count_Equip)
end

--**********************************
--天锐地磐系统 
--计算数值并储存到全局变量
--**********************************
function x999994_RefreshEquipEnchanceMsg(sceneId,selfId)
    local EquipAttr = {0,6,7,8,9,10,11,12,13} 	--天锐计算_攻击装备装备点ID
	local EquipDefence = {1,16,3,4,5,14,15}		--地磐计算_防御装备装备点ID
	local EquipType_30,EquipType_40,EquipType_50,EquipType_60 = {},{},{},{}	--分别是装备强化等级30、40、50、60级
		--强化数、     武具强化等级、  防具强化等级	
	local EnchanceNum,nMinAttackLevel,nMinDefenceLevel = 0,0,0
	for i = 1,getn(EquipAttr) do --天锐（武具强化）
		EnchanceNum = LuaFnGetEquipEnhanceLevel(sceneId,selfId,tonumber(100 + EquipAttr[i])) --获取装备强化等级 100、106-113装备点 共9件
	    if EnchanceNum >= 30 then
		    tinsert(EquipType_30,EquipAttr[i])--tinsert与table.insert相同，元素插入表中，将符合强化等级的装备ID插入到对应表中
		end
		if EnchanceNum >= 40 then
		    tinsert(EquipType_40,EquipAttr[i])
		end
		if EnchanceNum >= 50 then
		    tinsert(EquipType_50,EquipAttr[i])
		end
		if EnchanceNum >= 60 then
		    tinsert(EquipType_60,EquipAttr[i])
		end
	end
	--x999994_NotifyTip(sceneId,selfId,"30级强化的装备数量 "..getn(EquipType_30))
	if getn(EquipType_30) >= 6 then 
	    nMinAttackLevel = 30--天锐1级
	end
	if getn(EquipType_40) >= 6 then
	    nMinAttackLevel = 40--天锐2级
	end
	if getn(EquipType_50) >= 6 then
	    nMinAttackLevel = 50--天锐3级
	end
	if getn(EquipType_60) >= 6 then
	    nMinAttackLevel = 60--天锐4级
	end
	EquipType_30,EquipType_40,EquipType_50,EquipType_60 = {},{},{},{} --清空再利用
	for i = 1,getn(EquipDefence) do --地磐（防具强化）
		EnchanceNum = LuaFnGetEquipEnhanceLevel(sceneId,selfId,tonumber(100 + EquipDefence[i]))--获取装备强化等级 101、103-105、114-116装备点 共七件
	    if EnchanceNum >= 30 then
		    tinsert(EquipType_30,EquipDefence[i])--tinsert与table.insert相同，元素插入表中，将符合强化等级的装备ID插入到对应表中
		end
		if EnchanceNum >= 40 then
		    tinsert(EquipType_40,EquipDefence[i])
		end
		if EnchanceNum >= 50 then
		    tinsert(EquipType_50,EquipDefence[i])
		end
		if EnchanceNum >= 60 then
		    tinsert(EquipType_60,EquipDefence[i])
		end
	end
	if getn(EquipType_30) >= 6 then
	    nMinDefenceLevel = 30--天锐1级
	end
	if getn(EquipType_40) >= 6 then
	    nMinDefenceLevel = 40--天锐2级
	end
	if getn(EquipType_50) >= 6 then
	    nMinDefenceLevel = 50--天锐3级
	end
	if getn(EquipType_60) >= 6 then
	    nMinDefenceLevel = 60--天锐4级
	end
	SetMissionData(sceneId,selfId,TRDP_DATA,(nMinAttackLevel*100) + nMinDefenceLevel)	--数据储存，(武具强化等级 * 100) + 防具强化等级！ 一共六位：0000 00
end


--**********************************
--天锐地磐 强化等级获取
--**********************************
function x999994_Lua_GetEnchanceMinLevel(sceneId,selfId,nType)
    --0天锐 1地磐
	--0 30 40 50 60
	local AllData = GetMissionData(sceneId,selfId,TRDP_DATA)	--获取天锐地磐[全局变量]
	-- AddGlobalCountNews(sceneId,AllData) ----调试输出
	if nType == 0 then	--0天锐
	    AllData = floor(AllData/100)	--(0000 00) 除100后，向负无穷取整 （30 40 50 60 四个等级）
		return AllData
	end
	if nType == 1 then	--1地磐
	    AllData = mod(AllData,100)		--(0000 00) ，除100后，取余数
		return AllData
	end
end

--**********************************
--天锐地磐 强化加成获取
--**********************************
function x999994_Lua_GetEnchanceSetInfo(sceneId,selfId,m_type,nIndex,nLevel)
	local nStart = 0
	if m_type == 0 then
	    nStart = 1
	else
		nStart = 6
	end
	--nIndex 0-3
	--m_Level[]
	local needData = 0
	for i = nStart,nStart + 4 do
	    if x999994_EnchanceSetAttr[i][2] == nLevel then
			if x999994_EnchanceSetAttr[i][4 + nIndex] ~= nil then
			    needData = x999994_EnchanceSetAttr[i][4 + nIndex]
			end
		end
	end
	return needData
end


--**********************************
--雕纹系统
--**********************************
function x999994_RefreshSepcialDiaoWen(sceneId,selfId,WangWu,MingXiang,YuJing,BaoNu) --双极雕纹效果
	for i = 9900,9939 do
		LuaFnCancelSpecificImpact(sceneId,selfId,i);
	end
	local nWangWuImpact = {9900,9901,9902,9903,9904,9905,9906,9907,9908,9909}
	local nMingXiangImpact = {9910,9911,9912,9913,9914,9915,9916,9917,9918,9919}
	local nYuJinImpact = {9920,9921,9922,9923,9924,9925,9926,9927,9928,9929}
	local nBaoNuImpact = {9930,9931,9932,9933,9934,9935,9936,9937,9938,9939}
    --忘无
    if WangWu ~= nil and nWangWuImpact[WangWu] ~= nil then
        LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,nWangWuImpact[WangWu], 0)
    end
    --冥想
	if MingXiang ~= nil and nMingXiangImpact[MingXiang] ~= nil then
        LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,nMingXiangImpact[MingXiang], 0)
    end
    --御劲
	if YuJing ~= nil and nYuJinImpact[YuJing] ~= nil then
        LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,nYuJinImpact[YuJing], 0)
    end
    --暴怒
    if BaoNu ~= nil and nBaoNuImpact[BaoNu] ~= nil then
        LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId,nBaoNuImpact[BaoNu], 0)
    end
end

--**********************************
-- 获取令牌加成数据 
-- [BUG 101] 令牌扩展无限不生效的问题 
-- 2021-1-24 21:14:33 提取自新世纪 极致修复添加。
--**********************************
function x999994_GetRLData(sceneId,selfId)
	local LP_Data = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	local nRS_DataEx = {
	["A"]={2069,210},["B"]={20,2},	["C"]={20,2},	["D"]={20,2},  ["E"]={20,2},
	["F"]={20,2},	 ["G"]={25,3},	["H"]={25,3},	["I"]={25,3},  ["J"]={25,3},
	["K"]={4,1},	 ["L"]={4,1}, 	["M"]={4,1}, 	["N"]={4,1},   ["O"]={148,24},
	["P"]={148,24},	 ["Q"]={162,28},["R"]={162,28}, ["S"]={155,26},["T"]={42,10},}
	local nLPExAttr = {--拓展属性
		["A"]= {5070,5710,6350,6990,7630,8270,8910,9550,10190,"#c009933血上限"},
		["B"]= {4196,4846,5496,6146,6796,7446,8096,8746,9396,"#c009933气上限"},
		["C"]= {18,22,26,20,24,28,32,36,40,"#c009933忽略目标冰抗"},
		["D"]= {18,22,26,20,24,28,32,36,40,"#c009933忽略目标火抗"},
		["E"]= {18,22,26,20,24,28,32,36,40,"#c009933忽略目标玄抗"},
		["F"]= {18,22,26,20,24,28,32,36,40,"#c009933忽略目标毒抗"},
		["G"]= {10,14,18,22,26,30,34,38,42,"#c009933所有属性"},
		["H"]= {2,3,4,5,6,8,10,11,12,"#c009933会心攻击"},
		["I"]= {2,3,4,5,6,7,8,9,10,"#c009933会心防御"},
		["J"]= {2,3,4,5,6,7,8,9,10,"#c009933基础外功攻击"},
		["K"]= {2,3,4,5,6,7,8,9,10,"#c009933基础内功攻击"},
		}
	local StarExAttr = {0.1,0.14,0.2,0.28,0.4,0.55,0.75,1,1.3}
	local _,nCreaterData = LuaFnGetItemCreator(sceneId, selfId, 109);
	if nCreaterData ~= nil then
		local nLP_Pos1,nLP_Pos2,nStarNum,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = strfind(nCreaterData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
		local nStarNum_LP = tonumber(nStarNum)
		if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
			--先判断宝珠属性
			if nGemType_1 ~= "0" then
				local nFinalAdd = nRS_DataEx[nGemType_1][1]
				for i = 1,tonumber(nGemData_1)-1 do
					nFinalAdd = nFinalAdd + nRS_DataEx[nGemType_1][2]
				end
				if nGemType_1 == "A" then
					LP_Data[1] = LP_Data[1] + nFinalAdd
				end
				if nGemType_1 == "B" then
					LP_Data[2] = LP_Data[2] + nFinalAdd
				end
				if nGemType_1 == "C" then
					LP_Data[3] = LP_Data[3] + nFinalAdd
				end
				if nGemType_1 == "D" then
					LP_Data[4] = LP_Data[4] + nFinalAdd
				end
				if nGemType_1 == "E" then
					LP_Data[5] = LP_Data[5] + nFinalAdd
				end
				if nGemType_1 == "F" then
					LP_Data[6] = LP_Data[6] + nFinalAdd
				end
				if nGemType_1 == "G" then
					LP_Data[7] = LP_Data[7] + nFinalAdd
				end
				if nGemType_1 == "H" then
					LP_Data[8] = LP_Data[8] + nFinalAdd
				end
				if nGemType_1 == "I" then
					LP_Data[9] = LP_Data[9] + nFinalAdd
				end
				if nGemType_1 == "J" then
					LP_Data[10] = LP_Data[10] + nFinalAdd
				end
				if nGemType_1 == "K" then
					LP_Data[11] = LP_Data[11] + nFinalAdd
				end
				if nGemType_1 == "L" then
					LP_Data[12] = LP_Data[12] + nFinalAdd
				end
				if nGemType_1 == "M" then
					LP_Data[13] = LP_Data[13] + nFinalAdd
				end
				if nGemType_1 == "N" then
					LP_Data[14] = LP_Data[14] + nFinalAdd
				end
				if nGemType_1 == "O" then
					LP_Data[15] = LP_Data[15] + nFinalAdd
				end
				if nGemType_1 == "P" then
					LP_Data[16] = LP_Data[16] + nFinalAdd
				end
				if nGemType_1 == "Q" then
					LP_Data[17] = LP_Data[17] + nFinalAdd
				end
				if nGemType_1 == "R" then
					LP_Data[18] = LP_Data[18] + nFinalAdd
				end
				if nGemType_1 == "S" then
					LP_Data[19] = LP_Data[19] + nFinalAdd
				end
				if nGemType_1 == "T" then
					LP_Data[20] = LP_Data[20] + nFinalAdd
				end
			end
			if nGemType_2 ~= "0" then
				local nFinalAdd = nRS_DataEx[nGemType_2][1]
				for i = 1,tonumber(nGemData_2)-1 do
					nFinalAdd = nFinalAdd + nRS_DataEx[nGemType_2][2]
				end
				if nGemType_2 == "A" then
					LP_Data[1] = LP_Data[1] + nFinalAdd
				end
				if nGemType_2 == "B" then
					LP_Data[2] = LP_Data[2] + nFinalAdd
				end
				if nGemType_2 == "C" then
					LP_Data[3] = LP_Data[3] + nFinalAdd
				end
				if nGemType_2 == "D" then
					LP_Data[4] = LP_Data[4] + nFinalAdd
				end
				if nGemType_2 == "E" then
					LP_Data[5] = LP_Data[5] + nFinalAdd
				end
				if nGemType_2 == "F" then
					LP_Data[6] = LP_Data[6] + nFinalAdd
				end
				if nGemType_2 == "G" then
					LP_Data[7] = LP_Data[7] + nFinalAdd
				end
				if nGemType_2 == "H" then
					LP_Data[8] = LP_Data[8] + nFinalAdd
				end
				if nGemType_2 == "I" then
					LP_Data[9] = LP_Data[9] + nFinalAdd
				end
				if nGemType_2 == "J" then
					LP_Data[10] = LP_Data[10] + nFinalAdd
				end
				if nGemType_2 == "K" then
					LP_Data[11] = LP_Data[11] + nFinalAdd
				end
				if nGemType_2 == "L" then
					LP_Data[12] = LP_Data[12] + nFinalAdd
				end
				if nGemType_2 == "M" then
					LP_Data[13] = LP_Data[13] + nFinalAdd
				end
				if nGemType_2 == "N" then
					LP_Data[14] = LP_Data[14] + nFinalAdd
				end
				if nGemType_2 == "O" then
					LP_Data[15] = LP_Data[15] + nFinalAdd
				end
				if nGemType_2 == "P" then
					LP_Data[16] = LP_Data[16] + nFinalAdd
				end
				if nGemType_2 == "Q" then
					LP_Data[17] = LP_Data[17] + nFinalAdd
				end
				if nGemType_2 == "R" then
					LP_Data[18] = LP_Data[18] + nFinalAdd
				end
				if nGemType_2 == "S" then
					LP_Data[19] = LP_Data[19] + nFinalAdd
				end
				if nGemType_2 == "T" then
					LP_Data[20] = LP_Data[20] + nFinalAdd
				end
			end
			if nGemType_3 ~= "0" then
				local nFinalAdd = nRS_DataEx[nGemType_3][1]
				for i = 1,tonumber(nGemData_3)-1 do
					nFinalAdd = nFinalAdd + nRS_DataEx[nGemType_3][2]
				end
				if nGemType_3 == "A" then
					LP_Data[1] = LP_Data[1] + nFinalAdd
				end
				if nGemType_3 == "B" then
					LP_Data[2] = LP_Data[2] + nFinalAdd
				end
				if nGemType_3 == "C" then
					LP_Data[3] = LP_Data[3] + nFinalAdd
				end
				if nGemType_3 == "D" then
					LP_Data[4] = LP_Data[4] + nFinalAdd
				end
				if nGemType_3 == "E" then
					LP_Data[5] = LP_Data[5] + nFinalAdd
				end
				if nGemType_3 == "F" then
					LP_Data[6] = LP_Data[6] + nFinalAdd
				end
				if nGemType_3 == "G" then
					LP_Data[7] = LP_Data[7] + nFinalAdd
				end
				if nGemType_3 == "H" then
					LP_Data[8] = LP_Data[8] + nFinalAdd
				end
				if nGemType_3 == "I" then
					LP_Data[9] = LP_Data[9] + nFinalAdd
				end
				if nGemType_3 == "J" then
					LP_Data[10] = LP_Data[10] + nFinalAdd
				end
				if nGemType_3 == "K" then
					LP_Data[11] = LP_Data[11] + nFinalAdd
				end
				if nGemType_3 == "L" then
					LP_Data[12] = LP_Data[12] + nFinalAdd
				end
				if nGemType_3 == "M" then
					LP_Data[13] = LP_Data[13] + nFinalAdd
				end
				if nGemType_3 == "N" then
					LP_Data[14] = LP_Data[14] + nFinalAdd
				end
				if nGemType_3 == "O" then
					LP_Data[15] = LP_Data[15] + nFinalAdd
				end
				if nGemType_3 == "P" then
					LP_Data[16] = LP_Data[16] + nFinalAdd
				end
				if nGemType_3 == "Q" then
					LP_Data[17] = LP_Data[17] + nFinalAdd
				end
				if nGemType_3 == "R" then
					LP_Data[18] = LP_Data[18] + nFinalAdd
				end
				if nGemType_3 == "S" then
					LP_Data[19] = LP_Data[19] + nFinalAdd
				end
				if nGemType_3 == "T" then
					LP_Data[20] = LP_Data[20] + nFinalAdd
				end
			end
			if nGemType_4 ~= "0" then
				local nFinalAdd = nRS_DataEx[nGemType_4][1]
				for i = 1,tonumber(nGemData_4)-1 do
					nFinalAdd = nFinalAdd + nRS_DataEx[nGemType_4][2]
				end
				if nGemType_4 == "A" then
					LP_Data[1] = LP_Data[1] + nFinalAdd
				end
				if nGemType_4 == "B" then
					LP_Data[2] = LP_Data[2] + nFinalAdd
				end
				if nGemType_4 == "C" then
					LP_Data[3] = LP_Data[3] + nFinalAdd
				end
				if nGemType_4 == "D" then
					LP_Data[4] = LP_Data[4] + nFinalAdd
				end
				if nGemType_4 == "E" then
					LP_Data[5] = LP_Data[5] + nFinalAdd
				end
				if nGemType_4 == "F" then
					LP_Data[6] = LP_Data[6] + nFinalAdd
				end
				if nGemType_4 == "G" then
					LP_Data[7] = LP_Data[7] + nFinalAdd
				end
				if nGemType_4 == "H" then
					LP_Data[8] = LP_Data[8] + nFinalAdd
				end
				if nGemType_4 == "I" then
					LP_Data[9] = LP_Data[9] + nFinalAdd
				end
				if nGemType_4 == "J" then
					LP_Data[10] = LP_Data[10] + nFinalAdd
				end
				if nGemType_4 == "K" then
					LP_Data[11] = LP_Data[11] + nFinalAdd
				end
				if nGemType_4 == "L" then
					LP_Data[12] = LP_Data[12] + nFinalAdd
				end
				if nGemType_4 == "M" then
					LP_Data[13] = LP_Data[13] + nFinalAdd
				end
				if nGemType_4 == "N" then
					LP_Data[14] = LP_Data[14] + nFinalAdd
				end
				if nGemType_4 == "O" then
					LP_Data[15] = LP_Data[15] + nFinalAdd
				end
				if nGemType_4 == "P" then
					LP_Data[16] = LP_Data[16] + nFinalAdd
				end
				if nGemType_4 == "Q" then
					LP_Data[17] = LP_Data[17] + nFinalAdd
				end
				if nGemType_4 == "R" then
					LP_Data[18] = LP_Data[18] + nFinalAdd
				end
				if nGemType_4 == "S" then
					LP_Data[19] = LP_Data[19] + nFinalAdd
				end
				if nGemType_4 == "T" then
					LP_Data[20] = LP_Data[20] + nFinalAdd
				end
			end
			--拓展属性
			local nExAttrType,nExAttrData = {},{}
			for i = 1,3 do
				nExAttrType[i] = strsub(nExAttr, (i*2) - 1,(i*2) - 1)
				nExAttrData[i] = tonumber(strsub(nExAttr, i*2,i*2))
				if nExAttrType[i] ~= "0" then
					if nExAttrType[i] == "A" then
						LP_Data[1] = LP_Data[1] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "B" then
						LP_Data[21] = LP_Data[21] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "C" then
						LP_Data[22] = LP_Data[22] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "D" then
						LP_Data[23] = LP_Data[23] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "E" then
						LP_Data[24] = LP_Data[24] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "F" then
						LP_Data[25] = LP_Data[25] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "G" then
						LP_Data[26] = LP_Data[26] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "H" then
						LP_Data[27] = LP_Data[27] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "I" then
						LP_Data[28] = LP_Data[28] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "J" then
						LP_Data[29] = LP_Data[29] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
					if nExAttrType[i] == "K" then
						LP_Data[30] = LP_Data[30] + ceil(nLPExAttr[nExAttrType[i]][nExAttrData[i]]*(StarExAttr[nStarNum_LP] + 1))
					end
				end
			end
			--技能代码的添加
		end
	end
	return LP_Data
end



--**********************************
--醒目提示
--**********************************
function x999994_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end