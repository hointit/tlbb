--五绝秘籍·结算中心
--2019-10-10 20:56:28 逍遥子
--请尊重代码原创，转载请保留
---===================================================
x808259_g_scriptId = 808259
--需要的等级
x808259_g_levelRequire = 1
--AE范围半径
x808259_g_radiusAE = 5.0
--AE的目标关系标记
x808259_g_standFlag = -1 -- 2:队友， 1：友军， -1：敌军
--AE影响数目限制
x808259_g_effectCount = 4 -- -1:不限制
--SKILL table
x808259_g_SkillTabIndexInMJ = {
	[781] =1,
	[782] =1,
	[783] =1,
	[784] =2,
	[785] =2,
	[786] =2,
	[787] =3,
	[788] =3,
	[789] =3,
	[790] =4,
	[791] =4,
	[792] =4,
	[793] =5,
	[794] =5,
	[795] =5,
	[796] =6,
	[797] =6,
	[798] =6,
	[799] =7,
	[800] =7,
	[801] =7,
	[802] =8,
	[803] =8,
	[804] =8,
	[805] =9,
	[806] =9,
	[807] =9,
	[808] =10,
	[809] =10,
	[810] =10,
	[811] =11,
	[812] =11,
	[813] =11,
	[814] =12,
	[815] =12,
	[816] =12,
	[817] =13,
	[818] =13,
	[819] =13,
	[820] =14,
	[821] =14,
	[822] =14,
	[823] =15,
	[824] =15,
	[825] =15,
	[826] =16,
	[827] =16,
	[828] =16,
}
--**********************************
--技能触发
--**********************************
function x808259_OnUseWuJueSkill(sceneId,selfId,nSkillID,targetId,nPosX,nPosZ)
	if x808259_g_SkillTabIndexInMJ[nSkillID] == nil then
		return
	end
	
	local posX,posZ = -1,-1;
	if targetId ~= -1 then
		if LuaFnIsObjValid(sceneId, targetId) ~= 1 then
            return
        end
		posX,posZ = LuaFnGetUnitPosition(sceneId, targetId)
	end
	--概率获取
	local nMijiBook = GetMissionData(sceneId,selfId,MD_MIJI_BOOK);
	local nMijiBookTab = MathCilCompute_4_In(nMijiBook);
	local nIsStudy = 0;
	for i = 1,3 do
		if nMijiBookTab[i] == x808259_g_SkillTabIndexInMJ[nSkillID] then
			nIsStudy = i;
			break
		end
	end
	if nIsStudy == 0 then
		return
	end
	--底层修正 LuaFnSendImpactAroundPosition函数使用时，必须进行阵营枚举！切记 2019-12-7 12:39:51 逍遥子
	--枚举人类
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId);
	for i = 0, nHumanCount - 1 do
		LuaFnUnitIsEnemy(sceneId, LuaFnGetCopyScene_HumanObjId(sceneId, i), selfId)
	end
	--枚举怪物ID
	local nMonsterNum = GetMonsterCount(sceneId)
	for i=0, nMonsterNum - 1 do
		LuaFnUnitIsEnemy(sceneId, GetMonsterObjID(sceneId,i), selfId)
	end
	
	local nMijiBookLevelData = GetMissionData(sceneId,selfId,MD_MIJI_BOOK_LEVEL);
	local nMijiBookLevelTab = MathCilCompute_4_In(nMijiBookLevelData);
	local nChance = nMijiBookLevelTab[nIsStudy];
	--六合剑-气宗 -> 灵风剑 -> 云水剑
	if nSkillID == 781 then
		if random(1,100) <= nChance then
			if posX ~= -1 then
				LuaFnCallClientSkill(sceneId,selfId,782);
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11001, 6)
			end
			
		end
		return
	elseif nSkillID == 782 then
		--三级技能
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11002,0)
			LuaFnCallClientSkill(sceneId,selfId,783);
		end
		return
	end
	--飞鸿见日-儒宗 -> 彩云双飞 -> 神游凌云
	if nSkillID == 784 then
		if random(1,100) <= nChance then
			if posX ~= -1 then
				LuaFnCallClientSkill(sceneId,selfId,785);
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11004, 6)
			end
			
		end
		return
	elseif nSkillID == 785 then
		--三级技能
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11005,0)
			LuaFnCallClientSkill(sceneId,selfId,786);
		end
		return
	end
	--孟仙指路-剑宗 -> 黑白夺魄 -> 命归冥仙
	if nSkillID == 787 then
		if random(1,100) <= nChance then
			if posX ~= -1 then
				LuaFnCallClientSkill(sceneId,selfId,788);
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11007, 6)
			end
		end
		return
	elseif nSkillID == 788 then
		--三级技能
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11008,0)
			LuaFnCallClientSkill(sceneId,selfId,789);
		end
		return
	end
	--碧鸳云萝-魔宗 -> 紫荆泽露 -> 杜若流芳
	if nSkillID == 790 then
		if random(1,100) <= nChance then
			if posX ~= -1 then
				LuaFnCallClientSkill(sceneId,selfId,791);
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11010, 6)
			end
		end
		return
	elseif nSkillID == 791 then
		--三级技能
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11011,0)
			LuaFnCallClientSkill(sceneId,selfId,792);
		end
		return
	end
	--佛云掌-佛宗 -> 罗汉伏魔 -> 慈悲千叶手
	if nSkillID == 793 then
		if random(1,100) <= nChance then
			if posX ~= -1 then
				LuaFnCallClientSkill(sceneId,selfId,794);
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11013, 6)
			end
		end
		return
	elseif nSkillID == 794 then
		--三级技能
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11014,0)
			LuaFnCallClientSkill(sceneId,selfId,795);
		end
		return
	end
	----
	--寒冰决-气宗 -> 御气诀 -> 寒袖拂穴
	if nSkillID == 796 then
		if posX ~= -1 then
			LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11015, 6)
		end
		--御气诀
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11017,0)
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11016, 0 )
			LuaFnCallClientSkill(sceneId,selfId,797);
		end
	elseif nSkillID == 797 then
		--寒袖拂穴
		if random(1,100) <= nChance then
			--控制BUFF 1.0 ->2.8 S
			local nControlBuff = {11019,11020,11021,11022,11023,11024,11025,11026,11027,11028,11029}
			local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11018,0) --内外功伤害
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
			LuaFnCallClientSkill(sceneId,selfId,798);
		end
	end
	--广陵散-儒宗 -> 玄天黑白指 -> 石上清露
	if nSkillID == 799 then
		if posX ~= -1 then
			LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11030, 6)
		end
		--玄天黑白指
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11032,0)
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11031, 0 )
			LuaFnCallClientSkill(sceneId,selfId,800);
		end
	elseif nSkillID == 800 then
		--石上清露
		if random(1,100) <= nChance then
			--控制BUFF 1.0 ->2.8 S
			local nControlBuff = {11034,11035,11036,11037,11038,11039,11040,11041,11042,11043,11044}
			local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11033,0) --内外功伤害
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
			LuaFnCallClientSkill(sceneId,selfId,801);
		end
	end
	--苍松拨云-剑宗 -> 随雾飘零 -> 行云流水
	if nSkillID == 802 then
		if posX ~= -1 then
			LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11045, 6)
		end
		--随雾飘零
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11047,0)
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11046, 0 )
			LuaFnCallClientSkill(sceneId,selfId,803);
		end
	elseif nSkillID == 803 then
		--行云流水
		if random(1,100) <= nChance then
			--控制BUFF 1.0 ->2.8 S
			local nControlBuff = {11049,11050,11051,11052,11053,11054,11055,11056,11057,11058,11059}
			local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11048,0) --内外功伤害
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
			LuaFnCallClientSkill(sceneId,selfId,804);
		end
	end
	--五毒失魂引-魔宗 -> 五仙残阳曲 -> 飞瀑流虹
	if nSkillID == 805 then
		if posX ~= -1 then
			LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11060, 6)
		end
		--五仙残阳曲
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11062,0)
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11061, 0 )
			LuaFnCallClientSkill(sceneId,selfId,806);
		end
	elseif nSkillID == 806 then
		--飞瀑流虹
		if random(1,100) <= nChance then
			--控制BUFF 1.0 ->2.8 S
			local nControlBuff = {11064,11065,11066,11067,11068,11069,11070,11071,11072,11073,11074}
			local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11063,0) --内外功伤害
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
			LuaFnCallClientSkill(sceneId,selfId,807);
		end
	end
	--如梦似醒-佛宗 -> 卧打三江 -> 无相伏魔
	if nSkillID == 808 then
		if posX ~= -1 then
			LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,11075, 6)
		end
		--卧打三江
		if random(1,100) <= nChance then
			--暂住增强
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11077,0)
			--目标直接 2500伤害
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11076, 0 )
			LuaFnCallClientSkill(sceneId,selfId,809);
		end
	elseif nSkillID == 809 then
		--无相伏魔
		--控制BUFF 1.0 ->2.8 S
		local nControlBuff = {11080,11081,11082,11083,11084,11085,11086,11087,11088,11089,11090}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11079,0) --内外功伤害
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
		LuaFnCallClientSkill(sceneId,selfId,810);
	end
	--天罡指路-剑宗 -> 剑点三星 -> 黄龙揽尾
	if nSkillID == 811 then
		--控制BUFF 5.0 ->10.0 S
		local nControlBuff = {11091,11092,11093,11094,11095,11096,11097,11098,11099,11100,11101}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--减速对象
		--剑点三星-叠加
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11102, 0 )--监控对象
			LuaFnCallClientSkill(sceneId,selfId,812);
		end
	elseif nSkillID == 812 then
		--黄龙揽尾
		if random(1,100) <= nChance then
			--暂住增强
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11129,0)
			--目标剑点三星叠加增加
			local nDieJiaLevel = LuaFnGetJianDianSanXinLevel(sceneId,selfId);
			for i = 11102,11116 do
				LuaFnCancelSpecificImpact(sceneId,selfId,i);
			end
			if (nDieJiaLevel + 10) >= 15 then
				LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11117, 0 )--直接触发
			else
				LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11101 + nDieJiaLevel + 10, 0 )--累加给予
			end
			LuaFnCallClientSkill(sceneId,selfId,813);
		end
	end
	--太极聚气-魔宗 -> 盘龙真诀 -> 金刚之躯
	if nSkillID == 814 then
		--控制BUFF 6.0 ->12.0 S
		local nControlBuff = {11130,11131,11132,11133,11134,11135,11136,11137,11138,11139,11140}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--昏睡对象
		--盘龙真诀
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11141, 0 )--直接伤害
			--额外伤害计算 base on 3600
			--此处不使用伤害函数，其可能导致死亡事件未触发，所以用Buff替代
			local nIsInHunShui = 1; --此处需要底层支持，暂时不添加
			if nIsInHunShui == 1 then
				local nDmageBuff = {11142,11143,11144,11145,11146,11147,11148,11149,11150,11151,11152}
				LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nDmageBuff[nXiuWeiValue + 1], 0 )--昏睡对象
			end
			LuaFnCallClientSkill(sceneId,selfId,815);
		end
	elseif nSkillID == 815 then
		--金刚之躯
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11153,0)
			LuaFnCallClientSkill(sceneId,selfId,816);
		end
	end
	--千象奔鸣-佛宗 -> 万龙腾云 -> 龙象般若
	if nSkillID == 817 then
		--控制BUFF 4.0 ->8.0 S
		local nControlBuff = {11154,11155,11156,11157,11158,11159,11160,11161,11162,11163,11164}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--定身对象
		--万龙腾云
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11165,0)
			LuaFnCallClientSkill(sceneId,selfId,818);
		end
	elseif nSkillID == 818 then
		--龙象般若
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11178, 0 )--无力回天常驻
			LuaFnCallClientSkill(sceneId,selfId,819);
		end
	end
	--总诀式-剑宗 -> 破箭式 -> 破气式
	if nSkillID == 820 then
		--控制BUFF 2.0 -> 4.0 S
		--控制BUFF 4.0 ->8.0 S
		local nControlBuff = {11181,11182,11183,11184,11185,11186,11187,11188,11189,11190,11191}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--散攻对象
		--破箭式
		if random(1,100) <= nChance then
			--内外功
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11192,0)
			--掉血
			if posX ~= -1 then
				local nDmageBuff = {11193,11194,11195,11196,11197,11198,11199,11200,11201,11202,11203}
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,nDmageBuff[nXiuWeiValue + 1], 6)
			end
			LuaFnCallClientSkill(sceneId,selfId,821);
		end
	elseif nSkillID == 821 then
		--破气式
		if random(1,100) <= nChance then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11215,0)
			--额外伤害计算
			local nIsInPoqisepcial = 0;
			for i = 11193,11203 do
				if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then
					nIsInPoqisepcial = 1;
					break;
				end
			end
			if nIsInPoqisepcial == 1 then
				local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
				local nDmageBuff = {11216,11217,11218,11219,11220,11221,11222,11223,11224,11225,11226}
				LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nDmageBuff[nXiuWeiValue + 1], 0 )--伤害给予
			end
			LuaFnCallClientSkill(sceneId,selfId,822);
		end
	end
	--九阴锻骨-魔宗 -> 移魂大法 -> 大伏魔拳
	if nSkillID == 823 then
		--控制BUFF 2.0 ->4.0 S
		local nControlBuff = {11227,11228,11229,11230,11231,11232,11233,11234,11235,11236,11237}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--封穴对象
		--移魂大法
		if random(1,100) <= nChance then
			--内外功
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,11238,0)
			--瞬移
			SetPos(sceneId, selfId, posX, posZ)
			LuaFnCallClientSkill(sceneId,selfId,824);
			--修正冷却 2019-11-7 21:28:20 逍遥子
			LuaFnSetSkillCoolDownByCoolDwonId(sceneId,selfId,180,120000)
		end
	elseif nSkillID == 824 then
		if random(1,100) <= nChance then
--			x808259_Tip(sceneId,selfId,"Success")
			local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
			if posX ~= -1 then
				local nDmageBuff = {11239,11240,11241,11242,11243,11244,11245,11246,11247,11248,11249}
				LuaFnSendImpactAroundPosition(sceneId, selfId, posX, posZ, x808259_g_radiusAE, x808259_g_standFlag, x808259_g_levelRequire, x808259_g_effectCount,nDmageBuff[nXiuWeiValue + 1], 6)
			end
			LuaFnCallClientSkill(sceneId,selfId,825);
		end
	end
	--云海迎客-佛宗 -> 千里归无 -> 万法皆空
	if nSkillID == 826 then
		--控制BUFF 2.0 ->4.0 S
		local nControlBuff = {11250,11251,11252,11253,11254,11255,11256,11257,11258,11259,11260}
		local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nControlBuff[nXiuWeiValue + 1], 0 )--失明对象
		--千里归无
		if random(1,100) <= nChance then
			local nDmageBuff = {11261,11262,11263,11264,11265,11266,11267,11268,11269,11270,11271}
			--目标持续掉血
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nDmageBuff[nXiuWeiValue + 1], 0 )
			--周围瘟疫状态
			local nDmageBuffWY = {11283,11284,11285,11286,11287,11288,11289,11290,11291,11292,11293}
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nDmageBuffWY[nXiuWeiValue + 1], 0 )
			LuaFnCallClientSkill(sceneId,selfId,827);
		end
	elseif nSkillID == 827 then
		if random(1,100) <= nChance then
			--内外功
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId,11294,0)
			--瘟疫额外伤害
			local nIsInWenyi = 0;
			for i = 11283,11293 do
				if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then
					nIsInWenyi = 1;
					break;
				end
			end
			if nIsInWenyi == 1 then
				local nXiuWeiValue = LuaFnGetXiuWeiLevel(sceneId,selfId);
				local nDmageBuff = {11216,11217,11218,11219,11220,11221,11222,11223,11224,11225,11226}
				LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, targetId,nDmageBuff[nXiuWeiValue + 1], 0 )--伤害给予
			end
			LuaFnCallClientSkill(sceneId,selfId,828);
		end
	end
end
--**********************************
--客户端触发技能
--此处被逼无奈，LuaFnHumanUseSkill无法在高密集的场景下使用
--**********************************
function LuaFnCallClientSkill(sceneId,selfId,nSkillID)
	BeginUICommand( sceneId )
		UICommand_AddInt( sceneId, nSkillID)
	EndUICommand( sceneId )
	DispatchUICommand(sceneId,selfId, 1000000117)
end
--**********************************
--剑点三星叠加数量
--**********************************
function LuaFnGetJianDianSanXinLevel(sceneId,selfId)
	local nLevel = 0;
	for i = 11102,11116 do
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, i) == 1 then
			nLevel = i - 11101;
			break
		end
	end
	return nLevel;
end
--**********************************
--醒目提示
--**********************************
function x808259_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end