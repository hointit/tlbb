--300044
-- V:\策划文档\策划文档目录结构\2 设计文档\2.1 游戏单位设计\特别物品\人民币物品——马鞍.docx
-- 
-- 

--脚本号
x300044_g_scriptId = 300044
x300044_g_ItemId = 30008006
x300044_g_ItemId01 = 30505215
x300044_g_BuffId = 56
x300044_g_BuffId2 = 58
x300044_g_ItemId02 = 30008114 --黄金马鞍 20181129 SUnyan

--**********************************
--事件交互入口
--**********************************
function x300044_OnDefaultEvent( sceneId, selfId, nBagIndex )
	--1，检测玩家身上是不是有BUFF
	if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, x300044_g_BuffId) == 1   then
		if LuaFnGetItemTableIndexByIndex(sceneId, selfId, nBagIndex) ~= x300044_g_ItemId02 then--Add 黄金马鞍
			BeginEvent(sceneId)
				AddText(sceneId,"只有等加速效果消失之后才能使用。")
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
			return 
		end
	end
	
	local nCurCount = GetBagItemParam(sceneId, selfId, nBagIndex, 4, 2)
	SetBagItemParam(sceneId, selfId, nBagIndex, 8, 2, 5)
	-- 安全检测
	if LuaFnGetItemTableIndexByIndex(sceneId, selfId, nBagIndex) ~= x300044_g_ItemId
		and LuaFnGetItemTableIndexByIndex(sceneId, selfId, nBagIndex) ~= x300044_g_ItemId01 
		and LuaFnGetItemTableIndexByIndex(sceneId, selfId, nBagIndex) ~= x300044_g_ItemId02 then	
		BeginEvent(sceneId)
			AddText(sceneId,"物品不能使用")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		return
	end
	
	local ret = 1
	if nCurCount >= 4  then
		-- 判断下这个物品的ID是不是正确先
		ret = EraseItem(sceneId, selfId, nBagIndex)
	else
		SetBagItemParam(sceneId, selfId, nBagIndex, 4, 2, nCurCount+1)
	end

	if ret == 1   then
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x300044_g_BuffId, 100 )
		BeginEvent(sceneId)
			AddText(sceneId,format("你获得了马鞍的加速效果。当前马鞍剩余使用次数为%d次",4 - nCurCount))
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		if LuaFnGetItemTableIndexByIndex(sceneId, selfId, nBagIndex) == x300044_g_ItemId02 then--Add 黄金马鞍
			LuaFnCancelSpecificImpact(sceneId, selfId, x300044_g_BuffId)
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, x300044_g_BuffId2, 100 )
		end
	else
		BeginEvent(sceneId)
			AddText(sceneId,"物品不能使用。")
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		
	end
	
	LuaFnRefreshItemInfo(sceneId, selfId, nBagIndex)
	
end

function x300044_IsSkillLikeScript( sceneId, selfId)
	return 0
end
