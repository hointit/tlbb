--By.焚尽铅华
--仅供娱乐交流
--脚本内容:任务收集
-- x196044_g_ScriptId = 196044


function x196044_OnDie( sceneId, objId, selfId  )
end
function x196044_OnDefaultEvent( sceneId, selfId,targetId )
	local MosDataID = GetMonsterDataID( sceneId, targetId );
	if MosDataID >= 15709 and MosDataID <= 15715 then
		if IsHaveMission(sceneId, selfId, 1645) == 1 then
			local nPos = GetBagPosByItemSn(sceneId, selfId, 40004674);
			if nPos >= 60 and nPos <= 89 then
				local Info = format("%d,%d",targetId,MosDataID);
				LuaFnSetItemCreator( sceneId, selfId, nPos, Info )
				BeginUICommand( sceneId );
				UICommand_AddInt(sceneId,nPos);
				EndUICommand( sceneId )
				DispatchUICommand( sceneId, selfId,11990011)
			end
			return
		elseif IsHaveMission(sceneId, selfId, 1646) == 1 then
			local nPos = GetBagPosByItemSn(sceneId, selfId, 40004675);
			if nPos >= 60 and nPos <= 89 then
				local Info = format("%d,%d",targetId,MosDataID);
				LuaFnSetItemCreator( sceneId, selfId, nPos, Info )
				BeginUICommand( sceneId );
				UICommand_AddInt(sceneId,nPos);
				EndUICommand( sceneId )
				DispatchUICommand( sceneId, selfId,11990011)
			end
			return
		end
	end
end


function x196044_OnDie( sceneId, objId, selfId  )
end
