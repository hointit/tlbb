--桃花岛-魂兮归来
--2019-12-6 13:45:31 逍遥子
x808286_g_scriptId = 808286
x808286_g_SkillID = 1851
x808286_g_SpecialObjID = 1010
x808286_g_ActionLoopImpact = 13628
x808286_g_DamageImpact = 13628
--**********************************
--技能初始化
--**********************************
function x808286_StartHunXiGuiLai( sceneId, selfId )
--	BeginEvent( sceneId )
--		AddText( sceneId, "HunXiGuiLai" )
--	EndEvent( sceneId )
--	DispatchMissionTips( sceneId, selfId )
	if GetHp( sceneId, selfId ) == 0 then
		return
	end
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nObjID == 0 then
		return
	end
	if LuaFnIsObjValid(sceneId, nObjID) ~= 1 then
		return
	end
	local nRage = GetRage(sceneId,selfId);
	SetRage(sceneId,selfId,nRage - 300)
	
	local nPosX,nPosY = LuaFnGetUnitPosition(sceneId, nObjID);
	LuaFnUnitUseSkill( sceneId, nObjID, x808286_g_SkillID, selfId, nPosX, nPosY, 0, 1 )
	CreateSpecialObjByDataIndex(sceneId, selfId,x808286_g_SpecialObjID, nPosX, nPosY, 0)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x808286_g_ActionLoopImpact, 0);
end
--**********************************
--动作刷新
--**********************************
function x808286_OnImpactFadeOut( sceneId, selfId, impactId )
	local nObjID = GetMissionData(sceneId,selfId,MD_TAOHUADAO_KUILEI_OBJID);
	if nObjID == 0 then
		return
	end
	if LuaFnIsObjValid(sceneId, nObjID) ~= 1 then
		return
	end
	local nPosX,nPosY = LuaFnGetUnitPosition(sceneId, nObjID);
	LuaFnUnitUseSkill( sceneId, nObjID, x808286_g_SkillID, selfId, nPosX, nPosY, 0, 1 )
	--伤害造成，此处需要Server底层增加代码 留意 2019-12-6 14:46:04 逍遥子
	--impact 13628 95%-150%的基础伤害
	
--	if(FALSE==rMe.IsAlive() || FALSE==rMe.IsActiveObj())
--	{
--		return;
--	}
--	int nImpactID = rImp.GetImpactID;
--	if (nImpactID >= 13645 && nImpactID <= 13656)
--	{
--		Scene* pScene = rMe.getScene();
--		ObjManager* pObjManager = pScene->GetObjManager();
--		if (NULL != pObjManager)
--		{
--			Obj_Character* pAttacker = (Obj_Character*)(pObjManager->GetObj(rImp.GetCasterObjID()));
--			int nXinFaAddPercent[12] = { 95,100,105,110,115,120,125,130,135,140,145,150 };
--			int nXinFaIndex = nImpactID - 13645;
--			vDamage[DAMAGE_TYPE_P] = (int)(pAttacker->GetAttackMagic() * (nXinFaAddPercent[nXinFaIndex] / 100.0));
--			vDamage[DAMAGE_TYPE_M] = (int)(pAttacker->GetAttackPhysics() * (nXinFaAddPercent[nXinFaIndex] / 100.0));
--		}
--	}
--	rMe.OnDamages(vDamage, rImp.GetCasterObjID(), rImp.IsCriticalHit(), rImp.GetSkillID());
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
	LuaFnSendImpactAroundPosition(sceneId, selfId, nPosX, nPosY, 5, -1, 1, 6,x808286_g_DamageImpact, 6)
end