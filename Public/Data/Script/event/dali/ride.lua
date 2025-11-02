--9¥Û√≈≈…∆Ô≥ÀΩ≈±æ

x210299_g_ScriptId = 210299;

--—ßœ∞µ»º∂œﬁ÷∆
x210299_g_SpecialEffectID = 18;

x210299_g_rideskillList = {};
x210299_g_rideskillList[1] ={limitLevel = 40, costMoney =350000, skillList = {
	{id=447,name="k‹ thußt: H±"},
	{id=561,name="k‹ thußt: Sﬂ tÿ"},
	{id=455,name="k‹ thußt: HÙi lang"},
	{id=450,name="k‹ thußt: H’c"},
	{id=451,name="k‹ thußt: Thanh phﬂ˛ng"},
	{id=452,name="k‹ thußt: Li Ngﬂu"},
	{id=448,name="k‹ thußt: Ho‡ng PhiÍu M„"},
	{id=454,name="k‹ thußt: –iÍu"},
	{id=453,name="k‹ thußt: Lµc"}}
	};

x210299_g_rideskillList[2] ={limitLevel = 60, costMoney =2900000, skillList = {
	{id=456,name="k‹ thußt: B’ch h±"},
	{id=562,name="k‹ thußt: B’ch sﬂ"},
	{id=464,name="k‹ thußt: B’ch Lang"},
	{id=459,name="k‹ thußt: Kim dÒc h’c"},
	{id=460,name="k‹ thußt: H∞ng b’ch phﬂ˛ng"},
	{id=461,name="k‹ thußt: B’ch Li Ngﬂu"},
	{id=457,name="k‹ thußt: Thanh B’ch ThÙng M„"},
	{id=463,name="k‹ thußt: B’ch iÍu"},
	{id=462,name="k‹ thußt: B’ch lµc"}}
	};

--**********************************
--»ŒŒÒ»Îø⁄∫Ø ˝
--**********************************
function x210299_OnDefaultEvent(sceneId, selfId, targetId, level, skillLevel)
	local selectSkill;
	local limitLevel;
	local costMoney;
	local selfMenpai = LuaFnGetMenPai(sceneId, selfId);
	if selfMenpai then
		skillLevel = skillLevel + 1;
		local selectRideskillList = x210299_g_rideskillList[skillLevel];

		local selectSkillIndex = selfMenpai + 1;
		selectSkill = selectRideskillList.skillList[selectSkillIndex];
		limitLevel = selectRideskillList.limitLevel;
		costMoney = selectRideskillList.costMoney;
	end
	
	local selfLevel = LuaFnGetLevel(sceneId, selfId);
	if selectSkill and limitLevel and selfLevel then
		if selfLevel < limitLevel then
			x210299_ShowTipWindow(sceneId, selfId, "c•n ’t tæi"..limitLevel.."c§p mæi cÛ th¨ h˜c n‡y k€ nÂng.");
			return
		end
		
		local checkRet = LuaFnHaveSpecificEquitation(sceneId, selfId, selectSkill.id);
		if checkRet and checkRet == 0 then
				------------------------------------------------------------------------------	
			  local jz,_ = LuaFnCostMoneyWithPriority( sceneId, selfId, costMoney );	
				if jz == -1 then
					x210299_ShowTipWindow(sceneId, selfId, "#{GCShopBuyHandler_Info_Money_Is_Not_Enough}")
					return
				end
			------------------------------------------------------------------------------------
			local ret = LuaFnLearnSpecificEquitation(sceneId, selfId, selectSkill.id, 1);
			if ret and ret == 1 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x210299_g_SpecialEffectID, 0);
				x210299_ShowTipWindow(sceneId, selfId, "h˜c ﬂ˛c"..selectSkill.name..".");
			end
		else
			x210299_ShowTipWindow(sceneId, selfId, "c·c h’ „ h˜c ﬂ˛c"..selectSkill.name..".");
		end
	end
end

--**********************************
--Ã· æ
--**********************************
function x210299_ShowTipWindow(sceneId, selfId, message)
	BeginEvent(sceneId);
		AddText(sceneId, message);
	EndEvent( );
	DispatchMissionTips(sceneId, selfId);
end

