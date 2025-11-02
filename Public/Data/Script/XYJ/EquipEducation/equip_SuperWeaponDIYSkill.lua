--[BUILD 2019-6-14 15:14:15 åÐÒ£×Ó QQ857904341]
--¾ÅÐÇÉñÆ÷ÉýÐÇÉè¼Æ--ÉñÆ÷DIY¼¼ÄÜÐ§¹ûÍæ·¨¹æÔò
--½Å±¾ºÅ
x892471_g_scriptId = 892471
x892471_g_nSlotsIcons = {
{
"M®nh H°n - Bång",
"M®nh H°n - Höa",
"M®nh H°n - Huy«n",
"M®nh H°n - Ðµc"
},
{
"Ð¸a H°n - Bång",
"Ð¸a H°n - Höa",
"Ð¸a H°n - Huy«n",
"Ð¸a H°n - Ðµc"
},
{
"Thiên H°n - Bång",
"Thiên H°n - Höa",
"Thiên H°n - Huy«n",
"Thiên H°n - Ðµc"
},}
--»êÓñÐÅÏ¢
x892471_g_SuperWeapon9_DIYSkill_Data = 
{
	[1] = { itemId = 38002040, bindId = 38002041},
	[2] = { itemId = 38002042, bindId = 38002043},
	[3] = { itemId = 38002044, bindId = 38002045},
}
--»êÓñ²»×ã±¨´í
x892471_g_SuperWeapon9_DIYSkill_MaterialErr = 
{
	"Trong túi ð° cüa bÕn M®nh H°n Ng÷c chßa khóa s¯ lßþng thiªu %s cái, không th¬ tång c¤p M®nh H°n V¸.",
	"Trong túi ð° cüa Ð¸a H°n Ng÷c chßa khóa s¯ lßþng thiªu %s cái, không th¬ tång c¤p Ð¸a H°n V¸.",
	"Trong túi ð° cüa Thiên H°n Ng÷c chßa khóa s¯ lßþng thiªu %s cái, không th¬ tång c¤p Thiên H°n V¸."
}
--ÖïÏÉÍòÏó¼¼ÄÜ±àºÅ
x892471_g_SuperWeapon9_DIYSkill_SkillID = GMDATA_SUPERWEAPON9_SKILL
--**********************************
--ÖïÏÉÍòÏó--Æ÷»ê×¢Èë-- chon slot hon vi
--**********************************
function x892471_SuperWeaponDIYSkill_EmbedSlot(sceneId,selfId,nWeaponIndex,nIndex,nImpactID)
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,100)
	if GetLevel(sceneId,selfId) < 102 then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170804_84}" )
		return
	end
	if nWeaponIndex == nil or nIndex == nil or nImpactID == nil then
		return
	end
	if nWeaponIndex ~= 0 then
		return
	end
	if nIndex < 1 or nIndex > 3 then
		return
	end
	nImpactID = nImpactID - (nIndex - 1) * 4
	if nImpactID < 1 or nImpactID > 4 then
		return
	end
	local nIsSuperWeapon9,nIsSuperWeaponTopo,nQiLing = 0,0,0
	local _,nEquipData = LuaFnGetItemCreator( sceneId, selfId,100)

	if nEquipQual == 9 then
		nIsSuperWeapon9 = 1;
	end
	if nEquipData == nil then
		nEquipData = "0"
	end
----------------------------------------------------	
	if nEquipQual >= 9 and nEquipData ~= nil then
	local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = strfind(nEquipData,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
		if Pos3 ~= nil or Pos4 ~= nil then
				nIsSuperWeaponTopo = 1;
				else
				nIsSuperWeaponTopo = 0;
		end
	end	
-------------------------------------------------------
	if nIsSuperWeapon9 == 0 or nIsSuperWeaponTopo == 0 then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170804_110}" )
			if HaveSkill(sceneId,selfId,765)==1 then
				DelSkill(sceneId,selfId,765)
			end
		return
	end
	local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = strfind(nEquipData,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
	if Pos3 == nil or Pos4 == nil then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170804_110}" )
		return
	end
	local nLevelTable = {tonumber(nLevel_1),tonumber(nLevel_2),tonumber(nLevel_3)}
	local nTypeTable = {tonumber(nType_1),tonumber(nType_2),tonumber(nType_3)}
	if nLevelTable[nIndex] <= 0 then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170804_112}" ) --Î´½â·â
		return
	end
	if nTypeTable[nIndex] == nImpactID then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170829_246}" ) --ÄÚÈÝÏàÍ¬
		return
	end
	nTypeTable[nIndex] = nImpactID;--¸³ÓèÆ÷»êÐ§¹û
	local nFinalData = "&ZX"
	for i = 1,3 do
		if nLevelTable[i] < 10 then
			nLevelTable[i] = "0"..tostring(nLevelTable[i])
		end
		nFinalData = nFinalData..nTypeTable[i]..nLevelTable[i]
	end
	nFinalData = gsub(nEquipData,"&ZX%w%w%w%w%w%w%w%w%w",nFinalData)
	LuaFnSetEquipItemCreatorEx(sceneId,selfId,100,nFinalData)
	--x892471_Tips( sceneId, selfId, "nFinalData "..nFinalData)
	x892471_Tips( sceneId, selfId, "Thành công truy«n vào khí h°n hi®u quä: "..x892471_g_nSlotsIcons[nIndex][nImpactID] )
	if nIndex == 3  then
		AddSkill(sceneId, selfId, x892471_g_SuperWeapon9_DIYSkill_SkillID)
		else
			if HaveSkill(sceneId,selfId,765)==1 then
				DelSkill(sceneId,selfId,765)
			end
	end
	x892471_SuperWeaponDIYSkill_OpenUI(sceneId,selfId) --Ë¢ÐÂ½çÃæ
end
--**********************************
--ÖïÏÉÍòÏó--²å²ÛÉý¼¶
--**********************************
function x892471_SuperWeaponDIYSkill_LevelupSlot(sceneId,selfId,nWeaponIndex,nIndex)
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,100)
	if nWeaponIndex == nil or nIndex == nil then
		return
	end
	if nWeaponIndex ~= 0 then
		return
	end
	if nIndex < 1 or nIndex > 3 then
		return
	end
	local _,nEquipData = LuaFnGetItemCreator( sceneId, selfId,100)
	if nEquipData == nil then
		nEquipData = "0"
		return
	end
	local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = strfind(nEquipData,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
	if Pos3 == nil or Pos4 == nil then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170829_222}")
		return
	end
	local nLevelTable = {tonumber(nLevel_1),tonumber(nLevel_2),tonumber(nLevel_3)}
	local nTypeTable = {tonumber(nType_1),tonumber(nType_2),tonumber(nType_3)}
	if nLevelTable[nIndex] == nil then
		x892471_Tips( sceneId, selfId, "H°n v¸ trí chßa giäi phong, không th¬ tiªn hành thång c¤p" ) --Î´½â·â
		return
	end
	if nLevelTable[nIndex] == 10 then
		x892471_Tips( sceneId, selfId, "#{JXSQ_170829_208}" ) --µÈ¼¶ÂúÁË
		return
	end
	if nIndex > 1 then --ÅÐ¶ÏÄ¸¼¶¹ØÏµ
		if nLevelTable[nIndex] >= nLevelTable[nIndex - 1] and nIndex == 2 then
			x892471_Tips( sceneId, selfId, "#{JXSQ_170829_203}" )
			return
		end
		if nLevelTable[nIndex] >= nLevelTable[nIndex - 1] and nIndex == 3 then
			x892471_Tips( sceneId, selfId, "#{JXSQ_170829_205}" )
			return
		end
	end
	local nCostNum = Lua_GetSuperWeaponDIYSkillLevelupData((nLevelTable[nIndex]+1), nIndex)
	if nCostNum == 0 then
		x892471_Tips( sceneId, selfId, "Máy chü dæ li®u d¸ thß¶ng, vui lòng liên h® Túy Giang S½n E-SUPER-SKILL-01" )
		return
	end
	local nNeedItem = {x892471_g_SuperWeapon9_DIYSkill_Data[nIndex].itemId,x892471_g_SuperWeapon9_DIYSkill_Data[nIndex].bindId}
	if LuaFnMtl_GetCostNum(sceneId,selfId,x892471_g_SuperWeapon9_DIYSkill_Data[nIndex].itemId,x892471_g_SuperWeapon9_DIYSkill_Data[nIndex].bindId) < nCostNum then
		x892471_Tips( sceneId, selfId, format(x892471_g_SuperWeapon9_DIYSkill_MaterialErr[nIndex],nCostNum))
		return
	end
	local nRet = LuaFnMtl_CostMaterial(sceneId,selfId,nCostNum,nNeedItem[1],nNeedItem[2])
	if nRet ~= 1 then
		BeginEvent( sceneId )
			AddText( sceneId, StringTable_GetData(347) )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
	nLevelTable[nIndex] = nLevelTable[nIndex] + 1;
	local nFinalData = "&ZX"
	for i = 1,3 do
		if nLevelTable[i] < 10 then
			nLevelTable[i] = "0"..tostring(nLevelTable[i])
		end
		nFinalData = nFinalData..nTypeTable[i]..nLevelTable[i]
	end
	nFinalData = gsub(nEquipData,"&ZX%w%w%w%w%w%w%w%w%w",nFinalData)
	LuaFnSetEquipItemCreatorEx(sceneId,selfId,100,nFinalData)
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 148, 0)
	x892471_SuperWeaponDIYSkill_OpenUI(sceneId,selfId)
end
--**********************************
--ÖïÏÉÍòÏó--Æ÷»êÉý¼¶ÏûºÄ
--**********************************
function Lua_GetSuperWeaponDIYSkillLevelupData(slotLevel, nIndex)
	local nLevelUpCostData = {
		{5,4,3},
		{10,8,6},
		{16,13,10},
		{23,19,15},
		{32,27,22},
		{43,37,31},
		{57,50,43},
		{74,67,59},
		{95,88,79},
		{100,98,90},
	}
	local nCostNum, nCostMoney = 0,0
	if nLevelUpCostData[slotLevel][nIndex] ~= nil then
		nCostNum = nLevelUpCostData[slotLevel][nIndex];
		nCostMoney = -1
	end
	return nCostNum, nCostMoney
end
--**********************************
--ÖïÏÉÍòÏó--´ò¿ª½çÃæ--ËûÈË
--**********************************
function x892471_SuperWeaponDIYSkill_OpenUI_Target(sceneId,selfId,targetId)
	local nIsSuperWeapon9,nIsSuperWeaponTopo,nQiLing = 0,0,0
	local _,nEquipData = LuaFnGetItemCreator( sceneId, targetId,100)
	local nEquipQual = LuaFnGetItemQual(sceneId,targetId,100)
	if nEquipQual == 9 then
		nIsSuperWeapon9 = 1;
	end
----------------------------------------------------	
	if nEquipQual >= 9 and nEquipData ~= nil then
	local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = strfind(nEquipData,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
		if Pos3 ~= nil or Pos4 ~= nil then
				nIsSuperWeaponTopo = 1;
				else
				nIsSuperWeaponTopo = 0;
		end
	end	
-------------------------------------------------------
	if nEquipData == nil then
		nEquipData = "0"
	end
	BeginUICommand(sceneId)
		--
		UICommand_AddInt(sceneId,nIsSuperWeapon9)
		UICommand_AddInt(sceneId,nIsSuperWeaponTopo)
		UICommand_AddInt(sceneId,nQiLing)--Æ÷Áé
		UICommand_AddInt(sceneId,x892471_g_SuperWeapon9_DIYSkill_SkillID)--skillid
		UICommand_AddString(sceneId,nEquipData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 1000000087 )
	return
end
--**********************************
--ÖïÏÉÍòÏó--´ò¿ª½çÃæ
--**********************************
function x892471_SuperWeaponDIYSkill_OpenUI(sceneId,selfId)
	local MHYNum = LuaFnMtl_GetCostNum(sceneId, selfId,38002040,38002041);
	local DHYNum = LuaFnMtl_GetCostNum(sceneId, selfId,38002042,38002043);
	local THYNum = LuaFnMtl_GetCostNum(sceneId, selfId,38002044,38002045);
	local nIsSuperWeapon9,nIsSuperWeaponTopo,nQiLing = 0,0,0
	local _,nEquipData = LuaFnGetItemCreator( sceneId, selfId,100)
	local nEquipQual = LuaFnGetItemQual(sceneId,selfId,100)
	if nEquipQual == 9 then
		nIsSuperWeapon9 = 1;
	end
----------------------------------------------------	
	if nEquipQual >= 9 and nEquipData ~= nil then
	local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = strfind(nEquipData,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
		if Pos3 ~= nil or Pos4 ~= nil then
				nIsSuperWeaponTopo = 1;
				else
				nIsSuperWeaponTopo = 0;
		end
	end	
-------------------------------------------------------
	if nEquipData == nil then
		nEquipData = "0"
	end
	BeginUICommand(sceneId)
		--
		UICommand_AddInt(sceneId,nIsSuperWeapon9)
		UICommand_AddInt(sceneId,nIsSuperWeaponTopo)
		UICommand_AddInt(sceneId,nQiLing)--Æ÷Áé
		UICommand_AddInt(sceneId,x892471_g_SuperWeapon9_DIYSkill_SkillID)--skillid
		--
		UICommand_AddInt(sceneId,MHYNum)
		UICommand_AddInt(sceneId,DHYNum)
		UICommand_AddInt(sceneId,THYNum)
		--
		UICommand_AddString(sceneId,nEquipData)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 89247101 )
	return
end
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x892471_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end